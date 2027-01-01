from pathlib import Path
import subprocess
import sys
root = Path(__file__).resolve().parents[1]
for program, archive in [('run_c99_cert.sh','c99_certify'),('verify.py','verify'),('check_split.py','split'),
                         ('verify_boundary_scan.py','boundary_scan')]:
    command = ['bash'] if program.endswith('.sh') else [sys.executable]
    data = subprocess.check_output(command+['code/'+program], cwd=root)
    (root/'results'/(archive+'.txt')).write_bytes(data)
    print(data.decode(), end='')
bounded = subprocess.check_output(['bash','code/run_c99_cert.sh','--bounded'], cwd=root)
(root/'results/c99_bounded.txt').write_bytes(bounded)
full = (root/'results/c99_certify.txt').read_bytes()
(root/'code/c99_parity.txt').write_bytes(b''.join(full.splitlines(keepends=True)[-3:]))

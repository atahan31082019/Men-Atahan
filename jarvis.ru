import subprocess, datetime
def say(t):
    print(t)
    subprocess.run(["say", t])
say("Привет, я Джарвис")
while True:
    c = input("Команда: ").lower()
    if "выход" in c: say("Пока"); break
    elif "время" in c: say(datetime.datetime.now().strftime("%H:%M"))
    elif "сафари" in c: subprocess.run(["open", "-a", "Safari"]); say("Открываю Сафари")
    else: say("Я понимаю: время, сафари, выход")

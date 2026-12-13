import Std

/- 《兰州市黄河风情线大景区保护管理条例》
兰州市人民代表大会常务委员会 · 索引公布日 2024-08-07，施行日 2024-08-21
https://flk.npc.gov.cn/detail?id=ff808181915044450191c4d61a6800f7
-/

namespace LocalLaw.«甘肃省».«兰州市».«兰州市黄河风情线大景区保护管理条例»

/- 原文
第七条　市发展改革、公安、财政、自然资源、生态环境、住房和城乡建设、交通运输、水务、农业农村、文化和旅游、应急、林草、民族宗教、市场监管、城市管理等有关部门，依照有关法律法规的规定，在各自职责范围内负责大景区的保护管理工作。
-/

/- 市有关部门的保护管理职责。市有关部门依法在各自职责范围内负责大景区保护管理工作 -/
def handlesScenicProtection (municipalDepartment concerned lawful withinMandate : Bool) : Bool :=
  municipalDepartment && concerned && lawful && withinMandate

theorem scenicProtectionDuty (lawful withinMandate : Bool) :
    handlesScenicProtection true true lawful withinMandate = (lawful && withinMandate) := by
  cases lawful <;> cases withinMandate <;> decide

example : handlesScenicProtection true true true true = true := by decide
example : handlesScenicProtection true true true false = false := by decide

end LocalLaw.«甘肃省».«兰州市».«兰州市黄河风情线大景区保护管理条例»

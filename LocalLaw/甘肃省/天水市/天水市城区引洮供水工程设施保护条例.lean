import Std

/- 《天水市城区引洮供水工程设施保护条例》
天水市人民代表大会常务委员会 · 索引公布日 2020-07-15，施行日 2020-08-01
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d64578492e83
-/

namespace LocalLaw.«甘肃省».«天水市».«天水市城区引洮供水工程设施保护条例»

/- 原文
第十条　城区引洮供水工程的管理和保护范围，在市人民政府组织下，由工程沿线县区人民政府，本着有利于城区引洮供水工程设施管理和安全运行的原则，结合省人民政府的有关规定和实际情况，合理划定。
-/

/- 管理和保护范围划定的机关分工。由市政府组织，工程沿线县区政府划定。 -/
def designationRolesMet (cityOrganized designatedByAlongRouteCountyOrDistrict : Bool) : Bool :=
  cityOrganized && designatedByAlongRouteCountyOrDistrict

theorem cityOrganizationRequired (d : Bool) :
    designationRolesMet false d = false := by
  cases d <;> decide

example : designationRolesMet true true = true := by decide
example : designationRolesMet false true = false := by decide

/- 原文
第十二条　在城区引洮供水工程的管理和保护范围内，任何单位和个人不得有下列行为：
（一）侵占、毁坏工程及堤防、护岸等有关设施；
（二）爆破、打井、采石、取土、采砂、淘金、建房、建窑、建坟、炸石、修建鱼池、垦种渠堤、堆放废弃物；
（三）违反限重规定，驾驶机动车辆在暗渠、输（供）水管道、调蓄水池堤坝等设施之上行驶;
（四）擅自损毁工程安全隔离设施、界碑、界桩，擅自移动、覆盖、涂改工程保护标识等；
（五）擅自启闭工程闸门、阀门或者其他设施、设备等;
（六）在通讯、电力专用线路上非法架线和接线；
（七）其他影响工程运行或危害工程安全的行为。
-/

/- 第二项保护范围内堆放废弃物。任何单位和个人不得在管理和保护范围内堆放废弃物。 -/
def wastePilingProhibited (inManagedOrProtectedArea piledWaste : Bool) : Bool :=
  inManagedOrProtectedArea && piledWaste

theorem wastePilingInProtectedAreaProhibited (a : Bool) :
    wastePilingProhibited a true = a := by
  cases a <;> decide

example : wastePilingProhibited true true = true := by decide
example : wastePilingProhibited false true = false := by decide

end LocalLaw.«甘肃省».«天水市».«天水市城区引洮供水工程设施保护条例»

import Std

/- 《嘉兴市智能网联车辆道路测试与应用促进条例》
嘉兴市人民代表大会常务委员会 · 索引公布日 2026-04-02，施行日 2026-05-01
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dce0118552f83
-/

namespace LocalLaw.«浙江省».«嘉兴市».«嘉兴市智能网联车辆道路测试与应用促进条例»

/- 原文
第九条　智能网联车辆的道路测试与应用主体应当在经确认的安全性自我声明载明的项目、时段、路段或者区域进行道路测试、应用活动。
-/

/- 经确认的安全性自我声明限定的活动范围。声明经确认，且项目、时段和所涉路段或区域分别符合声明载明范围 -/
def withinDeclaredScope (confirmed project time location : Bool) : Bool :=
  confirmed && project && time && location

theorem outOfTimeFailsDeclaredScope (confirmed project location : Bool) :
    withinDeclaredScope confirmed project false location = false := by
  simp [withinDeclaredScope]

example : withinDeclaredScope true true true true = true := by decide
example : withinDeclaredScope false true true true = false := by decide

/- 原文
第二十三条　智能网联车辆车载设备、路侧设备、监管平台等记录车辆运行状态和周边环境的客观信息，经公安机关交通管理部门调查核实无误后，可以作为认定交通违法行为和事故责任的依据。
-/

/- 记录的客观信息作为认定依据。设备或平台等记录的客观运行与周边信息，经公安机关交通管理部门调查核实无误后具备本条所赋的依据资格 -/
def recordUsableAsBasis (objectiveRecord verifiedByTrafficAuthority : Bool) : Bool :=
  objectiveRecord && verifiedByTrafficAuthority

theorem basisRequiresTrafficAuthorityVerification (objectiveRecord : Bool) :
    recordUsableAsBasis objectiveRecord false = false := by
  simp [recordUsableAsBasis]

example : recordUsableAsBasis true true = true := by decide
example : recordUsableAsBasis true false = false := by decide

end LocalLaw.«浙江省».«嘉兴市».«嘉兴市智能网联车辆道路测试与应用促进条例»

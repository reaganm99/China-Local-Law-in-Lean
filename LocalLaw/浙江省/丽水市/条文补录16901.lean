import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《丽水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85
原文节选
第四十四条（节选）　物业服务人退出物业管理项目时，应当及时清算并向业主或者业主授权的业主委员会退还预收的物业服务费和结余的其他公共物业经费，并向业主委员会移交下列资料和物品：（一）建设单位依法移交的相关物业资料；（二）物业服务期间形成的有关物业以及电梯、消防、技防等设施设备改造、维护、运行、保养的有关完整资料；
按共同前提逐项核对前两项归属
-/
def check_515ba591fc22_44 : Rule :=
  ⟨"物业服务人退出物业管理项目时，应当及时清算并向业主或者业主授权的业主委员会退还预收的物业服务费和结余的其他公共物业经费，并向业主委员会移交下列资料和物品", .member, "建设单位依法移交的相关物业资料", "物业服务期间形成的有关物业以及电梯、消防、技防等设施设备改造、维护、运行、保养的有关完整资料"⟩
theorem rule_515ba591fc22_44 (e : Evidence) (i : Position) :
    review check_515ba591fc22_44 e i = .listed ↔
    e.applies check_515ba591fc22_44 i (words check_515ba591fc22_44 i) = .yes ∧
    e.fact check_515ba591fc22_44 i (words check_515ba591fc22_44 i) = .yes :=
  positive_iff check_515ba591fc22_44 e i
example : tests check_515ba591fc22_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement

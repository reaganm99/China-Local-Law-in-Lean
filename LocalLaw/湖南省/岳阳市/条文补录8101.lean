import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《岳阳市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d31014da21790
原文节选
第二十四条（节选）　配建停车场设置的停车泊位情况，自然资源和规划主管部门在项目验收时应当将相关信息抄送城市管理主管部门。
将字限定与同案行为核对
-/
def check_32942594e3c1_24 : Rule :=
  ⟨"配建停车场设置的停车泊位情况，自然资源和规划主管部门在项目验收时", false, .object, "相关信息", "抄送", "城市管理主管部门"⟩
theorem rule_32942594e3c1_24 (e : Evidence) :
    review check_32942594e3c1_24 e = .matched ↔ confirmed check_32942594e3c1_24 e :=
  matched_iff check_32942594e3c1_24 e
example : tests check_32942594e3c1_24 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement

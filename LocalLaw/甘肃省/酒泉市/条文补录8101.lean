import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《酒泉市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b0ec133f34
原文节选
第二十九条（节选）　排放建筑垃圾的建设单位、施工单位应当对建筑垃圾进行分类；
对字限定与同案行为核对
-/
def check_331d1c6e4aec_29 : Rule :=
  ⟨"排放建筑垃圾的建设单位、施工单位", false, .regarding, "建筑垃圾", "进行", "分类"⟩
theorem rule_331d1c6e4aec_29 (e : Evidence) :
    review check_331d1c6e4aec_29 e = .matched ↔ confirmed check_331d1c6e4aec_29 e :=
  matched_iff check_331d1c6e4aec_29 e
example : tests check_331d1c6e4aec_29 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement

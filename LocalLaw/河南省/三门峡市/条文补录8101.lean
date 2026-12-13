import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《三门峡市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804fb1a31ace
原文节选
第二十条（节选）　在室外举办大型文化、体育、娱乐、庆典、商贸、集会等活动，举办者应当在活动场所内设置垃圾收集设施和移动式厕所，
在字限定与同案行为核对
-/
def check_82213b7c4ea9_20 : Rule :=
  ⟨"在室外举办大型文化、体育、娱乐、庆典、商贸、集会等活动，举办者", false, .setting, "活动场所内", "设置", "垃圾收集设施和移动式厕所"⟩
theorem rule_82213b7c4ea9_20 (e : Evidence) :
    review check_82213b7c4ea9_20 e = .matched ↔ confirmed check_82213b7c4ea9_20 e :=
  matched_iff check_82213b7c4ea9_20 e
example : tests check_82213b7c4ea9_20 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched] := by rfl

end LocalLaw.Supplement

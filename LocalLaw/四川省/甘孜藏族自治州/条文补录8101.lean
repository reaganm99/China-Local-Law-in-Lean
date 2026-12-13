import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《甘孜藏族自治州实施《四川省河道采砂管理条例》的补充规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173503d56c04cd7
原文节选
第八条（节选）　为了实现节约资源、保护生态环境等社会公共利益，自治州、县（市）人民政府可以对本行政区域内的河道砂石资源实行统一经营管理，
对字限定与同案行为核对
-/
def check_6a4b5f84a57c_8 : Rule :=
  ⟨"为了实现节约资源、保护生态环境等社会公共利益，自治州、县（市）人民政府", true, .regarding, "本行政区域内的河道砂石资源", "实行", "统一经营管理"⟩
theorem rule_6a4b5f84a57c_8 (e : Evidence) :
    review check_6a4b5f84a57c_8 e = .matched ↔ confirmed check_6a4b5f84a57c_8 e :=
  matched_iff check_6a4b5f84a57c_8 e
example : tests check_6a4b5f84a57c_8 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement

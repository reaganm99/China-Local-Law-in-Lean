import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《荆门市实施《湖北省非物质文化遗产条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017edc5e3c5a1759
原文节选
第十一条（节选）　公共交通工具及其等候区域、景区、广场、公园等有条件的公共场所，应当为宣传、展示非物质文化遗产代表性项目提供便利。
为字限定与同案行为核对
-/
def check_06aadd6bd363_11 : Rule :=
  ⟨"公共交通工具及其等候区域、景区、广场、公园等有条件的公共场所，", false, .forParty, "宣传、展示非物质文化遗产代表性项目", "提供", "便利"⟩
theorem rule_06aadd6bd363_11 (e : Evidence) :
    review check_06aadd6bd363_11 e = .matched ↔ confirmed check_06aadd6bd363_11 e :=
  matched_iff check_06aadd6bd363_11 e
example : tests check_06aadd6bd363_11 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《荆门市实施《湖北省非物质文化遗产条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017edc5e3c5a1759
原文节选
第十六条（节选）　应当为其代表性传承人设立工作室。
为字限定与同案行为核对
-/
def check_06aadd6bd363_16 : Rule :=
  ⟨"", false, .forParty, "其代表性传承人", "设立", "工作室"⟩
theorem rule_06aadd6bd363_16 (e : Evidence) :
    review check_06aadd6bd363_16 e = .matched ↔ confirmed check_06aadd6bd363_16 e :=
  matched_iff check_06aadd6bd363_16 e
example : tests check_06aadd6bd363_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement

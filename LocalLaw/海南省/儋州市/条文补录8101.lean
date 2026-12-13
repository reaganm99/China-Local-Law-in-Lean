import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《儋州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7
原文节选
第六十三条（节选）　市人大常委会法制工作机构可以对地方性法规有关具体问题的询问进行研究后予以答复，
对字限定与同案行为核对
-/
def check_739ad2d3b121_63 : Rule :=
  ⟨"市人大常委会法制工作机构", true, .regarding, "地方性法规有关具体问题的询问", "进行", "研究后予以答复"⟩
theorem rule_739ad2d3b121_63 (e : Evidence) :
    review check_739ad2d3b121_63 e = .matched ↔ confirmed check_739ad2d3b121_63 e :=
  matched_iff check_739ad2d3b121_63 e
example : tests check_739ad2d3b121_63 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《儋州市矿山生态修复规定》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919e1de4d73fb2
原文节选
第五条（节选）　市人民政府在编制国土空间生态修复规划时，应当将矿山生态修复作为国土空间生态修复规划的重要内容，
将字限定与同案行为核对
-/
def check_8287cffa24ff_5 : Rule :=
  ⟨"市人民政府在编制国土空间生态修复规划时，", false, .object, "矿山生态修复", "作为", "国土空间生态修复规划的重要内容"⟩
theorem rule_8287cffa24ff_5 (e : Evidence) :
    review check_8287cffa24ff_5 e = .matched ↔ confirmed check_8287cffa24ff_5 e :=
  matched_iff check_8287cffa24ff_5 e
example : tests check_8287cffa24ff_5 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement

import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《珠海市律师执业保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e30c1f220c
原文节选
第十七条（节选）　羁押场所应当为律师制作会见笔录提供便利。
为字限定与同案行为核对
-/
def check_13467acd212a_17 : Rule :=
  ⟨"羁押场所", false, .forParty, "律师制作会见笔录", "提供", "便利"⟩
theorem rule_13467acd212a_17 (e : Evidence) :
    review check_13467acd212a_17 e = .matched ↔ confirmed check_13467acd212a_17 e :=
  matched_iff check_13467acd212a_17 e
example : tests check_13467acd212a_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《珠海市防治船舶污染水域条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005c25768a4
原文节选
第十一条（节选）　从事散装液体污染危害性货物水上过驳作业的经营人应当向主管部门提出申请，
向字限定与同案行为核对
-/
def check_0624062ffdf0_11 : Rule :=
  ⟨"从事散装液体污染危害性货物水上过驳作业的经营人", false, .toward, "主管部门", "提出", "申请"⟩
theorem rule_0624062ffdf0_11 (e : Evidence) :
    review check_0624062ffdf0_11 e = .matched ↔ confirmed check_0624062ffdf0_11 e :=
  matched_iff check_0624062ffdf0_11 e
example : tests check_0624062ffdf0_11 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement

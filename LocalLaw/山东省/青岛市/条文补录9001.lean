import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《青岛市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62887b3a090c
原文节选
第二十三条（节选）　承办单位研究办理代表建议、批评和意见过程中，应当主动与代表进行沟通联系，通过走访、调研、座谈等方式，充分听取代表意见，
列明手段与对应事项核对
-/
def check_7c242b95790f_23 : Rule :=
  ⟨"承办单位研究办理代表建议、批评和意见过程中，应当主动与代表进行沟通联系，通过", ["走访", "调研", "座谈"], "方式", "充分听取代表意见"⟩
theorem rule_7c242b95790f_23 (e : Evidence) :
    review check_7c242b95790f_23 e = .listed ↔ matched check_7c242b95790f_23 e :=
  listed_iff check_7c242b95790f_23 e
example : tests check_7c242b95790f_23 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement

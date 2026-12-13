import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《济宁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24c82ee73ebb
原文节选
第七条（节选）　村民委员会通过制定和完善村规民约、建立激励机制、加强宣传教育等方式，发挥村民主体地位和作用，
列明手段与对应事项核对
-/
def check_83908b107ac3_7 : Rule :=
  ⟨"村民委员会通过", ["制定和完善村规民约", "建立激励机制", "加强宣传教育"], "方式", "发挥村民主体地位和作用"⟩
theorem rule_83908b107ac3_7 (e : Evidence) :
    review check_83908b107ac3_7 e = .listed ↔ matched check_83908b107ac3_7 e :=
  listed_iff check_83908b107ac3_7 e
example : tests check_83908b107ac3_7 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement

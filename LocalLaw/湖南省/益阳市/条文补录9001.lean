import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《益阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3c5a0b37929
原文节选
第四条（节选）　市人民代表大会及其常务委员会制定地方性法规应当坚持科学立法、民主立法、依法立法，通过制定、修改、废止和解释地方性法规等形式，发挥地方性法规的实施性、补充性、探索性作用，
列明手段与对应事项核对
-/
def check_239aa8b2b51d_4 : Rule :=
  ⟨"市人民代表大会及其常务委员会制定地方性法规应当坚持科学立法、民主立法、依法立法，通过", ["制定", "修改", "废止和解释地方性法规"], "形式", "发挥地方性法规的实施性、补充性、探索性作用"⟩
theorem rule_239aa8b2b51d_4 (e : Evidence) :
    review check_239aa8b2b51d_4 e = .listed ↔ matched check_239aa8b2b51d_4 e :=
  listed_iff check_239aa8b2b51d_4 e
example : tests check_239aa8b2b51d_4 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement

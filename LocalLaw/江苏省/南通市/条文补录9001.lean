import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《南通市人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86f2c174964
原文节选
第十六条（节选）　市人民代表大会有关专门委员会、常务委员会有关工作机构审议、研究代表议案，应当通过走访、调研、座谈等方式听取提出议案的代表以及有关方面代表的意见，
办理要求中的列举方式核对
-/
def check_c2046ba81427_16 : Rule :=
  ⟨"市人民代表大会有关专门委员会、常务委员会有关工作机构审议、研究代表议案，应当通过", ["走访", "调研", "座谈"], "方式", "听取提出议案的代表以及有关方面代表的意见"⟩
theorem rule_c2046ba81427_16 (e : Evidence) :
    review check_c2046ba81427_16 e = .listed ↔ matched check_c2046ba81427_16 e :=
  listed_iff check_c2046ba81427_16 e
example : tests check_c2046ba81427_16 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《南通市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61cd4ff55de5
原文节选
第八条（节选）　市人民代表大会及其常务委员会坚持科学立法、民主立法、依法立法，通过制定、修改、废止和解释等形式，增强立法的系统性、整体性、协同性、时效性，
列明手段与对应事项核对
-/
def check_87603b381bc0_8 : Rule :=
  ⟨"市人民代表大会及其常务委员会坚持科学立法、民主立法、依法立法，通过", ["制定", "修改", "废止和解释"], "形式", "增强立法的系统性、整体性、协同性、时效性"⟩
theorem rule_87603b381bc0_8 (e : Evidence) :
    review check_87603b381bc0_8 e = .listed ↔ matched check_87603b381bc0_8 e :=
  listed_iff check_87603b381bc0_8 e
example : tests check_87603b381bc0_8 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement

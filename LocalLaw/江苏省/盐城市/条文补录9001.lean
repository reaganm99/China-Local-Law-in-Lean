import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第三十三条（节选）　市、县（市、区）人民政府支持社会力量举办养老机构，或者通过委托管理、承包、合资、合作等方式运营政府投资建设的养老机构。
列明手段与对应事项核对
-/
def check_b2f8fe3a0bd9_33 : Rule :=
  ⟨"市、县（市、区）人民政府支持社会力量举办养老机构，或者通过", ["委托管理", "承包", "合资", "合作"], "方式", "运营政府投资建设的养老机构"⟩
theorem rule_b2f8fe3a0bd9_33 (e : Evidence) :
    review check_b2f8fe3a0bd9_33 e = .listed ↔ matched check_b2f8fe3a0bd9_33 e :=
  listed_iff check_b2f8fe3a0bd9_33 e
example : tests check_b2f8fe3a0bd9_33 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文节选
第十一条（节选）　市人民代表大会及其常务委员会坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等形式，增强立法的系统性、整体性、协同性、时效性，
列明手段与对应事项核对
-/
def check_3cc0e546483a_11 : Rule :=
  ⟨"市人民代表大会及其常务委员会坚持科学立法、民主立法、依法立法，通过", ["制定", "修改", "废止", "解释地方性法规"], "形式", "增强立法的系统性、整体性、协同性、时效性"⟩
theorem rule_3cc0e546483a_11 (e : Evidence) :
    review check_3cc0e546483a_11 e = .listed ↔ matched check_3cc0e546483a_11 e :=
  listed_iff check_3cc0e546483a_11 e
example : tests check_3cc0e546483a_11 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement

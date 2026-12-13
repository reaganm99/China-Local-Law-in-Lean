import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《平凉市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d41019203006d1d19c5
原文节选
第三条（节选）　市人民代表大会及其常务委员会加强对立法工作的组织协调，坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等形式，采用聘请立法顾问、建立基层立法联系点、设立立法研究咨询基地等办法和措施，
列明手段与对应事项核对
-/
def check_3b295c1678ae_3 : Rule :=
  ⟨"市人民代表大会及其常务委员会加强对立法工作的组织协调，坚持科学立法、民主立法、依法立法，通过", ["制定", "修改", "废止", "解释地方性法规"], "形式", "采用聘请立法顾问、建立基层立法联系点、设立立法研究咨询基地等办法和措施"⟩
theorem rule_3b295c1678ae_3 (e : Evidence) :
    review check_3b295c1678ae_3 e = .listed ↔ matched check_3b295c1678ae_3 e :=
  listed_iff check_3b295c1678ae_3 e
example : tests check_3b295c1678ae_3 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement

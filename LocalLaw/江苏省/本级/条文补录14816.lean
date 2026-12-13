import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《江苏省企业技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c84ec10931
原文节选
第二十五条（节选）　建立完善小微企业技术进步贷款补偿机制，通过风险补偿、贷款增量补偿、贴息等方式，鼓励和引导金融机构增加小微企业技术进步贷款投放。
列明手段与对应事项核对
-/
def check_7dea78ae7455_25 : Rule :=
  ⟨"建立完善小微企业技术进步贷款补偿机制，通过", ["风险补偿", "贷款增量补偿", "贴息"], "方式", "鼓励和引导金融机构增加小微企业技术进步贷款投放"⟩
theorem rule_7dea78ae7455_25 (e : Evidence) :
    review check_7dea78ae7455_25 e = .listed ↔ matched check_7dea78ae7455_25 e :=
  listed_iff check_7dea78ae7455_25 e
example : tests check_7dea78ae7455_25 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement

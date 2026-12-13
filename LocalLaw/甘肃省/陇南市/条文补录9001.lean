import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《陇南市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b502837df4eba
原文节选
第四十四条（节选）　市、县（区）人民代表大会常务委员会应当通过听取和审议专项工作报告、开展执法检查等方式，加强对人民政府开展和美乡村建设工作情况和本条例执行情况的监督。
办理要求中的列举方式核对
-/
def check_a64400ca802b_44 : Rule :=
  ⟨"市、县（区）人民代表大会常务委员会应当通过", ["听取和审议专项工作报告", "开展执法检查"], "方式", "加强对人民政府开展和美乡村建设工作情况和本条例执行情况的监督"⟩
theorem rule_a64400ca802b_44 (e : Evidence) :
    review check_a64400ca802b_44 e = .listed ↔ matched check_a64400ca802b_44 e :=
  listed_iff check_a64400ca802b_44 e
example : tests check_a64400ca802b_44 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement

import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《遵义市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967a85d8623d04
原文节选
第七条（节选）　市人民代表大会常务委员会通过立法项目库、年度立法计划等形式，加强对立法工作的统筹安排。
列明手段与对应事项核对
-/
def check_125278d274f5_7 : Rule :=
  ⟨"市人民代表大会常务委员会通过", ["立法项目库", "年度立法计划"], "形式", "加强对立法工作的统筹安排"⟩
theorem rule_125278d274f5_7 (e : Evidence) :
    review check_125278d274f5_7 e = .listed ↔ matched check_125278d274f5_7 e :=
  listed_iff check_125278d274f5_7 e
example : tests check_125278d274f5_7 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement

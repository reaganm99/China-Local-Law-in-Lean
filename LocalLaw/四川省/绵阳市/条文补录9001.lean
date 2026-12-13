import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《绵阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d04194d7fd4
原文节选
第十一条（节选）　市人民代表大会常务委员会通过立法规划、年度立法计划等形式统筹安排全市立法工作。
列明手段与对应事项核对
-/
def check_72594047bd5b_11 : Rule :=
  ⟨"市人民代表大会常务委员会通过", ["立法规划", "年度立法计划"], "形式", "统筹安排全市立法工作"⟩
theorem rule_72594047bd5b_11 (e : Evidence) :
    review check_72594047bd5b_11 e = .listed ↔ matched check_72594047bd5b_11 e :=
  listed_iff check_72594047bd5b_11 e
example : tests check_72594047bd5b_11 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《绵阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042688c085fdc
原文节选
第十一条（节选）　（六）文明祭祀，以植树、献花等方式开展祭祀活动；
列明手段与对应事项核对
-/
def check_b44bda08991f_11 : Rule :=
  ⟨"（六）文明祭祀，以", ["植树", "献花"], "方式", "开展祭祀活动"⟩
theorem rule_b44bda08991f_11 (e : Evidence) :
    review check_b44bda08991f_11 e = .listed ↔ matched check_b44bda08991f_11 e :=
  listed_iff check_b44bda08991f_11 e
example : tests check_b44bda08991f_11 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement

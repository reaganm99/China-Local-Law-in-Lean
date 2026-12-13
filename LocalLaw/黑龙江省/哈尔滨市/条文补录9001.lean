import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第十六条（节选）　常务委员会通过立法规划、年度立法计划等形式，加强对地方立法工作的统筹安排，
列明手段与对应事项核对
-/
def check_bfd4409ecff7_16 : Rule :=
  ⟨"常务委员会通过", ["立法规划", "年度立法计划"], "形式", "加强对地方立法工作的统筹安排"⟩
theorem rule_bfd4409ecff7_16 (e : Evidence) :
    review check_bfd4409ecff7_16 e = .listed ↔ matched check_bfd4409ecff7_16 e :=
  listed_iff check_bfd4409ecff7_16 e
example : tests check_bfd4409ecff7_16 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《哈尔滨市学生身心健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0050d9d64e76
原文节选
第十五条（节选）　市、区县（市）人民政府应当通过完善政策扶持、优化资源配置、搭建交流平台等方式，培育田径、球类、冰雪等体育特色学校。
办理要求中的列举方式核对
-/
def check_a8eb9c3d8121_15 : Rule :=
  ⟨"市、区县（市）人民政府应当通过", ["完善政策扶持", "优化资源配置", "搭建交流平台"], "方式", "培育田径、球类、冰雪等体育特色学校"⟩
theorem rule_a8eb9c3d8121_15 (e : Evidence) :
    review check_a8eb9c3d8121_15 e = .listed ↔ matched check_a8eb9c3d8121_15 e :=
  listed_iff check_a8eb9c3d8121_15 e
example : tests check_a8eb9c3d8121_15 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement

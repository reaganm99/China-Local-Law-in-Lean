import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第十条（节选）　常务委员会通过立法规划和年度立法计划、专项立法计划等形式，加强对立法工作的统筹安排。
列明手段与对应事项核对
-/
def check_a43a4efdddf9_10 : Rule :=
  ⟨"常务委员会通过", ["立法规划和年度立法计划", "专项立法计划"], "形式", "加强对立法工作的统筹安排"⟩
theorem rule_a43a4efdddf9_10 (e : Evidence) :
    review check_a43a4efdddf9_10 e = .listed ↔ matched check_a43a4efdddf9_10 e :=
  listed_iff check_a43a4efdddf9_10 e
example : tests check_a43a4efdddf9_10 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《霍尔果斯经济开发区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e4f7d7965dc
原文节选
第三十五条（节选）　开发区设立开发建设投资公司以及其他投资开发主体，通过发行企业债券、中期票据等方式募集资金，
列明手段与对应事项核对
-/
def check_8dbf4e1cf7ea_35 : Rule :=
  ⟨"开发区设立开发建设投资公司以及其他投资开发主体，通过", ["发行企业债券", "中期票据"], "方式", "募集资金"⟩
theorem rule_8dbf4e1cf7ea_35 (e : Evidence) :
    review check_8dbf4e1cf7ea_35 e = .listed ↔ matched check_8dbf4e1cf7ea_35 e :=
  listed_iff check_8dbf4e1cf7ea_35 e
example : tests check_8dbf4e1cf7ea_35 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement

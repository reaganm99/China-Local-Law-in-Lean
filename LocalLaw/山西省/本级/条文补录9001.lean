import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《山西省平遥古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ad82b6ef50de6
原文节选
第六条（节选）　鼓励公民、法人和其他组织通过捐赠、投资、设立公益性基金等方式提供资金支持，
列明手段与对应事项核对
-/
def check_5b7b12dccc7e_6 : Rule :=
  ⟨"鼓励公民、法人和其他组织通过", ["捐赠", "投资", "设立公益性基金"], "方式", "提供资金支持"⟩
theorem rule_5b7b12dccc7e_6 (e : Evidence) :
    review check_5b7b12dccc7e_6 e = .listed ↔ matched check_5b7b12dccc7e_6 e :=
  listed_iff check_5b7b12dccc7e_6 e
example : tests check_5b7b12dccc7e_6 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《山西省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831cf01dc253c
原文节选
第六条（节选）　鼓励社会力量通过捐赠、资助、志愿服务等方式，参与和支持档案事业发展。
列明手段与对应事项核对
-/
def check_41982529919a_6 : Rule :=
  ⟨"鼓励社会力量通过", ["捐赠", "资助", "志愿服务"], "方式", "参与和支持档案事业发展"⟩
theorem rule_41982529919a_6 (e : Evidence) :
    review check_41982529919a_6 e = .listed ↔ matched check_41982529919a_6 e :=
  listed_iff check_41982529919a_6 e
example : tests check_41982529919a_6 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《山西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a630a77e4529e
原文节选
第十一条（节选）　河道整治应当因地制宜采取河道清障、清淤疏浚、岸坡整治、堤防加固等措施，增强河道防洪能力，
列明手段与对应事项核对
-/
def check_5fd285067b00_11 : Rule :=
  ⟨"河道整治应当因地制宜采取", ["河道清障", "清淤疏浚", "岸坡整治", "堤防加固"], "措施", "增强河道防洪能力"⟩
theorem rule_5fd285067b00_11 (e : Evidence) :
    review check_5fd285067b00_11 e = .listed ↔ matched check_5fd285067b00_11 e :=
  listed_iff check_5fd285067b00_11 e
example : tests check_5fd285067b00_11 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《山西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a01830ccb777f13ff
原文节选
第十九条（节选）　（三）通过招录、招聘等方式录用工作人员；
列明手段与对应事项核对
-/
def check_6a9c7b1d79ed_19 : Rule :=
  ⟨"（三）通过", ["招录", "招聘"], "方式", "录用工作人员"⟩
theorem rule_6a9c7b1d79ed_19 (e : Evidence) :
    review check_6a9c7b1d79ed_19 e = .listed ↔ matched check_6a9c7b1d79ed_19 e :=
  listed_iff check_6a9c7b1d79ed_19 e
example : tests check_6a9c7b1d79ed_19 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement

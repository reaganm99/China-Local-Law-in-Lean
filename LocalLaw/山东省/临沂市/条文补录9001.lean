import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文节选
第三十一条（节选）　（二）依托居家养老服务中心、老年人日间照料中心等，采取上门服务、日间托管等方式，为老年人提供生活照料服务；
列明手段与对应事项核对
-/
def check_dfa819ccc36d_31 : Rule :=
  ⟨"（二）依托居家养老服务中心、老年人日间照料中心等，采取", ["上门服务", "日间托管"], "方式", "为老年人提供生活照料服务"⟩
theorem rule_dfa819ccc36d_31 (e : Evidence) :
    review check_dfa819ccc36d_31 e = .listed ↔ matched check_dfa819ccc36d_31 e :=
  listed_iff check_dfa819ccc36d_31 e
example : tests check_dfa819ccc36d_31 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《临沂市普惠金融服务乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c5498129f55e1
原文节选
第十一条（节选）　市、县（区）地方金融主管部门应当会同中央金融管理部门驻临沂机构，引导金融机构以提供财务顾问、融资策划、信贷支持等方式，为村庄的规划建设、人居环境整治和产业发展提供服务，
列明手段与对应事项核对
-/
def check_3fefb085defd_11 : Rule :=
  ⟨"市、县（区）地方金融主管部门应当会同中央金融管理部门驻临沂机构，引导金融机构以", ["提供财务顾问", "融资策划", "信贷支持"], "方式", "为村庄的规划建设、人居环境整治和产业发展提供服务"⟩
theorem rule_3fefb085defd_11 (e : Evidence) :
    review check_3fefb085defd_11 e = .listed ↔ matched check_3fefb085defd_11 e :=
  listed_iff check_3fefb085defd_11 e
example : tests check_3fefb085defd_11 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《临沂市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3583bcd63329
原文节选
第十九条（节选）　（二）建筑与小区建设应当采取屋顶绿化、雨水调蓄与收集利用等措施，提高雨水的积存、蓄滞和利用能力；
办理要求中的列举方式核对
-/
def check_8e079a8d6a6a_19 : Rule :=
  ⟨"（二）建筑与小区建设应当采取", ["屋顶绿化", "雨水调蓄与收集利用"], "措施", "提高雨水的积存、蓄滞和利用能力"⟩
theorem rule_8e079a8d6a6a_19 (e : Evidence) :
    review check_8e079a8d6a6a_19 e = .listed ↔ matched check_8e079a8d6a6a_19 e :=
  listed_iff check_8e079a8d6a6a_19 e
example : tests check_8e079a8d6a6a_19 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《临沂市红色文化保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d695421099d
原文节选
第八条（节选）　鼓励单位和个人以投资、捐助、捐赠、志愿服务、技术支持等方式参与红色文化保护与传承工作。
列明手段与对应事项核对
-/
def check_8f262eb76525_8 : Rule :=
  ⟨"鼓励单位和个人以", ["投资", "捐助", "捐赠", "志愿服务", "技术支持"], "方式", "参与红色文化保护与传承工作"⟩
theorem rule_8f262eb76525_8 (e : Evidence) :
    review check_8f262eb76525_8 e = .listed ↔ matched check_8f262eb76525_8 e :=
  listed_iff check_8f262eb76525_8 e
example : tests check_8f262eb76525_8 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement

import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《大同市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019407389e4b272b
原文节选
第十七条（节选）　城镇污水处理设施由排水与污水处理主管部门通过招标投标、委托等方式确定符合条件的设施维护运营单位负责运营管理。
列明手段与对应事项核对
-/
def check_81893798a640_17 : Rule :=
  ⟨"城镇污水处理设施由排水与污水处理主管部门通过", ["招标投标", "委托"], "方式", "确定符合条件的设施维护运营单位负责运营管理"⟩
theorem rule_81893798a640_17 (e : Evidence) :
    review check_81893798a640_17 e = .listed ↔ matched check_81893798a640_17 e :=
  listed_iff check_81893798a640_17 e
example : tests check_81893798a640_17 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《大同市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b680a006bf8
原文节选
第七条（节选）　鼓励社会力量通过捐赠、资助、志愿服务等方式，参与和支持档案事业发展。
列明手段与对应事项核对
-/
def check_ce4ce292a7cb_7 : Rule :=
  ⟨"鼓励社会力量通过", ["捐赠", "资助", "志愿服务"], "方式", "参与和支持档案事业发展"⟩
theorem rule_ce4ce292a7cb_7 (e : Evidence) :
    review check_ce4ce292a7cb_7 e = .listed ↔ matched check_ce4ce292a7cb_7 e :=
  listed_iff check_ce4ce292a7cb_7 e
example : tests check_ce4ce292a7cb_7 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《大同市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b680a006bf8
原文节选
第二十四条（节选）　鼓励、支持有条件的村围绕文化振兴和基层治理等方面，通过编写村史村志、陈列展示等方式，加强档案信息资源的开发利用，
列明手段与对应事项核对
-/
def check_ce4ce292a7cb_24 : Rule :=
  ⟨"鼓励、支持有条件的村围绕文化振兴和基层治理等方面，通过", ["编写村史村志", "陈列展示"], "方式", "加强档案信息资源的开发利用"⟩
theorem rule_ce4ce292a7cb_24 (e : Evidence) :
    review check_ce4ce292a7cb_24 e = .listed ↔ matched check_ce4ce292a7cb_24 e :=
  listed_iff check_ce4ce292a7cb_24 e
example : tests check_ce4ce292a7cb_24 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement

import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《海东市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2681d76309aa
原文节选
第三条（节选）　本条例所称城市管理，是指市、县（区）人民政府及其有关部门对城市规划实施、市容环境卫生、市政公用设施、道路交通、园林绿化、环境保护、公共空间、河道等公共事务和秩序实施管理、服务的活动。
定义的属类与限定语核对
-/
def check_acc75c4018f7_3 : Rule :=
  ⟨"城市管理", "市、县（区）人民政府及其有关部门对城市规划实施、市容环境卫生、市政公用设施、道路交通、园林绿化、环境保护、公共空间、河道等公共事务和秩序实施管理、服务", "活动", []⟩
theorem rule_acc75c4018f7_3 (e : Evidence) :
    review check_acc75c4018f7_3 e = .matched ↔ fits check_acc75c4018f7_3 e :=
  matched_iff check_acc75c4018f7_3 e
example : tests check_acc75c4018f7_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《海东市移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173bc5f79d624c1
原文节选
第三条（节选）　本条例所称移风易俗，是指根据社会主义核心价值观和国家有关政策，逐步摒除陈规陋习、改变不良风俗习惯的活动。
定义的属类与限定语核对
-/
def check_80f7b6d93112_3 : Rule :=
  ⟨"移风易俗", "根据社会主义核心价值观和国家有关政策，逐步摒除陈规陋习、改变不良风俗习惯", "活动", []⟩
theorem rule_80f7b6d93112_3 (e : Evidence) :
    review check_80f7b6d93112_3 e = .matched ↔ fits check_80f7b6d93112_3 e :=
  matched_iff check_80f7b6d93112_3 e
example : tests check_80f7b6d93112_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement

import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《呼和浩特市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf2e23b12409
原文节选
第三条（节选）　本条例所称供热，是指利用热电联产、区域锅炉等所产生的蒸汽、热水和工业余热、地热等热源，通过管网为热用户有偿提供生产、生活用热的行为。
定义的属类与限定语核对
-/
def check_56ef24c27cfe_3 : Rule :=
  ⟨"供热", "利用热电联产、区域锅炉等所产生的蒸汽、热水和工业余热、地热等热源，通过管网为热用户有偿提供生产、生活用热", "行为", []⟩
theorem rule_56ef24c27cfe_3 (e : Evidence) :
    review check_56ef24c27cfe_3 e = .matched ↔ fits check_56ef24c27cfe_3 e :=
  matched_iff check_56ef24c27cfe_3 e
example : tests check_56ef24c27cfe_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《呼和浩特市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128917e9a4826
原文节选
第三条（节选）　本条例所称城市公共汽车客运，是指在本市城市规划区内利用城市公共汽车及相关客运服务设施，依照规定的线路、时间、站点和票价运营，为公众提供客运服务的活动。
定义的属类与限定语核对
-/
def check_207b63113ee8_3 : Rule :=
  ⟨"城市公共汽车客运", "在本市城市规划区内利用城市公共汽车及相关客运服务设施，依照规定的线路、时间、站点和票价运营，为公众提供客运服务", "活动", []⟩
theorem rule_207b63113ee8_3 (e : Evidence) :
    review check_207b63113ee8_3 e = .matched ↔ fits check_207b63113ee8_3 e :=
  matched_iff check_207b63113ee8_3 e
example : tests check_207b63113ee8_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《呼和浩特市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2d72ad910e65
原文节选
第二条（节选）　本条例所称排水，是指对城市产业废水、生活污水（以下统称污水）和雨水的接纳、输送、处理、排放及对其附属设施管理的行为。
定义的属类与限定语核对
-/
def check_8b736f9ce5ff_2 : Rule :=
  ⟨"排水", "对城市产业废水、生活污水（以下统称污水）和雨水的接纳、输送、处理、排放及对其附属设施管理", "行为", []⟩
theorem rule_8b736f9ce5ff_2 (e : Evidence) :
    review check_8b736f9ce5ff_2 e = .matched ↔ fits check_8b736f9ce5ff_2 e :=
  matched_iff check_8b736f9ce5ff_2 e
example : tests check_8b736f9ce5ff_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《呼和浩特市基本菜田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dd8b6712c
原文节选
第三条（节选）　本条例所称基本菜田，是指市人民政府依据基本菜田保护区规划划定的常年从事蔬菜生产的耕地。
定义的属类与限定语核对
-/
def check_e87c20c9ba9e_3 : Rule :=
  ⟨"基本菜田", "市人民政府依据基本菜田保护区规划划定的常年从事蔬菜生产", "耕地", []⟩
theorem rule_e87c20c9ba9e_3 (e : Evidence) :
    review check_e87c20c9ba9e_3 e = .matched ↔ fits check_e87c20c9ba9e_3 e :=
  matched_iff check_e87c20c9ba9e_3 e
example : tests check_e87c20c9ba9e_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement

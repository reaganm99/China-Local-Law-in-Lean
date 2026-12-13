import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《太原市东西山绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ac2e53744
原文节选
第二十六条（节选）　在东西山绿化范围内，未经批准不得挖砂、取土、开山采石、采矿、烧石灰以及进行石料加工。
明示同意或批准门槛核对
-/
def check_12753e8c963d_26 : Rule :=
  ⟨"在东西山绿化范围内，未经批准不得", "", (some .approval), false, "挖砂、取土、开山采石、采矿、烧石灰以及进行石料加工"⟩
theorem rule_12753e8c963d_26 (e : Evidence) :
    review check_12753e8c963d_26 e = .triggered ↔ triggered check_12753e8c963d_26 e :=
  triggered_iff check_12753e8c963d_26 e
example : tests check_12753e8c963d_26 =
    [.triggered, .triggered, .triggered, .notTriggered, .pending, .outside, .pending, .notTriggered, .pending,
     .notTriggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《太原市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
原文节选
第五十条（节选）　从事街道清扫、生活垃圾清运、公共厕所管理等环境卫生服务的经营者，不得擅自停业；
擅自行为禁止核对
-/
def check_978e1ca95937_50 : Rule :=
  ⟨"从事街道清扫、生活垃圾清运、公共厕所管理等环境卫生服务的经营者，不得擅自", "", none, true, "停业"⟩
theorem rule_978e1ca95937_50 (e : Evidence) :
    review check_978e1ca95937_50 e = .triggered ↔ triggered check_978e1ca95937_50 e :=
  triggered_iff check_978e1ca95937_50 e
example : tests check_978e1ca95937_50 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《太原市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287169112f7d
原文节选
第十四条（节选）　遗体的运送、防腐、整容存放、火化等，一律由殡仪馆等殡仪服务单位承办，未经市民政主管部门批准，其他任何单位和个人不得从事经营性殡仪服务业务。
明示同意或批准门槛核对
-/
def check_da2ff37411b1_14 : Rule :=
  ⟨"遗体的运送、防腐、整容存放、火化等，一律由殡仪馆等殡仪服务单位承办，未经市民政主管部门批准，其他任何单位和个人不得", "市民政主管部门", (some .approval), false, "从事经营性殡仪服务业务"⟩
theorem rule_da2ff37411b1_14 (e : Evidence) :
    review check_da2ff37411b1_14 e = .triggered ↔ triggered check_da2ff37411b1_14 e :=
  triggered_iff check_da2ff37411b1_14 e
example : tests check_da2ff37411b1_14 =
    [.triggered, .triggered, .triggered, .notTriggered, .pending, .outside, .pending, .notTriggered, .pending,
     .notTriggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement

import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《邯郸市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815d0255696
原文节选
第五十条（节选）　建筑物室外标高不得擅自抬高。
擅自行为禁止核对
-/
def check_9bed9089730c_50 : Rule :=
  ⟨"建筑物室外标高不得擅自", "", none, true, "抬高"⟩
theorem rule_9bed9089730c_50 (e : Evidence) :
    review check_9bed9089730c_50 e = .triggered ↔ triggered check_9bed9089730c_50 e :=
  triggered_iff check_9bed9089730c_50 e
example : tests check_9bed9089730c_50 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《邯郸市文物保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286985eb281f
原文节选
第十二条（节选）　本行政区域地下、水域内的文物属国家所有，任何单位和个人不得擅自进行文物勘探和发掘，
擅自行为禁止核对
-/
def check_57bc783eebab_12 : Rule :=
  ⟨"本行政区域地下、水域内的文物属国家所有，任何单位和个人不得擅自", "", none, true, "进行文物勘探和发掘"⟩
theorem rule_57bc783eebab_12 (e : Evidence) :
    review check_57bc783eebab_12 e = .triggered ↔ triggered check_57bc783eebab_12 e :=
  triggered_iff check_57bc783eebab_12 e
example : tests check_57bc783eebab_12 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《邯郸市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128697cc42817
原文节选
第十四条（节选）　未经水行政主管部门批准，任何单位和个人不得改变河流走势，
明示同意或批准门槛核对
-/
def check_5c1e708df34f_14 : Rule :=
  ⟨"未经水行政主管部门批准，任何单位和个人不得", "水行政主管部门", (some .approval), false, "改变河流走势"⟩
theorem rule_5c1e708df34f_14 (e : Evidence) :
    review check_5c1e708df34f_14 e = .triggered ↔ triggered check_5c1e708df34f_14 e :=
  triggered_iff check_5c1e708df34f_14 e
example : tests check_5c1e708df34f_14 =
    [.triggered, .triggered, .triggered, .notTriggered, .pending, .outside, .pending, .notTriggered, .pending,
     .notTriggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement

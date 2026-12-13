import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《云南省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90e7a17f2
原文节选
第九条（节选）　经批准的农村公路规划不得擅自修改，
擅自行为禁止核对
-/
def check_d68e3d3cfcfe_9 : Rule :=
  ⟨"经批准的农村公路规划不得擅自", "", none, true, "修改"⟩
theorem rule_d68e3d3cfcfe_9 (e : Evidence) :
    review check_d68e3d3cfcfe_9 e = .triggered ↔ triggered check_d68e3d3cfcfe_9 e :=
  triggered_iff check_d68e3d3cfcfe_9 e
example : tests check_d68e3d3cfcfe_9 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《云南省城市房地产开发交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d46afeb2777fd
原文节选
第二十七条（节选）　承租人不得擅自拆改、扩建所承租的房屋及附属物，
擅自行为禁止核对
-/
def check_0b2ce50a859b_27 : Rule :=
  ⟨"承租人不得擅自", "", none, true, "拆改、扩建所承租的房屋及附属物"⟩
theorem rule_0b2ce50a859b_27 (e : Evidence) :
    review check_0b2ce50a859b_27 e = .triggered ↔ triggered check_0b2ce50a859b_27 e :=
  triggered_iff check_0b2ce50a859b_27 e
example : tests check_0b2ce50a859b_27 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《云南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d67146f8c7f9c
原文节选
第三十七条（节选）　未经档案所有者同意，档案馆不得公布寄存、代管的档案。
明示同意或批准门槛核对
-/
def check_771023c484ae_37 : Rule :=
  ⟨"未经档案所有者同意，档案馆不得", "档案所有者", (some .consent), false, "公布寄存、代管的档案"⟩
theorem rule_771023c484ae_37 (e : Evidence) :
    review check_771023c484ae_37 e = .triggered ↔ triggered check_771023c484ae_37 e :=
  triggered_iff check_771023c484ae_37 e
example : tests check_771023c484ae_37 =
    [.triggered, .triggered, .triggered, .notTriggered, .pending, .outside, .pending, .notTriggered, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered] := by rfl

/- 《云南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01630adc12d33eec
原文节选
第二十五条（节选）　依法设立的界桩、公告牌等标识任何单位和个人不得擅自移动、损坏。
擅自行为禁止核对
-/
def check_9b95c1a0a03f_25 : Rule :=
  ⟨"依法设立的界桩、公告牌等标识任何单位和个人不得擅自", "", none, true, "移动、损坏"⟩
theorem rule_9b95c1a0a03f_25 (e : Evidence) :
    review check_9b95c1a0a03f_25 e = .triggered ↔ triggered check_9b95c1a0a03f_25 e :=
  triggered_iff check_9b95c1a0a03f_25 e
example : tests check_9b95c1a0a03f_25 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement

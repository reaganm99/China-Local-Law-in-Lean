import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《吉林市人民防空工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2240101f2
原文节选
第二十三条（节选）　不得擅自改造人防工程设施，
擅自行为禁止核对
-/
def check_905357760079_23 : Rule :=
  ⟨"不得擅自", "", none, true, "改造人防工程设施"⟩
theorem rule_905357760079_23 (e : Evidence) :
    review check_905357760079_23 e = .triggered ↔ triggered check_905357760079_23 e :=
  triggered_iff check_905357760079_23 e
example : tests check_905357760079_23 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文节选
第五十七条（节选）　任何单位和个人不得擅自迁移、拆除、改动城市功能照明设施，
擅自行为禁止核对
-/
def check_0ecadfda04d0_57 : Rule :=
  ⟨"任何单位和个人不得擅自", "", none, true, "迁移、拆除、改动城市功能照明设施"⟩
theorem rule_0ecadfda04d0_57 (e : Evidence) :
    review check_0ecadfda04d0_57 e = .triggered ↔ triggered check_0ecadfda04d0_57 e :=
  triggered_iff check_0ecadfda04d0_57 e
example : tests check_0ecadfda04d0_57 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement

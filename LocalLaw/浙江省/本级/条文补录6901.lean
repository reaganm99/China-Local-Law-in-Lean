import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《浙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632
原文节选
第三十六条（节选）　任何单位不得擅自提高收费标准、扩大收费范围，
擅自行为禁止核对
-/
def check_fd3f4ddfd8a6_36 : Rule :=
  ⟨"任何单位不得擅自", "", none, true, "提高收费标准、扩大收费范围"⟩
theorem rule_fd3f4ddfd8a6_36 (e : Evidence) :
    review check_fd3f4ddfd8a6_36 e = .triggered ↔ triggered check_fd3f4ddfd8a6_36 e :=
  triggered_iff check_fd3f4ddfd8a6_36 e
example : tests check_fd3f4ddfd8a6_36 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《浙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064ef3a70097b
原文节选
第三十六条（节选）　城市、镇国土空间详细规划、专项规划中确定的环境卫生设施用地，任何单位和个人不得擅自调整。
擅自行为禁止核对
-/
def check_6d2c6d399ac6_36 : Rule :=
  ⟨"城市、镇国土空间详细规划、专项规划中确定的环境卫生设施用地，任何单位和个人不得擅自", "", none, true, "调整"⟩
theorem rule_6d2c6d399ac6_36 (e : Evidence) :
    review check_6d2c6d399ac6_36 e = .triggered ↔ triggered check_6d2c6d399ac6_36 e :=
  triggered_iff check_6d2c6d399ac6_36 e
example : tests check_6d2c6d399ac6_36 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement

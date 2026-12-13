import LocalLaw.NoUnilateral

/- 仅判断节选中的禁止条件是否同时出现。明示的同意或批准与是否属于擅自实施另行核实。
未触发本项不表示行为获准。不推断其他要求及法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NoUnilateral

/- 《宿州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534b5fb2d4f
原文节选
第八条（节选）　市公园体系建设和保护专项规划经市人民政府批准后不得擅自变更；
擅自行为禁止核对
-/
def check_ad63e44c3c02_8 : Rule :=
  ⟨"市公园体系建设和保护专项规划经市人民政府批准后不得擅自", "", none, true, "变更"⟩
theorem rule_ad63e44c3c02_8 (e : Evidence) :
    review check_ad63e44c3c02_8 e = .triggered ↔ triggered check_ad63e44c3c02_8 e :=
  triggered_iff check_ad63e44c3c02_8 e
example : tests check_ad63e44c3c02_8 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《宿州市市容治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc62473430857
原文节选
第十三条（节选）　任何单位和个人不得擅自在街道两侧和公共场地堆放物料，
擅自行为禁止核对
-/
def check_14f988fc7124_13 : Rule :=
  ⟨"任何单位和个人不得擅自", "", none, true, "在街道两侧和公共场地堆放物料"⟩
theorem rule_14f988fc7124_13 (e : Evidence) :
    review check_14f988fc7124_13 e = .triggered ↔ triggered check_14f988fc7124_13 e :=
  triggered_iff check_14f988fc7124_13 e
example : tests check_14f988fc7124_13 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

/- 《宿州市市容治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc62473430857
原文节选
第二十二条（节选）　任何单位和个人不得擅自在城市水域设置网、箱和娱（游）乐设施，
擅自行为禁止核对
-/
def check_14f988fc7124_22 : Rule :=
  ⟨"任何单位和个人不得擅自", "", none, true, "在城市水域设置网、箱和娱（游）乐设施"⟩
theorem rule_14f988fc7124_22 (e : Evidence) :
    review check_14f988fc7124_22 e = .triggered ↔ triggered check_14f988fc7124_22 e :=
  triggered_iff check_14f988fc7124_22 e
example : tests check_14f988fc7124_22 =
    [.triggered, .notTriggered, .pending, .triggered, .triggered, .outside, .pending, .notTriggered, .pending,
     .triggered, .triggered, .triggered, .triggered, .triggered] := by rfl

end LocalLaw.Supplement

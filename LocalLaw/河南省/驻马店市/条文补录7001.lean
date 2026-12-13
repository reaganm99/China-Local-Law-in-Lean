import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《驻马店市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818deb3d0b76
原文节选
第二十七条（节选）　城市公共汽车客运车辆在运营途中出现故障不能继续正常行驶时，驾驶员、乘务员应当向乘客说明原因，并及时报告客运经营者，安排乘客免费改乘同线路后序车辆或者采取其他有效措施进行疏导。
事项发生阶段核对
-/
def check_a33f5a33cc2b_27 : Rule :=
  ⟨"城市公共汽车客运车辆在运营途中出现故障不能继续正常行驶", .during, "驾驶员、乘务员", .duty, "向乘客说明原因，并及时报告客运经营者，安排乘客免费改乘同线路后序车辆或者采取其他有效措施进行疏导"⟩
theorem rule_a33f5a33cc2b_27 (e : Evidence) :
    (review check_a33f5a33cc2b_27 e = .missing ∨ review check_a33f5a33cc2b_27 e = .prohibited) ↔
    conflict check_a33f5a33cc2b_27 e := conflict_iff check_a33f5a33cc2b_27 e
example : tests check_a33f5a33cc2b_27 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《驻马店市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a4565d0a6f2a
原文节选
第十三条（节选）　燃气管道建设过程中，需要连接其他权属单位燃气管道的，燃气经营者应当在保障现有用户权益的基础上协商解决。
条件与规范方向核对
-/
def check_7a125f218c58_13 : Rule :=
  ⟨"燃气管道建设过程中，需要连接其他权属单位燃气管道", .condition, "燃气经营者", .duty, "在保障现有用户权益的基础上协商解决"⟩
theorem rule_7a125f218c58_13 (e : Evidence) :
    (review check_7a125f218c58_13 e = .missing ∨ review check_7a125f218c58_13 e = .prohibited) ↔
    conflict check_7a125f218c58_13 e := conflict_iff check_7a125f218c58_13 e
example : tests check_7a125f218c58_13 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement

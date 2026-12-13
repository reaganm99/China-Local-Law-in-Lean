import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《日照市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a0186352cad5a2610
原文节选
第十六条（节选）　热线工作机构和承办单位的工作人员以及其他参与热线事项办理的工作人员存在态度生硬、作风粗暴、敷衍塞责等行为的，服务对象有权投诉、举报。
条件与规范方向核对
-/
def check_7cec47f9997d_16 : Rule :=
  ⟨"热线工作机构和承办单位的工作人员以及其他参与热线事项办理的工作人员存在态度生硬、作风粗暴、敷衍塞责等行为", .condition, "服务对象", .right, "投诉、举报"⟩
theorem rule_7cec47f9997d_16 (e : Evidence) :
    (review check_7cec47f9997d_16 e = .missing ∨ review check_7cec47f9997d_16 e = .prohibited) ↔
    conflict check_7cec47f9997d_16 e := conflict_iff check_7cec47f9997d_16 e
example : tests check_7cec47f9997d_16 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《日照市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017587b03a2d530c
原文节选
第二十三条（节选）　因特殊情况不能避开的，应当尽可能依法实施原址保护；
条件与规范方向核对
-/
def check_02008b6a3c1d_23 : Rule :=
  ⟨"因特殊情况不能避开", .condition, "", .duty, "尽可能依法实施原址保护"⟩
theorem rule_02008b6a3c1d_23 (e : Evidence) :
    (review check_02008b6a3c1d_23 e = .missing ∨ review check_02008b6a3c1d_23 e = .prohibited) ↔
    conflict check_02008b6a3c1d_23 e := conflict_iff check_02008b6a3c1d_23 e
example : tests check_02008b6a3c1d_23 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement

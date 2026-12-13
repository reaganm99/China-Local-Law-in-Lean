import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《亳州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf6685620ff0
原文节选
第三十一条（节选）　无专项维修基金的老旧住宅小区或者专项维修资金账户余额低于首次交存百分之三十的，街道办事处（乡镇人民政府）应当引导业主通过召开业主大会交存、续筹、业主约定分摊、使用公共收益补充等方式筹措专项维修资金。
条件与规范方向核对
-/
def check_fc821af5943a_31 : Rule :=
  ⟨"无专项维修基金的老旧住宅小区或者专项维修资金账户余额低于首次交存百分之三十", .condition, "街道办事处（乡镇人民政府）", .duty, "引导业主通过召开业主大会交存、续筹、业主约定分摊、使用公共收益补充等方式筹措专项维修资金"⟩
theorem rule_fc821af5943a_31 (e : Evidence) :
    (review check_fc821af5943a_31 e = .missing ∨ review check_fc821af5943a_31 e = .prohibited) ↔
    conflict check_fc821af5943a_31 e := conflict_iff check_fc821af5943a_31 e
example : tests check_fc821af5943a_31 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement

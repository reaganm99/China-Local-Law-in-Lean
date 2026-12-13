import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第七十七条（节选）　未建立维修资金或者已建立维修资金但续筹不足时，出现需要分摊维修费用的情形的，应当由维修涉及范围内共有或者共用关系的业主按照各自拥有房屋专有面积承担。
条件与规范方向核对
-/
def check_653562bb8a03_77 : Rule :=
  ⟨"未建立维修资金或者已建立维修资金但续筹不足时，出现需要分摊维修费用的情形", .condition, "", .duty, "由维修涉及范围内共有或者共用关系的业主按照各自拥有房屋专有面积承担"⟩
theorem rule_653562bb8a03_77 (e : Evidence) :
    (review check_653562bb8a03_77 e = .missing ∨ review check_653562bb8a03_77 e = .prohibited) ↔
    conflict check_653562bb8a03_77 e := conflict_iff check_653562bb8a03_77 e
example : tests check_653562bb8a03_77 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement

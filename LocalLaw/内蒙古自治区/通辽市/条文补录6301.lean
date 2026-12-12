import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《通辽市农用地膜污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570269897ae9
原文节选
第六条（节选）　市、旗县级人民政府农牧、生态环境、市场监督管理、商务等部门应当按照各自职责，采取定期检查、联合检查等方式，
明示办理依据核对
-/
def check_148dcd7dba67_6 : Rule :=
  ⟨"市、旗县级人民政府农牧、生态环境、市场监督管理、商务等部门应当", false, "按照各自职责", "采取定期检查、联合检查等方式", .division, false⟩
theorem rule_148dcd7dba67_6 (e : Evidence) :
    review check_148dcd7dba67_6 e = .met ↔ observed check_148dcd7dba67_6 e :=
  met_iff check_148dcd7dba67_6 e
example : tests check_148dcd7dba67_6 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

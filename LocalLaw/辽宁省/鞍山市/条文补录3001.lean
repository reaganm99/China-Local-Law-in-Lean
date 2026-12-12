import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《鞍山市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cce00512d2
原文节选
第七条（节选）　进行技术交易以及技术交易服务活动应当依法订立技术合同，
签署事项核对
-/
def check_2b88db53c693_7 : Rule := ⟨"进行技术交易以及技术交易服务活动", .sign, some "依法", "订立", "技术合同", []⟩
theorem rule_2b88db53c693_7 (e : Evidence) :
    review check_2b88db53c693_7 e = .unmet ↔ deficient check_2b88db53c693_7 e :=
  gap_iff check_2b88db53c693_7 e
example : tests check_2b88db53c693_7 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement

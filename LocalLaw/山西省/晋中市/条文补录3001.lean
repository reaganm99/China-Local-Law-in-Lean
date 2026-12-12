import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《晋中市城市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018beabd6e70597a
原文节选
第二十三条（节选）　供热企业无法保障安全稳定供热，严重影响公共利益的，应当提出申请，
文书及材料核对
-/
def check_68e3f826fcbd_23 : Rule := ⟨"供热企业无法保障安全稳定供热，严重影响公共利益的，", .submit, none, "提出", "申请", []⟩
theorem rule_68e3f826fcbd_23 (e : Evidence) :
    review check_68e3f826fcbd_23 e = .unmet ↔ deficient check_68e3f826fcbd_23 e :=
  gap_iff check_68e3f826fcbd_23 e
example : tests check_68e3f826fcbd_23 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement

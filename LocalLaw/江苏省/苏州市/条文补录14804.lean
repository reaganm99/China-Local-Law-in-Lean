import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《苏州市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a54ef814060
原文节选
第三十条（节选）　成分血献血者及其配偶、父母、子女、兄弟姐妹及配偶的父母免费用血折算标准，按照国家、省有关规定执行。
转引依据与办理记录
-/
def check_c99da1dd989b_30 : Rule :=
  ⟨"成分血献血者及其配偶、父母、子女、兄弟姐妹及配偶的父母免费用血折算标准，", "国家、省有关规定", "执行", .direct⟩
theorem rule_c99da1dd989b_30 (e : Evidence) :
    documented check_c99da1dd989b_30 e = true ↔ e.sameVersion = true ∧ e.inScope check_c99da1dd989b_30.matter = .yes ∧
      e.identified check_c99da1dd989b_30.basis = .yes ∧ e.fits check_c99da1dd989b_30.matter check_c99da1dd989b_30.basis = .yes ∧
      condition check_c99da1dd989b_30.mode e = true ∧ e.performed check_c99da1dd989b_30.basis check_c99da1dd989b_30.action = .yes :=
  documented_iff check_c99da1dd989b_30 e
example : tests check_c99da1dd989b_30 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement

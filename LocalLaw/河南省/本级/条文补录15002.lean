import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《河南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a843579fe
原文节选
第十九条（节选）　县级人民政府农业行政主管部门应会同土地行政主管部门按照国家的有关规定，对基本农田地力分等定级、建立档案。
转引依据与办理记录
-/
def check_f35c2731f1ab_19 : Rule :=
  ⟨"县级人民政府农业行政主管部门应会同土地行政主管部门", "国家的有关规定", "对基本农田地力分等定级、建立档案", .direct⟩
theorem rule_f35c2731f1ab_19 (e : Evidence) :
    documented check_f35c2731f1ab_19 e = true ↔ e.sameVersion = true ∧ e.inScope check_f35c2731f1ab_19.matter = .yes ∧
      e.identified check_f35c2731f1ab_19.basis = .yes ∧ e.fits check_f35c2731f1ab_19.matter check_f35c2731f1ab_19.basis = .yes ∧
      condition check_f35c2731f1ab_19.mode e = true ∧ e.performed check_f35c2731f1ab_19.basis check_f35c2731f1ab_19.action = .yes :=
  documented_iff check_f35c2731f1ab_19 e
example : tests check_f35c2731f1ab_19 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《河南省开封城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87942176f
原文节选
第十九条（节选）　加固修缮工程方案应经开封市文物行政部门同意，依照有关规定办理相关手续后实施。
转引依据与办理记录
-/
def check_56719b7be624_19 : Rule :=
  ⟨"加固修缮工程方案应经开封市文物行政部门同意，", "有关规定", "办理相关手续后实施", .direct⟩
theorem rule_56719b7be624_19 (e : Evidence) :
    documented check_56719b7be624_19 e = true ↔ e.sameVersion = true ∧ e.inScope check_56719b7be624_19.matter = .yes ∧
      e.identified check_56719b7be624_19.basis = .yes ∧ e.fits check_56719b7be624_19.matter check_56719b7be624_19.basis = .yes ∧
      condition check_56719b7be624_19.mode e = true ∧ e.performed check_56719b7be624_19.basis check_56719b7be624_19.action = .yes :=
  documented_iff check_56719b7be624_19 e
example : tests check_56719b7be624_19 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement

import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《贵州省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300dd4a3d474b
原文节选
第三十一条（节选）　风景名胜区内宗教活动场所的管理，依照国家有关宗教活动场所管理的规定执行。
转引依据与办理记录
-/
def check_5398ec2875e1_31 : Rule :=
  ⟨"风景名胜区内宗教活动场所的管理，", "国家有关宗教活动场所管理的规定", "执行", .direct⟩
theorem rule_5398ec2875e1_31 (e : Evidence) :
    documented check_5398ec2875e1_31 e = true ↔ e.sameVersion = true ∧ e.inScope check_5398ec2875e1_31.matter = .yes ∧
      e.identified check_5398ec2875e1_31.basis = .yes ∧ e.fits check_5398ec2875e1_31.matter check_5398ec2875e1_31.basis = .yes ∧
      condition check_5398ec2875e1_31.mode e = true ∧ e.performed check_5398ec2875e1_31.basis check_5398ec2875e1_31.action = .yes :=
  documented_iff check_5398ec2875e1_31 e
example : tests check_5398ec2875e1_31 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement

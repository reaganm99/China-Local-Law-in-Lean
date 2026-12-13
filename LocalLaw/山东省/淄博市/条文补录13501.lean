import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《淄博市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758cde3c785967
原文节选
第二十一条（节选）　进行占地二万平方米以上的大型基本建设工程或者在地下文物保护区、历史文化名城范围内进行工程建设，建设单位应当依法报请省文物行政部门组织考古调查、勘探，发现文物的，建设单位应当按照省文物行政部门的意见制定保护措施。
转引依据与办理记录
-/
def check_da961abc1585_21 : Rule :=
  ⟨"进行占地二万平方米以上的大型基本建设工程或者在地下文物保护区、历史文化名城范围内进行工程建设，建设单位应当依法报请省文物行政部门组织考古调查、勘探，发现文物的，建设单位应当", "省文物行政部门的意见", "制定保护措施", .direct⟩
theorem rule_da961abc1585_21 (e : Evidence) :
    documented check_da961abc1585_21 e = true ↔ e.sameVersion = true ∧ e.inScope check_da961abc1585_21.matter = .yes ∧
      e.identified check_da961abc1585_21.basis = .yes ∧ e.fits check_da961abc1585_21.matter check_da961abc1585_21.basis = .yes ∧
      condition check_da961abc1585_21.mode e = true ∧ e.performed check_da961abc1585_21.basis check_da961abc1585_21.action = .yes :=
  documented_iff check_da961abc1585_21 e
example : tests check_da961abc1585_21 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement

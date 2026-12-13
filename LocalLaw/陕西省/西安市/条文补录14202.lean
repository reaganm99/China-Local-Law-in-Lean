import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《西安市城市房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f794a88c443da
原文节选
第四十一条（节选）　本条例实施前已经建立房屋租赁关系的，应当在本条例生效之日起九十日内依照本条例的规定进行登记。
转引依据与办理记录
-/
def check_43c3ff0b4ddb_41 : Rule :=
  ⟨"本条例实施前已经建立房屋租赁关系的，应当在本条例生效之日起九十日内", "本条例的规定", "进行登记", .direct⟩
theorem rule_43c3ff0b4ddb_41 (e : Evidence) :
    documented check_43c3ff0b4ddb_41 e = true ↔ e.sameVersion = true ∧ e.inScope check_43c3ff0b4ddb_41.matter = .yes ∧
      e.identified check_43c3ff0b4ddb_41.basis = .yes ∧ e.fits check_43c3ff0b4ddb_41.matter check_43c3ff0b4ddb_41.basis = .yes ∧
      condition check_43c3ff0b4ddb_41.mode e = true ∧ e.performed check_43c3ff0b4ddb_41.basis check_43c3ff0b4ddb_41.action = .yes :=
  documented_iff check_43c3ff0b4ddb_41 e
example : tests check_43c3ff0b4ddb_41 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement

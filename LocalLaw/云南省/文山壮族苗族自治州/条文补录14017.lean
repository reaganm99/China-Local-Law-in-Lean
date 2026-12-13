import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《文山壮族苗族自治州养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9902d6b310b
原文节选
第十三条（节选）　已建成居住小区无养老服务设施或者现有养老服务设施未达到规划要求或者建设标准的，所在地县（市）人民政府应当按照不低于国家和省规定的标准，通过新建、改建、购置、置换、租赁等方式补齐养老服务设施。
转引依据与办理记录
-/
def check_c051385cd0d4_13 : Rule :=
  ⟨"已建成居住小区无养老服务设施或者现有养老服务设施未达到规划要求或者建设标准的，所在地县（市）人民政府应当", "不低于国家和省规定的标准", "通过新建、改建、购置、置换、租赁等方式补齐养老服务设施", .direct⟩
theorem rule_c051385cd0d4_13 (e : Evidence) :
    documented check_c051385cd0d4_13 e = true ↔ e.sameVersion = true ∧ e.inScope check_c051385cd0d4_13.matter = .yes ∧
      e.identified check_c051385cd0d4_13.basis = .yes ∧ e.fits check_c051385cd0d4_13.matter check_c051385cd0d4_13.basis = .yes ∧
      condition check_c051385cd0d4_13.mode e = true ∧ e.performed check_c051385cd0d4_13.basis check_c051385cd0d4_13.action = .yes :=
  documented_iff check_c051385cd0d4_13 e
example : tests check_c051385cd0d4_13 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement

import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《青岛市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b619d11d24
原文节选
第四十三条（节选）　对职业中介机构、职业技能培训机构、职业技能考核鉴定机构实施劳动保障监察，依照对用人单位实施劳动保障监察的方式和程序进行。
转引依据与办理记录
-/
def check_fd76a97fb452_43 : Rule :=
  ⟨"对职业中介机构、职业技能培训机构、职业技能考核鉴定机构实施劳动保障监察，", "对用人单位实施劳动保障监察的方式和程序", "进行", .direct⟩
theorem rule_fd76a97fb452_43 (e : Evidence) :
    documented check_fd76a97fb452_43 e = true ↔ e.sameVersion = true ∧ e.inScope check_fd76a97fb452_43.matter = .yes ∧
      e.identified check_fd76a97fb452_43.basis = .yes ∧ e.fits check_fd76a97fb452_43.matter check_fd76a97fb452_43.basis = .yes ∧
      condition check_fd76a97fb452_43.mode e = true ∧ e.performed check_fd76a97fb452_43.basis check_fd76a97fb452_43.action = .yes :=
  documented_iff check_fd76a97fb452_43 e
example : tests check_fd76a97fb452_43 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第六十一条（节选）　对保护规划范围内不符合保护规划要求的现有建筑物、构筑物以及其他设施，应当按照保护规划的要求进行改造、迁建或者拆除。
转引依据与办理记录
-/
def check_01de1bcc0d36_61 : Rule :=
  ⟨"对保护规划范围内不符合保护规划要求的现有建筑物、构筑物以及其他设施，应当", "保护规划的要求", "进行改造、迁建或者拆除", .direct⟩
theorem rule_01de1bcc0d36_61 (e : Evidence) :
    documented check_01de1bcc0d36_61 e = true ↔ e.sameVersion = true ∧ e.inScope check_01de1bcc0d36_61.matter = .yes ∧
      e.identified check_01de1bcc0d36_61.basis = .yes ∧ e.fits check_01de1bcc0d36_61.matter check_01de1bcc0d36_61.basis = .yes ∧
      condition check_01de1bcc0d36_61.mode e = true ∧ e.performed check_01de1bcc0d36_61.basis check_01de1bcc0d36_61.action = .yes :=
  documented_iff check_01de1bcc0d36_61 e
example : tests check_01de1bcc0d36_61 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement

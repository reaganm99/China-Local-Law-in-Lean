import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《贺州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c4752458e7000
原文节选
第七条（节选）　地下管线产权单位和使用单位（以下统称管线单位）应当按照有关法律、法规和本条例规定，负责所属地下管线的建设、运行维护和安全等工作。
转引依据与办理记录
-/
def check_aff1c7d77bbf_7 : Rule :=
  ⟨"地下管线产权单位和使用单位（以下统称管线单位）应当", "有关法律、法规和本条例规定", "负责所属地下管线的建设、运行维护和安全等工作", .direct⟩
theorem rule_aff1c7d77bbf_7 (e : Evidence) :
    documented check_aff1c7d77bbf_7 e = true ↔ e.sameVersion = true ∧ e.inScope check_aff1c7d77bbf_7.matter = .yes ∧
      e.identified check_aff1c7d77bbf_7.basis = .yes ∧ e.fits check_aff1c7d77bbf_7.matter check_aff1c7d77bbf_7.basis = .yes ∧
      condition check_aff1c7d77bbf_7.mode e = true ∧ e.performed check_aff1c7d77bbf_7.basis check_aff1c7d77bbf_7.action = .yes :=
  documented_iff check_aff1c7d77bbf_7 e
example : tests check_aff1c7d77bbf_7 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《贺州市黄姚古镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a6402e24ac5
原文节选
第十六条（节选）　古镇保护范围内传统建筑的所有权人或者使用权人应当按照保护规划要求，负责传统建筑的维护和修缮。
转引依据与办理记录
-/
def check_ce885d2d1320_16 : Rule :=
  ⟨"古镇保护范围内传统建筑的所有权人或者使用权人应当", "保护规划要求", "负责传统建筑的维护和修缮", .direct⟩
theorem rule_ce885d2d1320_16 (e : Evidence) :
    documented check_ce885d2d1320_16 e = true ↔ e.sameVersion = true ∧ e.inScope check_ce885d2d1320_16.matter = .yes ∧
      e.identified check_ce885d2d1320_16.basis = .yes ∧ e.fits check_ce885d2d1320_16.matter check_ce885d2d1320_16.basis = .yes ∧
      condition check_ce885d2d1320_16.mode e = true ∧ e.performed check_ce885d2d1320_16.basis check_ce885d2d1320_16.action = .yes :=
  documented_iff check_ce885d2d1320_16 e
example : tests check_ce885d2d1320_16 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《贺州市黄姚古镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a6402e24ac5
原文节选
第四十三条（节选）　古镇保护范围内的文物保护，依照文物保护的有关法律法规执行。
转引依据与办理记录
-/
def check_ce885d2d1320_43 : Rule :=
  ⟨"古镇保护范围内的文物保护，", "文物保护的有关法律法规", "执行", .direct⟩
theorem rule_ce885d2d1320_43 (e : Evidence) :
    documented check_ce885d2d1320_43 e = true ↔ e.sameVersion = true ∧ e.inScope check_ce885d2d1320_43.matter = .yes ∧
      e.identified check_ce885d2d1320_43.basis = .yes ∧ e.fits check_ce885d2d1320_43.matter check_ce885d2d1320_43.basis = .yes ∧
      condition check_ce885d2d1320_43.mode e = true ∧ e.performed check_ce885d2d1320_43.basis check_ce885d2d1320_43.action = .yes :=
  documented_iff check_ce885d2d1320_43 e
example : tests check_ce885d2d1320_43 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement

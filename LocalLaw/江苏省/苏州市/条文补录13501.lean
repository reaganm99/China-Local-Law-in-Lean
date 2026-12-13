import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《苏州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca420dd965682
原文节选
第三十六条（节选）　生活垃圾的分类投放、收集、运输、处置等活动依照有关法律、法规执行。
转引依据与办理记录
-/
def check_de15729894bf_36 : Rule :=
  ⟨"生活垃圾的分类投放、收集、运输、处置等活动", "有关法律、法规", "执行", .direct⟩
theorem rule_de15729894bf_36 (e : Evidence) :
    documented check_de15729894bf_36 e = true ↔ e.sameVersion = true ∧ e.inScope check_de15729894bf_36.matter = .yes ∧
      e.identified check_de15729894bf_36.basis = .yes ∧ e.fits check_de15729894bf_36.matter check_de15729894bf_36.basis = .yes ∧
      condition check_de15729894bf_36.mode e = true ∧ e.performed check_de15729894bf_36.basis check_de15729894bf_36.action = .yes :=
  documented_iff check_de15729894bf_36 e
example : tests check_de15729894bf_36 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《苏州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bbd20661b9c
原文节选
第四十五条（节选）　对于违反城市更新相关规定的行为，任何单位和个人有权向市、县级市（区）人民政府及其有关部门投诉、举报，市、县级市（区）人民政府及其有关部门应当按照有关规定进行核实、处理。
转引依据与办理记录
-/
def check_58fa8103b34b_45 : Rule :=
  ⟨"对于违反城市更新相关规定的行为，任何单位和个人有权向市、县级市（区）人民政府及其有关部门投诉、举报，市、县级市（区）人民政府及其有关部门应当", "有关规定", "进行核实、处理", .direct⟩
theorem rule_58fa8103b34b_45 (e : Evidence) :
    documented check_58fa8103b34b_45 e = true ↔ e.sameVersion = true ∧ e.inScope check_58fa8103b34b_45.matter = .yes ∧
      e.identified check_58fa8103b34b_45.basis = .yes ∧ e.fits check_58fa8103b34b_45.matter check_58fa8103b34b_45.basis = .yes ∧
      condition check_58fa8103b34b_45.mode e = true ∧ e.performed check_58fa8103b34b_45.basis check_58fa8103b34b_45.action = .yes :=
  documented_iff check_58fa8103b34b_45 e
example : tests check_58fa8103b34b_45 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《苏州市太湖生态岛条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c1e73c05e6
原文节选
第十五条（节选）　严格控制岸线开发建设，依据岸线保护与利用规划要求，促进岸线合理高效利用。
转引依据与办理记录
-/
def check_a43f45a88a07_15 : Rule :=
  ⟨"严格控制岸线开发建设，", "岸线保护与利用规划要求", "促进岸线合理高效利用", .direct⟩
theorem rule_a43f45a88a07_15 (e : Evidence) :
    documented check_a43f45a88a07_15 e = true ↔ e.sameVersion = true ∧ e.inScope check_a43f45a88a07_15.matter = .yes ∧
      e.identified check_a43f45a88a07_15.basis = .yes ∧ e.fits check_a43f45a88a07_15.matter check_a43f45a88a07_15.basis = .yes ∧
      condition check_a43f45a88a07_15.mode e = true ∧ e.performed check_a43f45a88a07_15.basis check_a43f45a88a07_15.action = .yes :=
  documented_iff check_a43f45a88a07_15 e
example : tests check_a43f45a88a07_15 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement

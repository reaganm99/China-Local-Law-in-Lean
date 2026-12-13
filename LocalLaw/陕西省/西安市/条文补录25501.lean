import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文节选
第四十九条（节选）　城市轨道交通建设、经营单位应当按照消防管理、事故救援的有关规定
明示依据与义务适用事项
-/
def check_8b2372de0ece_49 : Rule :=
  ⟨"城市轨道交通建设、经营单位", "消防管理、事故救援的有关规定", "应当按照", .direct⟩
theorem rule_8b2372de0ece_49 (e : Evidence) :
    documented check_8b2372de0ece_49 e = true ↔ e.sameVersion = true ∧ e.inScope check_8b2372de0ece_49.matter = .yes ∧
      e.identified check_8b2372de0ece_49.basis = .yes ∧ e.fits check_8b2372de0ece_49.matter check_8b2372de0ece_49.basis = .yes ∧
      condition check_8b2372de0ece_49.mode e = true ∧ e.performed check_8b2372de0ece_49.basis check_8b2372de0ece_49.action = .yes :=
  documented_iff check_8b2372de0ece_49 e
example : tests check_8b2372de0ece_49 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第四十三条（节选）　市、相关区县人民政府应当依照有关法律法规
明示依据与义务适用事项
-/
def check_d3c2dd0ec7f5_43 : Rule :=
  ⟨"市、相关区县人民政府", "有关法律法规", "应当依照", .direct⟩
theorem rule_d3c2dd0ec7f5_43 (e : Evidence) :
    documented check_d3c2dd0ec7f5_43 e = true ↔ e.sameVersion = true ∧ e.inScope check_d3c2dd0ec7f5_43.matter = .yes ∧
      e.identified check_d3c2dd0ec7f5_43.basis = .yes ∧ e.fits check_d3c2dd0ec7f5_43.matter check_d3c2dd0ec7f5_43.basis = .yes ∧
      condition check_d3c2dd0ec7f5_43.mode e = true ∧ e.performed check_d3c2dd0ec7f5_43.basis check_d3c2dd0ec7f5_43.action = .yes :=
  documented_iff check_d3c2dd0ec7f5_43 e
example : tests check_d3c2dd0ec7f5_43 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文节选
第二十四条（节选）　从事犬只经营活动的，应当符合国家规定
明确适用的标准或规范
-/
def check_763c0c26e42b_24 : Rule :=
  ⟨"从事犬只经营活动的，", "国家规定", "应当符合", .direct⟩
theorem rule_763c0c26e42b_24 (e : Evidence) :
    documented check_763c0c26e42b_24 e = true ↔ e.sameVersion = true ∧ e.inScope check_763c0c26e42b_24.matter = .yes ∧
      e.identified check_763c0c26e42b_24.basis = .yes ∧ e.fits check_763c0c26e42b_24.matter check_763c0c26e42b_24.basis = .yes ∧
      condition check_763c0c26e42b_24.mode e = true ∧ e.performed check_763c0c26e42b_24.basis check_763c0c26e42b_24.action = .yes :=
  documented_iff check_763c0c26e42b_24 e
example : tests check_763c0c26e42b_24 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《西安市黑河引水系统保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019193468c0a42d6
原文节选
第二十六条（节选）　资源规划、农业、文化旅游、卫生健康等部门，应当按照各自职责
明示依据与义务适用事项
-/
def check_f1c3fa3435d7_26 : Rule :=
  ⟨"资源规划、农业、文化旅游、卫生健康等部门，", "各自职责", "应当按照", .direct⟩
theorem rule_f1c3fa3435d7_26 (e : Evidence) :
    documented check_f1c3fa3435d7_26 e = true ↔ e.sameVersion = true ∧ e.inScope check_f1c3fa3435d7_26.matter = .yes ∧
      e.identified check_f1c3fa3435d7_26.basis = .yes ∧ e.fits check_f1c3fa3435d7_26.matter check_f1c3fa3435d7_26.basis = .yes ∧
      condition check_f1c3fa3435d7_26.mode e = true ∧ e.performed check_f1c3fa3435d7_26.basis check_f1c3fa3435d7_26.action = .yes :=
  documented_iff check_f1c3fa3435d7_26 e
example : tests check_f1c3fa3435d7_26 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement

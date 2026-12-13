import LocalLaw.LocalReferrals

/- 只针对本地规定援引的依据，外部逐项确认版本、适用范围、行为与依据对应及遵循记录。
引文可能止于“规定”“标准”等，后一部分的具体行为须从本条核实。共同条件、例外、援引文件内容与效力另核。
有多份依据时按原文整体确认，不把提供其中一项视为全部。结果只反映材料是否齐全。 -/
namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《黑龙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea7a5017d12ef33b909bb
原文节选
第二十六条（节选）　无害化处理场所应当按照国家规定
明示依据与义务适用事项
-/
def check_d327951cded6_26 : Rule :=
  ⟨"无害化处理场所", "国家规定", "应当按照", .direct⟩
theorem rule_d327951cded6_26 (e : Evidence) :
    documented check_d327951cded6_26 e = true ↔ e.sameVersion = true ∧ e.inScope check_d327951cded6_26.matter = .yes ∧
      e.identified check_d327951cded6_26.basis = .yes ∧ e.fits check_d327951cded6_26.matter check_d327951cded6_26.basis = .yes ∧
      condition check_d327951cded6_26.mode e = true ∧ e.performed check_d327951cded6_26.basis check_d327951cded6_26.action = .yes :=
  documented_iff check_d327951cded6_26 e
example : tests check_d327951cded6_26 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《黑龙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f36493113d
原文节选
第四十七条（节选）　拟使用集体经营性建设用地的产业和项目，参照国有建设用地《限制用地项目目录》和《禁止用地项目目录》进行用地审核，应当符合废气、废水的排放标准
明确适用的标准或规范
-/
def check_c35184502caf_47 : Rule :=
  ⟨"拟使用集体经营性建设用地的产业和项目，参照国有建设用地《限制用地项目目录》和《禁止用地项目目录》进行用地审核，", "废气、废水的排放标准", "应当符合", .direct⟩
theorem rule_c35184502caf_47 (e : Evidence) :
    documented check_c35184502caf_47 e = true ↔ e.sameVersion = true ∧ e.inScope check_c35184502caf_47.matter = .yes ∧
      e.identified check_c35184502caf_47.basis = .yes ∧ e.fits check_c35184502caf_47.matter check_c35184502caf_47.basis = .yes ∧
      condition check_c35184502caf_47.mode e = true ∧ e.performed check_c35184502caf_47.basis check_c35184502caf_47.action = .yes :=
  documented_iff check_c35184502caf_47 e
example : tests check_c35184502caf_47 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《黑龙江省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0ac1e01f38cd
原文节选
第十九条（节选）　省人民政府和边境所在地设区的市级、县级人民政府及有关主管部门应当依照相关法律规定
明示依据与义务适用事项
-/
def check_745591c921d2_19 : Rule :=
  ⟨"省人民政府和边境所在地设区的市级、县级人民政府及有关主管部门", "相关法律规定", "应当依照", .direct⟩
theorem rule_745591c921d2_19 (e : Evidence) :
    documented check_745591c921d2_19 e = true ↔ e.sameVersion = true ∧ e.inScope check_745591c921d2_19.matter = .yes ∧
      e.identified check_745591c921d2_19.basis = .yes ∧ e.fits check_745591c921d2_19.matter check_745591c921d2_19.basis = .yes ∧
      condition check_745591c921d2_19.mode e = true ∧ e.performed check_745591c921d2_19.basis check_745591c921d2_19.action = .yes :=
  documented_iff check_745591c921d2_19 e
example : tests check_745591c921d2_19 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《黑龙江省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03caceac735dd
原文节选
第十一条（节选）　县级以上野生动物保护主管部门、农业农村主管部门应当按照职责分工
明示依据与义务适用事项
-/
def check_1ee7c0d77968_11 : Rule :=
  ⟨"县级以上野生动物保护主管部门、农业农村主管部门", "职责分工", "应当按照", .direct⟩
theorem rule_1ee7c0d77968_11 (e : Evidence) :
    documented check_1ee7c0d77968_11 e = true ↔ e.sameVersion = true ∧ e.inScope check_1ee7c0d77968_11.matter = .yes ∧
      e.identified check_1ee7c0d77968_11.basis = .yes ∧ e.fits check_1ee7c0d77968_11.matter check_1ee7c0d77968_11.basis = .yes ∧
      condition check_1ee7c0d77968_11.mode e = true ∧ e.performed check_1ee7c0d77968_11.basis check_1ee7c0d77968_11.action = .yes :=
  documented_iff check_1ee7c0d77968_11 e
example : tests check_1ee7c0d77968_11 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement

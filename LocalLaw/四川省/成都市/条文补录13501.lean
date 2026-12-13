import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《成都市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282061c861fa
原文节选
第十八条（节选）　公共厕所、果皮箱、园灯、园椅等设施的数量应按照公园设计规范设置。
转引依据与办理记录
-/
def check_150ddaea0c1c_18 : Rule :=
  ⟨"公共厕所、果皮箱、园灯、园椅等设施的数量应", "公园设计规范", "设置", .direct⟩
theorem rule_150ddaea0c1c_18 (e : Evidence) :
    documented check_150ddaea0c1c_18 e = true ↔ e.sameVersion = true ∧ e.inScope check_150ddaea0c1c_18.matter = .yes ∧
      e.identified check_150ddaea0c1c_18.basis = .yes ∧ e.fits check_150ddaea0c1c_18.matter check_150ddaea0c1c_18.basis = .yes ∧
      condition check_150ddaea0c1c_18.mode e = true ∧ e.performed check_150ddaea0c1c_18.basis check_150ddaea0c1c_18.action = .yes :=
  documented_iff check_150ddaea0c1c_18 e
example : tests check_150ddaea0c1c_18 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《成都市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2ab9cd40ae
原文节选
第十九条（节选）　历史建筑所有权人应当按照本条例规定承担保护责任。
转引依据与办理记录
-/
def check_25e98c4a04dc_19 : Rule :=
  ⟨"历史建筑所有权人应当", "本条例规定", "承担保护责任", .direct⟩
theorem rule_25e98c4a04dc_19 (e : Evidence) :
    documented check_25e98c4a04dc_19 e = true ↔ e.sameVersion = true ∧ e.inScope check_25e98c4a04dc_19.matter = .yes ∧
      e.identified check_25e98c4a04dc_19.basis = .yes ∧ e.fits check_25e98c4a04dc_19.matter check_25e98c4a04dc_19.basis = .yes ∧
      condition check_25e98c4a04dc_19.mode e = true ∧ e.performed check_25e98c4a04dc_19.basis check_25e98c4a04dc_19.action = .yes :=
  documented_iff check_25e98c4a04dc_19 e
example : tests check_25e98c4a04dc_19 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《成都市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf38976e4446
原文节选
第七十四条（节选）　建筑物内部空间的利用等行为违反其他法律法规的由其他相关主管部门依照相关法律法规予以查处。
转引依据与办理记录
-/
def check_e8fa2328d344_74 : Rule :=
  ⟨"建筑物内部空间的利用等行为违反其他法律法规的由其他相关主管部门", "相关法律法规", "予以查处", .direct⟩
theorem rule_e8fa2328d344_74 (e : Evidence) :
    documented check_e8fa2328d344_74 e = true ↔ e.sameVersion = true ∧ e.inScope check_e8fa2328d344_74.matter = .yes ∧
      e.identified check_e8fa2328d344_74.basis = .yes ∧ e.fits check_e8fa2328d344_74.matter check_e8fa2328d344_74.basis = .yes ∧
      condition check_e8fa2328d344_74.mode e = true ∧ e.performed check_e8fa2328d344_74.basis check_e8fa2328d344_74.action = .yes :=
  documented_iff check_e8fa2328d344_74 e
example : tests check_e8fa2328d344_74 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《成都市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01904330a1007884
原文节选
第四十五条（节选）　市人民政府根据本条例制定相关配套规定。
转引依据与办理记录
-/
def check_d102e837a934_45 : Rule :=
  ⟨"市人民政府", "本条例", "制定相关配套规定", .direct⟩
theorem rule_d102e837a934_45 (e : Evidence) :
    documented check_d102e837a934_45 e = true ↔ e.sameVersion = true ∧ e.inScope check_d102e837a934_45.matter = .yes ∧
      e.identified check_d102e837a934_45.basis = .yes ∧ e.fits check_d102e837a934_45.matter check_d102e837a934_45.basis = .yes ∧
      condition check_d102e837a934_45.mode e = true ∧ e.performed check_d102e837a934_45.basis check_d102e837a934_45.action = .yes :=
  documented_iff check_d102e837a934_45 e
example : tests check_d102e837a934_45 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《成都市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570d20134cf1
原文节选
第三十九条（节选）　违反本条例第十八条第六项或者第十九条第一款第一项规定的，由市或者区（市）县农业农村行政主管部门按照相关法律、法规的规定处理。
转引依据与办理记录
-/
def check_316db6803b46_39 : Rule :=
  ⟨"违反本条例第十八条第六项或者第十九条第一款第一项规定的，由市或者区（市）县农业农村行政主管部门", "相关法律、法规的规定", "处理", .direct⟩
theorem rule_316db6803b46_39 (e : Evidence) :
    documented check_316db6803b46_39 e = true ↔ e.sameVersion = true ∧ e.inScope check_316db6803b46_39.matter = .yes ∧
      e.identified check_316db6803b46_39.basis = .yes ∧ e.fits check_316db6803b46_39.matter check_316db6803b46_39.basis = .yes ∧
      condition check_316db6803b46_39.mode e = true ∧ e.performed check_316db6803b46_39.basis check_316db6803b46_39.action = .yes :=
  documented_iff check_316db6803b46_39 e
example : tests check_316db6803b46_39 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement

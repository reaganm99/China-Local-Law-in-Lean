import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《大理白族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128257fc767e3
原文节选
第二条（节选）　未建立环境卫生机构的镇驻地，参照本条例执行。
参照依据与可比性记录
-/
def check_aa0fa60bb8b3_2 : Rule :=
  ⟨"未建立环境卫生机构的镇驻地，", "本条例", "执行", .reference⟩
theorem rule_aa0fa60bb8b3_2 (e : Evidence) :
    documented check_aa0fa60bb8b3_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_aa0fa60bb8b3_2.matter = .yes ∧
      e.identified check_aa0fa60bb8b3_2.basis = .yes ∧ e.fits check_aa0fa60bb8b3_2.matter check_aa0fa60bb8b3_2.basis = .yes ∧
      condition check_aa0fa60bb8b3_2.mode e = true ∧ e.performed check_aa0fa60bb8b3_2.basis check_aa0fa60bb8b3_2.action = .yes :=
  documented_iff check_aa0fa60bb8b3_2 e
example : tests check_aa0fa60bb8b3_2 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《大理白族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128257fc767e3
原文节选
第二十七条（节选）　自治州、县（市）人民政府可以根据本条例制定实施办法。
转引依据与办理记录
-/
def check_aa0fa60bb8b3_27 : Rule :=
  ⟨"自治州、县（市）人民政府可以", "本条例", "制定实施办法", .direct⟩
theorem rule_aa0fa60bb8b3_27 (e : Evidence) :
    documented check_aa0fa60bb8b3_27 e = true ↔ e.sameVersion = true ∧ e.inScope check_aa0fa60bb8b3_27.matter = .yes ∧
      e.identified check_aa0fa60bb8b3_27.basis = .yes ∧ e.fits check_aa0fa60bb8b3_27.matter check_aa0fa60bb8b3_27.basis = .yes ∧
      condition check_aa0fa60bb8b3_27.mode e = true ∧ e.performed check_aa0fa60bb8b3_27.basis check_aa0fa60bb8b3_27.action = .yes :=
  documented_iff check_aa0fa60bb8b3_27 e
example : tests check_aa0fa60bb8b3_27 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《大理白族自治州剑川县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b89fc4c1751e
原文节选
第二条（节选）　名城保护涉及文物、自然保护地、风景名胜区、非物质文化遗产等的，按照有关法律、行政法规的规定执行。
转引依据与办理记录
-/
def check_5fc6dee5a2ec_2 : Rule :=
  ⟨"名城保护涉及文物、自然保护地、风景名胜区、非物质文化遗产等的，", "有关法律、行政法规的规定", "执行", .direct⟩
theorem rule_5fc6dee5a2ec_2 (e : Evidence) :
    documented check_5fc6dee5a2ec_2 e = true ↔ e.sameVersion = true ∧ e.inScope check_5fc6dee5a2ec_2.matter = .yes ∧
      e.identified check_5fc6dee5a2ec_2.basis = .yes ∧ e.fits check_5fc6dee5a2ec_2.matter check_5fc6dee5a2ec_2.basis = .yes ∧
      condition check_5fc6dee5a2ec_2.mode e = true ∧ e.performed check_5fc6dee5a2ec_2.basis check_5fc6dee5a2ec_2.action = .yes :=
  documented_iff check_5fc6dee5a2ec_2 e
example : tests check_5fc6dee5a2ec_2 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《大理白族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ad8143082bb0
原文节选
第四十一条（节选）　自治州人民政府可以根据本条例制定实施办法。
转引依据与办理记录
-/
def check_c2540e3171f2_41 : Rule :=
  ⟨"自治州人民政府可以", "本条例", "制定实施办法", .direct⟩
theorem rule_c2540e3171f2_41 (e : Evidence) :
    documented check_c2540e3171f2_41 e = true ↔ e.sameVersion = true ∧ e.inScope check_c2540e3171f2_41.matter = .yes ∧
      e.identified check_c2540e3171f2_41.basis = .yes ∧ e.fits check_c2540e3171f2_41.matter check_c2540e3171f2_41.basis = .yes ∧
      condition check_c2540e3171f2_41.mode e = true ∧ e.performed check_c2540e3171f2_41.basis check_c2540e3171f2_41.action = .yes :=
  documented_iff check_c2540e3171f2_41 e
example : tests check_c2540e3171f2_41 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement

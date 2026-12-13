import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《玉溪市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c909a4ea61449
原文节选
第五条（节选）　街道办事处负责组织辖区内城市更新项目申报和推动实施，
分工和事项分别核对
-/
def check_bf961083adc0_5 : Rule :=
  ⟨"街道办事处", "", .responsible, none, "组织辖区内城市更新项目申报和推动实施"⟩
theorem rule_bf961083adc0_5 (e : Evidence) :
    review check_bf961083adc0_5 e = .matched ↔ confirmed check_bf961083adc0_5 e :=
  matched_iff check_bf961083adc0_5 e
example : tests check_bf961083adc0_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《玉溪市易门铜矿国家工业遗产保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b04197d2baa
原文节选
第四条（节选）　易门县人民政府负责工业遗产保护和利用工作，
分工和事项分别核对
-/
def check_b6de7b4ee791_4 : Rule :=
  ⟨"易门县人民政府", "", .responsible, none, "工业遗产保护和利用工作"⟩
theorem rule_b6de7b4ee791_4 (e : Evidence) :
    review check_b6de7b4ee791_4 e = .matched ↔ confirmed check_b6de7b4ee791_4 e :=
  matched_iff check_b6de7b4ee791_4 e
example : tests check_b6de7b4ee791_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《玉溪市易门铜矿国家工业遗产保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b04197d2baa
原文节选
第五条（节选）　相关村（居）民委员会协助乡镇人民政府和相关部门做好工业遗产保护工作。
分工和事项分别核对
-/
def check_b6de7b4ee791_5 : Rule :=
  ⟨"相关村（居）民委员会", "", .assist, none, "乡镇人民政府和相关部门做好工业遗产保护工作"⟩
theorem rule_b6de7b4ee791_5 (e : Evidence) :
    review check_b6de7b4ee791_5 e = .matched ↔ confirmed check_b6de7b4ee791_5 e :=
  matched_iff check_b6de7b4ee791_5 e
example : tests check_b6de7b4ee791_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement

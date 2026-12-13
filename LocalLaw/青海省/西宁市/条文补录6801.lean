import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《西宁市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe940a3fbf
原文节选
第六条（节选）　市人民政府建设行政主管部门负责市区内城建档案的管理工作，
分工和事项分别核对
-/
def check_a064dd8dea17_6 : Rule :=
  ⟨"市人民政府建设行政主管部门", "", .responsible, none, "市区内城建档案的管理工作"⟩
theorem rule_a064dd8dea17_6 (e : Evidence) :
    review check_a064dd8dea17_6 e = .matched ↔ confirmed check_a064dd8dea17_6 e :=
  matched_iff check_a064dd8dea17_6 e
example : tests check_a064dd8dea17_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《西宁市建设绿色发展样板城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3155582451e
原文节选
第三十三条（节选）　市人民政府组织开展土壤污染状况详查工作。
分工和事项分别核对
-/
def check_1445905ad4fa_33 : Rule :=
  ⟨"市人民政府", "", .organize, none, "开展土壤污染状况详查工作"⟩
theorem rule_1445905ad4fa_33 (e : Evidence) :
    review check_1445905ad4fa_33 e = .matched ↔ confirmed check_1445905ad4fa_33 e :=
  matched_iff check_1445905ad4fa_33 e
example : tests check_1445905ad4fa_33 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《西宁市建设绿色发展样板城市促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3155582451e
原文节选
第三十八条（节选）　市绿色发展协调机构负责全市绿色发展目标任务考核，
分工和明示地域核对
-/
def check_1445905ad4fa_38 : Rule :=
  ⟨"市绿色发展协调机构", "", .responsible, (some "全市"), "绿色发展目标任务考核"⟩
theorem rule_1445905ad4fa_38 (e : Evidence) :
    review check_1445905ad4fa_38 e = .matched ↔ confirmed check_1445905ad4fa_38 e :=
  matched_iff check_1445905ad4fa_38 e
example : tests check_1445905ad4fa_38 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《西宁市有诉必应马上办工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04764758d75f4
原文节选
第六条（节选）　市政务服务主管部门负责有诉必应马上办工作的组织协调，
分工和事项分别核对
-/
def check_2940e00c9d87_6 : Rule :=
  ⟨"市政务服务主管部门", "", .responsible, none, "有诉必应马上办工作的组织协调"⟩
theorem rule_2940e00c9d87_6 (e : Evidence) :
    review check_2940e00c9d87_6 e = .matched ↔ confirmed check_2940e00c9d87_6 e :=
  matched_iff check_2940e00c9d87_6 e
example : tests check_2940e00c9d87_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《西宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd6e92b434b3
原文节选
第七条（节选）　县（区）城市管理主管部门负责监督、检查辖区生活垃圾分类工作实施情况，
分工和事项分别核对
-/
def check_31c67b253720_7 : Rule :=
  ⟨"县（区）城市管理主管部门", "", .responsible, none, "监督、检查辖区生活垃圾分类工作实施情况"⟩
theorem rule_31c67b253720_7 (e : Evidence) :
    review check_31c67b253720_7 e = .matched ↔ confirmed check_31c67b253720_7 e :=
  matched_iff check_31c67b253720_7 e
example : tests check_31c67b253720_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement

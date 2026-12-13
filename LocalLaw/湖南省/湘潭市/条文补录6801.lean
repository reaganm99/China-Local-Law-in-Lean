import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《湘潭市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33ae861b09c3
原文节选
第三十六条（节选）　市住房和城乡建设行政主管部门负责建立、运营、维护全市统一的历史建筑和历史文化街区保护信息平台，
分工和事项分别核对
-/
def check_082a4fa46c50_36 : Rule :=
  ⟨"市住房和城乡建设行政主管部门", "", .responsible, none, "建立、运营、维护全市统一的历史建筑和历史文化街区保护信息平台"⟩
theorem rule_082a4fa46c50_36 (e : Evidence) :
    review check_082a4fa46c50_36 e = .matched ↔ confirmed check_082a4fa46c50_36 e :=
  matched_iff check_082a4fa46c50_36 e
example : tests check_082a4fa46c50_36 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《湘潭市实施《湖南省韶山风景名胜区条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d3127c2f0184f
原文节选
第三条（节选）　湘潭市人民政府组织韶山革命纪念地管理单位、韶山市人民政府协商建立韶山风景名胜区保护和管理协调机制，
分工和事项分别核对
-/
def check_56c02e8356cb_3 : Rule :=
  ⟨"湘潭市人民政府", "", .organize, none, "韶山革命纪念地管理单位、韶山市人民政府协商建立韶山风景名胜区保护和管理协调机制"⟩
theorem rule_56c02e8356cb_3 (e : Evidence) :
    review check_56c02e8356cb_3 e = .matched ↔ confirmed check_56c02e8356cb_3 e :=
  matched_iff check_56c02e8356cb_3 e
example : tests check_56c02e8356cb_3 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《湘潭市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018586458ed01f2a
原文节选
第二十八条（节选）　人民法院牵头负责司法调解工作，
分工和事项分别核对
-/
def check_12f1d109c61f_28 : Rule :=
  ⟨"人民法院", "牵头", .responsible, none, "司法调解工作"⟩
theorem rule_12f1d109c61f_28 (e : Evidence) :
    review check_12f1d109c61f_28 e = .matched ↔ confirmed check_12f1d109c61f_28 e :=
  matched_iff check_12f1d109c61f_28 e
example : tests check_12f1d109c61f_28 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement

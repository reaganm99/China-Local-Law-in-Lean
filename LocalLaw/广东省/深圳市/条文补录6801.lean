import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《深圳市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855667b6736bba
原文节选
第十四条（节选）　常委会任免工作机构负责审查市人民政府、市监察委员会、市中级人民法院、市人民检察院提出的任免案的各种书面材料及有关情况，
分工和事项分别核对
-/
def check_35651e14deb9_14 : Rule :=
  ⟨"常委会任免工作机构", "", .responsible, none, "审查市人民政府、市监察委员会、市中级人民法院、市人民检察院提出的任免案的各种书面材料及有关情况"⟩
theorem rule_35651e14deb9_14 (e : Evidence) :
    review check_35651e14deb9_14 e = .matched ↔ confirmed check_35651e14deb9_14 e :=
  matched_iff check_35651e14deb9_14 e
example : tests check_35651e14deb9_14 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《深圳市职业训练条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3692e2270
原文节选
第二十七条（节选）　劳动部门组织建立职业训练机构评价体系，
分工和事项分别核对
-/
def check_7dfff63d680e_27 : Rule :=
  ⟨"劳动部门", "", .organize, none, "建立职业训练机构评价体系"⟩
theorem rule_7dfff63d680e_27 (e : Evidence) :
    review check_7dfff63d680e_27 e = .matched ↔ confirmed check_7dfff63d680e_27 e :=
  matched_iff check_7dfff63d680e_27 e
example : tests check_7dfff63d680e_27 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

end LocalLaw.Supplement

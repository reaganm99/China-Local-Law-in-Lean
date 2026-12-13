import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《大连市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b441296a3012
原文节选
第十八条（节选）　常务委员会法制工作机构负责拟定立法规划和立法计划草案，
分工和事项分别核对
-/
def check_36c6976a8d08_18 : Rule :=
  ⟨"常务委员会法制工作机构", "", .responsible, none, "拟定立法规划和立法计划草案"⟩
theorem rule_36c6976a8d08_18 (e : Evidence) :
    review check_36c6976a8d08_18 e = .matched ↔ confirmed check_36c6976a8d08_18 e :=
  matched_iff check_36c6976a8d08_18 e
example : tests check_36c6976a8d08_18 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《大连市劳动和社会保险监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa0f8b3ad0
原文节选
第四条（节选）　大连市劳动保障行政部门主管全市的劳动和社会保险监察工作。
分工和明示地域核对
-/
def check_2b221d147d5a_4 : Rule :=
  ⟨"大连市劳动保障行政部门", "", .inCharge, (some "全市的"), "劳动和社会保险监察工作"⟩
theorem rule_2b221d147d5a_4 (e : Evidence) :
    review check_2b221d147d5a_4 e = .matched ↔ confirmed check_2b221d147d5a_4 e :=
  matched_iff check_2b221d147d5a_4 e
example : tests check_2b221d147d5a_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《大连市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e38ef6b3d4237
原文节选
第四十一条（节选）　有关协会组织依照法律、法规和章程，
分工和事项分别核对
-/
def check_a35407d43299_41 : Rule :=
  ⟨"有关协会", "", .organize, none, "依照法律、法规和章程"⟩
theorem rule_a35407d43299_41 (e : Evidence) :
    review check_a35407d43299_41 e = .matched ↔ confirmed check_a35407d43299_41 e :=
  matched_iff check_a35407d43299_41 e
example : tests check_a35407d43299_41 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《大连市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189445eee6f1247
原文节选
第四条（节选）　市交通主管部门负责全市客运出租汽车行业的管理工作，
分工和明示地域核对
-/
def check_968474dd1085_4 : Rule :=
  ⟨"市交通主管部门", "", .responsible, (some "全市"), "客运出租汽车行业的管理工作"⟩
theorem rule_968474dd1085_4 (e : Evidence) :
    review check_968474dd1085_4 e = .matched ↔ confirmed check_968474dd1085_4 e :=
  matched_iff check_968474dd1085_4 e
example : tests check_968474dd1085_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《大连市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280301d544a4
原文节选
第七条（节选）　教育督导机构组织督学开展教育督导工作。
分工和事项分别核对
-/
def check_d7e5847b1a5c_7 : Rule :=
  ⟨"教育督导机构", "", .organize, none, "督学开展教育督导工作"⟩
theorem rule_d7e5847b1a5c_7 (e : Evidence) :
    review check_d7e5847b1a5c_7 e = .matched ↔ confirmed check_d7e5847b1a5c_7 e :=
  matched_iff check_d7e5847b1a5c_7 e
example : tests check_d7e5847b1a5c_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《大连市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932ad3246c5350
原文节选
第三十二条（节选）　市精神文明建设工作机构负责组织制定市民文明公约，
分工和事项分别核对
-/
def check_32261f92ae51_32 : Rule :=
  ⟨"市精神文明建设工作机构", "", .responsible, none, "组织制定市民文明公约"⟩
theorem rule_32261f92ae51_32 (e : Evidence) :
    review check_32261f92ae51_32 e = .matched ↔ confirmed check_32261f92ae51_32 e :=
  matched_iff check_32261f92ae51_32 e
example : tests check_32261f92ae51_32 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《大连市旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a90fae40a98
原文节选
第四十二条（节选）　市及区（市）县人民政府负责本行政区域内的旅游安全工作，
分工和明示地域核对
-/
def check_fbac4d2b03b2_42 : Rule :=
  ⟨"市及区（市）县人民政府", "", .responsible, (some "本行政区域内的"), "旅游安全工作"⟩
theorem rule_fbac4d2b03b2_42 (e : Evidence) :
    review check_fbac4d2b03b2_42 e = .matched ↔ confirmed check_fbac4d2b03b2_42 e :=
  matched_iff check_fbac4d2b03b2_42 e
example : tests check_fbac4d2b03b2_42 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《大连市残疾人保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280173e142ec
原文节选
第三十三条（节选）　具有行政管理职能的市政府派出机构，负责管理区域内的残疾人保障工作。
分工和事项分别核对
-/
def check_074fdcd7c4ad_33 : Rule :=
  ⟨"具有行政管理职能的市政府派出机构", "", .responsible, none, "管理区域内的残疾人保障工作"⟩
theorem rule_074fdcd7c4ad_33 (e : Evidence) :
    review check_074fdcd7c4ad_33 e = .matched ↔ confirmed check_074fdcd7c4ad_33 e :=
  matched_iff check_074fdcd7c4ad_33 e
example : tests check_074fdcd7c4ad_33 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《大连市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280210c443a1
原文节选
第六条（节选）　法律援助机构负责受理、审查法律援助申请，
分工和事项分别核对
-/
def check_ba7f9f4980ba_6 : Rule :=
  ⟨"法律援助机构", "", .responsible, none, "受理、审查法律援助申请"⟩
theorem rule_ba7f9f4980ba_6 (e : Evidence) :
    review check_ba7f9f4980ba_6 e = .matched ↔ confirmed check_ba7f9f4980ba_6 e :=
  matched_iff check_ba7f9f4980ba_6 e
example : tests check_ba7f9f4980ba_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《大连市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4
原文节选
第五条（节选）　市及区（市）县人民政府环境保护委员会，负责研究制定本行政区域的环境保护与生态建设的政策和措施，
分工和事项分别核对
-/
def check_320925f3caed_5 : Rule :=
  ⟨"市及区（市）县人民政府环境保护委员会", "", .responsible, none, "研究制定本行政区域的环境保护与生态建设的政策和措施"⟩
theorem rule_320925f3caed_5 (e : Evidence) :
    review check_320925f3caed_5 e = .matched ↔ confirmed check_320925f3caed_5 e :=
  matched_iff check_320925f3caed_5 e
example : tests check_320925f3caed_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement

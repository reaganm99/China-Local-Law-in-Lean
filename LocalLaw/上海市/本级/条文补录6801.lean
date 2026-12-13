import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《上海市不动产登记若干规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017887c31fbc3c10
原文节选
第二条（节选）　区规划资源部门协助做好本辖区内不动产登记的监督管理工作。
分工和事项分别核对
-/
def check_bf55877ae53a_2 : Rule :=
  ⟨"区规划资源部门", "", .assist, none, "做好本辖区内不动产登记的监督管理工作"⟩
theorem rule_bf55877ae53a_2 (e : Evidence) :
    review check_bf55877ae53a_2 e = .matched ↔ confirmed check_bf55877ae53a_2 e :=
  matched_iff check_bf55877ae53a_2 e
example : tests check_bf55877ae53a_2 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《上海市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f61691001f0
原文节选
第四条（节选）　区供水行政主管部门负责本区供水范围内的供水管理，
分工和事项分别核对
-/
def check_40a5d7374c2c_4 : Rule :=
  ⟨"区供水行政主管部门", "", .responsible, none, "本区供水范围内的供水管理"⟩
theorem rule_40a5d7374c2c_4 (e : Evidence) :
    review check_40a5d7374c2c_4 e = .matched ↔ confirmed check_40a5d7374c2c_4 e :=
  matched_iff check_40a5d7374c2c_4 e
example : tests check_40a5d7374c2c_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《上海市促进多元化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b4d00d84711cc
原文节选
第十条（节选）　市司法行政部门负责牵头建设统一的多元化解矛盾纠纷信息化平台，
分工和事项分别核对
-/
def check_6fc2556db1f8_10 : Rule :=
  ⟨"市司法行政部门", "", .responsible, none, "牵头建设统一的多元化解矛盾纠纷信息化平台"⟩
theorem rule_6fc2556db1f8_10 (e : Evidence) :
    review check_6fc2556db1f8_10 e = .matched ↔ confirmed check_6fc2556db1f8_10 e :=
  matched_iff check_6fc2556db1f8_10 e
example : tests check_6fc2556db1f8_10 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《上海市发展方式绿色转型促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d732a18a61211
原文节选
第五条（节选）　发展改革部门负责对发展方式绿色转型工作的综合协调和监督管理，
分工和事项分别核对
-/
def check_0805a830aefd_5 : Rule :=
  ⟨"发展改革部门", "", .responsible, none, "对发展方式绿色转型工作的综合协调和监督管理"⟩
theorem rule_0805a830aefd_5 (e : Evidence) :
    review check_0805a830aefd_5 e = .matched ↔ confirmed check_0805a830aefd_5 e :=
  matched_iff check_0805a830aefd_5 e
example : tests check_0805a830aefd_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《上海市古树名木和古树后续资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb50922f050c
原文节选
第四条（节选）　市绿化行政管理部门主管本市古树、名木和古树后续资源保护管理工作，
分工和事项分别核对
-/
def check_494cf19965a3_4 : Rule :=
  ⟨"市绿化行政管理部门", "", .inCharge, none, "本市古树、名木和古树后续资源保护管理工作"⟩
theorem rule_494cf19965a3_4 (e : Evidence) :
    review check_494cf19965a3_4 e = .matched ↔ confirmed check_494cf19965a3_4 e :=
  matched_iff check_494cf19965a3_4 e
example : tests check_494cf19965a3_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《上海市合同格式条款监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fdf3bfb74d2
原文节选
第四条（节选）　本市市场监督管理部门负责对格式条款进行监督，
分工和事项分别核对
-/
def check_c6cf1b4271b6_4 : Rule :=
  ⟨"本市市场监督管理部门", "", .responsible, none, "对格式条款进行监督"⟩
theorem rule_c6cf1b4271b6_4 (e : Evidence) :
    review check_c6cf1b4271b6_4 e = .matched ↔ confirmed check_c6cf1b4271b6_4 e :=
  matched_iff check_c6cf1b4271b6_4 e
example : tests check_c6cf1b4271b6_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《上海市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c84951a9f
原文节选
第四条（节选）　区城管执法部门负责本辖区内城市管理综合行政执法工作，
分工和明示地域核对
-/
def check_36f69333fd7f_4 : Rule :=
  ⟨"区城管执法部门", "", .responsible, (some "本辖区内"), "城市管理综合行政执法工作"⟩
theorem rule_36f69333fd7f_4 (e : Evidence) :
    review check_36f69333fd7f_4 e = .matched ↔ confirmed check_36f69333fd7f_4 e :=
  matched_iff check_36f69333fd7f_4 e
example : tests check_36f69333fd7f_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《上海市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859b3aa1915
原文节选
第四条（节选）　市建设行政管理部门主管本市城市道路管理工作，
分工和事项分别核对
-/
def check_228b198d9dc6_4 : Rule :=
  ⟨"市建设行政管理部门", "", .inCharge, none, "本市城市道路管理工作"⟩
theorem rule_228b198d9dc6_4 (e : Evidence) :
    review check_228b198d9dc6_4 e = .matched ↔ confirmed check_228b198d9dc6_4 e :=
  matched_iff check_228b198d9dc6_4 e
example : tests check_228b198d9dc6_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《上海市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301698f9331bb6738
原文节选
第三十一条（节选）　市和区生态环境部门负责本市大气环境质量的监测和对大气污染源的监督监测，
分工和事项分别核对
-/
def check_8cf39f0bccc5_31 : Rule :=
  ⟨"市和区生态环境部门", "", .responsible, none, "本市大气环境质量的监测和对大气污染源的监督监测"⟩
theorem rule_8cf39f0bccc5_31 (e : Evidence) :
    review check_8cf39f0bccc5_31 e = .matched ↔ confirmed check_8cf39f0bccc5_31 e :=
  matched_iff check_8cf39f0bccc5_31 e
example : tests check_8cf39f0bccc5_31 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《上海市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e71b9e903742
原文节选
第三十二条（节选）　村民委员会协助乡、镇人民政府加强农村基础设施、基本公共服务设施、服务管理信息化平台建设，
分工和事项分别核对
-/
def check_0fb7a48fcc14_32 : Rule :=
  ⟨"村民委员会", "", .assist, none, "乡、镇人民政府加强农村基础设施、基本公共服务设施、服务管理信息化平台建设"⟩
theorem rule_0fb7a48fcc14_32 (e : Evidence) :
    review check_0fb7a48fcc14_32 e = .matched ↔ confirmed check_0fb7a48fcc14_32 e :=
  matched_iff check_0fb7a48fcc14_32 e
example : tests check_0fb7a48fcc14_32 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《上海市推进国际金融中心建设条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927552348b44fd
原文节选
第六条（节选）　市地方金融部门负责协调推进上海国际金融中心建设工作，
分工和事项分别核对
-/
def check_7d11432b70f0_6 : Rule :=
  ⟨"市地方金融部门", "", .responsible, none, "协调推进上海国际金融中心建设工作"⟩
theorem rule_7d11432b70f0_6 (e : Evidence) :
    review check_7d11432b70f0_6 e = .matched ↔ confirmed check_7d11432b70f0_6 e :=
  matched_iff check_7d11432b70f0_6 e
example : tests check_7d11432b70f0_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《上海市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e723cb4f377c
原文节选
第三条（节选）　市和区教育督导委员会负责统筹、协调、指导本行政区域内的教育督导工作，
分工和事项分别核对
-/
def check_e1c0a8b502c2_3 : Rule :=
  ⟨"市和区教育督导委员会", "", .responsible, none, "统筹、协调、指导本行政区域内的教育督导工作"⟩
theorem rule_e1c0a8b502c2_3 (e : Evidence) :
    review check_e1c0a8b502c2_3 e = .matched ↔ confirmed check_e1c0a8b502c2_3 e :=
  matched_iff check_e1c0a8b502c2_3 e
example : tests check_e1c0a8b502c2_3 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《上海市气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019318f20e052871
原文节选
第十条（节选）　市气象主管机构组织开展本市气候资源的综合调查，
分工和事项分别核对
-/
def check_3d1bc764b829_10 : Rule :=
  ⟨"市气象主管机构", "", .organize, none, "开展本市气候资源的综合调查"⟩
theorem rule_3d1bc764b829_10 (e : Evidence) :
    review check_3d1bc764b829_10 e = .matched ↔ confirmed check_3d1bc764b829_10 e :=
  matched_iff check_3d1bc764b829_10 e
example : tests check_3d1bc764b829_10 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《上海市漕河泾新兴技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fc907042cc9
原文节选
第六条（节选）　上海市人民政府主管外国投资工作的部门是开发区的管理机构，
分工和事项分别核对
-/
def check_572b20767c6d_6 : Rule :=
  ⟨"上海市人民政府", "", .inCharge, none, "外国投资工作的部门是开发区的管理机构"⟩
theorem rule_572b20767c6d_6 (e : Evidence) :
    review check_572b20767c6d_6 e = .matched ↔ confirmed check_572b20767c6d_6 e :=
  matched_iff check_572b20767c6d_6 e
example : tests check_572b20767c6d_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第四十三条（节选）　市人民政府组织制定市粮食应急预案，
分工和事项分别核对
-/
def check_184b7bdb6999_43 : Rule :=
  ⟨"市人民政府", "", .organize, none, "制定市粮食应急预案"⟩
theorem rule_184b7bdb6999_43 (e : Evidence) :
    review check_184b7bdb6999_43 e = .matched ↔ confirmed check_184b7bdb6999_43 e :=
  matched_iff check_184b7bdb6999_43 e
example : tests check_184b7bdb6999_43 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《上海市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6808018692768bf90004
原文节选
第三条（节选）　市计量行政部门负责本市的计量监督管理工作，
分工和明示地域核对
-/
def check_65e3201e740e_3 : Rule :=
  ⟨"市计量行政部门", "", .responsible, (some "本市的"), "计量监督管理工作"⟩
theorem rule_65e3201e740e_3 (e : Evidence) :
    review check_65e3201e740e_3 e = .matched ↔ confirmed check_65e3201e740e_3 e :=
  matched_iff check_65e3201e740e_3 e
example : tests check_65e3201e740e_3 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement

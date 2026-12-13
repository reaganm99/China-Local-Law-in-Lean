import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《辽宁省人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d971c4e0b
原文节选
第十八条（节选）　省人民代表大会常务委员会负责将代表议案审议意见报告、常务委员会决定和实施情况报告，
分工和事项分别核对
-/
def check_a0b54798f6c9_18 : Rule :=
  ⟨"省人民代表大会常务委员会", "", .responsible, none, "将代表议案审议意见报告、常务委员会决定和实施情况报告"⟩
theorem rule_a0b54798f6c9_18 (e : Evidence) :
    review check_a0b54798f6c9_18 e = .matched ↔ confirmed check_a0b54798f6c9_18 e :=
  matched_iff check_a0b54798f6c9_18 e
example : tests check_a0b54798f6c9_18 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《辽宁省促进市场公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff0d50764ec
原文节选
第五条（节选）　其他有关部门负责各自职责范围内的促进市场公平竞争工作。
分工和事项分别核对
-/
def check_88c94f584724_5 : Rule :=
  ⟨"其他有关部门", "", .responsible, none, "各自职责范围内的促进市场公平竞争工作"⟩
theorem rule_88c94f584724_5 (e : Evidence) :
    review check_88c94f584724_5 e = .matched ↔ confirmed check_88c94f584724_5 e :=
  matched_iff check_88c94f584724_5 e
example : tests check_88c94f584724_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《辽宁省兽医管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ca30f1be1
原文节选
第四条（节选）　省人民政府畜牧兽医行政主管部门主管全省兽医的监督管理工作。
分工和明示地域核对
-/
def check_dd716b4fb974_4 : Rule :=
  ⟨"省人民政府畜牧兽医行政主管部门", "", .inCharge, (some "全省"), "兽医的监督管理工作"⟩
theorem rule_dd716b4fb974_4 (e : Evidence) :
    review check_dd716b4fb974_4 e = .matched ↔ confirmed check_dd716b4fb974_4 e :=
  matched_iff check_dd716b4fb974_4 e
example : tests check_dd716b4fb974_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《辽宁省地下水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202bdcc10323c
原文节选
第二十二条（节选）　省人民政府水行政主管部门组织地下水资源动态监测站网建设和监测工作。
分工和事项分别核对
-/
def check_696461d51eb4_22 : Rule :=
  ⟨"省人民政府水行政主管部门", "", .organize, none, "地下水资源动态监测站网建设和监测工作"⟩
theorem rule_696461d51eb4_22 (e : Evidence) :
    review check_696461d51eb4_22 e = .matched ↔ confirmed check_696461d51eb4_22 e :=
  matched_iff check_696461d51eb4_22 e
example : tests check_696461d51eb4_22 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第十九条（节选）　生态环境主管部门负责组织建设与管理本行政区域大气环境质量和大气污染源监测网，
分工和事项分别核对
-/
def check_c35d5f74b45e_19 : Rule :=
  ⟨"生态环境主管部门", "", .responsible, none, "组织建设与管理本行政区域大气环境质量和大气污染源监测网"⟩
theorem rule_c35d5f74b45e_19 (e : Evidence) :
    review check_c35d5f74b45e_19 e = .matched ↔ confirmed check_c35d5f74b45e_19 e :=
  matched_iff check_c35d5f74b45e_19 e
example : tests check_c35d5f74b45e_19 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《辽宁省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a6c0a6d57
原文节选
第十五条（节选）　县教育主管部门负责幼儿园年度检验工作和动态监管，
分工和事项分别核对
-/
def check_c9f258317277_15 : Rule :=
  ⟨"县教育主管部门", "", .responsible, none, "幼儿园年度检验工作和动态监管"⟩
theorem rule_c9f258317277_15 (e : Evidence) :
    review check_c9f258317277_15 e = .matched ↔ confirmed check_c9f258317277_15 e :=
  matched_iff check_c9f258317277_15 e
example : tests check_c9f258317277_15 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《辽宁省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4d471932ce
原文节选
第五条（节选）　联席会议负责研究、制定农民专业合作社发展的具体扶持政策，
分工和事项分别核对
-/
def check_7ce4974ab7a9_5 : Rule :=
  ⟨"联席会议", "", .responsible, none, "研究、制定农民专业合作社发展的具体扶持政策"⟩
theorem rule_7ce4974ab7a9_5 (e : Evidence) :
    review check_7ce4974ab7a9_5 e = .matched ↔ confirmed check_7ce4974ab7a9_5 e :=
  matched_iff check_7ce4974ab7a9_5 e
example : tests check_7ce4974ab7a9_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《辽宁省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681fac26d3
原文节选
第四十七条（节选）　县级以上人民政府劳动行政主管部门，负责监督《矿山安全法》和本办法的实施。
分工和事项分别核对
-/
def check_8b7aaf407bf8_47 : Rule :=
  ⟨"县级以上人民政府劳动行政主管部门", "", .responsible, none, "监督《矿山安全法》和本办法的实施"⟩
theorem rule_8b7aaf407bf8_47 (e : Evidence) :
    review check_8b7aaf407bf8_47 e = .matched ↔ confirmed check_8b7aaf407bf8_47 e :=
  matched_iff check_8b7aaf407bf8_47 e
example : tests check_8b7aaf407bf8_47 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《辽宁省实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff30e8406d
原文节选
第六条（节选）　各级科学技术行政部门，负责本行政区域内科学技术工作的宏观管理和统筹协调。
分工和明示地域核对
-/
def check_6624395082bc_6 : Rule :=
  ⟨"各级科学技术行政部门", "", .responsible, (some "本行政区域内"), "科学技术工作的宏观管理和统筹协调"⟩
theorem rule_6624395082bc_6 (e : Evidence) :
    review check_6624395082bc_6 e = .matched ↔ confirmed check_6624395082bc_6 e :=
  matched_iff check_6624395082bc_6 e
example : tests check_6624395082bc_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《辽宁省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b29a2f3411ca8
原文节选
第三十一条（节选）　水利工程管理单位具体负责水利工程的运行维护和安全管理。
分工和事项分别核对
-/
def check_9e757a629462_31 : Rule :=
  ⟨"水利工程管理单位", "具体", .responsible, none, "水利工程的运行维护和安全管理"⟩
theorem rule_9e757a629462_31 (e : Evidence) :
    review check_9e757a629462_31 e = .matched ↔ confirmed check_9e757a629462_31 e :=
  matched_iff check_9e757a629462_31 e
example : tests check_9e757a629462_31 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《辽宁省水文条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202c599ac32bf
原文节选
第四条（节选）　省水行政主管部门主管本行政区域内的水文工作，
分工和明示地域核对
-/
def check_5448d1d67fce_4 : Rule :=
  ⟨"省水行政主管部门", "", .inCharge, (some "本行政区域内的"), "水文工作"⟩
theorem rule_5448d1d67fce_4 (e : Evidence) :
    review check_5448d1d67fce_4 e = .matched ↔ confirmed check_5448d1d67fce_4 e :=
  matched_iff check_5448d1d67fce_4 e
example : tests check_5448d1d67fce_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《辽宁省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f1511229e1ce9
原文节选
第四条（节选）　县级以上地方人民政府的有关部门协助同级人民政府自然资源主管部门做好矿产资源勘查、开采的监督管理工作。
分工和事项分别核对
-/
def check_4d35f96b8c0c_4 : Rule :=
  ⟨"县级以上地方人民政府的有关部门", "", .assist, none, "同级人民政府自然资源主管部门做好矿产资源勘查、开采的监督管理工作"⟩
theorem rule_4d35f96b8c0c_4 (e : Evidence) :
    review check_4d35f96b8c0c_4 e = .matched ↔ confirmed check_4d35f96b8c0c_4 e :=
  matched_iff check_4d35f96b8c0c_4 e
example : tests check_4d35f96b8c0c_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《辽宁省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec64d309245f
原文节选
第五条（节选）　常务委员会有关工作机构承担对本级预算草案初步方案及上一年预算执行情况初步审查的具体工作，
分工和事项分别核对
-/
def check_1310e570443d_5 : Rule :=
  ⟨"常务委员会有关工作机构", "", .undertake, none, "对本级预算草案初步方案及上一年预算执行情况初步审查的具体工作"⟩
theorem rule_1310e570443d_5 (e : Evidence) :
    review check_1310e570443d_5 e = .matched ↔ confirmed check_1310e570443d_5 e :=
  matched_iff check_1310e570443d_5 e
example : tests check_1310e570443d_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .otherRole, .matched] := by rfl

end LocalLaw.Supplement

import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《昆山深化两岸产业合作试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee3de5050105
原文节选
第八条（节选）　昆山市人民政府具体负责试验区的开发、建设、管理和服务等事务。
分工和事项分别核对
-/
def check_7fc69fc23cde_8 : Rule :=
  ⟨"昆山市人民政府", "具体", .responsible, none, "试验区的开发、建设、管理和服务等事务"⟩
theorem rule_7fc69fc23cde_8 (e : Evidence) :
    review check_7fc69fc23cde_8 e = .matched ↔ confirmed check_7fc69fc23cde_8 e :=
  matched_iff check_7fc69fc23cde_8 e
example : tests check_7fc69fc23cde_8 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《江苏省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018431e85f821539
原文节选
第十六条（节选）　省司法行政部门负责统筹推进本省公共法律服务热线平台建设，
分工和事项分别核对
-/
def check_0c30386814eb_16 : Rule :=
  ⟨"省司法行政部门", "", .responsible, none, "统筹推进本省公共法律服务热线平台建设"⟩
theorem rule_0c30386814eb_16 (e : Evidence) :
    review check_0c30386814eb_16 e = .matched ↔ confirmed check_0c30386814eb_16 e :=
  matched_iff check_0c30386814eb_16 e
example : tests check_0c30386814eb_16 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《江苏省公证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c887f60967
原文节选
第三十四条（节选）　江苏省公证协会承担本省与台湾地区之间公证书查证和副本的寄送事项。
分工和事项分别核对
-/
def check_0b7b3c3720a4_34 : Rule :=
  ⟨"江苏省公证协会", "", .undertake, none, "本省与台湾地区之间公证书查证和副本的寄送事项"⟩
theorem rule_0b7b3c3720a4_34 (e : Evidence) :
    review check_0b7b3c3720a4_34 e = .matched ↔ confirmed check_0b7b3c3720a4_34 e :=
  matched_iff check_0b7b3c3720a4_34 e
example : tests check_0b7b3c3720a4_34 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .otherRole, .matched] := by rfl

/- 《江苏省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c644350714
原文节选
第四条（节选）　地方各级人民政府负责本行政区域内农村扶贫开发工作，
分工和明示地域核对
-/
def check_bd0e0ea9d2b9_4 : Rule :=
  ⟨"地方各级人民政府", "", .responsible, (some "本行政区域内"), "农村扶贫开发工作"⟩
theorem rule_bd0e0ea9d2b9_4 (e : Evidence) :
    review check_bd0e0ea9d2b9_4 e = .matched ↔ confirmed check_bd0e0ea9d2b9_4 e :=
  matched_iff check_bd0e0ea9d2b9_4 e
example : tests check_bd0e0ea9d2b9_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《江苏省农村水利条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d0784e0c4754
原文节选
第四十二条（节选）　灌区管理单位负责灌区日常运行和维护，
分工和事项分别核对
-/
def check_f9e081984c0b_42 : Rule :=
  ⟨"灌区管理单位", "", .responsible, none, "灌区日常运行和维护"⟩
theorem rule_f9e081984c0b_42 (e : Evidence) :
    review check_f9e081984c0b_42 e = .matched ↔ confirmed check_f9e081984c0b_42 e :=
  matched_iff check_f9e081984c0b_42 e
example : tests check_f9e081984c0b_42 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《江苏省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
原文节选
第五十一条（节选）　农业农村主管部门负责指导农业固体废物回收利用体系建设，
分工和事项分别核对
-/
def check_b3896a6eb331_51 : Rule :=
  ⟨"农业农村主管部门", "", .responsible, none, "指导农业固体废物回收利用体系建设"⟩
theorem rule_b3896a6eb331_51 (e : Evidence) :
    review check_b3896a6eb331_51 e = .matched ↔ confirmed check_b3896a6eb331_51 e :=
  matched_iff check_b3896a6eb331_51 e
example : tests check_b3896a6eb331_51 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文节选
第五条（节选）　有关人民政府组织编制城市总体规划、镇总体规划、乡规划和村庄规划，
分工和事项分别核对
-/
def check_29cc7912d1b1_5 : Rule :=
  ⟨"有关人民政府", "", .organize, none, "编制城市总体规划、镇总体规划、乡规划和村庄规划"⟩
theorem rule_29cc7912d1b1_5 (e : Evidence) :
    review check_29cc7912d1b1_5 e = .matched ↔ confirmed check_29cc7912d1b1_5 e :=
  matched_iff check_29cc7912d1b1_5 e
example : tests check_29cc7912d1b1_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《江苏省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839ffa37969
原文节选
第十四条（节选）　县级以上地方各级人民政府农业有关行政主管部门，负责本行政区域内基本农田的质量管理，
分工和明示地域核对
-/
def check_34af40edb745_14 : Rule :=
  ⟨"县级以上地方各级人民政府农业有关行政主管部门", "", .responsible, (some "本行政区域内"), "基本农田的质量管理"⟩
theorem rule_34af40edb745_14 (e : Evidence) :
    review check_34af40edb745_14 e = .matched ↔ confirmed check_34af40edb745_14 e :=
  matched_iff check_34af40edb745_14 e
example : tests check_34af40edb745_14 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《江苏省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
原文节选
第四十条（节选）　有关协会组织依照法律、法规和章程加强行业自律，
分工和事项分别核对
-/
def check_003a0d56f5bc_40 : Rule :=
  ⟨"有关协会", "", .organize, none, "依照法律、法规和章程加强行业自律"⟩
theorem rule_003a0d56f5bc_40 (e : Evidence) :
    review check_003a0d56f5bc_40 e = .matched ↔ confirmed check_003a0d56f5bc_40 e :=
  matched_iff check_003a0d56f5bc_40 e
example : tests check_003a0d56f5bc_40 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《江苏省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128382aee77a3
原文节选
第三条（节选）　县级以上地方各级人民政府负责侨务工作的机构，
分工和事项分别核对
-/
def check_1b8f62231854_3 : Rule :=
  ⟨"县级以上地方各级人民政府", "", .responsible, none, "侨务工作的机构"⟩
theorem rule_1b8f62231854_3 (e : Evidence) :
    review check_1b8f62231854_3 e = .matched ↔ confirmed check_1b8f62231854_3 e :=
  matched_iff check_1b8f62231854_3 e
example : tests check_1b8f62231854_3 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《江苏省收费公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9382e0a8e
原文节选
第四条（节选）　省人民政府交通运输主管部门主管全省收费公路管理工作，
分工和明示地域核对
-/
def check_1fe930c4113d_4 : Rule :=
  ⟨"省人民政府交通运输主管部门", "", .inCharge, (some "全省"), "收费公路管理工作"⟩
theorem rule_1fe930c4113d_4 (e : Evidence) :
    review check_1fe930c4113d_4 e = .matched ↔ confirmed check_1fe930c4113d_4 e :=
  matched_iff check_1fe930c4113d_4 e
example : tests check_1fe930c4113d_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《江苏省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb032da389a
原文节选
第十四条（节选）　省人民政府组织生态环境等主管部门根据国家下达的重点水污染物排放总量控制指标，
分工和事项分别核对
-/
def check_68c7c935e7ba_14 : Rule :=
  ⟨"省人民政府", "", .organize, none, "生态环境等主管部门根据国家下达的重点水污染物排放总量控制指标"⟩
theorem rule_68c7c935e7ba_14 (e : Evidence) :
    review check_68c7c935e7ba_14 e = .matched ↔ confirmed check_68c7c935e7ba_14 e :=
  matched_iff check_68c7c935e7ba_14 e
example : tests check_68c7c935e7ba_14 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《江苏省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d160256f48a5
原文节选
第六条（节选）　沿海乡（镇）人民政府协助县级自然资源行政主管部门加强渔业养殖用海的海域使用管理、调查处理渔业养殖用海纠纷。
分工和事项分别核对
-/
def check_4a1e892b9c1c_6 : Rule :=
  ⟨"沿海乡（镇）人民政府", "", .assist, none, "县级自然资源行政主管部门加强渔业养殖用海的海域使用管理、调查处理渔业养殖用海纠纷"⟩
theorem rule_4a1e892b9c1c_6 (e : Evidence) :
    review check_4a1e892b9c1c_6 e = .matched ↔ confirmed check_4a1e892b9c1c_6 e :=
  matched_iff check_4a1e892b9c1c_6 e
example : tests check_4a1e892b9c1c_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《江苏省海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a6731f94606e9
原文节选
第六条（节选）　省自然资源部门主管全省海洋经济发展工作。
分工和明示地域核对
-/
def check_0a7fe08d0cdf_6 : Rule :=
  ⟨"省自然资源部门", "", .inCharge, (some "全省"), "海洋经济发展工作"⟩
theorem rule_0a7fe08d0cdf_6 (e : Evidence) :
    review check_0a7fe08d0cdf_6 e = .matched ↔ confirmed check_0a7fe08d0cdf_6 e :=
  matched_iff check_0a7fe08d0cdf_6 e
example : tests check_0a7fe08d0cdf_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《江苏省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc67bb04853
原文节选
第五条（节选）　林业主管部门负责本行政区域内湿地资源的监督管理，
分工和明示地域核对
-/
def check_76bd6ac33b75_5 : Rule :=
  ⟨"林业主管部门", "", .responsible, (some "本行政区域内"), "湿地资源的监督管理"⟩
theorem rule_76bd6ac33b75_5 (e : Evidence) :
    review check_76bd6ac33b75_5 e = .matched ↔ confirmed check_76bd6ac33b75_5 e :=
  matched_iff check_76bd6ac33b75_5 e
example : tests check_76bd6ac33b75_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《江苏省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a797a79f1
原文节选
第六条（节选）　县级以上科学技术行政主管部门牵头负责本行政区域内的科普工作，
分工和明示地域核对
-/
def check_612dcd9a0340_6 : Rule :=
  ⟨"县级以上科学技术行政主管部门", "牵头", .responsible, (some "本行政区域内的"), "科普工作"⟩
theorem rule_612dcd9a0340_6 (e : Evidence) :
    review check_612dcd9a0340_6 e = .matched ↔ confirmed check_612dcd9a0340_6 e :=
  matched_iff check_612dcd9a0340_6 e
example : tests check_612dcd9a0340_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《江苏省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a797a79f1
原文节选
第八条（节选）　科普联席会议负责审议全省科普工作的重大政策和发展规划、计划；
分工和事项分别核对
-/
def check_612dcd9a0340_8 : Rule :=
  ⟨"科普联席会议", "", .responsible, none, "审议全省科普工作的重大政策和发展规划、计划"⟩
theorem rule_612dcd9a0340_8 (e : Evidence) :
    review check_612dcd9a0340_8 e = .matched ↔ confirmed check_612dcd9a0340_8 e :=
  matched_iff check_612dcd9a0340_8 e
example : tests check_612dcd9a0340_8 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《江苏省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c26e57f2101
原文节选
第五十条（节选）　县级以上地方人民政府组织协调本行政区域内的粮食流通监督管理，
分工和事项分别核对
-/
def check_41ab8e815aa6_50 : Rule :=
  ⟨"县级以上地方人民政府", "", .organize, none, "协调本行政区域内的粮食流通监督管理"⟩
theorem rule_41ab8e815aa6_50 (e : Evidence) :
    review check_41ab8e815aa6_50 e = .matched ↔ confirmed check_41ab8e815aa6_50 e :=
  matched_iff check_41ab8e815aa6_50 e
example : tests check_41ab8e815aa6_50 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《江苏省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a67bf710406a4
原文节选
第六条（节选）　教育部门负责职业教育校企合作的统筹协调、规划指导、综合管理和服务保障，
分工和事项分别核对
-/
def check_0b90049f13c7_6 : Rule :=
  ⟨"教育部门", "", .responsible, none, "职业教育校企合作的统筹协调、规划指导、综合管理和服务保障"⟩
theorem rule_0b90049f13c7_6 (e : Evidence) :
    review check_0b90049f13c7_6 e = .matched ↔ confirmed check_0b90049f13c7_6 e :=
  matched_iff check_0b90049f13c7_6 e
example : tests check_0b90049f13c7_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《江苏省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c2981ec6299
原文节选
第五条（节选）　省水行政主管部门负责全省节约用水工作，
分工和明示地域核对
-/
def check_9398348b5efe_5 : Rule :=
  ⟨"省水行政主管部门", "", .responsible, (some "全省"), "节约用水工作"⟩
theorem rule_9398348b5efe_5 (e : Evidence) :
    review check_9398348b5efe_5 e = .matched ↔ confirmed check_9398348b5efe_5 e :=
  matched_iff check_9398348b5efe_5 e
example : tests check_9398348b5efe_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《江苏省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccaeaee704d2c
原文节选
第二十三条（节选）　县级以上地方人民政府管理机关事务工作的机构负责本级公共机构节能监督管理工作，
分工和事项分别核对
-/
def check_aab5993d91c1_23 : Rule :=
  ⟨"县级以上地方人民政府管理机关事务工作的机构", "", .responsible, none, "本级公共机构节能监督管理工作"⟩
theorem rule_aab5993d91c1_23 (e : Evidence) :
    review check_aab5993d91c1_23 e = .matched ↔ confirmed check_aab5993d91c1_23 e :=
  matched_iff check_aab5993d91c1_23 e
example : tests check_aab5993d91c1_23 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《江苏省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c93ef10d00c72
原文节选
第五条（节选）　财政部门牵头组织协调本行政区域财会监督工作，
分工和事项分别核对
-/
def check_4f7a9ca15ba2_5 : Rule :=
  ⟨"财政部门", "牵头", .organize, none, "协调本行政区域财会监督工作"⟩
theorem rule_4f7a9ca15ba2_5 (e : Evidence) :
    review check_4f7a9ca15ba2_5 e = .matched ↔ confirmed check_4f7a9ca15ba2_5 e :=
  matched_iff check_4f7a9ca15ba2_5 e
example : tests check_4f7a9ca15ba2_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《江苏省长江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb0edf338ad
原文节选
第十六条（节选）　省生态环境主管部门负责组织沿江地区水质监测网络，
分工和事项分别核对
-/
def check_d9f6219c5c9a_16 : Rule :=
  ⟨"省生态环境主管部门", "", .responsible, none, "组织沿江地区水质监测网络"⟩
theorem rule_d9f6219c5c9a_16 (e : Evidence) :
    review check_d9f6219c5c9a_16 e = .matched ↔ confirmed check_d9f6219c5c9a_16 e :=
  matched_iff check_d9f6219c5c9a_16 e
example : tests check_d9f6219c5c9a_16 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《江苏省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892517e48f1
原文节选
第六条（节选）　县级以上地方人民政府抗震救灾指挥机构负责统一领导、指挥和协调本行政区域的抗震救灾工作，
分工和事项分别核对
-/
def check_63d1cbdae674_6 : Rule :=
  ⟨"县级以上地方人民政府抗震救灾指挥机构", "", .responsible, none, "统一领导、指挥和协调本行政区域的抗震救灾工作"⟩
theorem rule_63d1cbdae674_6 (e : Evidence) :
    review check_63d1cbdae674_6 e = .matched ↔ confirmed check_63d1cbdae674_6 e :=
  matched_iff check_63d1cbdae674_6 e
example : tests check_63d1cbdae674_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《江苏省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892517e48f1
原文节选
第二十三条（节选）　县级以上地方人民政府负责项目审批的部门及有关部门，
分工和事项分别核对
-/
def check_63d1cbdae674_23 : Rule :=
  ⟨"县级以上地方人民政府", "", .responsible, none, "项目审批的部门及有关部门"⟩
theorem rule_63d1cbdae674_23 (e : Evidence) :
    review check_63d1cbdae674_23 e = .matched ↔ confirmed check_63d1cbdae674_23 e :=
  matched_iff check_63d1cbdae674_23 e
example : tests check_63d1cbdae674_23 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文节选
第六十条（节选）　县级以上地方人民政府组织食品安全监督管理、农业农村等部门制定本行政区域的食品安全年度监督管理计划，
分工和事项分别核对
-/
def check_62d68ff1a1b0_60 : Rule :=
  ⟨"县级以上地方人民政府", "", .organize, none, "食品安全监督管理、农业农村等部门制定本行政区域的食品安全年度监督管理计划"⟩
theorem rule_62d68ff1a1b0_60 (e : Evidence) :
    review check_62d68ff1a1b0_60 e = .matched ↔ confirmed check_62d68ff1a1b0_60 e :=
  matched_iff check_62d68ff1a1b0_60 e
example : tests check_62d68ff1a1b0_60 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

end LocalLaw.Supplement

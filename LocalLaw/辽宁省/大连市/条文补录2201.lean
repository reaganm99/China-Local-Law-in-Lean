import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第六条（节选）　会议召开的日期由市人民代表大会常务委员会决定并予以公布。
决定审批主体
-/
def check_212099df0f53_6 : Rule := ⟨"会议召开的日期", "市人民代表大会常务委员会", .decide, "决定并予以公布", false, false⟩
theorem rule_212099df0f53_6 (e : Evidence) :
    review check_212099df0f53_6 e = .missing ↔ gap check_212099df0f53_6 e :=
  gap_iff check_212099df0f53_6 e
example : tests check_212099df0f53_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《大连市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa57d7d986c57
原文节选
第二十七条（节选）　举行秘密会议，经主席团征求各代表团的意见后，由主席团会议决定。
决定审批主体
-/
def check_212099df0f53_27 : Rule := ⟨"举行秘密会议，经主席团征求各代表团的意见后，", "主席团会议", .decide, "决定", false, false⟩
theorem rule_212099df0f53_27 (e : Evidence) :
    review check_212099df0f53_27 e = .missing ↔ gap check_212099df0f53_27 e :=
  gap_iff check_212099df0f53_27 e
example : tests check_212099df0f53_27 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《大连市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad0c9b00be8
原文节选
第十九条（节选）　对既有居住建筑，由人民政府有关部门组织逐步进行计量用热改造。
组织实施主体
-/
def check_374104cb7bb5_19 : Rule := ⟨"对既有居住建筑，", "人民政府有关部门", .organize, "组织逐步进行计量用热改造", false, false⟩
theorem rule_374104cb7bb5_19 (e : Evidence) :
    review check_374104cb7bb5_19 e = .missing ↔ gap check_374104cb7bb5_19 e :=
  gap_iff check_374104cb7bb5_19 e
example : tests check_374104cb7bb5_19 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《大连市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad0c9b00be8
原文节选
第二十八条（节选）　属于按表计量交费的，热源至热量表（包括热量表）部分由供热单位负责，
办理管理主体
-/
def check_374104cb7bb5_28 : Rule := ⟨"属于按表计量交费的，热源至热量表（包括热量表）部分", "供热单位", .administer, "负责", false, false⟩
theorem rule_374104cb7bb5_28 (e : Evidence) :
    review check_374104cb7bb5_28 e = .missing ↔ gap check_374104cb7bb5_28 e :=
  gap_iff check_374104cb7bb5_28 e
example : tests check_374104cb7bb5_28 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《大连市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfa58cd40a19
原文节选
第二十二条（节选）　县（市）人民政府自然资源主管部门负责编制本行政区域内的历史文化街区保护规划，报省住房和城乡建设主管部门审查后，由本级人民政府审批。
决定审批主体
-/
def check_2028b2c6187d_22 : Rule := ⟨"县（市）人民政府自然资源主管部门负责编制本行政区域内的历史文化街区保护规划，报省住房和城乡建设主管部门审查后，", "本级人民政府", .decide, "审批", false, false⟩
theorem rule_2028b2c6187d_22 (e : Evidence) :
    review check_2028b2c6187d_22 e = .missing ↔ gap check_2028b2c6187d_22 e :=
  gap_iff check_2028b2c6187d_22 e
example : tests check_2028b2c6187d_22 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文节选
第十四条（节选）　乡（镇）国土空间总体规划与县（市）国土空间总体规划合并编制的，由县（市）人民政府组织编制，
组织实施主体
-/
def check_a10de80f26eb_14 : Rule := ⟨"乡（镇）国土空间总体规划与县（市）国土空间总体规划合并编制的，", "县（市）人民政府", .organize, "组织编制", false, false⟩
theorem rule_a10de80f26eb_14 (e : Evidence) :
    review check_a10de80f26eb_14 e = .missing ↔ gap check_a10de80f26eb_14 e :=
  gap_iff check_a10de80f26eb_14 e
example : tests check_a10de80f26eb_14 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文节选
第四十五条（节选）　城镇建设项目生成的具体管理办法由市人民政府制定。
制定编制主体
-/
def check_a10de80f26eb_45 : Rule := ⟨"城镇建设项目生成的具体管理办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_a10de80f26eb_45 (e : Evidence) :
    review check_a10de80f26eb_45 e = .missing ↔ gap check_a10de80f26eb_45 e :=
  gap_iff check_a10de80f26eb_45 e
example : tests check_a10de80f26eb_45 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《大连市城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e0f8ae07cad
原文节选
第五十一条（节选）　修建妨碍市政设施功能发挥和安全的建筑物、构筑物在限期内不能自行拆除的，擅自堆放物资妨碍市政设施使用和养护、在限期内不能清除的，由城市市政设施行政主管部门依法组织拆除、清除，
组织实施主体
-/
def check_ab2ca66d99b5_51 : Rule := ⟨"修建妨碍市政设施功能发挥和安全的建筑物、构筑物在限期内不能自行拆除的，擅自堆放物资妨碍市政设施使用和养护、在限期内不能清除的，", "城市市政设施行政主管部门", .organize, "组织拆除、清除", true, false⟩
theorem rule_ab2ca66d99b5_51 (e : Evidence) :
    review check_ab2ca66d99b5_51 e = .missing ↔ gap check_ab2ca66d99b5_51 e :=
  gap_iff check_ab2ca66d99b5_51 e
example : tests check_ab2ca66d99b5_51 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《大连市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba7f0656b0f73
原文节选
第四十六条（节选）　农村燃气管理的具体办法由市人民政府组织有关部门制定。
组织实施主体
-/
def check_5f04f24adbbb_46 : Rule := ⟨"农村燃气管理的具体办法", "市人民政府", .organize, "组织有关部门制定", false, false⟩
theorem rule_5f04f24adbbb_46 (e : Evidence) :
    review check_5f04f24adbbb_46 e = .missing ↔ gap check_5f04f24adbbb_46 e :=
  gap_iff check_5f04f24adbbb_46 e
example : tests check_5f04f24adbbb_46 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《大连市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189445eee6f1247
原文节选
第二十四条（节选）　设置在火车站、码头、机场、汽车客运站的客运出租汽车停车场（站）由客运出租汽车管理机构统一管理。
办理管理主体
-/
def check_968474dd1085_24 : Rule := ⟨"设置在火车站、码头、机场、汽车客运站的客运出租汽车停车场（站）", "客运出租汽车管理机构", .administer, "统一管理", false, false⟩
theorem rule_968474dd1085_24 (e : Evidence) :
    review check_968474dd1085_24 e = .missing ↔ gap check_968474dd1085_24 e :=
  gap_iff check_968474dd1085_24 e
example : tests check_968474dd1085_24 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《大连市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e6108730049
原文节选
第四十八条（节选）　大连市革命烈士陵园管理办法，由市退役军人事务主管部门另行制定。
制定编制主体
-/
def check_e2dbbb55ca39_48 : Rule := ⟨"大连市革命烈士陵园管理办法，", "市退役军人事务主管部门", .prepare, "制定", false, true⟩
theorem rule_e2dbbb55ca39_48 (e : Evidence) :
    review check_e2dbbb55ca39_48 e = .missing ↔ gap check_e2dbbb55ca39_48 e :=
  gap_iff check_e2dbbb55ca39_48 e
example : tests check_e2dbbb55ca39_48 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《大连市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c30bf38c73115
原文节选
第二十二条（节选）　水土保持方案报告书根据项目审批权限由相应级别的人民政府水行政主管部门审批。
决定审批主体
-/
def check_fe93f5db987d_22 : Rule := ⟨"水土保持方案报告书根据项目审批权限", "相应级别的人民政府水行政主管部门", .decide, "审批", false, false⟩
theorem rule_fe93f5db987d_22 (e : Evidence) :
    review check_fe93f5db987d_22 e = .missing ↔ gap check_fe93f5db987d_22 e :=
  gap_iff check_fe93f5db987d_22 e
example : tests check_fe93f5db987d_22 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《大连市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c30bf38c73115
原文节选
第三十四条（节选）　生产建设项目在生产建设过程中造成的水土流失，由生产建设单位负责治理；
办理管理主体
-/
def check_fe93f5db987d_34 : Rule := ⟨"生产建设项目在生产建设过程中造成的水土流失，", "生产建设单位", .administer, "负责治理", false, false⟩
theorem rule_fe93f5db987d_34 (e : Evidence) :
    review check_fe93f5db987d_34 e = .missing ↔ gap check_fe93f5db987d_34 e :=
  gap_iff check_fe93f5db987d_34 e
example : tests check_fe93f5db987d_34 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《大连市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f09e30b24084
原文节选
第十二条（节选）　水资源专业规划，由水行政主管部门依法编制，
制定编制主体
-/
def check_0e48293ea89e_12 : Rule := ⟨"水资源专业规划，", "水行政主管部门", .prepare, "编制", true, false⟩
theorem rule_0e48293ea89e_12 (e : Evidence) :
    review check_0e48293ea89e_12 e = .missing ↔ gap check_0e48293ea89e_12 e :=
  gap_iff check_0e48293ea89e_12 e
example : tests check_0e48293ea89e_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《大连市海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747bc588340b1b
原文节选
第十八条（节选）　跨部门的重大海洋环境保护工作，由市生态环境主管部门协调；
组织实施主体
-/
def check_5dad91f0e2d5_18 : Rule := ⟨"跨部门的重大海洋环境保护工作，", "市生态环境主管部门", .organize, "协调", false, false⟩
theorem rule_5dad91f0e2d5_18 (e : Evidence) :
    review check_5dad91f0e2d5_18 e = .missing ↔ gap check_5dad91f0e2d5_18 e :=
  gap_iff check_5dad91f0e2d5_18 e
example : tests check_5dad91f0e2d5_18 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文节选
第二十二条（节选）　首次业主大会会议的筹备经费根据物业管理区域规模、业主户数和建筑面积等因素确定，由建设单位承担。
办理管理主体
-/
def check_588eaf6617b7_22 : Rule := ⟨"首次业主大会会议的筹备经费根据物业管理区域规模、业主户数和建筑面积等因素确定，", "建设单位", .administer, "承担", false, false⟩
theorem rule_588eaf6617b7_22 (e : Evidence) :
    review check_588eaf6617b7_22 e = .missing ↔ gap check_588eaf6617b7_22 e :=
  gap_iff check_588eaf6617b7_22 e
example : tests check_588eaf6617b7_22 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《大连市特种海产品资源保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b1b5e035a17df
原文节选
第十二条（节选）　大连市城市南部海域(小平岛至大李家正明寺之间的沿海海域)、区(市)县交界的海域经市海洋渔业行政主管部门与有关部门和地区协调后，由市人民政府审批；
决定审批主体
-/
def check_dd30426d3c99_12 : Rule := ⟨"大连市城市南部海域(小平岛至大李家正明寺之间的沿海海域)、区(市)县交界的海域经市海洋渔业行政主管部门与有关部门和地区协调后，", "市人民政府", .decide, "审批", false, false⟩
theorem rule_dd30426d3c99_12 (e : Evidence) :
    review check_dd30426d3c99_12 e = .missing ↔ gap check_dd30426d3c99_12 e :=
  gap_iff check_dd30426d3c99_12 e
example : tests check_dd30426d3c99_12 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《大连市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e2eea45c67bc3
原文节选
第四十一条（节选）　畜禽养殖专业户、养殖散户污染防治配套设施标准由市人民政府组织有关部门制定。
组织实施主体
-/
def check_2ee7efad73e6_41 : Rule := ⟨"畜禽养殖专业户、养殖散户污染防治配套设施标准", "市人民政府", .organize, "组织有关部门制定", false, false⟩
theorem rule_2ee7efad73e6_41 (e : Evidence) :
    review check_2ee7efad73e6_41 e = .missing ↔ gap check_2ee7efad73e6_41 e :=
  gap_iff check_2ee7efad73e6_41 e
example : tests check_2ee7efad73e6_41 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《大连市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad40ab30bf8
原文节选
第七条（节选）　市公共信用信息管理平台是本市公共信用信息归集、披露和使用的统一载体，其建设、管理和维护的日常工作由市公共信用信息工作机构负责。
办理管理主体
-/
def check_d15e3820234d_7 : Rule := ⟨"市公共信用信息管理平台是本市公共信用信息归集、披露和使用的统一载体，其建设、管理和维护的日常工作", "市公共信用信息工作机构", .administer, "负责", false, false⟩
theorem rule_d15e3820234d_7 (e : Evidence) :
    review check_d15e3820234d_7 e = .missing ↔ gap check_d15e3820234d_7 e :=
  gap_iff check_d15e3820234d_7 e
example : tests check_d15e3820234d_7 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《大连市种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b22c59b551a5c
原文节选
第五条（节选）　中山区、西岗区、沙河口区以及大连经济技术开发区、大连保税区、大连高新技术产业园区、大连金石滩国家旅游度假区的种子管理工作，由市种子行政主管部门负责。
办理管理主体
-/
def check_11720c215635_5 : Rule := ⟨"中山区、西岗区、沙河口区以及大连经济技术开发区、大连保税区、大连高新技术产业园区、大连金石滩国家旅游度假区的种子管理工作，", "市种子行政主管部门", .administer, "负责", false, false⟩
theorem rule_11720c215635_5 (e : Evidence) :
    review check_11720c215635_5 e = .missing ↔ gap check_11720c215635_5 e :=
  gap_iff check_11720c215635_5 e
example : tests check_11720c215635_5 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《大连市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b2527318f1ac0
原文节选
第六条（节选）　轨道交通建设、运营单位由市人民政府依法确定。
决定审批主体
-/
def check_146540e08c10_6 : Rule := ⟨"轨道交通建设、运营单位", "市人民政府", .decide, "确定", true, false⟩
theorem rule_146540e08c10_6 (e : Evidence) :
    review check_146540e08c10_6 e = .missing ↔ gap check_146540e08c10_6 e :=
  gap_iff check_146540e08c10_6 e
example : tests check_146540e08c10_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《大连市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b2527318f1ac0
原文节选
第十三条（节选）　轨道交通建设需要征收房屋和土地的，由轨道交通沿线区（市）县人民政府及具有行政管理职能的市人民政府派出机构组织实施，
组织实施主体
-/
def check_146540e08c10_13 : Rule := ⟨"轨道交通建设需要征收房屋和土地的，", "轨道交通沿线区（市）县人民政府及具有行政管理职能的市人民政府派出机构", .organize, "组织实施", false, false⟩
theorem rule_146540e08c10_13 (e : Evidence) :
    review check_146540e08c10_13 e = .missing ↔ gap check_146540e08c10_13 e :=
  gap_iff check_146540e08c10_13 e
example : tests check_146540e08c10_13 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《大连市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860dc5c1ffd
原文节选
第二十三条（节选）　门票等各项收费价格，由市风景名胜区主管部门制定报市财政、物价部门审核，
制定编制主体
-/
def check_5dda7c4c56ac_23 : Rule := ⟨"门票等各项收费价格，", "市风景名胜区主管部门", .prepare, "制定报市财政、物价部门审核", false, false⟩
theorem rule_5dda7c4c56ac_23 (e : Evidence) :
    review check_5dda7c4c56ac_23 e = .missing ↔ gap check_5dda7c4c56ac_23 e :=
  gap_iff check_5dda7c4c56ac_23 e
example : tests check_5dda7c4c56ac_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

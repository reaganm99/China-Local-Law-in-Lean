import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《抚顺市体育市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0736b707d87
原文节选
第六条（节选）　稽查办法由市人民政府制定。
制定编制主体
-/
def check_cb23beb2c0ac_6 : Rule := ⟨"稽查办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_cb23beb2c0ac_6 (e : Evidence) :
    review check_cb23beb2c0ac_6 e = .missing ↔ gap check_cb23beb2c0ac_6 e :=
  gap_iff check_cb23beb2c0ac_6 e
example : tests check_cb23beb2c0ac_6 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《抚顺市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016884039c5e1b1a
原文节选
第四十五条（节选）　常务委员会工作机构研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_b5313527971d_45 : Rule := ⟨"常务委员会工作机构研究拟订地方性法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_b5313527971d_45 (e : Evidence) :
    review check_b5313527971d_45 e = .missing ↔ gap check_b5313527971d_45 e :=
  gap_iff check_b5313527971d_45 e
example : tests check_b5313527971d_45 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《抚顺市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f43650344b
原文节选
第九条（节选）　其他镇的总体规划由镇人民政府组织编制，
组织实施主体
-/
def check_65f26fa73389_9 : Rule := ⟨"其他镇的总体规划", "镇人民政府", .organize, "组织编制", false, false⟩
theorem rule_65f26fa73389_9 (e : Evidence) :
    review check_65f26fa73389_9 e = .missing ↔ gap check_65f26fa73389_9 e :=
  gap_iff check_65f26fa73389_9 e
example : tests check_65f26fa73389_9 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《抚顺市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128153e5a55f1
原文节选
第十七条（节选）　居民用户结算水表（含水表）至市政供水设施之间的共用供水设施，鼓励新建住宅由供水企业实施统建统管并负责运行维护；
组织实施主体
-/
def check_80292d0d0b18_17 : Rule := ⟨"居民用户结算水表（含水表）至市政供水设施之间的共用供水设施，鼓励新建住宅", "供水企业", .organize, "实施统建统管并负责运行维护", false, false⟩
theorem rule_80292d0d0b18_17 (e : Evidence) :
    review check_80292d0d0b18_17 e = .missing ↔ gap check_80292d0d0b18_17 e :=
  gap_iff check_80292d0d0b18_17 e
example : tests check_80292d0d0b18_17 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《抚顺市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128153e5a55f1
原文节选
第三十二条（节选）　新建住宅居民生活用水、非居民用户用水和工程建设临时用水的，由建设单位向供水企业提出用水申请，
制定编制主体
-/
def check_80292d0d0b18_32 : Rule := ⟨"新建住宅居民生活用水、非居民用户用水和工程建设临时用水的，", "建设单位向供水企业", .prepare, "提出用水申请", false, false⟩
theorem rule_80292d0d0b18_32 (e : Evidence) :
    review check_80292d0d0b18_32 e = .missing ↔ gap check_80292d0d0b18_32 e :=
  gap_iff check_80292d0d0b18_32 e
example : tests check_80292d0d0b18_32 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《抚顺市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867bbff2673
原文节选
第二十六条（节选）　生活垃圾处理费的征缴办法由市人民政府另行规定。
制定编制主体
-/
def check_06e405dce61d_26 : Rule := ⟨"生活垃圾处理费的征缴办法", "市人民政府", .prepare, "规定", false, true⟩
theorem rule_06e405dce61d_26 (e : Evidence) :
    review check_06e405dce61d_26 e = .missing ↔ gap check_06e405dce61d_26 e :=
  gap_iff check_06e405dce61d_26 e
example : tests check_06e405dce61d_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《抚顺市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d85a65e5120a
原文节选
第十二条（节选）　保修期内出现工程质量问题的，由有关责任单位负责保修。
办理管理主体
-/
def check_2a502540e6cd_12 : Rule := ⟨"保修期内出现工程质量问题的，", "有关责任单位", .administer, "负责保修", false, false⟩
theorem rule_2a502540e6cd_12 (e : Evidence) :
    review check_2a502540e6cd_12 e = .missing ↔ gap check_2a502540e6cd_12 e :=
  gap_iff check_2a502540e6cd_12 e
example : tests check_2a502540e6cd_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《抚顺市政务数据资源共享开放条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018591b6d68826db
原文节选
第十九条（节选）　与城乡建设和管理、民生等相关政务工作中形成的政务数据资源由生成数据的相应部门负责数据共享。
办理管理主体
-/
def check_8ba5de0378f8_19 : Rule := ⟨"与城乡建设和管理、民生等相关政务工作中形成的政务数据资源", "生成数据的相应部门", .administer, "负责数据共享", false, false⟩
theorem rule_8ba5de0378f8_19 (e : Evidence) :
    review check_8ba5de0378f8_19 e = .missing ↔ gap check_8ba5de0378f8_19 e :=
  gap_iff check_8ba5de0378f8_19 e
example : tests check_8ba5de0378f8_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《抚顺市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865ecf524c3
原文节选
第二十一条（节选）　丧户所需花圈由殡仪服务部门提供。
办理管理主体
-/
def check_7540a8dd8169_21 : Rule := ⟨"丧户所需花圈", "殡仪服务部门", .administer, "提供", false, false⟩
theorem rule_7540a8dd8169_21 (e : Evidence) :
    review check_7540a8dd8169_21 e = .missing ↔ gap check_7540a8dd8169_21 e :=
  gap_iff check_7540a8dd8169_21 e
example : tests check_7540a8dd8169_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《抚顺市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc2105f0d
原文节选
第十二条（节选）　市、县（区）立项的生产建设项目和限额以下技术改造项目，水土保持方案报告书由相应级别的水行政主管部门审批。
决定审批主体
-/
def check_6a6006ead327_12 : Rule := ⟨"市、县（区）立项的生产建设项目和限额以下技术改造项目，水土保持方案报告书", "相应级别的水行政主管部门", .decide, "审批", false, false⟩
theorem rule_6a6006ead327_12 (e : Evidence) :
    review check_6a6006ead327_12 e = .missing ↔ gap check_6a6006ead327_12 e :=
  gap_iff check_6a6006ead327_12 e
example : tests check_6a6006ead327_12 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《抚顺市河道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f9e931ecb
原文节选
第四条（节选）　日常工作由河道管理机构负责。
办理管理主体
-/
def check_7bc2d5dfc859_4 : Rule := ⟨"日常工作", "河道管理机构", .administer, "负责", false, false⟩
theorem rule_7bc2d5dfc859_4 (e : Evidence) :
    review check_7bc2d5dfc859_4 e = .missing ↔ gap check_7bc2d5dfc859_4 e :=
  gap_iff check_7bc2d5dfc859_4 e
example : tests check_7bc2d5dfc859_4 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《抚顺市河道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f9e931ecb
原文节选
第五条（节选）　本行政区域内浑河干流的红河与英额河汇合口以下至大伙房水库河段、苏子河干流的永陵大桥以下河段由市水行政主管部门负责管理；
办理管理主体
-/
def check_7bc2d5dfc859_5 : Rule := ⟨"本行政区域内浑河干流的红河与英额河汇合口以下至大伙房水库河段、苏子河干流的永陵大桥以下河段", "市水行政主管部门", .administer, "负责管理", false, false⟩
theorem rule_7bc2d5dfc859_5 (e : Evidence) :
    review check_7bc2d5dfc859_5 e = .missing ↔ gap check_7bc2d5dfc859_5 e :=
  gap_iff check_7bc2d5dfc859_5 e
example : tests check_7bc2d5dfc859_5 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《抚顺市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019351a1ddce1514
原文节选
第五十一条（节选）　建设单位与物业买受人约定减免物业费的，减免费用由建设单位承担。
办理管理主体
-/
def check_59f22f234ef8_51 : Rule := ⟨"建设单位与物业买受人约定减免物业费的，减免费用", "建设单位", .administer, "承担", false, false⟩
theorem rule_59f22f234ef8_51 (e : Evidence) :
    review check_59f22f234ef8_51 e = .missing ↔ gap check_59f22f234ef8_51 e :=
  gap_iff check_59f22f234ef8_51 e
example : tests check_59f22f234ef8_51 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《抚顺市矿山地质环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe511c3f73
原文节选
第五条（节选）　在矿山地质环境保护工作中做出突出贡献的单位和个人，由市、县人民政府给予奖励。
办理管理主体
-/
def check_c77d50ab62f6_5 : Rule := ⟨"在矿山地质环境保护工作中做出突出贡献的单位和个人，", "市、县人民政府", .administer, "给予奖励", false, false⟩
theorem rule_c77d50ab62f6_5 (e : Evidence) :
    review check_c77d50ab62f6_5 e = .missing ↔ gap check_c77d50ab62f6_5 e :=
  gap_iff check_c77d50ab62f6_5 e
example : tests check_c77d50ab62f6_5 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《抚顺市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae709f7226e1
原文节选
第五条（节选）　建立由市、县（区）宣传部门牵头，
组织实施主体
-/
def check_b828ce1a951d_5 : Rule := ⟨"建立", "市、县（区）宣传部门", .organize, "牵头", false, false⟩
theorem rule_b828ce1a951d_5 (e : Evidence) :
    review check_b828ce1a951d_5 e = .missing ↔ gap check_b828ce1a951d_5 e :=
  gap_iff check_b828ce1a951d_5 e
example : tests check_b828ce1a951d_5 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《抚顺市职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae74387a7c91
原文节选
第八条（节选）　劳动合同示范文本由人力资源社会保障行政部门提供。
办理管理主体
-/
def check_429bfc4bafa0_8 : Rule := ⟨"劳动合同示范文本", "人力资源社会保障行政部门", .administer, "提供", false, false⟩
theorem rule_429bfc4bafa0_8 (e : Evidence) :
    review check_429bfc4bafa0_8 e = .missing ↔ gap check_429bfc4bafa0_8 e :=
  gap_iff check_429bfc4bafa0_8 e
example : tests check_429bfc4bafa0_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《抚顺市自主创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128190ec159dc
原文节选
第六条（节选）　由市科学技术行政部门组织实施。
组织实施主体
-/
def check_a3d245287a44_6 : Rule := ⟨"", "市科学技术行政部门", .organize, "组织实施", false, false⟩
theorem rule_a3d245287a44_6 (e : Evidence) :
    review check_a3d245287a44_6 e = .missing ↔ gap check_a3d245287a44_6 e :=
  gap_iff check_a3d245287a44_6 e
example : tests check_a3d245287a44_6 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《抚顺市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800a6c84207
原文节选
第十二条（节选）　项目建成后，由市节能主管部门组织进行节能检验测试；
组织实施主体
-/
def check_8cf206011961_12 : Rule := ⟨"项目建成后，", "市节能主管部门", .organize, "组织进行节能检验测试", false, false⟩
theorem rule_8cf206011961_12 (e : Evidence) :
    review check_8cf206011961_12 e = .missing ↔ gap check_8cf206011961_12 e :=
  gap_iff check_8cf206011961_12 e
example : tests check_8cf206011961_12 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

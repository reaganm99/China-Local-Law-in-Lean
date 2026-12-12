import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《太原市东西山绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ac2e53744
原文节选
第十三条（节选）　东西山绿化主要的供水、道路等基础设施，按照总体规划由市绿化东西山管理机构统一组织实施。
组织实施主体
-/
def check_12753e8c963d_13 : Rule := ⟨"东西山绿化主要的供水、道路等基础设施，按照总体规划", "市绿化东西山管理机构", .organize, "统一组织实施", false, false⟩
theorem rule_12753e8c963d_13 (e : Evidence) :
    review check_12753e8c963d_13 e = .missing ↔ gap check_12753e8c963d_13 e :=
  gap_iff check_12753e8c963d_13 e
example : tests check_12753e8c963d_13 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《太原市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aa1cc5ba5
原文节选
第六条（节选）　常务委员会主任会议向市人民代表大会常务委员会提出的重大事项的议案或报告，由常务委员会会议审议。
决定审批主体
-/
def check_946038493011_6 : Rule := ⟨"常务委员会主任会议向市人民代表大会常务委员会提出的重大事项的议案或报告，", "常务委员会会议", .decide, "审议", false, false⟩
theorem rule_946038493011_6 (e : Evidence) :
    review check_946038493011_6 e = .missing ↔ gap check_946038493011_6 e :=
  gap_iff check_946038493011_6 e
example : tests check_946038493011_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《太原市企务公开办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d584a5e9b
原文节选
第八条（节选）　职工大会或职工代表大会闭会期间，由本企业的工会组织实施监督，
组织实施主体
-/
def check_ed16f8c80978_8 : Rule := ⟨"职工大会或职工代表大会闭会期间，", "本企业的工会", .organize, "组织实施监督", false, false⟩
theorem rule_ed16f8c80978_8 (e : Evidence) :
    review check_ed16f8c80978_8 e = .missing ↔ gap check_ed16f8c80978_8 e :=
  gap_iff check_ed16f8c80978_8 e
example : tests check_ed16f8c80978_8 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《太原市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137
原文节选
第十九条（节选）　公园、绿地、广场等公共场所和居住社区的体育设施，由公共场所和居住社区的管理单位负责日常管理与维护。
办理管理主体
-/
def check_c7284fbcbe79_19 : Rule := ⟨"公园、绿地、广场等公共场所和居住社区的体育设施，", "公共场所和居住社区的管理单位", .administer, "负责日常管理与维护", false, false⟩
theorem rule_c7284fbcbe79_19 (e : Evidence) :
    review check_c7284fbcbe79_19 e = .missing ↔ gap check_c7284fbcbe79_19 e :=
  gap_iff check_c7284fbcbe79_19 e
example : tests check_c7284fbcbe79_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《太原市促进专利转化办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128150fe855bd
原文节选
第八条（节选）　专利专项资金的具体使用和管理办法由市人民政府制定。
制定编制主体
-/
def check_1a7ec86dc159_8 : Rule := ⟨"专利专项资金的具体使用和管理办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_1a7ec86dc159_8 (e : Evidence) :
    review check_1a7ec86dc159_8 e = .missing ↔ gap check_1a7ec86dc159_8 e :=
  gap_iff check_1a7ec86dc159_8 e
example : tests check_1a7ec86dc159_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《太原市农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128170abc57a6
原文节选
第二十三条（节选）　农民专业合作社名录管理的具体办法由市人民政府规定。
制定编制主体
-/
def check_e843eefbe43f_23 : Rule := ⟨"农民专业合作社名录管理的具体办法", "市人民政府", .prepare, "规定", false, false⟩
theorem rule_e843eefbe43f_23 (e : Evidence) :
    review check_e843eefbe43f_23 e = .missing ↔ gap check_e843eefbe43f_23 e :=
  gap_iff check_e843eefbe43f_23 e
example : tests check_e843eefbe43f_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《太原市医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177f73d9ced0ee6
原文节选
第三十条（节选）　具体办法由市卫生健康主管部门制定。
制定编制主体
-/
def check_02613bc8e383_30 : Rule := ⟨"具体办法", "市卫生健康主管部门", .prepare, "制定", false, false⟩
theorem rule_02613bc8e383_30 (e : Evidence) :
    review check_02613bc8e383_30 e = .missing ↔ gap check_02613bc8e383_30 e :=
  gap_iff check_02613bc8e383_30 e
example : tests check_02613bc8e383_30 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《太原市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018804e1f1834749
原文节选
第二十八条（节选）　保护责任人为自然人的，维护、修缮、排险等保护责任由县（市、区）人民政府承担，
办理管理主体
-/
def check_0484d56bea63_28 : Rule := ⟨"保护责任人为自然人的，维护、修缮、排险等保护责任", "县（市、区）人民政府", .administer, "承担", false, false⟩
theorem rule_0484d56bea63_28 (e : Evidence) :
    review check_0484d56bea63_28 e = .missing ↔ gap check_0484d56bea63_28 e :=
  gap_iff check_0484d56bea63_28 e
example : tests check_0484d56bea63_28 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《太原市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c796d5da2
原文节选
第十条（节选）　古树名木由市古树名木行政主管部门组织鉴定，
组织实施主体
-/
def check_0b4e1c458090_10 : Rule := ⟨"古树名木", "市古树名木行政主管部门", .organize, "组织鉴定", false, false⟩
theorem rule_0b4e1c458090_10 (e : Evidence) :
    review check_0b4e1c458090_10 e = .missing ↔ gap check_0b4e1c458090_10 e :=
  gap_iff check_0b4e1c458090_10 e
example : tests check_0b4e1c458090_10 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《太原市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c796d5da2
原文节选
第十四条（节选）　古树名木管护责任人，按照方便、就近、自愿的原则，由管护责任单位确定。
决定审批主体
-/
def check_0b4e1c458090_14 : Rule := ⟨"古树名木管护责任人，按照方便、就近、自愿的原则，", "管护责任单位", .decide, "确定", false, false⟩
theorem rule_0b4e1c458090_14 (e : Evidence) :
    review check_0b4e1c458090_14 e = .missing ↔ gap check_0b4e1c458090_14 e :=
  gap_iff check_0b4e1c458090_14 e
example : tests check_0b4e1c458090_14 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《太原市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c796d5da2
原文节选
第三十二条（节选）　古树名木价值评估办法及赔偿标准由市古树名木行政主管部门制定。
制定编制主体
-/
def check_0b4e1c458090_32 : Rule := ⟨"古树名木价值评估办法及赔偿标准", "市古树名木行政主管部门", .prepare, "制定", false, false⟩
theorem rule_0b4e1c458090_32 (e : Evidence) :
    review check_0b4e1c458090_32 e = .missing ↔ gap check_0b4e1c458090_32 e :=
  gap_iff check_0b4e1c458090_32 e
example : tests check_0b4e1c458090_32 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《太原市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56baafcb2cfc
原文节选
第四十二条（节选）　城市消火栓由城市公共供水企业负责管理、维护。
办理管理主体
-/
def check_ab59f7882512_42 : Rule := ⟨"城市消火栓", "城市公共供水企业", .administer, "负责管理、维护", false, false⟩
theorem rule_ab59f7882512_42 (e : Evidence) :
    review check_ab59f7882512_42 e = .missing ↔ gap check_ab59f7882512_42 e :=
  gap_iff check_ab59f7882512_42 e
example : tests check_ab59f7882512_42 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《太原市城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd1245e03
原文节选
第五十九条（节选）　地下管网用地范围内形成的违法建（构）筑物由区人民政府依法组织拆除，
组织实施主体
-/
def check_95e8e9156565_59 : Rule := ⟨"地下管网用地范围内形成的违法建（构）筑物", "区人民政府", .organize, "组织拆除", true, false⟩
theorem rule_95e8e9156565_59 (e : Evidence) :
    review check_95e8e9156565_59 e = .missing ↔ gap check_95e8e9156565_59 e :=
  gap_iff check_95e8e9156565_59 e
example : tests check_95e8e9156565_59 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《太原市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128197cd25a56
原文节选
第二十八条（节选）　城市公共排水设施的维护由市城市排水管理机构负责；
办理管理主体
-/
def check_67c417e9b154_28 : Rule := ⟨"城市公共排水设施的维护", "市城市排水管理机构", .administer, "负责", false, false⟩
theorem rule_67c417e9b154_28 (e : Evidence) :
    review check_67c417e9b154_28 e = .missing ↔ gap check_67c417e9b154_28 e :=
  gap_iff check_67c417e9b154_28 e
example : tests check_67c417e9b154_28 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《太原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217
原文节选
第三十二条（节选）　未实行物业管理的居住区的绿地，由产权单位负责，
办理管理主体
-/
def check_c2ddfae5d921_32 : Rule := ⟨"未实行物业管理的居住区的绿地，", "产权单位", .administer, "负责", false, false⟩
theorem rule_c2ddfae5d921_32 (e : Evidence) :
    review check_c2ddfae5d921_32 e = .missing ↔ gap check_c2ddfae5d921_32 e :=
  gap_iff check_c2ddfae5d921_32 e
example : tests check_c2ddfae5d921_32 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《太原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217
原文节选
第三十七条（节选）　砍伐、移植城市道路、公园绿地的树木不满五十株的，由市人民政府城市绿化主管部门批准；
决定审批主体
-/
def check_c2ddfae5d921_37 : Rule := ⟨"砍伐、移植城市道路、公园绿地的树木不满五十株的，", "市人民政府城市绿化主管部门", .decide, "批准", false, false⟩
theorem rule_c2ddfae5d921_37 (e : Evidence) :
    review check_c2ddfae5d921_37 e = .missing ↔ gap check_c2ddfae5d921_37 e :=
  gap_iff check_c2ddfae5d921_37 e
example : tests check_c2ddfae5d921_37 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《太原市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017824111b7d3c37
原文节选
第十二条（节选）　对新建、改建、扩建工程项目，新增用水计划指标的，由城市节约用水主管部门核准。
决定审批主体
-/
def check_eb9b05a7743c_12 : Rule := ⟨"对新建、改建、扩建工程项目，新增用水计划指标的，", "城市节约用水主管部门", .decide, "核准", false, false⟩
theorem rule_eb9b05a7743c_12 (e : Evidence) :
    review check_eb9b05a7743c_12 e = .missing ↔ gap check_eb9b05a7743c_12 e :=
  gap_iff check_eb9b05a7743c_12 e
example : tests check_eb9b05a7743c_12 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《太原市城市规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870c3202edb
原文节选
第八条（节选）　城市重点地段的修建性详细规划，由规划主管部门审查，
决定审批主体
-/
def check_177735afc76c_8 : Rule := ⟨"城市重点地段的修建性详细规划，", "规划主管部门", .decide, "审查", false, false⟩
theorem rule_177735afc76c_8 (e : Evidence) :
    review check_177735afc76c_8 e = .missing ↔ gap check_177735afc76c_8 e :=
  gap_iff check_177735afc76c_8 e
example : tests check_177735afc76c_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《太原市城市规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870c3202edb
原文节选
第十条（节选）　在城市规划区内设立的高新技术开发区、经济技术开发区、工业园区、风景名胜区的总体规划以及历史文化名城保护规划，由市规划主管部门负责组织编制，
办理管理主体
-/
def check_177735afc76c_10 : Rule := ⟨"在城市规划区内设立的高新技术开发区、经济技术开发区、工业园区、风景名胜区的总体规划以及历史文化名城保护规划，", "市规划主管部门", .administer, "负责组织编制", false, false⟩
theorem rule_177735afc76c_10 (e : Evidence) :
    review check_177735afc76c_10 e = .missing ↔ gap check_177735afc76c_10 e :=
  gap_iff check_177735afc76c_10 e
example : tests check_177735afc76c_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《太原市城市规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870c3202edb
原文节选
第十一条（节选）　市城市规划区内的村庄建设规划、由区人民政府负责组织编制，
办理管理主体
-/
def check_177735afc76c_11 : Rule := ⟨"市城市规划区内的村庄建设规划、", "区人民政府", .administer, "负责组织编制", false, false⟩
theorem rule_177735afc76c_11 (e : Evidence) :
    review check_177735afc76c_11 e = .missing ↔ gap check_177735afc76c_11 e :=
  gap_iff check_177735afc76c_11 e
example : tests check_177735afc76c_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《太原市大数据发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd620e6d07b8
原文节选
第六条（节选）　首席数据官制度由市人民政府制定。
制定编制主体
-/
def check_6f42d9794473_6 : Rule := ⟨"首席数据官制度", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_6f42d9794473_6 (e : Evidence) :
    review check_6f42d9794473_6 e = .missing ↔ gap check_6f42d9794473_6 e :=
  gap_iff check_6f42d9794473_6 e
example : tests check_6f42d9794473_6 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《太原市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
原文节选
第二十三条（节选）　城市道路上设置的井盖、沟盖由产权单位负责保持完好、正位。
办理管理主体
-/
def check_978e1ca95937_23 : Rule := ⟨"城市道路上设置的井盖、沟盖", "产权单位", .administer, "负责保持完好、正位", false, false⟩
theorem rule_978e1ca95937_23 (e : Evidence) :
    review check_978e1ca95937_23 e = .missing ↔ gap check_978e1ca95937_23 e :=
  gap_iff check_978e1ca95937_23 e
example : tests check_978e1ca95937_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《太原市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
原文节选
第三十九条（节选）　各类开发区在开发期间产生的生活垃圾、粪便，由开发单位负责收集、清运。
办理管理主体
-/
def check_978e1ca95937_39 : Rule := ⟨"各类开发区在开发期间产生的生活垃圾、粪便，", "开发单位", .administer, "负责收集、清运", false, false⟩
theorem rule_978e1ca95937_39 (e : Evidence) :
    review check_978e1ca95937_39 e = .missing ↔ gap check_978e1ca95937_39 e :=
  gap_iff check_978e1ca95937_39 e
example : tests check_978e1ca95937_39 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《太原市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
原文节选
第六十一条（节选）　本办法具体应用中的问题，由市人民政府负责解释。
办理管理主体
-/
def check_978e1ca95937_61 : Rule := ⟨"本办法具体应用中的问题，", "市人民政府", .administer, "负责解释", false, false⟩
theorem rule_978e1ca95937_61 (e : Evidence) :
    review check_978e1ca95937_61 e = .missing ↔ gap check_978e1ca95937_61 e :=
  gap_iff check_978e1ca95937_61 e
example : tests check_978e1ca95937_61 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《太原市户外广告设施设置管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287094432eae
原文节选
第十三条（节选）　公交站牌、候车廊户外广告设施阵地使用权的出让方式，由市人民政府决定。
决定审批主体
-/
def check_ade98f2ce3fb_13 : Rule := ⟨"公交站牌、候车廊户外广告设施阵地使用权的出让方式，", "市人民政府", .decide, "决定", false, false⟩
theorem rule_ade98f2ce3fb_13 (e : Evidence) :
    review check_ade98f2ce3fb_13 e = .missing ↔ gap check_ade98f2ce3fb_13 e :=
  gap_iff check_ade98f2ce3fb_13 e
example : tests check_ade98f2ce3fb_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《太原市户外广告设施设置管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287094432eae
原文节选
第二十一条（节选）　逾期不拆除的，由规划行政部门组织拆除，
组织实施主体
-/
def check_ade98f2ce3fb_21 : Rule := ⟨"逾期不拆除的，", "规划行政部门", .organize, "组织拆除", false, false⟩
theorem rule_ade98f2ce3fb_21 (e : Evidence) :
    review check_ade98f2ce3fb_21 e = .missing ↔ gap check_ade98f2ce3fb_21 e :=
  gap_iff check_ade98f2ce3fb_21 e
example : tests check_ade98f2ce3fb_21 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《太原市机动车和非道路移动机械排气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1809edb304e61
原文节选
第二十四条（节选）　实施备案制度的具体办法由市人民政府制定，
制定编制主体
-/
def check_6ba9e0822b7a_24 : Rule := ⟨"实施备案制度的具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_6ba9e0822b7a_24 (e : Evidence) :
    review check_6ba9e0822b7a_24 e = .missing ↔ gap check_6ba9e0822b7a_24 e :=
  gap_iff check_6ba9e0822b7a_24 e
example : tests check_6ba9e0822b7a_24 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《太原市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32
原文节选
第三十条（节选）　残疾人就业保障金由用人单位所在地的税务部门负责征收，
办理管理主体
-/
def check_5adcd3d18e69_30 : Rule := ⟨"残疾人就业保障金", "用人单位所在地的税务部门", .administer, "负责征收", false, false⟩
theorem rule_5adcd3d18e69_30 (e : Evidence) :
    review check_5adcd3d18e69_30 e = .missing ↔ gap check_5adcd3d18e69_30 e :=
  gap_iff check_5adcd3d18e69_30 e
example : tests check_5adcd3d18e69_30 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《太原市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287169112f7d
原文节选
第五条（节选）　实行火葬的地区，由市人民政府提出意见，
制定编制主体
-/
def check_da2ff37411b1_5 : Rule := ⟨"实行火葬的地区，", "市人民政府", .prepare, "提出意见", false, false⟩
theorem rule_da2ff37411b1_5 (e : Evidence) :
    review check_da2ff37411b1_5 e = .missing ↔ gap check_da2ff37411b1_5 e :=
  gap_iff check_da2ff37411b1_5 e
example : tests check_da2ff37411b1_5 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《太原市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287169112f7d
原文节选
第十三条（节选）　建立殡仪服务站、骨灰堂，由县级人民政府和市民政主管部门审批。
决定审批主体
-/
def check_da2ff37411b1_13 : Rule := ⟨"建立殡仪服务站、骨灰堂，", "县级人民政府和市民政主管部门", .decide, "审批", false, false⟩
theorem rule_da2ff37411b1_13 (e : Evidence) :
    review check_da2ff37411b1_13 e = .missing ↔ gap check_da2ff37411b1_13 e :=
  gap_iff check_da2ff37411b1_13 e
example : tests check_da2ff37411b1_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《太原市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287169112f7d
原文节选
第三十三条（节选）　本办法具体应用中的问题由太原市人民政府负责解释。
办理管理主体
-/
def check_da2ff37411b1_33 : Rule := ⟨"本办法具体应用中的问题", "太原市人民政府", .administer, "负责解释", false, false⟩
theorem rule_da2ff37411b1_33 (e : Evidence) :
    review check_da2ff37411b1_33 e = .missing ↔ gap check_da2ff37411b1_33 e :=
  gap_iff check_da2ff37411b1_33 e
example : tests check_da2ff37411b1_33 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《太原市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180a1649e1560
原文节选
第四十一条（节选）　具体办法由市人民政府制定。
制定编制主体
-/
def check_785c70d9d9af_41 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_785c70d9d9af_41 (e : Evidence) :
    review check_785c70d9d9af_41 e = .missing ↔ gap check_785c70d9d9af_41 e :=
  gap_iff check_785c70d9d9af_41 e
example : tests check_785c70d9d9af_41 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《太原市禁止燃放烟花爆竹的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128715a842f6e
原文节选
第十一条（节选）　本规定具体应用中的问题由太原市人民政府负责解释。
办理管理主体
-/
def check_0edf19583ac1_11 : Rule := ⟨"本规定具体应用中的问题", "太原市人民政府", .administer, "负责解释", false, false⟩
theorem rule_0edf19583ac1_11 (e : Evidence) :
    review check_0edf19583ac1_11 e = .missing ↔ gap check_0edf19583ac1_11 e :=
  gap_iff check_0edf19583ac1_11 e
example : tests check_0edf19583ac1_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《太原市科学技术经费投入和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871f3143000
原文节选
第三十条（节选）　筹集科技进步基金的工作和基金的使用、管理，在同级人民政府领导下，由科技行政部门负责，
办理管理主体
-/
def check_7aa0757f96b2_30 : Rule := ⟨"筹集科技进步基金的工作和基金的使用、管理，在同级人民政府领导下，", "科技行政部门", .administer, "负责", false, false⟩
theorem rule_7aa0757f96b2_30 (e : Evidence) :
    review check_7aa0757f96b2_30 e = .missing ↔ gap check_7aa0757f96b2_30 e :=
  gap_iff check_7aa0757f96b2_30 e
example : tests check_7aa0757f96b2_30 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《太原市科技资源开放共享条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281981015a5b
原文节选
第三条（节选）　具体开放的科技资源目录由市人民政府确定并公布。
决定审批主体
-/
def check_1e83094b3ac4_3 : Rule := ⟨"具体开放的科技资源目录", "市人民政府", .decide, "确定并公布", false, false⟩
theorem rule_1e83094b3ac4_3 (e : Evidence) :
    review check_1e83094b3ac4_3 e = .missing ↔ gap check_1e83094b3ac4_3 e :=
  gap_iff check_1e83094b3ac4_3 e
example : tests check_1e83094b3ac4_3 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《太原市科技风险投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281974f75a4d
原文节选
第二十八条（节选）　专项资金的具体使用和管理办法由市人民政府另行制定。
制定编制主体
-/
def check_4bca7d91571b_28 : Rule := ⟨"专项资金的具体使用和管理办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_4bca7d91571b_28 (e : Evidence) :
    review check_4bca7d91571b_28 e = .missing ↔ gap check_4bca7d91571b_28 e :=
  gap_iff check_4bca7d91571b_28 e
example : tests check_4bca7d91571b_28 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第五十四条（节选）　市人民代表大会常务委员会法制工作委员会拟定法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_ed9f88aacf0d_54 : Rule := ⟨"市人民代表大会常务委员会法制工作委员会拟定法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_ed9f88aacf0d_54 (e : Evidence) :
    review check_ed9f88aacf0d_54 e = .missing ↔ gap check_ed9f88aacf0d_54 e :=
  gap_iff check_ed9f88aacf0d_54 e
example : tests check_ed9f88aacf0d_54 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第六十五条（节选）　市人民代表大会常务委员会对市人民政府规章作出的撤销决定，由常务委员会发布公告予以公布。
公告发布主体
-/
def check_ed9f88aacf0d_65 : Rule := ⟨"市人民代表大会常务委员会对市人民政府规章作出的撤销决定，", "常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_ed9f88aacf0d_65 (e : Evidence) :
    review check_ed9f88aacf0d_65 e = .missing ↔ gap check_ed9f88aacf0d_65 e :=
  gap_iff check_ed9f88aacf0d_65 e
example : tests check_ed9f88aacf0d_65 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《太原市老年人权益保障办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e815501695b22d53b3853
原文节选
第十八条（节选）　老年特困救助资金的具体使用办法由市人民政府制定。
制定编制主体
-/
def check_8a3ff8ccc4bd_18 : Rule := ⟨"老年特困救助资金的具体使用办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_8a3ff8ccc4bd_18 (e : Evidence) :
    review check_8a3ff8ccc4bd_18 e = .missing ↔ gap check_8a3ff8ccc4bd_18 e :=
  gap_iff check_8a3ff8ccc4bd_18 e
example : tests check_8a3ff8ccc4bd_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《太原市老年人权益保障办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e815501695b22d53b3853
原文节选
第三十二条（节选）　具体标准由市人民政府规定。
制定编制主体
-/
def check_8a3ff8ccc4bd_32 : Rule := ⟨"具体标准", "市人民政府", .prepare, "规定", false, false⟩
theorem rule_8a3ff8ccc4bd_32 (e : Evidence) :
    review check_8a3ff8ccc4bd_32 e = .missing ↔ gap check_8a3ff8ccc4bd_32 e :=
  gap_iff check_8a3ff8ccc4bd_32 e
example : tests check_8a3ff8ccc4bd_32 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

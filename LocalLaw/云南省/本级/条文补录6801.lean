import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《云南省乡镇人民代表大会主席团工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e090971f77
原文节选
第二条（节选）　主席团对本级人民代表大会负责并报告工作。
分工和事项分别核对
-/
def check_d5ca48b12460_2 : Rule :=
  ⟨"主席团对本级人民代表大会", "", .responsible, none, "并报告工作"⟩
theorem rule_d5ca48b12460_2 (e : Evidence) :
    review check_d5ca48b12460_2 e = .matched ↔ confirmed check_d5ca48b12460_2 e :=
  matched_iff check_d5ca48b12460_2 e
example : tests check_d5ca48b12460_2 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《云南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a7fe979f9
原文节选
第十五条（节选）　产品质量检验机构承担产品质量的监督检查检验、公证性评价检验、仲裁检验和其他检验，
分工和事项分别核对
-/
def check_a038fca6cae9_15 : Rule :=
  ⟨"产品质量检验机构", "", .undertake, none, "产品质量的监督检查检验、公证性评价检验、仲裁检验和其他检验"⟩
theorem rule_a038fca6cae9_15 (e : Evidence) :
    review check_a038fca6cae9_15 e = .matched ↔ confirmed check_a038fca6cae9_15 e :=
  matched_iff check_a038fca6cae9_15 e
example : tests check_a038fca6cae9_15 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .otherRole, .matched] := by rfl

/- 《云南省人民代表大会常务委员会联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ed7cb7e51
原文节选
第十八条（节选）　省人大常委会组织省人大代表活动的经费，
分工和事项分别核对
-/
def check_801d57c97d13_18 : Rule :=
  ⟨"省人大常委会", "", .organize, none, "省人大代表活动的经费"⟩
theorem rule_801d57c97d13_18 (e : Evidence) :
    review check_801d57c97d13_18 e = .matched ↔ confirmed check_801d57c97d13_18 e :=
  matched_iff check_801d57c97d13_18 e
example : tests check_801d57c97d13_18 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《云南省企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7b65b26e6
原文节选
第六条（节选）　县级以上人民政府人力资源和社会保障行政部门负责本条例执行情况的监督、检查。
分工和事项分别核对
-/
def check_7f8c9d6542a0_6 : Rule :=
  ⟨"县级以上人民政府人力资源和社会保障行政部门", "", .responsible, none, "本条例执行情况的监督、检查"⟩
theorem rule_7f8c9d6542a0_6 (e : Evidence) :
    review check_7f8c9d6542a0_6 e = .matched ↔ confirmed check_7f8c9d6542a0_6 e :=
  matched_iff check_7f8c9d6542a0_6 e
example : tests check_7f8c9d6542a0_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《云南省体育设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e92f6a2887
原文节选
第六条（节选）　县级以上体育行政部门负责对本行政区域内体育设施的建设和管理实施监督、检査，
分工和事项分别核对
-/
def check_700b1c6fe47b_6 : Rule :=
  ⟨"县级以上体育行政部门", "", .responsible, none, "对本行政区域内体育设施的建设和管理实施监督、检査"⟩
theorem rule_700b1c6fe47b_6 (e : Evidence) :
    review check_700b1c6fe47b_6 e = .matched ↔ confirmed check_700b1c6fe47b_6 e :=
  matched_iff check_700b1c6fe47b_6 e
example : tests check_700b1c6fe47b_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《云南省促进民族自治地方科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940c673a35bf
原文节选
第十一条（节选）　民族自治地方科学技术行政主管部门具体负责管理本地区的科学技术进步工作，
分工和事项分别核对
-/
def check_7a5747c9611a_11 : Rule :=
  ⟨"民族自治地方科学技术行政主管部门", "具体", .responsible, none, "管理本地区的科学技术进步工作"⟩
theorem rule_7a5747c9611a_11 (e : Evidence) :
    review check_7a5747c9611a_11 e = .matched ↔ confirmed check_7a5747c9611a_11 e :=
  matched_iff check_7a5747c9611a_11 e
example : tests check_7a5747c9611a_11 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《云南省促进民族自治地方科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940c673a35bf
原文节选
第十五条（节选）　民族自治地方农业科技推广服务机构负责编制和组织实施本地区农业科技试验、示范、推广计划，
分工和事项分别核对
-/
def check_7a5747c9611a_15 : Rule :=
  ⟨"民族自治地方农业科技推广服务机构", "", .responsible, none, "编制和组织实施本地区农业科技试验、示范、推广计划"⟩
theorem rule_7a5747c9611a_15 (e : Evidence) :
    review check_7a5747c9611a_15 e = .matched ↔ confirmed check_7a5747c9611a_15 e :=
  matched_iff check_7a5747c9611a_15 e
example : tests check_7a5747c9611a_15 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《云南省公路路政条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556248cfa049e
原文节选
第四条（节选）　县级以上人民政府交通运输主管部门主管本行政区域内公路路政管理工作，
分工和明示地域核对
-/
def check_cf49fd4f3a54_4 : Rule :=
  ⟨"县级以上人民政府交通运输主管部门", "", .inCharge, (some "本行政区域内"), "公路路政管理工作"⟩
theorem rule_cf49fd4f3a54_4 (e : Evidence) :
    review check_cf49fd4f3a54_4 e = .matched ↔ confirmed check_cf49fd4f3a54_4 e :=
  matched_iff check_cf49fd4f3a54_4 e
example : tests check_cf49fd4f3a54_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《云南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9b153189b
原文节选
第二十二条（节选）　各级农业机械安全监理机构，负责本行政区域内农业机械及其驾驶、操作人员的安全监理。
分工和明示地域核对
-/
def check_98bcad48424e_22 : Rule :=
  ⟨"各级农业机械安全监理机构", "", .responsible, (some "本行政区域内"), "农业机械及其驾驶、操作人员的安全监理"⟩
theorem rule_98bcad48424e_22 (e : Evidence) :
    review check_98bcad48424e_22 e = .matched ↔ confirmed check_98bcad48424e_22 e :=
  matched_iff check_98bcad48424e_22 e
example : tests check_98bcad48424e_22 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《云南省劳动就业条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846fc8c0618
原文节选
第五条（节选）　其所属的劳动就业机构具体负责就业工作。
分工和事项分别核对
-/
def check_1a799242c1e6_5 : Rule :=
  ⟨"其所属的劳动就业机构", "具体", .responsible, none, "就业工作"⟩
theorem rule_1a799242c1e6_5 (e : Evidence) :
    review check_1a799242c1e6_5 e = .matched ↔ confirmed check_1a799242c1e6_5 e :=
  matched_iff check_1a799242c1e6_5 e
example : tests check_1a799242c1e6_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《云南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9616f242e08
原文节选
第十九条（节选）　县级以上人民政府及有关部门组织建立家庭教育指导服务专业队伍，
分工和事项分别核对
-/
def check_d0a85bb772f3_19 : Rule :=
  ⟨"县级以上人民政府及有关部门", "", .organize, none, "建立家庭教育指导服务专业队伍"⟩
theorem rule_d0a85bb772f3_19 (e : Evidence) :
    review check_d0a85bb772f3_19 e = .matched ↔ confirmed check_d0a85bb772f3_19 e :=
  matched_iff check_d0a85bb772f3_19 e
example : tests check_d0a85bb772f3_19 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《云南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128460f9e0542
原文节选
第八条（节选）　各专业部门建设工程质量监督机构，负责监督专业建设工程，
分工和事项分别核对
-/
def check_4b13c7f8c6f2_8 : Rule :=
  ⟨"各专业部门建设工程质量监督机构", "", .responsible, none, "监督专业建设工程"⟩
theorem rule_4b13c7f8c6f2_8 (e : Evidence) :
    review check_4b13c7f8c6f2_8 e = .matched ↔ confirmed check_4b13c7f8c6f2_8 e :=
  matched_iff check_4b13c7f8c6f2_8 e
example : tests check_4b13c7f8c6f2_8 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文节选
第十八条（节选）　区城市园林绿化管理部门负责市政公共绿地的建设和养护，
分工和事项分别核对
-/
def check_9374027db797_18 : Rule :=
  ⟨"区城市园林绿化管理部门", "", .responsible, none, "市政公共绿地的建设和养护"⟩
theorem rule_9374027db797_18 (e : Evidence) :
    review check_9374027db797_18 e = .matched ↔ confirmed check_9374027db797_18 e :=
  matched_iff check_9374027db797_18 e
example : tests check_9374027db797_18 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《云南省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b346f93e0c19
原文节选
第五条（节选）　县级以上林业行政主管部门主管本行政区域内的林业工作。
分工和明示地域核对
-/
def check_92400f06f3dc_5 : Rule :=
  ⟨"县级以上林业行政主管部门", "", .inCharge, (some "本行政区域内的"), "林业工作"⟩
theorem rule_92400f06f3dc_5 (e : Evidence) :
    review check_92400f06f3dc_5 e = .matched ↔ confirmed check_92400f06f3dc_5 e :=
  matched_iff check_92400f06f3dc_5 e
example : tests check_92400f06f3dc_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《云南省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192942e46173782
原文节选
第四条（节选）　县级以上人民政府水行政主管部门主管本行政区域的水土保持工作，
分工和明示地域核对
-/
def check_abd02babb14d_4 : Rule :=
  ⟨"县级以上人民政府水行政主管部门", "", .inCharge, (some "本行政区域的"), "水土保持工作"⟩
theorem rule_abd02babb14d_4 (e : Evidence) :
    review check_abd02babb14d_4 e = .matched ↔ confirmed check_abd02babb14d_4 e :=
  matched_iff check_abd02babb14d_4 e
example : tests check_abd02babb14d_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《云南省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b886e9e87044
原文节选
第十一条（节选）　市场监管部门负责废旧电力设施器材收购单位和个人的登记注册，
分工和事项分别核对
-/
def check_b5cedd6ce132_11 : Rule :=
  ⟨"市场监管部门", "", .responsible, none, "废旧电力设施器材收购单位和个人的登记注册"⟩
theorem rule_b5cedd6ce132_11 (e : Evidence) :
    review check_b5cedd6ce132_11 e = .matched ↔ confirmed check_b5cedd6ce132_11 e :=
  matched_iff check_b5cedd6ce132_11 e
example : tests check_b5cedd6ce132_11 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《云南省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d793751382dd7
原文节选
第十三条（节选）　司法行政部门负责矛盾纠纷化解政策研究，
分工和事项分别核对
-/
def check_107e7062defb_13 : Rule :=
  ⟨"司法行政部门", "", .responsible, none, "矛盾纠纷化解政策研究"⟩
theorem rule_107e7062defb_13 (e : Evidence) :
    review check_107e7062defb_13 e = .matched ↔ confirmed check_107e7062defb_13 e :=
  matched_iff check_107e7062defb_13 e
example : tests check_107e7062defb_13 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《云南省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850f71c10b6
原文节选
第七条（节选）　劳动保障行政部门所属的社会保险经办机构负责编制社会保险基金预算、决算草案，
分工和事项分别核对
-/
def check_86cf78450574_7 : Rule :=
  ⟨"劳动保障行政部门所属的社会保险经办机构", "", .responsible, none, "编制社会保险基金预算、决算草案"⟩
theorem rule_86cf78450574_7 (e : Evidence) :
    review check_86cf78450574_7 e = .matched ↔ confirmed check_86cf78450574_7 e :=
  matched_iff check_86cf78450574_7 e
example : tests check_86cf78450574_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《云南省绿化造林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d6f799e9148e
原文节选
第六条（节选）　林业行政主管部门负责城市规划区以外的绿化造林工作，
分工和事项分别核对
-/
def check_7b28f62dd237_6 : Rule :=
  ⟨"林业行政主管部门", "", .responsible, none, "城市规划区以外的绿化造林工作"⟩
theorem rule_7b28f62dd237_6 (e : Evidence) :
    review check_7b28f62dd237_6 e = .matched ↔ confirmed check_7b28f62dd237_6 e :=
  matched_iff check_7b28f62dd237_6 e
example : tests check_7b28f62dd237_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《云南省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764523c3ac67cc
原文节选
第六条（节选）　村（居）民委员会协助各级人民政府和政府有关部门做好艾滋病防治的宣传教育、重点场所排查、动员检测、综合干预、关怀救助等工作。
分工和事项分别核对
-/
def check_e18947a3f914_6 : Rule :=
  ⟨"村（居）民委员会", "", .assist, none, "各级人民政府和政府有关部门做好艾滋病防治的宣传教育、重点场所排查、动员检测、综合干预、关怀救助等工作"⟩
theorem rule_e18947a3f914_6 (e : Evidence) :
    review check_e18947a3f914_6 e = .matched ↔ confirmed check_e18947a3f914_6 e :=
  matched_iff check_e18947a3f914_6 e
example : tests check_e18947a3f914_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《云南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12de6e2504bce
原文节选
第十七条（节选）　交通运输行政部门应当组织铁路运输企业或者铁路建设单位进行研究听取意见。
分工和事项分别核对
-/
def check_89d26a5e34bd_17 : Rule :=
  ⟨"交通运输行政部门", "应当", .organize, none, "铁路运输企业或者铁路建设单位进行研究听取意见"⟩
theorem rule_89d26a5e34bd_17 (e : Evidence) :
    review check_89d26a5e34bd_17 e = .matched ↔ confirmed check_89d26a5e34bd_17 e :=
  matched_iff check_89d26a5e34bd_17 e
example : tests check_89d26a5e34bd_17 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文节选
第四十九条（节选）　昆明市人民政府林草主管部门负责组织林地和阳宗海面山生态修复，
分工和事项分别核对
-/
def check_a6c1c93fcfac_49 : Rule :=
  ⟨"昆明市人民政府林草主管部门", "", .responsible, none, "组织林地和阳宗海面山生态修复"⟩
theorem rule_a6c1c93fcfac_49 (e : Evidence) :
    review check_a6c1c93fcfac_49 e = .matched ↔ confirmed check_a6c1c93fcfac_49 e :=
  matched_iff check_a6c1c93fcfac_49 e
example : tests check_a6c1c93fcfac_49 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《云南省龙陵黄龙玉资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d176681117
原文节选
第五条（节选）　龙陵县人民政府负责本行政区域黄龙玉资源的管理，
分工和事项分别核对
-/
def check_abaa2ad4b8a0_5 : Rule :=
  ⟨"龙陵县人民政府", "", .responsible, none, "本行政区域黄龙玉资源的管理"⟩
theorem rule_abaa2ad4b8a0_5 (e : Evidence) :
    review check_abaa2ad4b8a0_5 e = .matched ↔ confirmed check_abaa2ad4b8a0_5 e :=
  matched_iff check_abaa2ad4b8a0_5 e
example : tests check_abaa2ad4b8a0_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement

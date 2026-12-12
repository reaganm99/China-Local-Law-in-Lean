import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第十一条（节选）　鼓励自贸试验区内企业申请国际通行的环境和能源管理体系标准认证，采用先进生产工艺和技术，节约能源，减少污染物和温室气体排放。
政策表述与事项
-/
def check_91637a509686_11 : Rule := ⟨"", [.encourage], .none, "自贸试验区内企业申请国际通行的环境和能源管理体系标准认证，采用先进生产工艺和技术，节约能源，减少污染物和温室气体排放"⟩
theorem rule_91637a509686_11 (e : Evidence) (cs : List Claim) :
    review check_91637a509686_11 e cs = .matchesText ↔ applies check_91637a509686_11 e cs :=
  matches_iff check_91637a509686_11 e cs
example : tests check_91637a509686_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第三十八条（节选）　鼓励银行将风险可控的铁路运输单证作为结算和融资可接受的单证，为企业提供本外币结算、信用证开立、进出口贸易融资和供应链金融等服务。
政策表述与事项
-/
def check_91637a509686_38 : Rule := ⟨"", [.encourage], .none, "银行将风险可控的铁路运输单证作为结算和融资可接受的单证，为企业提供本外币结算、信用证开立、进出口贸易融资和供应链金融等服务"⟩
theorem rule_91637a509686_38 (e : Evidence) (cs : List Claim) :
    review check_91637a509686_38 e cs = .matchesText ↔ applies check_91637a509686_38 e cs :=
  matches_iff check_91637a509686_38 e cs
example : tests check_91637a509686_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3e69a04ce
原文节选
第十五条（节选）　鼓励和支持企业、事业单位参与国家或者行业技术标准的制定，将自主研究开发的专利技术纳入技术标准，对纳入技术标准的专利技术给予扶持和奖励。
政策表述与事项
-/
def check_8db0bf5a8a17_15 : Rule := ⟨"", [.encourage, .support], .none, "企业、事业单位参与国家或者行业技术标准的制定，将自主研究开发的专利技术纳入技术标准，对纳入技术标准的专利技术给予扶持和奖励"⟩
theorem rule_8db0bf5a8a17_15 (e : Evidence) (cs : List Claim) :
    review check_8db0bf5a8a17_15 e cs = .matchesText ↔ applies check_8db0bf5a8a17_15 e cs :=
  matches_iff check_8db0bf5a8a17_15 e cs
example : tests check_8db0bf5a8a17_15 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3e69a04ce
原文节选
第十六条（节选）　鼓励企业、事业单位增加对专利促进与保护的投入，所投入的费用依照国家和本省的有关规定计入企业成本或者列为事业费。
政策表述与事项
-/
def check_8db0bf5a8a17_16 : Rule := ⟨"", [.encourage], .none, "企业、事业单位增加对专利促进与保护的投入，所投入的费用依照国家和本省的有关规定计入企业成本或者列为事业费"⟩
theorem rule_8db0bf5a8a17_16 (e : Evidence) (cs : List Claim) :
    review check_8db0bf5a8a17_16 e cs = .matchesText ↔ applies check_8db0bf5a8a17_16 e cs :=
  matches_iff check_8db0bf5a8a17_16 e cs
example : tests check_8db0bf5a8a17_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3e69a04ce
原文节选
第十八条（节选）　鼓励和支持高等院校、科研院所与企业开展多渠道、多形式的合作，搭建研究开发和转化实施平台，推进专利技术的开发与运用。
政策表述与事项
-/
def check_8db0bf5a8a17_18 : Rule := ⟨"", [.encourage, .support], .none, "高等院校、科研院所与企业开展多渠道、多形式的合作，搭建研究开发和转化实施平台，推进专利技术的开发与运用"⟩
theorem rule_8db0bf5a8a17_18 (e : Evidence) (cs : List Claim) :
    review check_8db0bf5a8a17_18 e cs = .matchesText ↔ applies check_8db0bf5a8a17_18 e cs :=
  matches_iff check_8db0bf5a8a17_18 e cs
example : tests check_8db0bf5a8a17_18 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3e69a04ce
原文节选
第十九条（节选）　鼓励和引导金融机构开展专利权质押贷款业务；
政策表述与事项
-/
def check_8db0bf5a8a17_19 : Rule := ⟨"", [.encourage, .guide], .none, "金融机构开展专利权质押贷款业务"⟩
theorem rule_8db0bf5a8a17_19 (e : Evidence) (cs : List Claim) :
    review check_8db0bf5a8a17_19 e cs = .matchesText ↔ applies check_8db0bf5a8a17_19 e cs :=
  matches_iff check_8db0bf5a8a17_19 e cs
example : tests check_8db0bf5a8a17_19 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101887a08a5e15542
原文节选
第七条（节选）　省人民政府支持中医药开放发展，加强中医药国际交流合作，推动参与中医药国际标准制定，促进中医药服务贸易发展。
政策表述与事项
-/
def check_e0158d0e7f7b_7 : Rule := ⟨"省人民政府", [.support], .none, "中医药开放发展，加强中医药国际交流合作，推动参与中医药国际标准制定，促进中医药服务贸易发展"⟩
theorem rule_e0158d0e7f7b_7 (e : Evidence) (cs : List Claim) :
    review check_e0158d0e7f7b_7 e cs = .matchesText ↔ applies check_e0158d0e7f7b_7 e cs :=
  matches_iff check_e0158d0e7f7b_7 e cs
example : tests check_e0158d0e7f7b_7 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c775d7a57506e
原文节选
第十九条（节选）　鼓励银行业金融机构完善服务中小企业的组织体系，按照国家有关规定完善内部考核激励机制，落实授信尽职免责制度；
政策表述与事项
-/
def check_4c7f832d92d2_19 : Rule := ⟨"", [.encourage], .none, "银行业金融机构完善服务中小企业的组织体系，按照国家有关规定完善内部考核激励机制，落实授信尽职免责制度"⟩
theorem rule_4c7f832d92d2_19 (e : Evidence) (cs : List Claim) :
    review check_4c7f832d92d2_19 e cs = .matchesText ↔ applies check_4c7f832d92d2_19 e cs :=
  matches_iff check_4c7f832d92d2_19 e cs
example : tests check_4c7f832d92d2_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c775d7a57506e
原文节选
第二十一条（节选）　鼓励、支持和引导符合条件的中小企业到境内外交易所、全国中小企业股份转让系统和区域性股权交易市场上市、挂牌，通过发行股票、债券和资产证券化等方式直接融资。
政策表述与资格
-/
def check_4c7f832d92d2_21 : Rule := ⟨"", [.encourage, .support, .guide], .qualification "符合条件的", "中小企业到境内外交易所、全国中小企业股份转让系统和区域性股权交易市场上市、挂牌，通过发行股票、债券和资产证券化等方式直接融资"⟩
theorem rule_4c7f832d92d2_21 (e : Evidence) (cs : List Claim) :
    review check_4c7f832d92d2_21 e cs = .matchesText ↔ applies check_4c7f832d92d2_21 e cs :=
  matches_iff check_4c7f832d92d2_21 e cs
example : tests check_4c7f832d92d2_21 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c775d7a57506e
原文节选
第二十七条（节选）　鼓励和支持有条件的中小企业建立研发创新机构，提高企业自主研发能力，推动技术创新。
政策表述与资格
-/
def check_4c7f832d92d2_27 : Rule := ⟨"", [.encourage, .support], .qualification "有条件的", "中小企业建立研发创新机构，提高企业自主研发能力，推动技术创新"⟩
theorem rule_4c7f832d92d2_27 (e : Evidence) (cs : List Claim) :
    review check_4c7f832d92d2_27 e cs = .matchesText ↔ applies check_4c7f832d92d2_27 e cs :=
  matches_iff check_4c7f832d92d2_27 e cs
example : tests check_4c7f832d92d2_27 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939ac41baf7c6b
原文节选
第二十九条（节选）　鼓励各地利用乡村综合性服务场所，为农民婚丧嫁娶等提供普惠性社会服务；
政策表述与事项
-/
def check_c42008274b45_29 : Rule := ⟨"", [.encourage], .none, "各地利用乡村综合性服务场所，为农民婚丧嫁娶等提供普惠性社会服务"⟩
theorem rule_c42008274b45_29 (e : Evidence) (cs : List Claim) :
    review check_c42008274b45_29 e cs = .matchesText ↔ applies check_c42008274b45_29 e cs :=
  matches_iff check_c42008274b45_29 e cs
example : tests check_c42008274b45_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省人才市场条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b13b78ad3bae
原文节选
第十一条（节选）　鼓励人才向边疆、民族、贫困地区流动，向缺乏人才的部门和单位流动，向国家急需、有利于充分发挥人才作用的地方和单位流动。
政策表述与事项
-/
def check_0f5246af47fb_11 : Rule := ⟨"", [.encourage], .none, "人才向边疆、民族、贫困地区流动，向缺乏人才的部门和单位流动，向国家急需、有利于充分发挥人才作用的地方和单位流动"⟩
theorem rule_0f5246af47fb_11 (e : Evidence) (cs : List Claim) :
    review check_0f5246af47fb_11 e cs = .matchesText ↔ applies check_0f5246af47fb_11 e cs :=
  matches_iff check_0f5246af47fb_11 e cs
example : tests check_0f5246af47fb_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846c4589200bbb
原文节选
第四十四条（节选）　支持符合条件的民营企业、中小企业依法发行股票、债券以及使用其他融资工具，扩大直接融资规模。
政策表述与资格
-/
def check_dbcf27b4b922_44 : Rule := ⟨"", [.support], .qualification "符合条件的", "民营企业、中小企业依法发行股票、债券以及使用其他融资工具，扩大直接融资规模"⟩
theorem rule_dbcf27b4b922_44 (e : Evidence) (cs : List Claim) :
    review check_dbcf27b4b922_44 e cs = .matchesText ↔ applies check_dbcf27b4b922_44 e cs :=
  matches_iff check_dbcf27b4b922_44 e cs
example : tests check_dbcf27b4b922_44 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《云南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846c4589200bbb
原文节选
第四十六条（节选）　鼓励县级以上人民政府建立健全融资担保体系，完善资本补充机制和风险补偿机制。
政策表述与事项
-/
def check_dbcf27b4b922_46 : Rule := ⟨"", [.encourage], .none, "县级以上人民政府建立健全融资担保体系，完善资本补充机制和风险补偿机制"⟩
theorem rule_dbcf27b4b922_46 (e : Evidence) (cs : List Claim) :
    review check_dbcf27b4b922_46 e cs = .matchesText ↔ applies check_dbcf27b4b922_46 e cs :=
  matches_iff check_dbcf27b4b922_46 e cs
example : tests check_dbcf27b4b922_46 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省促进民族自治地方科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940c673a35bf
原文节选
第十七条（节选）　鼓励和支持农业科研开发推广服务机构和民办科技服务组织开展农业科技社会化有偿服务，逐步发展成为科、贸、农、工一体化的经营服务实体；
政策表述与事项
-/
def check_7a5747c9611a_17 : Rule := ⟨"", [.encourage, .support], .none, "农业科研开发推广服务机构和民办科技服务组织开展农业科技社会化有偿服务，逐步发展成为科、贸、农、工一体化的经营服务实体"⟩
theorem rule_7a5747c9611a_17 (e : Evidence) (cs : List Claim) :
    review check_7a5747c9611a_17 e cs = .matchesText ↔ applies check_7a5747c9611a_17 e cs :=
  matches_iff check_7a5747c9611a_17 e cs
example : tests check_7a5747c9611a_17 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省促进民族自治地方科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940c673a35bf
原文节选
第三十一条（节选）　鼓励民族自治地方的自治机关制定优惠政策，稳定现有科技队伍，引进国外、省外、区外各类科技人员，积极发掘、培养、使用乡土人才。
政策表述与事项
-/
def check_7a5747c9611a_31 : Rule := ⟨"", [.encourage], .none, "民族自治地方的自治机关制定优惠政策，稳定现有科技队伍，引进国外、省外、区外各类科技人员，积极发掘、培养、使用乡土人才"⟩
theorem rule_7a5747c9611a_31 (e : Evidence) (cs : List Claim) :
    review check_7a5747c9611a_31 e cs = .matchesText ↔ applies check_7a5747c9611a_31 e cs :=
  matches_iff check_7a5747c9611a_31 e cs
example : tests check_7a5747c9611a_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省促进民族自治地方科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940c673a35bf
原文节选
第四十一条（节选）　鼓励民族自治地方积极引进国内外资金，筹集社会闲散资金，用于推广先进适用技术，加强农业基础设施建设，开发优势资源。
政策表述与事项
-/
def check_7a5747c9611a_41 : Rule := ⟨"", [.encourage], .none, "民族自治地方积极引进国内外资金，筹集社会闲散资金，用于推广先进适用技术，加强农业基础设施建设，开发优势资源"⟩
theorem rule_7a5747c9611a_41 (e : Evidence) (cs : List Claim) :
    review check_7a5747c9611a_41 e cs = .matchesText ↔ applies check_7a5747c9611a_41 e cs :=
  matches_iff check_7a5747c9611a_41 e cs
example : tests check_7a5747c9611a_41 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省促进民族自治地方科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940c673a35bf
原文节选
第四十三条（节选）　鼓励国家机关、大中型企业、高等院校、科研院所根据民族自治地方科学技术进步的需要和本部门、本单位实际，制定对口支援计划，定期选派人员到民族自治地方开展科技扶贫工作，帮助民族自治地方选择、实施技术开发项目，向民族自治地方提供人才、技术、资金和物资等方面的援助。
政策表述与事项
-/
def check_7a5747c9611a_43 : Rule := ⟨"", [.encourage], .none, "国家机关、大中型企业、高等院校、科研院所根据民族自治地方科学技术进步的需要和本部门、本单位实际，制定对口支援计划，定期选派人员到民族自治地方开展科技扶贫工作，帮助民族自治地方选择、实施技术开发项目，向民族自治地方提供人才、技术、资金和物资等方面的援助"⟩
theorem rule_7a5747c9611a_43 (e : Evidence) (cs : List Claim) :
    review check_7a5747c9611a_43 e cs = .matchesText ↔ applies check_7a5747c9611a_43 e cs :=
  matches_iff check_7a5747c9611a_43 e cs
example : tests check_7a5747c9611a_43 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162d442a33155
原文节选
第十三条（节选）　支持企业与研发机构、高等院校联合建立教学科研基地，共同培养科技成果转化人才。
政策表述与事项
-/
def check_063ba18f75c9_13 : Rule := ⟨"", [.support], .none, "企业与研发机构、高等院校联合建立教学科研基地，共同培养科技成果转化人才"⟩
theorem rule_063ba18f75c9_13 (e : Evidence) (cs : List Claim) :
    review check_063ba18f75c9_13 e cs = .matchesText ↔ applies check_063ba18f75c9_13 e cs :=
  matches_iff check_063ba18f75c9_13 e cs
example : tests check_063ba18f75c9_13 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162d442a33155
原文节选
第三十二条（节选）　鼓励企业建立科技成果转化的激励分配机制，利用股权出售、股权奖励、股票期权、项目收益分红、岗位分红等方式激励科技人员开展科技成果转化。
政策表述与事项
-/
def check_063ba18f75c9_32 : Rule := ⟨"", [.encourage], .none, "企业建立科技成果转化的激励分配机制，利用股权出售、股权奖励、股票期权、项目收益分红、岗位分红等方式激励科技人员开展科技成果转化"⟩
theorem rule_063ba18f75c9_32 (e : Evidence) (cs : List Claim) :
    review check_063ba18f75c9_32 e cs = .matchesText ↔ applies check_063ba18f75c9_32 e cs :=
  matches_iff check_063ba18f75c9_32 e cs
example : tests check_063ba18f75c9_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8741527b3
原文节选
第六条（节选）　各级人民政府倡导科学、文明、健康的全民健身活动，对在全民健身活动中做出显著成绩的组织和个人，给予表彰奖励。
政策表述与事项
-/
def check_f94b97ff836f_6 : Rule := ⟨"各级人民政府", [.advocate], .none, "科学、文明、健康的全民健身活动，对在全民健身活动中做出显著成绩的组织和个人，给予表彰奖励"⟩
theorem rule_f94b97ff836f_6 (e : Evidence) (cs : List Claim) :
    review check_f94b97ff836f_6 e cs = .matchesText ↔ applies check_f94b97ff836f_6 e cs :=
  matches_iff check_f94b97ff836f_6 e cs
example : tests check_f94b97ff836f_6 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fb5e57cb32bcf
原文节选
第十五条（节选）　鼓励公民、法人和其他组织设立的公共图书馆纳入总分馆制体系，作为县（市、区）公共图书馆的分馆或者基层服务点。
政策表述与事项
-/
def check_3da02191aee0_15 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织设立的公共图书馆纳入总分馆制体系，作为县（市、区）公共图书馆的分馆或者基层服务点"⟩
theorem rule_3da02191aee0_15 (e : Evidence) (cs : List Claim) :
    review check_3da02191aee0_15 e cs = .matchesText ↔ applies check_3da02191aee0_15 e cs :=
  matches_iff check_3da02191aee0_15 e cs
example : tests check_3da02191aee0_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fb5e57cb32bcf
原文节选
第二十一条（节选）　鼓励公共图书馆建立文献信息采购咨询制度，征求社会公众和相关行业组织对文献信息采购类别、数量等方面的意见。
政策表述与事项
-/
def check_3da02191aee0_21 : Rule := ⟨"", [.encourage], .none, "公共图书馆建立文献信息采购咨询制度，征求社会公众和相关行业组织对文献信息采购类别、数量等方面的意见"⟩
theorem rule_3da02191aee0_21 (e : Evidence) (cs : List Claim) :
    review check_3da02191aee0_21 e cs = .matchesText ↔ applies check_3da02191aee0_21 e cs :=
  matches_iff check_3da02191aee0_21 e cs
example : tests check_3da02191aee0_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018262b080c941fc
原文节选
第三十一条（节选）　鼓励和支持民间文化艺术之乡、历史文化名村、传统村落、民族特色村寨等发展旅游业，公共图书馆、文化馆、博物馆、纪念馆、民族文化生态保护区、非物质文化遗产传习场所等开展旅游服务，促进文化和旅游融合发展。
政策表述与事项
-/
def check_e2cb45fe740c_31 : Rule := ⟨"", [.encourage, .support], .none, "民间文化艺术之乡、历史文化名村、传统村落、民族特色村寨等发展旅游业，公共图书馆、文化馆、博物馆、纪念馆、民族文化生态保护区、非物质文化遗产传习场所等开展旅游服务，促进文化和旅游融合发展"⟩
theorem rule_e2cb45fe740c_31 (e : Evidence) (cs : List Claim) :
    review check_e2cb45fe740c_31 e cs = .matchesText ↔ applies check_e2cb45fe740c_31 e cs :=
  matches_iff check_e2cb45fe740c_31 e cs
example : tests check_e2cb45fe740c_31 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018262b080c941fc
原文节选
第三十三条（节选）　鼓励和支持公民、法人和其他组织通过兴办实体、资助项目、赞助活动、提供设施、捐赠产品等方式，参与提供公共文化服务。
政策表述与事项
-/
def check_e2cb45fe740c_33 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织通过兴办实体、资助项目、赞助活动、提供设施、捐赠产品等方式，参与提供公共文化服务"⟩
theorem rule_e2cb45fe740c_33 (e : Evidence) (cs : List Claim) :
    review check_e2cb45fe740c_33 e cs = .matchesText ↔ applies check_e2cb45fe740c_33 e cs :=
  matches_iff check_e2cb45fe740c_33 e cs
example : tests check_e2cb45fe740c_33 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018262b080c941fc
原文节选
第三十八条（节选）　鼓励和支持在文化、旅游、外事、商务、教育、体育、卫生等对外交流中，开展公共文化领域国际合作与交流，提升公共文化服务品牌的影响力。
政策表述与事项
-/
def check_e2cb45fe740c_38 : Rule := ⟨"", [.encourage, .support], .none, "在文化、旅游、外事、商务、教育、体育、卫生等对外交流中，开展公共文化领域国际合作与交流，提升公共文化服务品牌的影响力"⟩
theorem rule_e2cb45fe740c_38 (e : Evidence) (cs : List Claim) :
    review check_e2cb45fe740c_38 e cs = .matchesText ↔ applies check_e2cb45fe740c_38 e cs :=
  matches_iff check_e2cb45fe740c_38 e cs
example : tests check_e2cb45fe740c_38 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182258144018262b080c941fc
原文节选
第三十九条（节选）　鼓励和支持开展具有边境地区民族文化特色的节庆活动，丰富繁荣边境地区群众文化生活，促进同周边国家边民友好往来。
政策表述与事项
-/
def check_e2cb45fe740c_39 : Rule := ⟨"", [.encourage, .support], .none, "开展具有边境地区民族文化特色的节庆活动，丰富繁荣边境地区群众文化生活，促进同周边国家边民友好往来"⟩
theorem rule_e2cb45fe740c_39 (e : Evidence) (cs : List Claim) :
    review check_e2cb45fe740c_39 e cs = .matchesText ↔ applies check_e2cb45fe740c_39 e cs :=
  matches_iff check_e2cb45fe740c_39 e cs
example : tests check_e2cb45fe740c_39 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9b153189b
原文节选
第十七条（节选）　各级人民政府鼓励和支持各类经济组织、单位和个人多形式投资发展农业机械事业，购置农业机械，兴办服务实体，开展农业机械社会化服务，其合法权益受法律保护。
政策表述与事项
-/
def check_98bcad48424e_17 : Rule := ⟨"各级人民政府", [.encourage, .support], .none, "各类经济组织、单位和个人多形式投资发展农业机械事业，购置农业机械，兴办服务实体，开展农业机械社会化服务，其合法权益受法律保护"⟩
theorem rule_98bcad48424e_17 (e : Evidence) (cs : List Claim) :
    review check_98bcad48424e_17 e cs = .matchesText ↔ applies check_98bcad48424e_17 e cs :=
  matches_iff check_98bcad48424e_17 e cs
example : tests check_98bcad48424e_17 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90e7a17f2
原文节选
第二十三条（节选）　鼓励面向社会公开招标，选择具备资质条件的养护单位，对农村公路进行养护。
政策表述与事项
-/
def check_d68e3d3cfcfe_23 : Rule := ⟨"", [.encourage], .none, "面向社会公开招标，选择具备资质条件的养护单位，对农村公路进行养护"⟩
theorem rule_d68e3d3cfcfe_23 (e : Evidence) (cs : List Claim) :
    review check_d68e3d3cfcfe_23 e cs = .matchesText ↔ applies check_d68e3d3cfcfe_23 e cs :=
  matches_iff check_d68e3d3cfcfe_23 e cs
example : tests check_d68e3d3cfcfe_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017682e09ecf0ed9
原文节选
第十四条（节选）　鼓励结合当地少数民族良好传统习俗，使用民族语言、文字开展家庭美德和反家庭暴力宣传教育。
政策表述与事项
-/
def check_169c35ea7c19_14 : Rule := ⟨"", [.encourage], .none, "结合当地少数民族良好传统习俗，使用民族语言、文字开展家庭美德和反家庭暴力宣传教育"⟩
theorem rule_169c35ea7c19_14 (e : Evidence) (cs : List Claim) :
    review check_169c35ea7c19_14 e cs = .matchesText ↔ applies check_169c35ea7c19_14 e cs :=
  matches_iff check_169c35ea7c19_14 e cs
example : tests check_169c35ea7c19_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018561040eb27303
原文节选
第二十三条（节选）　鼓励和支持创立自主知识产权的古茶树产品品牌，合理利用古茶树资源，培育古茶树资源产业链，提升产品市场竞争力。
政策表述与事项
-/
def check_7728ff36266a_23 : Rule := ⟨"", [.encourage, .support], .none, "创立自主知识产权的古茶树产品品牌，合理利用古茶树资源，培育古茶树资源产业链，提升产品市场竞争力"⟩
theorem rule_7728ff36266a_23 (e : Evidence) (cs : List Claim) :
    review check_7728ff36266a_23 e cs = .matchesText ↔ applies check_7728ff36266a_23 e cs :=
  matches_iff check_7728ff36266a_23 e cs
example : tests check_7728ff36266a_23 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6c19e4402c
原文节选
第二十三条（节选）　鼓励产生工业固体废物的开发区、工业园区配套建设或者就近依托其他符合标准的处置设施，保障园区产生的工业固体废物安全处置。
政策表述与事项
-/
def check_88f520676101_23 : Rule := ⟨"", [.encourage], .none, "产生工业固体废物的开发区、工业园区配套建设或者就近依托其他符合标准的处置设施，保障园区产生的工业固体废物安全处置"⟩
theorem rule_88f520676101_23 (e : Evidence) (cs : List Claim) :
    review check_88f520676101_23 e cs = .matchesText ↔ applies check_88f520676101_23 e cs :=
  matches_iff check_88f520676101_23 e cs
example : tests check_88f520676101_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6c19e4402c
原文节选
第七十五条（节选）　鼓励和支持固体废物污染环境防治的科学研究、技术创新开发、信息化建设，推广先进的技术、生产工艺和设备。
政策表述与事项
-/
def check_88f520676101_75 : Rule := ⟨"", [.encourage, .support], .none, "固体废物污染环境防治的科学研究、技术创新开发、信息化建设，推广先进的技术、生产工艺和设备"⟩
theorem rule_88f520676101_75 (e : Evidence) (cs : List Claim) :
    review check_88f520676101_75 e cs = .matchesText ↔ applies check_88f520676101_75 e cs :=
  matches_iff check_88f520676101_75 e cs
example : tests check_88f520676101_75 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb60472afc
原文节选
第十条（节选）　鼓励外来投资企业与国内外高等院校、科研机构和企业开展交流与合作，发展科技型企业或者建立研究开发机构。
政策表述与事项
-/
def check_29ddc9b31494_10 : Rule := ⟨"", [.encourage], .none, "外来投资企业与国内外高等院校、科研机构和企业开展交流与合作，发展科技型企业或者建立研究开发机构"⟩
theorem rule_29ddc9b31494_10 (e : Evidence) (cs : List Claim) :
    review check_29ddc9b31494_10 e cs = .matchesText ↔ applies check_29ddc9b31494_10 e cs :=
  matches_iff check_29ddc9b31494_10 e cs
example : tests check_29ddc9b31494_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13806c4530999
原文节选
第四十条（节选）　鼓励和支持学校、医院、交通运输场站等公共场所建筑物的业主单位或者经营单位在室内装修竣工后，进行室内空气质量监测，并在显著位置公示监测结果。
政策表述与事项
-/
def check_7174976d2d29_40 : Rule := ⟨"", [.encourage, .support], .none, "学校、医院、交通运输场站等公共场所建筑物的业主单位或者经营单位在室内装修竣工后，进行室内空气质量监测，并在显著位置公示监测结果"⟩
theorem rule_7174976d2d29_40 (e : Evidence) (cs : List Claim) :
    review check_7174976d2d29_40 e cs = .matchesText ↔ applies check_7174976d2d29_40 e cs :=
  matches_iff check_7174976d2d29_40 e cs
example : tests check_7174976d2d29_40 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efebeb2fbc
原文节选
第二十八条（节选）　鼓励学前教育机构结合实际开展保育和教育的科学研究、教学研究工作，并将研究成果用于保教实践。
政策表述与事项
-/
def check_f8a63c1ff232_28 : Rule := ⟨"", [.encourage], .none, "学前教育机构结合实际开展保育和教育的科学研究、教学研究工作，并将研究成果用于保教实践"⟩
theorem rule_f8a63c1ff232_28 (e : Evidence) (cs : List Claim) :
    review check_f8a63c1ff232_28 e cs = .matchesText ↔ applies check_f8a63c1ff232_28 e cs :=
  matches_iff check_f8a63c1ff232_28 e cs
example : tests check_f8a63c1ff232_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dbbdd1d6b47
原文节选
第五十条（节选）　鼓励社会组织设立学校安全风险基金或者学生救助基金，健全救助机制。
政策表述与事项
-/
def check_97b28c9ae061_50 : Rule := ⟨"", [.encourage], .none, "社会组织设立学校安全风险基金或者学生救助基金，健全救助机制"⟩
theorem rule_97b28c9ae061_50 (e : Evidence) (cs : List Claim) :
    review check_97b28c9ae061_50 e cs = .matchesText ↔ applies check_97b28c9ae061_50 e cs :=
  matches_iff check_97b28c9ae061_50 e cs
example : tests check_97b28c9ae061_50 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f701856223ffcc466b
原文节选
第十三条（节选）　各级人民政府鼓励归侨、侨眷依法兴办各类企业、事业，其合法权益受法律保护。
政策表述与事项
-/
def check_e50a3e8d0d6a_13 : Rule := ⟨"各级人民政府", [.encourage], .none, "归侨、侨眷依法兴办各类企业、事业，其合法权益受法律保护"⟩
theorem rule_e50a3e8d0d6a_13 (e : Evidence) (cs : List Claim) :
    review check_e50a3e8d0d6a_13 e cs = .matchesText ↔ applies check_e50a3e8d0d6a_13 e cs :=
  matches_iff check_e50a3e8d0d6a_13 e cs
example : tests check_e50a3e8d0d6a_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262cd31143366
原文节选
第九条（节选）　各级人民政府鼓励支持社会组织、社会工作者参与未成年人保护，加强未成年人社会工作专业队伍建设。
政策表述与事项
-/
def check_56303d26da9f_9 : Rule := ⟨"各级人民政府", [.encourage, .support], .none, "社会组织、社会工作者参与未成年人保护，加强未成年人社会工作专业队伍建设"⟩
theorem rule_56303d26da9f_9 (e : Evidence) (cs : List Claim) :
    review check_56303d26da9f_9 e cs = .matchesText ↔ applies check_56303d26da9f_9 e cs :=
  matches_iff check_56303d26da9f_9 e cs
example : tests check_56303d26da9f_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380051f5264a
原文节选
第六条（节选）　各级人民政府鼓励单位和个人依法开发、利用、节约、保护水资源，防治水害。
政策表述与事项
-/
def check_69744c08ff10_6 : Rule := ⟨"各级人民政府", [.encourage], .none, "单位和个人依法开发、利用、节约、保护水资源，防治水害"⟩
theorem rule_69744c08ff10_6 (e : Evidence) (cs : List Claim) :
    review check_69744c08ff10_6 e cs = .matchesText ↔ applies check_69744c08ff10_6 e cs :=
  matches_iff check_69744c08ff10_6 e cs
example : tests check_69744c08ff10_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9616f242e08
原文节选
第三十八条（节选）　鼓励和支持家庭教育服务机构、法律服务机构、社会工作服务机构、心理咨询机构、志愿服务组织和志愿者针对留守未成年人、困境未成年人的不同特点和需求，提供与家庭教育有关的心理疏导、危机干预、权益维护等指导服务。
政策表述与事项
-/
def check_d0a85bb772f3_38 : Rule := ⟨"", [.encourage, .support], .none, "家庭教育服务机构、法律服务机构、社会工作服务机构、心理咨询机构、志愿服务组织和志愿者针对留守未成年人、困境未成年人的不同特点和需求，提供与家庭教育有关的心理疏导、危机干预、权益维护等指导服务"⟩
theorem rule_d0a85bb772f3_38 (e : Evidence) (cs : List Claim) :
    review check_d0a85bb772f3_38 e cs = .matchesText ↔ applies check_d0a85bb772f3_38 e cs :=
  matches_iff check_d0a85bb772f3_38 e cs
example : tests check_d0a85bb772f3_38 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9616f242e08
原文节选
第三十九条（节选）　鼓励国家机关、社会组织、企业事业单位工作人员结对帮扶留守未成年人、困境未成年人，有针对性地开展家庭教育帮扶关爱服务。
政策表述与事项
-/
def check_d0a85bb772f3_39 : Rule := ⟨"", [.encourage], .none, "国家机关、社会组织、企业事业单位工作人员结对帮扶留守未成年人、困境未成年人，有针对性地开展家庭教育帮扶关爱服务"⟩
theorem rule_d0a85bb772f3_39 (e : Evidence) (cs : List Claim) :
    review check_d0a85bb772f3_39 e cs = .matchesText ↔ applies check_d0a85bb772f3_39 e cs :=
  matches_iff check_d0a85bb772f3_39 e cs
example : tests check_d0a85bb772f3_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省少数民族语言文字工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d69bf61592
原文节选
第二条（节选）　鼓励各民族公民互相学习语言文字，推广和使用国家通用语言文字，规范使用少数民族语言文字。
政策表述与事项
-/
def check_8eb53944d164_2 : Rule := ⟨"", [.encourage], .none, "各民族公民互相学习语言文字，推广和使用国家通用语言文字，规范使用少数民族语言文字"⟩
theorem rule_8eb53944d164_2 (e : Evidence) (cs : List Claim) :
    review check_8eb53944d164_2 e cs = .matchesText ↔ applies check_8eb53944d164_2 e cs :=
  matches_iff check_8eb53944d164_2 e cs
example : tests check_8eb53944d164_2 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省少数民族语言文字工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d69bf61592
原文节选
第十六条（节选）　各级人民政府鼓励在少数民族重大节庆和体育活动时，使用少数民族语言文字开展宣传教育和群众性文化体育活动。
政策表述与事项
-/
def check_8eb53944d164_16 : Rule := ⟨"各级人民政府", [.encourage], .none, "在少数民族重大节庆和体育活动时，使用少数民族语言文字开展宣传教育和群众性文化体育活动"⟩
theorem rule_8eb53944d164_16 (e : Evidence) (cs : List Claim) :
    review check_8eb53944d164_16 e cs = .matchesText ↔ applies check_8eb53944d164_16 e cs :=
  matches_iff check_8eb53944d164_16 e cs
example : tests check_8eb53944d164_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01d2d7a3636a9
原文节选
第五条（节选）　鼓励和支持自然人、法人和非法人组织践行社会主义核心价值观，弘扬中华民族传统美德，依法开展慈善活动。
政策表述与事项
-/
def check_df51939f6279_5 : Rule := ⟨"", [.encourage, .support], .none, "自然人、法人和非法人组织践行社会主义核心价值观，弘扬中华民族传统美德，依法开展慈善活动"⟩
theorem rule_df51939f6279_5 (e : Evidence) (cs : List Claim) :
    review check_df51939f6279_5 e cs = .matchesText ↔ applies check_df51939f6279_5 e cs :=
  matches_iff check_df51939f6279_5 e cs
example : tests check_df51939f6279_5 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01d2d7a3636a9
原文节选
第二十一条（节选）　鼓励有意愿、有能力的企业结合发展战略，开展慈善捐赠、设立慈善项目，积极履行社会责任。
政策表述与事项
-/
def check_df51939f6279_21 : Rule := ⟨"", [.encourage], .none, "有意愿、有能力的企业结合发展战略，开展慈善捐赠、设立慈善项目，积极履行社会责任"⟩
theorem rule_df51939f6279_21 (e : Evidence) (cs : List Claim) :
    review check_df51939f6279_21 e cs = .matchesText ↔ applies check_df51939f6279_21 e cs :=
  matches_iff check_df51939f6279_21 e cs
example : tests check_df51939f6279_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01d2d7a3636a9
原文节选
第二十二条（节选）　鼓励和支持开展保护和改善生态环境、防治环境污染、保障公众健康等方面的慈善活动，促进绿色发展。
政策表述与事项
-/
def check_df51939f6279_22 : Rule := ⟨"", [.encourage, .support], .none, "开展保护和改善生态环境、防治环境污染、保障公众健康等方面的慈善活动，促进绿色发展"⟩
theorem rule_df51939f6279_22 (e : Evidence) (cs : List Claim) :
    review check_df51939f6279_22 e cs = .matchesText ↔ applies check_df51939f6279_22 e cs :=
  matches_iff check_df51939f6279_22 e cs
example : tests check_df51939f6279_22 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01d2d7a3636a9
原文节选
第二十三条（节选）　鼓励、引导慈善组织依法有序开展国内国际交流与合作。
政策表述与事项
-/
def check_df51939f6279_23 : Rule := ⟨"", [.encourage, .guide], .none, "慈善组织依法有序开展国内国际交流与合作"⟩
theorem rule_df51939f6279_23 (e : Evidence) (cs : List Claim) :
    review check_df51939f6279_23 e cs = .matchesText ↔ applies check_df51939f6279_23 e cs :=
  matches_iff check_df51939f6279_23 e cs
example : tests check_df51939f6279_23 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01d2d7a3636a9
原文节选
第三十条（节选）　鼓励会展场所、体育场馆、车站、机场、公园、商场等场所的经营者和管理者，为开展慈善活动提供场所和其他便利条件。
政策表述与事项
-/
def check_df51939f6279_30 : Rule := ⟨"", [.encourage], .none, "会展场所、体育场馆、车站、机场、公园、商场等场所的经营者和管理者，为开展慈善活动提供场所和其他便利条件"⟩
theorem rule_df51939f6279_30 (e : Evidence) (cs : List Claim) :
    review check_df51939f6279_30 e cs = .matchesText ↔ applies check_df51939f6279_30 e cs :=
  matches_iff check_df51939f6279_30 e cs
example : tests check_df51939f6279_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01d2d7a3636a9
原文节选
第三十二条（节选）　鼓励慈善行业组织联合社会力量依法设立行业性慈善奖励，开展慈善奖励活动，推动慈善事业发展。
政策表述与事项
-/
def check_df51939f6279_32 : Rule := ⟨"", [.encourage], .none, "慈善行业组织联合社会力量依法设立行业性慈善奖励，开展慈善奖励活动，推动慈善事业发展"⟩
theorem rule_df51939f6279_32 (e : Evidence) (cs : List Claim) :
    review check_df51939f6279_32 e cs = .matchesText ↔ applies check_df51939f6279_32 e cs :=
  matches_iff check_df51939f6279_32 e cs
example : tests check_df51939f6279_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文节选
第五十一条（节选）　鼓励企业采用新材料、新工艺、新技术，改造和提升传统产业，减少资源消耗和污染物排放，开展废弃物处理与资源综合利用。
政策表述与事项
-/
def check_825220ef7a38_51 : Rule := ⟨"", [.encourage], .none, "企业采用新材料、新工艺、新技术，改造和提升传统产业，减少资源消耗和污染物排放，开展废弃物处理与资源综合利用"⟩
theorem rule_825220ef7a38_51 (e : Evidence) (cs : List Claim) :
    review check_825220ef7a38_51 e cs = .matchesText ↔ applies check_825220ef7a38_51 e cs :=
  matches_iff check_825220ef7a38_51 e cs
example : tests check_825220ef7a38_51 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省抚仙湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1380dc5450a11
原文节选
第五十九条（节选）　鼓励社会力量以签订合作保护协议、设置生态管护、生态监测岗位等方式，保护抚仙湖流域自然资源，参与社区治理和乡村振兴，探索公益治理、社区治理、共同治理等保护方式。
政策表述与事项
-/
def check_825220ef7a38_59 : Rule := ⟨"", [.encourage], .none, "社会力量以签订合作保护协议、设置生态管护、生态监测岗位等方式，保护抚仙湖流域自然资源，参与社区治理和乡村振兴，探索公益治理、社区治理、共同治理等保护方式"⟩
theorem rule_825220ef7a38_59 (e : Evidence) (cs : List Claim) :
    review check_825220ef7a38_59 e cs = .matchesText ↔ applies check_825220ef7a38_59 e cs :=
  matches_iff check_825220ef7a38_59 e cs
example : tests check_825220ef7a38_59 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019294044d8b3567
原文节选
第三十二条（节选）　鼓励旅游经营者建立完善旅游电子商务平台，通过网络开展旅游信息发布、查询、预订等服务。
政策表述与事项
-/
def check_2b4b74dd4243_32 : Rule := ⟨"", [.encourage], .none, "旅游经营者建立完善旅游电子商务平台，通过网络开展旅游信息发布、查询、预订等服务"⟩
theorem rule_2b4b74dd4243_32 (e : Evidence) (cs : List Claim) :
    review check_2b4b74dd4243_32 e cs = .matchesText ↔ applies check_2b4b74dd4243_32 e cs :=
  matches_iff check_2b4b74dd4243_32 e cs
example : tests check_2b4b74dd4243_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文节选
第六十一条（节选）　鼓励社会力量以签订合作保护协议、设置生态管护、生态监测岗位等方式，保护星云湖流域自然资源，参与社区治理和乡村振兴，探索公益治理、社区治理、共同治理等保护方式。
政策表述与事项
-/
def check_ca9129c41251_61 : Rule := ⟨"", [.encourage], .none, "社会力量以签订合作保护协议、设置生态管护、生态监测岗位等方式，保护星云湖流域自然资源，参与社区治理和乡村振兴，探索公益治理、社区治理、共同治理等保护方式"⟩
theorem rule_ca9129c41251_61 (e : Evidence) (cs : List Claim) :
    review check_ca9129c41251_61 e cs = .matchesText ↔ applies check_ca9129c41251_61 e cs :=
  matches_iff check_ca9129c41251_61 e cs
example : tests check_ca9129c41251_61 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省昭通大山包黑颈鹤国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1345649ec786f
原文节选
第十五条（节选）　鼓励国内外的自然人、法人和其他组织参与保护区的建设和科学研究，加强保护区建设和管理的国际、国内交流与合作。
政策表述与事项
-/
def check_073a43434952_15 : Rule := ⟨"", [.encourage], .none, "国内外的自然人、法人和其他组织参与保护区的建设和科学研究，加强保护区建设和管理的国际、国内交流与合作"⟩
theorem rule_073a43434952_15 (e : Evidence) (cs : List Claim) :
    review check_073a43434952_15 e cs = .matchesText ↔ applies check_073a43434952_15 e cs :=
  matches_iff check_073a43434952_15 e cs
example : tests check_073a43434952_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文节选
第十七条（节选）　鼓励利用屋顶、露台、墙壁等进行绿化，推广应用节水、节地、节材等新技术。
政策表述与事项
-/
def check_9374027db797_17 : Rule := ⟨"", [.encourage], .none, "利用屋顶、露台、墙壁等进行绿化，推广应用节水、节地、节材等新技术"⟩
theorem rule_9374027db797_17 (e : Evidence) (cs : List Claim) :
    review check_9374027db797_17 e cs = .matchesText ↔ applies check_9374027db797_17 e cs :=
  matches_iff check_9374027db797_17 e cs
example : tests check_9374027db797_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省曲靖城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ec6037e41
原文节选
第十三条（节选）　鼓励国内外企业、个人及其他组织投资建设、经营城市市政公用设施，其合法权益受法律保护。
政策表述与事项
-/
def check_1b5e79f708cb_13 : Rule := ⟨"", [.encourage], .none, "国内外企业、个人及其他组织投资建设、经营城市市政公用设施，其合法权益受法律保护"⟩
theorem rule_1b5e79f708cb_13 (e : Evidence) (cs : List Claim) :
    review check_1b5e79f708cb_13 e cs = .matchesText ↔ applies check_1b5e79f708cb_13 e cs :=
  matches_iff check_1b5e79f708cb_13 e cs
example : tests check_1b5e79f708cb_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文节选
第三十五条（节选）　支持污水处理厂扩容提标改造和深度处理，提高再生水利用率；
政策表述与事项
-/
def check_3987c82b6028_35 : Rule := ⟨"", [.support], .none, "污水处理厂扩容提标改造和深度处理，提高再生水利用率"⟩
theorem rule_3987c82b6028_35 (e : Evidence) (cs : List Claim) :
    review check_3987c82b6028_35 e cs = .matchesText ↔ applies check_3987c82b6028_35 e cs :=
  matches_iff check_3987c82b6028_35 e cs
example : tests check_3987c82b6028_35 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文节选
第五十三条（节选）　鼓励企业采用新材料、新工艺、新技术，改造和提升传统产业，减少资源消耗和污染物排放，开展废弃物处理与资源综合利用。
政策表述与事项
-/
def check_3987c82b6028_53 : Rule := ⟨"", [.encourage], .none, "企业采用新材料、新工艺、新技术，改造和提升传统产业，减少资源消耗和污染物排放，开展废弃物处理与资源综合利用"⟩
theorem rule_3987c82b6028_53 (e : Evidence) (cs : List Claim) :
    review check_3987c82b6028_53 e cs = .matchesText ↔ applies check_3987c82b6028_53 e cs :=
  matches_iff check_3987c82b6028_53 e cs
example : tests check_3987c82b6028_53 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省杞麓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13457a065787d
原文节选
第五十九条（节选）　鼓励社会力量以签订合作保护协议、设置生态管护、生态监测岗位等方式，保护杞麓湖流域自然资源，参与社区治理和乡村振兴，探索公益治理、社区治理、共同治理等保护方式。
政策表述与事项
-/
def check_3987c82b6028_59 : Rule := ⟨"", [.encourage], .none, "社会力量以签订合作保护协议、设置生态管护、生态监测岗位等方式，保护杞麓湖流域自然资源，参与社区治理和乡村振兴，探索公益治理、社区治理、共同治理等保护方式"⟩
theorem rule_3987c82b6028_59 (e : Evidence) (cs : List Claim) :
    review check_3987c82b6028_59 e cs = .matchesText ↔ applies check_3987c82b6028_59 e cs :=
  matches_iff check_3987c82b6028_59 e cs
example : tests check_3987c82b6028_59 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省林地管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c610a506df
原文节选
第七条（节选）　鼓励公民、法人或者其他组织以承包、合资、合作、租赁等方式开发、利用林地，进行中低产林地改造，保护生态环境，促进林产业发展。
政策表述与事项
-/
def check_728fa0ad8392_7 : Rule := ⟨"", [.encourage], .none, "公民、法人或者其他组织以承包、合资、合作、租赁等方式开发、利用林地，进行中低产林地改造，保护生态环境，促进林产业发展"⟩
theorem rule_728fa0ad8392_7 (e : Evidence) (cs : List Claim) :
    review check_728fa0ad8392_7 e cs = .matchesText ↔ applies check_728fa0ad8392_7 e cs :=
  matches_iff check_728fa0ad8392_7 e cs
example : tests check_728fa0ad8392_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省林木种子条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6151206e4
原文节选
第十二条（节选）　县级以上人民政府鼓励选育林木品种，推广和使用林木良种，扶持专业化良种繁育基地建设。
政策表述与事项
-/
def check_b940776861cd_12 : Rule := ⟨"县级以上人民政府", [.encourage], .none, "选育林木品种，推广和使用林木良种，扶持专业化良种繁育基地建设"⟩
theorem rule_b940776861cd_12 (e : Evidence) (cs : List Claim) :
    review check_b940776861cd_12 e cs = .matchesText ↔ applies check_b940776861cd_12 e cs :=
  matches_iff check_b940776861cd_12 e cs
example : tests check_b940776861cd_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d67146f8c7f9c
原文节选
第四十条（节选）　鼓励和支持档案馆、其他档案保管单位申报档案文献遗产，做好档案文献遗产保护，促进文化传承与发展。
政策表述与事项
-/
def check_771023c484ae_40 : Rule := ⟨"", [.encourage, .support], .none, "档案馆、其他档案保管单位申报档案文献遗产，做好档案文献遗产保护，促进文化传承与发展"⟩
theorem rule_771023c484ae_40 (e : Evidence) (cs : List Claim) :
    review check_771023c484ae_40 e cs = .matchesText ↔ applies check_771023c484ae_40 e cs :=
  matches_iff check_771023c484ae_40 e cs
example : tests check_771023c484ae_40 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d67146f8c7f9c
原文节选
第四十一条（节选）　鼓励和支持档案馆、其他档案保管单位加强与文化和旅游等单位的协同合作，推进档案与文旅等产业融合发展，发挥档案资源在经济社会发展中的重要作用。
政策表述与事项
-/
def check_771023c484ae_41 : Rule := ⟨"", [.encourage, .support], .none, "档案馆、其他档案保管单位加强与文化和旅游等单位的协同合作，推进档案与文旅等产业融合发展，发挥档案资源在经济社会发展中的重要作用"⟩
theorem rule_771023c484ae_41 (e : Evidence) (cs : List Claim) :
    review check_771023c484ae_41 e cs = .matchesText ↔ applies check_771023c484ae_41 e cs :=
  matches_iff check_771023c484ae_41 e cs
example : tests check_771023c484ae_41 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d67146f8c7f9c
原文节选
第四十七条（节选）　鼓励和支持档案馆和机关、团体、企业事业单位以及其他组织推进传统载体档案数字化，保证档案数字化成果的质量和安全。
政策表述与事项
-/
def check_771023c484ae_47 : Rule := ⟨"", [.encourage, .support], .none, "档案馆和机关、团体、企业事业单位以及其他组织推进传统载体档案数字化，保证档案数字化成果的质量和安全"⟩
theorem rule_771023c484ae_47 (e : Evidence) (cs : List Claim) :
    review check_771023c484ae_47 e cs = .matchesText ↔ applies check_771023c484ae_47 e cs :=
  matches_iff check_771023c484ae_47 e cs
example : tests check_771023c484ae_47 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b346f93e0c19
原文节选
第四条（节选）　各级人民政府鼓励林业科学研究，推广林业先进技术，提高林业科学技术水平，对在植树造林、森林保护、森林管理、林业科研以及林业法制宣传等工作中成绩显著的单位和个人，给予表彰和奖励。
政策表述与事项
-/
def check_92400f06f3dc_4 : Rule := ⟨"各级人民政府", [.encourage], .none, "林业科学研究，推广林业先进技术，提高林业科学技术水平，对在植树造林、森林保护、森林管理、林业科研以及林业法制宣传等工作中成绩显著的单位和个人，给予表彰和奖励"⟩
theorem rule_92400f06f3dc_4 (e : Evidence) (cs : List Claim) :
    review check_92400f06f3dc_4 e cs = .matchesText ↔ applies check_92400f06f3dc_4 e cs :=
  matches_iff check_92400f06f3dc_4 e cs
example : tests check_92400f06f3dc_4 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5aaf0858334c
原文节选
第九条（节选）　鼓励公民、法人和其他组织参与气候资源保护和开发利用工作，合理利用气候资源，保护生态环境。
政策表述与事项
-/
def check_4ee527aa9bcb_9 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织参与气候资源保护和开发利用工作，合理利用气候资源，保护生态环境"⟩
theorem rule_4ee527aa9bcb_9 (e : Evidence) (cs : List Claim) :
    review check_4ee527aa9bcb_9 e cs = .matchesText ↔ applies check_4ee527aa9bcb_9 e cs :=
  matches_iff check_4ee527aa9bcb_9 e cs
example : tests check_4ee527aa9bcb_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第六十三条（节选）　鼓励企业采用新材料、新工艺、新技术，改造和提升传统产业，减少资源消耗和污染物排放，开展废弃物处理与资源综合利用。
政策表述与事项
-/
def check_d6c95ee6fdca_63 : Rule := ⟨"", [.encourage], .none, "企业采用新材料、新工艺、新技术，改造和提升传统产业，减少资源消耗和污染物排放，开展废弃物处理与资源综合利用"⟩
theorem rule_d6c95ee6fdca_63 (e : Evidence) (cs : List Claim) :
    review check_d6c95ee6fdca_63 e cs = .matchesText ↔ applies check_d6c95ee6fdca_63 e cs :=
  matches_iff check_d6c95ee6fdca_63 e cs
example : tests check_d6c95ee6fdca_63 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第六十八条（节选）　支持和鼓励社会资本参与滇池保护，建立健全社会资金参与的多元化投融资机制，拓宽资金来源渠道。
政策表述与事项
-/
def check_d6c95ee6fdca_68 : Rule := ⟨"", [.support, .encourage], .none, "社会资本参与滇池保护，建立健全社会资金参与的多元化投融资机制，拓宽资金来源渠道"⟩
theorem rule_d6c95ee6fdca_68 (e : Evidence) (cs : List Claim) :
    review check_d6c95ee6fdca_68 e cs = .matchesText ↔ applies check_d6c95ee6fdca_68 e cs :=
  matches_iff check_d6c95ee6fdca_68 e cs
example : tests check_d6c95ee6fdca_68 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第七十二条（节选）　鼓励社会力量以签订合作保护协议、设置生态管护、生态监测岗位等方式，保护滇池流域自然资源，参与社区治理和乡村振兴，探索公益治理、社区治理、共同治理等保护方式。
政策表述与事项
-/
def check_d6c95ee6fdca_72 : Rule := ⟨"", [.encourage], .none, "社会力量以签订合作保护协议、设置生态管护、生态监测岗位等方式，保护滇池流域自然资源，参与社区治理和乡村振兴，探索公益治理、社区治理、共同治理等保护方式"⟩
theorem rule_d6c95ee6fdca_72 (e : Evidence) (cs : List Claim) :
    review check_d6c95ee6fdca_72 e cs = .matchesText ↔ applies check_d6c95ee6fdca_72 e cs :=
  matches_iff check_d6c95ee6fdca_72 e cs
example : tests check_d6c95ee6fdca_72 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904c98c72458f
原文节选
第八条（节选）　鼓励、支持燃气科学技术研究，推广使用安全、节能、高效、环保和智能化的燃气新技术、新工艺、新材料、新产品，提高燃气经营服务和管理的信息化水平。
政策表述与事项
-/
def check_945afbc0a546_8 : Rule := ⟨"", [.encourage, .support], .none, "燃气科学技术研究，推广使用安全、节能、高效、环保和智能化的燃气新技术、新工艺、新材料、新产品，提高燃气经营服务和管理的信息化水平"⟩
theorem rule_945afbc0a546_8 (e : Evidence) (cs : List Claim) :
    review check_945afbc0a546_8 e cs = .matchesText ↔ applies check_945afbc0a546_8 e cs :=
  matches_iff check_945afbc0a546_8 e cs
example : tests check_945afbc0a546_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d793751382dd7
原文节选
第二十八条（节选）　鼓励当事人就矛盾纠纷先行协商，自愿、公平达成和解协议。
政策表述与事项
-/
def check_107e7062defb_28 : Rule := ⟨"", [.encourage], .none, "当事人就矛盾纠纷先行协商，自愿、公平达成和解协议"⟩
theorem rule_107e7062defb_28 (e : Evidence) (cs : List Claim) :
    review check_107e7062defb_28 e cs = .matchesText ↔ applies check_107e7062defb_28 e cs :=
  matches_iff check_107e7062defb_28 e cs
example : tests check_107e7062defb_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d793751382dd7
原文节选
第四十六条（节选）　支持矛盾纠纷化解主体通过在线咨询、在线协商、在线调解、在线确认等方式，逐步实现网上化解矛盾纠纷。
政策表述与事项
-/
def check_107e7062defb_46 : Rule := ⟨"", [.support], .none, "矛盾纠纷化解主体通过在线咨询、在线协商、在线调解、在线确认等方式，逐步实现网上化解矛盾纠纷"⟩
theorem rule_107e7062defb_46 (e : Evidence) (cs : List Claim) :
    review check_107e7062defb_46 e cs = .matchesText ↔ applies check_107e7062defb_46 e cs :=
  matches_iff check_107e7062defb_46 e cs
example : tests check_107e7062defb_46 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560fcfe513fe4
原文节选
第七条（节选）　鼓励和支持社会各方参与社会信用建设，提高守法履约意识，弘扬诚信文化，积极参与诚信教育和信用监督活动，共同提升全社会信用水平。
政策表述与事项
-/
def check_646339c1cae0_7 : Rule := ⟨"", [.encourage, .support], .none, "社会各方参与社会信用建设，提高守法履约意识，弘扬诚信文化，积极参与诚信教育和信用监督活动，共同提升全社会信用水平"⟩
theorem rule_646339c1cae0_7 (e : Evidence) (cs : List Claim) :
    review check_646339c1cae0_7 e cs = .matchesText ↔ applies check_646339c1cae0_7 e cs :=
  matches_iff check_646339c1cae0_7 e cs
example : tests check_646339c1cae0_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560fcfe513fe4
原文节选
第五十三条（节选）　支持信用服务机构、高校及科研院所等第三方机构开展政务诚信评价，并及时公布结果。
政策表述与事项
-/
def check_646339c1cae0_53 : Rule := ⟨"", [.support], .none, "信用服务机构、高校及科研院所等第三方机构开展政务诚信评价，并及时公布结果"⟩
theorem rule_646339c1cae0_53 (e : Evidence) (cs : List Claim) :
    review check_646339c1cae0_53 e cs = .matchesText ↔ applies check_646339c1cae0_53 e cs :=
  matches_iff check_646339c1cae0_53 e cs
example : tests check_646339c1cae0_53 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da04e218eb
原文节选
第六条（节选）　鼓励境内外的社会组织、个人依法兴办科普事业，捐助科普专项资金、实物，设立科普基金，资助发展科普事业。
政策表述与事项
-/
def check_38bcbcf0f3e8_6 : Rule := ⟨"", [.encourage], .none, "境内外的社会组织、个人依法兴办科普事业，捐助科普专项资金、实物，设立科普基金，资助发展科普事业"⟩
theorem rule_38bcbcf0f3e8_6 (e : Evidence) (cs : List Claim) :
    review check_38bcbcf0f3e8_6 e cs = .matchesText ↔ applies check_38bcbcf0f3e8_6 e cs :=
  matches_iff check_38bcbcf0f3e8_6 e cs
example : tests check_38bcbcf0f3e8_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940a9bd435b0
原文节选
第十七条（节选）　鼓励利用社会资金建立科技型中小企业信用担保机构和专业科学技术担保机构，建立担保机构的资本金补充和多层次风险分担机制。
政策表述与事项
-/
def check_44be6c3b5df0_17 : Rule := ⟨"", [.encourage], .none, "利用社会资金建立科技型中小企业信用担保机构和专业科学技术担保机构，建立担保机构的资本金补充和多层次风险分担机制"⟩
theorem rule_44be6c3b5df0_17 (e : Evidence) (cs : List Claim) :
    review check_44be6c3b5df0_17 e cs = .matchesText ↔ applies check_44be6c3b5df0_17 e cs :=
  matches_iff check_44be6c3b5df0_17 e cs
example : tests check_44be6c3b5df0_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940a9bd435b0
原文节选
第二十七条（节选）　鼓励高等学校、科研院所选派科学技术人员到基层和企业挂职、领办或者创办科技型企业，开展科学技术研究和开发活动。
政策表述与事项
-/
def check_44be6c3b5df0_27 : Rule := ⟨"", [.encourage], .none, "高等学校、科研院所选派科学技术人员到基层和企业挂职、领办或者创办科技型企业，开展科学技术研究和开发活动"⟩
theorem rule_44be6c3b5df0_27 (e : Evidence) (cs : List Claim) :
    review check_44be6c3b5df0_27 e cs = .matchesText ↔ applies check_44be6c3b5df0_27 e cs :=
  matches_iff check_44be6c3b5df0_27 e cs
example : tests check_44be6c3b5df0_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940a9bd435b0
原文节选
第三十六条（节选）　鼓励金融机构增加科学技术项目贷款授信额度，并在利率上给予优惠。
政策表述与事项
-/
def check_44be6c3b5df0_36 : Rule := ⟨"", [.encourage], .none, "金融机构增加科学技术项目贷款授信额度，并在利率上给予优惠"⟩
theorem rule_44be6c3b5df0_36 (e : Evidence) (cs : List Claim) :
    review check_44be6c3b5df0_36 e cs = .matchesText ↔ applies check_44be6c3b5df0_36 e cs :=
  matches_iff check_44be6c3b5df0_36 e cs
example : tests check_44be6c3b5df0_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省程海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13459d1d47fae
原文节选
第五十二条（节选）　鼓励企业采用新材料、新工艺、新技术，改造和提升传统产业，减少资源消耗和污染物排放，开展废弃物处理和资源综合利用。
政策表述与事项
-/
def check_aa0082819e1f_52 : Rule := ⟨"", [.encourage], .none, "企业采用新材料、新工艺、新技术，改造和提升传统产业，减少资源消耗和污染物排放，开展废弃物处理和资源综合利用"⟩
theorem rule_aa0082819e1f_52 (e : Evidence) (cs : List Claim) :
    review check_aa0082819e1f_52 e cs = .matchesText ↔ applies check_aa0082819e1f_52 e cs :=
  matches_iff check_aa0082819e1f_52 e cs
example : tests check_aa0082819e1f_52 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e9dfe7e18
原文节选
第八条（节选）　鼓励企业、事业组织，社会团体，其他社会组织及公民个人按照国家有关规定举办职业学校、职业培训机构。
政策表述与事项
-/
def check_89cfef37425b_8 : Rule := ⟨"", [.encourage], .none, "企业、事业组织，社会团体，其他社会组织及公民个人按照国家有关规定举办职业学校、职业培训机构"⟩
theorem rule_89cfef37425b_8 (e : Evidence) (cs : List Claim) :
    review check_89cfef37425b_8 e cs = .matchesText ↔ applies check_89cfef37425b_8 e cs :=
  matches_iff check_89cfef37425b_8 e cs
example : tests check_89cfef37425b_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省花卉产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9072b2858
原文节选
第二十二条（节选）　鼓励花卉企业通过联合、兼并、重组、股份制改造等方式增强企业综合实力，带动专业合作组织和农民实现规模化生产、集约化经营，创建名优花卉品牌。
政策表述与事项
-/
def check_a9c82b6ba4c4_22 : Rule := ⟨"", [.encourage], .none, "花卉企业通过联合、兼并、重组、股份制改造等方式增强企业综合实力，带动专业合作组织和农民实现规模化生产、集约化经营，创建名优花卉品牌"⟩
theorem rule_a9c82b6ba4c4_22 (e : Evidence) (cs : List Claim) :
    review check_a9c82b6ba4c4_22 e cs = .matchesText ↔ applies check_a9c82b6ba4c4_22 e cs :=
  matches_iff check_a9c82b6ba4c4_22 e cs
example : tests check_a9c82b6ba4c4_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929407d9783a5d
原文节选
第四十一条（节选）　各级人民政府鼓励、支持有关单位和社会团体建立地震灾害救援志愿者队伍，组织开展地震应急救援知识培训和演练，参与应急救援、抗震救灾活动。
政策表述与事项
-/
def check_d4cbab675a47_41 : Rule := ⟨"各级人民政府", [.encourage, .support], .none, "有关单位和社会团体建立地震灾害救援志愿者队伍，组织开展地震应急救援知识培训和演练，参与应急救援、抗震救灾活动"⟩
theorem rule_d4cbab675a47_41 (e : Evidence) (cs : List Claim) :
    review check_d4cbab675a47_41 e cs = .matchesText ↔ applies check_d4cbab675a47_41 e cs :=
  matches_iff check_d4cbab675a47_41 e cs
example : tests check_d4cbab675a47_41 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文节选
第六十二条（节选）　鼓励社会力量以签订合作保护协议、设置生态管护、生态监测岗位等方式，保护阳宗海流域自然资源，参与社区治理和乡村振兴，探索公益治理、社区治理、共同治理等保护方式。
政策表述与事项
-/
def check_a6c1c93fcfac_62 : Rule := ⟨"", [.encourage], .none, "社会力量以签订合作保护协议、设置生态管护、生态监测岗位等方式，保护阳宗海流域自然资源，参与社区治理和乡村振兴，探索公益治理、社区治理、共同治理等保护方式"⟩
theorem rule_a6c1c93fcfac_62 (e : Evidence) (cs : List Claim) :
    review check_a6c1c93fcfac_62 e cs = .matchesText ↔ applies check_a6c1c93fcfac_62 e cs :=
  matches_iff check_a6c1c93fcfac_62 e cs
example : tests check_a6c1c93fcfac_62 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df95441e74
原文节选
第三十四条（节选）　鼓励公民、法人和其他组织依法设立专题博物馆，开设传习馆（传习所），进行非物质文化遗产项目传承、展示活动。
政策表述与事项
-/
def check_f5ea3bef7e3b_34 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织依法设立专题博物馆，开设传习馆（传习所），进行非物质文化遗产项目传承、展示活动"⟩
theorem rule_f5ea3bef7e3b_34 (e : Evidence) (cs : List Claim) :
    review check_f5ea3bef7e3b_34 e cs = .matchesText ↔ applies check_f5ea3bef7e3b_34 e cs :=
  matches_iff check_f5ea3bef7e3b_34 e cs
example : tests check_f5ea3bef7e3b_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《云南省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262bd9dc5332d
原文节选
第十一条（节选）　鼓励和支持高等学校、科研机构加强预防未成年人犯罪方面的科学研究，建立健全高等学校与政府有关部门、人民检察院、人民法院、群团组织、行业企业协同培养机制，提高预防未成年人犯罪工作专业人员的工作能力。
政策表述与事项
-/
def check_ad2cf94bfbcd_11 : Rule := ⟨"", [.encourage, .support], .none, "高等学校、科研机构加强预防未成年人犯罪方面的科学研究，建立健全高等学校与政府有关部门、人民检察院、人民法院、群团组织、行业企业协同培养机制，提高预防未成年人犯罪工作专业人员的工作能力"⟩
theorem rule_ad2cf94bfbcd_11 (e : Evidence) (cs : List Claim) :
    review check_ad2cf94bfbcd_11 e cs = .matchesText ↔ applies check_ad2cf94bfbcd_11 e cs :=
  matches_iff check_ad2cf94bfbcd_11 e cs
example : tests check_ad2cf94bfbcd_11 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第二十五条（节选）　支持培育进口贸易促进创新示范区，推动贸易转型升级。
政策表述与事项
-/
def check_9698b9dfea35_25 : Rule := ⟨"", [.support], .none, "培育进口贸易促进创新示范区，推动贸易转型升级"⟩
theorem rule_9698b9dfea35_25 (e : Evidence) (cs : List Claim) :
    review check_9698b9dfea35_25 e cs = .matchesText ↔ applies check_9698b9dfea35_25 e cs :=
  matches_iff check_9698b9dfea35_25 e cs
example : tests check_9698b9dfea35_25 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第二十八条（节选）　支持合肥江淮联运中心和国际航空货运集散中心、芜湖江海联运枢纽和航空货运枢纽港、蚌埠淮河航运枢纽建设，构建内畅外联的现代化综合运输体系。
政策表述与事项
-/
def check_9698b9dfea35_28 : Rule := ⟨"", [.support], .none, "合肥江淮联运中心和国际航空货运集散中心、芜湖江海联运枢纽和航空货运枢纽港、蚌埠淮河航运枢纽建设，构建内畅外联的现代化综合运输体系"⟩
theorem rule_9698b9dfea35_28 (e : Evidence) (cs : List Claim) :
    review check_9698b9dfea35_28 e cs = .matchesText ↔ applies check_9698b9dfea35_28 e cs :=
  matches_iff check_9698b9dfea35_28 e cs
example : tests check_9698b9dfea35_28 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第三十六条（节选）　鼓励在自贸试验区内探索科技创新和实体经济发展深度融合，加快研发产业化，重点培育产业创新能力，强化创新链产业链精准对接。
政策表述与事项
-/
def check_9698b9dfea35_36 : Rule := ⟨"", [.encourage], .none, "在自贸试验区内探索科技创新和实体经济发展深度融合，加快研发产业化，重点培育产业创新能力，强化创新链产业链精准对接"⟩
theorem rule_9698b9dfea35_36 (e : Evidence) (cs : List Claim) :
    review check_9698b9dfea35_36 e cs = .matchesText ↔ applies check_9698b9dfea35_36 e cs :=
  matches_iff check_9698b9dfea35_36 e cs
example : tests check_9698b9dfea35_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第四十一条（节选）　支持符合条件的银行、保险、证券、基金、持牌资产管理机构等各类金融机构入区发展，发挥其组合工具、多种产品等优势，带动信贷、理财、信托等各类金融资本在自贸试验区集聚。
政策表述与资格
-/
def check_9698b9dfea35_41 : Rule := ⟨"", [.support], .qualification "符合条件的", "银行、保险、证券、基金、持牌资产管理机构等各类金融机构入区发展，发挥其组合工具、多种产品等优势，带动信贷、理财、信托等各类金融资本在自贸试验区集聚"⟩
theorem rule_9698b9dfea35_41 (e : Evidence) (cs : List Claim) :
    review check_9698b9dfea35_41 e cs = .matchesText ↔ applies check_9698b9dfea35_41 e cs :=
  matches_iff check_9698b9dfea35_41 e cs
example : tests check_9698b9dfea35_41 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第四十二条（节选）　鼓励自贸试验区内金融机构创新跨境人民币业务模式，推进资本项目收入支付便利化改革，促进跨境投融资汇兑便利化。
政策表述与事项
-/
def check_9698b9dfea35_42 : Rule := ⟨"", [.encourage], .none, "自贸试验区内金融机构创新跨境人民币业务模式，推进资本项目收入支付便利化改革，促进跨境投融资汇兑便利化"⟩
theorem rule_9698b9dfea35_42 (e : Evidence) (cs : List Claim) :
    review check_9698b9dfea35_42 e cs = .matchesText ↔ applies check_9698b9dfea35_42 e cs :=
  matches_iff check_9698b9dfea35_42 e cs
example : tests check_9698b9dfea35_42 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第四十三条（节选）　鼓励融资租赁公司依托自贸试验区发展跨境业务，扩大高端装备进口。
政策表述与事项
-/
def check_9698b9dfea35_43 : Rule := ⟨"", [.encourage], .none, "融资租赁公司依托自贸试验区发展跨境业务，扩大高端装备进口"⟩
theorem rule_9698b9dfea35_43 (e : Evidence) (cs : List Claim) :
    review check_9698b9dfea35_43 e cs = .matchesText ↔ applies check_9698b9dfea35_43 e cs :=
  matches_iff check_9698b9dfea35_43 e cs
example : tests check_9698b9dfea35_43 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第五十条（节选）　鼓励自贸试验区内企业申请国际通行的环境和能源管理体系标准认证，采用先进生产工艺和技术，节约能源，减少污染物和温室气体排放。
政策表述与事项
-/
def check_9698b9dfea35_50 : Rule := ⟨"", [.encourage], .none, "自贸试验区内企业申请国际通行的环境和能源管理体系标准认证，采用先进生产工艺和技术，节约能源，减少污染物和温室气体排放"⟩
theorem rule_9698b9dfea35_50 (e : Evidence) (cs : List Claim) :
    review check_9698b9dfea35_50 e cs = .matchesText ↔ applies check_9698b9dfea35_50 e cs :=
  matches_iff check_9698b9dfea35_50 e cs
example : tests check_9698b9dfea35_50 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第六十一条（节选）　支持自贸试验区依法引进和发展专业化、国际化法律服务机构，优化自贸试验区法律服务行政审批事项，提供高质量涉外法律服务。
政策表述与事项
-/
def check_9698b9dfea35_61 : Rule := ⟨"", [.support], .none, "自贸试验区依法引进和发展专业化、国际化法律服务机构，优化自贸试验区法律服务行政审批事项，提供高质量涉外法律服务"⟩
theorem rule_9698b9dfea35_61 (e : Evidence) (cs : List Claim) :
    review check_9698b9dfea35_61 e cs = .matchesText ↔ applies check_9698b9dfea35_61 e cs :=
  matches_iff check_9698b9dfea35_61 e cs
example : tests check_9698b9dfea35_61 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽创新型省份建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa27bec2d25a9
原文节选
第十七条（节选）　支持企业、高等院校、科研院所和其他社会组织开展或者参与国际标准、国家标准、行业标准、地方标准的制定，推动科技创新成果形成相关技术标准。
政策表述与事项
-/
def check_409956503a72_17 : Rule := ⟨"", [.support], .none, "企业、高等院校、科研院所和其他社会组织开展或者参与国际标准、国家标准、行业标准、地方标准的制定，推动科技创新成果形成相关技术标准"⟩
theorem rule_409956503a72_17 (e : Evidence) (cs : List Claim) :
    review check_409956503a72_17 e cs = .matchesText ↔ applies check_409956503a72_17 e cs :=
  matches_iff check_409956503a72_17 e cs
example : tests check_409956503a72_17 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽创新型省份建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa27bec2d25a9
原文节选
第二十九条（节选）　支持高等院校、科研院所设置一定比例的流动岗位，吸引具有创新实践经验的企业家、科技人员兼职。
政策表述与事项
-/
def check_409956503a72_29 : Rule := ⟨"", [.support], .none, "高等院校、科研院所设置一定比例的流动岗位，吸引具有创新实践经验的企业家、科技人员兼职"⟩
theorem rule_409956503a72_29 (e : Evidence) (cs : List Claim) :
    review check_409956503a72_29 e cs = .matchesText ↔ applies check_409956503a72_29 e cs :=
  matches_iff check_409956503a72_29 e cs
example : tests check_409956503a72_29 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de6ba41d31
原文节选
第十六条（节选）　鼓励和支持高等学校、科研院所和企业建立研究开发和转化实施平台，建立专利转移机制，促进专利开发运用。
政策表述与事项
-/
def check_f5980266d9bc_16 : Rule := ⟨"", [.encourage, .support], .none, "高等学校、科研院所和企业建立研究开发和转化实施平台，建立专利转移机制，促进专利开发运用"⟩
theorem rule_f5980266d9bc_16 (e : Evidence) (cs : List Claim) :
    review check_f5980266d9bc_16 e cs = .matchesText ↔ applies check_f5980266d9bc_16 e cs :=
  matches_iff check_f5980266d9bc_16 e cs
example : tests check_f5980266d9bc_16 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017186e4bdb76126
原文节选
第三十一条（节选）　支持运用现代质量控制技术，促进中药产品质量提高。
政策表述与事项
-/
def check_bf5cddcf6d71_31 : Rule := ⟨"", [.support], .none, "运用现代质量控制技术，促进中药产品质量提高"⟩
theorem rule_bf5cddcf6d71_31 (e : Evidence) (cs : List Claim) :
    review check_bf5cddcf6d71_31 e cs = .matchesText ↔ applies check_bf5cddcf6d71_31 e cs :=
  matches_iff check_bf5cddcf6d71_31 e cs
example : tests check_bf5cddcf6d71_31 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff705157c09
原文节选
第十一条（节选）　鼓励有条件的地区建设符合市场需求、功能完善、特色鲜明的人力资源服务产业园，发挥园区集聚产业、拓展服务、孵化企业、培育市场的功能。
政策表述与资格
-/
def check_9979e6132a52_11 : Rule := ⟨"", [.encourage], .qualification "有条件的", "地区建设符合市场需求、功能完善、特色鲜明的人力资源服务产业园，发挥园区集聚产业、拓展服务、孵化企业、培育市场的功能"⟩
theorem rule_9979e6132a52_11 (e : Evidence) (cs : List Claim) :
    review check_9979e6132a52_11 e cs = .matchesText ↔ applies check_9979e6132a52_11 e cs :=
  matches_iff check_9979e6132a52_11 e cs
example : tests check_9979e6132a52_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff705157c09
原文节选
第十四条（节选）　鼓励人力资源服务机构有序承接政府转移的人才引进、人才流动、人才服务等项目，并按照有关规定给予补贴。
政策表述与事项
-/
def check_9979e6132a52_14 : Rule := ⟨"", [.encourage], .none, "人力资源服务机构有序承接政府转移的人才引进、人才流动、人才服务等项目，并按照有关规定给予补贴"⟩
theorem rule_9979e6132a52_14 (e : Evidence) (cs : List Claim) :
    review check_9979e6132a52_14 e cs = .matchesText ↔ applies check_9979e6132a52_14 e cs :=
  matches_iff check_9979e6132a52_14 e cs
example : tests check_9979e6132a52_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff705157c09
原文节选
第十五条（节选）　鼓励、支持人才向艰苦边远地区和基层一线流动，服务乡村振兴战略实施。
政策表述与事项
-/
def check_9979e6132a52_15 : Rule := ⟨"", [.encourage, .support], .none, "人才向艰苦边远地区和基层一线流动，服务乡村振兴战略实施"⟩
theorem rule_9979e6132a52_15 (e : Evidence) (cs : List Claim) :
    review check_9979e6132a52_15 e cs = .matchesText ↔ applies check_9979e6132a52_15 e cs :=
  matches_iff check_9979e6132a52_15 e cs
example : tests check_9979e6132a52_15 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff705157c09
原文节选
第二十一条（节选）　支持长江三角洲区域人力资源信息共享、服务标准统一、机构等级互认、从业人员资格贯通，共建长江三角洲区域人力资源服务产业园合作机制，推动区域人力资源服务协同发展。
政策表述与事项
-/
def check_9979e6132a52_21 : Rule := ⟨"", [.support], .none, "长江三角洲区域人力资源信息共享、服务标准统一、机构等级互认、从业人员资格贯通，共建长江三角洲区域人力资源服务产业园合作机制，推动区域人力资源服务协同发展"⟩
theorem rule_9979e6132a52_21 (e : Evidence) (cs : List Claim) :
    review check_9979e6132a52_21 e cs = .matchesText ↔ applies check_9979e6132a52_21 e cs :=
  matches_iff check_9979e6132a52_21 e cs
example : tests check_9979e6132a52_21 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c51b6a05ee
原文节选
第八条（节选）　鼓励根据自愿原则和具体情况，因时因地采取其他方式调解民间纠纷。
政策表述与事项
-/
def check_d4b4f63cb8ab_8 : Rule := ⟨"", [.encourage], .none, "根据自愿原则和具体情况，因时因地采取其他方式调解民间纠纷"⟩
theorem rule_d4b4f63cb8ab_8 (e : Evidence) (cs : List Claim) :
    review check_d4b4f63cb8ab_8 e cs = .matchesText ↔ applies check_d4b4f63cb8ab_8 e cs :=
  matches_iff check_d4b4f63cb8ab_8 e cs
example : tests check_d4b4f63cb8ab_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省企业技术改造促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d4cd6700045
原文节选
第二十七条（节选）　支持企业通过上市融资、发行债券和中期票据、知识产权质押融资等方式募集资金，扩大企业技术改造直接融资规模。
政策表述与事项
-/
def check_df579f29d354_27 : Rule := ⟨"", [.support], .none, "企业通过上市融资、发行债券和中期票据、知识产权质押融资等方式募集资金，扩大企业技术改造直接融资规模"⟩
theorem rule_df579f29d354_27 (e : Evidence) (cs : List Claim) :
    review check_df579f29d354_27 e cs = .matchesText ↔ applies check_df579f29d354_27 e cs :=
  matches_iff check_df579f29d354_27 e cs
example : tests check_df579f29d354_27 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省企业技术改造促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932d4cd6700045
原文节选
第二十九条（节选）　支持建立工业设计、知识产权、科技成果转化、软件应用、人力资源培训、管理咨询、质量认证、试验检测、融资担保等公共服务平台，为企业技术改造提供便利服务。
政策表述与事项
-/
def check_df579f29d354_29 : Rule := ⟨"", [.support], .none, "建立工业设计、知识产权、科技成果转化、软件应用、人力资源培训、管理咨询、质量认证、试验检测、融资担保等公共服务平台，为企业技术改造提供便利服务"⟩
theorem rule_df579f29d354_29 (e : Evidence) (cs : List Claim) :
    review check_df579f29d354_29 e cs = .matchesText ↔ applies check_df579f29d354_29 e cs :=
  matches_iff check_df579f29d354_29 e cs
example : tests check_df579f29d354_29 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941afee0d77653
原文节选
第五十九条（节选）　支持人民法院加强和改进执行工作，推动完善执行联动机制，强化执行难源头治理制度建设。
政策表述与事项
-/
def check_7582db11e014_59 : Rule := ⟨"", [.support], .none, "人民法院加强和改进执行工作，推动完善执行联动机制，强化执行难源头治理制度建设"⟩
theorem rule_7582db11e014_59 (e : Evidence) (cs : List Claim) :
    review check_7582db11e014_59 e cs = .matchesText ↔ applies check_7582db11e014_59 e cs :=
  matches_iff check_7582db11e014_59 e cs
example : tests check_7582db11e014_59 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966169c98d1985
原文节选
第三十二条（节选）　鼓励合理利用传统建筑开设博物馆、村史馆、传习所、民俗展示馆等场所，开展民俗文化活动，传承优秀传统文化；
政策表述与事项
-/
def check_83b51928d353_32 : Rule := ⟨"", [.encourage], .none, "合理利用传统建筑开设博物馆、村史馆、传习所、民俗展示馆等场所，开展民俗文化活动，传承优秀传统文化"⟩
theorem rule_83b51928d353_32 (e : Evidence) (cs : List Claim) :
    review check_83b51928d353_32 e cs = .matchesText ↔ applies check_83b51928d353_32 e cs :=
  matches_iff check_83b51928d353_32 e cs
example : tests check_83b51928d353_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966169c98d1985
原文节选
第三十六条（节选）　鼓励传统村落合理利用生态环境、历史文化资源，适度有序发展特色农业、田园乡居、休闲度假、生态康养、研学旅行、创新创意等产业，促进产业融合发展。
政策表述与事项
-/
def check_83b51928d353_36 : Rule := ⟨"", [.encourage], .none, "传统村落合理利用生态环境、历史文化资源，适度有序发展特色农业、田园乡居、休闲度假、生态康养、研学旅行、创新创意等产业，促进产业融合发展"⟩
theorem rule_83b51928d353_36 (e : Evidence) (cs : List Claim) :
    review check_83b51928d353_36 e cs = .matchesText ↔ applies check_83b51928d353_36 e cs :=
  matches_iff check_83b51928d353_36 e cs
example : tests check_83b51928d353_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966169c98d1985
原文节选
第三十八条（节选）　鼓励原住村（居）民在原址居住，从事非物质文化遗产传承和利用、当地特色产业的生产经营等相关活动，促进村落原有形态、生活方式的延续传承。
政策表述与事项
-/
def check_83b51928d353_38 : Rule := ⟨"", [.encourage], .none, "原住村（居）民在原址居住，从事非物质文化遗产传承和利用、当地特色产业的生产经营等相关活动，促进村落原有形态、生活方式的延续传承"⟩
theorem rule_83b51928d353_38 (e : Evidence) (cs : List Claim) :
    review check_83b51928d353_38 e cs = .matchesText ↔ applies check_83b51928d353_38 e cs :=
  matches_iff check_83b51928d353_38 e cs
example : tests check_83b51928d353_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966169c98d1985
原文节选
第三十九条（节选）　鼓励传统村落村（居）民以资金、劳务和农村土地（林地）经营权等方式入股，或者以住房出租、入股、合作，参与传统村落的保护和合理利用。
政策表述与事项
-/
def check_83b51928d353_39 : Rule := ⟨"", [.encourage], .none, "传统村落村（居）民以资金、劳务和农村土地（林地）经营权等方式入股，或者以住房出租、入股、合作，参与传统村落的保护和合理利用"⟩
theorem rule_83b51928d353_39 (e : Evidence) (cs : List Claim) :
    review check_83b51928d353_39 e cs = .matchesText ↔ applies check_83b51928d353_39 e cs :=
  matches_iff check_83b51928d353_39 e cs
example : tests check_83b51928d353_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省促进战略性新兴产业集聚发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b4dab6e48
原文节选
第三十七条（节选）　鼓励设立信用担保基金，为战略性新兴产业企业提供信用增进服务，完善考核机制，对其不进行盈利性指标考核，并设置代偿损失容忍度。
政策表述与事项
-/
def check_7e7f5cd456b2_37 : Rule := ⟨"", [.encourage], .none, "设立信用担保基金，为战略性新兴产业企业提供信用增进服务，完善考核机制，对其不进行盈利性指标考核，并设置代偿损失容忍度"⟩
theorem rule_7e7f5cd456b2_37 (e : Evidence) (cs : List Claim) :
    review check_7e7f5cd456b2_37 e cs = .matchesText ↔ applies check_7e7f5cd456b2_37 e cs :=
  matches_iff check_7e7f5cd456b2_37 e cs
example : tests check_7e7f5cd456b2_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省促进战略性新兴产业集聚发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b4dab6e48
原文节选
第四十六条（节选）　鼓励跨国公司在本省设立地区总部和研发中心，建立整合贸易、物流、结算等功能的营运中心。
政策表述与事项
-/
def check_7e7f5cd456b2_46 : Rule := ⟨"", [.encourage], .none, "跨国公司在本省设立地区总部和研发中心，建立整合贸易、物流、结算等功能的营运中心"⟩
theorem rule_7e7f5cd456b2_46 (e : Evidence) (cs : List Claim) :
    review check_7e7f5cd456b2_46 e cs = .matchesText ↔ applies check_7e7f5cd456b2_46 e cs :=
  matches_iff check_7e7f5cd456b2_46 e cs
example : tests check_7e7f5cd456b2_46 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166f0bc7ab7124d
原文节选
第十二条（节选）　鼓励研究开发机构、高等院校采取转让、许可或者作价投资等方式，向企业或者其他组织转移科技成果。
政策表述与事项
-/
def check_b856d81d772a_12 : Rule := ⟨"", [.encourage], .none, "研究开发机构、高等院校采取转让、许可或者作价投资等方式，向企业或者其他组织转移科技成果"⟩
theorem rule_b856d81d772a_12 (e : Evidence) (cs : List Claim) :
    review check_b856d81d772a_12 e cs = .matchesText ↔ applies check_b856d81d772a_12 e cs :=
  matches_iff check_b856d81d772a_12 e cs
example : tests check_b856d81d772a_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166f0bc7ab7124d
原文节选
第二十四条（节选）　鼓励社会力量建设科技成果交易网络平台，为科技成果转移和转化提供专业化服务。
政策表述与事项
-/
def check_b856d81d772a_24 : Rule := ⟨"", [.encourage], .none, "社会力量建设科技成果交易网络平台，为科技成果转移和转化提供专业化服务"⟩
theorem rule_b856d81d772a_24 (e : Evidence) (cs : List Claim) :
    review check_b856d81d772a_24 e cs = .matchesText ↔ applies check_b856d81d772a_24 e cs :=
  matches_iff check_b856d81d772a_24 e cs
example : tests check_b856d81d772a_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf4579ca10f1
原文节选
第十七条（节选）　鼓励利用夏秋茶资源生产工业原料茶、茶浓缩液、茶提取物等，提高茶资源利用率和产品附加值。
政策表述与事项
-/
def check_0bfba7b0e29b_17 : Rule := ⟨"", [.encourage], .none, "利用夏秋茶资源生产工业原料茶、茶浓缩液、茶提取物等，提高茶资源利用率和产品附加值"⟩
theorem rule_0bfba7b0e29b_17 (e : Evidence) (cs : List Claim) :
    review check_0bfba7b0e29b_17 e cs = .matchesText ↔ applies check_0bfba7b0e29b_17 e cs :=
  matches_iff check_0bfba7b0e29b_17 e cs
example : tests check_0bfba7b0e29b_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf4579ca10f1
原文节选
第二十八条（节选）　支持茶叶企业建立现代企业制度，推动股份制改造和上市融资。
政策表述与事项
-/
def check_0bfba7b0e29b_28 : Rule := ⟨"", [.support], .none, "茶叶企业建立现代企业制度，推动股份制改造和上市融资"⟩
theorem rule_0bfba7b0e29b_28 (e : Evidence) (cs : List Claim) :
    review check_0bfba7b0e29b_28 e cs = .matchesText ↔ applies check_0bfba7b0e29b_28 e cs :=
  matches_iff check_0bfba7b0e29b_28 e cs
example : tests check_0bfba7b0e29b_28 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf4579ca10f1
原文节选
第三十三条（节选）　支持茶叶生产经营者建设市场认可、消费忠诚度高的企业品牌、产品品牌，申请认定中华老字号等；
政策表述与事项
-/
def check_0bfba7b0e29b_33 : Rule := ⟨"", [.support], .none, "茶叶生产经营者建设市场认可、消费忠诚度高的企业品牌、产品品牌，申请认定中华老字号等"⟩
theorem rule_0bfba7b0e29b_33 (e : Evidence) (cs : List Claim) :
    review check_0bfba7b0e29b_33 e cs = .matchesText ↔ applies check_0bfba7b0e29b_33 e cs :=
  matches_iff check_0bfba7b0e29b_33 e cs
example : tests check_0bfba7b0e29b_33 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd811b3e36706
原文节选
第十条（节选）　鼓励银行、邮政等单位将政务服务事项接入其自助服务终端等，方便企业和个人就近办理。
政策表述与事项
-/
def check_d681ea955b8e_10 : Rule := ⟨"", [.encourage], .none, "银行、邮政等单位将政务服务事项接入其自助服务终端等，方便企业和个人就近办理"⟩
theorem rule_d681ea955b8e_10 (e : Evidence) (cs : List Claim) :
    review check_d681ea955b8e_10 e cs = .matchesText ↔ applies check_d681ea955b8e_10 e cs :=
  matches_iff check_d681ea955b8e_10 e cs
example : tests check_d681ea955b8e_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163aebf45fd6690
原文节选
第十三条（节选）　支持台湾同胞投资者在本省设立企业总部、研发机构和技术转移平台，入驻创新综合试验区、集中示范园区和各类开发园区等。
政策表述与事项
-/
def check_e4eaec802e44_13 : Rule := ⟨"", [.support], .none, "台湾同胞投资者在本省设立企业总部、研发机构和技术转移平台，入驻创新综合试验区、集中示范园区和各类开发园区等"⟩
theorem rule_e4eaec802e44_13 (e : Evidence) (cs : List Claim) :
    review check_e4eaec802e44_13 e cs = .matchesText ↔ applies check_e4eaec802e44_13 e cs :=
  matches_iff check_e4eaec802e44_13 e cs
example : tests check_e4eaec802e44_13 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163aebf45fd6690
原文节选
第十四条（节选）　鼓励台湾地区的银行、证券、期货、保险等金融机构依法在本省投资，设立金融机构或者参股本省金融机构。
政策表述与事项
-/
def check_e4eaec802e44_14 : Rule := ⟨"", [.encourage], .none, "台湾地区的银行、证券、期货、保险等金融机构依法在本省投资，设立金融机构或者参股本省金融机构"⟩
theorem rule_e4eaec802e44_14 (e : Evidence) (cs : List Claim) :
    review check_e4eaec802e44_14 e cs = .matchesText ↔ applies check_e4eaec802e44_14 e cs :=
  matches_iff check_e4eaec802e44_14 e cs
example : tests check_e4eaec802e44_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163aebf45fd6690
原文节选
第十九条（节选）　鼓励和支持台湾同胞投资企业开展岗位培训，提升职工技能。
政策表述与事项
-/
def check_e4eaec802e44_19 : Rule := ⟨"", [.encourage, .support], .none, "台湾同胞投资企业开展岗位培训，提升职工技能"⟩
theorem rule_e4eaec802e44_19 (e : Evidence) (cs : List Claim) :
    review check_e4eaec802e44_19 e cs = .matchesText ↔ applies check_e4eaec802e44_19 e cs :=
  matches_iff check_e4eaec802e44_19 e cs
example : tests check_e4eaec802e44_19 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf473f0f2b
原文节选
第二十七条（节选）　鼓励和支持信用服务机构依法采集、整合信用信息，为社会提供信用征信、评估评级、信用管理等服务。
政策表述与事项
-/
def check_37bd207a107a_27 : Rule := ⟨"", [.encourage, .support], .none, "信用服务机构依法采集、整合信用信息，为社会提供信用征信、评估评级、信用管理等服务"⟩
theorem rule_37bd207a107a_27 (e : Evidence) (cs : List Claim) :
    review check_37bd207a107a_27 e cs = .matchesText ↔ applies check_37bd207a107a_27 e cs :=
  matches_iff check_37bd207a107a_27 e cs
example : tests check_37bd207a107a_27 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174438b12f501e8
原文节选
第十八条（节选）　支持开展全民阅读、全民普法、全民健身、全民科普和艺术普及等活动，增加公共文化服务总量，提高公共文化服务质量。
政策表述与事项
-/
def check_295adec6670b_18 : Rule := ⟨"", [.support], .none, "开展全民阅读、全民普法、全民健身、全民科普和艺术普及等活动，增加公共文化服务总量，提高公共文化服务质量"⟩
theorem rule_295adec6670b_18 (e : Evidence) (cs : List Claim) :
    review check_295adec6670b_18 e cs = .matchesText ↔ applies check_295adec6670b_18 e cs :=
  matches_iff check_295adec6670b_18 e cs
example : tests check_295adec6670b_18 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174438b12f501e8
原文节选
第二十七条（节选）　支持公共文化设施管理单位采取文化结对、业务辅导、骨干培训、艺术交流等方式，指导基层开展公共文化服务活动。
政策表述与事项
-/
def check_295adec6670b_27 : Rule := ⟨"", [.support], .none, "公共文化设施管理单位采取文化结对、业务辅导、骨干培训、艺术交流等方式，指导基层开展公共文化服务活动"⟩
theorem rule_295adec6670b_27 (e : Evidence) (cs : List Claim) :
    review check_295adec6670b_27 e cs = .matchesText ↔ applies check_295adec6670b_27 e cs :=
  matches_iff check_295adec6670b_27 e cs
example : tests check_295adec6670b_27 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843da824212ea5
原文节选
第二十五条（节选）　支持村民委员会、居民委员会、老年协会等组织利用农村养老服务设施开展养老服务工作，为老年人提供助餐、助医、文体娱乐、康养等服务。
政策表述与事项
-/
def check_11ce53b2c413_25 : Rule := ⟨"", [.support], .none, "村民委员会、居民委员会、老年协会等组织利用农村养老服务设施开展养老服务工作，为老年人提供助餐、助医、文体娱乐、康养等服务"⟩
theorem rule_11ce53b2c413_25 (e : Evidence) (cs : List Claim) :
    review check_11ce53b2c413_25 e cs = .matchesText ↔ applies check_11ce53b2c413_25 e cs :=
  matches_iff check_11ce53b2c413_25 e cs
example : tests check_11ce53b2c413_25 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843da824212ea5
原文节选
第四十七条（节选）　鼓励和支持企业、高等院校和研究机构开展辅助护理、运动康复等智慧养老技术研究，研发智能康复辅助器具、便携式健康监测设备、智能养老监护设备、家庭服务机器人等相关产品；
政策表述与事项
-/
def check_11ce53b2c413_47 : Rule := ⟨"", [.encourage, .support], .none, "企业、高等院校和研究机构开展辅助护理、运动康复等智慧养老技术研究，研发智能康复辅助器具、便携式健康监测设备、智能养老监护设备、家庭服务机器人等相关产品"⟩
theorem rule_11ce53b2c413_47 (e : Evidence) (cs : List Claim) :
    review check_11ce53b2c413_47 e cs = .matchesText ↔ applies check_11ce53b2c413_47 e cs :=
  matches_iff check_11ce53b2c413_47 e cs
example : tests check_11ce53b2c413_47 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06e7ce77ccf
原文节选
第九条（节选）　各级人民政府鼓励单位、个人选育和开发新品种，在资金、信贷等方面给予扶持。
政策表述与事项
-/
def check_13d312b14424_9 : Rule := ⟨"各级人民政府", [.encourage], .none, "单位、个人选育和开发新品种，在资金、信贷等方面给予扶持"⟩
theorem rule_13d312b14424_9 (e : Evidence) (cs : List Claim) :
    review check_13d312b14424_9 e cs = .matchesText ↔ applies check_13d312b14424_9 e cs :=
  matches_iff check_13d312b14424_9 e cs
example : tests check_13d312b14424_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省农村能源建设与管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846541d0574
原文节选
第十条（节选）　鼓励和支持用能单位和城乡居民应用先进适用的农村能源技术和产品，兴建农村能源开发利用工程。
政策表述与事项
-/
def check_4d620c48defe_10 : Rule := ⟨"", [.encourage, .support], .none, "用能单位和城乡居民应用先进适用的农村能源技术和产品，兴建农村能源开发利用工程"⟩
theorem rule_4d620c48defe_10 (e : Evidence) (cs : List Claim) :
    review check_4d620c48defe_10 e cs = .matchesText ↔ applies check_4d620c48defe_10 e cs :=
  matches_iff check_4d620c48defe_10 e cs
example : tests check_4d620c48defe_10 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省城镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbe37b0c2e
原文节选
第三条（节选）　鼓励有条件的地区向农村延伸城镇公共供水管网，发展城乡一体化供水。
政策表述与资格
-/
def check_d8df6690cc69_3 : Rule := ⟨"", [.encourage], .qualification "有条件的", "地区向农村延伸城镇公共供水管网，发展城乡一体化供水"⟩
theorem rule_d8df6690cc69_3 (e : Evidence) (cs : List Claim) :
    review check_d8df6690cc69_3 e cs = .matchesText ↔ applies check_d8df6690cc69_3 e cs :=
  matches_iff check_d8df6690cc69_3 e cs
example : tests check_d8df6690cc69_3 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f52045e21b6
原文节选
第五条（节选）　鼓励境内外组织和个人对基本农田的农业开发建设进行投资，其合法权益受法律保护。
政策表述与事项
-/
def check_65c0a827f5db_5 : Rule := ⟨"", [.encourage], .none, "境内外组织和个人对基本农田的农业开发建设进行投资，其合法权益受法律保护"⟩
theorem rule_65c0a827f5db_5 (e : Evidence) (cs : List Claim) :
    review check_65c0a827f5db_5 e cs = .matchesText ↔ applies check_65c0a827f5db_5 e cs :=
  matches_iff check_65c0a827f5db_5 e cs
example : tests check_65c0a827f5db_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f5128ea21a7
原文节选
第二十七条（节选）　鼓励和引导当事人就化解纠纷先行协商，达成和解。
政策表述与事项
-/
def check_45e59abc919f_27 : Rule := ⟨"", [.encourage, .guide], .none, "当事人就化解纠纷先行协商，达成和解"⟩
theorem rule_45e59abc919f_27 (e : Evidence) (cs : List Claim) :
    review check_45e59abc919f_27 e cs = .matchesText ↔ applies check_45e59abc919f_27 e cs :=
  matches_iff check_45e59abc919f_27 e cs
example : tests check_45e59abc919f_27 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179ca51dfbe0f35
原文节选
第二十五条（节选）　鼓励企业、高等院校、科研机构等组织和个人从事大数据技术研发，开发软硬件产品，利用大数据发展新产业、新业态、新模式，发挥数据资源的经济价值和社会效益。
政策表述与事项
-/
def check_c9e07fee6bf6_25 : Rule := ⟨"", [.encourage], .none, "企业、高等院校、科研机构等组织和个人从事大数据技术研发，开发软硬件产品，利用大数据发展新产业、新业态、新模式，发挥数据资源的经济价值和社会效益"⟩
theorem rule_c9e07fee6bf6_25 (e : Evidence) (cs : List Claim) :
    review check_c9e07fee6bf6_25 e cs = .matchesText ↔ applies check_c9e07fee6bf6_25 e cs :=
  matches_iff check_c9e07fee6bf6_25 e cs
example : tests check_c9e07fee6bf6_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179ca51dfbe0f35
原文节选
第三十五条（节选）　支持大数据中心、云计算中心、超算中心、灾备中心等单位和大数据企业参与电力直接交易，降低用电成本。
政策表述与事项
-/
def check_c9e07fee6bf6_35 : Rule := ⟨"", [.support], .none, "大数据中心、云计算中心、超算中心、灾备中心等单位和大数据企业参与电力直接交易，降低用电成本"⟩
theorem rule_c9e07fee6bf6_35 (e : Evidence) (cs : List Claim) :
    review check_c9e07fee6bf6_35 e cs = .matchesText ↔ applies check_c9e07fee6bf6_35 e cs :=
  matches_iff check_c9e07fee6bf6_35 e cs
example : tests check_c9e07fee6bf6_35 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560913b947dcc
原文节选
第十七条（节选）　鼓励采取政府购买服务等方式，购买、使用相关服务或者产品，为学校开展安全教育、安全演练、预防和转移安全风险等工作提供服务。
政策表述与事项
-/
def check_1e50f183f091_17 : Rule := ⟨"", [.encourage], .none, "采取政府购买服务等方式，购买、使用相关服务或者产品，为学校开展安全教育、安全演练、预防和转移安全风险等工作提供服务"⟩
theorem rule_1e50f183f091_17 (e : Evidence) (cs : List Claim) :
    review check_1e50f183f091_17 e cs = .matchesText ↔ applies check_1e50f183f091_17 e cs :=
  matches_iff check_1e50f183f091_17 e cs
example : tests check_1e50f183f091_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国乡村振兴促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843db34a065650
原文节选
第三十一条（节选）　支持规模养殖场设施设备改造，建设完善畜禽粪污处理利用设施；
政策表述与事项
-/
def check_2a24444358fe_31 : Rule := ⟨"", [.support], .none, "规模养殖场设施设备改造，建设完善畜禽粪污处理利用设施"⟩
theorem rule_2a24444358fe_31 (e : Evidence) (cs : List Claim) :
    review check_2a24444358fe_31 e cs = .matchesText ↔ applies check_2a24444358fe_31 e cs :=
  matches_iff check_2a24444358fe_31 e cs
example : tests check_2a24444358fe_31 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8be793cb08fd
原文节选
第二十八条（节选）　鼓励、支持体育训练科学技术研究、开发和应用，加快体育装备、训练器材和科研仪器等更新迭代，提升科学训练水平，建设智能化科学训练基地。
政策表述与事项
-/
def check_e178674ad6ff_28 : Rule := ⟨"", [.encourage, .support], .none, "体育训练科学技术研究、开发和应用，加快体育装备、训练器材和科研仪器等更新迭代，提升科学训练水平，建设智能化科学训练基地"⟩
theorem rule_e178674ad6ff_28 (e : Evidence) (cs : List Claim) :
    review check_e178674ad6ff_28 e cs = .matchesText ↔ applies check_e178674ad6ff_28 e cs :=
  matches_iff check_e178674ad6ff_28 e cs
example : tests check_e178674ad6ff_28 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8be793cb08fd
原文节选
第三十七条（节选）　鼓励、支持发展山地、水上、冰雪、骑行、自驾、航空等以本省资源禀赋为依托的户外运动项目，推动具有区域特色的体育产业发展。
政策表述与事项
-/
def check_e178674ad6ff_37 : Rule := ⟨"", [.encourage, .support], .none, "发展山地、水上、冰雪、骑行、自驾、航空等以本省资源禀赋为依托的户外运动项目，推动具有区域特色的体育产业发展"⟩
theorem rule_e178674ad6ff_37 (e : Evidence) (cs : List Claim) :
    review check_e178674ad6ff_37 e cs = .matchesText ↔ applies check_e178674ad6ff_37 e cs :=
  matches_iff check_e178674ad6ff_37 e cs
example : tests check_e178674ad6ff_37 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8be793cb08fd
原文节选
第四十一条（节选）　支持有条件的高等院校设置体育产业相关专业，加强体育产业从业人员教育培训，培养体育产业专业人才。
政策表述与资格
-/
def check_e178674ad6ff_41 : Rule := ⟨"", [.support], .qualification "有条件的", "高等院校设置体育产业相关专业，加强体育产业从业人员教育培训，培养体育产业专业人才"⟩
theorem rule_e178674ad6ff_41 (e : Evidence) (cs : List Claim) :
    review check_e178674ad6ff_41 e cs = .matchesText ↔ applies check_e178674ad6ff_41 e cs :=
  matches_iff check_e178674ad6ff_41 e cs
example : tests check_e178674ad6ff_41 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8be793cb08fd
原文节选
第四十六条（节选）　鼓励和支持机关、学校、企业事业单位的体育场地设施，在不影响教学秩序、工作秩序的前提下，向社会开放。
政策表述与事项
-/
def check_e178674ad6ff_46 : Rule := ⟨"", [.encourage, .support], .none, "机关、学校、企业事业单位的体育场地设施，在不影响教学秩序、工作秩序的前提下，向社会开放"⟩
theorem rule_e178674ad6ff_46 (e : Evidence) (cs : List Claim) :
    review check_e178674ad6ff_46 e cs = .matchesText ↔ applies check_e178674ad6ff_46 e cs :=
  matches_iff check_e178674ad6ff_46 e cs
example : tests check_e178674ad6ff_46 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国公共图书馆法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180742c5c0f0bfa
原文节选
第二十六条（节选）　鼓励社会力量在公园、文化园区、景区、街区、都市商圈等场所，建设公共阅读空间，发展新型文化业态，扩大服务覆盖面。
政策表述与事项
-/
def check_497408186716_26 : Rule := ⟨"", [.encourage], .none, "社会力量在公园、文化园区、景区、街区、都市商圈等场所，建设公共阅读空间，发展新型文化业态，扩大服务覆盖面"⟩
theorem rule_497408186716_26 (e : Evidence) (cs : List Claim) :
    review check_497408186716_26 e cs = .matchesText ↔ applies check_497408186716_26 e cs :=
  matches_iff check_497408186716_26 e cs
example : tests check_497408186716_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843db811d82ee2
原文节选
第二十七条（节选）　鼓励和支持基层法律服务机构为农民专业合作社提供法律服务，帮助其依法经营，维护农民专业合作社及其成员的合法权益。
政策表述与事项
-/
def check_df2309c455d7_27 : Rule := ⟨"", [.encourage, .support], .none, "基层法律服务机构为农民专业合作社提供法律服务，帮助其依法经营，维护农民专业合作社及其成员的合法权益"⟩
theorem rule_df2309c455d7_27 (e : Evidence) (cs : List Claim) :
    review check_df2309c455d7_27 e cs = .matchesText ↔ applies check_df2309c455d7_27 e cs :=
  matches_iff check_df2309c455d7_27 e cs
example : tests check_df2309c455d7_27 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01843db811d82ee2
原文节选
第三十条（节选）　鼓励支持农民专业合作社开展绿色食品、有机农产品认证，加强地理标志保护和商标注册，强化品牌营销推介，创建具有地方特色的农产品、民间工艺制品品牌，打造品牌的核心竞争力。
政策表述与事项
-/
def check_df2309c455d7_30 : Rule := ⟨"", [.encourage, .support], .none, "农民专业合作社开展绿色食品、有机农产品认证，加强地理标志保护和商标注册，强化品牌营销推介，创建具有地方特色的农产品、民间工艺制品品牌，打造品牌的核心竞争力"⟩
theorem rule_df2309c455d7_30 (e : Evidence) (cs : List Claim) :
    review check_df2309c455d7_30 e cs = .matchesText ↔ applies check_df2309c455d7_30 e cs :=
  matches_iff check_df2309c455d7_30 e cs
example : tests check_df2309c455d7_30 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831be8c3376d6f
原文节选
第六条（节选）　鼓励、支持有条件的组织和个人参与反家庭暴力工作，开展反家庭暴力宣传、法律咨询和心理辅导等相关活动。
政策表述与资格
-/
def check_d3fa09ece13e_6 : Rule := ⟨"", [.encourage, .support], .qualification "有条件的", "组织和个人参与反家庭暴力工作，开展反家庭暴力宣传、法律咨询和心理辅导等相关活动"⟩
theorem rule_d3fa09ece13e_6 (e : Evidence) (cs : List Claim) :
    review check_d3fa09ece13e_6 e cs = .matchesText ↔ applies check_d3fa09ece13e_6 e cs :=
  matches_iff check_d3fa09ece13e_6 e cs
example : tests check_d3fa09ece13e_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941afea2786506
原文节选
第四十六条（节选）　鼓励和引导减少使用、积极回收塑料袋等一次性塑料制品，推广应用可循环、易回收、可降解的替代产品。
政策表述与事项
-/
def check_0f9032ecef29_46 : Rule := ⟨"", [.encourage, .guide], .none, "减少使用、积极回收塑料袋等一次性塑料制品，推广应用可循环、易回收、可降解的替代产品"⟩
theorem rule_0f9032ecef29_46 (e : Evidence) (cs : List Claim) :
    review check_0f9032ecef29_46 e cs = .matchesText ↔ applies check_0f9032ecef29_46 e cs :=
  matches_iff check_0f9032ecef29_46 e cs
example : tests check_0f9032ecef29_46 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941af46d1c67d3
原文节选
第二十条（节选）　鼓励社会力量捐资助学，设立助学基金、奖学金，帮助家庭经济困难、残疾女学生就学。
政策表述与事项
-/
def check_a8e4bc7c704c_20 : Rule := ⟨"", [.encourage], .none, "社会力量捐资助学，设立助学基金、奖学金，帮助家庭经济困难、残疾女学生就学"⟩
theorem rule_a8e4bc7c704c_20 (e : Evidence) (cs : List Claim) :
    review check_a8e4bc7c704c_20 e cs = .matchesText ↔ applies check_a8e4bc7c704c_20 e cs :=
  matches_iff check_a8e4bc7c704c_20 e cs
example : tests check_a8e4bc7c704c_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127caf9c00b59
原文节选
第十条（节选）　各级人民政府鼓励、支持和引导非公有制经济发展，制定、落实促进中小企业和服务业发展的扶持政策，发展具有地方特色的第三产业和劳动密集型企业，多渠道增加就业岗位。
政策表述与事项
-/
def check_f70dffa541a2_10 : Rule := ⟨"各级人民政府", [.encourage, .support, .guide], .none, "非公有制经济发展，制定、落实促进中小企业和服务业发展的扶持政策，发展具有地方特色的第三产业和劳动密集型企业，多渠道增加就业岗位"⟩
theorem rule_f70dffa541a2_10 (e : Evidence) (cs : List Claim) :
    review check_f70dffa541a2_10 e cs = .matchesText ↔ applies check_f70dffa541a2_10 e cs :=
  matches_iff check_f70dffa541a2_10 e cs
example : tests check_f70dffa541a2_10 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bab75060289
原文节选
第二十五条（节选）　鼓励、支持有能力的慈善组织兴办公益性医院、学校、养老机构、残障康复机构等社会服务场所，并依法给予政策扶持。
政策表述与事项
-/
def check_60c3ae8f77e9_25 : Rule := ⟨"", [.encourage, .support], .none, "有能力的慈善组织兴办公益性医院、学校、养老机构、残障康复机构等社会服务场所，并依法给予政策扶持"⟩
theorem rule_60c3ae8f77e9_25 (e : Evidence) (cs : List Claim) :
    review check_60c3ae8f77e9_25 e cs = .matchesText ↔ applies check_60c3ae8f77e9_25 e cs :=
  matches_iff check_60c3ae8f77e9_25 e cs
example : tests check_60c3ae8f77e9_25 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bab75060289
原文节选
第二十六条（节选）　鼓励会展场所、体育场馆、车站、码头、机场、公园、商场等公共场所，为开展慈善活动提供场所和其他便利条件。
政策表述与事项
-/
def check_60c3ae8f77e9_26 : Rule := ⟨"", [.encourage], .none, "会展场所、体育场馆、车站、码头、机场、公园、商场等公共场所，为开展慈善活动提供场所和其他便利条件"⟩
theorem rule_60c3ae8f77e9_26 (e : Evidence) (cs : List Claim) :
    review check_60c3ae8f77e9_26 e cs = .matchesText ↔ applies check_60c3ae8f77e9_26 e cs :=
  matches_iff check_60c3ae8f77e9_26 e cs
example : tests check_60c3ae8f77e9_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301681bab75060289
原文节选
第二十七条（节选）　鼓励公证机构等法律服务机构、专业评估机构、社会审计机构在为慈善活动提供服务时，给予收费优惠。
政策表述与事项
-/
def check_60c3ae8f77e9_27 : Rule := ⟨"", [.encourage], .none, "公证机构等法律服务机构、专业评估机构、社会审计机构在为慈善活动提供服务时，给予收费优惠"⟩
theorem rule_60c3ae8f77e9_27 (e : Evidence) (cs : List Claim) :
    review check_60c3ae8f77e9_27 e cs = .matchesText ↔ applies check_60c3ae8f77e9_27 e cs :=
  matches_iff check_60c3ae8f77e9_27 e cs
example : tests check_60c3ae8f77e9_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284319cb0292
原文节选
第二十六条（节选）　鼓励和支持社会组织和个人，向依法成立的奖励教师的基金组织捐助资金，或征求学校和教育行政部门意见后，对教师进行奖励。
政策表述与事项
-/
def check_1c27c6e89571_26 : Rule := ⟨"", [.encourage, .support], .none, "社会组织和个人，向依法成立的奖励教师的基金组织捐助资金，或征求学校和教育行政部门意见后，对教师进行奖励"⟩
theorem rule_1c27c6e89571_26 (e : Evidence) (cs : List Claim) :
    review check_1c27c6e89571_26 e cs = .matchesText ↔ applies check_1c27c6e89571_26 e cs :=
  matches_iff check_1c27c6e89571_26 e cs
example : tests check_1c27c6e89571_26 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf5788bc0fa7
原文节选
第三十二条（节选）　鼓励和支持学校利用博物馆、纪念馆、革命旧址、文物保管所、考古遗址公园等，组织开展实地教学、主题教育、研学实践等教育教学活动，推动文物历史价值、文化内涵传承和传播。
政策表述与事项
-/
def check_13b2d9a92c3e_32 : Rule := ⟨"", [.encourage, .support], .none, "学校利用博物馆、纪念馆、革命旧址、文物保管所、考古遗址公园等，组织开展实地教学、主题教育、研学实践等教育教学活动，推动文物历史价值、文化内涵传承和传播"⟩
theorem rule_13b2d9a92c3e_32 (e : Evidence) (cs : List Claim) :
    review check_13b2d9a92c3e_32 e cs = .matchesText ↔ applies check_13b2d9a92c3e_32 e cs :=
  matches_iff check_13b2d9a92c3e_32 e cs
example : tests check_13b2d9a92c3e_32 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf5788bc0fa7
原文节选
第三十四条（节选）　鼓励和支持高等学校、职业学校、科研机构等推进专业学科建设、建立学术交流与合作平台，培养考古、修缮、修复等文物保护专业人才和复合型人才，加强文物保护专业人才队伍建设。
政策表述与事项
-/
def check_13b2d9a92c3e_34 : Rule := ⟨"", [.encourage, .support], .none, "高等学校、职业学校、科研机构等推进专业学科建设、建立学术交流与合作平台，培养考古、修缮、修复等文物保护专业人才和复合型人才，加强文物保护专业人才队伍建设"⟩
theorem rule_13b2d9a92c3e_34 (e : Evidence) (cs : List Claim) :
    review check_13b2d9a92c3e_34 e cs = .matchesText ↔ applies check_13b2d9a92c3e_34 e cs :=
  matches_iff check_13b2d9a92c3e_34 e cs
example : tests check_13b2d9a92c3e_34 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f0d55cf81ef5
原文节选
第十条（节选）　鼓励和支持档案科学研究和技术创新，促进科技成果和物联网、区块链、大数据、云计算、人工智能等信息技术在档案收集、整理、保护、利用、信息化建设等方面的转化和应用，推动档案数智赋能和科技进步。
政策表述与事项
-/
def check_2e0a6486a30a_10 : Rule := ⟨"", [.encourage, .support], .none, "档案科学研究和技术创新，促进科技成果和物联网、区块链、大数据、云计算、人工智能等信息技术在档案收集、整理、保护、利用、信息化建设等方面的转化和应用，推动档案数智赋能和科技进步"⟩
theorem rule_2e0a6486a30a_10 (e : Evidence) (cs : List Claim) :
    review check_2e0a6486a30a_10 e cs = .matchesText ↔ applies check_2e0a6486a30a_10 e cs :=
  matches_iff check_2e0a6486a30a_10 e cs
example : tests check_2e0a6486a30a_10 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f0d55cf81ef5
原文节选
第十一条（节选）　鼓励和支持参与国际档案专业组织和友好交流活动，加强档案领域国际合作。
政策表述与事项
-/
def check_2e0a6486a30a_11 : Rule := ⟨"", [.encourage, .support], .none, "参与国际档案专业组织和友好交流活动，加强档案领域国际合作"⟩
theorem rule_2e0a6486a30a_11 (e : Evidence) (cs : List Claim) :
    review check_2e0a6486a30a_11 e cs = .matchesText ↔ applies check_2e0a6486a30a_11 e cs :=
  matches_iff check_2e0a6486a30a_11 e cs
example : tests check_2e0a6486a30a_11 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f0d55cf81ef5
原文节选
第十二条（节选）　鼓励和支持办公地点相对集中且条件成熟的机关、团体、企业事业单位和其他组织设立联合档案室，集中保管档案。
政策表述与事项
-/
def check_2e0a6486a30a_12 : Rule := ⟨"", [.encourage, .support], .none, "办公地点相对集中且条件成熟的机关、团体、企业事业单位和其他组织设立联合档案室，集中保管档案"⟩
theorem rule_2e0a6486a30a_12 (e : Evidence) (cs : List Claim) :
    review check_2e0a6486a30a_12 e cs = .matchesText ↔ applies check_2e0a6486a30a_12 e cs :=
  matches_iff check_2e0a6486a30a_12 e cs
example : tests check_2e0a6486a30a_12 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f0d55cf81ef5
原文节选
第十五条（节选）　鼓励和支持利用红色档案开展党史学习教育、理想信念教育、爱国主义教育等活动，发挥红色档案固本培元、凝心聚力、铸魂育人、推动发展的作用。
政策表述与事项
-/
def check_2e0a6486a30a_15 : Rule := ⟨"", [.encourage, .support], .none, "利用红色档案开展党史学习教育、理想信念教育、爱国主义教育等活动，发挥红色档案固本培元、凝心聚力、铸魂育人、推动发展的作用"⟩
theorem rule_2e0a6486a30a_15 (e : Evidence) (cs : List Claim) :
    review check_2e0a6486a30a_15 e cs = .matchesText ↔ applies check_2e0a6486a30a_15 e cs :=
  matches_iff check_2e0a6486a30a_15 e cs
example : tests check_2e0a6486a30a_15 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8bd0c4260c8
原文节选
第二十六条（节选）　支持银行业金融机构加强贷款定价管理，科学合理确定贷款利率水平，优化贷款审批程序，提升民营经济组织融资的可获得性和便利度。
政策表述与事项
-/
def check_3156a40e9e32_26 : Rule := ⟨"", [.support], .none, "银行业金融机构加强贷款定价管理，科学合理确定贷款利率水平，优化贷款审批程序，提升民营经济组织融资的可获得性和便利度"⟩
theorem rule_3156a40e9e32_26 (e : Evidence) (cs : List Claim) :
    review check_3156a40e9e32_26 e cs = .matchesText ↔ applies check_3156a40e9e32_26 e cs :=
  matches_iff check_3156a40e9e32_26 e cs
example : tests check_3156a40e9e32_26 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8bd0c4260c8
原文节选
第三十条（节选）　鼓励、支持民营经济组织增加研发投入，提升科技创新能力，参与上海（长三角）国际科技创新中心、合肥综合性国家科学中心建设，在培育发展新质生产力、建设现代化产业体系中积极发挥作用。
政策表述与事项
-/
def check_3156a40e9e32_30 : Rule := ⟨"", [.encourage, .support], .none, "民营经济组织增加研发投入，提升科技创新能力，参与上海（长三角）国际科技创新中心、合肥综合性国家科学中心建设，在培育发展新质生产力、建设现代化产业体系中积极发挥作用"⟩
theorem rule_3156a40e9e32_30 (e : Evidence) (cs : List Claim) :
    review check_3156a40e9e32_30 e cs = .matchesText ↔ applies check_3156a40e9e32_30 e cs :=
  matches_iff check_3156a40e9e32_30 e cs
example : tests check_3156a40e9e32_30 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8bd0c4260c8
原文节选
第三十一条（节选）　支持有能力的民营经济组织牵头承担或者参与国家及省重大科技攻关项目，参与省级科技创新攻坚、省重大产业创新等计划。
政策表述与事项
-/
def check_3156a40e9e32_31 : Rule := ⟨"", [.support], .none, "有能力的民营经济组织牵头承担或者参与国家及省重大科技攻关项目，参与省级科技创新攻坚、省重大产业创新等计划"⟩
theorem rule_3156a40e9e32_31 (e : Evidence) (cs : List Claim) :
    review check_3156a40e9e32_31 e cs = .matchesText ↔ applies check_3156a40e9e32_31 e cs :=
  matches_iff check_3156a40e9e32_31 e cs
example : tests check_3156a40e9e32_31 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1e8bd0c4260c8
原文节选
第三十七条（节选）　鼓励民营经济组织依法参与数据要素市场建设，依法合理使用数据，利用开放的公共数据从事科技研究、咨询服务、产品开发、数据加工等活动，充分发挥数据赋能作用。
政策表述与事项
-/
def check_3156a40e9e32_37 : Rule := ⟨"", [.encourage], .none, "民营经济组织依法参与数据要素市场建设，依法合理使用数据，利用开放的公共数据从事科技研究、咨询服务、产品开发、数据加工等活动，充分发挥数据赋能作用"⟩
theorem rule_3156a40e9e32_37 (e : Evidence) (cs : List Claim) :
    review check_3156a40e9e32_37 e cs = .matchesText ↔ applies check_3156a40e9e32_37 e cs :=
  matches_iff check_3156a40e9e32_37 e cs
example : tests check_3156a40e9e32_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180744e1e8d0d4c
原文节选
第十二条（节选）　鼓励单位和个人利用现有适宜养殖的水域、滩涂、采矿塌陷区、地热资源和工厂余热，发展渔业养殖。
政策表述与事项
-/
def check_8d566647e2ed_12 : Rule := ⟨"", [.encourage], .none, "单位和个人利用现有适宜养殖的水域、滩涂、采矿塌陷区、地热资源和工厂余热，发展渔业养殖"⟩
theorem rule_8d566647e2ed_12 (e : Evidence) (cs : List Claim) :
    review check_8d566647e2ed_12 e cs = .matchesText ↔ applies check_8d566647e2ed_12 e cs :=
  matches_iff check_8d566647e2ed_12 e cs
example : tests check_8d566647e2ed_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国电力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c77fff0b0f0f
原文节选
第十八条（节选）　鼓励电力企业运用网络、信息通信和智能控制技术等，提高电网与发电侧、需求侧交互响应能力，促进电源、电网、负荷、储能协调发展、集成互补的能源互联网建设，推动新型电力系统构建和能源结构绿色转型，提升电网智能化水平。
政策表述与事项
-/
def check_b06286f3bb1d_18 : Rule := ⟨"", [.encourage], .none, "电力企业运用网络、信息通信和智能控制技术等，提高电网与发电侧、需求侧交互响应能力，促进电源、电网、负荷、储能协调发展、集成互补的能源互联网建设，推动新型电力系统构建和能源结构绿色转型，提升电网智能化水平"⟩
theorem rule_b06286f3bb1d_18 (e : Evidence) (cs : List Claim) :
    review check_b06286f3bb1d_18 e cs = .matchesText ↔ applies check_b06286f3bb1d_18 e cs :=
  matches_iff check_b06286f3bb1d_18 e cs
example : tests check_b06286f3bb1d_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国电力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c77fff0b0f0f
原文节选
第二十三条（节选）　鼓励可再生能源发电参与电力市场交易，促进可再生能源生产和消纳。
政策表述与事项
-/
def check_b06286f3bb1d_23 : Rule := ⟨"", [.encourage], .none, "可再生能源发电参与电力市场交易，促进可再生能源生产和消纳"⟩
theorem rule_b06286f3bb1d_23 (e : Evidence) (cs : List Claim) :
    review check_b06286f3bb1d_23 e cs = .matchesText ↔ applies check_b06286f3bb1d_23 e cs :=
  matches_iff check_b06286f3bb1d_23 e cs
example : tests check_b06286f3bb1d_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国电力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c77fff0b0f0f
原文节选
第五十四条（节选）　鼓励工农业生产、建筑、交通运输、居民生活等领域开展电能替代，提高电能占终端能源消费比重。
政策表述与事项
-/
def check_b06286f3bb1d_54 : Rule := ⟨"", [.encourage], .none, "工农业生产、建筑、交通运输、居民生活等领域开展电能替代，提高电能占终端能源消费比重"⟩
theorem rule_b06286f3bb1d_54 (e : Evidence) (cs : List Claim) :
    review check_b06286f3bb1d_54 e cs = .matchesText ↔ applies check_b06286f3bb1d_54 e cs :=
  matches_iff check_b06286f3bb1d_54 e cs
example : tests check_b06286f3bb1d_54 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190818f829b218e
原文节选
第三十六条（节选）　鼓励社会资本参与公办养老机构改组改制，发展社会资本参股或者控股的混合所有制养老机构。
政策表述与事项
-/
def check_c7d8836680aa_36 : Rule := ⟨"", [.encourage], .none, "社会资本参与公办养老机构改组改制，发展社会资本参股或者控股的混合所有制养老机构"⟩
theorem rule_c7d8836680aa_36 (e : Evidence) (cs : List Claim) :
    review check_c7d8836680aa_36 e cs = .matchesText ↔ applies check_c7d8836680aa_36 e cs :=
  matches_iff check_c7d8836680aa_36 e cs
example : tests check_c7d8836680aa_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190818f829b218e
原文节选
第四十二条（节选）　鼓励企业事业单位和社会组织通过整合或者改造企业厂房、商业设施、校舍和其他社会资源，建设养老服务设施，为老年人提供服务。
政策表述与事项
-/
def check_c7d8836680aa_42 : Rule := ⟨"", [.encourage], .none, "企业事业单位和社会组织通过整合或者改造企业厂房、商业设施、校舍和其他社会资源，建设养老服务设施，为老年人提供服务"⟩
theorem rule_c7d8836680aa_42 (e : Evidence) (cs : List Claim) :
    review check_c7d8836680aa_42 e cs = .matchesText ↔ applies check_c7d8836680aa_42 e cs :=
  matches_iff check_c7d8836680aa_42 e cs
example : tests check_c7d8836680aa_42 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01862427b96e1107
原文节选
第二十条（节选）　引导行业、职业学校等按照规定建设地方特色教材、行业适用教材、校本专业教材。
政策表述与事项
-/
def check_43547675e9f6_20 : Rule := ⟨"", [.guide], .none, "行业、职业学校等按照规定建设地方特色教材、行业适用教材、校本专业教材"⟩
theorem rule_43547675e9f6_20 (e : Evidence) (cs : List Claim) :
    review check_43547675e9f6_20 e cs = .matchesText ↔ applies check_43547675e9f6_20 e cs :=
  matches_iff check_43547675e9f6_20 e cs
example : tests check_43547675e9f6_20 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84705291520d
原文节选
第二十三条（节选）　鼓励和支持志愿服务组织和志愿者参加预防未成年人犯罪工作，提供心理干预、法律援助、矫治教育等专业志愿服务。
政策表述与事项
-/
def check_fc1e13203ac4_23 : Rule := ⟨"", [.encourage, .support], .none, "志愿服务组织和志愿者参加预防未成年人犯罪工作，提供心理干预、法律援助、矫治教育等专业志愿服务"⟩
theorem rule_fc1e13203ac4_23 (e : Evidence) (cs : List Claim) :
    review check_fc1e13203ac4_23 e cs = .matchesText ↔ applies check_fc1e13203ac4_23 e cs :=
  matches_iff check_fc1e13203ac4_23 e cs
example : tests check_fc1e13203ac4_23 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84705291520d
原文节选
第二十四条（节选）　鼓励开展预防未成年人犯罪研究，依托大数据等信息技术手段加强分析研判和信息共享，促进研究成果的运用和转化。
政策表述与事项
-/
def check_fc1e13203ac4_24 : Rule := ⟨"", [.encourage], .none, "开展预防未成年人犯罪研究，依托大数据等信息技术手段加强分析研判和信息共享，促进研究成果的运用和转化"⟩
theorem rule_fc1e13203ac4_24 (e : Evidence) (cs : List Claim) :
    review check_fc1e13203ac4_24 e cs = .matchesText ↔ applies check_fc1e13203ac4_24 e cs :=
  matches_iff check_fc1e13203ac4_24 e cs
example : tests check_fc1e13203ac4_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a1790501a06
原文节选
第三十四条（节选）　鼓励师范类高等院校在教育类专业开设家庭教育相关课程，加强家庭教育指导职业技能培养。
政策表述与事项
-/
def check_129b2d25c469_34 : Rule := ⟨"", [.encourage], .none, "师范类高等院校在教育类专业开设家庭教育相关课程，加强家庭教育指导职业技能培养"⟩
theorem rule_129b2d25c469_34 (e : Evidence) (cs : List Claim) :
    review check_129b2d25c469_34 e cs = .matchesText ↔ applies check_129b2d25c469_34 e cs :=
  matches_iff check_129b2d25c469_34 e cs
example : tests check_129b2d25c469_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f0d0d0a71e03
原文节选
第七条（节选）　鼓励和支持行业协会商会、产业联盟等为开发区建设和发展提供信息咨询、人才培训、商务合作等服务，发挥专业指导、平台纽带等作用。
政策表述与事项
-/
def check_f9a55d8ca21e_7 : Rule := ⟨"", [.encourage, .support], .none, "行业协会商会、产业联盟等为开发区建设和发展提供信息咨询、人才培训、商务合作等服务，发挥专业指导、平台纽带等作用"⟩
theorem rule_f9a55d8ca21e_7 (e : Evidence) (cs : List Claim) :
    review check_f9a55d8ca21e_7 e cs = .matchesText ↔ applies check_f9a55d8ca21e_7 e cs :=
  matches_iff check_f9a55d8ca21e_7 e cs
example : tests check_f9a55d8ca21e_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f0d0d0a71e03
原文节选
第三十一条（节选）　支持开发区发展研发设计、工业设计、商务咨询、检验检测、供应链金融、现代物流、人力资源等生产性服务业，推动开发区内先进制造业和现代服务业融合发展，加快培育先进制造业和生产性服务业集群。
政策表述与事项
-/
def check_f9a55d8ca21e_31 : Rule := ⟨"", [.support], .none, "开发区发展研发设计、工业设计、商务咨询、检验检测、供应链金融、现代物流、人力资源等生产性服务业，推动开发区内先进制造业和现代服务业融合发展，加快培育先进制造业和生产性服务业集群"⟩
theorem rule_f9a55d8ca21e_31 (e : Evidence) (cs : List Claim) :
    review check_f9a55d8ca21e_31 e cs = .matchesText ↔ applies check_f9a55d8ca21e_31 e cs :=
  matches_iff check_f9a55d8ca21e_31 e cs
example : tests check_f9a55d8ca21e_31 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省开发区条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f0d0d0a71e03
原文节选
第四十三条（节选）　支持在开发区内设立资产评估、信用评级、环境咨询、科技咨询、知识产权服务、法律咨询服务等中介机构，为经营主体提供服务。
政策表述与事项
-/
def check_f9a55d8ca21e_43 : Rule := ⟨"", [.support], .none, "在开发区内设立资产评估、信用评级、环境咨询、科技咨询、知识产权服务、法律咨询服务等中介机构，为经营主体提供服务"⟩
theorem rule_f9a55d8ca21e_43 (e : Evidence) (cs : List Claim) :
    review check_f9a55d8ca21e_43 e cs = .matchesText ↔ applies check_f9a55d8ca21e_43 e cs :=
  matches_iff check_f9a55d8ca21e_43 e cs
example : tests check_f9a55d8ca21e_43 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f40e9c4640acc
原文节选
第二十五条（节选）　鼓励和支持国家机关、企业事业单位、人民团体、社会组织等成立志愿服务队伍，开展专业志愿服务活动。
政策表述与事项
-/
def check_66b8747fe55b_25 : Rule := ⟨"", [.encourage, .support], .none, "国家机关、企业事业单位、人民团体、社会组织等成立志愿服务队伍，开展专业志愿服务活动"⟩
theorem rule_66b8747fe55b_25 (e : Evidence) (cs : List Claim) :
    review check_66b8747fe55b_25 e cs = .matchesText ↔ applies check_66b8747fe55b_25 e cs :=
  matches_iff check_66b8747fe55b_25 e cs
example : tests check_66b8747fe55b_25 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f40e9c4640acc
原文节选
第三十四条（节选）　鼓励和支持保险公司根据志愿服务特点和发展需要，开发志愿服务相关险种。
政策表述与事项
-/
def check_66b8747fe55b_34 : Rule := ⟨"", [.encourage, .support], .none, "保险公司根据志愿服务特点和发展需要，开发志愿服务相关险种"⟩
theorem rule_66b8747fe55b_34 (e : Evidence) (cs : List Claim) :
    review check_66b8747fe55b_34 e cs = .matchesText ↔ applies check_66b8747fe55b_34 e cs :=
  matches_iff check_66b8747fe55b_34 e cs
example : tests check_66b8747fe55b_34 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b301d7a9e
原文节选
第十二条（节选）　鼓励离休、退休的专业技术人员依法从事技术交易活动，并获得报酬。
政策表述与事项
-/
def check_ddacd40fa304_12 : Rule := ⟨"", [.encourage], .none, "离休、退休的专业技术人员依法从事技术交易活动，并获得报酬"⟩
theorem rule_ddacd40fa304_12 (e : Evidence) (cs : List Claim) :
    review check_ddacd40fa304_12 e cs = .matchesText ↔ applies check_ddacd40fa304_12 e cs :=
  matches_iff check_ddacd40fa304_12 e cs
example : tests check_ddacd40fa304_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843d9fff1e2f81
原文节选
第十四条（节选）　鼓励社会保障卡合作金融机构依托社会保障卡的金融功能，为长三角区域社会保障卡持卡人提供优惠及便利服务。
政策表述与事项
-/
def check_8762c8b02065_14 : Rule := ⟨"", [.encourage], .none, "社会保障卡合作金融机构依托社会保障卡的金融功能，为长三角区域社会保障卡持卡人提供优惠及便利服务"⟩
theorem rule_8762c8b02065_14 (e : Evidence) (cs : List Claim) :
    review check_8762c8b02065_14 e cs = .matchesText ↔ applies check_8762c8b02065_14 e cs :=
  matches_iff check_8762c8b02065_14 e cs
example : tests check_8762c8b02065_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843d9fff1e2f81
原文节选
第十六条（节选）　鼓励长三角区域各地根据本地实际，开展社会保障卡居民服务一卡通服务管理探索创新。
政策表述与事项
-/
def check_8762c8b02065_16 : Rule := ⟨"", [.encourage], .none, "长三角区域各地根据本地实际，开展社会保障卡居民服务一卡通服务管理探索创新"⟩
theorem rule_8762c8b02065_16 (e : Evidence) (cs : List Claim) :
    review check_8762c8b02065_16 e cs = .matchesText ↔ applies check_8762c8b02065_16 e cs :=
  matches_iff check_8762c8b02065_16 e cs
example : tests check_8762c8b02065_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省新就业形态劳动者劳动权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181987864eb01987e3a49802dee
原文节选
第十九条（节选）　鼓励平台企业、平台用工合作企业为不完全符合确立劳动关系情形的新就业形态劳动者参加补充工伤保险，或者购买人身意外险、雇主责任险等商业保险。
政策表述与事项
-/
def check_e09639a590d7_19 : Rule := ⟨"", [.encourage], .none, "平台企业、平台用工合作企业为不完全符合确立劳动关系情形的新就业形态劳动者参加补充工伤保险，或者购买人身意外险、雇主责任险等商业保险"⟩
theorem rule_e09639a590d7_19 (e : Evidence) (cs : List Claim) :
    review check_e09639a590d7_19 e cs = .matchesText ↔ applies check_e09639a590d7_19 e cs :=
  matches_iff check_e09639a590d7_19 e cs
example : tests check_e09639a590d7_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省新能源汽车产业集群发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f4682982112
原文节选
第十一条（节选）　鼓励支持高等院校、科研机构、企业和其他组织，开展与新能源汽车相关的基础研究、应用基础研究、跨学科交叉领域的研究，在动力电池系统、新型底盘架构、智能驾驶体系、车规级芯片等领域开展新能源汽车关键共性技术攻关。
政策表述与事项
-/
def check_935fed87757d_11 : Rule := ⟨"", [.encourage, .support], .none, "高等院校、科研机构、企业和其他组织，开展与新能源汽车相关的基础研究、应用基础研究、跨学科交叉领域的研究，在动力电池系统、新型底盘架构、智能驾驶体系、车规级芯片等领域开展新能源汽车关键共性技术攻关"⟩
theorem rule_935fed87757d_11 (e : Evidence) (cs : List Claim) :
    review check_935fed87757d_11 e cs = .matchesText ↔ applies check_935fed87757d_11 e cs :=
  matches_iff check_935fed87757d_11 e cs
example : tests check_935fed87757d_11 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省新能源汽车产业集群发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f4682982112
原文节选
第十七条（节选）　支持新能源汽车相关检验检测认证机构和标准试验验证平台建设，提升新能源汽车及零部件的检验检测能力，强化检测验证、标准制定、技术培训以及咨询服务等功能。
政策表述与事项
-/
def check_935fed87757d_17 : Rule := ⟨"", [.support], .none, "新能源汽车相关检验检测认证机构和标准试验验证平台建设，提升新能源汽车及零部件的检验检测能力，强化检测验证、标准制定、技术培训以及咨询服务等功能"⟩
theorem rule_935fed87757d_17 (e : Evidence) (cs : List Claim) :
    review check_935fed87757d_17 e cs = .matchesText ↔ applies check_935fed87757d_17 e cs :=
  matches_iff check_935fed87757d_17 e cs
example : tests check_935fed87757d_17 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省新能源汽车产业集群发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f4682982112
原文节选
第二十九条（节选）　支持具备量产条件的智能网联汽车产品，按照国家有关规定，申请准入试点。
政策表述与事项
-/
def check_935fed87757d_29 : Rule := ⟨"", [.support], .none, "具备量产条件的智能网联汽车产品，按照国家有关规定，申请准入试点"⟩
theorem rule_935fed87757d_29 (e : Evidence) (cs : List Claim) :
    review check_935fed87757d_29 e cs = .matchesText ↔ applies check_935fed87757d_29 e cs :=
  matches_iff check_935fed87757d_29 e cs
example : tests check_935fed87757d_29 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省新能源汽车产业集群发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f4682982112
原文节选
第三十九条（节选）　鼓励金融机构设立汽车产业金融支行、特色事业部及专业团队等特色机构，建立适应汽车行业特点的产品创新、信贷管理和专业化评审等机制，降低准入门槛，提高审批效率，满足汽车生产、经营、消费等各环节的融资需求。
政策表述与事项
-/
def check_935fed87757d_39 : Rule := ⟨"", [.encourage], .none, "金融机构设立汽车产业金融支行、特色事业部及专业团队等特色机构，建立适应汽车行业特点的产品创新、信贷管理和专业化评审等机制，降低准入门槛，提高审批效率，满足汽车生产、经营、消费等各环节的融资需求"⟩
theorem rule_935fed87757d_39 (e : Evidence) (cs : List Claim) :
    review check_935fed87757d_39 e cs = .matchesText ↔ applies check_935fed87757d_39 e cs :=
  matches_iff check_935fed87757d_39 e cs
example : tests check_935fed87757d_39 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891d3924876
原文节选
第二十条（节选）　鼓励依托旅游资源，建设旅游度假区以及其他旅游示范区，发展特色旅游经济。
政策表述与事项
-/
def check_950f5ebbbdd9_20 : Rule := ⟨"", [.encourage], .none, "依托旅游资源，建设旅游度假区以及其他旅游示范区，发展特色旅游经济"⟩
theorem rule_950f5ebbbdd9_20 (e : Evidence) (cs : List Claim) :
    review check_950f5ebbbdd9_20 e cs = .matchesText ↔ applies check_950f5ebbbdd9_20 e cs :=
  matches_iff check_950f5ebbbdd9_20 e cs
example : tests check_950f5ebbbdd9_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891d3924876
原文节选
第二十三条（节选）　鼓励支持高等院校、职业培训机构开展旅游职业教育，与旅游经营者合作设立旅游人才培训、创业基地。
政策表述与事项
-/
def check_950f5ebbbdd9_23 : Rule := ⟨"", [.encourage, .support], .none, "高等院校、职业培训机构开展旅游职业教育，与旅游经营者合作设立旅游人才培训、创业基地"⟩
theorem rule_950f5ebbbdd9_23 (e : Evidence) (cs : List Claim) :
    review check_950f5ebbbdd9_23 e cs = .matchesText ↔ applies check_950f5ebbbdd9_23 e cs :=
  matches_iff check_950f5ebbbdd9_23 e cs
example : tests check_950f5ebbbdd9_23 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891d3924876
原文节选
第二十六条（节选）　鼓励依托徽州四雕、文房四宝等旅游资源，开发具有地方特色的文化旅游产品，培育文化旅游品牌。
政策表述与事项
-/
def check_950f5ebbbdd9_26 : Rule := ⟨"", [.encourage], .none, "依托徽州四雕、文房四宝等旅游资源，开发具有地方特色的文化旅游产品，培育文化旅游品牌"⟩
theorem rule_950f5ebbbdd9_26 (e : Evidence) (cs : List Claim) :
    review check_950f5ebbbdd9_26 e cs = .matchesText ↔ applies check_950f5ebbbdd9_26 e cs :=
  matches_iff check_950f5ebbbdd9_26 e cs
example : tests check_950f5ebbbdd9_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891d3924876
原文节选
第五十九条（节选）　鼓励、支持旅游行业组织建立行业诚信自律规则和行业诚信档案，对其会员进行诚信等级评定。
政策表述与事项
-/
def check_950f5ebbbdd9_59 : Rule := ⟨"", [.encourage, .support], .none, "旅游行业组织建立行业诚信自律规则和行业诚信档案，对其会员进行诚信等级评定"⟩
theorem rule_950f5ebbbdd9_59 (e : Evidence) (cs : List Claim) :
    review check_950f5ebbbdd9_59 e cs = .matchesText ↔ applies check_950f5ebbbdd9_59 e cs :=
  matches_iff check_950f5ebbbdd9_59 e cs
example : tests check_950f5ebbbdd9_59 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a17d83e5144
原文节选
第三十九条（节选）　鼓励和支持医疗卫生机构、高等学校等，开展未成年人沉迷网络所致精神障碍和心理行为问题的基础研究和筛查评估、诊断、预防、干预等应用研究。
政策表述与事项
-/
def check_c64f875be52e_39 : Rule := ⟨"", [.encourage, .support], .none, "医疗卫生机构、高等学校等，开展未成年人沉迷网络所致精神障碍和心理行为问题的基础研究和筛查评估、诊断、预防、干预等应用研究"⟩
theorem rule_c64f875be52e_39 (e : Evidence) (cs : List Claim) :
    review check_c64f875be52e_39 e cs = .matchesText ↔ applies check_c64f875be52e_39 e cs :=
  matches_iff check_c64f875be52e_39 e cs
example : tests check_c64f875be52e_39 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284500890466
原文节选
第三十八条（节选）　鼓励森林公园经营者利用资源和技术，培育苗木花卉，兴办特色植物园林，开展科普教育等活动，做好森林风景资源的保护和利用工作。
政策表述与事项
-/
def check_e7ee7db05ead_38 : Rule := ⟨"", [.encourage], .none, "森林公园经营者利用资源和技术，培育苗木花卉，兴办特色植物园林，开展科普教育等活动，做好森林风景资源的保护和利用工作"⟩
theorem rule_e7ee7db05ead_38 (e : Evidence) (cs : List Claim) :
    review check_e7ee7db05ead_38 e cs = .matchesText ↔ applies check_e7ee7db05ead_38 e cs :=
  matches_iff check_e7ee7db05ead_38 e cs
example : tests check_e7ee7db05ead_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省民族工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1133910bc
原文节选
第十八条（节选）　鼓励在少数民族聚居地区开发资源、兴办企业，带动和发展少数民族聚居地区经济。
政策表述与事项
-/
def check_0c2e78fc951c_18 : Rule := ⟨"", [.encourage], .none, "在少数民族聚居地区开发资源、兴办企业，带动和发展少数民族聚居地区经济"⟩
theorem rule_0c2e78fc951c_18 (e : Evidence) (cs : List Claim) :
    review check_0c2e78fc951c_18 e cs = .matchesText ↔ applies check_0c2e78fc951c_18 e cs :=
  matches_iff check_0c2e78fc951c_18 e cs
example : tests check_0c2e78fc951c_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省气候资源开发利用和保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecece4bba0930
原文节选
第二十七条（节选）　鼓励按照绿色建筑标准，进行旧城和棚户区改造，集中连片发展绿色建筑。
政策表述与事项
-/
def check_5c471251fbd6_27 : Rule := ⟨"", [.encourage], .none, "按照绿色建筑标准，进行旧城和棚户区改造，集中连片发展绿色建筑"⟩
theorem rule_5c471251fbd6_27 (e : Evidence) (cs : List Claim) :
    review check_5c471251fbd6_27 e cs = .matchesText ↔ applies check_5c471251fbd6_27 e cs :=
  matches_iff check_5c471251fbd6_27 e cs
example : tests check_5c471251fbd6_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省气象管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fb9234620c
原文节选
第七条（节选）　鼓励单位和个人以投资、技术转让等方式参与地方气象事业建设，其经济利益和合法权益受法律保护。
政策表述与事项
-/
def check_76b96af48ee4_7 : Rule := ⟨"", [.encourage], .none, "单位和个人以投资、技术转让等方式参与地方气象事业建设，其经济利益和合法权益受法律保护"⟩
theorem rule_76b96af48ee4_7 (e : Evidence) (cs : List Claim) :
    review check_76b96af48ee4_7 e cs = .matchesText ↔ applies check_76b96af48ee4_7 e cs :=
  matches_iff check_76b96af48ee4_7 e cs
example : tests check_76b96af48ee4_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省水工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180745981410ce2
原文节选
第五条（节选）　鼓励集体、个人和其他组织投资兴建、经营水工程，其合法权益受法律保护。
政策表述与事项
-/
def check_8c4a1da34f05_5 : Rule := ⟨"", [.encourage], .none, "集体、个人和其他组织投资兴建、经营水工程，其合法权益受法律保护"⟩
theorem rule_8c4a1da34f05_5 (e : Evidence) (cs : List Claim) :
    review check_8c4a1da34f05_5 e cs = .matchesText ↔ applies check_8c4a1da34f05_5 e cs :=
  matches_iff check_8c4a1da34f05_5 e cs
example : tests check_8c4a1da34f05_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省水路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9f267205
原文节选
第十四条（节选）　鼓励水路运输及相关经营者提高装卸、运输、仓储管理等关键设备的自动化、信息化水平，提供物流信息服务。
政策表述与事项
-/
def check_ecdabc431c35_14 : Rule := ⟨"", [.encourage], .none, "水路运输及相关经营者提高装卸、运输、仓储管理等关键设备的自动化、信息化水平，提供物流信息服务"⟩
theorem rule_ecdabc431c35_14 (e : Evidence) (cs : List Claim) :
    review check_ecdabc431c35_14 e cs = .matchesText ↔ applies check_ecdabc431c35_14 e cs :=
  matches_iff check_ecdabc431c35_14 e cs
example : tests check_ecdabc431c35_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第八条（节选）　鼓励、支持消防科学研究和技术创新，推广使用先进的消防和应急救援技术、装备。
政策表述与事项
-/
def check_797aea3f5e44_8 : Rule := ⟨"", [.encourage, .support], .none, "消防科学研究和技术创新，推广使用先进的消防和应急救援技术、装备"⟩
theorem rule_797aea3f5e44_8 (e : Evidence) (cs : List Claim) :
    review check_797aea3f5e44_8 e cs = .matchesText ↔ applies check_797aea3f5e44_8 e cs :=
  matches_iff check_797aea3f5e44_8 e cs
example : tests check_797aea3f5e44_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d6de72d46f3
原文节选
第三十四条（节选）　倡导控制吸烟，减少吸烟对公民健康的危害，创造良好的公共卫生环境。
政策表述与事项
-/
def check_e5f7a5454c9e_34 : Rule := ⟨"", [.advocate], .none, "控制吸烟，减少吸烟对公民健康的危害，创造良好的公共卫生环境"⟩
theorem rule_e5f7a5454c9e_34 (e : Evidence) (cs : List Claim) :
    review check_e5f7a5454c9e_34 e cs = .matchesText ↔ applies check_e5f7a5454c9e_34 e cs :=
  matches_iff check_e5f7a5454c9e_34 e cs
example : tests check_e5f7a5454c9e_34 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc60ac8b306b3
原文节选
第十六条（节选）　鼓励和引导减少使用、积极回收塑料袋等一次性塑料制品，推广应用环保布袋、纸袋等可循环、易回收、可降解的替代产品。
政策表述与事项
-/
def check_10eb88f5813f_16 : Rule := ⟨"", [.encourage, .guide], .none, "减少使用、积极回收塑料袋等一次性塑料制品，推广应用环保布袋、纸袋等可循环、易回收、可降解的替代产品"⟩
theorem rule_10eb88f5813f_16 (e : Evidence) (cs : List Claim) :
    review check_10eb88f5813f_16 e cs = .matchesText ↔ applies check_10eb88f5813f_16 e cs :=
  matches_iff check_10eb88f5813f_16 e cs
example : tests check_10eb88f5813f_16 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc60ac8b306b3
原文节选
第三十六条（节选）　鼓励和引导社会资本参与生活垃圾分类投放、收集、运输、处理设施的建设和运营。
政策表述与事项
-/
def check_10eb88f5813f_36 : Rule := ⟨"", [.encourage, .guide], .none, "社会资本参与生活垃圾分类投放、收集、运输、处理设施的建设和运营"⟩
theorem rule_10eb88f5813f_36 (e : Evidence) (cs : List Claim) :
    review check_10eb88f5813f_36 e cs = .matchesText ↔ applies check_10eb88f5813f_36 e cs :=
  matches_iff check_10eb88f5813f_36 e cs
example : tests check_10eb88f5813f_36 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf53950c1188
原文节选
第十九条（节选）　支持金融机构优化知识产权质押融资体系，健全知识产权质押融资风险管理机制，完善质物处置机制，提供知识产权质押融资、保险、风险投资、证券化、融资租赁、信托等金融服务。
政策表述与事项
-/
def check_ba9d82092c0d_19 : Rule := ⟨"", [.support], .none, "金融机构优化知识产权质押融资体系，健全知识产权质押融资风险管理机制，完善质物处置机制，提供知识产权质押融资、保险、风险投资、证券化、融资租赁、信托等金融服务"⟩
theorem rule_ba9d82092c0d_19 (e : Evidence) (cs : List Claim) :
    review check_ba9d82092c0d_19 e cs = .matchesText ↔ applies check_ba9d82092c0d_19 e cs :=
  matches_iff check_ba9d82092c0d_19 e cs
example : tests check_ba9d82092c0d_19 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ecf53950c1188
原文节选
第二十八条（节选）　鼓励公证机构创新公证服务方式，优化公证流程，运用公证电子存证等技术，为知识产权纠纷解决、权利救济、域外保护等提供公证服务。
政策表述与事项
-/
def check_ba9d82092c0d_28 : Rule := ⟨"", [.encourage], .none, "公证机构创新公证服务方式，优化公证流程，运用公证电子存证等技术，为知识产权纠纷解决、权利救济、域外保护等提供公证服务"⟩
theorem rule_ba9d82092c0d_28 (e : Evidence) (cs : List Claim) :
    review check_ba9d82092c0d_28 e cs = .matchesText ↔ applies check_ba9d82092c0d_28 e cs :=
  matches_iff check_ba9d82092c0d_28 e cs
example : tests check_ba9d82092c0d_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc60e3c270720
原文节选
第二十六条（节选）　倡导在红色旧址、遗址、纪念设施或者场所开展中国共产党党员、中国共产主义青年团团员、中国少年先锋队队员宣誓等活动。
政策表述与事项
-/
def check_e62c607305a7_26 : Rule := ⟨"", [.advocate], .none, "在红色旧址、遗址、纪念设施或者场所开展中国共产党党员、中国共产主义青年团团员、中国少年先锋队队员宣誓等活动"⟩
theorem rule_e62c607305a7_26 (e : Evidence) (cs : List Claim) :
    review check_e62c607305a7_26 e cs = .matchesText ↔ applies check_e62c607305a7_26 e cs :=
  matches_iff check_e62c607305a7_26 e cs
example : tests check_e62c607305a7_26 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc60e3c270720
原文节选
第四十条（节选）　支持宣传、文化和旅游、退役军人事务、广播电视、电影、教育等部门和文艺团体等开展红色主题文艺作品跨区域创作合作以及巡展、巡演、巡播，共同打造有影响力的红色文艺精品。
政策表述与事项
-/
def check_e62c607305a7_40 : Rule := ⟨"", [.support], .none, "宣传、文化和旅游、退役军人事务、广播电视、电影、教育等部门和文艺团体等开展红色主题文艺作品跨区域创作合作以及巡展、巡演、巡播，共同打造有影响力的红色文艺精品"⟩
theorem rule_e62c607305a7_40 (e : Evidence) (cs : List Claim) :
    review check_e62c607305a7_40 e cs = .matchesText ↔ applies check_e62c607305a7_40 e cs :=
  matches_iff check_e62c607305a7_40 e cs
example : tests check_e62c607305a7_40 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc60e3c270720
原文节选
第四十六条（节选）　鼓励和支持自然人、法人和非法人组织通过捐赠、资助、志愿服务、文艺创作以及学术研究等方式，参与红色资源的保护和传承。
政策表述与事项
-/
def check_e62c607305a7_46 : Rule := ⟨"", [.encourage, .support], .none, "自然人、法人和非法人组织通过捐赠、资助、志愿服务、文艺创作以及学术研究等方式，参与红色资源的保护和传承"⟩
theorem rule_e62c607305a7_46 (e : Evidence) (cs : List Claim) :
    review check_e62c607305a7_46 e cs = .matchesText ↔ applies check_e62c607305a7_46 e cs :=
  matches_iff check_e62c607305a7_46 e cs
example : tests check_e62c607305a7_46 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2765fe017d27d8e0250358
原文节选
第二十九条（节选）　鼓励建筑工程勘察、设计、施工和运行管理应用建筑信息模型等技术，推进绿色建筑建设运行数字化。
政策表述与事项
-/
def check_f0a440e9a47d_29 : Rule := ⟨"", [.encourage], .none, "建筑工程勘察、设计、施工和运行管理应用建筑信息模型等技术，推进绿色建筑建设运行数字化"⟩
theorem rule_f0a440e9a47d_29 (e : Evidence) (cs : List Claim) :
    review check_f0a440e9a47d_29 e cs = .matchesText ↔ applies check_f0a440e9a47d_29 e cs :=
  matches_iff check_f0a440e9a47d_29 e cs
example : tests check_f0a440e9a47d_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180746ce30111be
原文节选
第二十一条（节选）　鼓励老年教育机构之间开展协作，共建共享教学资源，实行优势互补，提高教育资源的使用效益。
政策表述与事项
-/
def check_43e4e6395104_21 : Rule := ⟨"", [.encourage], .none, "老年教育机构之间开展协作，共建共享教学资源，实行优势互补，提高教育资源的使用效益"⟩
theorem rule_43e4e6395104_21 (e : Evidence) (cs : List Claim) :
    review check_43e4e6395104_21 e cs = .matchesText ↔ applies check_43e4e6395104_21 e cs :=
  matches_iff check_43e4e6395104_21 e cs
example : tests check_43e4e6395104_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省自建房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01856099b6b07071
原文节选
第二十条（节选）　鼓励和支持开展新技术研发，应用科技手段加强房屋安全动态监测。
政策表述与事项
-/
def check_79468768a60d_20 : Rule := ⟨"", [.encourage, .support], .none, "开展新技术研发，应用科技手段加强房屋安全动态监测"⟩
theorem rule_79468768a60d_20 (e : Evidence) (cs : List Claim) :
    review check_79468768a60d_20 e cs = .matchesText ↔ applies check_79468768a60d_20 e cs :=
  matches_iff check_79468768a60d_20 e cs
example : tests check_79468768a60d_20 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180746099a80f3e
原文节选
第三十条（节选）　鼓励农村集体经济组织组建农民用水合作组织，加强农业灌溉节水设施的建设、管理和维护。
政策表述与事项
-/
def check_bbd6fd231906_30 : Rule := ⟨"", [.encourage], .none, "农村集体经济组织组建农民用水合作组织，加强农业灌溉节水设施的建设、管理和维护"⟩
theorem rule_bbd6fd231906_30 (e : Evidence) (cs : List Claim) :
    review check_bbd6fd231906_30 e cs = .matchesText ↔ applies check_bbd6fd231906_30 e cs :=
  matches_iff check_bbd6fd231906_30 e cs
example : tests check_bbd6fd231906_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744c32d8c408ba
原文节选
第四十八条（节选）　鼓励金融机构创新信贷产品，拓宽担保范围，提高服务效率，为节能服务机构提供项目融资等金融服务。
政策表述与事项
-/
def check_2b082d3eb167_48 : Rule := ⟨"", [.encourage], .none, "金融机构创新信贷产品，拓宽担保范围，提高服务效率，为节能服务机构提供项目融资等金融服务"⟩
theorem rule_2b082d3eb167_48 (e : Evidence) (cs : List Claim) :
    review check_2b082d3eb167_48 e cs = .matchesText ↔ applies check_2b082d3eb167_48 e cs :=
  matches_iff check_2b082d3eb167_48 e cs
example : tests check_2b082d3eb167_48 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c777f76b0e5f
原文节选
第十三条（节选）　鼓励企业事业单位和社会组织参与国际标准化活动，加强国际区域标准化合作与交流，参与制定国际标准，推进标准信息共享与服务，推进中国标准与国外标准之间的转化运用。
政策表述与事项
-/
def check_9caecd392556_13 : Rule := ⟨"", [.encourage], .none, "企业事业单位和社会组织参与国际标准化活动，加强国际区域标准化合作与交流，参与制定国际标准，推进标准信息共享与服务，推进中国标准与国外标准之间的转化运用"⟩
theorem rule_9caecd392556_13 (e : Evidence) (cs : List Claim) :
    review check_9caecd392556_13 e cs = .matchesText ↔ applies check_9caecd392556_13 e cs :=
  matches_iff check_9caecd392556_13 e cs
example : tests check_9caecd392556_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c777f76b0e5f
原文节选
第二十八条（节选）　鼓励企业建立品牌培育管理体系，加大品牌建设投入，加强品牌设计、市场推广、品牌维护能力建设，提高品牌全生命周期管理运营能力。
政策表述与事项
-/
def check_9caecd392556_28 : Rule := ⟨"", [.encourage], .none, "企业建立品牌培育管理体系，加大品牌建设投入，加强品牌设计、市场推广、品牌维护能力建设，提高品牌全生命周期管理运营能力"⟩
theorem rule_9caecd392556_28 (e : Evidence) (cs : List Claim) :
    review check_9caecd392556_28 e cs = .matchesText ↔ applies check_9caecd392556_28 e cs :=
  matches_iff check_9caecd392556_28 e cs
example : tests check_9caecd392556_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文节选
第十七条（节选）　鼓励散装液体危险货物货主、码头建立选船机制，通过选船检查和评估，选择安全技术标准高的船舶。
政策表述与事项
-/
def check_a0207cd7bf41_17 : Rule := ⟨"", [.encourage], .none, "散装液体危险货物货主、码头建立选船机制，通过选船检查和评估，选择安全技术标准高的船舶"⟩
theorem rule_a0207cd7bf41_17 (e : Evidence) (cs : List Claim) :
    review check_a0207cd7bf41_17 e cs = .matchesText ↔ applies check_a0207cd7bf41_17 e cs :=
  matches_iff check_a0207cd7bf41_17 e cs
example : tests check_a0207cd7bf41_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8ba2617a5
原文节选
第七条（节选）　鼓励和支持公民、法人和其他组织依法开展非物质文化遗产保护的交流与合作活动，以多种方式参与非物质文化遗产保护和传承。
政策表述与事项
-/
def check_68013b865e6c_7 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织依法开展非物质文化遗产保护的交流与合作活动，以多种方式参与非物质文化遗产保护和传承"⟩
theorem rule_68013b865e6c_7 (e : Evidence) (cs : List Claim) :
    review check_68013b865e6c_7 e cs = .matchesText ↔ applies check_68013b865e6c_7 e cs :=
  matches_iff check_68013b865e6c_7 e cs
example : tests check_68013b865e6c_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第三十二条（节选）　鼓励食品小作坊改善设施设备、过程控制等条件，进入集中交易市场经营，推进生产加工规模化和规范化。
政策表述与事项
-/
def check_fc44524b33ec_32 : Rule := ⟨"", [.encourage], .none, "食品小作坊改善设施设备、过程控制等条件，进入集中交易市场经营，推进生产加工规模化和规范化"⟩
theorem rule_fc44524b33ec_32 (e : Evidence) (cs : List Claim) :
    review check_fc44524b33ec_32 e cs = .matchesText ↔ applies check_fc44524b33ec_32 e cs :=
  matches_iff check_fc44524b33ec_32 e cs
example : tests check_fc44524b33ec_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第六十二条（节选）　鼓励食品生产企业设立食品检验室，食品小作坊联合建立食品检验室，对生产、加工的食品进行检验。
政策表述与事项
-/
def check_fc44524b33ec_62 : Rule := ⟨"", [.encourage], .none, "食品生产企业设立食品检验室，食品小作坊联合建立食品检验室，对生产、加工的食品进行检验"⟩
theorem rule_fc44524b33ec_62 (e : Evidence) (cs : List Claim) :
    review check_fc44524b33ec_62 e cs = .matchesText ↔ applies check_fc44524b33ec_62 e cs :=
  matches_iff check_fc44524b33ec_62 e cs
example : tests check_fc44524b33ec_62 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

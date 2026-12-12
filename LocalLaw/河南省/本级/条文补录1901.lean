import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第十五条（节选）　支持外国投资者全面参与自贸试验区建设，保护外国投资者和外商投资企业合法权益。
政策表述与事项
-/
def check_47349151b751_15 : Rule := ⟨"", [.support], .none, "外国投资者全面参与自贸试验区建设，保护外国投资者和外商投资企业合法权益"⟩
theorem rule_47349151b751_15 (e : Evidence) (cs : List Claim) :
    review check_47349151b751_15 e cs = .matchesText ↔ applies check_47349151b751_15 e cs :=
  matches_iff check_47349151b751_15 e cs
example : tests check_47349151b751_15 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第二十四条（节选）　支持自贸试验区内企业建设出口商品海外仓和海外运营中心，加快融入境外零售体系，建设全球性产品交易展示中心和国内进出口货物集散中心。
政策表述与事项
-/
def check_47349151b751_24 : Rule := ⟨"", [.support], .none, "自贸试验区内企业建设出口商品海外仓和海外运营中心，加快融入境外零售体系，建设全球性产品交易展示中心和国内进出口货物集散中心"⟩
theorem rule_47349151b751_24 (e : Evidence) (cs : List Claim) :
    review check_47349151b751_24 e cs = .matchesText ↔ applies check_47349151b751_24 e cs :=
  matches_iff check_47349151b751_24 e cs
example : tests check_47349151b751_24 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第三十三条（节选）　支持国内期货交易所在自贸试验区海关特殊监管区域内开展期货保税交割、仓单质押融资等业务，增加期货保税交割试点品种。
政策表述与事项
-/
def check_47349151b751_33 : Rule := ⟨"", [.support], .none, "国内期货交易所在自贸试验区海关特殊监管区域内开展期货保税交割、仓单质押融资等业务，增加期货保税交割试点品种"⟩
theorem rule_47349151b751_33 (e : Evidence) (cs : List Claim) :
    review check_47349151b751_33 e cs = .matchesText ↔ applies check_47349151b751_33 e cs :=
  matches_iff check_47349151b751_33 e cs
example : tests check_47349151b751_33 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第四十四条（节选）　支持各片区结合区域功能划分，规划建设商旅文体等跨界融合的场景体验式、国际化、标志性特色街区。
政策表述与事项
-/
def check_47349151b751_44 : Rule := ⟨"", [.support], .none, "各片区结合区域功能划分，规划建设商旅文体等跨界融合的场景体验式、国际化、标志性特色街区"⟩
theorem rule_47349151b751_44 (e : Evidence) (cs : List Claim) :
    review check_47349151b751_44 e cs = .matchesText ↔ applies check_47349151b751_44 e cs :=
  matches_iff check_47349151b751_44 e cs
example : tests check_47349151b751_44 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第五十四条（节选）　支持自贸试验区实行以市场化为导向的人才引进机制，实施高层次人才年薪制、留学归国人员住房补贴制等制度。
政策表述与事项
-/
def check_47349151b751_54 : Rule := ⟨"", [.support], .none, "自贸试验区实行以市场化为导向的人才引进机制，实施高层次人才年薪制、留学归国人员住房补贴制等制度"⟩
theorem rule_47349151b751_54 (e : Evidence) (cs : List Claim) :
    review check_47349151b751_54 e cs = .matchesText ↔ applies check_47349151b751_54 e cs :=
  matches_iff check_47349151b751_54 e cs
example : tests check_47349151b751_54 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省专利促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192acdd9e576c8f
原文节选
第十七条（节选）　鼓励和支持企业、高等院校、科研机构、新型研发机构等创新主体建立专利转移转化机构，在国家和本省确定的重点领域加强基础研究和原始创新，推动创新成果及时转化为高价值专利，促进专利成果实施和运用，提升专利运用效益。
政策表述与事项
-/
def check_7c9c807c1a6a_17 : Rule := ⟨"", [.encourage, .support], .none, "企业、高等院校、科研机构、新型研发机构等创新主体建立专利转移转化机构，在国家和本省确定的重点领域加强基础研究和原始创新，推动创新成果及时转化为高价值专利，促进专利成果实施和运用，提升专利运用效益"⟩
theorem rule_7c9c807c1a6a_17 (e : Evidence) (cs : List Claim) :
    review check_7c9c807c1a6a_17 e cs = .matchesText ↔ applies check_7c9c807c1a6a_17 e cs :=
  matches_iff check_7c9c807c1a6a_17 e cs
example : tests check_7c9c807c1a6a_17 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省专利促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192acdd9e576c8f
原文节选
第二十一条（节选）　鼓励和支持专利权人按照技术专利化、专利标准化、标准产业化的路径，将先进专利技术转化为国内国际标准，推动专利技术与标准的有效融合，促进专利转化运用。
政策表述与事项
-/
def check_7c9c807c1a6a_21 : Rule := ⟨"", [.encourage, .support], .none, "专利权人按照技术专利化、专利标准化、标准产业化的路径，将先进专利技术转化为国内国际标准，推动专利技术与标准的有效融合，促进专利转化运用"⟩
theorem rule_7c9c807c1a6a_21 (e : Evidence) (cs : List Claim) :
    review check_7c9c807c1a6a_21 e cs = .matchesText ↔ applies check_7c9c807c1a6a_21 e cs :=
  matches_iff check_7c9c807c1a6a_21 e cs
example : tests check_7c9c807c1a6a_21 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省专利促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192acdd9e576c8f
原文节选
第三十七条（节选）　鼓励公证机构创新公证服务方式，优化公证流程，运用电子签名、数据加密、区块链等技术，为专利创造运用、权利救济、纠纷解决、域外保护等提供公证服务。
政策表述与事项
-/
def check_7c9c807c1a6a_37 : Rule := ⟨"", [.encourage], .none, "公证机构创新公证服务方式，优化公证流程，运用电子签名、数据加密、区块链等技术，为专利创造运用、权利救济、纠纷解决、域外保护等提供公证服务"⟩
theorem rule_7c9c807c1a6a_37 (e : Evidence) (cs : List Claim) :
    review check_7c9c807c1a6a_37 e cs = .matchesText ↔ applies check_7c9c807c1a6a_37 e cs :=
  matches_iff check_7c9c807c1a6a_37 e cs
example : tests check_7c9c807c1a6a_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e9ee8dd666b
原文节选
第四十六条（节选）　支持中医药文化发展与传播，弘扬中国传统中医药文化，建立健全以张仲景文化为核心，涵盖洛阳正骨文化、怀药文化、大宋中医药文化等富有历史底蕴和地域特征的河南中医药文化体系。
政策表述与事项
-/
def check_43f39eac41b4_46 : Rule := ⟨"", [.support], .none, "中医药文化发展与传播，弘扬中国传统中医药文化，建立健全以张仲景文化为核心，涵盖洛阳正骨文化、怀药文化、大宋中医药文化等富有历史底蕴和地域特征的河南中医药文化体系"⟩
theorem rule_43f39eac41b4_46 (e : Evidence) (cs : List Claim) :
    review check_43f39eac41b4_46 e cs = .matchesText ↔ applies check_43f39eac41b4_46 e cs :=
  matches_iff check_43f39eac41b4_46 e cs
example : tests check_43f39eac41b4_46 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e9ee8dd666b
原文节选
第五十一条（节选）　鼓励各类组织和个人开展中医药对外交流合作，推动中医药文化国际传播，发展中医药服务贸易。
政策表述与事项
-/
def check_43f39eac41b4_51 : Rule := ⟨"", [.encourage], .none, "各类组织和个人开展中医药对外交流合作，推动中医药文化国际传播，发展中医药服务贸易"⟩
theorem rule_43f39eac41b4_51 (e : Evidence) (cs : List Claim) :
    review check_43f39eac41b4_51 e cs = .matchesText ↔ applies check_43f39eac41b4_51 e cs :=
  matches_iff check_43f39eac41b4_51 e cs
example : tests check_43f39eac41b4_51 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省中原农谷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902a507fc5748b
原文节选
第三十九条（节选）　支持在中原农谷构建多层次科技人才队伍，加强国家顶尖人才后备队伍的遴选和培育，加强青年农业科技人才培育和使用。
政策表述与事项
-/
def check_1fe9cc259ca2_39 : Rule := ⟨"", [.support], .none, "在中原农谷构建多层次科技人才队伍，加强国家顶尖人才后备队伍的遴选和培育，加强青年农业科技人才培育和使用"⟩
theorem rule_1fe9cc259ca2_39 (e : Evidence) (cs : List Claim) :
    review check_1fe9cc259ca2_39 e cs = .matchesText ↔ applies check_1fe9cc259ca2_39 e cs :=
  matches_iff check_1fe9cc259ca2_39 e cs
example : tests check_1fe9cc259ca2_39 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省中原农谷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902a507fc5748b
原文节选
第四十条（节选）　鼓励支持科研机构和高等院校科研人员以挂职、兼职、参与项目合作等方式，在中原农谷从事科技创新或者离岗创业，在规定年限内保留人事关系和基本工资，并享有参加职称评审、岗位等级晋升、社会保险等方面的权利。
政策表述与事项
-/
def check_1fe9cc259ca2_40 : Rule := ⟨"", [.encourage, .support], .none, "科研机构和高等院校科研人员以挂职、兼职、参与项目合作等方式，在中原农谷从事科技创新或者离岗创业，在规定年限内保留人事关系和基本工资，并享有参加职称评审、岗位等级晋升、社会保险等方面的权利"⟩
theorem rule_1fe9cc259ca2_40 (e : Evidence) (cs : List Claim) :
    review check_1fe9cc259ca2_40 e cs = .matchesText ↔ applies check_1fe9cc259ca2_40 e cs :=
  matches_iff check_1fe9cc259ca2_40 e cs
example : tests check_1fe9cc259ca2_40 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省中原农谷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902a507fc5748b
原文节选
第四十五条（节选）　支持中原农谷建设知识产权综合服务平台，为中原农谷科研机构、高等院校和企业等提供知识产权申请、运用和保护等服务。
政策表述与事项
-/
def check_1fe9cc259ca2_45 : Rule := ⟨"", [.support], .none, "中原农谷建设知识产权综合服务平台，为中原农谷科研机构、高等院校和企业等提供知识产权申请、运用和保护等服务"⟩
theorem rule_1fe9cc259ca2_45 (e : Evidence) (cs : List Claim) :
    review check_1fe9cc259ca2_45 e cs = .matchesText ↔ applies check_1fe9cc259ca2_45 e cs :=
  matches_iff check_1fe9cc259ca2_45 e cs
example : tests check_1fe9cc259ca2_45 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省中小微企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03d2736a4fc7
原文节选
第十五条（节选）　鼓励设区的市、县（市、区）人民政府设立并扩大中小微企业应急周转资金池，通过应急周转资金、应急转贷等方式，便利资金周转，降低中小微企业综合融资成本。
政策表述与事项
-/
def check_5c94361fb9ef_15 : Rule := ⟨"", [.encourage], .none, "设区的市、县（市、区）人民政府设立并扩大中小微企业应急周转资金池，通过应急周转资金、应急转贷等方式，便利资金周转，降低中小微企业综合融资成本"⟩
theorem rule_5c94361fb9ef_15 (e : Evidence) (cs : List Claim) :
    review check_5c94361fb9ef_15 e cs = .matchesText ↔ applies check_5c94361fb9ef_15 e cs :=
  matches_iff check_5c94361fb9ef_15 e cs
example : tests check_5c94361fb9ef_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8788fa973e3
原文节选
第二十四条（节选）　鼓励农机生产研发和推广应用，推进主要农作物生产全程机械化，提高设施农业、林草业、畜牧业、渔业和农产品初加工的装备水平，推动农机农艺融合、机械化信息化融合，促进机械化生产与农田建设相适应、农机服务模式与农业适度规模经营相适应。
政策表述与事项
-/
def check_5f8b6588fa94_24 : Rule := ⟨"", [.encourage], .none, "农机生产研发和推广应用，推进主要农作物生产全程机械化，提高设施农业、林草业、畜牧业、渔业和农产品初加工的装备水平，推动农机农艺融合、机械化信息化融合，促进机械化生产与农田建设相适应、农机服务模式与农业适度规模经营相适应"⟩
theorem rule_5f8b6588fa94_24 (e : Evidence) (cs : List Claim) :
    review check_5f8b6588fa94_24 e cs = .matchesText ↔ applies check_5f8b6588fa94_24 e cs :=
  matches_iff check_5f8b6588fa94_24 e cs
example : tests check_5f8b6588fa94_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8788fa973e3
原文节选
第六十二条（节选）　支持金融机构创新金融产品和服务模式，面向小农户、新型农业经营主体、中小企业等涉农主体开展小微普惠金融服务。
政策表述与事项
-/
def check_5f8b6588fa94_62 : Rule := ⟨"", [.support], .none, "金融机构创新金融产品和服务模式，面向小农户、新型农业经营主体、中小企业等涉农主体开展小微普惠金融服务"⟩
theorem rule_5f8b6588fa94_62 (e : Evidence) (cs : List Claim) :
    review check_5f8b6588fa94_62 e cs = .matchesText ↔ applies check_5f8b6588fa94_62 e cs :=
  matches_iff check_5f8b6588fa94_62 e cs
example : tests check_5f8b6588fa94_62 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01847ad060c233cb
原文节选
第九条（节选）　鼓励有条件的地区建设符合市场需求、功能完善、特色鲜明的人力资源服务产业园，发挥集聚产业、拓展服务、孵化企业、培育市场的功能。
政策表述与资格
-/
def check_60274f72c4ac_9 : Rule := ⟨"", [.encourage], .qualification "有条件的", "地区建设符合市场需求、功能完善、特色鲜明的人力资源服务产业园，发挥集聚产业、拓展服务、孵化企业、培育市场的功能"⟩
theorem rule_60274f72c4ac_9 (e : Evidence) (cs : List Claim) :
    review check_60274f72c4ac_9 e cs = .matchesText ↔ applies check_60274f72c4ac_9 e cs :=
  matches_iff check_60274f72c4ac_9 e cs
example : tests check_60274f72c4ac_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文节选
第十九条（节选）　引导区域性股权市场、商品期货交易市场为中小企业提供股权、债权、仓单和其他权益类资产的登记、托管、挂牌、转让和融资等综合金融服务。
政策表述与事项
-/
def check_691b26ad3739_19 : Rule := ⟨"", [.guide], .none, "区域性股权市场、商品期货交易市场为中小企业提供股权、债权、仓单和其他权益类资产的登记、托管、挂牌、转让和融资等综合金融服务"⟩
theorem rule_691b26ad3739_19 (e : Evidence) (cs : List Claim) :
    review check_691b26ad3739_19 e cs = .matchesText ↔ applies check_691b26ad3739_19 e cs :=
  matches_iff check_691b26ad3739_19 e cs
example : tests check_691b26ad3739_19 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文节选
第三十五条（节选）　鼓励经营主体通过合法渠道免费获取专项信用报告，并在招标投标、融资授信、商业往来等市场交易活动中使用。
政策表述与事项
-/
def check_691b26ad3739_35 : Rule := ⟨"", [.encourage], .none, "经营主体通过合法渠道免费获取专项信用报告，并在招标投标、融资授信、商业往来等市场交易活动中使用"⟩
theorem rule_691b26ad3739_35 (e : Evidence) (cs : List Claim) :
    review check_691b26ad3739_35 e cs = .matchesText ↔ applies check_691b26ad3739_35 e cs :=
  matches_iff check_691b26ad3739_35 e cs
example : tests check_691b26ad3739_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文节选
第五十二条（节选）　鼓励银行等金融机构积极开展跨境融资产品创新，针对出海经营主体需求开发相应的跨境融资产品，提升经营主体跨境融资便利化水平。
政策表述与事项
-/
def check_691b26ad3739_52 : Rule := ⟨"", [.encourage], .none, "银行等金融机构积极开展跨境融资产品创新，针对出海经营主体需求开发相应的跨境融资产品，提升经营主体跨境融资便利化水平"⟩
theorem rule_691b26ad3739_52 (e : Evidence) (cs : List Claim) :
    review check_691b26ad3739_52 e cs = .matchesText ↔ applies check_691b26ad3739_52 e cs :=
  matches_iff check_691b26ad3739_52 e cs
example : tests check_691b26ad3739_52 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed885cf6447ea
原文节选
第十九条（节选）　鼓励、支持供销合作社加强与农村集体经济组织、农民专业合作社、农业服务公司以及基层农技推广机构等合作，参与高标准农田管护，为农户和新型农业经营主体提供农资供应、配方施肥、节水灌溉、农机作业、统防统治、收储加工、技术推广、信息咨询和市场营销等农业社会化服务，促进农业适度规模经营。
政策表述与事项
-/
def check_c61d383ebe2d_19 : Rule := ⟨"", [.encourage, .support], .none, "供销合作社加强与农村集体经济组织、农民专业合作社、农业服务公司以及基层农技推广机构等合作，参与高标准农田管护，为农户和新型农业经营主体提供农资供应、配方施肥、节水灌溉、农机作业、统防统治、收储加工、技术推广、信息咨询和市场营销等农业社会化服务，促进农业适度规模经营"⟩
theorem rule_c61d383ebe2d_19 (e : Evidence) (cs : List Claim) :
    review check_c61d383ebe2d_19 e cs = .matchesText ↔ applies check_c61d383ebe2d_19 e cs :=
  matches_iff check_c61d383ebe2d_19 e cs
example : tests check_c61d383ebe2d_19 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed885cf6447ea
原文节选
第三十七条（节选）　鼓励、支持供销合作社作为相关涉农政策和项目的实施主体，承担公益性服务。
政策表述与事项
-/
def check_c61d383ebe2d_37 : Rule := ⟨"", [.encourage, .support], .none, "供销合作社作为相关涉农政策和项目的实施主体，承担公益性服务"⟩
theorem rule_c61d383ebe2d_37 (e : Evidence) (cs : List Claim) :
    review check_c61d383ebe2d_37 e cs = .matchesText ↔ applies check_c61d383ebe2d_37 e cs :=
  matches_iff check_c61d383ebe2d_37 e cs
example : tests check_c61d383ebe2d_37 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd83276b549b5
原文节选
第二十九条（节选）　鼓励和支持保险机构开发符合科技成果转化特点的保险品种，为科技成果转化提供保险服务。
政策表述与事项
-/
def check_42ea0b1b1720_29 : Rule := ⟨"", [.encourage, .support], .none, "保险机构开发符合科技成果转化特点的保险品种，为科技成果转化提供保险服务"⟩
theorem rule_42ea0b1b1720_29 (e : Evidence) (cs : List Claim) :
    review check_42ea0b1b1720_29 e cs = .matchesText ↔ applies check_42ea0b1b1720_29 e cs :=
  matches_iff check_42ea0b1b1720_29 e cs
example : tests check_42ea0b1b1720_29 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省促进高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d883b11777
原文节选
第十一条（节选）　鼓励和支持建设与高新技术研究开发有关的行业公共服务平台，实现大型科学仪器和科技文献信息等资源共享。
政策表述与事项
-/
def check_5e5278600723_11 : Rule := ⟨"", [.encourage, .support], .none, "建设与高新技术研究开发有关的行业公共服务平台，实现大型科学仪器和科技文献信息等资源共享"⟩
theorem rule_5e5278600723_11 (e : Evidence) (cs : List Claim) :
    review check_5e5278600723_11 e cs = .matchesText ↔ applies check_5e5278600723_11 e cs :=
  matches_iff check_5e5278600723_11 e cs
example : tests check_5e5278600723_11 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省促进高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d883b11777
原文节选
第十三条（节选）　鼓励研究开发机构、高等院校等事业单位与生产企业相结合，联合实施科技成果转化。
政策表述与事项
-/
def check_5e5278600723_13 : Rule := ⟨"", [.encourage], .none, "研究开发机构、高等院校等事业单位与生产企业相结合，联合实施科技成果转化"⟩
theorem rule_5e5278600723_13 (e : Evidence) (cs : List Claim) :
    review check_5e5278600723_13 e cs = .matchesText ↔ applies check_5e5278600723_13 e cs :=
  matches_iff check_5e5278600723_13 e cs
example : tests check_5e5278600723_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省促进高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d883b11777
原文节选
第二十七条（节选）　鼓励在产业集聚区内创办科技企业孵化器，孵化和培育中小高新技术企业。
政策表述与事项
-/
def check_5e5278600723_27 : Rule := ⟨"", [.encourage], .none, "在产业集聚区内创办科技企业孵化器，孵化和培育中小高新技术企业"⟩
theorem rule_5e5278600723_27 (e : Evidence) (cs : List Claim) :
    review check_5e5278600723_27 e cs = .matchesText ↔ applies check_5e5278600723_27 e cs :=
  matches_iff check_5e5278600723_27 e cs
example : tests check_5e5278600723_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省促进高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d883b11777
原文节选
第三十四条（节选）　鼓励发展创业培训、人才交流等中介机构，建设有利于促进高新技术人才、企业经营管理人才和高技能人才交流的高层次人才市场。
政策表述与事项
-/
def check_5e5278600723_34 : Rule := ⟨"", [.encourage], .none, "发展创业培训、人才交流等中介机构，建设有利于促进高新技术人才、企业经营管理人才和高技能人才交流的高层次人才市场"⟩
theorem rule_5e5278600723_34 (e : Evidence) (cs : List Claim) :
    review check_5e5278600723_34 e cs = .matchesText ↔ applies check_5e5278600723_34 e cs :=
  matches_iff check_5e5278600723_34 e cs
example : tests check_5e5278600723_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省促进高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d883b11777
原文节选
第三十七条（节选）　鼓励科技人员以技术成果、知识产权等无形资产入股的方式，参与中小科技型企业建设。
政策表述与事项
-/
def check_5e5278600723_37 : Rule := ⟨"", [.encourage], .none, "科技人员以技术成果、知识产权等无形资产入股的方式，参与中小科技型企业建设"⟩
theorem rule_5e5278600723_37 (e : Evidence) (cs : List Claim) :
    review check_5e5278600723_37 e cs = .matchesText ↔ applies check_5e5278600723_37 e cs :=
  matches_iff check_5e5278600723_37 e cs
example : tests check_5e5278600723_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省促进高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d883b11777
原文节选
第五十五条（节选）　鼓励中介机构围绕高新技术产业发展，开展创业、技术交易、现代物流、会展与交流、项目管理、培训教育、信息、知识产权、咨询评估、经纪委托等服务活动。
政策表述与事项
-/
def check_5e5278600723_55 : Rule := ⟨"", [.encourage], .none, "中介机构围绕高新技术产业发展，开展创业、技术交易、现代物流、会展与交流、项目管理、培训教育、信息、知识产权、咨询评估、经纪委托等服务活动"⟩
theorem rule_5e5278600723_55 (e : Evidence) (cs : List Claim) :
    review check_5e5278600723_55 e cs = .matchesText ↔ applies check_5e5278600723_55 e cs :=
  matches_iff check_5e5278600723_55 e cs
example : tests check_5e5278600723_55 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efefe62fc0
原文节选
第六条（节选）　鼓励和支持公民、法人和其他组织从事与信息化有关的科研、推广应用和服务等活动，其合法权益受法律保护。
政策表述与事项
-/
def check_87e005b3f4a7_6 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织从事与信息化有关的科研、推广应用和服务等活动，其合法权益受法律保护"⟩
theorem rule_87e005b3f4a7_6 (e : Evidence) (cs : List Claim) :
    review check_87e005b3f4a7_6 e cs = .matchesText ↔ applies check_87e005b3f4a7_6 e cs :=
  matches_iff check_87e005b3f4a7_6 e cs
example : tests check_87e005b3f4a7_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efefe62fc0
原文节选
第三十二条（节选）　鼓励高等院校、信息技术专业协会、学会和其他具有信息技术推广应用服务能力的单位和个人，依法开展信息技术推广应用服务活动。
政策表述与事项
-/
def check_87e005b3f4a7_32 : Rule := ⟨"", [.encourage], .none, "高等院校、信息技术专业协会、学会和其他具有信息技术推广应用服务能力的单位和个人，依法开展信息技术推广应用服务活动"⟩
theorem rule_87e005b3f4a7_32 (e : Evidence) (cs : List Claim) :
    review check_87e005b3f4a7_32 e cs = .matchesText ↔ applies check_87e005b3f4a7_32 e cs :=
  matches_iff check_87e005b3f4a7_32 e cs
example : tests check_87e005b3f4a7_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省信阳南湾水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e2250046dd
原文节选
第十四条（节选）　引导和鼓励南湾水库汇水区域内的居民使用无磷洗涤用品，建设无害化厕所，开展村庄环境整治，改善人居环境。
政策表述与事项
-/
def check_396681e8ad0c_14 : Rule := ⟨"", [.guide, .encourage], .none, "南湾水库汇水区域内的居民使用无磷洗涤用品，建设无害化厕所，开展村庄环境整治，改善人居环境"⟩
theorem rule_396681e8ad0c_14 (e : Evidence) (cs : List Claim) :
    review check_396681e8ad0c_14 e cs = .matchesText ↔ applies check_396681e8ad0c_14 e cs :=
  matches_iff check_396681e8ad0c_14 e cs
example : tests check_396681e8ad0c_14 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省公共文化服务保障促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847ade477b3785
原文节选
第四十七条（节选）　支持公共文化服务单位与高等院校、科研机构、科技企业等合作，加强公共文化服务的理论研究、教育培训、服务创新和技术应用。
政策表述与事项
-/
def check_b66457cdcfc8_47 : Rule := ⟨"", [.support], .none, "公共文化服务单位与高等院校、科研机构、科技企业等合作，加强公共文化服务的理论研究、教育培训、服务创新和技术应用"⟩
theorem rule_b66457cdcfc8_47 (e : Evidence) (cs : List Claim) :
    review check_b66457cdcfc8_47 e cs = .matchesText ↔ applies check_b66457cdcfc8_47 e cs :=
  matches_iff check_b66457cdcfc8_47 e cs
example : tests check_b66457cdcfc8_47 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省内河航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d99382ada1913
原文节选
第六十九条（节选）　鼓励港口经营人、水路运输经营者优化运输组织方式，延伸业务链条，通过合资合作、兼并重组等方式，实现规模化、集约化、专业化发展。
政策表述与事项
-/
def check_35f68b6191dd_69 : Rule := ⟨"", [.encourage], .none, "港口经营人、水路运输经营者优化运输组织方式，延伸业务链条，通过合资合作、兼并重组等方式，实现规模化、集约化、专业化发展"⟩
theorem rule_35f68b6191dd_69 (e : Evidence) (cs : List Claim) :
    review check_35f68b6191dd_69 e cs = .matchesText ↔ applies check_35f68b6191dd_69 e cs :=
  matches_iff check_35f68b6191dd_69 e cs
example : tests check_35f68b6191dd_69 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e91060eb2
原文节选
第二十三条（节选）　鼓励通过向社会公开招标等竞争方式，择优选定养护作业单位。
政策表述与方式
-/
def check_9104310cc12f_23 : Rule := ⟨"", [.encourage], .method "通过向社会公开招标等竞争方式", "择优选定养护作业单位"⟩
theorem rule_9104310cc12f_23 (e : Evidence) (cs : List Claim) :
    review check_9104310cc12f_23 e cs = .matchesText ↔ applies check_9104310cc12f_23 e cs :=
  matches_iff check_9104310cc12f_23 e cs
example : tests check_9104310cc12f_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef818ff756c6
原文节选
第八条（节选）　鼓励和支持农民专业合作社发挥连接农户和市场的桥梁纽带作用，延伸现代农业产业链条，开展农业社会化服务，推动农业适度规模经营。
政策表述与事项
-/
def check_7d6005b5c16f_8 : Rule := ⟨"", [.encourage, .support], .none, "农民专业合作社发挥连接农户和市场的桥梁纽带作用，延伸现代农业产业链条，开展农业社会化服务，推动农业适度规模经营"⟩
theorem rule_7d6005b5c16f_8 (e : Evidence) (cs : List Claim) :
    review check_7d6005b5c16f_8 e cs = .matchesText ↔ applies check_7d6005b5c16f_8 e cs :=
  matches_iff check_7d6005b5c16f_8 e cs
example : tests check_7d6005b5c16f_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef818ff756c6
原文节选
第九条（节选）　鼓励农民专业合作社依法设立或者加入农民专业合作社联合社，扩大生产经营和服务规模，发展产业化经营，提高市场竞争力。
政策表述与事项
-/
def check_7d6005b5c16f_9 : Rule := ⟨"", [.encourage], .none, "农民专业合作社依法设立或者加入农民专业合作社联合社，扩大生产经营和服务规模，发展产业化经营，提高市场竞争力"⟩
theorem rule_7d6005b5c16f_9 (e : Evidence) (cs : List Claim) :
    review check_7d6005b5c16f_9 e cs = .matchesText ↔ applies check_7d6005b5c16f_9 e cs :=
  matches_iff check_7d6005b5c16f_9 e cs
example : tests check_7d6005b5c16f_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省创新驱动高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185944e390b29ce
原文节选
第二十二条（节选）　支持企业依托产业链、供应链协同创新与应用开发，实现企业协同创新发展。
政策表述与事项
-/
def check_10eb2a81027e_22 : Rule := ⟨"", [.support], .none, "企业依托产业链、供应链协同创新与应用开发，实现企业协同创新发展"⟩
theorem rule_10eb2a81027e_22 (e : Evidence) (cs : List Claim) :
    review check_10eb2a81027e_22 e cs = .matchesText ↔ applies check_10eb2a81027e_22 e cs :=
  matches_iff check_10eb2a81027e_22 e cs
example : tests check_10eb2a81027e_22 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182ee735dcd00a5
原文节选
第八条（节选）　鼓励具备条件的企业事业单位、社会组织、个人通过出资、捐赠、志愿服务等方式，依法参与反家庭暴力工作。
政策表述与资格
-/
def check_88c8522c2377_8 : Rule := ⟨"", [.encourage], .qualification "具备条件的", "企业事业单位、社会组织、个人通过出资、捐赠、志愿服务等方式，依法参与反家庭暴力工作"⟩
theorem rule_88c8522c2377_8 (e : Evidence) (cs : List Claim) :
    review check_88c8522c2377_8 e cs = .matchesText ↔ applies check_88c8522c2377_8 e cs :=
  matches_iff check_88c8522c2377_8 e cs
example : tests check_88c8522c2377_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省发展民营科技企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e34f47db2
原文节选
第十一条（节选）　支持民营科技企业按照自愿、互利的原则，与不同所有制和不同类型的企业、科研单位、高等院校、中等专业学校进行经济技术合作，或者依法互相参股、兼并、合并，组成新企业或企业集团。
政策表述与事项
-/
def check_dbcb42a5546b_11 : Rule := ⟨"", [.support], .none, "民营科技企业按照自愿、互利的原则，与不同所有制和不同类型的企业、科研单位、高等院校、中等专业学校进行经济技术合作，或者依法互相参股、兼并、合并，组成新企业或企业集团"⟩
theorem rule_dbcb42a5546b_11 (e : Evidence) (cs : List Claim) :
    review check_dbcb42a5546b_11 e cs = .matchesText ↔ applies check_dbcb42a5546b_11 e cs :=
  matches_iff check_dbcb42a5546b_11 e cs
example : tests check_dbcb42a5546b_11 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省发展老年助餐服务规定》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67e31eb624f9
原文节选
第九条（节选）　鼓励农村养老机构和乡镇特困供养机构制作老年餐食，向所在村和周边配送。
政策表述与事项
-/
def check_29f7a5152ef7_9 : Rule := ⟨"", [.encourage], .none, "农村养老机构和乡镇特困供养机构制作老年餐食，向所在村和周边配送"⟩
theorem rule_29f7a5152ef7_9 (e : Evidence) (cs : List Claim) :
    review check_29f7a5152ef7_9 e cs = .matchesText ↔ applies check_29f7a5152ef7_9 e cs :=
  matches_iff check_29f7a5152ef7_9 e cs
example : tests check_29f7a5152ef7_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040dcec2c466c
原文节选
第五十二条（节选）　鼓励园区建设的固体废物集中收集、贮存、处置设施和场所，依法为周边小微企业、科研机构、学校等单位和其他生产经营者提供固体废物收集、贮存、处置服务。
政策表述与事项
-/
def check_044d9136fc0b_52 : Rule := ⟨"", [.encourage], .none, "园区建设的固体废物集中收集、贮存、处置设施和场所，依法为周边小微企业、科研机构、学校等单位和其他生产经营者提供固体废物收集、贮存、处置服务"⟩
theorem rule_044d9136fc0b_52 (e : Evidence) (cs : List Claim) :
    review check_044d9136fc0b_52 e cs = .matchesText ↔ applies check_044d9136fc0b_52 e cs :=
  matches_iff check_044d9136fc0b_52 e cs
example : tests check_044d9136fc0b_52 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040dcec2c466c
原文节选
第五十九条（节选）　鼓励生产者开展易于回收和再利用的生态设计，使用可回收再利用的物质、材料，提高产品回收利用率，促进资源回收利用。
政策表述与事项
-/
def check_044d9136fc0b_59 : Rule := ⟨"", [.encourage], .none, "生产者开展易于回收和再利用的生态设计，使用可回收再利用的物质、材料，提高产品回收利用率，促进资源回收利用"⟩
theorem rule_044d9136fc0b_59 (e : Evidence) (cs : List Claim) :
    review check_044d9136fc0b_59 e cs = .matchesText ↔ applies check_044d9136fc0b_59 e cs :=
  matches_iff check_044d9136fc0b_59 e cs
example : tests check_044d9136fc0b_59 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e1550252ff
原文节选
第六条（节选）　鼓励、支持开展排水和污水处理科学技术研究，推广应用先进技术、工艺、设备和材料，促进污水的再生利用和污泥、雨水的资源化利用，提高城镇排水和污水处理能力。
政策表述与事项
-/
def check_3cca5c803ff5_6 : Rule := ⟨"", [.encourage, .support], .none, "开展排水和污水处理科学技术研究，推广应用先进技术、工艺、设备和材料，促进污水的再生利用和污泥、雨水的资源化利用，提高城镇排水和污水处理能力"⟩
theorem rule_3cca5c803ff5_6 (e : Evidence) (cs : List Claim) :
    review check_3cca5c803ff5_6 e cs = .matchesText ↔ applies check_3cca5c803ff5_6 e cs :=
  matches_iff check_3cca5c803ff5_6 e cs
example : tests check_3cca5c803ff5_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省基本医疗卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5b386f711a3
原文节选
第七条（节选）　鼓励和引导社会力量依法举办医疗卫生机构，积极参与基本医疗卫生服务。
政策表述与事项
-/
def check_d03b0556b916_7 : Rule := ⟨"", [.encourage, .guide], .none, "社会力量依法举办医疗卫生机构，积极参与基本医疗卫生服务"⟩
theorem rule_d03b0556b916_7 (e : Evidence) (cs : List Claim) :
    review check_d03b0556b916_7 e cs = .matchesText ↔ applies check_d03b0556b916_7 e cs :=
  matches_iff check_d03b0556b916_7 e cs
example : tests check_d03b0556b916_7 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省安阳殷墟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b33409fdc0704
原文节选
第二十六条（节选）　鼓励和支持殷商文化研究，加强甲骨学、都邑布局、殷商社会组织等研究，推进殷商文化、甲骨学的国际交流与合作，发挥安阳殷墟、甲骨文的文化标识作用。
政策表述与事项
-/
def check_76fb7f13717f_26 : Rule := ⟨"", [.encourage, .support], .none, "殷商文化研究，加强甲骨学、都邑布局、殷商社会组织等研究，推进殷商文化、甲骨学的国际交流与合作，发挥安阳殷墟、甲骨文的文化标识作用"⟩
theorem rule_76fb7f13717f_26 (e : Evidence) (cs : List Claim) :
    review check_76fb7f13717f_26 e cs = .matchesText ↔ applies check_76fb7f13717f_26 e cs :=
  matches_iff check_76fb7f13717f_26 e cs
example : tests check_76fb7f13717f_26 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第四条（节选）　鼓励各宗教对教规教义作出符合当代中国发展进步要求、符合中华优秀传统文化的阐释，开展中华优秀传统文化教育，组织宗教教职人员到爱国主义教育基地、中华文化教育基地开展爱国主义教育。
政策表述与事项
-/
def check_8ac7202f8442_4 : Rule := ⟨"", [.encourage], .none, "各宗教对教规教义作出符合当代中国发展进步要求、符合中华优秀传统文化的阐释，开展中华优秀传统文化教育，组织宗教教职人员到爱国主义教育基地、中华文化教育基地开展爱国主义教育"⟩
theorem rule_8ac7202f8442_4 (e : Evidence) (cs : List Claim) :
    review check_8ac7202f8442_4 e cs = .matchesText ↔ applies check_8ac7202f8442_4 e cs :=
  matches_iff check_8ac7202f8442_4 e cs
example : tests check_8ac7202f8442_4 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省实施《中华人民共和国乡镇企业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8b65317a1
原文节选
第二十三条（节选）　鼓励大中专院校和专业技术学校的毕业生、科技人员和行政事业单位、国有企业的分流人员、管理人员到乡镇企业工作或进行智力支援，其户籍、人事档案、社会保障、职称评定等事项，由县级以上人民政府有关主管部门根据国家和本省有关规定管理。
政策表述与事项
-/
def check_40d2b33f9872_23 : Rule := ⟨"", [.encourage], .none, "大中专院校和专业技术学校的毕业生、科技人员和行政事业单位、国有企业的分流人员、管理人员到乡镇企业工作或进行智力支援，其户籍、人事档案、社会保障、职称评定等事项，由县级以上人民政府有关主管部门根据国家和本省有关规定管理"⟩
theorem rule_40d2b33f9872_23 (e : Evidence) (cs : List Claim) :
    review check_40d2b33f9872_23 e cs = .matchesText ↔ applies check_40d2b33f9872_23 e cs :=
  matches_iff check_40d2b33f9872_23 e cs
example : tests check_40d2b33f9872_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0edb840eb4
原文节选
第十一条（节选）　鼓励学校和其他教育机构采取减交、免交、缓交学费、杂费等措施，帮助贫困、残疾女学生就学。
政策表述与事项
-/
def check_cdbfca7e26ee_11 : Rule := ⟨"", [.encourage], .none, "学校和其他教育机构采取减交、免交、缓交学费、杂费等措施，帮助贫困、残疾女学生就学"⟩
theorem rule_cdbfca7e26ee_11 (e : Evidence) (cs : List Claim) :
    review check_cdbfca7e26ee_11 e cs = .matchesText ↔ applies check_cdbfca7e26ee_11 e cs :=
  matches_iff check_cdbfca7e26ee_11 e cs
example : tests check_cdbfca7e26ee_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cfc5d7c72
原文节选
第十一条（节选）　鼓励和支持残疾人参与国家政治生活，保障残疾人的选举权和被选举权。
政策表述与事项
-/
def check_69a281abd2c7_11 : Rule := ⟨"", [.encourage, .support], .none, "残疾人参与国家政治生活，保障残疾人的选举权和被选举权"⟩
theorem rule_69a281abd2c7_11 (e : Evidence) (cs : List Claim) :
    review check_69a281abd2c7_11 e cs = .matchesText ↔ applies check_69a281abd2c7_11 e cs :=
  matches_iff check_69a281abd2c7_11 e cs
example : tests check_69a281abd2c7_11 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37ebeb9806c5
原文节选
第三十三条（节选）　县级以上人民政府鼓励和支持单位或者个人按照水土保持规划，采取承包、股份制合作等多种形式治理荒山、荒沟、荒丘、荒滩，并依法保护合同当事人的合法权益。
政策表述与事项
-/
def check_2b68b592b27e_33 : Rule := ⟨"县级以上人民政府", [.encourage, .support], .none, "单位或者个人按照水土保持规划，采取承包、股份制合作等多种形式治理荒山、荒沟、荒丘、荒滩，并依法保护合同当事人的合法权益"⟩
theorem rule_2b68b592b27e_33 (e : Evidence) (cs : List Claim) :
    review check_2b68b592b27e_33 e cs = .matchesText ↔ applies check_2b68b592b27e_33 e cs :=
  matches_iff check_2b68b592b27e_33 e cs
example : tests check_2b68b592b27e_33 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e73e90eb0
原文节选
第八条（节选）　鼓励、支持和引导非公有制经济发展，大力发展第三产业；
政策表述与事项
-/
def check_c4e74e50d9c5_8 : Rule := ⟨"", [.encourage, .support, .guide], .none, "非公有制经济发展，大力发展第三产业"⟩
theorem rule_c4e74e50d9c5_8 (e : Evidence) (cs : List Claim) :
    review check_c4e74e50d9c5_8 e cs = .matchesText ↔ applies check_c4e74e50d9c5_8 e cs :=
  matches_iff check_c4e74e50d9c5_8 e cs
example : tests check_c4e74e50d9c5_8 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e73e90eb0
原文节选
第十一条（节选）　鼓励企业及其他用人单位在法律、法规规定的范围内，通过兴办产业或者拓展经营增加就业岗位。
政策表述与事项
-/
def check_c4e74e50d9c5_11 : Rule := ⟨"", [.encourage], .none, "企业及其他用人单位在法律、法规规定的范围内，通过兴办产业或者拓展经营增加就业岗位"⟩
theorem rule_c4e74e50d9c5_11 (e : Evidence) (cs : List Claim) :
    review check_c4e74e50d9c5_11 e cs = .matchesText ↔ applies check_c4e74e50d9c5_11 e cs :=
  matches_iff check_c4e74e50d9c5_11 e cs
example : tests check_c4e74e50d9c5_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文节选
第五条（节选）　鼓励使用新技术、新工艺、新材料、新设备，采用现代管理方法和建造方式，积极推广绿色建材和装配式建筑，推进建筑业工业化、数智化、绿色化转型升级，促进建筑业高质量发展。
政策表述与事项
-/
def check_7e283fb819b8_5 : Rule := ⟨"", [.encourage], .none, "使用新技术、新工艺、新材料、新设备，采用现代管理方法和建造方式，积极推广绿色建材和装配式建筑，推进建筑业工业化、数智化、绿色化转型升级，促进建筑业高质量发展"⟩
theorem rule_7e283fb819b8_5 (e : Evidence) (cs : List Claim) :
    review check_7e283fb819b8_5 e cs = .matchesText ↔ applies check_7e283fb819b8_5 e cs :=
  matches_iff check_7e283fb819b8_5 e cs
example : tests check_7e283fb819b8_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283924d5789d
原文节选
第四条（节选）　鼓励采用先进技术，提高建设工程质量。
政策表述与事项
-/
def check_904001405ac8_4 : Rule := ⟨"", [.encourage], .none, "采用先进技术，提高建设工程质量"⟩
theorem rule_904001405ac8_4 (e : Evidence) (cs : List Claim) :
    review check_904001405ac8_4 e cs = .matchesText ↔ applies check_904001405ac8_4 e cs :=
  matches_iff check_904001405ac8_4 e cs
example : tests check_904001405ac8_4 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca50562ea51d0
原文节选
第五十条（节选）　鼓励开发区按照优势互补、产业联动、市场导向、利益共享的原则，与境内外园区、机构、组织、企业开展跨区域产业发展合作。
政策表述与事项
-/
def check_1674a4dea68b_50 : Rule := ⟨"", [.encourage], .none, "开发区按照优势互补、产业联动、市场导向、利益共享的原则，与境内外园区、机构、组织、企业开展跨区域产业发展合作"⟩
theorem rule_1674a4dea68b_50 (e : Evidence) (cs : List Claim) :
    review check_1674a4dea68b_50 e cs = .matchesText ↔ applies check_1674a4dea68b_50 e cs :=
  matches_iff check_1674a4dea68b_50 e cs
example : tests check_1674a4dea68b_50 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省开封城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87942176f
原文节选
第七条（节选）　鼓励公民、法人和其他组织通过捐赠等方式设立开封城墙保护基金，专门用于开封城墙保护。
政策表述与事项
-/
def check_56719b7be624_7 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织通过捐赠等方式设立开封城墙保护基金，专门用于开封城墙保护"⟩
theorem rule_56719b7be624_7 (e : Evidence) (cs : List Claim) :
    review check_56719b7be624_7 e cs = .matchesText ↔ applies check_56719b7be624_7 e cs :=
  matches_iff check_56719b7be624_7 e cs
example : tests check_56719b7be624_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016870396b2015db
原文节选
第二十九条（节选）　鼓励和支持医院、学校、文化馆、科技馆等公共服务机构成立志愿服务队，进社区、进农村开展志愿服务活动。
政策表述与事项
-/
def check_e57ef731a3a7_29 : Rule := ⟨"", [.encourage, .support], .none, "医院、学校、文化馆、科技馆等公共服务机构成立志愿服务队，进社区、进农村开展志愿服务活动"⟩
theorem rule_e57ef731a3a7_29 (e : Evidence) (cs : List Claim) :
    review check_e57ef731a3a7_29 e cs = .matchesText ↔ applies check_e57ef731a3a7_29 e cs :=
  matches_iff check_e57ef731a3a7_29 e cs
example : tests check_e57ef731a3a7_29 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe0907364
原文节选
第三十四条（节选）　鼓励民主党派、工商联、工会、共青团、妇联、残联、侨联、台联、科协、慈善会、扶贫基金会和其他社会组织通过引进项目、资金、人才和技术等方式参与扶贫开发活动，帮助贫困地区发展教育、科技、文化、卫生等社会事业，改善基础设施，发展特色优势产业。
政策表述与事项
-/
def check_67d22869f36d_34 : Rule := ⟨"", [.encourage], .none, "民主党派、工商联、工会、共青团、妇联、残联、侨联、台联、科协、慈善会、扶贫基金会和其他社会组织通过引进项目、资金、人才和技术等方式参与扶贫开发活动，帮助贫困地区发展教育、科技、文化、卫生等社会事业，改善基础设施，发展特色优势产业"⟩
theorem rule_67d22869f36d_34 (e : Evidence) (cs : List Claim) :
    review check_67d22869f36d_34 e cs = .matchesText ↔ applies check_67d22869f36d_34 e cs :=
  matches_iff check_67d22869f36d_34 e cs
example : tests check_67d22869f36d_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe0907364
原文节选
第三十六条（节选）　鼓励金融机构创新金融产品和服务方式，为有意愿、有能力的贫困户提供扶贫小额贷款。
政策表述与事项
-/
def check_67d22869f36d_36 : Rule := ⟨"", [.encourage], .none, "金融机构创新金融产品和服务方式，为有意愿、有能力的贫困户提供扶贫小额贷款"⟩
theorem rule_67d22869f36d_36 (e : Evidence) (cs : List Claim) :
    review check_67d22869f36d_36 e cs = .matchesText ↔ applies check_67d22869f36d_36 e cs :=
  matches_iff check_67d22869f36d_36 e cs
example : tests check_67d22869f36d_36 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe0907364
原文节选
第三十七条（节选）　倡导扶贫志愿者行动，组建扶贫志愿者队伍，构建扶贫志愿者服务网络。
政策表述与事项
-/
def check_67d22869f36d_37 : Rule := ⟨"", [.advocate], .none, "扶贫志愿者行动，组建扶贫志愿者队伍，构建扶贫志愿者服务网络"⟩
theorem rule_67d22869f36d_37 (e : Evidence) (cs : List Claim) :
    review check_67d22869f36d_37 e cs = .matchesText ↔ applies check_67d22869f36d_37 e cs :=
  matches_iff check_67d22869f36d_37 e cs
example : tests check_67d22869f36d_37 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3a72f9f4ebd
原文节选
第八条（节选）　鼓励和支持各类市场主体在合法、安全的前提下，参与数据资源开发利用、数字产业化发展、产业数字化转型及数字化治理和服务。
政策表述与事项
-/
def check_377cd21f679c_8 : Rule := ⟨"", [.encourage, .support], .none, "各类市场主体在合法、安全的前提下，参与数据资源开发利用、数字产业化发展、产业数字化转型及数字化治理和服务"⟩
theorem rule_377cd21f679c_8 (e : Evidence) (cs : List Claim) :
    review check_377cd21f679c_8 e cs = .matchesText ↔ applies check_377cd21f679c_8 e cs :=
  matches_iff check_377cd21f679c_8 e cs
example : tests check_377cd21f679c_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3a72f9f4ebd
原文节选
第十四条（节选）　支持数据中心优化建设和升级改造，提升资源利用水平和运行效率；
政策表述与事项
-/
def check_377cd21f679c_14 : Rule := ⟨"", [.support], .none, "数据中心优化建设和升级改造，提升资源利用水平和运行效率"⟩
theorem rule_377cd21f679c_14 (e : Evidence) (cs : List Claim) :
    review check_377cd21f679c_14 e cs = .matchesText ↔ applies check_377cd21f679c_14 e cs :=
  matches_iff check_377cd21f679c_14 e cs
example : tests check_377cd21f679c_14 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902a53450f5263
原文节选
第二十三条（节选）　鼓励聘请健康副校长，协助做好未成年学生卫生健康工作。
政策表述与事项
-/
def check_fdb00678f43a_23 : Rule := ⟨"", [.encourage], .none, "聘请健康副校长，协助做好未成年学生卫生健康工作"⟩
theorem rule_fdb00678f43a_23 (e : Evidence) (cs : List Claim) :
    review check_fdb00678f43a_23 e cs = .matchesText ↔ applies check_fdb00678f43a_23 e cs :=
  matches_iff check_fdb00678f43a_23 e cs
example : tests check_fdb00678f43a_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902a53450f5263
原文节选
第三十一条（节选）　鼓励有关组织和个人在危险水域放置溺水抢救设施，组织志愿者在夏季开展预防溺水巡护活动。
政策表述与事项
-/
def check_fdb00678f43a_31 : Rule := ⟨"", [.encourage], .none, "有关组织和个人在危险水域放置溺水抢救设施，组织志愿者在夏季开展预防溺水巡护活动"⟩
theorem rule_fdb00678f43a_31 (e : Evidence) (cs : List Claim) :
    review check_fdb00678f43a_31 e cs = .matchesText ↔ applies check_fdb00678f43a_31 e cs :=
  matches_iff check_fdb00678f43a_31 e cs
example : tests check_fdb00678f43a_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902a53450f5263
原文节选
第六十二条（节选）　鼓励、支持社会组织和个人开展志愿服务、教育帮扶等活动，为困境未成年人、留守未成年人提供监护指导、权益保护、心理咨询与疏导、生活资助、行为矫治、社会融入、亲情沟通和家庭关系调适等服务。
政策表述与事项
-/
def check_fdb00678f43a_62 : Rule := ⟨"", [.encourage, .support], .none, "社会组织和个人开展志愿服务、教育帮扶等活动，为困境未成年人、留守未成年人提供监护指导、权益保护、心理咨询与疏导、生活资助、行为矫治、社会融入、亲情沟通和家庭关系调适等服务"⟩
theorem rule_fdb00678f43a_62 (e : Evidence) (cs : List Claim) :
    review check_fdb00678f43a_62 e cs = .matchesText ↔ applies check_fdb00678f43a_62 e cs :=
  matches_iff check_fdb00678f43a_62 e cs
example : tests check_fdb00678f43a_62 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fd7b617fb3
原文节选
第三十四条（节选）　支持企业将拥有自主知识产权的关键技术纳入企业标准或者团体标准，推动专利与标准相结合，在标准制定中合理采用新技术，形成拥有自主知识产权的高水平标准体系，实现创新技术转化。
政策表述与事项
-/
def check_e1751eec006a_34 : Rule := ⟨"", [.support], .none, "企业将拥有自主知识产权的关键技术纳入企业标准或者团体标准，推动专利与标准相结合，在标准制定中合理采用新技术，形成拥有自主知识产权的高水平标准体系，实现创新技术转化"⟩
theorem rule_e1751eec006a_34 (e : Evidence) (cs : List Claim) :
    review check_e1751eec006a_34 e cs = .matchesText ↔ applies check_e1751eec006a_34 e cs :=
  matches_iff check_e1751eec006a_34 e cs
example : tests check_e1751eec006a_34 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fd7b617fb3
原文节选
第三十五条（节选）　鼓励企业、企业联盟、技术联盟或者产业组织，遵循技术发展规律，同步推进标准的迭代升级，以科技创新提升标准水平。
政策表述与事项
-/
def check_e1751eec006a_35 : Rule := ⟨"", [.encourage], .none, "企业、企业联盟、技术联盟或者产业组织，遵循技术发展规律，同步推进标准的迭代升级，以科技创新提升标准水平"⟩
theorem rule_e1751eec006a_35 (e : Evidence) (cs : List Claim) :
    review check_e1751eec006a_35 e cs = .matchesText ↔ applies check_e1751eec006a_35 e cs :=
  matches_iff check_e1751eec006a_35 e cs
example : tests check_e1751eec006a_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fd7b617fb3
原文节选
第三十六条（节选）　支持企业通过创新和运用标准推动科技创新、专利应用、品牌推广互动融合，构建技术、专利、标准、品牌联动创新体系，提升核心竞争力。
政策表述与事项
-/
def check_e1751eec006a_36 : Rule := ⟨"", [.support], .none, "企业通过创新和运用标准推动科技创新、专利应用、品牌推广互动融合，构建技术、专利、标准、品牌联动创新体系，提升核心竞争力"⟩
theorem rule_e1751eec006a_36 (e : Evidence) (cs : List Claim) :
    review check_e1751eec006a_36 e cs = .matchesText ↔ applies check_e1751eec006a_36 e cs :=
  matches_iff check_e1751eec006a_36 e cs
example : tests check_e1751eec006a_36 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fd7b617fb3
原文节选
第三十七条（节选）　鼓励企业联盟将战略性新兴技术纳入产业链标准体系，带动产业链上下游标准更新，促进产业升级。
政策表述与事项
-/
def check_e1751eec006a_37 : Rule := ⟨"", [.encourage], .none, "企业联盟将战略性新兴技术纳入产业链标准体系，带动产业链上下游标准更新，促进产业升级"⟩
theorem rule_e1751eec006a_37 (e : Evidence) (cs : List Claim) :
    review check_e1751eec006a_37 e cs = .matchesText ↔ applies check_e1751eec006a_37 e cs :=
  matches_iff check_e1751eec006a_37 e cs
example : tests check_e1751eec006a_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919327a5531b13
原文节选
第六条（节选）　县级以上人民政府鼓励和支持机关、团体、企业事业单位、其他组织以及个人开展档案科学研究与技术创新，促进科技成果在档案收集、整理、保护、利用、信息化建设等方面的转化和应用，推动档案科技进步。
政策表述与事项
-/
def check_072672fd3846_6 : Rule := ⟨"县级以上人民政府", [.encourage, .support], .none, "机关、团体、企业事业单位、其他组织以及个人开展档案科学研究与技术创新，促进科技成果在档案收集、整理、保护、利用、信息化建设等方面的转化和应用，推动档案科技进步"⟩
theorem rule_072672fd3846_6 (e : Evidence) (cs : List Claim) :
    review check_072672fd3846_6 e cs = .matchesText ↔ applies check_072672fd3846_6 e cs :=
  matches_iff check_072672fd3846_6 e cs
example : tests check_072672fd3846_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919327a5531b13
原文节选
第三十九条（节选）　鼓励和支持档案利用服务合作，建立服务联动机制，推进区域档案利用服务一体化、便利化。
政策表述与事项
-/
def check_072672fd3846_39 : Rule := ⟨"", [.encourage, .support], .none, "档案利用服务合作，建立服务联动机制，推进区域档案利用服务一体化、便利化"⟩
theorem rule_072672fd3846_39 (e : Evidence) (cs : List Claim) :
    review check_072672fd3846_39 e cs = .matchesText ↔ applies check_072672fd3846_39 e cs :=
  matches_iff check_072672fd3846_39 e cs
example : tests check_072672fd3846_39 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919327a5531b13
原文节选
第四十五条（节选）　鼓励档案馆和机关、团体、企业事业单位以及其他组织加强红色档案保护利用，开展编纂出版红色档案史料、举办红色档案专题展览、公益讲座、媒体宣传等活动。
政策表述与事项
-/
def check_072672fd3846_45 : Rule := ⟨"", [.encourage], .none, "档案馆和机关、团体、企业事业单位以及其他组织加强红色档案保护利用，开展编纂出版红色档案史料、举办红色档案专题展览、公益讲座、媒体宣传等活动"⟩
theorem rule_072672fd3846_45 (e : Evidence) (cs : List Claim) :
    review check_072672fd3846_45 e cs = .matchesText ↔ applies check_072672fd3846_45 e cs :=
  matches_iff check_072672fd3846_45 e cs
example : tests check_072672fd3846_45 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ddb21b7edc
原文节选
第八条（节选）　鼓励单位和个人参加森林林木火灾保险，提高林业防灾减灾能力和灾后自我救助能力。
政策表述与事项
-/
def check_af5eaa2da33e_8 : Rule := ⟨"", [.encourage], .none, "单位和个人参加森林林木火灾保险，提高林业防灾减灾能力和灾后自我救助能力"⟩
theorem rule_af5eaa2da33e_8 (e : Evidence) (cs : List Claim) :
    review check_af5eaa2da33e_8 e cs = .matchesText ↔ applies check_af5eaa2da33e_8 e cs :=
  matches_iff check_af5eaa2da33e_8 e cs
example : tests check_af5eaa2da33e_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文节选
第三十条（节选）　鼓励和引导现有工业项目入驻工业集聚区。
政策表述与事项
-/
def check_59572cad7cb7_30 : Rule := ⟨"", [.encourage, .guide], .none, "现有工业项目入驻工业集聚区"⟩
theorem rule_59572cad7cb7_30 (e : Evidence) (cs : List Claim) :
    review check_59572cad7cb7_30 e cs = .matchesText ↔ applies check_59572cad7cb7_30 e cs :=
  matches_iff check_59572cad7cb7_30 e cs
example : tests check_59572cad7cb7_30 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff8081819951068f0199516af1670720
原文节选
第九条（节选）　鼓励和支持测绘科学技术创新和进步，开发和采用先进技术、设备和系统，提高测绘水平，推动军民融合，促进测绘成果的推广和应用。
政策表述与事项
-/
def check_8d56befcd458_9 : Rule := ⟨"", [.encourage, .support], .none, "测绘科学技术创新和进步，开发和采用先进技术、设备和系统，提高测绘水平，推动军民融合，促进测绘成果的推广和应用"⟩
theorem rule_8d56befcd458_9 (e : Evidence) (cs : List Claim) :
    review check_8d56befcd458_9 e cs = .matchesText ↔ applies check_8d56befcd458_9 e cs :=
  matches_iff check_8d56befcd458_9 e cs
example : tests check_8d56befcd458_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194024608a42082
原文节选
第八条（节选）　鼓励开展燃气科学技术研究，推广使用安全、节能、高效、环保的燃气新技术、新工艺、新装备、新材料和新产品。
政策表述与事项
-/
def check_1132a22bf4fd_8 : Rule := ⟨"", [.encourage], .none, "开展燃气科学技术研究，推广使用安全、节能、高效、环保的燃气新技术、新工艺、新装备、新材料和新产品"⟩
theorem rule_1132a22bf4fd_8 (e : Evidence) (cs : List Claim) :
    review check_1132a22bf4fd_8 e cs = .matchesText ↔ applies check_1132a22bf4fd_8 e cs :=
  matches_iff check_1132a22bf4fd_8 e cs
example : tests check_1132a22bf4fd_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192acdaa0677fea
原文节选
第七条（节选）　鼓励和支持畜牧业科学技术研究、开发和利用，强化畜牧专业人才培养和引进，加强大数据、人工智能、云计算、物联网等技术在畜牧业的应用，发展畜牧业新质生产力。
政策表述与事项
-/
def check_f4d2cdaac189_7 : Rule := ⟨"", [.encourage, .support], .none, "畜牧业科学技术研究、开发和利用，强化畜牧专业人才培养和引进，加强大数据、人工智能、云计算、物联网等技术在畜牧业的应用，发展畜牧业新质生产力"⟩
theorem rule_f4d2cdaac189_7 (e : Evidence) (cs : List Claim) :
    review check_f4d2cdaac189_7 e cs = .matchesText ↔ applies check_f4d2cdaac189_7 e cs :=
  matches_iff check_f4d2cdaac189_7 e cs
example : tests check_f4d2cdaac189_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192acdaa0677fea
原文节选
第四十五条（节选）　鼓励畜禽屠宰企业建设标准化预冷和低温分割加工车间、配套冷库等设施，配置冷链运输设备。
政策表述与事项
-/
def check_f4d2cdaac189_45 : Rule := ⟨"", [.encourage], .none, "畜禽屠宰企业建设标准化预冷和低温分割加工车间、配套冷库等设施，配置冷链运输设备"⟩
theorem rule_f4d2cdaac189_45 (e : Evidence) (cs : List Claim) :
    review check_f4d2cdaac189_45 e cs = .matchesText ↔ applies check_f4d2cdaac189_45 e cs :=
  matches_iff check_f4d2cdaac189_45 e cs
example : tests check_f4d2cdaac189_45 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180506950253cae
原文节选
第十条（节选）　鼓励企业事业单位、社会组织和个人积极参与多元预防化解矛盾纠纷工作，提供捐助或者志愿服务。
政策表述与事项
-/
def check_2b4ffb3c0643_10 : Rule := ⟨"", [.encourage], .none, "企业事业单位、社会组织和个人积极参与多元预防化解矛盾纠纷工作，提供捐助或者志愿服务"⟩
theorem rule_2b4ffb3c0643_10 (e : Evidence) (cs : List Claim) :
    review check_2b4ffb3c0643_10 e cs = .matchesText ↔ applies check_2b4ffb3c0643_10 e cs :=
  matches_iff check_2b4ffb3c0643_10 e cs
example : tests check_2b4ffb3c0643_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文节选
第五十一条（节选）　鼓励和支持信用服务机构利用大数据等技术开发具有自主知识产权的信用产品，拓展信用应用服务领域，为政府部门、市场主体、社会组织和个人提供多样化、定制化的信用产品服务。
政策表述与事项
-/
def check_d26d6050f7b1_51 : Rule := ⟨"", [.encourage, .support], .none, "信用服务机构利用大数据等技术开发具有自主知识产权的信用产品，拓展信用应用服务领域，为政府部门、市场主体、社会组织和个人提供多样化、定制化的信用产品服务"⟩
theorem rule_d26d6050f7b1_51 (e : Evidence) (cs : List Claim) :
    review check_d26d6050f7b1_51 e cs = .matchesText ↔ applies check_d26d6050f7b1_51 e cs :=
  matches_iff check_d26d6050f7b1_51 e cs
example : tests check_d26d6050f7b1_51 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0499b95062df
原文节选
第三十条（节选）　鼓励和支持志愿服务组织和志愿者参与社会治理，开展矛盾纠纷化解、普法宣传、流浪救助、邻里互助、心理疏导、平安建设等志愿服务。
政策表述与事项
-/
def check_414b8e932f98_30 : Rule := ⟨"", [.encourage, .support], .none, "志愿服务组织和志愿者参与社会治理，开展矛盾纠纷化解、普法宣传、流浪救助、邻里互助、心理疏导、平安建设等志愿服务"⟩
theorem rule_414b8e932f98_30 (e : Evidence) (cs : List Claim) :
    review check_414b8e932f98_30 e cs = .matchesText ↔ applies check_414b8e932f98_30 e cs :=
  matches_iff check_414b8e932f98_30 e cs
example : tests check_414b8e932f98_30 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省社会治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0499b95062df
原文节选
第六十七条（节选）　鼓励市场主体建立健全内部信用管理制度，提升信用管理能力，防范信用风险，参与信用管理示范创建活动。
政策表述与事项
-/
def check_414b8e932f98_67 : Rule := ⟨"", [.encourage], .none, "市场主体建立健全内部信用管理制度，提升信用管理能力，防范信用风险，参与信用管理示范创建活动"⟩
theorem rule_414b8e932f98_67 (e : Evidence) (cs : List Claim) :
    review check_414b8e932f98_67 e cs = .matchesText ↔ applies check_414b8e932f98_67 e cs :=
  matches_iff check_414b8e932f98_67 e cs
example : tests check_414b8e932f98_67 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省禁止和限制不可降解一次性塑料制品规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e0e7157f18
原文节选
第七条（节选）　鼓励公众使用环保布袋、纸袋及其他替代制品，减少使用不可降解一次性塑料制品。
政策表述与事项
-/
def check_ac3f254e8c13_7 : Rule := ⟨"", [.encourage], .none, "公众使用环保布袋、纸袋及其他替代制品，减少使用不可降解一次性塑料制品"⟩
theorem rule_ac3f254e8c13_7 (e : Evidence) (cs : List Claim) :
    review check_ac3f254e8c13_7 e cs = .matchesText ↔ applies check_ac3f254e8c13_7 e cs :=
  matches_iff check_ac3f254e8c13_7 e cs
example : tests check_ac3f254e8c13_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d66f20c27
原文节选
第二十六条（节选）　引导技术开发机构进入企业或企业集团。
政策表述与事项
-/
def check_5f8c0b41b568_26 : Rule := ⟨"", [.guide], .none, "技术开发机构进入企业或企业集团"⟩
theorem rule_5f8c0b41b568_26 (e : Evidence) (cs : List Claim) :
    review check_5f8c0b41b568_26 e cs = .matchesText ↔ applies check_5f8c0b41b568_26 e cs :=
  matches_iff check_5f8c0b41b568_26 e cs
example : tests check_5f8c0b41b568_26 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d66f20c27
原文节选
第三十四条（节选）　鼓励和引导科学技术工作者以多种形式到经济建设第一线工作。
政策表述与事项
-/
def check_5f8c0b41b568_34 : Rule := ⟨"", [.encourage, .guide], .none, "科学技术工作者以多种形式到经济建设第一线工作"⟩
theorem rule_5f8c0b41b568_34 (e : Evidence) (cs : List Claim) :
    review check_5f8c0b41b568_34 e cs = .matchesText ↔ applies check_5f8c0b41b568_34 e cs :=
  matches_iff check_5f8c0b41b568_34 e cs
example : tests check_5f8c0b41b568_34 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省科学院发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182eea8229f010b
原文节选
第四十条（节选）　支持河南省科学院筹建研究型大学，逐步建设成为研究生独立招生单位。
政策表述与事项
-/
def check_beedab703199_40 : Rule := ⟨"", [.support], .none, "河南省科学院筹建研究型大学，逐步建设成为研究生独立招生单位"⟩
theorem rule_beedab703199_40 (e : Evidence) (cs : List Claim) :
    review check_beedab703199_40 e cs = .matchesText ↔ applies check_beedab703199_40 e cs :=
  matches_iff check_beedab703199_40 e cs
example : tests check_beedab703199_40 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a049ca7a77274
原文节选
第二十五条（节选）　鼓励创新储备粮轮换机制，探索改进储备粮管理模式，实现储备粮常储常新。
政策表述与事项
-/
def check_0ff8642d12ef_25 : Rule := ⟨"", [.encourage], .none, "创新储备粮轮换机制，探索改进储备粮管理模式，实现储备粮常储常新"⟩
theorem rule_0ff8642d12ef_25 (e : Evidence) (cs : List Claim) :
    review check_0ff8642d12ef_25 e cs = .matchesText ↔ applies check_0ff8642d12ef_25 e cs :=
  matches_iff check_0ff8642d12ef_25 e cs
example : tests check_0ff8642d12ef_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3ad56714ecb
原文节选
第二十五条（节选）　鼓励装配式建筑采用工程总承包模式，促进设计、生产、施工深度融合。
政策表述与事项
-/
def check_9e22f5844bb1_25 : Rule := ⟨"", [.encourage], .none, "装配式建筑采用工程总承包模式，促进设计、生产、施工深度融合"⟩
theorem rule_9e22f5844bb1_25 (e : Evidence) (cs : List Claim) :
    review check_9e22f5844bb1_25 e cs = .matchesText ↔ applies check_9e22f5844bb1_25 e cs :=
  matches_iff check_9e22f5844bb1_25 e cs
example : tests check_9e22f5844bb1_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed3ad56714ecb
原文节选
第二十六条（节选）　鼓励绿色建筑执行建筑节能提升标准，降低建筑的采暖、制冷、照明、热水能耗。
政策表述与事项
-/
def check_9e22f5844bb1_26 : Rule := ⟨"", [.encourage], .none, "绿色建筑执行建筑节能提升标准，降低建筑的采暖、制冷、照明、热水能耗"⟩
theorem rule_9e22f5844bb1_26 (e : Evidence) (cs : List Claim) :
    review check_9e22f5844bb1_26 e cs = .matchesText ↔ applies check_9e22f5844bb1_26 e cs :=
  matches_iff check_9e22f5844bb1_26 e cs
example : tests check_9e22f5844bb1_26 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70165d0eed8020053
原文节选
第三十二条（节选）　鼓励养老机构与医疗机构合作，促进养老服务与医疗卫生融合发展。
政策表述与事项
-/
def check_74d5716a033c_32 : Rule := ⟨"", [.encourage], .none, "养老机构与医疗机构合作，促进养老服务与医疗卫生融合发展"⟩
theorem rule_74d5716a033c_32 (e : Evidence) (cs : List Claim) :
    review check_74d5716a033c_32 e cs = .matchesText ↔ applies check_74d5716a033c_32 e cs :=
  matches_iff check_74d5716a033c_32 e cs
example : tests check_74d5716a033c_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70165d0eed8020053
原文节选
第三十四条（节选）　鼓励各类社会组织和个人依托社区养老服务设施等资源，为老年人提供生活照料、医疗护理、精神慰藉等养老服务。
政策表述与事项
-/
def check_74d5716a033c_34 : Rule := ⟨"", [.encourage], .none, "各类社会组织和个人依托社区养老服务设施等资源，为老年人提供生活照料、医疗护理、精神慰藉等养老服务"⟩
theorem rule_74d5716a033c_34 (e : Evidence) (cs : List Claim) :
    review check_74d5716a033c_34 e cs = .matchesText ↔ applies check_74d5716a033c_34 e cs :=
  matches_iff check_74d5716a033c_34 e cs
example : tests check_74d5716a033c_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省职业培训条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af9de6dee
原文节选
第二十一条（节选）　鼓励高等院校开展职业技能和就业能力培训，加强就业创业教育和就业指导服务，促进高校毕业生就业创业。
政策表述与事项
-/
def check_04015588d653_21 : Rule := ⟨"", [.encourage], .none, "高等院校开展职业技能和就业能力培训，加强就业创业教育和就业指导服务，促进高校毕业生就业创业"⟩
theorem rule_04015588d653_21 (e : Evidence) (cs : List Claim) :
    review check_04015588d653_21 e cs = .matchesText ↔ applies check_04015588d653_21 e cs :=
  matches_iff check_04015588d653_21 e cs
example : tests check_04015588d653_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省职业培训条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af9de6dee
原文节选
第二十七条（节选）　鼓励职业院校推行学历证书和职业资格证书制度，实行专业设置与产业需求、课程内容与职业标准相衔接。
政策表述与事项
-/
def check_04015588d653_27 : Rule := ⟨"", [.encourage], .none, "职业院校推行学历证书和职业资格证书制度，实行专业设置与产业需求、课程内容与职业标准相衔接"⟩
theorem rule_04015588d653_27 (e : Evidence) (cs : List Claim) :
    review check_04015588d653_27 e cs = .matchesText ↔ applies check_04015588d653_27 e cs :=
  matches_iff check_04015588d653_27 e cs
example : tests check_04015588d653_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省职业培训条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af9de6dee
原文节选
第二十八条（节选）　鼓励劳动者根据就业需求和自身职业发展参加职业技能鉴定或者职业技能等级考核，取得相应的职业资格等证书，按照规定给予补贴。
政策表述与事项
-/
def check_04015588d653_28 : Rule := ⟨"", [.encourage], .none, "劳动者根据就业需求和自身职业发展参加职业技能鉴定或者职业技能等级考核，取得相应的职业资格等证书，按照规定给予补贴"⟩
theorem rule_04015588d653_28 (e : Evidence) (cs : List Claim) :
    review check_04015588d653_28 e cs = .matchesText ↔ applies check_04015588d653_28 e cs :=
  matches_iff check_04015588d653_28 e cs
example : tests check_04015588d653_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dc5a4e9016c
原文节选
第十八条（节选）　支持企业、学校、科研机构面向产业园区和重点行业、领域建设区域产教联合体、行业产教融合共同体等，共同开展人才培养、教学改革、科研攻关、技术研发和成果转化等，推动职业教育高质量发展。
政策表述与事项
-/
def check_c0c90a627d25_18 : Rule := ⟨"", [.support], .none, "企业、学校、科研机构面向产业园区和重点行业、领域建设区域产教联合体、行业产教融合共同体等，共同开展人才培养、教学改革、科研攻关、技术研发和成果转化等，推动职业教育高质量发展"⟩
theorem rule_c0c90a627d25_18 (e : Evidence) (cs : List Claim) :
    review check_c0c90a627d25_18 e cs = .matchesText ↔ applies check_c0c90a627d25_18 e cs :=
  matches_iff check_c0c90a627d25_18 e cs
example : tests check_c0c90a627d25_18 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0e39c738a0
原文节选
第三十三条（节选）　鼓励和支持有条件的地区和单位建设集雨水窖、水池、水塘等蓄水工程或者设施，适时拦蓄雨洪水，增加有效水源。
政策表述与资格
-/
def check_4e4c26197269_33 : Rule := ⟨"", [.encourage, .support], .qualification "有条件的", "地区和单位建设集雨水窖、水池、水塘等蓄水工程或者设施，适时拦蓄雨洪水，增加有效水源"⟩
theorem rule_4e4c26197269_33 (e : Evidence) (cs : List Claim) :
    review check_4e4c26197269_33 e cs = .matchesText ↔ applies check_4e4c26197269_33 e cs :=
  matches_iff check_4e4c26197269_33 e cs
example : tests check_4e4c26197269_33 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0e39c738a0
原文节选
第三十五条（节选）　鼓励已经建成的工业园区开展以节水为重点内容的转型升级和循环化改造，促进企业间串联用水、分质用水，一水多用和循环利用。
政策表述与事项
-/
def check_4e4c26197269_35 : Rule := ⟨"", [.encourage], .none, "已经建成的工业园区开展以节水为重点内容的转型升级和循环化改造，促进企业间串联用水、分质用水，一水多用和循环利用"⟩
theorem rule_4e4c26197269_35 (e : Evidence) (cs : List Claim) :
    review check_4e4c26197269_35 e cs = .matchesText ↔ applies check_4e4c26197269_35 e cs :=
  matches_iff check_4e4c26197269_35 e cs
example : tests check_4e4c26197269_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe4cb7368
原文节选
第二十三条（节选）　鼓励园区采用热电冷联产、能源梯级利用、分布式能源等技术，提高能源综合利用率。
政策表述与事项
-/
def check_2c3736ee30c7_23 : Rule := ⟨"", [.encourage], .none, "园区采用热电冷联产、能源梯级利用、分布式能源等技术，提高能源综合利用率"⟩
theorem rule_2c3736ee30c7_23 (e : Evidence) (cs : List Claim) :
    review check_2c3736ee30c7_23 e cs = .matchesText ↔ applies check_2c3736ee30c7_23 e cs :=
  matches_iff check_2c3736ee30c7_23 e cs
example : tests check_2c3736ee30c7_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe4cb7368
原文节选
第三十四条（节选）　鼓励用能单位采用高效、节能的锅炉、窑炉、变压器、电动机、风机、泵类等设备和照明器具、电器等产品，采用热电联产、余热余压利用、煤炭清洁高效利用以及先进的用能监测和控制等技术。
政策表述与事项
-/
def check_2c3736ee30c7_34 : Rule := ⟨"", [.encourage], .none, "用能单位采用高效、节能的锅炉、窑炉、变压器、电动机、风机、泵类等设备和照明器具、电器等产品，采用热电联产、余热余压利用、煤炭清洁高效利用以及先进的用能监测和控制等技术"⟩
theorem rule_2c3736ee30c7_34 (e : Evidence) (cs : List Claim) :
    review check_2c3736ee30c7_34 e cs = .matchesText ↔ applies check_2c3736ee30c7_34 e cs :=
  matches_iff check_2c3736ee30c7_34 e cs
example : tests check_2c3736ee30c7_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe4cb7368
原文节选
第三十八条（节选）　鼓励和引导社会资金投资节能领域，促进节能技术改造。
政策表述与事项
-/
def check_2c3736ee30c7_38 : Rule := ⟨"", [.encourage, .guide], .none, "社会资金投资节能领域，促进节能技术改造"⟩
theorem rule_2c3736ee30c7_38 (e : Evidence) (cs : List Claim) :
    review check_2c3736ee30c7_38 e cs = .matchesText ↔ applies check_2c3736ee30c7_38 e cs :=
  matches_iff check_2c3736ee30c7_38 e cs
example : tests check_2c3736ee30c7_38 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe4cb7368
原文节选
第四十一条（节选）　鼓励用能单位与行业内能源效率先进的单位进行对标，调整用能结构、加快节能改造、强化节能管理，提高能源利用效率。
政策表述与事项
-/
def check_2c3736ee30c7_41 : Rule := ⟨"", [.encourage], .none, "用能单位与行业内能源效率先进的单位进行对标，调整用能结构、加快节能改造、强化节能管理，提高能源利用效率"⟩
theorem rule_2c3736ee30c7_41 (e : Evidence) (cs : List Claim) :
    review check_2c3736ee30c7_41 e cs = .matchesText ↔ applies check_2c3736ee30c7_41 e cs :=
  matches_iff check_2c3736ee30c7_41 e cs
example : tests check_2c3736ee30c7_41 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省豫剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8825e5a1d10
原文节选
第十九条（节选）　支持高等院校和职业学校开设与豫剧艺术表演、艺术创作和艺术管理等相关的专业，完善豫剧相关人才培养体系。
政策表述与事项
-/
def check_53b46cfad359_19 : Rule := ⟨"", [.support], .none, "高等院校和职业学校开设与豫剧艺术表演、艺术创作和艺术管理等相关的专业，完善豫剧相关人才培养体系"⟩
theorem rule_53b46cfad359_19 (e : Evidence) (cs : List Claim) :
    review check_53b46cfad359_19 e cs = .matchesText ↔ applies check_53b46cfad359_19 e cs :=
  matches_iff check_53b46cfad359_19 e cs
example : tests check_53b46cfad359_19 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省豫剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8825e5a1d10
原文节选
第二十条（节选）　支持符合条件的豫剧表演团体与专业院校、科研机构和社会团体合作，通过委托培养、短期培训和合作办学等形式开展人才培养，共建教学实践基地。
政策表述与资格
-/
def check_53b46cfad359_20 : Rule := ⟨"", [.support], .qualification "符合条件的", "豫剧表演团体与专业院校、科研机构和社会团体合作，通过委托培养、短期培训和合作办学等形式开展人才培养，共建教学实践基地"⟩
theorem rule_53b46cfad359_20 (e : Evidence) (cs : List Claim) :
    review check_53b46cfad359_20 e cs = .matchesText ↔ applies check_53b46cfad359_20 e cs :=
  matches_iff check_53b46cfad359_20 e cs
example : tests check_53b46cfad359_20 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《河南省豫剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8825e5a1d10
原文节选
第二十九条（节选）　鼓励和引导社会资本参与豫剧保护传承发展工作。
政策表述与事项
-/
def check_53b46cfad359_29 : Rule := ⟨"", [.encourage, .guide], .none, "社会资本参与豫剧保护传承发展工作"⟩
theorem rule_53b46cfad359_29 (e : Evidence) (cs : List Claim) :
    review check_53b46cfad359_29 e cs = .matchesText ↔ applies check_53b46cfad359_29 e cs :=
  matches_iff check_53b46cfad359_29 e cs
example : tests check_53b46cfad359_29 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省进城务工人员权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0e529330d2
原文节选
第十二条（节选）　鼓励和支持务工人员参加职业技能鉴定，获取国家职业资格证书。
政策表述与事项
-/
def check_22cf6d0080c0_12 : Rule := ⟨"", [.encourage, .support], .none, "务工人员参加职业技能鉴定，获取国家职业资格证书"⟩
theorem rule_22cf6d0080c0_12 (e : Evidence) (cs : List Claim) :
    review check_22cf6d0080c0_12 e cs = .matchesText ↔ applies check_22cf6d0080c0_12 e cs :=
  matches_iff check_22cf6d0080c0_12 e cs
example : tests check_22cf6d0080c0_12 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966b13010d266e
原文节选
第三十八条（节选）　鼓励道路旅客运输站（场）在符合国土空间规划以及保障道路客运基本服务功能的前提下实施用地综合开发，拓展旅游集散、邮政快递、物流等服务功能。
政策表述与事项
-/
def check_aaf8dcfed04b_38 : Rule := ⟨"", [.encourage], .none, "道路旅客运输站（场）在符合国土空间规划以及保障道路客运基本服务功能的前提下实施用地综合开发，拓展旅游集散、邮政快递、物流等服务功能"⟩
theorem rule_aaf8dcfed04b_38 (e : Evidence) (cs : List Claim) :
    review check_aaf8dcfed04b_38 e cs = .matchesText ↔ applies check_aaf8dcfed04b_38 e cs :=
  matches_iff check_aaf8dcfed04b_38 e cs
example : tests check_aaf8dcfed04b_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b67eb1e2e25e5
原文节选
第四十六条（节选）　鼓励邮政企业、快递企业提供多样化商业保险保障，有效防范和化解职业伤害风险。
政策表述与事项
-/
def check_4bce119aadf3_46 : Rule := ⟨"", [.encourage], .none, "邮政企业、快递企业提供多样化商业保险保障，有效防范和化解职业伤害风险"⟩
theorem rule_4bce119aadf3_46 (e : Evidence) (cs : List Claim) :
    review check_4bce119aadf3_46 e cs = .matchesText ↔ applies check_4bce119aadf3_46 e cs :=
  matches_iff check_4bce119aadf3_46 e cs
example : tests check_4bce119aadf3_46 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省露天矿山综合治理和生态修复条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5efc4a013f4
原文节选
第二十九条（节选）　支持法律规定的机关、社会组织依法对有关责任主体不履行露天矿山生态保护和修复责任，损害社会公共利益的行为提起公益诉讼。
政策表述与事项
-/
def check_b8bf1e4c36dc_29 : Rule := ⟨"", [.support], .none, "法律规定的机关、社会组织依法对有关责任主体不履行露天矿山生态保护和修复责任，损害社会公共利益的行为提起公益诉讼"⟩
theorem rule_b8bf1e4c36dc_29 (e : Evidence) (cs : List Claim) :
    review check_b8bf1e4c36dc_29 e cs = .matchesText ↔ applies check_b8bf1e4c36dc_29 e cs :=
  matches_iff check_b8bf1e4c36dc_29 e cs
example : tests check_b8bf1e4c36dc_29 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec00542bb2
原文节选
第四十一条（节选）　鼓励公民、法人和其他组织将其所有的非物质文化遗产资料和实物捐赠给公共文化机构收藏，或者委托公共文化机构保管、展出。
政策表述与事项
-/
def check_29e69fa4323d_41 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织将其所有的非物质文化遗产资料和实物捐赠给公共文化机构收藏，或者委托公共文化机构保管、展出"⟩
theorem rule_29e69fa4323d_41 (e : Evidence) (cs : List Claim) :
    review check_29e69fa4323d_41 e cs = .matchesText ↔ applies check_29e69fa4323d_41 e cs :=
  matches_iff check_29e69fa4323d_41 e cs
example : tests check_29e69fa4323d_41 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省革命文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b408344986f31
原文节选
第三十三条（节选）　鼓励文物研究机构、博物馆、纪念馆、档案馆与高等院校、科研机构合作开展革命文物领域课题研究，建设革命文物协同研究中心。
政策表述与事项
-/
def check_79fafb9e3bc0_33 : Rule := ⟨"", [.encourage], .none, "文物研究机构、博物馆、纪念馆、档案馆与高等院校、科研机构合作开展革命文物领域课题研究，建设革命文物协同研究中心"⟩
theorem rule_79fafb9e3bc0_33 (e : Evidence) (cs : List Claim) :
    review check_79fafb9e3bc0_33 e cs = .matchesText ↔ applies check_79fafb9e3bc0_33 e cs :=
  matches_iff check_79fafb9e3bc0_33 e cs
example : tests check_79fafb9e3bc0_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省革命文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b408344986f31
原文节选
第三十四条（节选）　鼓励革命文物保护单位、革命博物馆、革命纪念馆、档案馆等建设富有特色的革命传统教育、爱国主义教育、青少年思想道德教育、法治宣传教育基地，开展传承弘扬革命精神的主题教育活动。
政策表述与事项
-/
def check_79fafb9e3bc0_34 : Rule := ⟨"", [.encourage], .none, "革命文物保护单位、革命博物馆、革命纪念馆、档案馆等建设富有特色的革命传统教育、爱国主义教育、青少年思想道德教育、法治宣传教育基地，开展传承弘扬革命精神的主题教育活动"⟩
theorem rule_79fafb9e3bc0_34 (e : Evidence) (cs : List Claim) :
    review check_79fafb9e3bc0_34 e cs = .matchesText ↔ applies check_79fafb9e3bc0_34 e cs :=
  matches_iff check_79fafb9e3bc0_34 e cs
example : tests check_79fafb9e3bc0_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省革命文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b408344986f31
原文节选
第三十五条（节选）　鼓励革命博物馆、革命纪念馆展陈提升改造，合理运用数字化等现代科技手段，增强革命文物陈列展览的互动性和体验性。
政策表述与事项
-/
def check_79fafb9e3bc0_35 : Rule := ⟨"", [.encourage], .none, "革命博物馆、革命纪念馆展陈提升改造，合理运用数字化等现代科技手段，增强革命文物陈列展览的互动性和体验性"⟩
theorem rule_79fafb9e3bc0_35 (e : Evidence) (cs : List Claim) :
    review check_79fafb9e3bc0_35 e cs = .matchesText ↔ applies check_79fafb9e3bc0_35 e cs :=
  matches_iff check_79fafb9e3bc0_35 e cs
example : tests check_79fafb9e3bc0_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省革命老区振兴发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b333cbaad06f4
原文节选
第二十五条（节选）　支持革命老区发展职业教育和职业技能培训，健全完善创业培训、创业担保贷款、创业孵化、创业辅导等创业扶持体系；
政策表述与事项
-/
def check_55b46a71c163_25 : Rule := ⟨"", [.support], .none, "革命老区发展职业教育和职业技能培训，健全完善创业培训、创业担保贷款、创业孵化、创业辅导等创业扶持体系"⟩
theorem rule_55b46a71c163_25 (e : Evidence) (cs : List Claim) :
    review check_55b46a71c163_25 e cs = .matchesText ↔ applies check_55b46a71c163_25 e cs :=
  matches_iff check_55b46a71c163_25 e cs
example : tests check_55b46a71c163_25 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5c8a103124d
原文节选
第九条（节选）　鼓励、引导国内外市场主体按照特许经营的方式依法投资建设高速公路。
政策表述与事项
-/
def check_36a9e4726305_9 : Rule := ⟨"", [.encourage, .guide], .none, "国内外市场主体按照特许经营的方式依法投资建设高速公路"⟩
theorem rule_36a9e4726305_9 (e : Evidence) (cs : List Claim) :
    review check_36a9e4726305_9 e cs = .matchesText ↔ applies check_36a9e4726305_9 e cs :=
  matches_iff check_36a9e4726305_9 e cs
example : tests check_36a9e4726305_9 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5c8a103124d
原文节选
第四十五条（节选）　支持依托高速公路建设现代物流绿色通道，在工业园区、产业园区、物流园区、机场、码头等开通高速公路延伸通道，在重要物流节点增加货物运输车辆通道，提高通行效率。
政策表述与事项
-/
def check_36a9e4726305_45 : Rule := ⟨"", [.support], .none, "依托高速公路建设现代物流绿色通道，在工业园区、产业园区、物流园区、机场、码头等开通高速公路延伸通道，在重要物流节点增加货物运输车辆通道，提高通行效率"⟩
theorem rule_36a9e4726305_45 (e : Evidence) (cs : List Claim) :
    review check_36a9e4726305_45 e cs = .matchesText ↔ applies check_36a9e4726305_45 e cs :=
  matches_iff check_36a9e4726305_45 e cs
example : tests check_36a9e4726305_45 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《河南省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5f564a614e8
原文节选
第七条（节选）　鼓励和倡导社会组织、个人等社会力量以慈善捐赠、志愿服务等方式开展河道保护治理公益活动。
政策表述与事项
-/
def check_af5bc69ebd3e_7 : Rule := ⟨"", [.encourage, .advocate], .none, "社会组织、个人等社会力量以慈善捐赠、志愿服务等方式开展河道保护治理公益活动"⟩
theorem rule_af5bc69ebd3e_7 (e : Evidence) (cs : List Claim) :
    review check_af5bc69ebd3e_7 e cs = .matchesText ↔ applies check_af5bc69ebd3e_7 e cs :=
  matches_iff check_af5bc69ebd3e_7 e cs
example : tests check_af5bc69ebd3e_7 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《漯河市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f446153205cb6
原文节选
第七条（节选）　鼓励运用物联网、人工智能和大数据技术等现代科技手段，提升居民住宅区消防安全管理水平。
政策表述与事项
-/
def check_0c1eaaead68c_7 : Rule := ⟨"", [.encourage], .none, "运用物联网、人工智能和大数据技术等现代科技手段，提升居民住宅区消防安全管理水平"⟩
theorem rule_0c1eaaead68c_7 (e : Evidence) (cs : List Claim) :
    review check_0c1eaaead68c_7 e cs = .matchesText ↔ applies check_0c1eaaead68c_7 e cs :=
  matches_iff check_0c1eaaead68c_7 e cs
example : tests check_0c1eaaead68c_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《漯河市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f446153205cb6
原文节选
第十五条（节选）　支持在城市更新中提升完善老旧居民住宅区的共用消防安全条件，在居民住宅楼的共用部位、场所配置消防器材，安装火灾应急广播、简易喷淋装置等。
政策表述与事项
-/
def check_0c1eaaead68c_15 : Rule := ⟨"", [.support], .none, "在城市更新中提升完善老旧居民住宅区的共用消防安全条件，在居民住宅楼的共用部位、场所配置消防器材，安装火灾应急广播、简易喷淋装置等"⟩
theorem rule_0c1eaaead68c_15 (e : Evidence) (cs : List Claim) :
    review check_0c1eaaead68c_15 e cs = .matchesText ↔ applies check_0c1eaaead68c_15 e cs :=
  matches_iff check_0c1eaaead68c_15 e cs
example : tests check_0c1eaaead68c_15 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第三十一条（节选）　鼓励跨国公司在实验区建立区域总部和研发中心，建立整合贸易、物流、结算等功能的营运中心。
政策表述与事项
-/
def check_06a9b1e47c9b_31 : Rule := ⟨"", [.encourage], .none, "跨国公司在实验区建立区域总部和研发中心，建立整合贸易、物流、结算等功能的营运中心"⟩
theorem rule_06a9b1e47c9b_31 (e : Evidence) (cs : List Claim) :
    review check_06a9b1e47c9b_31 e cs = .matchesText ↔ applies check_06a9b1e47c9b_31 e cs :=
  matches_iff check_06a9b1e47c9b_31 e cs
example : tests check_06a9b1e47c9b_31 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第三十五条（节选）　支持实验区内企业充分利用多层次资本市场，在境内、境外资本市场上市或者挂牌。
政策表述与事项
-/
def check_06a9b1e47c9b_35 : Rule := ⟨"", [.support], .none, "实验区内企业充分利用多层次资本市场，在境内、境外资本市场上市或者挂牌"⟩
theorem rule_06a9b1e47c9b_35 (e : Evidence) (cs : List Claim) :
    review check_06a9b1e47c9b_35 e cs = .matchesText ↔ applies check_06a9b1e47c9b_35 e cs :=
  matches_iff check_06a9b1e47c9b_35 e cs
example : tests check_06a9b1e47c9b_35 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第三十六条（节选）　支持在实验区设立从事信托、期货投资、融资担保、小额贷款、商业保理等业务的金融机构，为创新创业提供金融服务。
政策表述与事项
-/
def check_06a9b1e47c9b_36 : Rule := ⟨"", [.support], .none, "在实验区设立从事信托、期货投资、融资担保、小额贷款、商业保理等业务的金融机构，为创新创业提供金融服务"⟩
theorem rule_06a9b1e47c9b_36 (e : Evidence) (cs : List Claim) :
    review check_06a9b1e47c9b_36 e cs = .matchesText ↔ applies check_06a9b1e47c9b_36 e cs :=
  matches_iff check_06a9b1e47c9b_36 e cs
example : tests check_06a9b1e47c9b_36 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第四十三条（节选）　支持郑州新郑国际机场扩大航权，并与国际枢纽机场建立货运联盟。
政策表述与事项
-/
def check_06a9b1e47c9b_43 : Rule := ⟨"", [.support], .none, "郑州新郑国际机场扩大航权，并与国际枢纽机场建立货运联盟"⟩
theorem rule_06a9b1e47c9b_43 (e : Evidence) (cs : List Claim) :
    review check_06a9b1e47c9b_43 e cs = .matchesText ↔ applies check_06a9b1e47c9b_43 e cs :=
  matches_iff check_06a9b1e47c9b_43 e cs
example : tests check_06a9b1e47c9b_43 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第五十二条（节选）　鼓励境内外人力资源服务机构参与实验区人才资源开发，提供市场化、专业化、个性化和多样化的服务。
政策表述与事项
-/
def check_06a9b1e47c9b_52 : Rule := ⟨"", [.encourage], .none, "境内外人力资源服务机构参与实验区人才资源开发，提供市场化、专业化、个性化和多样化的服务"⟩
theorem rule_06a9b1e47c9b_52 (e : Evidence) (cs : List Claim) :
    review check_06a9b1e47c9b_52 e cs = .matchesText ↔ applies check_06a9b1e47c9b_52 e cs :=
  matches_iff check_06a9b1e47c9b_52 e cs
example : tests check_06a9b1e47c9b_52 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《郑州航空港经济综合实验区条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c90d542c33
原文节选
第五十九条（节选）　支持行业协会、商会以及商事纠纷专业调解机构等参与实验区商事纠纷调解，发挥其争议解决作用。
政策表述与事项
-/
def check_06a9b1e47c9b_59 : Rule := ⟨"", [.support], .none, "行业协会、商会以及商事纠纷专业调解机构等参与实验区商事纠纷调解，发挥其争议解决作用"⟩
theorem rule_06a9b1e47c9b_59 (e : Evidence) (cs : List Claim) :
    review check_06a9b1e47c9b_59 e cs = .matchesText ↔ applies check_06a9b1e47c9b_59 e cs :=
  matches_iff check_06a9b1e47c9b_59 e cs
example : tests check_06a9b1e47c9b_59 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第十九条（节选）　鼓励、引导企业和社会力量增加基础研究投入，构建基础研究多元化投入机制。
政策表述与事项
-/
def check_031ee4911312_19 : Rule := ⟨"", [.encourage, .guide], .none, "企业和社会力量增加基础研究投入，构建基础研究多元化投入机制"⟩
theorem rule_031ee4911312_19 (e : Evidence) (cs : List Claim) :
    review check_031ee4911312_19 e cs = .matchesText ↔ applies check_031ee4911312_19 e cs :=
  matches_iff check_031ee4911312_19 e cs
example : tests check_031ee4911312_19 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第二十条（节选）　鼓励和引导企业加大研究开发投入，开展技术创新。
政策表述与事项
-/
def check_031ee4911312_20 : Rule := ⟨"", [.encourage, .guide], .none, "企业加大研究开发投入，开展技术创新"⟩
theorem rule_031ee4911312_20 (e : Evidence) (cs : List Claim) :
    review check_031ee4911312_20 e cs = .matchesText ↔ applies check_031ee4911312_20 e cs :=
  matches_iff check_031ee4911312_20 e cs
example : tests check_031ee4911312_20 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第二十二条（节选）　支持自主创新示范区采取多种模式引进培育高端新型研发机构，开展共性和关键技术研发，实现创新成果转化应用。
政策表述与事项
-/
def check_031ee4911312_22 : Rule := ⟨"", [.support], .none, "自主创新示范区采取多种模式引进培育高端新型研发机构，开展共性和关键技术研发，实现创新成果转化应用"⟩
theorem rule_031ee4911312_22 (e : Evidence) (cs : List Claim) :
    review check_031ee4911312_22 e cs = .matchesText ↔ applies check_031ee4911312_22 e cs :=
  matches_iff check_031ee4911312_22 e cs
example : tests check_031ee4911312_22 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第二十四条（节选）　支持企业、高等院校、科研机构、新型研发机构以及其他组织和个人在自主创新示范区内设立科技企业孵化器、众创空间、大学科技园、星创天地等创新创业载体，健全孵化服务功能。
政策表述与事项
-/
def check_031ee4911312_24 : Rule := ⟨"", [.support], .none, "企业、高等院校、科研机构、新型研发机构以及其他组织和个人在自主创新示范区内设立科技企业孵化器、众创空间、大学科技园、星创天地等创新创业载体，健全孵化服务功能"⟩
theorem rule_031ee4911312_24 (e : Evidence) (cs : List Claim) :
    review check_031ee4911312_24 e cs = .matchesText ↔ applies check_031ee4911312_24 e cs :=
  matches_iff check_031ee4911312_24 e cs
example : tests check_031ee4911312_24 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《郑洛新国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c44a1912043c
原文节选
第四十六条（节选）　鼓励境内外市场主体在自主创新示范区设立风险投资机构，依法合规开展创新创业风险投资活动。
政策表述与事项
-/
def check_031ee4911312_46 : Rule := ⟨"", [.encourage], .none, "境内外市场主体在自主创新示范区设立风险投资机构，依法合规开展创新创业风险投资活动"⟩
theorem rule_031ee4911312_46 (e : Evidence) (cs : List Claim) :
    review check_031ee4911312_46 e cs = .matchesText ↔ applies check_031ee4911312_46 e cs :=
  matches_iff check_031ee4911312_46 e cs
example : tests check_031ee4911312_46 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第二十四条（节选）　支持自贸试验区内法人和非法人组织通过并购、参股、股权投资等形式开展境外投资合作，探索建立境外投资会商制度。
政策表述与事项
-/
def check_614625c854e5_24 : Rule := ⟨"", [.support], .none, "自贸试验区内法人和非法人组织通过并购、参股、股权投资等形式开展境外投资合作，探索建立境外投资会商制度"⟩
theorem rule_614625c854e5_24 (e : Evidence) (cs : List Claim) :
    review check_614625c854e5_24 e cs = .matchesText ↔ applies check_614625c854e5_24 e cs :=
  matches_iff check_614625c854e5_24 e cs
example : tests check_614625c854e5_24 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第二十七条（节选）　支持各类金融机构根据国家规定，在自贸试验区进行组织体系和金融产品、业务、服务以及风险管理等方面的创新。
政策表述与事项
-/
def check_614625c854e5_27 : Rule := ⟨"", [.support], .none, "各类金融机构根据国家规定，在自贸试验区进行组织体系和金融产品、业务、服务以及风险管理等方面的创新"⟩
theorem rule_614625c854e5_27 (e : Evidence) (cs : List Claim) :
    review check_614625c854e5_27 e cs = .matchesText ↔ applies check_614625c854e5_27 e cs :=
  matches_iff check_614625c854e5_27 e cs
example : tests check_614625c854e5_27 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第三十二条（节选）　支持自贸试验区内保险公司或者分支机构开展国际物流、国际贸易等重点产业责任保险、信用保险、融资租赁保险、关税保证保险，推动涉农保险业务以及跨境人民币结算再保险业务。
政策表述与事项
-/
def check_614625c854e5_32 : Rule := ⟨"", [.support], .none, "自贸试验区内保险公司或者分支机构开展国际物流、国际贸易等重点产业责任保险、信用保险、融资租赁保险、关税保证保险，推动涉农保险业务以及跨境人民币结算再保险业务"⟩
theorem rule_614625c854e5_32 (e : Evidence) (cs : List Claim) :
    review check_614625c854e5_32 e cs = .matchesText ↔ applies check_614625c854e5_32 e cs :=
  matches_iff check_614625c854e5_32 e cs
example : tests check_614625c854e5_32 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第三十七条（节选）　支持在自贸试验区建设专属物流园，完善与其他地区集疏运体系和保税物流网络。
政策表述与事项
-/
def check_614625c854e5_37 : Rule := ⟨"", [.support], .none, "在自贸试验区建设专属物流园，完善与其他地区集疏运体系和保税物流网络"⟩
theorem rule_614625c854e5_37 (e : Evidence) (cs : List Claim) :
    review check_614625c854e5_37 e cs = .matchesText ↔ applies check_614625c854e5_37 e cs :=
  matches_iff check_614625c854e5_37 e cs
example : tests check_614625c854e5_37 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第四十五条（节选）　支持文化数字出版，促进实体和网上版权交易。
政策表述与事项
-/
def check_614625c854e5_45 : Rule := ⟨"", [.support], .none, "文化数字出版，促进实体和网上版权交易"⟩
theorem rule_614625c854e5_45 (e : Evidence) (cs : List Claim) :
    review check_614625c854e5_45 e cs = .matchesText ↔ applies check_614625c854e5_45 e cs :=
  matches_iff check_614625c854e5_45 e cs
example : tests check_614625c854e5_45 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第五十五条（节选）　鼓励自贸试验区内企业申请国际通行的环境和能源管理体系标准认证，采用先进生产工艺和技术，节约能源，减少污染物和温室气体排放。
政策表述与事项
-/
def check_614625c854e5_55 : Rule := ⟨"", [.encourage], .none, "自贸试验区内企业申请国际通行的环境和能源管理体系标准认证，采用先进生产工艺和技术，节约能源，减少污染物和温室气体排放"⟩
theorem rule_614625c854e5_55 (e : Evidence) (cs : List Claim) :
    review check_614625c854e5_55 e cs = .matchesText ↔ applies check_614625c854e5_55 e cs :=
  matches_iff check_614625c854e5_55 e cs
example : tests check_614625c854e5_55 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（陕西）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f63da26e2469d
原文节选
第六十八条（节选）　鼓励行业协会、商会以及商事纠纷专业调解机构等参与自贸试验区商事纠纷调解，及时化解纠纷。
政策表述与事项
-/
def check_614625c854e5_68 : Rule := ⟨"", [.encourage], .none, "行业协会、商会以及商事纠纷专业调解机构等参与自贸试验区商事纠纷调解，及时化解纠纷"⟩
theorem rule_614625c854e5_68 (e : Evidence) (cs : List Claim) :
    review check_614625c854e5_68 e cs = .matchesText ↔ applies check_614625c854e5_68 e cs :=
  matches_iff check_614625c854e5_68 e cs
example : tests check_614625c854e5_68 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省专利条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b7ec7b31242
原文节选
第十六条（节选）　鼓励高等院校、科研机构和个人以专利权参与企业技术改造，或者以专利权作价出资参与创办企业等方式实施专利技术产业化，其所占企业股份比例，由投资各方依法约定。
政策表述与事项
-/
def check_f7f5119d8a14_16 : Rule := ⟨"", [.encourage], .none, "高等院校、科研机构和个人以专利权参与企业技术改造，或者以专利权作价出资参与创办企业等方式实施专利技术产业化，其所占企业股份比例，由投资各方依法约定"⟩
theorem rule_f7f5119d8a14_16 (e : Evidence) (cs : List Claim) :
    review check_f7f5119d8a14_16 e cs = .matchesText ↔ applies check_f7f5119d8a14_16 e cs :=
  matches_iff check_f7f5119d8a14_16 e cs
example : tests check_f7f5119d8a14_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省专利条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b7ec7b31242
原文节选
第四十二条（节选）　鼓励地方、企业、行业协会建立专利区域性、专业性维权组织和保护联盟，组织企业在对外贸易中开展集体维权，形成多元化的维权援助机制。
政策表述与事项
-/
def check_f7f5119d8a14_42 : Rule := ⟨"", [.encourage], .none, "地方、企业、行业协会建立专利区域性、专业性维权组织和保护联盟，组织企业在对外贸易中开展集体维权，形成多元化的维权援助机制"⟩
theorem rule_f7f5119d8a14_42 (e : Evidence) (cs : List Claim) :
    review check_f7f5119d8a14_42 e cs = .matchesText ↔ applies check_f7f5119d8a14_42 e cs :=
  matches_iff check_f7f5119d8a14_42 e cs
example : tests check_f7f5119d8a14_42 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c2d47cb926ff
原文节选
第九条（节选）　鼓励和支持中医药机构、学术团体及专业技术人员采取多种形式，开展省内外合作与交流。
政策表述与事项
-/
def check_c552c996af78_9 : Rule := ⟨"", [.encourage, .support], .none, "中医药机构、学术团体及专业技术人员采取多种形式，开展省内外合作与交流"⟩
theorem rule_c552c996af78_9 (e : Evidence) (cs : List Claim) :
    review check_c552c996af78_9 e cs = .matchesText ↔ applies check_c552c996af78_9 e cs :=
  matches_iff check_c552c996af78_9 e cs
example : tests check_c552c996af78_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c2d47cb926ff
原文节选
第十三条（节选）　支持社会力量投资中医药事业，举办中医医疗机构、中医养生保健机构。
政策表述与事项
-/
def check_c552c996af78_13 : Rule := ⟨"", [.support], .none, "社会力量投资中医药事业，举办中医医疗机构、中医养生保健机构"⟩
theorem rule_c552c996af78_13 (e : Evidence) (cs : List Claim) :
    review check_c552c996af78_13 e cs = .matchesText ↔ applies check_c552c996af78_13 e cs :=
  matches_iff check_c552c996af78_13 e cs
example : tests check_c552c996af78_13 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c2d47cb926ff
原文节选
第五十一条（节选）　鼓励本省援外医疗项目与中医药健康服务相结合，宣传中医药文化，推广中医药适宜技术，推介中医药产品。
政策表述与事项
-/
def check_c552c996af78_51 : Rule := ⟨"", [.encourage], .none, "本省援外医疗项目与中医药健康服务相结合，宣传中医药文化，推广中医药适宜技术，推介中医药产品"⟩
theorem rule_c552c996af78_51 (e : Evidence) (cs : List Claim) :
    review check_c552c996af78_51 e cs = .matchesText ↔ applies check_c552c996af78_51 e cs :=
  matches_iff check_c552c996af78_51 e cs
example : tests check_c552c996af78_51 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd3ee433bc9
原文节选
第四条（节选）　鼓励、支持和引导企业事业单位、人民团体、社会组织和个人等通过多种方式参与、服务乡村振兴。
政策表述与事项
-/
def check_7d7d74c86e4d_4 : Rule := ⟨"", [.encourage, .support, .guide], .none, "企业事业单位、人民团体、社会组织和个人等通过多种方式参与、服务乡村振兴"⟩
theorem rule_7d7d74c86e4d_4 (e : Evidence) (cs : List Claim) :
    review check_7d7d74c86e4d_4 e cs = .matchesText ↔ applies check_7d7d74c86e4d_4 e cs :=
  matches_iff check_7d7d74c86e4d_4 e cs
example : tests check_7d7d74c86e4d_4 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434740dc67e91
原文节选
第十五条（节选）　鼓励企业加大科技创新的经费投入，促进科技成果转化。
政策表述与事项
-/
def check_5ca6a00e416d_15 : Rule := ⟨"", [.encourage], .none, "企业加大科技创新的经费投入，促进科技成果转化"⟩
theorem rule_5ca6a00e416d_15 (e : Evidence) (cs : List Claim) :
    review check_5ca6a00e416d_15 e cs = .matchesText ↔ applies check_5ca6a00e416d_15 e cs :=
  matches_iff check_5ca6a00e416d_15 e cs
example : tests check_5ca6a00e416d_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434740dc67e91
原文节选
第十六条（节选）　鼓励企业建立健全科技成果转化的激励分配机制，利用股权出售、股权奖励、股票期权、项目收益分红、岗位分红等方式激励科技人员开展科技成果转化。
政策表述与事项
-/
def check_5ca6a00e416d_16 : Rule := ⟨"", [.encourage], .none, "企业建立健全科技成果转化的激励分配机制，利用股权出售、股权奖励、股票期权、项目收益分红、岗位分红等方式激励科技人员开展科技成果转化"⟩
theorem rule_5ca6a00e416d_16 (e : Evidence) (cs : List Claim) :
    review check_5ca6a00e416d_16 e cs = .matchesText ↔ applies check_5ca6a00e416d_16 e cs :=
  matches_iff check_5ca6a00e416d_16 e cs
example : tests check_5ca6a00e416d_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434740dc67e91
原文节选
第二十三条（节选）　鼓励社会力量建设符合技术交易规律的科技成果交易网络平台，提供线上与线下相结合的专业化服务。
政策表述与事项
-/
def check_5ca6a00e416d_23 : Rule := ⟨"", [.encourage], .none, "社会力量建设符合技术交易规律的科技成果交易网络平台，提供线上与线下相结合的专业化服务"⟩
theorem rule_5ca6a00e416d_23 (e : Evidence) (cs : List Claim) :
    review check_5ca6a00e416d_23 e cs = .matchesText ↔ applies check_5ca6a00e416d_23 e cs :=
  matches_iff check_5ca6a00e416d_23 e cs
example : tests check_5ca6a00e416d_23 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434740dc67e91
原文节选
第二十五条（节选）　鼓励科技成果转化专业服务机构开展跨境、跨区域的科技成果转化服务，在不涉及国家安全、不损害国家利益的前提下开展技术合作、技术贸易，引进、消化和吸收境外先进技术。
政策表述与事项
-/
def check_5ca6a00e416d_25 : Rule := ⟨"", [.encourage], .none, "科技成果转化专业服务机构开展跨境、跨区域的科技成果转化服务，在不涉及国家安全、不损害国家利益的前提下开展技术合作、技术贸易，引进、消化和吸收境外先进技术"⟩
theorem rule_5ca6a00e416d_25 (e : Evidence) (cs : List Claim) :
    review check_5ca6a00e416d_25 e cs = .matchesText ↔ applies check_5ca6a00e416d_25 e cs :=
  matches_iff check_5ca6a00e416d_25 e cs
example : tests check_5ca6a00e416d_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434740dc67e91
原文节选
第三十条（节选）　鼓励和支持企业通过科技成果转让、技术入股等方式，承接研究开发机构、高等院校等单位的科技成果并实施转化。
政策表述与事项
-/
def check_5ca6a00e416d_30 : Rule := ⟨"", [.encourage, .support], .none, "企业通过科技成果转让、技术入股等方式，承接研究开发机构、高等院校等单位的科技成果并实施转化"⟩
theorem rule_5ca6a00e416d_30 (e : Evidence) (cs : List Claim) :
    review check_5ca6a00e416d_30 e cs = .matchesText ↔ applies check_5ca6a00e416d_30 e cs :=
  matches_iff check_5ca6a00e416d_30 e cs
example : tests check_5ca6a00e416d_30 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79ef57fb07b7
原文节选
第九条（节选）　鼓励支持公民、法人和非法人组织参与全民健身设施的建设、管理和运营，举办全民健身活动，兴办体育社会组织，开展科学健身指导服务，提供捐赠或者赞助。
政策表述与事项
-/
def check_754ec10b081f_9 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和非法人组织参与全民健身设施的建设、管理和运营，举办全民健身活动，兴办体育社会组织，开展科学健身指导服务，提供捐赠或者赞助"⟩
theorem rule_754ec10b081f_9 (e : Evidence) (cs : List Claim) :
    review check_754ec10b081f_9 e cs = .matchesText ↔ applies check_754ec10b081f_9 e cs :=
  matches_iff check_754ec10b081f_9 e cs
example : tests check_754ec10b081f_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79ef57fb07b7
原文节选
第三十五条（节选）　鼓励国家机关、企业、学校及其他事业单位、社会团体内部的体育设施，在不影响正常工作和教学秩序的情况下向社会开放。
政策表述与事项
-/
def check_754ec10b081f_35 : Rule := ⟨"", [.encourage], .none, "国家机关、企业、学校及其他事业单位、社会团体内部的体育设施，在不影响正常工作和教学秩序的情况下向社会开放"⟩
theorem rule_754ec10b081f_35 (e : Evidence) (cs : List Claim) :
    review check_754ec10b081f_35 e cs = .matchesText ↔ applies check_754ec10b081f_35 e cs :=
  matches_iff check_754ec10b081f_35 e cs
example : tests check_754ec10b081f_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79ef57fb07b7
原文节选
第四十三条（节选）　鼓励各类赛事活动设置老年组，满足老年人参加全民健身赛事活动的需求。
政策表述与事项
-/
def check_754ec10b081f_43 : Rule := ⟨"", [.encourage], .none, "各类赛事活动设置老年组，满足老年人参加全民健身赛事活动的需求"⟩
theorem rule_754ec10b081f_43 (e : Evidence) (cs : List Claim) :
    review check_754ec10b081f_43 e cs = .matchesText ↔ applies check_754ec10b081f_43 e cs :=
  matches_iff check_754ec10b081f_43 e cs
example : tests check_754ec10b081f_43 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171292f275c3869
原文节选
第三十四条（节选）　鼓励和支持文化单位与高等院校、科研机构、高科技企业合作，研究制定公共文化服务领域科技标准规范，开展文化专用装备、软件、系统的研发应用，提升公共文化服务现代传播能力，推进公共文化服务与科技融合发展。
政策表述与事项
-/
def check_4856bd18d1e6_34 : Rule := ⟨"", [.encourage, .support], .none, "文化单位与高等院校、科研机构、高科技企业合作，研究制定公共文化服务领域科技标准规范，开展文化专用装备、软件、系统的研发应用，提升公共文化服务现代传播能力，推进公共文化服务与科技融合发展"⟩
theorem rule_4856bd18d1e6_34 (e : Evidence) (cs : List Claim) :
    review check_4856bd18d1e6_34 e cs = .matchesText ↔ applies check_4856bd18d1e6_34 e cs :=
  matches_iff check_4856bd18d1e6_34 e cs
example : tests check_4856bd18d1e6_34 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a503ba74bf
原文节选
第六十二条（节选）　鼓励采用公开招标等方式，择优选定具有相应资质或者从业经验的养护单位，逐步推行农村公路养护市场化。
政策表述与事项
-/
def check_d932bb9df816_62 : Rule := ⟨"", [.encourage], .none, "采用公开招标等方式，择优选定具有相应资质或者从业经验的养护单位，逐步推行农村公路养护市场化"⟩
theorem rule_d932bb9df816_62 (e : Evidence) (cs : List Claim) :
    review check_d932bb9df816_62 e cs = .matchesText ↔ applies check_d932bb9df816_62 e cs :=
  matches_iff check_d932bb9df816_62 e cs
example : tests check_d932bb9df816_62 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860bd25d4a4041
原文节选
第十条（节选）　引导老年人树立终身发展理念，推动老有所养与老有所为相结合，提高老年人生活质量和社会参与度。
政策表述与事项
-/
def check_a2b3d4085241_10 : Rule := ⟨"", [.guide], .none, "老年人树立终身发展理念，推动老有所养与老有所为相结合，提高老年人生活质量和社会参与度"⟩
theorem rule_a2b3d4085241_10 (e : Evidence) (cs : List Claim) :
    review check_a2b3d4085241_10 e cs = .matchesText ↔ applies check_a2b3d4085241_10 e cs :=
  matches_iff check_a2b3d4085241_10 e cs
example : tests check_a2b3d4085241_10 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860bd25d4a4041
原文节选
第二十九条（节选）　鼓励邻里互助、亲友相助、志愿服务等互助养老服务模式，提倡健康老年人帮助高龄、失能、独居、计划生育特殊家庭老年人。
政策表述与事项
-/
def check_a2b3d4085241_29 : Rule := ⟨"", [.encourage], .none, "邻里互助、亲友相助、志愿服务等互助养老服务模式，提倡健康老年人帮助高龄、失能、独居、计划生育特殊家庭老年人"⟩
theorem rule_a2b3d4085241_29 (e : Evidence) (cs : List Claim) :
    review check_a2b3d4085241_29 e cs = .matchesText ↔ applies check_a2b3d4085241_29 e cs :=
  matches_iff check_a2b3d4085241_29 e cs
example : tests check_a2b3d4085241_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860bd25d4a4041
原文节选
第三十一条（节选）　鼓励、支持社会力量通过租赁、委托管理等方式，运营、管理政府投资兴办的养老机构。
政策表述与事项
-/
def check_a2b3d4085241_31 : Rule := ⟨"", [.encourage, .support], .none, "社会力量通过租赁、委托管理等方式，运营、管理政府投资兴办的养老机构"⟩
theorem rule_a2b3d4085241_31 (e : Evidence) (cs : List Claim) :
    review check_a2b3d4085241_31 e cs = .matchesText ↔ applies check_a2b3d4085241_31 e cs :=
  matches_iff check_a2b3d4085241_31 e cs
example : tests check_a2b3d4085241_31 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860bd25d4a4041
原文节选
第四十条（节选）　引导和支持养老机构、从事居家社区养老服务的组织引入医疗资源，在医疗护理技术、转诊服务等方面建立合作关系。
政策表述与事项
-/
def check_a2b3d4085241_40 : Rule := ⟨"", [.guide, .support], .none, "养老机构、从事居家社区养老服务的组织引入医疗资源，在医疗护理技术、转诊服务等方面建立合作关系"⟩
theorem rule_a2b3d4085241_40 (e : Evidence) (cs : List Claim) :
    review check_a2b3d4085241_40 e cs = .matchesText ↔ applies check_a2b3d4085241_40 e cs :=
  matches_iff check_a2b3d4085241_40 e cs
example : tests check_a2b3d4085241_40 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860bd25d4a4041
原文节选
第四十八条（节选）　鼓励有条件的地方对高等院校、中等职业学校等毕业生从事养老服务的，给予入职补贴。
政策表述与资格
-/
def check_a2b3d4085241_48 : Rule := ⟨"", [.encourage], .qualification "有条件的", "地方对高等院校、中等职业学校等毕业生从事养老服务的，给予入职补贴"⟩
theorem rule_a2b3d4085241_48 (e : Evidence) (cs : List Claim) :
    review check_a2b3d4085241_48 e cs = .matchesText ↔ applies check_a2b3d4085241_48 e cs :=
  matches_iff check_a2b3d4085241_48 e cs
example : tests check_a2b3d4085241_48 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860bd25d4a4041
原文节选
第六十五条（节选）　鼓励律师事务所、公证机构、基层法律服务机构为老年人减免法律服务费用，为行动不便的老年人提供上门服务。
政策表述与事项
-/
def check_a2b3d4085241_65 : Rule := ⟨"", [.encourage], .none, "律师事务所、公证机构、基层法律服务机构为老年人减免法律服务费用，为行动不便的老年人提供上门服务"⟩
theorem rule_a2b3d4085241_65 (e : Evidence) (cs : List Claim) :
    review check_a2b3d4085241_65 e cs = .matchesText ↔ applies check_a2b3d4085241_65 e cs :=
  matches_iff check_a2b3d4085241_65 e cs
example : tests check_a2b3d4085241_65 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860bd25d4a4041
原文节选
第六十九条（节选）　鼓励和引导老年人建立基层老年社会组织，搭建自我服务、自我管理、自我教育平台。
政策表述与事项
-/
def check_a2b3d4085241_69 : Rule := ⟨"", [.encourage, .guide], .none, "老年人建立基层老年社会组织，搭建自我服务、自我管理、自我教育平台"⟩
theorem rule_a2b3d4085241_69 (e : Evidence) (cs : List Claim) :
    review check_a2b3d4085241_69 e cs = .matchesText ↔ applies check_a2b3d4085241_69 e cs :=
  matches_iff check_a2b3d4085241_69 e cs
example : tests check_a2b3d4085241_69 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fd008a6c790a
原文节选
第十二条（节选）　省人民政府支持推广的先进适用的农业机械产品目录由省农业农村主管部门会同省财政部门、经济综合宏观调控部门确定、公布，并定期调整。
政策表述与事项
-/
def check_711a5c838513_12 : Rule := ⟨"省人民政府", [.support], .none, "推广的先进适用的农业机械产品目录由省农业农村主管部门会同省财政部门、经济综合宏观调控部门确定、公布，并定期调整"⟩
theorem rule_711a5c838513_12 (e : Evidence) (cs : List Claim) :
    review check_711a5c838513_12 e cs = .matchesText ↔ applies check_711a5c838513_12 e cs :=
  matches_iff check_711a5c838513_12 e cs
example : tests check_711a5c838513_12 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文节选
第六条（节选）　鼓励自然人、法人和非法人组织通过捐赠、投资、提供技术服务等方式，参与历史文化名城、名镇、名村的保护利用工作。
政策表述与事项
-/
def check_d3e0ed22b841_6 : Rule := ⟨"", [.encourage], .none, "自然人、法人和非法人组织通过捐赠、投资、提供技术服务等方式，参与历史文化名城、名镇、名村的保护利用工作"⟩
theorem rule_d3e0ed22b841_6 (e : Evidence) (cs : List Claim) :
    review check_d3e0ed22b841_6 e cs = .matchesText ↔ applies check_d3e0ed22b841_6 e cs :=
  matches_iff check_d3e0ed22b841_6 e cs
example : tests check_d3e0ed22b841_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文节选
第五十四条（节选）　鼓励和支持历史文化名城、名镇、名村的科学研究，推广先进技术，提高信息化、标准化水平，传承发展工匠技艺。
政策表述与事项
-/
def check_d3e0ed22b841_54 : Rule := ⟨"", [.encourage, .support], .none, "历史文化名城、名镇、名村的科学研究，推广先进技术，提高信息化、标准化水平，传承发展工匠技艺"⟩
theorem rule_d3e0ed22b841_54 (e : Evidence) (cs : List Claim) :
    review check_d3e0ed22b841_54 e cs = .matchesText ↔ applies check_d3e0ed22b841_54 e cs :=
  matches_iff check_d3e0ed22b841_54 e cs
example : tests check_d3e0ed22b841_54 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9f929e0cf9
原文节选
第三十三条（节选）　鼓励高等学校、科研机构、植物园等单位开展古树生长规律、养护技术、扩繁培育等科学研究，推广应用科研成果，促进古树名木资源可持续发展。
政策表述与事项
-/
def check_b81869629ec6_33 : Rule := ⟨"", [.encourage], .none, "高等学校、科研机构、植物园等单位开展古树生长规律、养护技术、扩繁培育等科学研究，推广应用科研成果，促进古树名木资源可持续发展"⟩
theorem rule_b81869629ec6_33 (e : Evidence) (cs : List Claim) :
    review check_b81869629ec6_33 e cs = .matchesText ↔ applies check_b81869629ec6_33 e cs :=
  matches_iff check_b81869629ec6_33 e cs
example : tests check_b81869629ec6_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9f929e0cf9
原文节选
第三十五条（节选）　鼓励合理利用古树名木的景观价值和观赏特性，结合秦巴山区、子午岭古树群以及人文遗存古树名木资源，提供特色旅游线路和产品，促进古树名木资源与生态旅游融合发展。
政策表述与事项
-/
def check_b81869629ec6_35 : Rule := ⟨"", [.encourage], .none, "合理利用古树名木的景观价值和观赏特性，结合秦巴山区、子午岭古树群以及人文遗存古树名木资源，提供特色旅游线路和产品，促进古树名木资源与生态旅游融合发展"⟩
theorem rule_b81869629ec6_35 (e : Evidence) (cs : List Claim) :
    review check_b81869629ec6_35 e cs = .matchesText ↔ applies check_b81869629ec6_35 e cs :=
  matches_iff check_b81869629ec6_35 e cs
example : tests check_b81869629ec6_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8f8f010865
原文节选
第八条（节选）　鼓励和支持高等院校、科研院所、医疗机构开展司法鉴定的学科建设和人才培养，建设高水平的司法鉴定机构。
政策表述与事项
-/
def check_081fce7e2528_8 : Rule := ⟨"", [.encourage, .support], .none, "高等院校、科研院所、医疗机构开展司法鉴定的学科建设和人才培养，建设高水平的司法鉴定机构"⟩
theorem rule_081fce7e2528_8 (e : Evidence) (cs : List Claim) :
    review check_081fce7e2528_8 e cs = .matchesText ↔ applies check_081fce7e2528_8 e cs :=
  matches_iff check_081fce7e2528_8 e cs
example : tests check_081fce7e2528_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省哲学社会科学发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a773446fb1f37
原文节选
第十五条（节选）　鼓励和支持哲学社会科学机构开展学术交流，举办高水平学术会议，培育彰显陕西特色的学术交流品牌。
政策表述与事项
-/
def check_e73d1826ba70_15 : Rule := ⟨"", [.encourage, .support], .none, "哲学社会科学机构开展学术交流，举办高水平学术会议，培育彰显陕西特色的学术交流品牌"⟩
theorem rule_e73d1826ba70_15 (e : Evidence) (cs : List Claim) :
    review check_e73d1826ba70_15 e cs = .matchesText ↔ applies check_e73d1826ba70_15 e cs :=
  matches_iff check_e73d1826ba70_15 e cs
example : tests check_e73d1826ba70_15 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0c4d0538fe
原文节选
第二十四条（节选）　县级以上人民政府引导和支持各类优质金融资源向自由贸易试验区、金融改革创新试验区、秦创原创新驱动平台等聚集，按照风险可控、服务实体经济的原则，为市场主体提供优质、专业、高效的金融产品和服务。
政策表述与事项
-/
def check_7c3dff007c0a_24 : Rule := ⟨"县级以上人民政府", [.guide, .support], .none, "各类优质金融资源向自由贸易试验区、金融改革创新试验区、秦创原创新驱动平台等聚集，按照风险可控、服务实体经济的原则，为市场主体提供优质、专业、高效的金融产品和服务"⟩
theorem rule_7c3dff007c0a_24 (e : Evidence) (cs : List Claim) :
    review check_7c3dff007c0a_24 e cs = .matchesText ↔ applies check_7c3dff007c0a_24 e cs :=
  matches_iff check_7c3dff007c0a_24 e cs
example : tests check_7c3dff007c0a_24 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0c4d0538fe
原文节选
第二十八条（节选）　引导和支持云计算、大数据、人工智能、区块链、物联网等信息技术在金融服务和监督管理领域的运用，推动金融科技发展和应用。
政策表述与事项
-/
def check_7c3dff007c0a_28 : Rule := ⟨"", [.guide, .support], .none, "云计算、大数据、人工智能、区块链、物联网等信息技术在金融服务和监督管理领域的运用，推动金融科技发展和应用"⟩
theorem rule_7c3dff007c0a_28 (e : Evidence) (cs : List Claim) :
    review check_7c3dff007c0a_28 e cs = .matchesText ↔ applies check_7c3dff007c0a_28 e cs :=
  matches_iff check_7c3dff007c0a_28 e cs
example : tests check_7c3dff007c0a_28 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省城市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284625d8054f
原文节选
第十一条（节选）　鼓励公民、法人和其他组织投资兴建市容环境卫生设施，兴办市容环境卫生作业企业，推行市容环境卫生作业服务市场化、社会化。
政策表述与事项
-/
def check_2e08932e9c88_11 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织投资兴建市容环境卫生设施，兴办市容环境卫生作业企业，推行市容环境卫生作业服务市场化、社会化"⟩
theorem rule_2e08932e9c88_11 (e : Evidence) (cs : List Claim) :
    review check_2e08932e9c88_11 e cs = .matchesText ↔ applies check_2e08932e9c88_11 e cs :=
  matches_iff check_2e08932e9c88_11 e cs
example : tests check_2e08932e9c88_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省城市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9cad273544
原文节选
第六条（节选）　鼓励采取特许经营、政府购买服务等多种形式，吸引社会资金参与投资、建设和运营市政公用设施。
政策表述与事项
-/
def check_791e915abcf8_6 : Rule := ⟨"", [.encourage], .none, "采取特许经营、政府购买服务等多种形式，吸引社会资金参与投资、建设和运营市政公用设施"⟩
theorem rule_791e915abcf8_6 (e : Evidence) (cs : List Claim) :
    review check_791e915abcf8_6 e cs = .matchesText ↔ applies check_791e915abcf8_6 e cs :=
  matches_iff check_791e915abcf8_6 e cs
example : tests check_791e915abcf8_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9c884b2c7b
原文节选
第七条（节选）　鼓励单位和个人以投资、捐资、认养、植树纪念等形式，参与城镇绿化的建设和养护。
政策表述与事项
-/
def check_71781dd3b785_7 : Rule := ⟨"", [.encourage], .none, "单位和个人以投资、捐资、认养、植树纪念等形式，参与城镇绿化的建设和养护"⟩
theorem rule_71781dd3b785_7 (e : Evidence) (cs : List Claim) :
    review check_71781dd3b785_7 e cs = .matchesText ↔ applies check_71781dd3b785_7 e cs :=
  matches_iff check_71781dd3b785_7 e cs
example : tests check_71781dd3b785_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9c884b2c7b
原文节选
第八条（节选）　各级人民政府鼓励开展优质园林工程创建等活动，提高城镇绿化水平，建设园林城镇。
政策表述与事项
-/
def check_71781dd3b785_8 : Rule := ⟨"各级人民政府", [.encourage], .none, "开展优质园林工程创建等活动，提高城镇绿化水平，建设园林城镇"⟩
theorem rule_71781dd3b785_8 (e : Evidence) (cs : List Claim) :
    review check_71781dd3b785_8 e cs = .matchesText ↔ applies check_71781dd3b785_8 e cs :=
  matches_iff check_71781dd3b785_8 e cs
example : tests check_71781dd3b785_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省大数据条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860c3258fb42a3
原文节选
第三十二条（节选）　鼓励和引导互联网企业、行业龙头企业、基础电信企业等加强数据资源共享和开放。
政策表述与事项
-/
def check_81c10b79a073_32 : Rule := ⟨"", [.encourage, .guide], .none, "互联网企业、行业龙头企业、基础电信企业等加强数据资源共享和开放"⟩
theorem rule_81c10b79a073_32 (e : Evidence) (cs : List Claim) :
    review check_81c10b79a073_32 e cs = .matchesText ↔ applies check_81c10b79a073_32 e cs :=
  matches_iff check_81c10b79a073_32 e cs
example : tests check_81c10b79a073_32 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省大数据条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860c3258fb42a3
原文节选
第三十四条（节选）　引导和支持自然人、法人和非法人组织利用数据资源创新产品和服务，发挥数据资源的经济价值和社会效益。
政策表述与事项
-/
def check_81c10b79a073_34 : Rule := ⟨"", [.guide, .support], .none, "自然人、法人和非法人组织利用数据资源创新产品和服务，发挥数据资源的经济价值和社会效益"⟩
theorem rule_81c10b79a073_34 (e : Evidence) (cs : List Claim) :
    review check_81c10b79a073_34 e cs = .matchesText ↔ applies check_81c10b79a073_34 e cs :=
  matches_iff check_81c10b79a073_34 e cs
example : tests check_81c10b79a073_34 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省大数据条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860c3258fb42a3
原文节选
第五十九条（节选）　引导和支持农产品电商及仓储物流发展，推广农业物联网应用，加强农村电商技能人才培训。
政策表述与事项
-/
def check_81c10b79a073_59 : Rule := ⟨"", [.guide, .support], .none, "农产品电商及仓储物流发展，推广农业物联网应用，加强农村电商技能人才培训"⟩
theorem rule_81c10b79a073_59 (e : Evidence) (cs : List Claim) :
    review check_81c10b79a073_59 e cs = .matchesText ↔ applies check_81c10b79a073_59 e cs :=
  matches_iff check_81c10b79a073_59 e cs
example : tests check_81c10b79a073_59 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6ed701871ed
原文节选
第二十一条（节选）　鼓励企业投保环境污染责任保险，降低企业环境风险，保障公众生态环境权益。
政策表述与事项
-/
def check_580eaeaf8397_21 : Rule := ⟨"", [.encourage], .none, "企业投保环境污染责任保险，降低企业环境风险，保障公众生态环境权益"⟩
theorem rule_580eaeaf8397_21 (e : Evidence) (cs : List Claim) :
    review check_580eaeaf8397_21 e cs = .matchesText ↔ applies check_580eaeaf8397_21 e cs :=
  matches_iff check_580eaeaf8397_21 e cs
example : tests check_580eaeaf8397_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省天然林保护修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e48f017fa6c6848f062c
原文节选
第三十五条（节选）　鼓励天然林管护责任主体依托云平台，应用无人机、视频监控、红外线相机、智能终端等科技手段开展管护工作，提升天然林管护科学化、智能化水平和精准度。
政策表述与事项
-/
def check_06f6b2a2872b_35 : Rule := ⟨"", [.encourage], .none, "天然林管护责任主体依托云平台，应用无人机、视频监控、红外线相机、智能终端等科技手段开展管护工作，提升天然林管护科学化、智能化水平和精准度"⟩
theorem rule_06f6b2a2872b_35 (e : Evidence) (cs : List Claim) :
    review check_06f6b2a2872b_35 e cs = .matchesText ↔ applies check_06f6b2a2872b_35 e cs :=
  matches_iff check_06f6b2a2872b_35 e cs
example : tests check_06f6b2a2872b_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c328488b812a4
原文节选
第三十五条（节选）　鼓励大型企业集团、连锁经营企业在遴选供应商和合作方时，综合考核供应商和合作方的安全生产条件、安全生产标准化建设水平以及风险管控情况。
政策表述与事项
-/
def check_a97f9804cb12_35 : Rule := ⟨"", [.encourage], .none, "大型企业集团、连锁经营企业在遴选供应商和合作方时，综合考核供应商和合作方的安全生产条件、安全生产标准化建设水平以及风险管控情况"⟩
theorem rule_a97f9804cb12_35 (e : Evidence) (cs : List Claim) :
    review check_a97f9804cb12_35 e cs = .matchesText ↔ applies check_a97f9804cb12_35 e cs :=
  matches_iff check_a97f9804cb12_35 e cs
example : tests check_a97f9804cb12_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e01d017fa6ccfe830636
原文节选
第十二条（节选）　引导金融机构增加小型微型企业融资规模和比重，提高金融服务水平。
政策表述与事项
-/
def check_4bdb5d66fb2b_12 : Rule := ⟨"", [.guide], .none, "金融机构增加小型微型企业融资规模和比重，提高金融服务水平"⟩
theorem rule_4bdb5d66fb2b_12 (e : Evidence) (cs : List Claim) :
    review check_4bdb5d66fb2b_12 e cs = .matchesText ↔ applies check_4bdb5d66fb2b_12 e cs :=
  matches_iff check_4bdb5d66fb2b_12 e cs
example : tests check_4bdb5d66fb2b_12 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fa5e01d017fa6ccfe830636
原文节选
第十九条（节选）　支持保险机构开展中小企业贷款保证保险和信用保险业务，开发适应中小企业特点和需求的保险产品；
政策表述与事项
-/
def check_4bdb5d66fb2b_19 : Rule := ⟨"", [.support], .none, "保险机构开展中小企业贷款保证保险和信用保险业务，开发适应中小企业特点和需求的保险产品"⟩
theorem rule_4bdb5d66fb2b_19 (e : Evidence) (cs : List Claim) :
    review check_4bdb5d66fb2b_19 e cs = .matchesText ↔ applies check_4bdb5d66fb2b_19 e cs :=
  matches_iff check_4bdb5d66fb2b_19 e cs
example : tests check_4bdb5d66fb2b_19 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c507e512b41bc
原文节选
第十八条（节选）　鼓励农民专业合作社参照农业农村部门公布的示范章程文本，制定本社章程，并根据章程规定加强内部管理和开展生产经营活动。
政策表述与事项
-/
def check_b9076149f48b_18 : Rule := ⟨"", [.encourage], .none, "农民专业合作社参照农业农村部门公布的示范章程文本，制定本社章程，并根据章程规定加强内部管理和开展生产经营活动"⟩
theorem rule_b9076149f48b_18 (e : Evidence) (cs : List Claim) :
    review check_b9076149f48b_18 e cs = .matchesText ↔ applies check_b9076149f48b_18 e cs :=
  matches_iff check_b9076149f48b_18 e cs
example : tests check_b9076149f48b_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c507e512b41bc
原文节选
第三十七条（节选）　鼓励保险机构积极开发农业保险产品，为农民专业合作社农产品生产、加工、储藏、运输、销售和农业机械作业等环节提供多种形式的农业保险服务。
政策表述与事项
-/
def check_b9076149f48b_37 : Rule := ⟨"", [.encourage], .none, "保险机构积极开发农业保险产品，为农民专业合作社农产品生产、加工、储藏、运输、销售和农业机械作业等环节提供多种形式的农业保险服务"⟩
theorem rule_b9076149f48b_37 (e : Evidence) (cs : List Claim) :
    review check_b9076149f48b_37 e cs = .matchesText ↔ applies check_b9076149f48b_37 e cs :=
  matches_iff check_b9076149f48b_37 e cs
example : tests check_b9076149f48b_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a2a619747bc
原文节选
第三十七条（节选）　支持研究应用新型、高效、环保的病死动物和病害动物产品无害化处理技术和装备，大力推广化制、发酵等资源化利用工艺技术。
政策表述与事项
-/
def check_ea4629deffd2_37 : Rule := ⟨"", [.support], .none, "研究应用新型、高效、环保的病死动物和病害动物产品无害化处理技术和装备，大力推广化制、发酵等资源化利用工艺技术"⟩
theorem rule_ea4629deffd2_37 (e : Evidence) (cs : List Claim) :
    review check_ea4629deffd2_37 e cs = .matchesText ↔ applies check_ea4629deffd2_37 e cs :=
  matches_iff check_ea4629deffd2_37 e cs
example : tests check_ea4629deffd2_37 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194e49fb0473dbf
原文节选
第二十四条（节选）　鼓励国家机关、企业事业单位、群团组织、社会组织建立职工家长学校，宣传普及家庭教育知识和相关法律、法规，组织开展家庭教育指导服务活动。
政策表述与事项
-/
def check_46d9e6c60d7d_24 : Rule := ⟨"", [.encourage], .none, "国家机关、企业事业单位、群团组织、社会组织建立职工家长学校，宣传普及家庭教育知识和相关法律、法规，组织开展家庭教育指导服务活动"⟩
theorem rule_46d9e6c60d7d_24 (e : Evidence) (cs : List Claim) :
    review check_46d9e6c60d7d_24 e cs = .matchesText ↔ applies check_46d9e6c60d7d_24 e cs :=
  matches_iff check_46d9e6c60d7d_24 e cs
example : tests check_46d9e6c60d7d_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194e49fb0473dbf
原文节选
第二十八条（节选）　鼓励和支持社会力量建设家风馆、家风文化广场、家风文化廊道等家教家风场所，开展家教家风宣传教育和实践活动。
政策表述与事项
-/
def check_46d9e6c60d7d_28 : Rule := ⟨"", [.encourage, .support], .none, "社会力量建设家风馆、家风文化广场、家风文化廊道等家教家风场所，开展家教家风宣传教育和实践活动"⟩
theorem rule_46d9e6c60d7d_28 (e : Evidence) (cs : List Claim) :
    review check_46d9e6c60d7d_28 e cs = .matchesText ↔ applies check_46d9e6c60d7d_28 e cs :=
  matches_iff check_46d9e6c60d7d_28 e cs
example : tests check_46d9e6c60d7d_28 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171295dfc6e3abe
原文节选
第二十四条（节选）　鼓励慈善组织、互联网公开募捐平台运用大数据、云计算等技术，创新公开募捐活动的载体和形式。
政策表述与事项
-/
def check_ede803ddb212_24 : Rule := ⟨"", [.encourage], .none, "慈善组织、互联网公开募捐平台运用大数据、云计算等技术，创新公开募捐活动的载体和形式"⟩
theorem rule_ede803ddb212_24 (e : Evidence) (cs : List Claim) :
    review check_ede803ddb212_24 e cs = .matchesText ↔ applies check_ede803ddb212_24 e cs :=
  matches_iff check_ede803ddb212_24 e cs
example : tests check_ede803ddb212_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171295dfc6e3abe
原文节选
第四十九条（节选）　鼓励和支持慈善组织兴办符合标准的公益性医院、学校、养老机构、残疾人康复机构等社会服务场所，并依法给予政策扶持。
政策表述与事项
-/
def check_ede803ddb212_49 : Rule := ⟨"", [.encourage, .support], .none, "慈善组织兴办符合标准的公益性医院、学校、养老机构、残疾人康复机构等社会服务场所，并依法给予政策扶持"⟩
theorem rule_ede803ddb212_49 (e : Evidence) (cs : List Claim) :
    review check_ede803ddb212_49 e cs = .matchesText ↔ applies check_ede803ddb212_49 e cs :=
  matches_iff check_ede803ddb212_49 e cs
example : tests check_ede803ddb212_49 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171295dfc6e3abe
原文节选
第五十条（节选）　鼓励企业事业单位和其他组织为慈善活动提供场所和其他便利条件，并减免相关费用。
政策表述与事项
-/
def check_ede803ddb212_50 : Rule := ⟨"", [.encourage], .none, "企业事业单位和其他组织为慈善活动提供场所和其他便利条件，并减免相关费用"⟩
theorem rule_ede803ddb212_50 (e : Evidence) (cs : List Claim) :
    review check_ede803ddb212_50 e cs = .matchesText ↔ applies check_ede803ddb212_50 e cs :=
  matches_iff check_ede803ddb212_50 e cs
example : tests check_ede803ddb212_50 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文节选
第五条（节选）　鼓励支持广播电视、报刊、互联网新媒体等开展保护未成年人宣传报道，设立未成年人保护相关栏目，营造关爱和保护未成年人的社会氛围。
政策表述与事项
-/
def check_22c5cd8c48b6_5 : Rule := ⟨"", [.encourage, .support], .none, "广播电视、报刊、互联网新媒体等开展保护未成年人宣传报道，设立未成年人保护相关栏目，营造关爱和保护未成年人的社会氛围"⟩
theorem rule_22c5cd8c48b6_5 (e : Evidence) (cs : List Claim) :
    review check_22c5cd8c48b6_5 e cs = .matchesText ↔ applies check_22c5cd8c48b6_5 e cs :=
  matches_iff check_22c5cd8c48b6_5 e cs
example : tests check_22c5cd8c48b6_5 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文节选
第八条（节选）　鼓励共同生活的其他成年家庭成员学习家庭教育知识，参加家庭教育指导和实践活动，共同构建文明、和睦的家庭关系。
政策表述与事项
-/
def check_22c5cd8c48b6_8 : Rule := ⟨"", [.encourage], .none, "共同生活的其他成年家庭成员学习家庭教育知识，参加家庭教育指导和实践活动，共同构建文明、和睦的家庭关系"⟩
theorem rule_22c5cd8c48b6_8 (e : Evidence) (cs : List Claim) :
    review check_22c5cd8c48b6_8 e cs = .matchesText ↔ applies check_22c5cd8c48b6_8 e cs :=
  matches_iff check_22c5cd8c48b6_8 e cs
example : tests check_22c5cd8c48b6_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文节选
第二十五条（节选）　鼓励、支持和引导人民团体、企业事业单位、社会组织以及其他组织和个人参与未成年人保护工作，提供监护指导、心理干预、法律援助、个案帮扶、教育矫治、社区矫正、社会融入和家庭关系调适、家庭监护能力评估、收养评估等专业服务。
政策表述与事项
-/
def check_22c5cd8c48b6_25 : Rule := ⟨"", [.encourage, .support, .guide], .none, "人民团体、企业事业单位、社会组织以及其他组织和个人参与未成年人保护工作，提供监护指导、心理干预、法律援助、个案帮扶、教育矫治、社区矫正、社会融入和家庭关系调适、家庭监护能力评估、收养评估等专业服务"⟩
theorem rule_22c5cd8c48b6_25 (e : Evidence) (cs : List Claim) :
    review check_22c5cd8c48b6_25 e cs = .matchesText ↔ applies check_22c5cd8c48b6_25 e cs :=
  matches_iff check_22c5cd8c48b6_25 e cs
example : tests check_22c5cd8c48b6_25 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019058903a5f3d34
原文节选
第五十二条（节选）　鼓励和支持人民团体、企业事业单位、社会组织参与建设未成年人保护服务平台、保护专线，为未成年人提供心理健康、法律维权、安全保护等方面的咨询、帮助。
政策表述与事项
-/
def check_22c5cd8c48b6_52 : Rule := ⟨"", [.encourage, .support], .none, "人民团体、企业事业单位、社会组织参与建设未成年人保护服务平台、保护专线，为未成年人提供心理健康、法律维权、安全保护等方面的咨询、帮助"⟩
theorem rule_22c5cd8c48b6_52 (e : Evidence) (cs : List Claim) :
    review check_22c5cd8c48b6_52 e cs = .matchesText ↔ applies check_22c5cd8c48b6_52 e cs :=
  matches_iff check_22c5cd8c48b6_52 e cs
example : tests check_22c5cd8c48b6_52 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb316c7f8f
原文节选
第九条（节选）　鼓励企业事业单位、社会团体等组织和个人为残疾人提供捐助和服务，开展志愿者助残等公益活动。
政策表述与事项
-/
def check_bed25dc007e5_9 : Rule := ⟨"", [.encourage], .none, "企业事业单位、社会团体等组织和个人为残疾人提供捐助和服务，开展志愿者助残等公益活动"⟩
theorem rule_bed25dc007e5_9 (e : Evidence) (cs : List Claim) :
    review check_bed25dc007e5_9 e cs = .matchesText ↔ applies check_bed25dc007e5_9 e cs :=
  matches_iff check_bed25dc007e5_9 e cs
example : tests check_bed25dc007e5_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019400cb316c7f8f
原文节选
第四十九条（节选）　鼓励住宅小区为残疾人设置专用停车位、无障碍通道等，方便残疾人出入。
政策表述与事项
-/
def check_bed25dc007e5_49 : Rule := ⟨"", [.encourage], .none, "住宅小区为残疾人设置专用停车位、无障碍通道等，方便残疾人出入"⟩
theorem rule_bed25dc007e5_49 (e : Evidence) (cs : List Claim) :
    review check_bed25dc007e5_49 e cs = .matchesText ↔ applies check_bed25dc007e5_49 e cs :=
  matches_iff check_bed25dc007e5_49 e cs
example : tests check_bed25dc007e5_49 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e7284b7476438
原文节选
第五十八条（节选）　鼓励民营经济组织积极履行社会责任，组织或者参与科技创新、绿色发展、乡村振兴、平安建设、稳定就业、海外维权等方面的社会公益活动，自愿参与公益慈善事业、应急救灾等活动，推进共建共享。
政策表述与事项
-/
def check_5824505e4a11_58 : Rule := ⟨"", [.encourage], .none, "民营经济组织积极履行社会责任，组织或者参与科技创新、绿色发展、乡村振兴、平安建设、稳定就业、海外维权等方面的社会公益活动，自愿参与公益慈善事业、应急救灾等活动，推进共建共享"⟩
theorem rule_5824505e4a11_58 (e : Evidence) (cs : List Claim) :
    review check_5824505e4a11_58 e cs = .matchesText ↔ applies check_5824505e4a11_58 e cs :=
  matches_iff check_5824505e4a11_58 e cs
example : tests check_5824505e4a11_58 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb23e40739
原文节选
第十条（节选）　鼓励居民委员会、村民委员会、老年社会组织以及其他组织，通过对敬老、养老、助老的好子女、好家庭等先进典型的表彰，弘扬中华民族传统美德。
政策表述与事项
-/
def check_d8db80da7842_10 : Rule := ⟨"", [.encourage], .none, "居民委员会、村民委员会、老年社会组织以及其他组织，通过对敬老、养老、助老的好子女、好家庭等先进典型的表彰，弘扬中华民族传统美德"⟩
theorem rule_d8db80da7842_10 (e : Evidence) (cs : List Claim) :
    review check_d8db80da7842_10 e cs = .matchesText ↔ applies check_d8db80da7842_10 e cs :=
  matches_iff check_d8db80da7842_10 e cs
example : tests check_d8db80da7842_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a130f85a25b4
原文节选
第十二条（节选）　引导和支持高等职业学校与中等职业学校联合开展贯通培养，按照有关规定适度提升高等职业学校招收中等职业学校毕业生的比例。
政策表述与事项
-/
def check_732fcf0854bd_12 : Rule := ⟨"", [.guide, .support], .none, "高等职业学校与中等职业学校联合开展贯通培养，按照有关规定适度提升高等职业学校招收中等职业学校毕业生的比例"⟩
theorem rule_732fcf0854bd_12 (e : Evidence) (cs : List Claim) :
    review check_732fcf0854bd_12 e cs = .matchesText ↔ applies check_732fcf0854bd_12 e cs :=
  matches_iff check_732fcf0854bd_12 e cs
example : tests check_732fcf0854bd_12 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a130f85a25b4
原文节选
第二十条（节选）　支持职业学校对接区域主导产业，深化与龙头企业合作，定期遴选职业教育产教融合型专业，推动校企开展人才培养、专业建设、职业培训、技术服务等方面的深度合作，增强职业教育适应性。
政策表述与事项
-/
def check_732fcf0854bd_20 : Rule := ⟨"", [.support], .none, "职业学校对接区域主导产业，深化与龙头企业合作，定期遴选职业教育产教融合型专业，推动校企开展人才培养、专业建设、职业培训、技术服务等方面的深度合作，增强职业教育适应性"⟩
theorem rule_732fcf0854bd_20 (e : Evidence) (cs : List Claim) :
    review check_732fcf0854bd_20 e cs = .matchesText ↔ applies check_732fcf0854bd_20 e cs :=
  matches_iff check_732fcf0854bd_20 e cs
example : tests check_732fcf0854bd_20 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a130f85a25b4
原文节选
第二十八条（节选）　鼓励和支持职业学校推进大数据、人工智能等信息技术与教育教学深度融合，开发专业教学资源库、网络精品课程、数字化教材等学习资源，优化专业课程内容，丰富职业教育数字化应用场景，建设数字化、智能化职业教育资源平台。
政策表述与事项
-/
def check_732fcf0854bd_28 : Rule := ⟨"", [.encourage, .support], .none, "职业学校推进大数据、人工智能等信息技术与教育教学深度融合，开发专业教学资源库、网络精品课程、数字化教材等学习资源，优化专业课程内容，丰富职业教育数字化应用场景，建设数字化、智能化职业教育资源平台"⟩
theorem rule_732fcf0854bd_28 (e : Evidence) (cs : List Claim) :
    review check_732fcf0854bd_28 e cs = .matchesText ↔ applies check_732fcf0854bd_28 e cs :=
  matches_iff check_732fcf0854bd_28 e cs
example : tests check_732fcf0854bd_28 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a130f85a25b4
原文节选
第三十八条（节选）　鼓励企业、事业单位安排实习岗位，接纳职业学校和职业培训机构的学生实习，并对实习学生进行相应的安全生产教育和培训。
政策表述与事项
-/
def check_732fcf0854bd_38 : Rule := ⟨"", [.encourage], .none, "企业、事业单位安排实习岗位，接纳职业学校和职业培训机构的学生实习，并对实习学生进行相应的安全生产教育和培训"⟩
theorem rule_732fcf0854bd_38 (e : Evidence) (cs : List Claim) :
    review check_732fcf0854bd_38 e cs = .matchesText ↔ applies check_732fcf0854bd_38 e cs :=
  matches_iff check_732fcf0854bd_38 e cs
example : tests check_732fcf0854bd_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6738e0e4e8a
原文节选
第三十八条（节选）　鼓励单位和个人按照防洪总体规划，采取自办或联办等多种形式，兴修防洪工程、水土保持工程和营造涵养林、护堤护岸林。
政策表述与事项
-/
def check_0fe6b905fee2_38 : Rule := ⟨"", [.encourage], .none, "单位和个人按照防洪总体规划，采取自办或联办等多种形式，兴修防洪工程、水土保持工程和营造涵养林、护堤护岸林"⟩
theorem rule_0fe6b905fee2_38 (e : Evidence) (cs : List Claim) :
    review check_0fe6b905fee2_38 e cs = .matchesText ↔ applies check_0fe6b905fee2_38 e cs :=
  matches_iff check_0fe6b905fee2_38 e cs
example : tests check_0fe6b905fee2_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省延安革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33012842859
原文节选
第三十条（节选）　鼓励延安革命旧址在陈列展示中运用现代科技和信息技术，增强互动性和体验性，拓展教育传播方式，促进延安精神和革命文化的传播。
政策表述与事项
-/
def check_d3a5f625d69f_30 : Rule := ⟨"", [.encourage], .none, "延安革命旧址在陈列展示中运用现代科技和信息技术，增强互动性和体验性，拓展教育传播方式，促进延安精神和革命文化的传播"⟩
theorem rule_d3a5f625d69f_30 (e : Evidence) (cs : List Claim) :
    review check_d3a5f625d69f_30 e cs = .matchesText ↔ applies check_d3a5f625d69f_30 e cs :=
  matches_iff check_d3a5f625d69f_30 e cs
example : tests check_d3a5f625d69f_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9bae2b2c35
原文节选
第二十三条（节选）　鼓励、支持境内外单位和个人以各种形式投资，对重点保护建筑进行保护利用和恢复重建，发展与重点保护建筑相适应的旅游业和相关产业。
政策表述与事项
-/
def check_08393770acca_23 : Rule := ⟨"", [.encourage, .support], .none, "境内外单位和个人以各种形式投资，对重点保护建筑进行保护利用和恢复重建，发展与重点保护建筑相适应的旅游业和相关产业"⟩
theorem rule_08393770acca_23 (e : Evidence) (cs : List Claim) :
    review check_08393770acca_23 e cs = .matchesText ↔ applies check_08393770acca_23 e cs :=
  matches_iff check_08393770acca_23 e cs
example : tests check_08393770acca_23 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第四十八条（节选）　鼓励旅游景区通过委托经营、合作经营、参股入股等形式，引入管理公司进行专业化、规范化运营。
政策表述与事项
-/
def check_115f71d614de_48 : Rule := ⟨"", [.encourage], .none, "旅游景区通过委托经营、合作经营、参股入股等形式，引入管理公司进行专业化、规范化运营"⟩
theorem rule_115f71d614de_48 (e : Evidence) (cs : List Claim) :
    review check_115f71d614de_48 e cs = .matchesText ↔ applies check_115f71d614de_48 e cs :=
  matches_iff check_115f71d614de_48 e cs
example : tests check_115f71d614de_48 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省果业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1b9305411fa
原文节选
第三十八条（节选）　鼓励企业、农民专业合作社发展冷链运输，建立完善从产地到市场的冷链运输体系。
政策表述与事项
-/
def check_b0d0a0fc89a5_38 : Rule := ⟨"", [.encourage], .none, "企业、农民专业合作社发展冷链运输，建立完善从产地到市场的冷链运输体系"⟩
theorem rule_b0d0a0fc89a5_38 (e : Evidence) (cs : List Claim) :
    review check_b0d0a0fc89a5_38 e cs = .matchesText ↔ applies check_b0d0a0fc89a5_38 e cs :=
  matches_iff check_b0d0a0fc89a5_38 e cs
example : tests check_b0d0a0fc89a5_38 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省果业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1b9305411fa
原文节选
第四十三条（节选）　鼓励果业生产基地申请地理标志产品保护、农产品地理标志保护，注册集体商标、证明商标，规范使用商标和其他认证标识，提高果品的知名度。
政策表述与事项
-/
def check_b0d0a0fc89a5_43 : Rule := ⟨"", [.encourage], .none, "果业生产基地申请地理标志产品保护、农产品地理标志保护，注册集体商标、证明商标，规范使用商标和其他认证标识，提高果品的知名度"⟩
theorem rule_b0d0a0fc89a5_43 (e : Evidence) (cs : List Claim) :
    review check_b0d0a0fc89a5_43 e cs = .matchesText ↔ applies check_b0d0a0fc89a5_43 e cs :=
  matches_iff check_b0d0a0fc89a5_43 e cs
example : tests check_b0d0a0fc89a5_43 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省果业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1b9305411fa
原文节选
第五十一条（节选）　鼓励取得土地承包经营权证、林权证的果园通过转包、出租、互换、转让、入股、合作、抵押或者其他方式，依法、自愿、有偿向果业大户、家庭农场、农民专业合作社、果业企业流转，促进果业集约化、标准化经营。
政策表述与事项
-/
def check_b0d0a0fc89a5_51 : Rule := ⟨"", [.encourage], .none, "取得土地承包经营权证、林权证的果园通过转包、出租、互换、转让、入股、合作、抵押或者其他方式，依法、自愿、有偿向果业大户、家庭农场、农民专业合作社、果业企业流转，促进果业集约化、标准化经营"⟩
theorem rule_b0d0a0fc89a5_51 (e : Evidence) (cs : List Claim) :
    review check_b0d0a0fc89a5_51 e cs = .matchesText ↔ applies check_b0d0a0fc89a5_51 e cs :=
  matches_iff check_b0d0a0fc89a5_51 e cs
example : tests check_b0d0a0fc89a5_51 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aa33a10f2d4c
原文节选
第八条（节选）　鼓励并支持高等院校等开设标准化课程和专业，加强标准化人才培养。
政策表述与事项
-/
def check_68fd06760ad0_8 : Rule := ⟨"", [.encourage, .support], .none, "高等院校等开设标准化课程和专业，加强标准化人才培养"⟩
theorem rule_68fd06760ad0_8 (e : Evidence) (cs : List Claim) :
    review check_68fd06760ad0_8 e cs = .matchesText ↔ applies check_68fd06760ad0_8 e cs :=
  matches_iff check_68fd06760ad0_8 e cs
example : tests check_68fd06760ad0_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aa33a10f2d4c
原文节选
第二十二条（节选）　鼓励社会团体协调相关市场主体，聚焦新技术、新产业、新业态和新模式，共同制定满足市场和创新需要、填补标准空白、具有国内外先进水平的团体标准。
政策表述与事项
-/
def check_68fd06760ad0_22 : Rule := ⟨"", [.encourage], .none, "社会团体协调相关市场主体，聚焦新技术、新产业、新业态和新模式，共同制定满足市场和创新需要、填补标准空白、具有国内外先进水平的团体标准"⟩
theorem rule_68fd06760ad0_22 (e : Evidence) (cs : List Claim) :
    review check_68fd06760ad0_22 e cs = .matchesText ↔ applies check_68fd06760ad0_22 e cs :=
  matches_iff check_68fd06760ad0_22 e cs
example : tests check_68fd06760ad0_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aa33a10f2d4c
原文节选
第二十九条（节选）　鼓励社会团体通过自律公约等方式，推动团体标准的实施。
政策表述与事项
-/
def check_68fd06760ad0_29 : Rule := ⟨"", [.encourage], .none, "社会团体通过自律公约等方式，推动团体标准的实施"⟩
theorem rule_68fd06760ad0_29 (e : Evidence) (cs : List Claim) :
    review check_68fd06760ad0_29 e cs = .matchesText ↔ applies check_68fd06760ad0_29 e cs :=
  matches_iff check_68fd06760ad0_29 e cs
example : tests check_68fd06760ad0_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196aa33a10f2d4c
原文节选
第三十四条（节选）　鼓励单位和个人在实施地方标准的过程中，向标准化行政主管部门或者有关主管部门提出意见和建议。
政策表述与事项
-/
def check_68fd06760ad0_34 : Rule := ⟨"", [.encourage], .none, "单位和个人在实施地方标准的过程中，向标准化行政主管部门或者有关主管部门提出意见和建议"⟩
theorem rule_68fd06760ad0_34 (e : Evidence) (cs : List Claim) :
    review check_68fd06760ad0_34 e cs = .matchesText ↔ applies check_68fd06760ad0_34 e cs :=
  matches_iff check_68fd06760ad0_34 e cs
example : tests check_68fd06760ad0_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省森林公园条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017434bafbbc7d5d
原文节选
第九条（节选）　鼓励单位和个人以捐资、独资、合资、合作等形式，参与森林公园的项目建设和经营。
政策表述与事项
-/
def check_47c4715ba7f8_9 : Rule := ⟨"", [.encourage], .none, "单位和个人以捐资、独资、合资、合作等形式，参与森林公园的项目建设和经营"⟩
theorem rule_47c4715ba7f8_9 (e : Evidence) (cs : List Claim) :
    review check_47c4715ba7f8_9 e cs = .matchesText ↔ applies check_47c4715ba7f8_9 e cs :=
  matches_iff check_47c4715ba7f8_9 e cs
example : tests check_47c4715ba7f8_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975e8a761b0843
原文节选
第三十二条（节选）　鼓励支持依托森林资源禀赋，发展商品林的林下经济，延长林业产业链，构建多元化森林生态产业。
政策表述与事项
-/
def check_d5a3e04a9e1a_32 : Rule := ⟨"", [.encourage, .support], .none, "依托森林资源禀赋，发展商品林的林下经济，延长林业产业链，构建多元化森林生态产业"⟩
theorem rule_d5a3e04a9e1a_32 (e : Evidence) (cs : List Claim) :
    review check_d5a3e04a9e1a_32 e cs = .matchesText ↔ applies check_d5a3e04a9e1a_32 e cs :=
  matches_iff check_d5a3e04a9e1a_32 e cs
example : tests check_d5a3e04a9e1a_32 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省民用建筑节能与绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019348c2e183426b
原文节选
第四十六条（节选）　鼓励企业和相关机构开展建筑节能和绿色建筑咨询服务，健全建筑节能和绿色建筑技术服务体系。
政策表述与事项
-/
def check_60dc079f50f2_46 : Rule := ⟨"", [.encourage], .none, "企业和相关机构开展建筑节能和绿色建筑咨询服务，健全建筑节能和绿色建筑技术服务体系"⟩
theorem rule_60dc079f50f2_46 (e : Evidence) (cs : List Claim) :
    review check_60dc079f50f2_46 e cs = .matchesText ↔ applies check_60dc079f50f2_46 e cs :=
  matches_iff check_60dc079f50f2_46 e cs
example : tests check_60dc079f50f2_46 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f1d5efc0b77
原文节选
第二十八条（节选）　鼓励支持和引导单位、城市居民小区、农村民居安装使用太阳能热水系统、供热采暖和制冷系统、分布式光伏发电设施等太阳能利用系统。
政策表述与事项
-/
def check_d97334135891_28 : Rule := ⟨"", [.encourage, .support, .guide], .none, "单位、城市居民小区、农村民居安装使用太阳能热水系统、供热采暖和制冷系统、分布式光伏发电设施等太阳能利用系统"⟩
theorem rule_d97334135891_28 (e : Evidence) (cs : List Claim) :
    review check_d97334135891_28 e cs = .matchesText ↔ applies check_d97334135891_28 e cs :=
  matches_iff check_d97334135891_28 e cs
example : tests check_d97334135891_28 =
    [.matchesText, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905d002c652a0d
原文节选
第六条（节选）　县级以上人民政府鼓励和支持水土保持工作机构、高等院校、科研单位、群众性科技组织，开展水土保持科学研究、试验示范和技术推广、培训、指导、服务工作。
政策表述与事项
-/
def check_882d21ad74e2_6 : Rule := ⟨"县级以上人民政府", [.encourage, .support], .none, "水土保持工作机构、高等院校、科研单位、群众性科技组织，开展水土保持科学研究、试验示范和技术推广、培训、指导、服务工作"⟩
theorem rule_882d21ad74e2_6 (e : Evidence) (cs : List Claim) :
    review check_882d21ad74e2_6 e cs = .matchesText ↔ applies check_882d21ad74e2_6 e cs :=
  matches_iff check_882d21ad74e2_6 e cs
example : tests check_882d21ad74e2_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1e9563112e5
原文节选
第三条（节选）　鼓励集体、个人和其他组织投资经营管理水工程，其合法权益受法律保护。
政策表述与事项
-/
def check_7b5cea3799a4_3 : Rule := ⟨"", [.encourage], .none, "集体、个人和其他组织投资经营管理水工程，其合法权益受法律保护"⟩
theorem rule_7b5cea3799a4_3 (e : Evidence) (cs : List Claim) :
    review check_7b5cea3799a4_3 e cs = .matchesText ↔ applies check_7b5cea3799a4_3 e cs :=
  matches_iff check_7b5cea3799a4_3 e cs
example : tests check_7b5cea3799a4_3 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第八条（节选）　鼓励、支持消防科学研究和技术创新，推广使用先进适用消防应急救援技术设备和大数据、物联网、云计算、人工智能等数智技术，推进智慧消防建设。
政策表述与事项
-/
def check_a983eb2c3aed_8 : Rule := ⟨"", [.encourage, .support], .none, "消防科学研究和技术创新，推广使用先进适用消防应急救援技术设备和大数据、物联网、云计算、人工智能等数智技术，推进智慧消防建设"⟩
theorem rule_a983eb2c3aed_8 (e : Evidence) (cs : List Claim) :
    review check_a983eb2c3aed_8 e cs = .matchesText ↔ applies check_a983eb2c3aed_8 e cs :=
  matches_iff check_a983eb2c3aed_8 e cs
example : tests check_a983eb2c3aed_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第九条（节选）　鼓励、支持社会力量开展消防公益活动，依法设立消防公益基金。
政策表述与事项
-/
def check_a983eb2c3aed_9 : Rule := ⟨"", [.encourage, .support], .none, "社会力量开展消防公益活动，依法设立消防公益基金"⟩
theorem rule_a983eb2c3aed_9 (e : Evidence) (cs : List Claim) :
    review check_a983eb2c3aed_9 e cs = .matchesText ↔ applies check_a983eb2c3aed_9 e cs :=
  matches_iff check_a983eb2c3aed_9 e cs
example : tests check_a983eb2c3aed_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第四十九条（节选）　支持和鼓励有条件的高等学校和职业技术学校（院）设置消防类专业或者开设消防类课程，培养消防专业人才，并依法面向社会开展消防安全培训。
政策表述与资格
-/
def check_a983eb2c3aed_49 : Rule := ⟨"", [.support, .encourage], .qualification "有条件的", "高等学校和职业技术学校（院）设置消防类专业或者开设消防类课程，培养消防专业人才，并依法面向社会开展消防安全培训"⟩
theorem rule_a983eb2c3aed_49 (e : Evidence) (cs : List Claim) :
    review check_a983eb2c3aed_49 e cs = .matchesText ↔ applies check_a983eb2c3aed_49 e cs :=
  matches_iff check_a983eb2c3aed_49 e cs
example : tests check_a983eb2c3aed_49 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第十一条（节选）　县级以上人民政府鼓励和支持开展渭河流域生态保护与修复、水资源节约集约利用、水沙运动与调控、防沙治沙、泥沙综合利用、水土保持、水文、气候、污染防治等方面的重大科技问题研究，推广应用先进技术。
政策表述与事项
-/
def check_872bf1468634_11 : Rule := ⟨"县级以上人民政府", [.encourage, .support], .none, "开展渭河流域生态保护与修复、水资源节约集约利用、水沙运动与调控、防沙治沙、泥沙综合利用、水土保持、水文、气候、污染防治等方面的重大科技问题研究，推广应用先进技术"⟩
theorem rule_872bf1468634_11 (e : Evidence) (cs : List Claim) :
    review check_872bf1468634_11 e cs = .matchesText ↔ applies check_872bf1468634_11 e cs :=
  matches_iff check_872bf1468634_11 e cs
example : tests check_872bf1468634_11 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第十四条（节选）　鼓励、支持企业事业单位、社会团体、基层自治组织、志愿者等社会力量，参与渭河流域治理、生态建设和保护活动，推动高质量发展。
政策表述与事项
-/
def check_872bf1468634_14 : Rule := ⟨"", [.encourage, .support], .none, "企业事业单位、社会团体、基层自治组织、志愿者等社会力量，参与渭河流域治理、生态建设和保护活动，推动高质量发展"⟩
theorem rule_872bf1468634_14 (e : Evidence) (cs : List Claim) :
    review check_872bf1468634_14 e cs = .matchesText ↔ applies check_872bf1468634_14 e cs :=
  matches_iff check_872bf1468634_14 e cs
example : tests check_872bf1468634_14 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第四十二条（节选）　鼓励取水户之间、农业用水户之间、具备调水条件的行政区域之间，通过市场机制实现水资源使用权在地区间、流域间、流域上下游、行业间、用水户间流转。
政策表述与事项
-/
def check_872bf1468634_42 : Rule := ⟨"", [.encourage], .none, "取水户之间、农业用水户之间、具备调水条件的行政区域之间，通过市场机制实现水资源使用权在地区间、流域间、流域上下游、行业间、用水户间流转"⟩
theorem rule_872bf1468634_42 (e : Evidence) (cs : List Claim) :
    review check_872bf1468634_42 e cs = .matchesText ↔ applies check_872bf1468634_42 e cs :=
  matches_iff check_872bf1468634_42 e cs
example : tests check_872bf1468634_42 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9b92282def
原文节选
第八条（节选）　鼓励、支持燃气经营企业发展智慧燃气，推动燃气安全生产和经营全流程信息化管理，提升燃气生产和管理智能化水平。
政策表述与事项
-/
def check_5a07a741cbbe_8 : Rule := ⟨"", [.encourage, .support], .none, "燃气经营企业发展智慧燃气，推动燃气安全生产和经营全流程信息化管理，提升燃气生产和管理智能化水平"⟩
theorem rule_5a07a741cbbe_8 (e : Evidence) (cs : List Claim) :
    review check_5a07a741cbbe_8 e cs = .matchesText ↔ applies check_5a07a741cbbe_8 e cs :=
  matches_iff check_5a07a741cbbe_8 e cs
example : tests check_5a07a741cbbe_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba1e28836106
原文节选
第七条（节选）　鼓励单位和个人投资兴建、经营、管理公共卫生基础设施和提供社会卫生服务，其合法权益受法律保护。
政策表述与事项
-/
def check_ac633ebc2004_7 : Rule := ⟨"", [.encourage], .none, "单位和个人投资兴建、经营、管理公共卫生基础设施和提供社会卫生服务，其合法权益受法律保护"⟩
theorem rule_ac633ebc2004_7 (e : Evidence) (cs : List Claim) :
    review check_ac633ebc2004_7 e cs = .matchesText ↔ applies check_ac633ebc2004_7 e cs :=
  matches_iff check_ac633ebc2004_7 e cs
example : tests check_ac633ebc2004_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434cbf2d7008a
原文节选
第十九条（节选）　鼓励园区经营者申请取得国家地理标志产品、农产品地理标志、绿色农产品、有机农产品、农产品气候品质、良好农业规范认证，注册集体商标、证明商标，培育名优农产品品牌。
政策表述与事项
-/
def check_959e08de7261_19 : Rule := ⟨"", [.encourage], .none, "园区经营者申请取得国家地理标志产品、农产品地理标志、绿色农产品、有机农产品、农产品气候品质、良好农业规范认证，注册集体商标、证明商标，培育名优农产品品牌"⟩
theorem rule_959e08de7261_19 (e : Evidence) (cs : List Claim) :
    review check_959e08de7261_19 e cs = .matchesText ↔ applies check_959e08de7261_19 e cs :=
  matches_iff check_959e08de7261_19 e cs
example : tests check_959e08de7261_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434cbf2d7008a
原文节选
第四十一条（节选）　鼓励和支持园区经营者和其他社会组织设立农产品直销窗口、链接超市，增加销售网点，开展物流配送和电子商务、期货交易、拍卖等营销方式，促进农产品交易。
政策表述与事项
-/
def check_959e08de7261_41 : Rule := ⟨"", [.encourage, .support], .none, "园区经营者和其他社会组织设立农产品直销窗口、链接超市，增加销售网点，开展物流配送和电子商务、期货交易、拍卖等营销方式，促进农产品交易"⟩
theorem rule_959e08de7261_41 (e : Evidence) (cs : List Claim) :
    review check_959e08de7261_41 e cs = .matchesText ↔ applies check_959e08de7261_41 e cs :=
  matches_iff check_959e08de7261_41 e cs
example : tests check_959e08de7261_41 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd2748c10ac
原文节选
第六条（节选）　鼓励和支持开展生活垃圾分类处理的科技创新，促进生活垃圾减量化、资源化、无害化新技术、新工艺、新材料、新设备的研究开发与转化利用，提高生活垃圾分类管理的科技水平。
政策表述与事项
-/
def check_8c4495325ef9_6 : Rule := ⟨"", [.encourage, .support], .none, "开展生活垃圾分类处理的科技创新，促进生活垃圾减量化、资源化、无害化新技术、新工艺、新材料、新设备的研究开发与转化利用，提高生活垃圾分类管理的科技水平"⟩
theorem rule_8c4495325ef9_6 (e : Evidence) (cs : List Claim) :
    review check_8c4495325ef9_6 e cs = .matchesText ↔ applies check_8c4495325ef9_6 e cs :=
  matches_iff check_8c4495325ef9_6 e cs
example : tests check_8c4495325ef9_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd2748c10ac
原文节选
第八条（节选）　倡导、支持全社会践行绿色低碳生活方式，减少生活垃圾产生。
政策表述与事项
-/
def check_8c4495325ef9_8 : Rule := ⟨"", [.advocate, .support], .none, "全社会践行绿色低碳生活方式，减少生活垃圾产生"⟩
theorem rule_8c4495325ef9_8 (e : Evidence) (cs : List Claim) :
    review check_8c4495325ef9_8 e cs = .matchesText ↔ applies check_8c4495325ef9_8 e cs :=
  matches_iff check_8c4495325ef9_8 e cs
example : tests check_8c4495325ef9_8 =
    [.notStated, .matchesText, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd2748c10ac
原文节选
第三十三条（节选）　鼓励设区的市、县（市、区）人民政府跨区域共建共享生活垃圾处理设施，探索建立生活垃圾跨区域处理生态保护补偿机制，合理确定补偿原则，明确补偿标准。
政策表述与事项
-/
def check_8c4495325ef9_33 : Rule := ⟨"", [.encourage], .none, "设区的市、县（市、区）人民政府跨区域共建共享生活垃圾处理设施，探索建立生活垃圾跨区域处理生态保护补偿机制，合理确定补偿原则，明确补偿标准"⟩
theorem rule_8c4495325ef9_33 (e : Evidence) (cs : List Claim) :
    review check_8c4495325ef9_33 e cs = .matchesText ↔ applies check_8c4495325ef9_33 e cs :=
  matches_iff check_8c4495325ef9_33 e cs
example : tests check_8c4495325ef9_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd2748c10ac
原文节选
第四十条（节选）　鼓励再生资源回收经营者创新回收模式，在住宅小区、商场、超市等场所设置回收点，采用回收包装物、以旧换新、设置智能回收机等方式进行再生资源回收利用。
政策表述与事项
-/
def check_8c4495325ef9_40 : Rule := ⟨"", [.encourage], .none, "再生资源回收经营者创新回收模式，在住宅小区、商场、超市等场所设置回收点，采用回收包装物、以旧换新、设置智能回收机等方式进行再生资源回收利用"⟩
theorem rule_8c4495325ef9_40 (e : Evidence) (cs : List Claim) :
    review check_8c4495325ef9_40 e cs = .matchesText ↔ applies check_8c4495325ef9_40 e cs :=
  matches_iff check_8c4495325ef9_40 e cs
example : tests check_8c4495325ef9_40 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15dd2748c10ac
原文节选
第四十八条（节选）　鼓励通过政府购买服务、政府与社会资本合作等方式，选择有能力、信誉好的市场主体承担生活垃圾收集、运输和处置工作。
政策表述与方式
-/
def check_8c4495325ef9_48 : Rule := ⟨"", [.encourage], .method "通过政府购买服务、政府与社会资本合作等方式", "选择有能力、信誉好的市场主体承担生活垃圾收集、运输和处置工作"⟩
theorem rule_8c4495325ef9_48 (e : Evidence) (cs : List Claim) :
    review check_8c4495325ef9_48 e cs = .matchesText ↔ applies check_8c4495325ef9_48 e cs :=
  matches_iff check_8c4495325ef9_48 e cs
example : tests check_8c4495325ef9_48 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eb65f6bc32cbd
原文节选
第十八条（节选）　支持企业建立种业基地，加强产学研创新协作，促进植物新品种转化和农业新技术推广。
政策表述与事项
-/
def check_4c67cd539f8b_18 : Rule := ⟨"", [.support], .none, "企业建立种业基地，加强产学研创新协作，促进植物新品种转化和农业新技术推广"⟩
theorem rule_4c67cd539f8b_18 (e : Evidence) (cs : List Claim) :
    review check_4c67cd539f8b_18 e cs = .matchesText ↔ applies check_4c67cd539f8b_18 e cs :=
  matches_iff check_4c67cd539f8b_18 e cs
example : tests check_4c67cd539f8b_18 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eb65f6bc32cbd
原文节选
第三十九条（节选）　引导相关调解组织进驻展会，建立展会知识产权纠纷快速调解渠道。
政策表述与事项
-/
def check_4c67cd539f8b_39 : Rule := ⟨"", [.guide], .none, "相关调解组织进驻展会，建立展会知识产权纠纷快速调解渠道"⟩
theorem rule_4c67cd539f8b_39 (e : Evidence) (cs : List Claim) :
    review check_4c67cd539f8b_39 e cs = .matchesText ↔ applies check_4c67cd539f8b_39 e cs :=
  matches_iff check_4c67cd539f8b_39 e cs
example : tests check_4c67cd539f8b_39 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省石峁遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d565d7094
原文节选
第二十五条（节选）　鼓励利用石峁遗址出土文物及其研究成果，宣传遗址独特的历史文化价值。
政策表述与事项
-/
def check_e26d9d33de57_25 : Rule := ⟨"", [.encourage], .none, "利用石峁遗址出土文物及其研究成果，宣传遗址独特的历史文化价值"⟩
theorem rule_e26d9d33de57_25 (e : Evidence) (cs : List Claim) :
    review check_e26d9d33de57_25 e cs = .matchesText ↔ applies check_e26d9d33de57_25 e cs :=
  matches_iff check_e26d9d33de57_25 e cs
example : tests check_e26d9d33de57_25 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文节选
第五条（节选）　鼓励国内外投资者以独资、合资、合作等多种形式，依法勘查、开采矿产资源。
政策表述与事项
-/
def check_eca64a133a9b_5 : Rule := ⟨"", [.encourage], .none, "国内外投资者以独资、合资、合作等多种形式，依法勘查、开采矿产资源"⟩
theorem rule_eca64a133a9b_5 (e : Evidence) (cs : List Claim) :
    review check_eca64a133a9b_5 e cs = .matchesText ↔ applies check_eca64a133a9b_5 e cs :=
  matches_iff check_eca64a133a9b_5 e cs
example : tests check_eca64a133a9b_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a1c62ce5f25
原文节选
第十一条（节选）　鼓励市场主体建立健全内部信用管理制度，提升信用管理能力，防范信用风险，参与信用建设示范创建等活动。
政策表述与事项
-/
def check_4f2315f8572f_11 : Rule := ⟨"", [.encourage], .none, "市场主体建立健全内部信用管理制度，提升信用管理能力，防范信用风险，参与信用建设示范创建等活动"⟩
theorem rule_4f2315f8572f_11 (e : Evidence) (cs : List Claim) :
    review check_4f2315f8572f_11 e cs = .matchesText ↔ applies check_4f2315f8572f_11 e cs :=
  matches_iff check_4f2315f8572f_11 e cs
example : tests check_4f2315f8572f_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7a1c62ce5f25
原文节选
第二十一条（节选）　鼓励信用服务机构、社会组织以及其他企事业单位等对其在业务活动中产生或者获取的信用信息进行记录和整合，并与信用信息共享平台交换共享。
政策表述与事项
-/
def check_4f2315f8572f_21 : Rule := ⟨"", [.encourage], .none, "信用服务机构、社会组织以及其他企事业单位等对其在业务活动中产生或者获取的信用信息进行记录和整合，并与信用信息共享平台交换共享"⟩
theorem rule_4f2315f8572f_21 (e : Evidence) (cs : List Claim) :
    review check_4f2315f8572f_21 e cs = .matchesText ↔ applies check_4f2315f8572f_21 e cs :=
  matches_iff check_4f2315f8572f_21 e cs
example : tests check_4f2315f8572f_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b6242e70fb5
原文节选
第十条（节选）　鼓励科学技术研究开发机构和高等学校加大基础研究投入，建设基础研究基地。
政策表述与事项
-/
def check_44af9bd304ee_10 : Rule := ⟨"", [.encourage], .none, "科学技术研究开发机构和高等学校加大基础研究投入，建设基础研究基地"⟩
theorem rule_44af9bd304ee_10 (e : Evidence) (cs : List Claim) :
    review check_44af9bd304ee_10 e cs = .matchesText ↔ applies check_44af9bd304ee_10 e cs :=
  matches_iff check_44af9bd304ee_10 e cs
example : tests check_44af9bd304ee_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b6242e70fb5
原文节选
第十一条（节选）　鼓励科学技术研究开发机构、高等学校、企业和个人等出资设立联合项目，开展基础研究。
政策表述与事项
-/
def check_44af9bd304ee_11 : Rule := ⟨"", [.encourage], .none, "科学技术研究开发机构、高等学校、企业和个人等出资设立联合项目，开展基础研究"⟩
theorem rule_44af9bd304ee_11 (e : Evidence) (cs : List Claim) :
    review check_44af9bd304ee_11 e cs = .matchesText ↔ applies check_44af9bd304ee_11 e cs :=
  matches_iff check_44af9bd304ee_11 e cs
example : tests check_44af9bd304ee_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b6242e70fb5
原文节选
第十二条（节选）　支持科学技术研究开发机构、高等学校、企业等开展技术攻关项目，取得原始科技成果和自主知识产权。
政策表述与事项
-/
def check_44af9bd304ee_12 : Rule := ⟨"", [.support], .none, "科学技术研究开发机构、高等学校、企业等开展技术攻关项目，取得原始科技成果和自主知识产权"⟩
theorem rule_44af9bd304ee_12 (e : Evidence) (cs : List Claim) :
    review check_44af9bd304ee_12 e cs = .matchesText ↔ applies check_44af9bd304ee_12 e cs :=
  matches_iff check_44af9bd304ee_12 e cs
example : tests check_44af9bd304ee_12 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b6242e70fb5
原文节选
第十六条（节选）　鼓励科学技术研究开发机构、高等学校和企业投资兴办或者共建科技企业孵化器、大学科技园、众创空间、企业创新创业基地等服务平台和载体，为科技型中小企业提供办公与生产场地，以及融资、信息、技术咨询和管理培训等市场化配套服务。
政策表述与事项
-/
def check_44af9bd304ee_16 : Rule := ⟨"", [.encourage], .none, "科学技术研究开发机构、高等学校和企业投资兴办或者共建科技企业孵化器、大学科技园、众创空间、企业创新创业基地等服务平台和载体，为科技型中小企业提供办公与生产场地，以及融资、信息、技术咨询和管理培训等市场化配套服务"⟩
theorem rule_44af9bd304ee_16 (e : Evidence) (cs : List Claim) :
    review check_44af9bd304ee_16 e cs = .matchesText ↔ applies check_44af9bd304ee_16 e cs :=
  matches_iff check_44af9bd304ee_16 e cs
example : tests check_44af9bd304ee_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b6242e70fb5
原文节选
第二十一条（节选）　鼓励企业和科学技术研究开发机构、高等学校开展不同层次、各种形式的产学研合作，构建长效合作机制，联合建立科学技术研究开发机构和平台，协同推进技术研究开发与科技成果转化。
政策表述与事项
-/
def check_44af9bd304ee_21 : Rule := ⟨"", [.encourage], .none, "企业和科学技术研究开发机构、高等学校开展不同层次、各种形式的产学研合作，构建长效合作机制，联合建立科学技术研究开发机构和平台，协同推进技术研究开发与科技成果转化"⟩
theorem rule_44af9bd304ee_21 (e : Evidence) (cs : List Claim) :
    review check_44af9bd304ee_21 e cs = .matchesText ↔ applies check_44af9bd304ee_21 e cs :=
  matches_iff check_44af9bd304ee_21 e cs
example : tests check_44af9bd304ee_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b6242e70fb5
原文节选
第二十二条（节选）　鼓励企业提升知识产权创造、运用、保护和管理能力，提高知识产权质量和效益，增强自主创新能力和市场竞争能力。
政策表述与事项
-/
def check_44af9bd304ee_22 : Rule := ⟨"", [.encourage], .none, "企业提升知识产权创造、运用、保护和管理能力，提高知识产权质量和效益，增强自主创新能力和市场竞争能力"⟩
theorem rule_44af9bd304ee_22 (e : Evidence) (cs : List Claim) :
    review check_44af9bd304ee_22 e cs = .matchesText ↔ applies check_44af9bd304ee_22 e cs :=
  matches_iff check_44af9bd304ee_22 e cs
example : tests check_44af9bd304ee_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省秦始皇陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec98d0fe7226
原文节选
第四条（节选）　鼓励支持秦始皇陵文物考古和文化研究，诠释、展示、传播历史文化，弘扬社会主义核心价值观，坚定文化自信，传承中华文明。
政策表述与事项
-/
def check_b8971c3d0208_4 : Rule := ⟨"", [.encourage, .support], .none, "秦始皇陵文物考古和文化研究，诠释、展示、传播历史文化，弘扬社会主义核心价值观，坚定文化自信，传承中华文明"⟩
theorem rule_b8971c3d0208_4 (e : Evidence) (cs : List Claim) :
    review check_b8971c3d0208_4 e cs = .matchesText ↔ applies check_b8971c3d0208_4 e cs :=
  matches_iff check_b8971c3d0208_4 e cs
example : tests check_b8971c3d0208_4 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省秦腔艺术保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a1e82a508d4
原文节选
第八条（节选）　鼓励公民、法人和非法人组织依法设立秦腔艺术营业性表演团体，成立秦腔艺术社会组织、自乐班等，建设秦腔艺术展示、传习场所，从事秦腔艺术演出展示、传承普及等活动。
政策表述与事项
-/
def check_e4bf013a2fbe_8 : Rule := ⟨"", [.encourage], .none, "公民、法人和非法人组织依法设立秦腔艺术营业性表演团体，成立秦腔艺术社会组织、自乐班等，建设秦腔艺术展示、传习场所，从事秦腔艺术演出展示、传承普及等活动"⟩
theorem rule_e4bf013a2fbe_8 (e : Evidence) (cs : List Claim) :
    review check_e4bf013a2fbe_8 e cs = .matchesText ↔ applies check_e4bf013a2fbe_8 e cs :=
  matches_iff check_e4bf013a2fbe_8 e cs
example : tests check_e4bf013a2fbe_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省秦腔艺术保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a1e82a508d4
原文节选
第十六条（节选）　支持秦腔代表性传承人、艺术名家通过收徒传艺的方式，传承秦腔艺术流派、优秀剧目和表演、作曲、演奏、舞美设计等技艺。
政策表述与事项
-/
def check_e4bf013a2fbe_16 : Rule := ⟨"", [.support], .none, "秦腔代表性传承人、艺术名家通过收徒传艺的方式，传承秦腔艺术流派、优秀剧目和表演、作曲、演奏、舞美设计等技艺"⟩
theorem rule_e4bf013a2fbe_16 (e : Evidence) (cs : List Claim) :
    review check_e4bf013a2fbe_16 e cs = .matchesText ↔ applies check_e4bf013a2fbe_16 e cs :=
  matches_iff check_e4bf013a2fbe_16 e cs
example : tests check_e4bf013a2fbe_16 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省秦腔艺术保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a1e82a508d4
原文节选
第十九条（节选）　支持有条件的院校开设秦腔艺术编剧、导演、作曲、表演、演奏、舞台美术等专业，提高办学层次，逐步形成秦腔艺术人才培养学历教育体系。
政策表述与资格
-/
def check_e4bf013a2fbe_19 : Rule := ⟨"", [.support], .qualification "有条件的", "院校开设秦腔艺术编剧、导演、作曲、表演、演奏、舞台美术等专业，提高办学层次，逐步形成秦腔艺术人才培养学历教育体系"⟩
theorem rule_e4bf013a2fbe_19 (e : Evidence) (cs : List Claim) :
    review check_e4bf013a2fbe_19 e cs = .matchesText ↔ applies check_e4bf013a2fbe_19 e cs :=
  matches_iff check_e4bf013a2fbe_19 e cs
example : tests check_e4bf013a2fbe_19 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省秦腔艺术保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a1e82a508d4
原文节选
第二十七条（节选）　鼓励秦腔院团为秦腔艺术社会组织、自乐班提供指导，提高其专业表演水平。
政策表述与事项
-/
def check_e4bf013a2fbe_27 : Rule := ⟨"", [.encourage], .none, "秦腔院团为秦腔艺术社会组织、自乐班提供指导，提高其专业表演水平"⟩
theorem rule_e4bf013a2fbe_27 (e : Evidence) (cs : List Claim) :
    review check_e4bf013a2fbe_27 e cs = .matchesText ↔ applies check_e4bf013a2fbe_27 e cs :=
  matches_iff check_e4bf013a2fbe_27 e cs
example : tests check_e4bf013a2fbe_27 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省秦腔艺术保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f7a1e82a508d4
原文节选
第二十九条（节选）　鼓励秦腔院团开拓演出市场，加强优秀剧目宣传推广，开展驻场演出和巡演，创作、编排、演出适合年轻消费群体观演需求的优秀剧目。
政策表述与事项
-/
def check_e4bf013a2fbe_29 : Rule := ⟨"", [.encourage], .none, "秦腔院团开拓演出市场，加强优秀剧目宣传推广，开展驻场演出和巡演，创作、编排、演出适合年轻消费群体观演需求的优秀剧目"⟩
theorem rule_e4bf013a2fbe_29 (e : Evidence) (cs : List Claim) :
    review check_e4bf013a2fbe_29 e cs = .matchesText ↔ applies check_e4bf013a2fbe_29 e cs :=
  matches_iff check_e4bf013a2fbe_29 e cs
example : tests check_e4bf013a2fbe_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193fce9f6d277f7
原文节选
第二十四条（节选）　鼓励有条件的高等院校加强节水技术创新，搭建节水创新平台，推进产学研用一体化工作。
政策表述与资格
-/
def check_d0ebfe740a93_24 : Rule := ⟨"", [.encourage], .qualification "有条件的", "高等院校加强节水技术创新，搭建节水创新平台，推进产学研用一体化工作"⟩
theorem rule_d0ebfe740a93_24 (e : Evidence) (cs : List Claim) :
    review check_d0ebfe740a93_24 e cs = .matchesText ↔ applies check_d0ebfe740a93_24 e cs :=
  matches_iff check_d0ebfe740a93_24 e cs
example : tests check_d0ebfe740a93_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《陕西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b1126d2
原文节选
第二十条（节选）　倡导城乡居民采取节约型消费方式，使用节能型产品、公共交通工具等，降低社会能源消耗。
政策表述与事项
-/
def check_4c1341e9c87e_20 : Rule := ⟨"", [.advocate], .none, "城乡居民采取节约型消费方式，使用节能型产品、公共交通工具等，降低社会能源消耗"⟩
theorem rule_4c1341e9c87e_20 (e : Evidence) (cs : List Claim) :
    review check_4c1341e9c87e_20 e cs = .matchesText ↔ applies check_4c1341e9c87e_20 e cs :=
  matches_iff check_4c1341e9c87e_20 e cs
example : tests check_4c1341e9c87e_20 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b1126d2
原文节选
第四十四条（节选）　鼓励和支持用能单位通过合同能源管理、能效水平对标、能效标识管理、设备融资租赁等市场机制推动技术改造和更新，降低能耗，节约能源。
政策表述与事项
-/
def check_4c1341e9c87e_44 : Rule := ⟨"", [.encourage, .support], .none, "用能单位通过合同能源管理、能效水平对标、能效标识管理、设备融资租赁等市场机制推动技术改造和更新，降低能耗，节约能源"⟩
theorem rule_4c1341e9c87e_44 (e : Evidence) (cs : List Claim) :
    review check_4c1341e9c87e_44 e cs = .matchesText ↔ applies check_4c1341e9c87e_44 e cs :=
  matches_iff check_4c1341e9c87e_44 e cs
example : tests check_4c1341e9c87e_44 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省质量检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434d20ef400e4
原文节选
第七条（节选）　鼓励质量检验机构采用先进技术，实行科学质量管理方法从事质量检验。
政策表述与事项
-/
def check_de5a51cdc7f9_7 : Rule := ⟨"", [.encourage], .none, "质量检验机构采用先进技术，实行科学质量管理方法从事质量检验"⟩
theorem rule_de5a51cdc7f9_7 (e : Evidence) (cs : List Claim) :
    review check_de5a51cdc7f9_7 e cs = .matchesText ↔ applies check_de5a51cdc7f9_7 e cs :=
  matches_iff check_de5a51cdc7f9_7 e cs
example : tests check_de5a51cdc7f9_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348e27aa7f34
原文节选
第五条（节选）　鼓励和支持发展多种所有制的快递企业扩展快递业务，满足社会各方面的需要。
政策表述与事项
-/
def check_1dd78c77459d_5 : Rule := ⟨"", [.encourage, .support], .none, "发展多种所有制的快递企业扩展快递业务，满足社会各方面的需要"⟩
theorem rule_1dd78c77459d_5 (e : Evidence) (cs : List Claim) :
    review check_1dd78c77459d_5 e cs = .matchesText ↔ applies check_1dd78c77459d_5 e cs :=
  matches_iff check_1dd78c77459d_5 e cs
example : tests check_1dd78c77459d_5 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文节选
第八条（节选）　本省鼓励和支持防震减灾科学技术研究，参与国际、国内合作交流，推广应用先进的科学技术成果，提高防震减灾工作水平。
政策表述与事项
-/
def check_0e4ea36d8450_8 : Rule := ⟨"本省", [.encourage, .support], .none, "防震减灾科学技术研究，参与国际、国内合作交流，推广应用先进的科学技术成果，提高防震减灾工作水平"⟩
theorem rule_0e4ea36d8450_8 (e : Evidence) (cs : List Claim) :
    review check_0e4ea36d8450_8 e cs = .matchesText ↔ applies check_0e4ea36d8450_8 e cs :=
  matches_iff check_0e4ea36d8450_8 e cs
example : tests check_0e4ea36d8450_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省食盐管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a3ca4463e8e
原文节选
第十三条（节选）　鼓励食盐定点生产企业、批发企业通过电子商务、连锁经营、物流配送等方式，依法拓展销售渠道，为公众提供便捷、高效的优质服务。
政策表述与事项
-/
def check_3dbf31db2e1d_13 : Rule := ⟨"", [.encourage], .none, "食盐定点生产企业、批发企业通过电子商务、连锁经营、物流配送等方式，依法拓展销售渠道，为公众提供便捷、高效的优质服务"⟩
theorem rule_3dbf31db2e1d_13 (e : Evidence) (cs : List Claim) :
    review check_3dbf31db2e1d_13 e cs = .matchesText ↔ applies check_3dbf31db2e1d_13 e cs :=
  matches_iff check_3dbf31db2e1d_13 e cs
example : tests check_3dbf31db2e1d_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50637634907
原文节选
第十一条（节选）　鼓励单位和个人进行高新技术的研究开发，取得相应的知识产权，并将高新技术成果转化或者产业化。
政策表述与事项
-/
def check_28b65dc24aef_11 : Rule := ⟨"", [.encourage], .none, "单位和个人进行高新技术的研究开发，取得相应的知识产权，并将高新技术成果转化或者产业化"⟩
theorem rule_28b65dc24aef_11 (e : Evidence) (cs : List Claim) :
    review check_28b65dc24aef_11 e cs = .matchesText ↔ applies check_28b65dc24aef_11 e cs :=
  matches_iff check_28b65dc24aef_11 e cs
example : tests check_28b65dc24aef_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50637634907
原文节选
第十二条（节选）　鼓励高等院校、科研机构以及个人以高新技术成果参与企业技术改造或者以高新技术成果作价出资等方式参与创办高新技术企业，其所占企业股份的比例，由投资各方依法约定。
政策表述与事项
-/
def check_28b65dc24aef_12 : Rule := ⟨"", [.encourage], .none, "高等院校、科研机构以及个人以高新技术成果参与企业技术改造或者以高新技术成果作价出资等方式参与创办高新技术企业，其所占企业股份的比例，由投资各方依法约定"⟩
theorem rule_28b65dc24aef_12 (e : Evidence) (cs : List Claim) :
    review check_28b65dc24aef_12 e cs = .matchesText ↔ applies check_28b65dc24aef_12 e cs :=
  matches_iff check_28b65dc24aef_12 e cs
example : tests check_28b65dc24aef_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50637634907
原文节选
第三十条（节选）　鼓励、引导高新技术产业发展项目和高新技术企业按照本省高新技术产业发展总体规划和布局，向高新技术产业开发区或者高技术产业基地聚集发展。
政策表述与事项
-/
def check_28b65dc24aef_30 : Rule := ⟨"", [.encourage, .guide], .none, "高新技术产业发展项目和高新技术企业按照本省高新技术产业发展总体规划和布局，向高新技术产业开发区或者高技术产业基地聚集发展"⟩
theorem rule_28b65dc24aef_30 (e : Evidence) (cs : List Claim) :
    review check_28b65dc24aef_30 e cs = .matchesText ↔ applies check_28b65dc24aef_30 e cs :=
  matches_iff check_28b65dc24aef_30 e cs
example : tests check_28b65dc24aef_30 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50637634907
原文节选
第四十一条（节选）　鼓励单位和个人设立创业投资企业，依法开展创业投资业务。
政策表述与事项
-/
def check_28b65dc24aef_41 : Rule := ⟨"", [.encourage], .none, "单位和个人设立创业投资企业，依法开展创业投资业务"⟩
theorem rule_28b65dc24aef_41 (e : Evidence) (cs : List Claim) :
    review check_28b65dc24aef_41 e cs = .matchesText ↔ applies check_28b65dc24aef_41 e cs :=
  matches_iff check_28b65dc24aef_41 e cs
example : tests check_28b65dc24aef_41 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省黄帝陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194e4bc961932e4
原文节选
第四条（节选）　鼓励支持黄帝陵文物和文化价值挖掘阐释，传承中华文明，弘扬社会主义核心价值观，铸牢中华民族共同体意识。
政策表述与事项
-/
def check_8a1329c7f4f4_4 : Rule := ⟨"", [.encourage, .support], .none, "黄帝陵文物和文化价值挖掘阐释，传承中华文明，弘扬社会主义核心价值观，铸牢中华民族共同体意识"⟩
theorem rule_8a1329c7f4f4_4 (e : Evidence) (cs : List Claim) :
    review check_8a1329c7f4f4_4 e cs = .matchesText ↔ applies check_8a1329c7f4f4_4 e cs :=
  matches_iff check_8a1329c7f4f4_4 e cs
example : tests check_8a1329c7f4f4_4 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省黄帝陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194e4bc961932e4
原文节选
第十九条（节选）　鼓励和支持利用黄帝陵文物资源及其研究成果，宣传黄帝陵历史文化价值，讲好黄帝陵故事，传播更多承载中华文化、中国精神的价值符号和文化产品。
政策表述与事项
-/
def check_8a1329c7f4f4_19 : Rule := ⟨"", [.encourage, .support], .none, "利用黄帝陵文物资源及其研究成果，宣传黄帝陵历史文化价值，讲好黄帝陵故事，传播更多承载中华文化、中国精神的价值符号和文化产品"⟩
theorem rule_8a1329c7f4f4_19 (e : Evidence) (cs : List Claim) :
    review check_8a1329c7f4f4_19 e cs = .matchesText ↔ applies check_8a1329c7f4f4_19 e cs :=
  matches_iff check_8a1329c7f4f4_19 e cs
example : tests check_8a1329c7f4f4_19 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《陕西省黄帝陵保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194e4bc961932e4
原文节选
第二十五条（节选）　鼓励支持博物馆、图书馆、文化馆等公共文化服务机构，通过设立黄帝陵文化展区、宣传栏，举办专题讲座、读书活动等方式传播黄帝陵文化。
政策表述与事项
-/
def check_8a1329c7f4f4_25 : Rule := ⟨"", [.encourage, .support], .none, "博物馆、图书馆、文化馆等公共文化服务机构，通过设立黄帝陵文化展区、宣传栏，举办专题讲座、读书活动等方式传播黄帝陵文化"⟩
theorem rule_8a1329c7f4f4_25 (e : Evidence) (cs : List Claim) :
    review check_8a1329c7f4f4_25 e cs = .matchesText ↔ applies check_8a1329c7f4f4_25 e cs :=
  matches_iff check_8a1329c7f4f4_25 e cs
example : tests check_8a1329c7f4f4_25 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

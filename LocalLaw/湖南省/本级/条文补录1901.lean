import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第二十六条（节选）　支持开展资本项目外汇支付便利化改革，简化资本项目外汇支付手续，放宽跨国公司跨境资金集中运营管理准入条件，促进跨境投融资结算便利化。
政策表述与事项
-/
def check_d2f6b02d9abf_26 : Rule := ⟨"", [.support], .none, "开展资本项目外汇支付便利化改革，简化资本项目外汇支付手续，放宽跨国公司跨境资金集中运营管理准入条件，促进跨境投融资结算便利化"⟩
theorem rule_d2f6b02d9abf_26 (e : Evidence) (cs : List Claim) :
    review check_d2f6b02d9abf_26 e cs = .matchesText ↔ applies check_d2f6b02d9abf_26 e cs :=
  matches_iff check_d2f6b02d9abf_26 e cs
example : tests check_d2f6b02d9abf_26 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第二十八条（节选）　鼓励各类金融机构在符合国家相关法律法规的前提下，在自贸试验区设立分支机构，进行金融产品、业务和服务等方面的创新。
政策表述与事项
-/
def check_d2f6b02d9abf_28 : Rule := ⟨"", [.encourage], .none, "各类金融机构在符合国家相关法律法规的前提下，在自贸试验区设立分支机构，进行金融产品、业务和服务等方面的创新"⟩
theorem rule_d2f6b02d9abf_28 (e : Evidence) (cs : List Claim) :
    review check_d2f6b02d9abf_28 e cs = .matchesText ↔ applies check_d2f6b02d9abf_28 e cs :=
  matches_iff check_d2f6b02d9abf_28 e cs
example : tests check_d2f6b02d9abf_28 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第三十五条（节选）　支持郴州开辟直通港澳的快速通道，建设湘粤赣省际区域物流枢纽。
政策表述与事项
-/
def check_d2f6b02d9abf_35 : Rule := ⟨"", [.support], .none, "郴州开辟直通港澳的快速通道，建设湘粤赣省际区域物流枢纽"⟩
theorem rule_d2f6b02d9abf_35 (e : Evidence) (cs : List Claim) :
    review check_d2f6b02d9abf_35 e cs = .matchesText ↔ applies check_d2f6b02d9abf_35 e cs :=
  matches_iff check_d2f6b02d9abf_35 e cs
example : tests check_d2f6b02d9abf_35 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第五十四条（节选）　鼓励片区管理机构以领导聘任制、人员合同制和薪酬绩效制等形式引进高层次人才和急需人才，加强人才培养和人才引进。
政策表述与事项
-/
def check_d2f6b02d9abf_54 : Rule := ⟨"", [.encourage], .none, "片区管理机构以领导聘任制、人员合同制和薪酬绩效制等形式引进高层次人才和急需人才，加强人才培养和人才引进"⟩
theorem rule_d2f6b02d9abf_54 (e : Evidence) (cs : List Claim) :
    review check_d2f6b02d9abf_54 e cs = .matchesText ↔ applies check_d2f6b02d9abf_54 e cs :=
  matches_iff check_d2f6b02d9abf_54 e cs
example : tests check_d2f6b02d9abf_54 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26412794c91
原文节选
第六条（节选）　支持农产品批发市场、综合加工配送中心、产地集中配送中心建设，健全农产品冷链仓储物流体系，建立农产品销售公共服务平台；
政策表述与事项
-/
def check_6454d1955f5a_6 : Rule := ⟨"", [.support], .none, "农产品批发市场、综合加工配送中心、产地集中配送中心建设，健全农产品冷链仓储物流体系，建立农产品销售公共服务平台"⟩
theorem rule_6454d1955f5a_6 (e : Evidence) (cs : List Claim) :
    review check_6454d1955f5a_6 e cs = .matchesText ↔ applies check_6454d1955f5a_6 e cs :=
  matches_iff check_6454d1955f5a_6 e cs
example : tests check_6454d1955f5a_6 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019401d102b70af3
原文节选
第四条（节选）　鼓励各地区、各部门结合实际，在法治框架内积极探索创新优化营商环境的改革举措，推广省内省外行之有效的优化营商环境改革举措。
政策表述与事项
-/
def check_383ee5cc2574_4 : Rule := ⟨"", [.encourage], .none, "各地区、各部门结合实际，在法治框架内积极探索创新优化营商环境的改革举措，推广省内省外行之有效的优化营商环境改革举措"⟩
theorem rule_383ee5cc2574_4 (e : Evidence) (cs : List Claim) :
    review check_383ee5cc2574_4 e cs = .matchesText ↔ applies check_383ee5cc2574_4 e cs :=
  matches_iff check_383ee5cc2574_4 e cs
example : tests check_383ee5cc2574_4 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb47019999d5e2a279d4
原文节选
第二十条（节选）　鼓励原住村（居）民在原址居住，从事非物质文化遗产传承和利用、当地特色产业的生产经营等相关活动。
政策表述与事项
-/
def check_a313fc5eb6e1_20 : Rule := ⟨"", [.encourage], .none, "原住村（居）民在原址居住，从事非物质文化遗产传承和利用、当地特色产业的生产经营等相关活动"⟩
theorem rule_a313fc5eb6e1_20 (e : Evidence) (cs : List Claim) :
    review check_a313fc5eb6e1_20 e cs = .matchesText ↔ applies check_a313fc5eb6e1_20 e cs :=
  matches_iff check_a313fc5eb6e1_20 e cs
example : tests check_a313fc5eb6e1_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省体育后备人才培养条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1fc9edc42607
原文节选
第八条（节选）　鼓励依托体育传统特色学校建立由小学、初中、高中组成的体育后备人才对口升学培养体系，开展相同项目体育训练。
政策表述与事项
-/
def check_0014102361e9_8 : Rule := ⟨"", [.encourage], .none, "依托体育传统特色学校建立由小学、初中、高中组成的体育后备人才对口升学培养体系，开展相同项目体育训练"⟩
theorem rule_0014102361e9_8 (e : Evidence) (cs : List Claim) :
    review check_0014102361e9_8 e cs = .matchesText ↔ applies check_0014102361e9_8 e cs :=
  matches_iff check_0014102361e9_8 e cs
example : tests check_0014102361e9_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省体育后备人才培养条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1fc9edc42607
原文节选
第九条（节选）　鼓励体育运动学校与普通中小学校以联办、共建的方式联合办学，设立新型体育运动学校。
政策表述与事项
-/
def check_0014102361e9_9 : Rule := ⟨"", [.encourage], .none, "体育运动学校与普通中小学校以联办、共建的方式联合办学，设立新型体育运动学校"⟩
theorem rule_0014102361e9_9 (e : Evidence) (cs : List Claim) :
    review check_0014102361e9_9 e cs = .matchesText ↔ applies check_0014102361e9_9 e cs :=
  matches_iff check_0014102361e9_9 e cs
example : tests check_0014102361e9_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省促进金融支持科技型中小企业创新发展若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961433cb5c4fe7
原文节选
第六条（节选）　鼓励金融机构开展符合科技型中小企业需求特点、与抵押担保有机结合的知识产权质押融资业务，推进知识产权证券化，优化融资服务体系。
政策表述与事项
-/
def check_1e4949aef3e2_6 : Rule := ⟨"", [.encourage], .none, "金融机构开展符合科技型中小企业需求特点、与抵押担保有机结合的知识产权质押融资业务，推进知识产权证券化，优化融资服务体系"⟩
theorem rule_1e4949aef3e2_6 (e : Evidence) (cs : List Claim) :
    review check_1e4949aef3e2_6 e cs = .matchesText ↔ applies check_1e4949aef3e2_6 e cs :=
  matches_iff check_1e4949aef3e2_6 e cs
example : tests check_1e4949aef3e2_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bef426d67c3
原文节选
第十四条（节选）　鼓励经营管理者对已建成的医院、疗养院、酒店、宾馆、旅社等具有休息居住属性的公共建筑采取增设隔音材料、优化隔声门窗等措施，防止、减轻噪声污染。
政策表述与事项
-/
def check_6363cb16537e_14 : Rule := ⟨"", [.encourage], .none, "经营管理者对已建成的医院、疗养院、酒店、宾馆、旅社等具有休息居住属性的公共建筑采取增设隔音材料、优化隔声门窗等措施，防止、减轻噪声污染"⟩
theorem rule_6363cb16537e_14 (e : Evidence) (cs : List Claim) :
    review check_6363cb16537e_14 e cs = .matchesText ↔ applies check_6363cb16537e_14 e cs :=
  matches_iff check_6363cb16537e_14 e cs
example : tests check_6363cb16537e_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省城镇居民住宅区消防安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ea2cb3c8a7a40
原文节选
第十条（节选）　鼓励城镇居民住宅区应用大数据、物联网等新兴科技，采用消防设施联网监测、火灾自动报警、电气火灾智能监测、电动车智能充电设施、智能电梯控制系统等技防、物防措施。
政策表述与事项
-/
def check_7d0b331d56b6_10 : Rule := ⟨"", [.encourage], .none, "城镇居民住宅区应用大数据、物联网等新兴科技，采用消防设施联网监测、火灾自动报警、电气火灾智能监测、电动车智能充电设施、智能电梯控制系统等技防、物防措施"⟩
theorem rule_7d0b331d56b6_10 (e : Evidence) (cs : List Claim) :
    review check_7d0b331d56b6_10 e cs = .matchesText ↔ applies check_7d0b331d56b6_10 e cs :=
  matches_iff check_7d0b331d56b6_10 e cs
example : tests check_7d0b331d56b6_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c8deb1b0bfd
原文节选
第三十二条（节选）　鼓励大型企业集团、连锁经营企业在遴选供应商和合作方时，综合考核供应商和合作方的安全生产条件、安全生产标准化建设水平以及风险管控情况，带动上下游生产经营单位安全生产管理水平的提升。
政策表述与事项
-/
def check_a33ab50857a3_32 : Rule := ⟨"", [.encourage], .none, "大型企业集团、连锁经营企业在遴选供应商和合作方时，综合考核供应商和合作方的安全生产条件、安全生产标准化建设水平以及风险管控情况，带动上下游生产经营单位安全生产管理水平的提升"⟩
theorem rule_a33ab50857a3_32 (e : Evidence) (cs : List Claim) :
    review check_a33ab50857a3_32 e cs = .matchesText ↔ applies check_a33ab50857a3_32 e cs :=
  matches_iff check_a33ab50857a3_32 e cs
example : tests check_a33ab50857a3_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c8deb1b0bfd
原文节选
第四十条（节选）　鼓励生产经营单位按照县级以上人民政府负有安全生产监督管理职责的部门明确的检查事项的具体检查内容和标准开展自检，将自检结果及证明材料报送县级以上人民政府负有安全生产监督管理职责的部门。
政策表述与事项
-/
def check_a33ab50857a3_40 : Rule := ⟨"", [.encourage], .none, "生产经营单位按照县级以上人民政府负有安全生产监督管理职责的部门明确的检查事项的具体检查内容和标准开展自检，将自检结果及证明材料报送县级以上人民政府负有安全生产监督管理职责的部门"⟩
theorem rule_a33ab50857a3_40 (e : Evidence) (cs : List Claim) :
    review check_a33ab50857a3_40 e cs = .matchesText ↔ applies check_a33ab50857a3_40 e cs :=
  matches_iff check_a33ab50857a3_40 e cs
example : tests check_a33ab50857a3_40 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国中医药法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a51c0cb7234
原文节选
第六条（节选）　鼓励取得非中医类别医师资格的医师学习研究和运用中医理论与诊疗技术，促进中医药的传承创新发展。
政策表述与事项
-/
def check_74c4c22163d5_6 : Rule := ⟨"", [.encourage], .none, "取得非中医类别医师资格的医师学习研究和运用中医理论与诊疗技术，促进中医药的传承创新发展"⟩
theorem rule_74c4c22163d5_6 (e : Evidence) (cs : List Claim) :
    review check_74c4c22163d5_6 e cs = .matchesText ↔ applies check_74c4c22163d5_6 e cs :=
  matches_iff check_74c4c22163d5_6 e cs
example : tests check_74c4c22163d5_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国中医药法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a51c0cb7234
原文节选
第二十二条（节选）　支持结合现代科学技术和传统中医药研究方法对理法方药的研究，不断提升中医诊断和治疗的精准度。
政策表述与事项
-/
def check_74c4c22163d5_22 : Rule := ⟨"", [.support], .none, "结合现代科学技术和传统中医药研究方法对理法方药的研究，不断提升中医诊断和治疗的精准度"⟩
theorem rule_74c4c22163d5_22 (e : Evidence) (cs : List Claim) :
    review check_74c4c22163d5_22 e cs = .matchesText ↔ applies check_74c4c22163d5_22 e cs :=
  matches_iff check_74c4c22163d5_22 e cs
example : tests check_74c4c22163d5_22 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b16bcea13d49
原文节选
第十三条（节选）　鼓励金融机构针对本省特色产业、特色产品创新金融产品，为中小企业提供高效的金融服务。
政策表述与事项
-/
def check_9df1f1e7481e_13 : Rule := ⟨"", [.encourage], .none, "金融机构针对本省特色产业、特色产品创新金融产品，为中小企业提供高效的金融服务"⟩
theorem rule_9df1f1e7481e_13 (e : Evidence) (cs : List Claim) :
    review check_9df1f1e7481e_13 e cs = .matchesText ↔ applies check_9df1f1e7481e_13 e cs :=
  matches_iff check_9df1f1e7481e_13 e cs
example : tests check_9df1f1e7481e_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f26410d44a91
原文节选
第十七条（节选）　支持会计机构和会计人员的工作，保障会计人员依法履行职责；
政策表述与事项
-/
def check_a645d43621d8_17 : Rule := ⟨"", [.support], .none, "会计机构和会计人员的工作，保障会计人员依法履行职责"⟩
theorem rule_a645d43621d8_17 (e : Evidence) (cs : List Claim) :
    review check_a645d43621d8_17 e cs = .matchesText ↔ applies check_a645d43621d8_17 e cs :=
  matches_iff check_a645d43621d8_17 e cs
example : tests check_a645d43621d8_17 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80189069e0b574545
原文节选
第十九条（节选）　鼓励保险机构开发适合农民专业合作社特点的保险产品，为农民专业合作社及其成员提供保险服务。
政策表述与事项
-/
def check_f303f6afd141_19 : Rule := ⟨"", [.encourage], .none, "保险机构开发适合农民专业合作社特点的保险产品，为农民专业合作社及其成员提供保险服务"⟩
theorem rule_f303f6afd141_19 (e : Evidence) (cs : List Claim) :
    review check_f303f6afd141_19 e cs = .matchesText ↔ applies check_f303f6afd141_19 e cs :=
  matches_iff check_f303f6afd141_19 e cs
example : tests check_f303f6afd141_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176936c33702390
原文节选
第十六条（节选）　鼓励台湾同胞投资企业独立或者联合高等院校、科研院所建立科技研发中心，研发具有自主知识产权的新技术、新产品、新工艺。
政策表述与事项
-/
def check_48b801e6f720_16 : Rule := ⟨"", [.encourage], .none, "台湾同胞投资企业独立或者联合高等院校、科研院所建立科技研发中心，研发具有自主知识产权的新技术、新产品、新工艺"⟩
theorem rule_48b801e6f720_16 (e : Evidence) (cs : List Claim) :
    review check_48b801e6f720_16 e cs = .matchesText ↔ applies check_48b801e6f720_16 e cs :=
  matches_iff check_48b801e6f720_16 e cs
example : tests check_48b801e6f720_16 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bfd06de2265
原文节选
第十二条（节选）　鼓励公民使用普通话，提高普通话水平。
政策表述与事项
-/
def check_113011d98c25_12 : Rule := ⟨"", [.encourage], .none, "公民使用普通话，提高普通话水平"⟩
theorem rule_113011d98c25_12 (e : Evidence) (cs : List Claim) :
    review check_113011d98c25_12 e cs = .matchesText ↔ applies check_113011d98c25_12 e cs :=
  matches_iff check_113011d98c25_12 e cs
example : tests check_113011d98c25_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987f0d790198823f768a0c3f
原文节选
第十七条（节选）　鼓励有关部门、企业事业单位采取措施，降低多孩家庭水、电、气等基本生活成本。
政策表述与事项
-/
def check_e1ec24e0b964_17 : Rule := ⟨"", [.encourage], .none, "有关部门、企业事业单位采取措施，降低多孩家庭水、电、气等基本生活成本"⟩
theorem rule_e1ec24e0b964_17 (e : Evidence) (cs : List Claim) :
    review check_e1ec24e0b964_17 e cs = .matchesText ↔ applies check_e1ec24e0b964_17 e cs :=
  matches_iff check_e1ec24e0b964_17 e cs
example : tests check_e1ec24e0b964_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08c03017bc2e5e4f700c3
原文节选
第十三条（节选）　鼓励城镇劳动者到农村承包荒山、荒地，从事种植业、养殖业，发展生态农业和农产品加工业。
政策表述与事项
-/
def check_af64e3cfc67c_13 : Rule := ⟨"", [.encourage], .none, "城镇劳动者到农村承包荒山、荒地，从事种植业、养殖业，发展生态农业和农产品加工业"⟩
theorem rule_af64e3cfc67c_13 (e : Evidence) (cs : List Claim) :
    review check_af64e3cfc67c_13 e cs = .matchesText ↔ applies check_af64e3cfc67c_13 e cs :=
  matches_iff check_af64e3cfc67c_13 e cs
example : tests check_af64e3cfc67c_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国未成年人保护法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900b2f6192165d
原文节选
第十五条（节选）　鼓励发展未成年人保护领域的社会组织，充分发挥相关社会组织和社会工作者在未成年人保护领域中的能力建设、心理干预、权益保护、法律服务、社会调查、教育矫治、社区矫正、家庭教育指导、家庭监护能力评估以及收养评估等专业优势。
政策表述与事项
-/
def check_b35fcc6b4aaa_15 : Rule := ⟨"", [.encourage], .none, "发展未成年人保护领域的社会组织，充分发挥相关社会组织和社会工作者在未成年人保护领域中的能力建设、心理干预、权益保护、法律服务、社会调查、教育矫治、社区矫正、家庭教育指导、家庭监护能力评估以及收养评估等专业优势"⟩
theorem rule_b35fcc6b4aaa_15 (e : Evidence) (cs : List Claim) :
    review check_b35fcc6b4aaa_15 e cs = .matchesText ↔ applies check_b35fcc6b4aaa_15 e cs :=
  matches_iff check_b35fcc6b4aaa_15 e cs
example : tests check_b35fcc6b4aaa_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c84e78f6d66b9
原文节选
第二十九条（节选）　鼓励支持残疾人参加县级以上人民政府及其有关部门组织举办的体育运动会或者文艺汇演，丰富残疾人精神文化生活；
政策表述与事项
-/
def check_8ff6bb81b949_29 : Rule := ⟨"", [.encourage, .support], .none, "残疾人参加县级以上人民政府及其有关部门组织举办的体育运动会或者文艺汇演，丰富残疾人精神文化生活"⟩
theorem rule_8ff6bb81b949_29 (e : Evidence) (cs : List Claim) :
    review check_8ff6bb81b949_29 e cs = .matchesText ↔ applies check_8ff6bb81b949_29 e cs :=
  matches_iff check_8ff6bb81b949_29 e cs
example : tests check_8ff6bb81b949_29 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国港口法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f264125d3ae4
原文节选
第五条（节选）　鼓励国内外经济组织和个人投资建设、经营港口，并保护其合法权益。
政策表述与事项
-/
def check_45418695b22d_5 : Rule := ⟨"", [.encourage], .none, "国内外经济组织和个人投资建设、经营港口，并保护其合法权益"⟩
theorem rule_45418695b22d_5 (e : Evidence) (cs : List Claim) :
    review check_45418695b22d_5 e cs = .matchesText ↔ applies check_45418695b22d_5 e cs :=
  matches_iff check_45418695b22d_5 e cs
example : tests check_45418695b22d_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189fbe203782b4d
原文节选
第六条（节选）　鼓励各级各类学校建立学校红十字会，发展红十字青少年会员，开展宣传红十字运动基本知识以及防溺水、防中毒、防交通事故等应急救护技能培训，进行人道主义教育，组织青少年以多种形式为孤寡老人、残疾人和其他需要救助的人员服务。
政策表述与事项
-/
def check_d16895b023b7_6 : Rule := ⟨"", [.encourage], .none, "各级各类学校建立学校红十字会，发展红十字青少年会员，开展宣传红十字运动基本知识以及防溺水、防中毒、防交通事故等应急救护技能培训，进行人道主义教育，组织青少年以多种形式为孤寡老人、残疾人和其他需要救助的人员服务"⟩
theorem rule_d16895b023b7_6 (e : Evidence) (cs : List Claim) :
    review check_d16895b023b7_6 e cs = .matchesText ↔ applies check_d16895b023b7_6 e cs :=
  matches_iff check_d16895b023b7_6 e cs
example : tests check_d16895b023b7_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d4e325fa
原文节选
第二十一条（节选）　鼓励和支持公民、法人及其他组织合理利用非物质文化遗产代表性项目，开发具有地方、民族特色和市场潜力的文化产品和文化服务，参与贸易、旅游等活动。
政策表述与事项
-/
def check_026da5afed9f_21 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人及其他组织合理利用非物质文化遗产代表性项目，开发具有地方、民族特色和市场潜力的文化产品和文化服务，参与贸易、旅游等活动"⟩
theorem rule_026da5afed9f_21 (e : Evidence) (cs : List Claim) :
    review check_026da5afed9f_21 e cs = .matchesText ↔ applies check_026da5afed9f_21 e cs :=
  matches_iff check_026da5afed9f_21 e cs
example : tests check_026da5afed9f_21 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6d4e325fa
原文节选
第二十四条（节选）　鼓励公民、法人及其他组织通过建设或者资助专题博物馆和传习所等方式，参与非物质文化遗产保护、保存工作。
政策表述与事项
-/
def check_026da5afed9f_24 : Rule := ⟨"", [.encourage], .none, "公民、法人及其他组织通过建设或者资助专题博物馆和传习所等方式，参与非物质文化遗产保护、保存工作"⟩
theorem rule_026da5afed9f_24 (e : Evidence) (cs : List Claim) :
    review check_026da5afed9f_24 e cs = .matchesText ↔ applies check_026da5afed9f_24 e cs :=
  matches_iff check_026da5afed9f_24 e cs
example : tests check_026da5afed9f_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国高等教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b67a7e1d43ce
原文节选
第六条（节选）　鼓励高等学校之间和高等学校与科研机构、企业事业组织以及其他社会组织之间开展多种形式的合作，通过资源共享和优势互补，充分利用教育资源，提高教育资源的使用效益。
政策表述与事项
-/
def check_d743c0f69e36_6 : Rule := ⟨"", [.encourage], .none, "高等学校之间和高等学校与科研机构、企业事业组织以及其他社会组织之间开展多种形式的合作，通过资源共享和优势互补，充分利用教育资源，提高教育资源的使用效益"⟩
theorem rule_d743c0f69e36_6 (e : Evidence) (cs : List Claim) :
    review check_d743c0f69e36_6 e cs = .matchesText ↔ applies check_d743c0f69e36_6 e cs :=
  matches_iff check_d743c0f69e36_6 e cs
example : tests check_d743c0f69e36_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省实施《中华人民共和国高等教育法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b67a7e1d43ce
原文节选
第十三条（节选）　鼓励高等学校建立开放、合理的人才竞争与流动机制，根据学校发展、学科建设和科研的需要，有计划、有目的地引进国内外优秀人才。
政策表述与事项
-/
def check_d743c0f69e36_13 : Rule := ⟨"", [.encourage], .none, "高等学校建立开放、合理的人才竞争与流动机制，根据学校发展、学科建设和科研的需要，有计划、有目的地引进国内外优秀人才"⟩
theorem rule_d743c0f69e36_13 (e : Evidence) (cs : List Claim) :
    review check_d743c0f69e36_13 e cs = .matchesText ↔ applies check_d743c0f69e36_13 e cs :=
  matches_iff check_d743c0f69e36_13 e cs
example : tests check_d743c0f69e36_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019490a55f4c41ab
原文节选
第十三条（节选）　鼓励开发区之间开展跨区域合作，促进协同发展。
政策表述与事项
-/
def check_119c4f63454a_13 : Rule := ⟨"", [.encourage], .none, "开发区之间开展跨区域合作，促进协同发展"⟩
theorem rule_119c4f63454a_13 (e : Evidence) (cs : List Claim) :
    review check_119c4f63454a_13 e cs = .matchesText ↔ applies check_119c4f63454a_13 e cs :=
  matches_iff check_119c4f63454a_13 e cs
example : tests check_119c4f63454a_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省开放型经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b24a5c8d46d65
原文节选
第九条（节选）　鼓励和支持各类经营主体有序布局海外流通设施以及国际营销服务平台，开拓国际市场。
政策表述与事项
-/
def check_30369ea3c088_9 : Rule := ⟨"", [.encourage, .support], .none, "各类经营主体有序布局海外流通设施以及国际营销服务平台，开拓国际市场"⟩
theorem rule_30369ea3c088_9 (e : Evidence) (cs : List Claim) :
    review check_30369ea3c088_9 e cs = .matchesText ↔ applies check_30369ea3c088_9 e cs :=
  matches_iff check_30369ea3c088_9 e cs
example : tests check_30369ea3c088_9 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省开放型经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b24a5c8d46d65
原文节选
第二十四条（节选）　支持重大改革措施在中国（湖南）自由贸易试验区试点，复制推广国家和省级制度创新成果。
政策表述与事项
-/
def check_30369ea3c088_24 : Rule := ⟨"", [.support], .none, "重大改革措施在中国（湖南）自由贸易试验区试点，复制推广国家和省级制度创新成果"⟩
theorem rule_30369ea3c088_24 (e : Evidence) (cs : List Claim) :
    review check_30369ea3c088_24 e cs = .matchesText ↔ applies check_30369ea3c088_24 e cs :=
  matches_iff check_30369ea3c088_24 e cs
example : tests check_30369ea3c088_24 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a1a9190d74e0f
原文节选
第三十条（节选）　支持中国（湖南）自由贸易试验区建立离岸数据中心，制定数据跨境流动负面清单、企业数据跨境传输指引，促进数据跨境安全、自由流动。
政策表述与事项
-/
def check_466adab482f1_30 : Rule := ⟨"", [.support], .none, "中国（湖南）自由贸易试验区建立离岸数据中心，制定数据跨境流动负面清单、企业数据跨境传输指引，促进数据跨境安全、自由流动"⟩
theorem rule_466adab482f1_30 (e : Evidence) (cs : List Claim) :
    review check_466adab482f1_30 e cs = .matchesText ↔ applies check_466adab482f1_30 e cs :=
  matches_iff check_466adab482f1_30 e cs
example : tests check_466adab482f1_30 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省无障碍环境建设若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987ea3d78c3823
原文节选
第六条（节选）　鼓励配备具备无障碍功能的观光车、摆渡车、游船等交通工具，提供无障碍上下客平台。
政策表述与事项
-/
def check_16f71831bde0_6 : Rule := ⟨"", [.encourage], .none, "配备具备无障碍功能的观光车、摆渡车、游船等交通工具，提供无障碍上下客平台"⟩
theorem rule_16f71831bde0_6 (e : Evidence) (cs : List Claim) :
    review check_16f71831bde0_6 e cs = .matchesText ↔ applies check_16f71831bde0_6 e cs :=
  matches_iff check_16f71831bde0_6 e cs
example : tests check_16f71831bde0_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769377192e240f
原文节选
第十条（节选）　鼓励、支持林产品质量安全科学技术研究，推行科学的生产技术、工艺和质量安全管理方法。
政策表述与事项
-/
def check_476285bee129_10 : Rule := ⟨"", [.encourage, .support], .none, "林产品质量安全科学技术研究，推行科学的生产技术、工艺和质量安全管理方法"⟩
theorem rule_476285bee129_10 (e : Evidence) (cs : List Claim) :
    review check_476285bee129_10 e cs = .matchesText ↔ applies check_476285bee129_10 e cs :=
  matches_iff check_476285bee129_10 e cs
example : tests check_476285bee129_10 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbb4b260509e
原文节选
第十六条（节选）　鼓励和支持通过采集口述史料、建设专题数据库等方式，开展非物质文化遗产、地方文化习俗、民族风貌、历史文化名城名镇名村、传统村落、传统手艺技能、特色品牌、历史人物等特色档案的收集、整理、保护、利用。
政策表述与方式
-/
def check_8a4430e6e9e7_16 : Rule := ⟨"", [.encourage, .support], .method "通过采集口述史料、建设专题数据库等方式", "开展非物质文化遗产、地方文化习俗、民族风貌、历史文化名城名镇名村、传统村落、传统手艺技能、特色品牌、历史人物等特色档案的收集、整理、保护、利用"⟩
theorem rule_8a4430e6e9e7_16 (e : Evidence) (cs : List Claim) :
    review check_8a4430e6e9e7_16 e cs = .matchesText ↔ applies check_8a4430e6e9e7_16 e cs :=
  matches_iff check_8a4430e6e9e7_16 e cs
example : tests check_8a4430e6e9e7_16 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .outside, .pending, .pending, .outside, .outside] := by rfl

/- 《湖南省民族自治地方科学技术进步若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884d9483cda
原文节选
第十二条（节选）　鼓励科学技术研究机构、高等院校、中等专业学校、企业、社会团体和个人建立科学技术经济合作组织，实行科学技术扶贫，开发资源，帮助民族自治地方发展科学技术进步事业。
政策表述与事项
-/
def check_704c6151e89b_12 : Rule := ⟨"", [.encourage], .none, "科学技术研究机构、高等院校、中等专业学校、企业、社会团体和个人建立科学技术经济合作组织，实行科学技术扶贫，开发资源，帮助民族自治地方发展科学技术进步事业"⟩
theorem rule_704c6151e89b_12 (e : Evidence) (cs : List Claim) :
    review check_704c6151e89b_12 e cs = .matchesText ↔ applies check_704c6151e89b_12 e cs :=
  matches_iff check_704c6151e89b_12 e cs
example : tests check_704c6151e89b_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b53bcc1017b5880d97309af
原文节选
第五条（节选）　鼓励水利工程所有者和管理者采用先进技术和措施，加强信息化建设，推进标准化、现代化管理。
政策表述与事项
-/
def check_d4af416641b6_5 : Rule := ⟨"", [.encourage], .none, "水利工程所有者和管理者采用先进技术和措施，加强信息化建设，推进标准化、现代化管理"⟩
theorem rule_d4af416641b6_5 (e : Evidence) (cs : List Claim) :
    review check_d4af416641b6_5 e cs = .matchesText ↔ applies check_d4af416641b6_5 e cs :=
  matches_iff check_d4af416641b6_5 e cs
example : tests check_d4af416641b6_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05be7d71c5921
原文节选
第十六条（节选）　支持酒类制造、农副食品加工等企业根据国家和省有关规定，将可生化性强的废水作为污水处理厂碳源补充。
政策表述与事项
-/
def check_dae270e2313d_16 : Rule := ⟨"", [.support], .none, "酒类制造、农副食品加工等企业根据国家和省有关规定，将可生化性强的废水作为污水处理厂碳源补充"⟩
theorem rule_dae270e2313d_16 (e : Evidence) (cs : List Claim) :
    review check_dae270e2313d_16 e cs = .matchesText ↔ applies check_dae270e2313d_16 e cs :=
  matches_iff check_dae270e2313d_16 e cs
example : tests check_dae270e2313d_16 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785804836476f3
原文节选
第七条（节选）　鼓励和支持河道砂石替代品的科学研究，发展现代、环保的砂石供应产业。
政策表述与事项
-/
def check_21f949f58c39_7 : Rule := ⟨"", [.encourage, .support], .none, "河道砂石替代品的科学研究，发展现代、环保的砂石供应产业"⟩
theorem rule_21f949f58c39_7 (e : Evidence) (cs : List Claim) :
    review check_21f949f58c39_7 e cs = .matchesText ↔ applies check_21f949f58c39_7 e cs :=
  matches_iff check_21f949f58c39_7 e cs
example : tests check_21f949f58c39_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省洞庭湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428308180ed9
原文节选
第四十五条（节选）　鼓励公民践行低碳、环保、绿色生活方式，优先选择公共交通工具出行，节约使用水、电力、燃油、天然气等资源，减少使用易污染不易降解的塑料制品。
政策表述与事项
-/
def check_d5d34d1941fb_45 : Rule := ⟨"", [.encourage], .none, "公民践行低碳、环保、绿色生活方式，优先选择公共交通工具出行，节约使用水、电力、燃油、天然气等资源，减少使用易污染不易降解的塑料制品"⟩
theorem rule_d5d34d1941fb_45 (e : Evidence) (cs : List Claim) :
    review check_d5d34d1941fb_45 e cs = .matchesText ↔ applies check_d5d34d1941fb_45 e cs :=
  matches_iff check_d5d34d1941fb_45 e cs
example : tests check_d5d34d1941fb_45 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省洞庭湖区水利管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069fe5fd44f1
原文节选
第七条（节选）　鼓励成立农民用水户协会，加强水工程设施和用水排水自律管理。
政策表述与事项
-/
def check_ef5783cf724e_7 : Rule := ⟨"", [.encourage], .none, "成立农民用水户协会，加强水工程设施和用水排水自律管理"⟩
theorem rule_ef5783cf724e_7 (e : Evidence) (cs : List Claim) :
    review check_ef5783cf724e_7 e cs = .matchesText ↔ applies check_ef5783cf724e_7 e cs :=
  matches_iff check_ef5783cf724e_7 e cs
example : tests check_ef5783cf724e_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第五十七条（节选）　鼓励经营者建立方便快捷的消费投诉处理机制，与消费者采用协商和解的方式解决消费争议。
政策表述与事项
-/
def check_9719d3949c56_57 : Rule := ⟨"", [.encourage], .none, "经营者建立方便快捷的消费投诉处理机制，与消费者采用协商和解的方式解决消费争议"⟩
theorem rule_9719d3949c56_57 (e : Evidence) (cs : List Claim) :
    review check_9719d3949c56_57 e cs = .matchesText ↔ applies check_9719d3949c56_57 e cs :=
  matches_iff check_9719d3949c56_57 e cs
example : tests check_9719d3949c56_57 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省湘江保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612812f8dc537f
原文节选
第四十四条（节选）　鼓励湘江流域重点排污单位购买环境污染责任保险或者缴纳环境污染治理保证金，防范环境污染风险。
政策表述与事项
-/
def check_e44140fc931c_44 : Rule := ⟨"", [.encourage], .none, "湘江流域重点排污单位购买环境污染责任保险或者缴纳环境污染治理保证金，防范环境污染风险"⟩
theorem rule_e44140fc931c_44 (e : Evidence) (cs : List Claim) :
    review check_e44140fc931c_44 e cs = .matchesText ↔ applies check_e44140fc931c_44 e cs :=
  matches_iff check_e44140fc931c_44 e cs
example : tests check_e44140fc931c_44 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019adcc92921161f
原文节选
第十七条（节选）　鼓励开展符合湿地保护要求的生态旅游、生态农业、生态教育、自然体验等活动，适度控制种植养殖等湿地利用规模。
政策表述与事项
-/
def check_9e7caa90ef8e_17 : Rule := ⟨"", [.encourage], .none, "开展符合湿地保护要求的生态旅游、生态农业、生态教育、自然体验等活动，适度控制种植养殖等湿地利用规模"⟩
theorem rule_9e7caa90ef8e_17 (e : Evidence) (cs : List Claim) :
    review check_9e7caa90ef8e_17 e cs = .matchesText ↔ applies check_9e7caa90ef8e_17 e cs :=
  matches_iff check_9e7caa90ef8e_17 e cs
example : tests check_9e7caa90ef8e_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文节选
第七条（节选）　鼓励采用互联网、物联网等信息化、智能化技术提升物业服务质量和管理水平，推进智慧小区建设。
政策表述与事项
-/
def check_f6cb45b649f8_7 : Rule := ⟨"", [.encourage], .none, "采用互联网、物联网等信息化、智能化技术提升物业服务质量和管理水平，推进智慧小区建设"⟩
theorem rule_f6cb45b649f8_7 (e : Evidence) (cs : List Claim) :
    review check_f6cb45b649f8_7 e cs = .matchesText ↔ applies check_f6cb45b649f8_7 e cs :=
  matches_iff check_f6cb45b649f8_7 e cs
example : tests check_f6cb45b649f8_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省现场救护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b14762893c0b
原文节选
第十一条（节选）　鼓励、支持开发具有地图检索、导航指引、一键呼救等功能的应用软件，为公众提供及时、便利的急救信息服务。
政策表述与事项
-/
def check_8d908d3a1c8b_11 : Rule := ⟨"", [.encourage, .support], .none, "开发具有地图检索、导航指引、一键呼救等功能的应用软件，为公众提供及时、便利的急救信息服务"⟩
theorem rule_8d908d3a1c8b_11 (e : Evidence) (cs : List Claim) :
    review check_8d908d3a1c8b_11 e cs = .matchesText ↔ applies check_8d908d3a1c8b_11 e cs :=
  matches_iff check_8d908d3a1c8b_11 e cs
example : tests check_8d908d3a1c8b_11 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省现场救护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b14762893c0b
原文节选
第十四条（节选）　鼓励保险公司开发救助人救助保险、救护设施设备损失保险等保险产品，为现场救护提供保险服务。
政策表述与事项
-/
def check_8d908d3a1c8b_14 : Rule := ⟨"", [.encourage], .none, "保险公司开发救助人救助保险、救护设施设备损失保险等保险产品，为现场救护提供保险服务"⟩
theorem rule_8d908d3a1c8b_14 (e : Evidence) (cs : List Claim) :
    review check_8d908d3a1c8b_14 e cs = .matchesText ↔ applies check_8d908d3a1c8b_14 e cs :=
  matches_iff check_8d908d3a1c8b_14 e cs
example : tests check_8d908d3a1c8b_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省生猪屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50191300be672609e
原文节选
第四条（节选）　鼓励支持生猪养殖、屠宰以及生猪产品加工、配送、销售等一体化发展，推行标准化屠宰，促进生猪屠宰行业优化升级。
政策表述与事项
-/
def check_05bbd60d7081_4 : Rule := ⟨"", [.encourage, .support], .none, "生猪养殖、屠宰以及生猪产品加工、配送、销售等一体化发展，推行标准化屠宰，促进生猪屠宰行业优化升级"⟩
theorem rule_05bbd60d7081_4 (e : Evidence) (cs : List Claim) :
    review check_05bbd60d7081_4 e cs = .matchesText ↔ applies check_05bbd60d7081_4 e cs :=
  matches_iff check_05bbd60d7081_4 e cs
example : tests check_05bbd60d7081_4 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6d9babb5d25
原文节选
第六条（节选）　鼓励和支持各类产业园区开展先行先试，创新知识产权保护和促进工作机制，完善相关政策措施，形成可复制可推广的改革创新经验和成果。
政策表述与事项
-/
def check_e35dfb48d30c_6 : Rule := ⟨"", [.encourage, .support], .none, "各类产业园区开展先行先试，创新知识产权保护和促进工作机制，完善相关政策措施，形成可复制可推广的改革创新经验和成果"⟩
theorem rule_e35dfb48d30c_6 (e : Evidence) (cs : List Claim) :
    review check_e35dfb48d30c_6 e cs = .matchesText ↔ applies check_e35dfb48d30c_6 e cs :=
  matches_iff check_e35dfb48d30c_6 e cs
example : tests check_e35dfb48d30c_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6d9babb5d25
原文节选
第九条（节选）　鼓励企业、学校、科研机构、个人加强知识产权创造和储备，增加原创性高价值知识产权拥有量，提升知识产权运用效益，促进知识产权与产业深度融合。
政策表述与事项
-/
def check_e35dfb48d30c_9 : Rule := ⟨"", [.encourage], .none, "企业、学校、科研机构、个人加强知识产权创造和储备，增加原创性高价值知识产权拥有量，提升知识产权运用效益，促进知识产权与产业深度融合"⟩
theorem rule_e35dfb48d30c_9 (e : Evidence) (cs : List Claim) :
    review check_e35dfb48d30c_9 e cs = .matchesText ↔ applies check_e35dfb48d30c_9 e cs :=
  matches_iff check_e35dfb48d30c_9 e cs
example : tests check_e35dfb48d30c_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6d9babb5d25
原文节选
第十三条（节选）　鼓励拥有技术类科技成果的企业、学校、科研机构和个人在知识产权申请前对其技术价值、市场前景等进行评估，提升知识产权申请质量。
政策表述与事项
-/
def check_e35dfb48d30c_13 : Rule := ⟨"", [.encourage], .none, "拥有技术类科技成果的企业、学校、科研机构和个人在知识产权申请前对其技术价值、市场前景等进行评估，提升知识产权申请质量"⟩
theorem rule_e35dfb48d30c_13 (e : Evidence) (cs : List Claim) :
    review check_e35dfb48d30c_13 e cs = .matchesText ↔ applies check_e35dfb48d30c_13 e cs :=
  matches_iff check_e35dfb48d30c_13 e cs
example : tests check_e35dfb48d30c_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6d9babb5d25
原文节选
第四十二条（节选）　鼓励企业、高等学校、科研机构建立知识产权分析评议制度，开展知识产权评议活动。
政策表述与事项
-/
def check_e35dfb48d30c_42 : Rule := ⟨"", [.encourage], .none, "企业、高等学校、科研机构建立知识产权分析评议制度，开展知识产权评议活动"⟩
theorem rule_e35dfb48d30c_42 (e : Evidence) (cs : List Claim) :
    review check_e35dfb48d30c_42 e cs = .matchesText ↔ applies check_e35dfb48d30c_42 e cs :=
  matches_iff check_e35dfb48d30c_42 e cs
example : tests check_e35dfb48d30c_42 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816524c9f322f1
原文节选
第十五条（节选）　鼓励信用主体以声明、自主申报、社会承诺等形式，向社会信用信息共享平台、信用服务机构、行业协会商会等提供自身社会信用信息，并对提供的社会信用信息的合法性、真实性、准确性负责。
政策表述与事项
-/
def check_891491d45673_15 : Rule := ⟨"", [.encourage], .none, "信用主体以声明、自主申报、社会承诺等形式，向社会信用信息共享平台、信用服务机构、行业协会商会等提供自身社会信用信息，并对提供的社会信用信息的合法性、真实性、准确性负责"⟩
theorem rule_891491d45673_15 (e : Evidence) (cs : List Claim) :
    review check_891491d45673_15 e cs = .matchesText ↔ applies check_891491d45673_15 e cs :=
  matches_iff check_891491d45673_15 e cs
example : tests check_891491d45673_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816524c9f322f1
原文节选
第三十条（节选）　鼓励市场主体在社会和经济活动中根据信用主体的信用状况，对守信主体采取给予优惠便利、增加交易机会等降低市场交易成本的措施；
政策表述与事项
-/
def check_891491d45673_30 : Rule := ⟨"", [.encourage], .none, "市场主体在社会和经济活动中根据信用主体的信用状况，对守信主体采取给予优惠便利、增加交易机会等降低市场交易成本的措施"⟩
theorem rule_891491d45673_30 (e : Evidence) (cs : List Claim) :
    review check_891491d45673_30 e cs = .matchesText ↔ applies check_891491d45673_30 e cs :=
  matches_iff check_891491d45673_30 e cs
example : tests check_891491d45673_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816524c9f322f1
原文节选
第四十二条（节选）　鼓励高等院校、中等职业院校开设信用管理相关专业，培养信用服务专业人才。
政策表述与事项
-/
def check_891491d45673_42 : Rule := ⟨"", [.encourage], .none, "高等院校、中等职业院校开设信用管理相关专业，培养信用服务专业人才"⟩
theorem rule_891491d45673_42 (e : Evidence) (cs : List Claim) :
    review check_891491d45673_42 e cs = .matchesText ↔ applies check_891491d45673_42 e cs :=
  matches_iff check_891491d45673_42 e cs
example : tests check_891491d45673_42 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b845a02154e
原文节选
第九条（节选）　支持高等学校、科学技术研究开发机构、大型企业等强化基础研究基地建设，加大基础研究科学技术人才培养力度，提升基础研究能力。
政策表述与事项
-/
def check_93489db5f353_9 : Rule := ⟨"", [.support], .none, "高等学校、科学技术研究开发机构、大型企业等强化基础研究基地建设，加大基础研究科学技术人才培养力度，提升基础研究能力"⟩
theorem rule_93489db5f353_9 (e : Evidence) (cs : List Claim) :
    review check_93489db5f353_9 e cs = .matchesText ↔ applies check_93489db5f353_9 e cs :=
  matches_iff check_93489db5f353_9 e cs
example : tests check_93489db5f353_9 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b845a02154e
原文节选
第十五条（节选）　支持高等学校、科学技术研究开发机构设立科技成果经营公司，作为职务科技成果作价投资的持股平台，代表高等学校、科学技术研究开发机构开展科技成果的托管运营，持有、管理成果转化公司中归属高等学校、科学技术研究开发机构的股权，行使股东权利。
政策表述与事项
-/
def check_93489db5f353_15 : Rule := ⟨"", [.support], .none, "高等学校、科学技术研究开发机构设立科技成果经营公司，作为职务科技成果作价投资的持股平台，代表高等学校、科学技术研究开发机构开展科技成果的托管运营，持有、管理成果转化公司中归属高等学校、科学技术研究开发机构的股权，行使股东权利"⟩
theorem rule_93489db5f353_15 (e : Evidence) (cs : List Claim) :
    review check_93489db5f353_15 e cs = .matchesText ↔ applies check_93489db5f353_15 e cs :=
  matches_iff check_93489db5f353_15 e cs
example : tests check_93489db5f353_15 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b845a02154e
原文节选
第四十四条（节选）　省人民政府支持长株潭国家自主创新示范区加快提升自主创新能力，推进科技体制机制改革。
政策表述与事项
-/
def check_93489db5f353_44 : Rule := ⟨"省人民政府", [.support], .none, "长株潭国家自主创新示范区加快提升自主创新能力，推进科技体制机制改革"⟩
theorem rule_93489db5f353_44 (e : Evidence) (cs : List Claim) :
    review check_93489db5f353_44 e cs = .matchesText ↔ applies check_93489db5f353_44 e cs :=
  matches_iff check_93489db5f353_44 e cs
example : tests check_93489db5f353_44 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省红色资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58619e010f73
原文节选
第三十五条（节选）　鼓励档案馆、博物馆、纪念馆、党史馆、美术馆、图书馆以及其他单位和个人将所有或者保管的红色资源，向社会开放或者公布。
政策表述与事项
-/
def check_01b09441d620_35 : Rule := ⟨"", [.encourage], .none, "档案馆、博物馆、纪念馆、党史馆、美术馆、图书馆以及其他单位和个人将所有或者保管的红色资源，向社会开放或者公布"⟩
theorem rule_01b09441d620_35 (e : Evidence) (cs : List Claim) :
    review check_01b09441d620_35 e cs = .matchesText ↔ applies check_01b09441d620_35 e cs :=
  matches_iff check_01b09441d620_35 e cs
example : tests check_01b09441d620_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省红色资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58619e010f73
原文节选
第三十七条（节选）　鼓励利用红色资源开发文化创意产品，将取得的收入用于加强红色资源保护和利用。
政策表述与事项
-/
def check_01b09441d620_37 : Rule := ⟨"", [.encourage], .none, "利用红色资源开发文化创意产品，将取得的收入用于加强红色资源保护和利用"⟩
theorem rule_01b09441d620_37 (e : Evidence) (cs : List Claim) :
    review check_01b09441d620_37 e cs = .matchesText ↔ applies check_01b09441d620_37 e cs :=
  matches_iff check_01b09441d620_37 e cs
example : tests check_01b09441d620_37 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2db3b63c2954
原文节选
第三十五条（节选）　鼓励金融机构在绿色建筑项目的全寿命期内，提供绿色建筑质量保证保险、绿色信贷、绿色债券、绿色发展基金、碳金融等服务，为绿色建筑产业拓宽融资渠道，强化风险控制。
政策表述与事项
-/
def check_373c4c22b665_35 : Rule := ⟨"", [.encourage], .none, "金融机构在绿色建筑项目的全寿命期内，提供绿色建筑质量保证保险、绿色信贷、绿色债券、绿色发展基金、碳金融等服务，为绿色建筑产业拓宽融资渠道，强化风险控制"⟩
theorem rule_373c4c22b665_35 (e : Evidence) (cs : List Claim) :
    review check_373c4c22b665_35 e cs = .matchesText ↔ applies check_373c4c22b665_35 e cs :=
  matches_iff check_373c4c22b665_35 e cs
example : tests check_373c4c22b665_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193a9389ca340c1
原文节选
第六条（节选）　鼓励职业教育机构围绕国家重大战略和本省发展战略，开展跨区域协作与共建。
政策表述与事项
-/
def check_387dd6040a52_6 : Rule := ⟨"", [.encourage], .none, "职业教育机构围绕国家重大战略和本省发展战略，开展跨区域协作与共建"⟩
theorem rule_387dd6040a52_6 (e : Evidence) (cs : List Claim) :
    review check_387dd6040a52_6 e cs = .matchesText ↔ applies check_387dd6040a52_6 e cs :=
  matches_iff check_387dd6040a52_6 e cs
example : tests check_387dd6040a52_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193a9389ca340c1
原文节选
第十七条（节选）　鼓励优质职业学校建设社区教育学院，利用优质办学资源服务社区教育。
政策表述与事项
-/
def check_387dd6040a52_17 : Rule := ⟨"", [.encourage], .none, "优质职业学校建设社区教育学院，利用优质办学资源服务社区教育"⟩
theorem rule_387dd6040a52_17 (e : Evidence) (cs : List Claim) :
    review check_387dd6040a52_17 e cs = .matchesText ↔ applies check_387dd6040a52_17 e cs :=
  matches_iff check_387dd6040a52_17 e cs
example : tests check_387dd6040a52_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193a9389ca340c1
原文节选
第二十二条（节选）　鼓励、支持企业、事业单位安排实习岗位，接纳职业学校、职业培训机构的学生实习。
政策表述与事项
-/
def check_387dd6040a52_22 : Rule := ⟨"", [.encourage, .support], .none, "企业、事业单位安排实习岗位，接纳职业学校、职业培训机构的学生实习"⟩
theorem rule_387dd6040a52_22 (e : Evidence) (cs : List Claim) :
    review check_387dd6040a52_22 e cs = .matchesText ↔ applies check_387dd6040a52_22 e cs :=
  matches_iff check_387dd6040a52_22 e cs
example : tests check_387dd6040a52_22 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193a9389ca340c1
原文节选
第三十条（节选）　鼓励企业和其他社会力量利用资本、技术、知识、设施、设备、场地和管理等要素，通过独资、股份制、混合所有制等形式举办或者参与举办职业学校以及产业学院、实习实训基地、技能培训基地、协同创新平台等。
政策表述与事项
-/
def check_387dd6040a52_30 : Rule := ⟨"", [.encourage], .none, "企业和其他社会力量利用资本、技术、知识、设施、设备、场地和管理等要素，通过独资、股份制、混合所有制等形式举办或者参与举办职业学校以及产业学院、实习实训基地、技能培训基地、协同创新平台等"⟩
theorem rule_387dd6040a52_30 (e : Evidence) (cs : List Claim) :
    review check_387dd6040a52_30 e cs = .matchesText ↔ applies check_387dd6040a52_30 e cs :=
  matches_iff check_387dd6040a52_30 e cs
example : tests check_387dd6040a52_30 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128187dd55934
原文节选
第三条（节选）　鼓励成年人采取正当、有效方式见义勇为，并保护自身安全。
政策表述与事项
-/
def check_8e02ce192b2c_3 : Rule := ⟨"", [.encourage], .none, "成年人采取正当、有效方式见义勇为，并保护自身安全"⟩
theorem rule_8e02ce192b2c_3 (e : Evidence) (cs : List Claim) :
    review check_8e02ce192b2c_3 e cs = .matchesText ↔ applies check_8e02ce192b2c_3 e cs :=
  matches_iff check_8e02ce192b2c_3 e cs
example : tests check_8e02ce192b2c_3 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省通信条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1aad5d43f3a
原文节选
第十三条（节选）　鼓励设区的市、县（市）人民政府统筹规划建设地下综合管廊，为通信线路入地提供条件。
政策表述与事项
-/
def check_7fc5fe70fe96_13 : Rule := ⟨"", [.encourage], .none, "设区的市、县（市）人民政府统筹规划建设地下综合管廊，为通信线路入地提供条件"⟩
theorem rule_7fc5fe70fe96_13 (e : Evidence) (cs : List Claim) :
    review check_7fc5fe70fe96_13 e cs = .matchesText ↔ applies check_7fc5fe70fe96_13 e cs :=
  matches_iff check_7fc5fe70fe96_13 e cs
example : tests check_7fc5fe70fe96_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04626a66a2102
原文节选
第十三条（节选）　鼓励民用运输机场拓展通用航空服务功能，建设通用航空功能区，统筹公共航空运输、通用航空运行，为通用航空运行提供便利。
政策表述与事项
-/
def check_32d2c9be3bea_13 : Rule := ⟨"", [.encourage], .none, "民用运输机场拓展通用航空服务功能，建设通用航空功能区，统筹公共航空运输、通用航空运行，为通用航空运行提供便利"⟩
theorem rule_32d2c9be3bea_13 (e : Evidence) (cs : List Claim) :
    review check_32d2c9be3bea_13 e cs = .matchesText ↔ applies check_32d2c9be3bea_13 e cs :=
  matches_iff check_32d2c9be3bea_13 e cs
example : tests check_32d2c9be3bea_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128898014405d
原文节选
第六条（节选）　鼓励和支持多种所有制的快递企业发展快递业务，满足社会各方面的需要。
政策表述与事项
-/
def check_02f218506635_6 : Rule := ⟨"", [.encourage, .support], .none, "多种所有制的快递企业发展快递业务，满足社会各方面的需要"⟩
theorem rule_02f218506635_6 (e : Evidence) (cs : List Claim) :
    review check_02f218506635_6 e cs = .matchesText ↔ applies check_02f218506635_6 e cs :=
  matches_iff check_02f218506635_6 e cs
example : tests check_02f218506635_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省长株潭国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669ec7e72713f
原文节选
第十五条（节选）　鼓励自创区内高等院校、研究开发机构组建知识产权运营机构，进行知识产权资产管理，开展科技成果转移转化。
政策表述与事项
-/
def check_92f6502760a3_15 : Rule := ⟨"", [.encourage], .none, "自创区内高等院校、研究开发机构组建知识产权运营机构，进行知识产权资产管理，开展科技成果转移转化"⟩
theorem rule_92f6502760a3_15 (e : Evidence) (cs : List Claim) :
    review check_92f6502760a3_15 e cs = .matchesText ↔ applies check_92f6502760a3_15 e cs :=
  matches_iff check_92f6502760a3_15 e cs
example : tests check_92f6502760a3_15 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省长株潭国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669ec7e72713f
原文节选
第二十四条（节选）　鼓励自创区内科技型企业利用股权、债权开展多渠道直接融资，逐步提高直接融资比重。
政策表述与事项
-/
def check_92f6502760a3_24 : Rule := ⟨"", [.encourage], .none, "自创区内科技型企业利用股权、债权开展多渠道直接融资，逐步提高直接融资比重"⟩
theorem rule_92f6502760a3_24 (e : Evidence) (cs : List Claim) :
    review check_92f6502760a3_24 e cs = .matchesText ↔ applies check_92f6502760a3_24 e cs :=
  matches_iff check_92f6502760a3_24 e cs
example : tests check_92f6502760a3_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省长株潭生态绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff1fdcd9f3065
原文节选
第十三条（节选）　支持在绿心推广应用先进绿色技术，开展平急两用公共基础设施建设，进行特许经营和温室气体自愿减排交易等制度创新，创建绿色品牌，推动绿心生态价值提升和转化。
政策表述与事项
-/
def check_a82c2c0dc2e1_13 : Rule := ⟨"", [.support], .none, "在绿心推广应用先进绿色技术，开展平急两用公共基础设施建设，进行特许经营和温室气体自愿减排交易等制度创新，创建绿色品牌，推动绿心生态价值提升和转化"⟩
theorem rule_a82c2c0dc2e1_13 (e : Evidence) (cs : List Claim) :
    review check_a82c2c0dc2e1_13 e cs = .matchesText ↔ applies check_a82c2c0dc2e1_13 e cs :=
  matches_iff check_a82c2c0dc2e1_13 e cs
example : tests check_a82c2c0dc2e1_13 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省长株潭生态绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff1fdcd9f3065
原文节选
第十四条（节选）　支持绿心深入推进集体林权制度改革，健全集体林权流转管理制度；
政策表述与事项
-/
def check_a82c2c0dc2e1_14 : Rule := ⟨"", [.support], .none, "绿心深入推进集体林权制度改革，健全集体林权流转管理制度"⟩
theorem rule_a82c2c0dc2e1_14 (e : Evidence) (cs : List Claim) :
    review check_a82c2c0dc2e1_14 e cs = .matchesText ↔ applies check_a82c2c0dc2e1_14 e cs :=
  matches_iff check_a82c2c0dc2e1_14 e cs
example : tests check_a82c2c0dc2e1_14 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e7f514ee4
原文节选
第二十二条（节选）　鼓励金融机构增加对高新技术企业的信贷投入，提供知识产权权利质押贷款等金融服务。
政策表述与事项
-/
def check_416b856e0530_22 : Rule := ⟨"", [.encourage], .none, "金融机构增加对高新技术企业的信贷投入，提供知识产权权利质押贷款等金融服务"⟩
theorem rule_416b856e0530_22 (e : Evidence) (cs : List Claim) :
    review check_416b856e0530_22 e cs = .matchesText ↔ applies check_416b856e0530_22 e cs :=
  matches_iff check_416b856e0530_22 e cs
example : tests check_416b856e0530_22 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f03550d967930
原文节选
第九条（节选）　鼓励开展高速公路规划、建设、养护、经营、服务、使用和管理工作创新研究，推广使用大数据、物联网、区块链、人工智能等技术，依法有序推动低空经济、智能驾驶等在高速公路的场景化应用，推进智慧高速公路建设和管理。
政策表述与事项
-/
def check_d85874de50f2_9 : Rule := ⟨"", [.encourage], .none, "开展高速公路规划、建设、养护、经营、服务、使用和管理工作创新研究，推广使用大数据、物联网、区块链、人工智能等技术，依法有序推动低空经济、智能驾驶等在高速公路的场景化应用，推进智慧高速公路建设和管理"⟩
theorem rule_d85874de50f2_9 (e : Evidence) (cs : List Claim) :
    review check_d85874de50f2_9 e cs = .matchesText ↔ applies check_d85874de50f2_9 e cs :=
  matches_iff check_d85874de50f2_9 e cs
example : tests check_d85874de50f2_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f03550d967930
原文节选
第十二条（节选）　鼓励、引导国内外经济组织按照特许经营的方式依法投资建设高速公路，投资者的合法权益受法律保护。
政策表述与事项
-/
def check_d85874de50f2_12 : Rule := ⟨"", [.encourage, .guide], .none, "国内外经济组织按照特许经营的方式依法投资建设高速公路，投资者的合法权益受法律保护"⟩
theorem rule_d85874de50f2_12 (e : Evidence) (cs : List Claim) :
    review check_d85874de50f2_12 e cs = .matchesText ↔ applies check_d85874de50f2_12 e cs :=
  matches_iff check_d85874de50f2_12 e cs
example : tests check_d85874de50f2_12 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《湖南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f03550d967930
原文节选
第三十四条（节选）　鼓励建设开放式服务区，有效推动服务区与当地经济社会融合发展。
政策表述与事项
-/
def check_d85874de50f2_34 : Rule := ⟨"", [.encourage], .none, "建设开放式服务区，有效推动服务区与当地经济社会融合发展"⟩
theorem rule_d85874de50f2_34 (e : Evidence) (cs : List Claim) :
    review check_d85874de50f2_34 e cs = .matchesText ↔ applies check_d85874de50f2_34 e cs :=
  matches_iff check_d85874de50f2_34 e cs
example : tests check_d85874de50f2_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

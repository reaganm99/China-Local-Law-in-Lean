import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第五条（节选）　支持开发区、工业园区、保税区、科创带、科技城等区域、平台，在法治框架内探索原创性、差异化、融合式的优化营商环境的具体措施，并对行之有效的改革措施在全市复制推广。
政策表述与事项
-/
def check_fdb5285a6d90_5 : Rule := ⟨"", [.support], .none, "开发区、工业园区、保税区、科创带、科技城等区域、平台，在法治框架内探索原创性、差异化、融合式的优化营商环境的具体措施，并对行之有效的改革措施在全市复制推广"⟩
theorem rule_fdb5285a6d90_5 (e : Evidence) (cs : List Claim) :
    review check_fdb5285a6d90_5 e cs = .matchesText ↔ applies check_fdb5285a6d90_5 e cs :=
  matches_iff check_fdb5285a6d90_5 e cs
example : tests check_fdb5285a6d90_5 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第十五条（节选）　引导和支持市场主体在符合国土空间规划的前提下，参与低效用地再开发。
政策表述与事项
-/
def check_fdb5285a6d90_15 : Rule := ⟨"", [.guide, .support], .none, "市场主体在符合国土空间规划的前提下，参与低效用地再开发"⟩
theorem rule_fdb5285a6d90_15 (e : Evidence) (cs : List Claim) :
    review check_fdb5285a6d90_15 e cs = .matchesText ↔ applies check_fdb5285a6d90_15 e cs :=
  matches_iff check_fdb5285a6d90_15 e cs
example : tests check_fdb5285a6d90_15 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第二十条（节选）　支持和鼓励符合条件的市场主体，通过依法发行股票、债券以及其他融资工具等直接融资渠道，扩大融资规模。
政策表述与资格
-/
def check_fdb5285a6d90_20 : Rule := ⟨"", [.support, .encourage], .qualification "符合条件的", "市场主体，通过依法发行股票、债券以及其他融资工具等直接融资渠道，扩大融资规模"⟩
theorem rule_fdb5285a6d90_20 (e : Evidence) (cs : List Claim) :
    review check_fdb5285a6d90_20 e cs = .matchesText ↔ applies check_fdb5285a6d90_20 e cs :=
  matches_iff check_fdb5285a6d90_20 e cs
example : tests check_fdb5285a6d90_20 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第二十一条（节选）　鼓励金融机构创新绿色信贷、绿色票据、绿色保险、绿色担保、绿色融资租赁、绿色基金等金融产品，为企业绿色转型发展提供便利的金融服务。
政策表述与事项
-/
def check_fdb5285a6d90_21 : Rule := ⟨"", [.encourage], .none, "金融机构创新绿色信贷、绿色票据、绿色保险、绿色担保、绿色融资租赁、绿色基金等金融产品，为企业绿色转型发展提供便利的金融服务"⟩
theorem rule_fdb5285a6d90_21 (e : Evidence) (cs : List Claim) :
    review check_fdb5285a6d90_21 e cs = .matchesText ↔ applies check_fdb5285a6d90_21 e cs :=
  matches_iff check_fdb5285a6d90_21 e cs
example : tests check_fdb5285a6d90_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第二十五条（节选）　引导企业与高等学校、科研院所开展知识产权转化运用合作，促进知识产权成果转化。
政策表述与事项
-/
def check_fdb5285a6d90_25 : Rule := ⟨"", [.guide], .none, "企业与高等学校、科研院所开展知识产权转化运用合作，促进知识产权成果转化"⟩
theorem rule_fdb5285a6d90_25 (e : Evidence) (cs : List Claim) :
    review check_fdb5285a6d90_25 e cs = .matchesText ↔ applies check_fdb5285a6d90_25 e cs :=
  matches_iff check_fdb5285a6d90_25 e cs
example : tests check_fdb5285a6d90_25 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市低空经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f38cb0b70c5f
原文节选
第二十九条（节选）　鼓励成立低空飞行综合运营服务商，依法依规开展多场景、规模化的综合服务。
政策表述与事项
-/
def check_87fabaf35add_29 : Rule := ⟨"", [.encourage], .none, "成立低空飞行综合运营服务商，依法依规开展多场景、规模化的综合服务"⟩
theorem rule_87fabaf35add_29 (e : Evidence) (cs : List Claim) :
    review check_87fabaf35add_29 e cs = .matchesText ↔ applies check_87fabaf35add_29 e cs :=
  matches_iff check_87fabaf35add_29 e cs
example : tests check_87fabaf35add_29 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文节选
第八条（节选）　鼓励采用先进技术，提高水的利用效率，建设节水型城市。
政策表述与事项
-/
def check_6c0c2b241c1d_8 : Rule := ⟨"", [.encourage], .none, "采用先进技术，提高水的利用效率，建设节水型城市"⟩
theorem rule_6c0c2b241c1d_8 (e : Evidence) (cs : List Claim) :
    review check_6c0c2b241c1d_8 e cs = .matchesText ↔ applies check_6c0c2b241c1d_8 e cs :=
  matches_iff check_6c0c2b241c1d_8 e cs
example : tests check_6c0c2b241c1d_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市促进中小企业转型发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d544a8014b81
原文节选
第十三条（节选）　支持行业协会、专业管理咨询机构和管理咨询志愿者开展中小企业管理咨询活动，帮助中小企业提高管理水平。
政策表述与事项
-/
def check_f3e718aa6b43_13 : Rule := ⟨"", [.support], .none, "行业协会、专业管理咨询机构和管理咨询志愿者开展中小企业管理咨询活动，帮助中小企业提高管理水平"⟩
theorem rule_f3e718aa6b43_13 (e : Evidence) (cs : List Claim) :
    review check_f3e718aa6b43_13 e cs = .matchesText ↔ applies check_f3e718aa6b43_13 e cs :=
  matches_iff check_f3e718aa6b43_13 e cs
example : tests check_f3e718aa6b43_13 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市促进中小企业转型发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d544a8014b81
原文节选
第十六条（节选）　鼓励和支持高等学校、科研机构、职业教育院校、职业技能培训机构、行业协会和大型企业等单位采取定向培训、开展技术研发与合作、合作共建实习实践基地等方式，为中小企业培养经营管理人才、专业技术人才和高技能人才。
政策表述与事项
-/
def check_f3e718aa6b43_16 : Rule := ⟨"", [.encourage, .support], .none, "高等学校、科研机构、职业教育院校、职业技能培训机构、行业协会和大型企业等单位采取定向培训、开展技术研发与合作、合作共建实习实践基地等方式，为中小企业培养经营管理人才、专业技术人才和高技能人才"⟩
theorem rule_f3e718aa6b43_16 (e : Evidence) (cs : List Claim) :
    review check_f3e718aa6b43_16 e cs = .matchesText ↔ applies check_f3e718aa6b43_16 e cs :=
  matches_iff check_f3e718aa6b43_16 e cs
example : tests check_f3e718aa6b43_16 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市促进中小企业转型发展条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d544a8014b81
原文节选
第二十七条（节选）　引导和支持中小企业运用高新技术和先进适用技术改造提升传统产业。
政策表述与事项
-/
def check_f3e718aa6b43_27 : Rule := ⟨"", [.guide, .support], .none, "中小企业运用高新技术和先进适用技术改造提升传统产业"⟩
theorem rule_f3e718aa6b43_27 (e : Evidence) (cs : List Claim) :
    review check_f3e718aa6b43_27 e cs = .matchesText ↔ applies check_f3e718aa6b43_27 e cs :=
  matches_iff check_f3e718aa6b43_27 e cs
example : tests check_f3e718aa6b43_27 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文节选
第六条（节选）　鼓励和支持公共交通经营企业应用新技术、新设备，使用新能源运载工具，发展大容量公共交通，提高运营效率。
政策表述与事项
-/
def check_2d1b19d5a5cd_6 : Rule := ⟨"", [.encourage, .support], .none, "公共交通经营企业应用新技术、新设备，使用新能源运载工具，发展大容量公共交通，提高运营效率"⟩
theorem rule_2d1b19d5a5cd_6 (e : Evidence) (cs : List Claim) :
    review check_2d1b19d5a5cd_6 e cs = .matchesText ↔ applies check_2d1b19d5a5cd_6 e cs :=
  matches_iff check_2d1b19d5a5cd_6 e cs
example : tests check_2d1b19d5a5cd_6 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c40db504f2
原文节选
第六条（节选）　鼓励出租汽车行业提高科学管理水平，促进技术进步，推广使用环保、节能车辆，建立完善先进的指挥调度和监督管理系统。
政策表述与事项
-/
def check_75b813b18933_6 : Rule := ⟨"", [.encourage], .none, "出租汽车行业提高科学管理水平，促进技术进步，推广使用环保、节能车辆，建立完善先进的指挥调度和监督管理系统"⟩
theorem rule_75b813b18933_6 (e : Evidence) (cs : List Claim) :
    review check_75b813b18933_6 e cs = .matchesText ↔ applies check_75b813b18933_6 e cs :=
  matches_iff check_75b813b18933_6 e cs
example : tests check_75b813b18933_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b723431a3571f
原文节选
第六条（节选）　鼓励运用大数据、云计算、人工智能等现代信息技术，创新规划编制手段和管理方式。
政策表述与事项
-/
def check_f20523b276f8_6 : Rule := ⟨"", [.encourage], .none, "运用大数据、云计算、人工智能等现代信息技术，创新规划编制手段和管理方式"⟩
theorem rule_f20523b276f8_6 (e : Evidence) (cs : List Claim) :
    review check_f20523b276f8_6 e cs = .matchesText ↔ applies check_f20523b276f8_6 e cs :=
  matches_iff check_f20523b276f8_6 e cs
example : tests check_f20523b276f8_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b723431a3571f
原文节选
第十二条（节选）　鼓励合并编制领域相近或者类型相同的专项规划，提高规划编制和实施效能。
政策表述与事项
-/
def check_f20523b276f8_12 : Rule := ⟨"", [.encourage], .none, "合并编制领域相近或者类型相同的专项规划，提高规划编制和实施效能"⟩
theorem rule_f20523b276f8_12 (e : Evidence) (cs : List Claim) :
    review check_f20523b276f8_12 e cs = .matchesText ↔ applies check_f20523b276f8_12 e cs :=
  matches_iff check_f20523b276f8_12 e cs
example : tests check_f20523b276f8_12 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市和美乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc448680c30f7
原文节选
第五十四条（节选）　鼓励和支持金融机构创新普惠金融产品和服务，推出更多免担保、低利率、可持续的惠农金融产品，创新农民专业合作社、家庭农场、种养大户、小微农业企业等农业经营主体和农业社会化服务组织流动资金贷款服务模式，探索拓展信托、基金、票据、公司债券、证券、期货等金融资源服务和美乡村建设。
政策表述与事项
-/
def check_11cef00b7965_54 : Rule := ⟨"", [.encourage, .support], .none, "金融机构创新普惠金融产品和服务，推出更多免担保、低利率、可持续的惠农金融产品，创新农民专业合作社、家庭农场、种养大户、小微农业企业等农业经营主体和农业社会化服务组织流动资金贷款服务模式，探索拓展信托、基金、票据、公司债券、证券、期货等金融资源服务和美乡村建设"⟩
theorem rule_11cef00b7965_54 (e : Evidence) (cs : List Claim) :
    review check_11cef00b7965_54 e cs = .matchesText ↔ applies check_11cef00b7965_54 e cs :=
  matches_iff check_11cef00b7965_54 e cs
example : tests check_11cef00b7965_54 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市和美乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc448680c30f7
原文节选
第五十五条（节选）　鼓励引导有创业意愿和创业能力的高校毕业生、退役军人、科研人员等到乡村创业，发展新产业、新业态。
政策表述与事项
-/
def check_11cef00b7965_55 : Rule := ⟨"", [.encourage, .guide], .none, "有创业意愿和创业能力的高校毕业生、退役军人、科研人员等到乡村创业，发展新产业、新业态"⟩
theorem rule_11cef00b7965_55 (e : Evidence) (cs : List Claim) :
    review check_11cef00b7965_55 e cs = .matchesText ↔ applies check_11cef00b7965_55 e cs :=
  matches_iff check_11cef00b7965_55 e cs
example : tests check_11cef00b7965_55 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市和美乡村条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc448680c30f7
原文节选
第六十一条（节选）　鼓励支持农村集体经济组织及其成员依法采取自营、出租、入股、合作等方式，盘活利用农村闲置住房和宅基地。
政策表述与事项
-/
def check_11cef00b7965_61 : Rule := ⟨"", [.encourage, .support], .none, "农村集体经济组织及其成员依法采取自营、出租、入股、合作等方式，盘活利用农村闲置住房和宅基地"⟩
theorem rule_11cef00b7965_61 (e : Evidence) (cs : List Claim) :
    review check_11cef00b7965_61 e cs = .matchesText ↔ applies check_11cef00b7965_61 e cs :=
  matches_iff check_11cef00b7965_61 e cs
example : tests check_11cef00b7965_61 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市城市照明条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6b3c30783
原文节选
第七条（节选）　鼓励、支持社会资金参与城市照明建设、维护和科学技术研究，推广使用节能、环保的城市照明新技术、新产品、新材料，开展绿色照明活动，提高城市照明的科学技术水平。
政策表述与事项
-/
def check_40e31bcb6950_7 : Rule := ⟨"", [.encourage, .support], .none, "社会资金参与城市照明建设、维护和科学技术研究，推广使用节能、环保的城市照明新技术、新产品、新材料，开展绿色照明活动，提高城市照明的科学技术水平"⟩
theorem rule_40e31bcb6950_7 (e : Evidence) (cs : List Claim) :
    review check_40e31bcb6950_7 e cs = .matchesText ↔ applies check_40e31bcb6950_7 e cs :=
  matches_iff check_40e31bcb6950_7 e cs
example : tests check_40e31bcb6950_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市城市照明条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6b3c30783
原文节选
第三十五条（节选）　鼓励采取合同能源管理的方式，选择专业单位建设、改造、维护城市照明设施。
政策表述与事项
-/
def check_40e31bcb6950_35 : Rule := ⟨"", [.encourage], .none, "采取合同能源管理的方式，选择专业单位建设、改造、维护城市照明设施"⟩
theorem rule_40e31bcb6950_35 (e : Evidence) (cs : List Claim) :
    review check_40e31bcb6950_35 e cs = .matchesText ↔ applies check_40e31bcb6950_35 e cs :=
  matches_iff check_40e31bcb6950_35 e cs
example : tests check_40e31bcb6950_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329641ca1389
原文节选
第十一条（节选）　鼓励公民利用庭院植树种花，美化环境。
政策表述与事项
-/
def check_de93a6ce8d7a_11 : Rule := ⟨"", [.encourage], .none, "公民利用庭院植树种花，美化环境"⟩
theorem rule_de93a6ce8d7a_11 (e : Evidence) (cs : List Claim) :
    review check_de93a6ce8d7a_11 e cs = .matchesText ↔ applies check_de93a6ce8d7a_11 e cs :=
  matches_iff check_de93a6ce8d7a_11 e cs
example : tests check_de93a6ce8d7a_11 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8a5126a90
原文节选
第二十一条（节选）　鼓励将承担城市交通功能的非政府投资建设和管理的道路，移交给市政行政主管部门进行管理；
政策表述与事项
-/
def check_c208b48f7dc5_21 : Rule := ⟨"", [.encourage], .none, "将承担城市交通功能的非政府投资建设和管理的道路，移交给市政行政主管部门进行管理"⟩
theorem rule_c208b48f7dc5_21 (e : Evidence) (cs : List Claim) :
    review check_c208b48f7dc5_21 e cs = .matchesText ↔ applies check_c208b48f7dc5_21 e cs :=
  matches_iff check_c208b48f7dc5_21 e cs
example : tests check_c208b48f7dc5_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市外送快餐卫生管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612884de373cdf
原文节选
第六条（节选）　鼓励外送快餐生产经营者积极拓展外送快餐市场，实现生产经营的规模化、产业化，保证外送快餐的产品质量和卫生安全。
政策表述与事项
-/
def check_4d530027a2df_6 : Rule := ⟨"", [.encourage], .none, "外送快餐生产经营者积极拓展外送快餐市场，实现生产经营的规模化、产业化，保证外送快餐的产品质量和卫生安全"⟩
theorem rule_4d530027a2df_6 (e : Evidence) (cs : List Claim) :
    review check_4d530027a2df_6 e cs = .matchesText ↔ applies check_4d530027a2df_6 e cs :=
  matches_iff check_4d530027a2df_6 e cs
example : tests check_4d530027a2df_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市大运河梁溪河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657e030176671
原文节选
第三十四条（节选）　鼓励相关单位、社会组织和社会公众通过成立共治平台、制定共治规约等方式，健全滨水公共空间社会共治机制，提升滨水公共空间社会共治能力。
政策表述与事项
-/
def check_411d801f030f_34 : Rule := ⟨"", [.encourage], .none, "相关单位、社会组织和社会公众通过成立共治平台、制定共治规约等方式，健全滨水公共空间社会共治机制，提升滨水公共空间社会共治能力"⟩
theorem rule_411d801f030f_34 (e : Evidence) (cs : List Claim) :
    review check_411d801f030f_34 e cs = .matchesText ↔ applies check_411d801f030f_34 e cs :=
  matches_iff check_411d801f030f_34 e cs
example : tests check_411d801f030f_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第八条（节选）　鼓励、倡导科学合理实施见义勇为；
政策表述与事项
-/
def check_58f8394d5e5b_8 : Rule := ⟨"", [.encourage, .advocate], .none, "科学合理实施见义勇为"⟩
theorem rule_58f8394d5e5b_8 (e : Evidence) (cs : List Claim) :
    review check_58f8394d5e5b_8 e cs = .matchesText ↔ applies check_58f8394d5e5b_8 e cs :=
  matches_iff check_58f8394d5e5b_8 e cs
example : tests check_58f8394d5e5b_8 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文节选
第八条（节选）　支持运用大数据、物联网、人工智能等现代信息技术，推进安全生产数字化建设，提升安全风险隐患实时动态感知、科学高效研判、快速响应处置能力，提高安全生产管理水平。
政策表述与事项
-/
def check_3f1138a69e6d_8 : Rule := ⟨"", [.support], .none, "运用大数据、物联网、人工智能等现代信息技术，推进安全生产数字化建设，提升安全风险隐患实时动态感知、科学高效研判、快速响应处置能力，提高安全生产管理水平"⟩
theorem rule_3f1138a69e6d_8 (e : Evidence) (cs : List Claim) :
    review check_3f1138a69e6d_8 e cs = .matchesText ↔ applies check_3f1138a69e6d_8 e cs :=
  matches_iff check_3f1138a69e6d_8 e cs
example : tests check_3f1138a69e6d_8 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189293694344693
原文节选
第六十二条（节选）　鼓励大型企业集团、连锁经营企业制定安全生产企业标准，在选择供应商和合作方时，综合考量供应商、合作方的安全生产条件、安全生产标准化建设水平以及风险管控情况，带动上下游生产经营单位安全生产管理水平的提升。
政策表述与事项
-/
def check_3f1138a69e6d_62 : Rule := ⟨"", [.encourage], .none, "大型企业集团、连锁经营企业制定安全生产企业标准，在选择供应商和合作方时，综合考量供应商、合作方的安全生产条件、安全生产标准化建设水平以及风险管控情况，带动上下游生产经营单位安全生产管理水平的提升"⟩
theorem rule_3f1138a69e6d_62 (e : Evidence) (cs : List Claim) :
    review check_3f1138a69e6d_62 e cs = .matchesText ↔ applies check_3f1138a69e6d_62 e cs :=
  matches_iff check_3f1138a69e6d_62 e cs
example : tests check_3f1138a69e6d_62 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市宜兴紫砂保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805727930ea3
原文节选
第十七条（节选）　支持和引导高等学校、职业学校（含技工院校）、科研机构、相关行业组织、宜兴紫砂生产经营主体等挖掘、传承、提升传统技艺，推动工艺美术设计观念、艺术风格、实用价值的创新转化，开发具备传统特色、适应现代生活的宜兴紫砂工艺美术品和衍生品。
政策表述与事项
-/
def check_922c826c40d6_17 : Rule := ⟨"", [.support, .guide], .none, "高等学校、职业学校（含技工院校）、科研机构、相关行业组织、宜兴紫砂生产经营主体等挖掘、传承、提升传统技艺，推动工艺美术设计观念、艺术风格、实用价值的创新转化，开发具备传统特色、适应现代生活的宜兴紫砂工艺美术品和衍生品"⟩
theorem rule_922c826c40d6_17 (e : Evidence) (cs : List Claim) :
    review check_922c826c40d6_17 e cs = .matchesText ↔ applies check_922c826c40d6_17 e cs :=
  matches_iff check_922c826c40d6_17 e cs
example : tests check_922c826c40d6_17 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7
原文节选
第七条（节选）　倡导家庭成员与老年人共同生活或者就近居住。
政策表述与事项
-/
def check_61d4f2868fa2_7 : Rule := ⟨"", [.advocate], .none, "家庭成员与老年人共同生活或者就近居住"⟩
theorem rule_61d4f2868fa2_7 (e : Evidence) (cs : List Claim) :
    review check_61d4f2868fa2_7 e cs = .matchesText ↔ applies check_61d4f2868fa2_7 e cs :=
  matches_iff check_61d4f2868fa2_7 e cs
example : tests check_61d4f2868fa2_7 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7
原文节选
第三十条（节选）　倡导国家机关工作人员和企业事业单位职工，以及高等学校、职业学校和普通中学的学生等参加居家养老志愿服务活动。
政策表述与事项
-/
def check_61d4f2868fa2_30 : Rule := ⟨"", [.advocate], .none, "国家机关工作人员和企业事业单位职工，以及高等学校、职业学校和普通中学的学生等参加居家养老志愿服务活动"⟩
theorem rule_61d4f2868fa2_30 (e : Evidence) (cs : List Claim) :
    review check_61d4f2868fa2_30 e cs = .matchesText ↔ applies check_61d4f2868fa2_30 e cs :=
  matches_iff check_61d4f2868fa2_30 e cs
example : tests check_61d4f2868fa2_30 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7
原文节选
第三十三条（节选）　支持医疗卫生机构与居家养老服务机构建立协作机制，推动社区卫生服务中心、综合性养老服务中心和医养服务呼叫中心协同联动，实现服务衔接，为居家老年人提供医疗、康复和护理服务。
政策表述与事项
-/
def check_61d4f2868fa2_33 : Rule := ⟨"", [.support], .none, "医疗卫生机构与居家养老服务机构建立协作机制，推动社区卫生服务中心、综合性养老服务中心和医养服务呼叫中心协同联动，实现服务衔接，为居家老年人提供医疗、康复和护理服务"⟩
theorem rule_61d4f2868fa2_33 (e : Evidence) (cs : List Claim) :
    review check_61d4f2868fa2_33 e cs = .matchesText ↔ applies check_61d4f2868fa2_33 e cs :=
  matches_iff check_61d4f2868fa2_33 e cs
example : tests check_61d4f2868fa2_33 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7
原文节选
第四十三条（节选）　支持保险机构参与居家养老服务业发展，促进保险服务业和居家养老服务业融合发展。
政策表述与事项
-/
def check_61d4f2868fa2_43 : Rule := ⟨"", [.support], .none, "保险机构参与居家养老服务业发展，促进保险服务业和居家养老服务业融合发展"⟩
theorem rule_61d4f2868fa2_43 (e : Evidence) (cs : List Claim) :
    review check_61d4f2868fa2_43 e cs = .matchesText ↔ applies check_61d4f2868fa2_43 e cs :=
  matches_iff check_61d4f2868fa2_43 e cs
example : tests check_61d4f2868fa2_43 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0805fab9270b9
原文节选
第七条（节选）　鼓励和支持市容环卫科学技术研究和应用，探索和实践城市管理新模式，提高市容环卫工作科学化、精细化和智能化水平。
政策表述与事项
-/
def check_c19bf90261c5_7 : Rule := ⟨"", [.encourage, .support], .none, "市容环卫科学技术研究和应用，探索和实践城市管理新模式，提高市容环卫工作科学化、精细化和智能化水平"⟩
theorem rule_c19bf90261c5_7 (e : Evidence) (cs : List Claim) :
    review check_c19bf90261c5_7 e cs = .matchesText ↔ applies check_c19bf90261c5_7 e cs :=
  matches_iff check_c19bf90261c5_7 e cs
example : tests check_c19bf90261c5_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08060baba70c8
原文节选
第三十三条（节选）　鼓励高等院校、科研机构、企业事业单位开展建筑垃圾资源化利用的科学研究和技术合作，开发、推广建筑垃圾资源化利用新技术、新材料、新工艺、新设备。
政策表述与事项
-/
def check_48608b8dc31b_33 : Rule := ⟨"", [.encourage], .none, "高等院校、科研机构、企业事业单位开展建筑垃圾资源化利用的科学研究和技术合作，开发、推广建筑垃圾资源化利用新技术、新材料、新工艺、新设备"⟩
theorem rule_48608b8dc31b_33 (e : Evidence) (cs : List Claim) :
    review check_48608b8dc31b_33 e cs = .matchesText ↔ applies check_48608b8dc31b_33 e cs :=
  matches_iff check_48608b8dc31b_33 e cs
example : tests check_48608b8dc31b_33 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第九条（节选）　鼓励采用先进技术、先进设备、先进工艺和新型建筑材料，推动建设工程质量创优，推进建设工程高品质建设。
政策表述与事项
-/
def check_baea46f1855e_9 : Rule := ⟨"", [.encourage], .none, "采用先进技术、先进设备、先进工艺和新型建筑材料，推动建设工程质量创优，推进建设工程高品质建设"⟩
theorem rule_baea46f1855e_9 (e : Evidence) (cs : List Claim) :
    review check_baea46f1855e_9 e cs = .matchesText ↔ applies check_baea46f1855e_9 e cs :=
  matches_iff check_baea46f1855e_9 e cs
example : tests check_baea46f1855e_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第四十七条（节选）　鼓励从事住宅房地产开发的建设单位在建设工程开工前，按照本市有关规定投保建设工程质量潜在缺陷保险。
政策表述与事项
-/
def check_baea46f1855e_47 : Rule := ⟨"", [.encourage], .none, "从事住宅房地产开发的建设单位在建设工程开工前，按照本市有关规定投保建设工程质量潜在缺陷保险"⟩
theorem rule_baea46f1855e_47 (e : Evidence) (cs : List Claim) :
    review check_baea46f1855e_47 e cs = .matchesText ↔ applies check_baea46f1855e_47 e cs :=
  matches_iff check_baea46f1855e_47 e cs
example : tests check_baea46f1855e_47 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第四十八条（节选）　鼓励从事住宅房地产开发的建设单位在房屋销售前，办理住宅工程质量保修担保。
政策表述与事项
-/
def check_baea46f1855e_48 : Rule := ⟨"", [.encourage], .none, "从事住宅房地产开发的建设单位在房屋销售前，办理住宅工程质量保修担保"⟩
theorem rule_baea46f1855e_48 (e : Evidence) (cs : List Claim) :
    review check_baea46f1855e_48 e cs = .matchesText ↔ applies check_baea46f1855e_48 e cs :=
  matches_iff check_baea46f1855e_48 e cs
example : tests check_baea46f1855e_48 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805f487d0ec7
原文节选
第七条（节选）　鼓励排水的科学研究，引进和推广新技术、新工艺、新材料，提高排水的现代化水平。
政策表述与事项
-/
def check_949201351e5f_7 : Rule := ⟨"", [.encourage], .none, "排水的科学研究，引进和推广新技术、新工艺、新材料，提高排水的现代化水平"⟩
theorem rule_949201351e5f_7 (e : Evidence) (cs : List Claim) :
    review check_949201351e5f_7 e cs = .matchesText ↔ applies check_949201351e5f_7 e cs :=
  matches_iff check_949201351e5f_7 e cs
example : tests check_949201351e5f_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市数字化转型促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189292eaa244677
原文节选
第八条（节选）　鼓励和支持企业、高等学校、科研机构、行业协会、产业联盟以及其他组织和个人自主创新发展，积极参与促进数字化转型工作，形成开放合作、多元化参与的社会协同机制。
政策表述与事项
-/
def check_0274cc242b2c_8 : Rule := ⟨"", [.encourage, .support], .none, "企业、高等学校、科研机构、行业协会、产业联盟以及其他组织和个人自主创新发展，积极参与促进数字化转型工作，形成开放合作、多元化参与的社会协同机制"⟩
theorem rule_0274cc242b2c_8 (e : Evidence) (cs : List Claim) :
    review check_0274cc242b2c_8 e cs = .matchesText ↔ applies check_0274cc242b2c_8 e cs :=
  matches_iff check_0274cc242b2c_8 e cs
example : tests check_0274cc242b2c_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市数字化转型促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189292eaa244677
原文节选
第二十八条（节选）　鼓励和支持企业、高等学校、科研机构、行业协会等围绕产业数字化转型，提供诊断咨询、应用培训、测试评估等服务。
政策表述与事项
-/
def check_0274cc242b2c_28 : Rule := ⟨"", [.encourage, .support], .none, "企业、高等学校、科研机构、行业协会等围绕产业数字化转型，提供诊断咨询、应用培训、测试评估等服务"⟩
theorem rule_0274cc242b2c_28 (e : Evidence) (cs : List Claim) :
    review check_0274cc242b2c_28 e cs = .matchesText ↔ applies check_0274cc242b2c_28 e cs :=
  matches_iff check_0274cc242b2c_28 e cs
example : tests check_0274cc242b2c_28 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市数字化转型促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189292eaa244677
原文节选
第三十二条（节选）　支持运用大数据、区块链等数字技术建设数字信用体系，依法促进和规范公共信用数据与互联网、金融、电子商务、第三方信用信息等数据的汇聚整合应用。
政策表述与事项
-/
def check_0274cc242b2c_32 : Rule := ⟨"", [.support], .none, "运用大数据、区块链等数字技术建设数字信用体系，依法促进和规范公共信用数据与互联网、金融、电子商务、第三方信用信息等数据的汇聚整合应用"⟩
theorem rule_0274cc242b2c_32 (e : Evidence) (cs : List Claim) :
    review check_0274cc242b2c_32 e cs = .matchesText ↔ applies check_0274cc242b2c_32 e cs :=
  matches_iff check_0274cc242b2c_32 e cs
example : tests check_0274cc242b2c_32 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3eddcb93e24
原文节选
第十八条（节选）　鼓励、引导企业依法开展数据的共享、开放和交易，促进数据跨区域、跨行业高效流通利用。
政策表述与事项
-/
def check_e2b87a45285a_18 : Rule := ⟨"", [.encourage, .guide], .none, "企业依法开展数据的共享、开放和交易，促进数据跨区域、跨行业高效流通利用"⟩
theorem rule_e2b87a45285a_18 (e : Evidence) (cs : List Claim) :
    review check_e2b87a45285a_18 e cs = .matchesText ↔ applies check_e2b87a45285a_18 e cs :=
  matches_iff check_e2b87a45285a_18 e cs
example : tests check_e2b87a45285a_18 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3eddcb93e24
原文节选
第三十条（节选）　支持跨境电子商务、供应链管理等场景的数据跨境交流合作，在海关、税务、物流等领域推动数据跨境流动和数字贸易创新融合发展。
政策表述与事项
-/
def check_e2b87a45285a_30 : Rule := ⟨"", [.support], .none, "跨境电子商务、供应链管理等场景的数据跨境交流合作，在海关、税务、物流等领域推动数据跨境流动和数字贸易创新融合发展"⟩
theorem rule_e2b87a45285a_30 (e : Evidence) (cs : List Claim) :
    review check_e2b87a45285a_30 e cs = .matchesText ↔ applies check_e2b87a45285a_30 e cs :=
  matches_iff check_e2b87a45285a_30 e cs
example : tests check_e2b87a45285a_30 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3eddcb93e24
原文节选
第四十条（节选）　鼓励公共管理和服务机构、企业、科研机构、高等学校，在数据挖掘、分析、应用等领域实现创新与安全的协同发展。
政策表述与事项
-/
def check_e2b87a45285a_40 : Rule := ⟨"", [.encourage], .none, "公共管理和服务机构、企业、科研机构、高等学校，在数据挖掘、分析、应用等领域实现创新与安全的协同发展"⟩
theorem rule_e2b87a45285a_40 (e : Evidence) (cs : List Claim) :
    review check_e2b87a45285a_40 e cs = .matchesText ↔ applies check_e2b87a45285a_40 e cs :=
  matches_iff check_e2b87a45285a_40 e cs
example : tests check_e2b87a45285a_40 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df965d334303
原文节选
第十二条（节选）　鼓励、倡导见义勇为，依法保护见义勇为人员合法权益。
政策表述与事项
-/
def check_f8e4ccbfedfb_12 : Rule := ⟨"", [.encourage, .advocate], .none, "见义勇为，依法保护见义勇为人员合法权益"⟩
theorem rule_f8e4ccbfedfb_12 (e : Evidence) (cs : List Claim) :
    review check_f8e4ccbfedfb_12 e cs = .matchesText ↔ applies check_f8e4ccbfedfb_12 e cs :=
  matches_iff check_f8e4ccbfedfb_12 e cs
example : tests check_f8e4ccbfedfb_12 =
    [.matchesText, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df965d334303
原文节选
第十四条（节选）　鼓励和支持扶贫、济困、扶老、救孤、恤病、助残、优抚、赈灾、助学和环保等慈善公益活动，依法保护慈善公益活动当事人的合法权益。
政策表述与事项
-/
def check_f8e4ccbfedfb_14 : Rule := ⟨"", [.encourage, .support], .none, "扶贫、济困、扶老、救孤、恤病、助残、优抚、赈灾、助学和环保等慈善公益活动，依法保护慈善公益活动当事人的合法权益"⟩
theorem rule_f8e4ccbfedfb_14 (e : Evidence) (cs : List Claim) :
    review check_f8e4ccbfedfb_14 e cs = .matchesText ↔ applies check_f8e4ccbfedfb_14 e cs :=
  matches_iff check_f8e4ccbfedfb_14 e cs
example : tests check_f8e4ccbfedfb_14 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167df965d334303
原文节选
第二十条（节选）　鼓励和支持国家机关、企业事业单位和社会组织利用本单位场所、设施设立学雷锋志愿服务站、爱心服务点，为环卫工人和其他需要帮助的人员提供饮水、加热饭菜、遮风避雨等便利服务。
政策表述与事项
-/
def check_f8e4ccbfedfb_20 : Rule := ⟨"", [.encourage, .support], .none, "国家机关、企业事业单位和社会组织利用本单位场所、设施设立学雷锋志愿服务站、爱心服务点，为环卫工人和其他需要帮助的人员提供饮水、加热饭菜、遮风避雨等便利服务"⟩
theorem rule_f8e4ccbfedfb_20 (e : Evidence) (cs : List Claim) :
    review check_f8e4ccbfedfb_20 e cs = .matchesText ↔ applies check_f8e4ccbfedfb_20 e cs :=
  matches_iff check_f8e4ccbfedfb_20 e cs
example : tests check_f8e4ccbfedfb_20 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6a8370777
原文节选
第六条（节选）　支持旅游行业协会依法开展活动，加强行业自律，为会员提供市场拓展、产品推介、交流合作等服务。
政策表述与事项
-/
def check_f83dc4fde213_6 : Rule := ⟨"", [.support], .none, "旅游行业协会依法开展活动，加强行业自律，为会员提供市场拓展、产品推介、交流合作等服务"⟩
theorem rule_f83dc4fde213_6 (e : Evidence) (cs : List Claim) :
    review check_f83dc4fde213_6 e cs = .matchesText ↔ applies check_f83dc4fde213_6 e cs :=
  matches_iff check_f83dc4fde213_6 e cs
example : tests check_f83dc4fde213_6 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6a8370777
原文节选
第十七条（节选）　鼓励旅游经营者依托自然和文化遗产资源、大型公共设施、知名院校、工商企业、科研机构，建设研学旅行基地，完善接待体系，开发研学旅行产品。
政策表述与事项
-/
def check_f83dc4fde213_17 : Rule := ⟨"", [.encourage], .none, "旅游经营者依托自然和文化遗产资源、大型公共设施、知名院校、工商企业、科研机构，建设研学旅行基地，完善接待体系，开发研学旅行产品"⟩
theorem rule_f83dc4fde213_17 (e : Evidence) (cs : List Claim) :
    review check_f83dc4fde213_17 e cs = .matchesText ↔ applies check_f83dc4fde213_17 e cs :=
  matches_iff check_f83dc4fde213_17 e cs
example : tests check_f83dc4fde213_17 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6a8370777
原文节选
第十九条（节选）　鼓励旅游商品创意研发设计，培育体现无锡特色的旅游商品品牌，传承和弘扬老字号品牌，建设特色商品购物街区，提供金融、物流等便利服务。
政策表述与事项
-/
def check_f83dc4fde213_19 : Rule := ⟨"", [.encourage], .none, "旅游商品创意研发设计，培育体现无锡特色的旅游商品品牌，传承和弘扬老字号品牌，建设特色商品购物街区，提供金融、物流等便利服务"⟩
theorem rule_f83dc4fde213_19 (e : Evidence) (cs : List Claim) :
    review check_f83dc4fde213_19 e cs = .matchesText ↔ applies check_f83dc4fde213_19 e cs :=
  matches_iff check_f83dc4fde213_19 e cs
example : tests check_f83dc4fde213_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6a8370777
原文节选
第二十条（节选）　鼓励旅游经营者开办主题酒店、汽车旅馆、青年旅舍、客栈民宿等住宿接待设施，经营汽车自驾营地、房车基地、露营基地等基础服务设施，开发具有特色的旅游项目。
政策表述与事项
-/
def check_f83dc4fde213_20 : Rule := ⟨"", [.encourage], .none, "旅游经营者开办主题酒店、汽车旅馆、青年旅舍、客栈民宿等住宿接待设施，经营汽车自驾营地、房车基地、露营基地等基础服务设施，开发具有特色的旅游项目"⟩
theorem rule_f83dc4fde213_20 (e : Evidence) (cs : List Claim) :
    review check_f83dc4fde213_20 e cs = .matchesText ↔ applies check_f83dc4fde213_20 e cs :=
  matches_iff check_f83dc4fde213_20 e cs
example : tests check_f83dc4fde213_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017098ea270b251b
原文节选
第四条（节选）　鼓励和支持旅游市场发挥本市自然资源和历史人文优势，优化太湖山水、运河人家、吴韵古镇、游圣故里、陶都风情、江南田园、影视演艺等特色旅游产品。
政策表述与事项
-/
def check_59f5b49100cd_4 : Rule := ⟨"", [.encourage, .support], .none, "旅游市场发挥本市自然资源和历史人文优势，优化太湖山水、运河人家、吴韵古镇、游圣故里、陶都风情、江南田园、影视演艺等特色旅游产品"⟩
theorem rule_59f5b49100cd_4 (e : Evidence) (cs : List Claim) :
    review check_59f5b49100cd_4 e cs = .matchesText ↔ applies check_59f5b49100cd_4 e cs :=
  matches_iff check_59f5b49100cd_4 e cs
example : tests check_59f5b49100cd_4 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市旅游市场条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017098ea270b251b
原文节选
第八条（节选）　倡导健康、绿色、诚信、文明的旅游活动。
政策表述与事项
-/
def check_59f5b49100cd_8 : Rule := ⟨"", [.advocate], .none, "健康、绿色、诚信、文明的旅游活动"⟩
theorem rule_59f5b49100cd_8 (e : Evidence) (cs : List Claim) :
    review check_59f5b49100cd_8 e cs = .matchesText ↔ applies check_59f5b49100cd_8 e cs :=
  matches_iff check_59f5b49100cd_8 e cs
example : tests check_59f5b49100cd_8 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市残疾人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daa2211985
原文节选
第四条（节选）　鼓励残疾人热爱生活，乐观进取，发扬自尊、自信、自强、自立的精神，充分利用现有的能力，努力使自己成为社会的奉献者。
政策表述与事项
-/
def check_cd04728146cd_4 : Rule := ⟨"", [.encourage], .none, "残疾人热爱生活，乐观进取，发扬自尊、自信、自强、自立的精神，充分利用现有的能力，努力使自己成为社会的奉献者"⟩
theorem rule_cd04728146cd_4 (e : Evidence) (cs : List Claim) :
    review check_cd04728146cd_4 e cs = .matchesText ↔ applies check_cd04728146cd_4 e cs :=
  matches_iff check_cd04728146cd_4 e cs
example : tests check_cd04728146cd_4 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市残疾人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daa2211985
原文节选
第二十四条（节选）　鼓励残疾人接受成人高等教育、远程教育，参加高等教育自学考试。
政策表述与事项
-/
def check_cd04728146cd_24 : Rule := ⟨"", [.encourage], .none, "残疾人接受成人高等教育、远程教育，参加高等教育自学考试"⟩
theorem rule_cd04728146cd_24 (e : Evidence) (cs : List Claim) :
    review check_cd04728146cd_24 e cs = .matchesText ↔ applies check_cd04728146cd_24 e cs :=
  matches_iff check_cd04728146cd_24 e cs
example : tests check_cd04728146cd_24 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市水土保持规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b722cbad449d1
原文节选
第十三条（节选）　鼓励企业、科研机构参与水土保持技术的研发和应用，推进遥感、大数据、云计算等信息技术与水土保持工作深度融合，推动人工智能与数字化监测预警技术等应用。
政策表述与事项
-/
def check_75a4bf7afca4_13 : Rule := ⟨"", [.encourage], .none, "企业、科研机构参与水土保持技术的研发和应用，推进遥感、大数据、云计算等信息技术与水土保持工作深度融合，推动人工智能与数字化监测预警技术等应用"⟩
theorem rule_75a4bf7afca4_13 (e : Evidence) (cs : List Claim) :
    review check_75a4bf7afca4_13 e cs = .matchesText ↔ applies check_75a4bf7afca4_13 e cs :=
  matches_iff check_75a4bf7afca4_13 e cs
example : tests check_75a4bf7afca4_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
原文节选
第三十七条（节选）　鼓励和支持用水单位实施节水改造，提高水资源利用效率。
政策表述与事项
-/
def check_163d6b0a7b41_37 : Rule := ⟨"", [.encourage, .support], .none, "用水单位实施节水改造，提高水资源利用效率"⟩
theorem rule_163d6b0a7b41_37 (e : Evidence) (cs : List Claim) :
    review check_163d6b0a7b41_37 e cs = .matchesText ↔ applies check_163d6b0a7b41_37 e cs :=
  matches_iff check_163d6b0a7b41_37 e cs
example : tests check_163d6b0a7b41_37 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市水资源节约利用条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a199bbb606778a
原文节选
第三十四条（节选）　引导社会资本通过绿色金融渠道参与水资源节约利用项目。
政策表述与事项
-/
def check_27c77244cd8b_34 : Rule := ⟨"", [.guide], .none, "社会资本通过绿色金融渠道参与水资源节约利用项目"⟩
theorem rule_27c77244cd8b_34 (e : Evidence) (cs : List Claim) :
    review check_27c77244cd8b_34 e cs = .matchesText ↔ applies check_27c77244cd8b_34 e cs :=
  matches_iff check_27c77244cd8b_34 e cs
example : tests check_27c77244cd8b_34 =
    [.notStated, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3fbd8cb6adc
原文节选
第五条（节选）　鼓励测绘行业协会发挥行业自律服务作用，促进测绘市场健康发展。
政策表述与事项
-/
def check_e4502911af3b_5 : Rule := ⟨"", [.encourage], .none, "测绘行业协会发挥行业自律服务作用，促进测绘市场健康发展"⟩
theorem rule_e4502911af3b_5 (e : Evidence) (cs : List Claim) :
    review check_e4502911af3b_5 e cs = .matchesText ↔ applies check_e4502911af3b_5 e cs :=
  matches_iff check_e4502911af3b_5 e cs
example : tests check_e4502911af3b_5 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3fbd8cb6adc
原文节选
第六条（节选）　鼓励使用先进测绘技术和设备，促进地理信息产业的发展，推动测绘科技进步和创新。
政策表述与事项
-/
def check_e4502911af3b_6 : Rule := ⟨"", [.encourage], .none, "使用先进测绘技术和设备，促进地理信息产业的发展，推动测绘科技进步和创新"⟩
theorem rule_e4502911af3b_6 (e : Evidence) (cs : List Claim) :
    review check_e4502911af3b_6 e cs = .matchesText ↔ applies check_e4502911af3b_6 e cs :=
  matches_iff check_e4502911af3b_6 e cs
example : tests check_e4502911af3b_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a
原文节选
第三十条（节选）　鼓励和支持以湿地学校、湿地修复教育基地等形式开展以湿地环境认知、湿地保护为主题的自然教育活动，推广普及湿地知识。
政策表述与事项
-/
def check_11af47361a40_30 : Rule := ⟨"", [.encourage, .support], .none, "以湿地学校、湿地修复教育基地等形式开展以湿地环境认知、湿地保护为主题的自然教育活动，推广普及湿地知识"⟩
theorem rule_11af47361a40_30 (e : Evidence) (cs : List Claim) :
    review check_11af47361a40_30 e cs = .matchesText ↔ applies check_11af47361a40_30 e cs :=
  matches_iff check_11af47361a40_30 e cs
example : tests check_11af47361a40_30 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f814214030a
原文节选
第三十七条（节选）　鼓励和支持利用湿地资源开展科学研究，建立科普教育示范基地，提供生态旅游等生态服务产品。
政策表述与事项
-/
def check_11af47361a40_37 : Rule := ⟨"", [.encourage, .support], .none, "利用湿地资源开展科学研究，建立科普教育示范基地，提供生态旅游等生态服务产品"⟩
theorem rule_11af47361a40_37 (e : Evidence) (cs : List Claim) :
    review check_11af47361a40_37 e cs = .matchesText ↔ applies check_11af47361a40_37 e cs :=
  matches_iff check_11af47361a40_37 e cs
example : tests check_11af47361a40_37 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2505a6942139
原文节选
第七条（节选）　鼓励和支持燃气科学技术研究，推广使用安全、节能、高效、环保的燃气新技术、新设备、新工艺和新产品，发展智慧燃气。
政策表述与事项
-/
def check_4034f05c8b82_7 : Rule := ⟨"", [.encourage, .support], .none, "燃气科学技术研究，推广使用安全、节能、高效、环保的燃气新技术、新设备、新工艺和新产品，发展智慧燃气"⟩
theorem rule_4034f05c8b82_7 (e : Evidence) (cs : List Claim) :
    review check_4034f05c8b82_7 e cs = .matchesText ↔ applies check_4034f05c8b82_7 e cs :=
  matches_iff check_4034f05c8b82_7 e cs
example : tests check_4034f05c8b82_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
原文节选
第四十四条（节选）　鼓励再生资源回收经营者在居民区、商场、超市、便利店等设置便民回收网点，建立预约回收平台，公开交易目录及价格，开展定点回收和上门回收等服务。
政策表述与事项
-/
def check_9e42d22ba14c_44 : Rule := ⟨"", [.encourage], .none, "再生资源回收经营者在居民区、商场、超市、便利店等设置便民回收网点，建立预约回收平台，公开交易目录及价格，开展定点回收和上门回收等服务"⟩
theorem rule_9e42d22ba14c_44 (e : Evidence) (cs : List Claim) :
    review check_9e42d22ba14c_44 e cs = .matchesText ↔ applies check_9e42d22ba14c_44 e cs :=
  matches_iff check_9e42d22ba14c_44 e cs
example : tests check_9e42d22ba14c_44 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
原文节选
第七条（节选）　鼓励采用大数据、物联网等新技术、新方法，推动电梯生产、使用、维护保养、检验、检测、应急处置和监督管理智能化、信息化发展，提升电梯安全管理水平。
政策表述与事项
-/
def check_899c1a097606_7 : Rule := ⟨"", [.encourage], .none, "采用大数据、物联网等新技术、新方法，推动电梯生产、使用、维护保养、检验、检测、应急处置和监督管理智能化、信息化发展，提升电梯安全管理水平"⟩
theorem rule_899c1a097606_7 (e : Evidence) (cs : List Claim) :
    review check_899c1a097606_7 e cs = .matchesText ↔ applies check_899c1a097606_7 e cs :=
  matches_iff check_899c1a097606_7 e cs
example : tests check_899c1a097606_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a48f8f02661
原文节选
第三十五条（节选）　鼓励电梯维护保养单位开展服务标准自我声明和服务质量公开承诺，公示维护保养计划、维护保养执行情况等信息，提供优于国家标准的服务。
政策表述与事项
-/
def check_899c1a097606_35 : Rule := ⟨"", [.encourage], .none, "电梯维护保养单位开展服务标准自我声明和服务质量公开承诺，公示维护保养计划、维护保养执行情况等信息，提供优于国家标准的服务"⟩
theorem rule_899c1a097606_35 (e : Evidence) (cs : List Claim) :
    review check_899c1a097606_35 e cs = .matchesText ↔ applies check_899c1a097606_35 e cs :=
  matches_iff check_899c1a097606_35 e cs
example : tests check_899c1a097606_35 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db8534e95485e
原文节选
第十五条（节选）　鼓励和支持企业、高等学校、科研院所等单位和个人加强自主创新，建立分工明确、优势互补、成果共享的知识产权转化运用机制，组建知识产权转化运用联合体，综合利用专利权、商标权、著作权、商业秘密等多种类型知识产权，提升知识产权高质量创造和运用能力。
政策表述与事项
-/
def check_dbbea5e914b4_15 : Rule := ⟨"", [.encourage, .support], .none, "企业、高等学校、科研院所等单位和个人加强自主创新，建立分工明确、优势互补、成果共享的知识产权转化运用机制，组建知识产权转化运用联合体，综合利用专利权、商标权、著作权、商业秘密等多种类型知识产权，提升知识产权高质量创造和运用能力"⟩
theorem rule_dbbea5e914b4_15 (e : Evidence) (cs : List Claim) :
    review check_dbbea5e914b4_15 e cs = .matchesText ↔ applies check_dbbea5e914b4_15 e cs :=
  matches_iff check_dbbea5e914b4_15 e cs
example : tests check_dbbea5e914b4_15 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db8534e95485e
原文节选
第二十条（节选）　鼓励金融机构根据国家有关规定加强知识产权质押融资、保险、风险投资、证券化、信托等金融服务，健全知识产权价值评估体系、融资风险分担和补偿机制。
政策表述与事项
-/
def check_dbbea5e914b4_20 : Rule := ⟨"", [.encourage], .none, "金融机构根据国家有关规定加强知识产权质押融资、保险、风险投资、证券化、信托等金融服务，健全知识产权价值评估体系、融资风险分担和补偿机制"⟩
theorem rule_dbbea5e914b4_20 (e : Evidence) (cs : List Claim) :
    review check_dbbea5e914b4_20 e cs = .matchesText ↔ applies check_dbbea5e914b4_20 e cs :=
  matches_iff check_dbbea5e914b4_20 e cs
example : tests check_dbbea5e914b4_20 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db8534e95485e
原文节选
第四十四条（节选）　鼓励行业组织、知识产权服务机构以及其他社会力量依法成立行业性、专业性调解组织，积极开展知识产权纠纷调解。
政策表述与事项
-/
def check_dbbea5e914b4_44 : Rule := ⟨"", [.encourage], .none, "行业组织、知识产权服务机构以及其他社会力量依法成立行业性、专业性调解组织，积极开展知识产权纠纷调解"⟩
theorem rule_dbbea5e914b4_44 (e : Evidence) (cs : List Claim) :
    review check_dbbea5e914b4_44 e cs = .matchesText ↔ applies check_dbbea5e914b4_44 e cs :=
  matches_iff check_dbbea5e914b4_44 e cs
example : tests check_dbbea5e914b4_44 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文节选
第六条（节选）　鼓励和引导企业事业单位、社会组织、社会公众等依法有序参与社会治理，推动政府治理和社会调节、居民自治良性互动，建设充满活力、和谐有序的社会。
政策表述与事项
-/
def check_db966d46a0bc_6 : Rule := ⟨"", [.encourage, .guide], .none, "企业事业单位、社会组织、社会公众等依法有序参与社会治理，推动政府治理和社会调节、居民自治良性互动，建设充满活力、和谐有序的社会"⟩
theorem rule_db966d46a0bc_6 (e : Evidence) (cs : List Claim) :
    review check_db966d46a0bc_6 e cs = .matchesText ↔ applies check_db966d46a0bc_6 e cs :=
  matches_iff check_db966d46a0bc_6 e cs
example : tests check_db966d46a0bc_6 =
    [.matchesText, .notStated, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文节选
第七条（节选）　鼓励参与长三角等跨区域社会治理协作机制建设，促进区域社会治理一体化发展。
政策表述与事项
-/
def check_db966d46a0bc_7 : Rule := ⟨"", [.encourage], .none, "参与长三角等跨区域社会治理协作机制建设，促进区域社会治理一体化发展"⟩
theorem rule_db966d46a0bc_7 (e : Evidence) (cs : List Claim) :
    review check_db966d46a0bc_7 e cs = .matchesText ↔ applies check_db966d46a0bc_7 e cs :=
  matches_iff check_db966d46a0bc_7 e cs
example : tests check_db966d46a0bc_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市社区戒毒康复条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6abfb077b
原文节选
第三十五条（节选）　鼓励和支持企业、社会力量为社区戒毒康复人员提供就业场所和就业机会，吸纳社区戒毒康复人员就业。
政策表述与事项
-/
def check_53e35a4c877b_35 : Rule := ⟨"", [.encourage, .support], .none, "企业、社会力量为社区戒毒康复人员提供就业场所和就业机会，吸纳社区戒毒康复人员就业"⟩
theorem rule_53e35a4c877b_35 (e : Evidence) (cs : List Claim) :
    review check_53e35a4c877b_35 e cs = .matchesText ↔ applies check_53e35a4c877b_35 e cs :=
  matches_iff check_53e35a4c877b_35 e cs
example : tests check_53e35a4c877b_35 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第八条（节选）　鼓励高等学校、科研院所、企业以及科研人员瞄准世界科技前沿开展基础研究与应用基础研究，提升原始创新和持续创新能力。
政策表述与事项
-/
def check_89eadd110cc4_8 : Rule := ⟨"", [.encourage], .none, "高等学校、科研院所、企业以及科研人员瞄准世界科技前沿开展基础研究与应用基础研究，提升原始创新和持续创新能力"⟩
theorem rule_89eadd110cc4_8 (e : Evidence) (cs : List Claim) :
    review check_89eadd110cc4_8 e cs = .matchesText ↔ applies check_89eadd110cc4_8 e cs :=
  matches_iff check_89eadd110cc4_8 e cs
example : tests check_89eadd110cc4_8 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第十二条（节选）　支持围绕实现碳达峰和碳中和目标开展新能源和新能源汽车、绿色环保、绿色智能化控制等领域绿色技术研究，提升绿色低碳前沿技术创新和关键核心技术攻关能力。
政策表述与事项
-/
def check_89eadd110cc4_12 : Rule := ⟨"", [.support], .none, "围绕实现碳达峰和碳中和目标开展新能源和新能源汽车、绿色环保、绿色智能化控制等领域绿色技术研究，提升绿色低碳前沿技术创新和关键核心技术攻关能力"⟩
theorem rule_89eadd110cc4_12 (e : Evidence) (cs : List Claim) :
    review check_89eadd110cc4_12 e cs = .matchesText ↔ applies check_89eadd110cc4_12 e cs :=
  matches_iff check_89eadd110cc4_12 e cs
example : tests check_89eadd110cc4_12 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第三十四条（节选）　鼓励高等学校结合本市产业发展需求，推进学科建设，促进交叉学科发展，持续深化产才融合，提高科技人才培养质量。
政策表述与事项
-/
def check_89eadd110cc4_34 : Rule := ⟨"", [.encourage], .none, "高等学校结合本市产业发展需求，推进学科建设，促进交叉学科发展，持续深化产才融合，提高科技人才培养质量"⟩
theorem rule_89eadd110cc4_34 (e : Evidence) (cs : List Claim) :
    review check_89eadd110cc4_34 e cs = .matchesText ↔ applies check_89eadd110cc4_34 e cs :=
  matches_iff check_89eadd110cc4_34 e cs
example : tests check_89eadd110cc4_34 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第三十五条（节选）　支持企业、高等学校、科研院所等通过市场化的人才发现和引进机制，引进各类创新人才。
政策表述与事项
-/
def check_89eadd110cc4_35 : Rule := ⟨"", [.support], .none, "企业、高等学校、科研院所等通过市场化的人才发现和引进机制，引进各类创新人才"⟩
theorem rule_89eadd110cc4_35 (e : Evidence) (cs : List Claim) :
    review check_89eadd110cc4_35 e cs = .matchesText ↔ applies check_89eadd110cc4_35 e cs :=
  matches_iff check_89eadd110cc4_35 e cs
example : tests check_89eadd110cc4_35 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第四十三条（节选）　鼓励建设科技创新、生产、生活配套一体化的科技创新社区，探索科创综合体建设。
政策表述与事项
-/
def check_89eadd110cc4_43 : Rule := ⟨"", [.encourage], .none, "建设科技创新、生产、生活配套一体化的科技创新社区，探索科创综合体建设"⟩
theorem rule_89eadd110cc4_43 (e : Evidence) (cs : List Claim) :
    review check_89eadd110cc4_43 e cs = .matchesText ↔ applies check_89eadd110cc4_43 e cs :=
  matches_iff check_89eadd110cc4_43 e cs
example : tests check_89eadd110cc4_43 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第五十条（节选）　支持、引导高技术含量、高价值知识产权转移转化，促进知识产权高效运用。
政策表述与事项
-/
def check_89eadd110cc4_50 : Rule := ⟨"", [.support, .guide], .none, "高技术含量、高价值知识产权转移转化，促进知识产权高效运用"⟩
theorem rule_89eadd110cc4_50 (e : Evidence) (cs : List Claim) :
    review check_89eadd110cc4_50 e cs = .matchesText ↔ applies check_89eadd110cc4_50 e cs :=
  matches_iff check_89eadd110cc4_50 e cs
example : tests check_89eadd110cc4_50 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a4274a424e0
原文节选
第六十四条（节选）　支持举办科技创新竞赛、产业高峰论坛、人才峰会、学术论坛等科技创新促进活动，打造科技创新、成果展示和交流合作平台。
政策表述与事项
-/
def check_89eadd110cc4_64 : Rule := ⟨"", [.support], .none, "举办科技创新竞赛、产业高峰论坛、人才峰会、学术论坛等科技创新促进活动，打造科技创新、成果展示和交流合作平台"⟩
theorem rule_89eadd110cc4_64 (e : Evidence) (cs : List Claim) :
    review check_89eadd110cc4_64 e cs = .matchesText ↔ applies check_89eadd110cc4_64 e cs :=
  matches_iff check_89eadd110cc4_64 e cs
example : tests check_89eadd110cc4_64 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b962dde49e9
原文节选
第十二条（节选）　支持职业学校、行业组织、企业等建立中小学生职业体验中心，开展面向普通中小学学生的职业启蒙、职业认知、职业体验等活动。
政策表述与事项
-/
def check_1b9d89d6a25f_12 : Rule := ⟨"", [.support], .none, "职业学校、行业组织、企业等建立中小学生职业体验中心，开展面向普通中小学学生的职业启蒙、职业认知、职业体验等活动"⟩
theorem rule_1b9d89d6a25f_12 (e : Evidence) (cs : List Claim) :
    review check_1b9d89d6a25f_12 e cs = .matchesText ↔ applies check_1b9d89d6a25f_12 e cs :=
  matches_iff check_1b9d89d6a25f_12 e cs
example : tests check_1b9d89d6a25f_12 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b962dde49e9
原文节选
第三十五条（节选）　支持以产业园区为基础，围绕重点优势产业组建区域产教联合体，推进实体化运作，发挥人才培养、创新创业、产业提升促进作用。
政策表述与事项
-/
def check_1b9d89d6a25f_35 : Rule := ⟨"", [.support], .none, "以产业园区为基础，围绕重点优势产业组建区域产教联合体，推进实体化运作，发挥人才培养、创新创业、产业提升促进作用"⟩
theorem rule_1b9d89d6a25f_35 (e : Evidence) (cs : List Claim) :
    review check_1b9d89d6a25f_35 e cs = .matchesText ↔ applies check_1b9d89d6a25f_35 e cs :=
  matches_iff check_1b9d89d6a25f_35 e cs
example : tests check_1b9d89d6a25f_35 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b962dde49e9
原文节选
第三十六条（节选）　支持重点行业龙头企业和高水平职业学校牵头，联合行业组织、科研机构、上下游企业等共同参与，组建重点行业产教融合共同体。
政策表述与事项
-/
def check_1b9d89d6a25f_36 : Rule := ⟨"", [.support], .none, "重点行业龙头企业和高水平职业学校牵头，联合行业组织、科研机构、上下游企业等共同参与，组建重点行业产教融合共同体"⟩
theorem rule_1b9d89d6a25f_36 (e : Evidence) (cs : List Claim) :
    review check_1b9d89d6a25f_36 e cs = .matchesText ↔ applies check_1b9d89d6a25f_36 e cs :=
  matches_iff check_1b9d89d6a25f_36 e cs
example : tests check_1b9d89d6a25f_36 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b962dde49e9
原文节选
第三十七条（节选）　支持职业学校、产业园区、行业组织、企业和其他社会组织聚焦国家重大战略和区域经济发展，建设产教融合实践中心、工程研究中心、协同创新中心、发展智库等创新平台。
政策表述与事项
-/
def check_1b9d89d6a25f_37 : Rule := ⟨"", [.support], .none, "职业学校、产业园区、行业组织、企业和其他社会组织聚焦国家重大战略和区域经济发展，建设产教融合实践中心、工程研究中心、协同创新中心、发展智库等创新平台"⟩
theorem rule_1b9d89d6a25f_37 (e : Evidence) (cs : List Claim) :
    review check_1b9d89d6a25f_37 e cs = .matchesText ↔ applies check_1b9d89d6a25f_37 e cs :=
  matches_iff check_1b9d89d6a25f_37 e cs
example : tests check_1b9d89d6a25f_37 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b962dde49e9
原文节选
第三十九条（节选）　支持有技术技能人才培养能力的企业与职业学校、职业培训机构开展合作，或者与职业学校联合招收学生，以工学结合的方式开展订单式人才培养。
政策表述与事项
-/
def check_1b9d89d6a25f_39 : Rule := ⟨"", [.support], .none, "有技术技能人才培养能力的企业与职业学校、职业培训机构开展合作，或者与职业学校联合招收学生，以工学结合的方式开展订单式人才培养"⟩
theorem rule_1b9d89d6a25f_39 (e : Evidence) (cs : List Claim) :
    review check_1b9d89d6a25f_39 e cs = .matchesText ↔ applies check_1b9d89d6a25f_39 e cs :=
  matches_iff check_1b9d89d6a25f_39 e cs
example : tests check_1b9d89d6a25f_39 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b962dde49e9
原文节选
第四十一条（节选）　支持职业学校聚焦产业链关键技术、核心工艺等，加强与科研机构、行业组织、企业等协同创新和成果转化。
政策表述与事项
-/
def check_1b9d89d6a25f_41 : Rule := ⟨"", [.support], .none, "职业学校聚焦产业链关键技术、核心工艺等，加强与科研机构、行业组织、企业等协同创新和成果转化"⟩
theorem rule_1b9d89d6a25f_41 (e : Evidence) (cs : List Claim) :
    review check_1b9d89d6a25f_41 e cs = .matchesText ↔ applies check_1b9d89d6a25f_41 e cs :=
  matches_iff check_1b9d89d6a25f_41 e cs
example : tests check_1b9d89d6a25f_41 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市蔬菜基地条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf88ba0f65
原文节选
第十三条（节选）　鼓励生产经营者采用现代生产和经营方式，发展集约规模经营。
政策表述与事项
-/
def check_94962c93f18d_13 : Rule := ⟨"", [.encourage], .none, "生产经营者采用现代生产和经营方式，发展集约规模经营"⟩
theorem rule_94962c93f18d_13 (e : Evidence) (cs : List Claim) :
    review check_94962c93f18d_13 e cs = .matchesText ↔ applies check_94962c93f18d_13 e cs :=
  matches_iff check_94962c93f18d_13 e cs
example : tests check_94962c93f18d_13 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657c982c164a7
原文节选
第七条（节选）　鼓励和支持自然人、法人和非法人组织自主创新、联合创新，积极参与车联网发展促进活动。
政策表述与事项
-/
def check_1449a441bb63_7 : Rule := ⟨"", [.encourage, .support], .none, "自然人、法人和非法人组织自主创新、联合创新，积极参与车联网发展促进活动"⟩
theorem rule_1449a441bb63_7 (e : Evidence) (cs : List Claim) :
    review check_1449a441bb63_7 e cs = .matchesText ↔ applies check_1449a441bb63_7 e cs :=
  matches_iff check_1449a441bb63_7 e cs
example : tests check_1449a441bb63_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657c982c164a7
原文节选
第十四条（节选）　鼓励和支持市场主体建设高精度差分基站等设施，充分利用北斗卫星导航系统，提供高精度时空信息服务。
政策表述与事项
-/
def check_1449a441bb63_14 : Rule := ⟨"", [.encourage, .support], .none, "市场主体建设高精度差分基站等设施，充分利用北斗卫星导航系统，提供高精度时空信息服务"⟩
theorem rule_1449a441bb63_14 (e : Evidence) (cs : List Claim) :
    review check_1449a441bb63_14 e cs = .matchesText ↔ applies check_1449a441bb63_14 e cs :=
  matches_iff check_1449a441bb63_14 e cs
example : tests check_1449a441bb63_14 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657c982c164a7
原文节选
第十七条（节选）　鼓励和支持相关主体开展智能网联汽车道路测试、示范应用、商业运营等活动，加快完全自动驾驶进程。
政策表述与事项
-/
def check_1449a441bb63_17 : Rule := ⟨"", [.encourage, .support], .none, "相关主体开展智能网联汽车道路测试、示范应用、商业运营等活动，加快完全自动驾驶进程"⟩
theorem rule_1449a441bb63_17 (e : Evidence) (cs : List Claim) :
    review check_1449a441bb63_17 e cs = .matchesText ↔ applies check_1449a441bb63_17 e cs :=
  matches_iff check_1449a441bb63_17 e cs
example : tests check_1449a441bb63_17 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657c982c164a7
原文节选
第二十二条（节选）　鼓励和支持智能网联汽车应用于摆渡接驳、物流运输、末端配送等领域，创新智慧城市服务应用场景，提供个性化、特色化服务。
政策表述与事项
-/
def check_1449a441bb63_22 : Rule := ⟨"", [.encourage, .support], .none, "智能网联汽车应用于摆渡接驳、物流运输、末端配送等领域，创新智慧城市服务应用场景，提供个性化、特色化服务"⟩
theorem rule_1449a441bb63_22 (e : Evidence) (cs : List Claim) :
    review check_1449a441bb63_22 e cs = .matchesText ↔ applies check_1449a441bb63_22 e cs :=
  matches_iff check_1449a441bb63_22 e cs
example : tests check_1449a441bb63_22 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657c982c164a7
原文节选
第二十三条（节选）　支持市场主体根据应用场景需求，依法使用和开发利用车联网数据，在确保安全基础上提供车联网数据产品和服务，拓展应用场景，提升应用服务水平。
政策表述与事项
-/
def check_1449a441bb63_23 : Rule := ⟨"", [.support], .none, "市场主体根据应用场景需求，依法使用和开发利用车联网数据，在确保安全基础上提供车联网数据产品和服务，拓展应用场景，提升应用服务水平"⟩
theorem rule_1449a441bb63_23 (e : Evidence) (cs : List Claim) :
    review check_1449a441bb63_23 e cs = .matchesText ↔ applies check_1449a441bb63_23 e cs :=
  matches_iff check_1449a441bb63_23 e cs
example : tests check_1449a441bb63_23 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657c982c164a7
原文节选
第二十五条（节选）　鼓励和支持市场主体加大研发投入，提升研发能力。
政策表述与事项
-/
def check_1449a441bb63_25 : Rule := ⟨"", [.encourage, .support], .none, "市场主体加大研发投入，提升研发能力"⟩
theorem rule_1449a441bb63_25 (e : Evidence) (cs : List Claim) :
    review check_1449a441bb63_25 e cs = .matchesText ↔ applies check_1449a441bb63_25 e cs :=
  matches_iff check_1449a441bb63_25 e cs
example : tests check_1449a441bb63_25 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657c982c164a7
原文节选
第三十三条（节选）　鼓励和支持集成电路、人工智能、大数据、云计算、区块链等信息技术产业与车联网产业融合发展，形成多元融合的技术和产品。
政策表述与事项
-/
def check_1449a441bb63_33 : Rule := ⟨"", [.encourage, .support], .none, "集成电路、人工智能、大数据、云计算、区块链等信息技术产业与车联网产业融合发展，形成多元融合的技术和产品"⟩
theorem rule_1449a441bb63_33 (e : Evidence) (cs : List Claim) :
    review check_1449a441bb63_33 e cs = .matchesText ↔ applies check_1449a441bb63_33 e cs :=
  matches_iff check_1449a441bb63_33 e cs
example : tests check_1449a441bb63_33 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657c982c164a7
原文节选
第五十条（节选）　支持金融机构为车联网企业提供生产设备、产品等抵押融资服务，提供应收账款、知识产权等权利质押融资服务。
政策表述与事项
-/
def check_1449a441bb63_50 : Rule := ⟨"", [.support], .none, "金融机构为车联网企业提供生产设备、产品等抵押融资服务，提供应收账款、知识产权等权利质押融资服务"⟩
theorem rule_1449a441bb63_50 (e : Evidence) (cs : List Claim) :
    review check_1449a441bb63_50 e cs = .matchesText ↔ applies check_1449a441bb63_50 e cs :=
  matches_iff check_1449a441bb63_50 e cs
example : tests check_1449a441bb63_50 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《无锡市车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657c982c164a7
原文节选
第五十一条（节选）　鼓励保险机构开发车联网领域保险产品，为车联网企业提供信用保险、保证保险、知识产权保险、责任保险等保险服务。
政策表述与事项
-/
def check_1449a441bb63_51 : Rule := ⟨"", [.encourage], .none, "保险机构开发车联网领域保险产品，为车联网企业提供信用保险、保证保险、知识产权保险、责任保险等保险服务"⟩
theorem rule_1449a441bb63_51 (e : Evidence) (cs : List Claim) :
    review check_1449a441bb63_51 e cs = .matchesText ↔ applies check_1449a441bb63_51 e cs :=
  matches_iff check_1449a441bb63_51 e cs
example : tests check_1449a441bb63_51 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

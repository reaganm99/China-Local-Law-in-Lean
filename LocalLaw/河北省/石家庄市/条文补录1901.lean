import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《石家庄市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a73d542b08bb
原文节选
第四十条（节选）　鼓励开发区（园区）完善配套服务设施，引进优质中小学校、幼儿园、医院等入驻园区，解决人才的子女教育、就医等问题。
政策表述与事项
-/
def check_39923fbda589_40 : Rule := ⟨"", [.encourage], .none, "开发区（园区）完善配套服务设施，引进优质中小学校、幼儿园、医院等入驻园区，解决人才的子女教育、就医等问题"⟩
theorem rule_39923fbda589_40 (e : Evidence) (cs : List Claim) :
    review check_39923fbda589_40 e cs = .matchesText ↔ applies check_39923fbda589_40 e cs :=
  matches_iff check_39923fbda589_40 e cs
example : tests check_39923fbda589_40 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《石家庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b733ee955112
原文节选
第六条（节选）　鼓励县（市、区）人民政府及其有关部门结合实际情况，依法积极探索原创性、差异化的优化营商环境具体措施；
政策表述与事项
-/
def check_cc0a9c3d7703_6 : Rule := ⟨"", [.encourage], .none, "县（市、区）人民政府及其有关部门结合实际情况，依法积极探索原创性、差异化的优化营商环境具体措施"⟩
theorem rule_cc0a9c3d7703_6 (e : Evidence) (cs : List Claim) :
    review check_cc0a9c3d7703_6 e cs = .matchesText ↔ applies check_cc0a9c3d7703_6 e cs :=
  matches_iff check_cc0a9c3d7703_6 e cs
example : tests check_cc0a9c3d7703_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《石家庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019612fd15b61209
原文节选
第二十九条（节选）　倡导提供经营服务的停车设施使用不含有广告等内容的电子收费支付码，方便车辆快速支付离场。
政策表述与事项
-/
def check_b966712276a8_29 : Rule := ⟨"", [.advocate], .none, "提供经营服务的停车设施使用不含有广告等内容的电子收费支付码，方便车辆快速支付离场"⟩
theorem rule_b966712276a8_29 (e : Evidence) (cs : List Claim) :
    review check_b966712276a8_29 e cs = .matchesText ↔ applies check_b966712276a8_29 e cs :=
  matches_iff check_b966712276a8_29 e cs
example : tests check_b966712276a8_29 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《石家庄市公共文明行为条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64f38ff80164f3c5276a0034
原文节选
第十四条（节选）　鼓励居民委会、村民委员会等基层群众性自治组织和其他单位制定公共文明行为公约，动员居(村)民、职工参与公共文明行为推进工作，建设文明社区（村）和文明单位。
政策表述与事项
-/
def check_c660a187536d_14 : Rule := ⟨"", [.encourage], .none, "居民委会、村民委员会等基层群众性自治组织和其他单位制定公共文明行为公约，动员居(村)民、职工参与公共文明行为推进工作，建设文明社区（村）和文明单位"⟩
theorem rule_c660a187536d_14 (e : Evidence) (cs : List Claim) :
    review check_c660a187536d_14 e cs = .matchesText ↔ applies check_c660a187536d_14 e cs :=
  matches_iff check_c660a187536d_14 e cs
example : tests check_c660a187536d_14 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《石家庄市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afc466932a35
原文节选
第十条（节选）　鼓励单位和个人通过投资、捐赠、参加志愿服务活动等方式参与公园的建设、管理和服务，促进公园共建共治共享。
政策表述与事项
-/
def check_89b2e074d9b3_10 : Rule := ⟨"", [.encourage], .none, "单位和个人通过投资、捐赠、参加志愿服务活动等方式参与公园的建设、管理和服务，促进公园共建共治共享"⟩
theorem rule_89b2e074d9b3_10 (e : Evidence) (cs : List Claim) :
    review check_89b2e074d9b3_10 e cs = .matchesText ↔ applies check_89b2e074d9b3_10 e cs :=
  matches_iff check_89b2e074d9b3_10 e cs
example : tests check_89b2e074d9b3_10 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《石家庄市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b1d425c32
原文节选
第六条（节选）　鼓励城市排水的科学研究，引进和推广应用先进技术，采用新工艺、新材料，提高城市排水的现代化水平。
政策表述与事项
-/
def check_8af34adee6d2_6 : Rule := ⟨"", [.encourage], .none, "城市排水的科学研究，引进和推广应用先进技术，采用新工艺、新材料，提高城市排水的现代化水平"⟩
theorem rule_8af34adee6d2_6 (e : Evidence) (cs : List Claim) :
    review check_8af34adee6d2_6 e cs = .matchesText ↔ applies check_8af34adee6d2_6 e cs :=
  matches_iff check_8af34adee6d2_6 e cs
example : tests check_8af34adee6d2_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《石家庄市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c26852e5111e6
原文节选
第四十七条（节选）　鼓励使用挥发性有机物含量低的原材料和产品，减少挥发性有机物排放。
政策表述与事项
-/
def check_685506ab50f3_47 : Rule := ⟨"", [.encourage], .none, "使用挥发性有机物含量低的原材料和产品，减少挥发性有机物排放"⟩
theorem rule_685506ab50f3_47 (e : Evidence) (cs : List Claim) :
    review check_685506ab50f3_47 e cs = .matchesText ↔ applies check_685506ab50f3_47 e cs :=
  matches_iff check_685506ab50f3_47 e cs
example : tests check_685506ab50f3_47 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《石家庄市市花管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019ff8cdb7661211
原文节选
第七条（节选）　鼓励在社区、学校、医院、机关单位等区域，因地制宜种植市花。
政策表述与事项
-/
def check_c1e68a807069_7 : Rule := ⟨"", [.encourage], .none, "在社区、学校、医院、机关单位等区域，因地制宜种植市花"⟩
theorem rule_c1e68a807069_7 (e : Evidence) (cs : List Claim) :
    review check_c1e68a807069_7 e cs = .matchesText ↔ applies check_c1e68a807069_7 e cs :=
  matches_iff check_c1e68a807069_7 e cs
example : tests check_c1e68a807069_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《石家庄市正定古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda802a9261c5
原文节选
第七条（节选）　鼓励公民、法人和其他组织，以捐赠、资助、投资、设立公益性基金、开展志愿服务、提出意见建议等方式，参与正定古城保护工作。
政策表述与事项
-/
def check_705e708effef_7 : Rule := ⟨"", [.encourage], .none, "公民、法人和其他组织，以捐赠、资助、投资、设立公益性基金、开展志愿服务、提出意见建议等方式，参与正定古城保护工作"⟩
theorem rule_705e708effef_7 (e : Evidence) (cs : List Claim) :
    review check_705e708effef_7 e cs = .matchesText ↔ applies check_705e708effef_7 e cs :=
  matches_iff check_705e708effef_7 e cs
example : tests check_705e708effef_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《石家庄市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a107c9172140
原文节选
第十条（节选）　引导和支持企业、高等学校、科研机构等加强自主创新，在申请专利前对其价值、市场前景等进行评估，提升专利创造质量。
政策表述与事项
-/
def check_5e48f562cb68_10 : Rule := ⟨"", [.guide, .support], .none, "企业、高等学校、科研机构等加强自主创新，在申请专利前对其价值、市场前景等进行评估，提升专利创造质量"⟩
theorem rule_5e48f562cb68_10 (e : Evidence) (cs : List Claim) :
    review check_5e48f562cb68_10 e cs = .matchesText ↔ applies check_5e48f562cb68_10 e cs :=
  matches_iff check_5e48f562cb68_10 e cs
example : tests check_5e48f562cb68_10 =
    [.notStated, .matchesText, .matchesText, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《石家庄市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d906771c94abf
原文节选
第十八条（节选）　鼓励星级绿色建筑在施工图设计文件完成后进行绿色建筑预评价，在竣工验收备案后申报绿色建筑标识。
政策表述与事项
-/
def check_28825b784aff_18 : Rule := ⟨"", [.encourage], .none, "星级绿色建筑在施工图设计文件完成后进行绿色建筑预评价，在竣工验收备案后申报绿色建筑标识"⟩
theorem rule_28825b784aff_18 (e : Evidence) (cs : List Claim) :
    review check_28825b784aff_18 e cs = .matchesText ↔ applies check_28825b784aff_18 e cs :=
  matches_iff check_28825b784aff_18 e cs
example : tests check_28825b784aff_18 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《石家庄市绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d906771c94abf
原文节选
第三十条（节选）　本市支持建设单位利用绿色信贷、绿色保险、绿色债券等绿色金融产品，建设星级绿色建筑、装配式建筑、超低能耗建筑、被动式超低能耗建筑、近零能耗建筑、零碳建筑、可再生能源应用、既有建筑节能和绿色改造项目。
政策表述与事项
-/
def check_28825b784aff_30 : Rule := ⟨"本市", [.support], .none, "建设单位利用绿色信贷、绿色保险、绿色债券等绿色金融产品，建设星级绿色建筑、装配式建筑、超低能耗建筑、被动式超低能耗建筑、近零能耗建筑、零碳建筑、可再生能源应用、既有建筑节能和绿色改造项目"⟩
theorem rule_28825b784aff_30 (e : Evidence) (cs : List Claim) :
    review check_28825b784aff_30 e cs = .matchesText ↔ applies check_28825b784aff_30 e cs :=
  matches_iff check_28825b784aff_30 e cs
example : tests check_28825b784aff_30 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《石家庄市西柏坡红色旅游区保护与管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179071bd2de5cf0
原文节选
第十五条（节选）　倡导各类媒体加强西柏坡红色旅游资源保护的公益宣传，增强全社会的西柏坡红色旅游资源保护意识。
政策表述与事项
-/
def check_529e4f948d9e_15 : Rule := ⟨"", [.advocate], .none, "各类媒体加强西柏坡红色旅游资源保护的公益宣传，增强全社会的西柏坡红色旅游资源保护意识"⟩
theorem rule_529e4f948d9e_15 (e : Evidence) (cs : List Claim) :
    review check_529e4f948d9e_15 e cs = .matchesText ↔ applies check_529e4f948d9e_15 e cs :=
  matches_iff check_529e4f948d9e_15 e cs
example : tests check_529e4f948d9e_15 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《石家庄市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b02394cdb1185
原文节选
第七条（节选）　鼓励和支持新技术、新能源、新装备在本市轨道交通中的推广应用，提高轨道交通信息化、智能化水平，推动轨道交通绿色低碳发展，提升运营效率、服务水平和突发事件应对能力。
政策表述与事项
-/
def check_a4c2352d23d0_7 : Rule := ⟨"", [.encourage, .support], .none, "新技术、新能源、新装备在本市轨道交通中的推广应用，提高轨道交通信息化、智能化水平，推动轨道交通绿色低碳发展，提升运营效率、服务水平和突发事件应对能力"⟩
theorem rule_a4c2352d23d0_7 (e : Evidence) (cs : List Claim) :
    review check_a4c2352d23d0_7 e cs = .matchesText ↔ applies check_a4c2352d23d0_7 e cs :=
  matches_iff check_a4c2352d23d0_7 e cs
example : tests check_a4c2352d23d0_7 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

import LocalLaw.Criteria

/- 核对范围限于文中标出的适用句或编号清单。原文按版本定位，尚未逐条人工复核。
地域按省级地区和市州的规范全称输入，省级立法不限定下属城市。地域指法条要求的联系地点。
事项由外部按完整描述核定，other 仅表示转引条款所说的其他规定是否存在。
清单依次输入第（一）项到最后一项。义务项输入是否履行，禁止项输入行为是否发生，情形项输入是否成立。
适用主体、各项例外、多个行为之间的关系及法律后果另核。条件不适用填 exempt，尚未核实填 unknown。
clear 只表示在适用项中未找到确定的未履行项、禁止行为或触发情形，且没有未知项。
-/

namespace LocalLaw.Supplement
open LocalLaw.Criteria

/- 《枣庄市中小学校幼儿园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b35685d6130af
原文
第二条　本市行政区域内普通中小学校、中等职业学校、特殊教育学校、幼儿园（以下统称学校）的周边环境管理，适用本条例。
本条例所称学校周边环境是指学校周边与学校教育以及学生、教职工人身安全和身心健康密切相关的自然因素和社会因素的总和。
地域和事项 · 「本市行政区域内普通中小学校、中等职业学校、特殊教育学校、幼儿园（以下统称学校）的周边环境管理，适用本条例。」
-/
def domain_97450335b7fc_2 : Domain := ⟨"山东省", "枣庄市", "普通中小学校、中等职业学校、特殊教育学校、幼儿园（以下统称学校）的周边环境管理", false⟩
def check_97450335b7fc_2 := route domain_97450335b7fc_2
theorem rule_97450335b7fc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_97450335b7fc_2 p c fact other = .included ↔ territory domain_97450335b7fc_2 p c ∧
    fact domain_97450335b7fc_2.subject = .yes ∧ (domain_97450335b7fc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_97450335b7fc_2 p c fact other
example : check_97450335b7fc_2 "山东省" "枣庄市" (fun _ => .yes) .no = .included := by decide
example : check_97450335b7fc_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_97450335b7fc_2 "山东省" "枣庄市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《枣庄市中小学校幼儿园周边环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b35685d6130af
原文
第二十四条　在学校周边一定范围内进行规划建设活动，应当遵守下列规定：
（一）毗邻现有教育设施或者教育用地新建、改建、扩建建筑物、构筑物和其他设施的，应当符合国家规定的间距、消防、安全和环保等要求，不得影响教育设施规划建设的实施，不得妨碍教育设施的通风、采光和日照；
（二）学校围墙或者边界任意一点向外直线延伸二百米范围内，不得新建车站、集贸市场等嘈杂场所，不得新建发电站、变电站；
（三）学校围墙或者边界任意一点向外直线延伸一千米范围内，不得新建传染病医院、殡仪馆、污水处理厂、垃圾填埋场；
（四）不得进行其他可能影响学校教育教学秩序和安全的规划建设活动。
分项义务 · 「在学校周边一定范围内进行规划建设活动，应当遵守下列规定：」
-/
def check_97450335b7fc_24 := review .obligation 4
theorem rule_97450335b7fc_24 (xs : List Item) :
    check_97450335b7fc_24 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_97450335b7fc_24 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_97450335b7fc_24 (List.replicate 4 .yes) = .clear := by decide
example : check_97450335b7fc_24 (List.replicate 4 .unknown) = .pending := by decide
example : check_97450335b7fc_24 (List.replicate 3 .no) = .wrongCount := by decide

/- 《枣庄市企业技术改造促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a100d91f024f6
原文
第二条　本条例适用于本市行政区域内企业技术改造的推进、实施、服务和保障等相关活动。
本条例所称企业技术改造，是指企业采用新技术、新工艺、新设备、新材料、新模式，对现有设施设备、技术工艺、管理服务等进行改造提升，淘汰落后产能，实现内涵式发展的活动。
地域和事项 · 「本条例适用于本市行政区域内企业技术改造的推进、实施、服务和保障等相关活动。」
-/
def domain_0d83127593f6_2 : Domain := ⟨"山东省", "枣庄市", "企业技术改造的推进、实施、服务和保障等相关活动", false⟩
def check_0d83127593f6_2 := route domain_0d83127593f6_2
theorem rule_0d83127593f6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0d83127593f6_2 p c fact other = .included ↔ territory domain_0d83127593f6_2 p c ∧
    fact domain_0d83127593f6_2.subject = .yes ∧ (domain_0d83127593f6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0d83127593f6_2 p c fact other
example : check_0d83127593f6_2 "山东省" "枣庄市" (fun _ => .yes) .no = .included := by decide
example : check_0d83127593f6_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0d83127593f6_2 "山东省" "枣庄市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《枣庄市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196482258451906
原文
第二条　本市行政区域内与优化营商环境相关的活动，适用本条例。
地域和事项 · 「本市行政区域内与优化营商环境相关的活动，适用本条例。」
-/
def domain_41a42e14d482_2 : Domain := ⟨"山东省", "枣庄市", "与优化营商环境相关的活动", false⟩
def check_41a42e14d482_2 := route domain_41a42e14d482_2
theorem rule_41a42e14d482_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_41a42e14d482_2 p c fact other = .included ↔ territory domain_41a42e14d482_2 p c ∧
    fact domain_41a42e14d482_2.subject = .yes ∧ (domain_41a42e14d482_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_41a42e14d482_2 p c fact other
example : check_41a42e14d482_2 "山东省" "枣庄市" (fun _ => .yes) .no = .included := by decide
example : check_41a42e14d482_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_41a42e14d482_2 "山东省" "枣庄市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《枣庄市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7b7890560e9
原文
第二条　本市行政区域内传统村落的保护利用及其相关活动，适用本条例。
本条例所称的传统村落，是指形成较早，拥有较为丰富的物质形态和非物质文化遗产，具备较高的历史、文化、科学、艺术、社会、经济等价值，具有传统风貌或者地域文化特色，列入中国传统村落名录、山东传统村落名录、枣庄传统村落名录的村落。
传统村落保护范围内涉及文物、历史建筑、非物质文化遗产和历史文化名村保护的，依照相关法律、法规的规定执行。
地域和事项 · 「本市行政区域内传统村落的保护利用及其相关活动，适用本条例。」
-/
def domain_0d3a89d2005b_2 : Domain := ⟨"山东省", "枣庄市", "传统村落的保护利用及其相关活动", false⟩
def check_0d3a89d2005b_2 := route domain_0d3a89d2005b_2
theorem rule_0d3a89d2005b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0d3a89d2005b_2 p c fact other = .included ↔ territory domain_0d3a89d2005b_2 p c ∧
    fact domain_0d3a89d2005b_2.subject = .yes ∧ (domain_0d3a89d2005b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0d3a89d2005b_2 p c fact other
example : check_0d3a89d2005b_2 "山东省" "枣庄市" (fun _ => .yes) .no = .included := by decide
example : check_0d3a89d2005b_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0d3a89d2005b_2 "山东省" "枣庄市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《枣庄市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f7b7890560e9
原文
第六条　传统村落所在地镇人民政府、街道办事处应当履行下列职责：
（一）搜集整理传统村落申报材料；
（二）组织编制和实施传统村落保护利用规划或者方案；
（三）维护传统风貌，保护与之相关的空间场所、物质载体；
（四）挖掘优秀传统民风民俗，培育文明乡风、淳朴民风；
（五）完善传统村落基础设施和公共服务设施，改善人居环境；
（六）落实安全防护责任；
（七）指导村民委员会做好传统村落保护和利用工作；
（八）法律、法规规定的其他职责。
分项义务 · 「传统村落所在地镇人民政府、街道办事处应当履行下列职责：」
-/
def check_0d3a89d2005b_6 := review .obligation 8
theorem rule_0d3a89d2005b_6 (xs : List Item) :
    check_0d3a89d2005b_6 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_0d3a89d2005b_6 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_0d3a89d2005b_6 (List.replicate 8 .yes) = .clear := by decide
example : check_0d3a89d2005b_6 (List.replicate 8 .unknown) = .pending := by decide
example : check_0d3a89d2005b_6 (List.replicate 7 .no) = .wrongCount := by decide

/- 《枣庄市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018df94d72114d69
原文
第十五条　设置道路停车泊位，应当遵循下列要求：
（一）保障道路交通有序畅通；
（二）不影响行人、车辆的安全通行；
（三）合理确定停车泊位数量，集约利用道路资源；
（四）按照国家标准施划停车泊位标志和标线；
（五）法律、法规规定的其他要求。
分项义务 · 「设置道路停车泊位，应当遵循下列要求：」
-/
def check_69a74300a38c_15 := review .obligation 5
theorem rule_69a74300a38c_15 (xs : List Item) :
    check_69a74300a38c_15 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_69a74300a38c_15 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_69a74300a38c_15 (List.replicate 5 .yes) = .clear := by decide
example : check_69a74300a38c_15 (List.replicate 5 .unknown) = .pending := by decide
example : check_69a74300a38c_15 (List.replicate 4 .no) = .wrongCount := by decide

/- 《枣庄市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b82279304ba6
原文
第二条　本市行政区域内农村公路的规划、建设、管理、养护、运营及其相关活动，适用本条例。
本条例所称农村公路，是指纳入农村公路规划并按照国家和省技术标准修建的县道、乡道、村道及其附属设施。
地域和事项 · 「本市行政区域内农村公路的规划、建设、管理、养护、运营及其相关活动，适用本条例。」
-/
def domain_896bd4a8338d_2 : Domain := ⟨"山东省", "枣庄市", "农村公路的规划、建设、管理、养护、运营及其相关活动", false⟩
def check_896bd4a8338d_2 := route domain_896bd4a8338d_2
theorem rule_896bd4a8338d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_896bd4a8338d_2 p c fact other = .included ↔ territory domain_896bd4a8338d_2 p c ∧
    fact domain_896bd4a8338d_2.subject = .yes ∧ (domain_896bd4a8338d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_896bd4a8338d_2 p c fact other
example : check_896bd4a8338d_2 "山东省" "枣庄市" (fun _ => .yes) .no = .included := by decide
example : check_896bd4a8338d_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_896bd4a8338d_2 "山东省" "枣庄市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《枣庄市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016979f734a062ed
原文
第二条　本市行政区域内古树名木以及古树后续资源（以下统称古树名木）的保护管理，适用本条例。
本条例所称古树，是指树龄在100年以上的树木。
本条例所称名木，是指珍贵、稀有或者具有重要历史、文化、科学研究价值和纪念意义的树木。
本条例所称古树后续资源，是指城市建成区内树龄在80年以上不满100年的树木以及峄城古石榴国家森林公园、薛城区沙沟镇古石榴群内地径超过20厘米的石榴树。
地域和事项 · 「本市行政区域内古树名木以及古树后续资源（以下统称古树名木）的保护管理，适用本条例。」
-/
def domain_2063620f0223_2 : Domain := ⟨"山东省", "枣庄市", "古树名木以及古树后续资源（以下统称古树名木）的保护管理", false⟩
def check_2063620f0223_2 := route domain_2063620f0223_2
theorem rule_2063620f0223_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2063620f0223_2 p c fact other = .included ↔ territory domain_2063620f0223_2 p c ∧
    fact domain_2063620f0223_2.subject = .yes ∧ (domain_2063620f0223_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2063620f0223_2 p c fact other
example : check_2063620f0223_2 "山东省" "枣庄市" (fun _ => .yes) .no = .included := by decide
example : check_2063620f0223_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2063620f0223_2 "山东省" "枣庄市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《枣庄市地名管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f7a8bf30dc5
原文
第二条　本市行政区域内地名的命名、更名、使用、文化保护及其相关管理活动，适用本办法。
本办法所称地名包括：
（一）山、河、湖、泉等自然地理实体名称；
（二）行政区划名称；
（三）村民委员会、居民委员会所在地名称；
（四）城镇公园、城镇广场、自然保护地名称；
（五）道路名称；
（六）具有重要地理方位意义的住宅区、楼宇名称；
（七）具有重要地理方位意义的交通运输、水利、电力、通信、气象等专业设施名称；
（八）具有重要地理方位意义的其他地理实体名称。
地域和事项 · 「本市行政区域内地名的命名、更名、使用、文化保护及其相关管理活动，适用本办法。」
-/
def domain_5d1fd4a28513_2 : Domain := ⟨"山东省", "枣庄市", "地名的命名、更名、使用、文化保护及其相关管理活动", false⟩
def check_5d1fd4a28513_2 := route domain_5d1fd4a28513_2
theorem rule_5d1fd4a28513_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5d1fd4a28513_2 p c fact other = .included ↔ territory domain_5d1fd4a28513_2 p c ∧
    fact domain_5d1fd4a28513_2.subject = .yes ∧ (domain_5d1fd4a28513_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5d1fd4a28513_2 p c fact other
example : check_5d1fd4a28513_2 "山东省" "枣庄市" (fun _ => .yes) .no = .included := by decide
example : check_5d1fd4a28513_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5d1fd4a28513_2 "山东省" "枣庄市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《枣庄市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02377df0776c2
原文
第二条　本市行政区域内大运河文化遗产的保护、传承、利用和管理等活动，适用本条例。
本条例所称大运河文化遗产，分为物质文化遗产和非物质文化遗产，包括：
（一）列入世界文化遗产名录的大运河中河台儿庄段（台儿庄月河）；
（二）与大运河相关联的水工遗存，各类伴生历史遗存，历史文化名镇名村、历史文化街区、传统村落、历史建筑等；
（三）与大运河相关联的非物质文化遗产；
（四）列入大运河文化遗产保护名录的其他文化遗产。
地域和事项 · 「本市行政区域内大运河文化遗产的保护、传承、利用和管理等活动，适用本条例。」
-/
def domain_fbddfb168f8a_2 : Domain := ⟨"山东省", "枣庄市", "大运河文化遗产的保护、传承、利用和管理等活动", false⟩
def check_fbddfb168f8a_2 := route domain_fbddfb168f8a_2
theorem rule_fbddfb168f8a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fbddfb168f8a_2 p c fact other = .included ↔ territory domain_fbddfb168f8a_2 p c ∧
    fact domain_fbddfb168f8a_2.subject = .yes ∧ (domain_fbddfb168f8a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fbddfb168f8a_2 p c fact other
example : check_fbddfb168f8a_2 "山东省" "枣庄市" (fun _ => .yes) .no = .included := by decide
example : check_fbddfb168f8a_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fbddfb168f8a_2 "山东省" "枣庄市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《枣庄市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02381df2160f6
原文
第二条　本条例适用于本市行政区域内的文明行为促进工作。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进工作。」
-/
def domain_47f0f1481999_2 : Domain := ⟨"山东省", "枣庄市", "的文明行为促进工作", false⟩
def check_47f0f1481999_2 := route domain_47f0f1481999_2
theorem rule_47f0f1481999_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_47f0f1481999_2 p c fact other = .included ↔ territory domain_47f0f1481999_2 p c ∧
    fact domain_47f0f1481999_2.subject = .yes ∧ (domain_47f0f1481999_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_47f0f1481999_2 p c fact other
example : check_47f0f1481999_2 "山东省" "枣庄市" (fun _ => .yes) .no = .included := by decide
example : check_47f0f1481999_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_47f0f1481999_2 "山东省" "枣庄市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《枣庄市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863537f2dc26b4
原文
第八条　在禁止燃放烟花爆竹的区域、场所和时段外，燃放烟花爆竹不得有下列行为：
（一）向人群、车辆、建筑物（构筑物）、地下管网、公共绿地抛掷；
（二）在建筑物（构筑物）内、屋顶、阳台、窗口燃放或者向外抛掷；
（三）妨碍行人、车辆安全通行；
（四）采取其他危害公共安全和人身、财产安全的方式燃放。
燃放烟花爆竹后应当及时清理燃放残留物，并消除安全隐患。
分项禁止 · 「在禁止燃放烟花爆竹的区域、场所和时段外，燃放烟花爆竹不得有下列行为：」
-/
def check_760de2ef270d_8 := review .prohibition 4
theorem rule_760de2ef270d_8 (xs : List Item) :
    check_760de2ef270d_8 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_760de2ef270d_8 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_760de2ef270d_8 (List.replicate 4 .no) = .clear := by decide
example : check_760de2ef270d_8 (List.replicate 4 .unknown) = .pending := by decide
example : check_760de2ef270d_8 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《枣庄市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26a3b1b6c01
原文
第十七条　管道燃气经营企业应当遵守下列规定：
（一）在特许经营协议规定的范围内经营；
（二）不得拒绝向市政燃气管网覆盖范围内符合用气条件的单位或者个人供气；
（三）依法承担其职责范围内的燃气设施运行、维护、抢修和更新改造的责任；
（四）保障燃气计量装置经检定合格并处于有效期内；
（五）接受相关部门对经营成本、产品和服务质量的监督检查；
（六）法律、法规的其他规定。
分项义务 · 「管道燃气经营企业应当遵守下列规定：」
-/
def check_82a418a2be96_17 := review .obligation 6
theorem rule_82a418a2be96_17 (xs : List Item) :
    check_82a418a2be96_17 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_82a418a2be96_17 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_82a418a2be96_17 (List.replicate 6 .yes) = .clear := by decide
example : check_82a418a2be96_17 (List.replicate 6 .unknown) = .pending := by decide
example : check_82a418a2be96_17 (List.replicate 5 .no) = .wrongCount := by decide

/- 《枣庄市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26a3b1b6c01
原文
第十八条　推动瓶装燃气市场规范化、规模化发展。
瓶装燃气经营企业应当遵守下列规定：
（一）实行实名制销售，建立健全用户服务信息，每半年向所在地住房城乡建设部门报送用户管理等信息；
（二）不得为未登记、非法制造、非法改装以及报废的气瓶和超期限未检验或者检验不合格、不符合安全技术规范、无清晰信息标志的气瓶充装燃气，不得擅自为非自有气瓶充装燃气；
（三）不得向餐饮场所供应气液两相瓶装燃气；
（四）不得销售未经许可的充装单位充装的瓶装燃气或者销售充装单位擅自为非自有气瓶充装的瓶装燃气；
（五）法律、法规的其他规定。
分项义务 · 「瓶装燃气经营企业应当遵守下列规定：」
-/
def check_82a418a2be96_18 := review .obligation 5
theorem rule_82a418a2be96_18 (xs : List Item) :
    check_82a418a2be96_18 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_82a418a2be96_18 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_82a418a2be96_18 (List.replicate 5 .yes) = .clear := by decide
example : check_82a418a2be96_18 (List.replicate 5 .unknown) = .pending := by decide
example : check_82a418a2be96_18 (List.replicate 4 .no) = .wrongCount := by decide

/- 《枣庄市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26a3b1b6c01
原文
第二十条　车用燃气经营企业应当遵守下列规定：
（一）在加气场所的明显位置张贴安全须知；
（二）按照规定存放槽车或者储气瓶组等储气设施，在规定场地内对车用气瓶加气，并在加气前对气瓶状况和装置进行检查；
（三）不得充装无气瓶使用登记证或者与使用登记信息不一致的车用气瓶；
（四）不得在燃气泄漏、燃气压力异常、发生火灾、雷暴天气等危险情况下加气或者卸气；
（五）法律、法规的其他规定。
分项义务 · 「车用燃气经营企业应当遵守下列规定：」
-/
def check_82a418a2be96_20 := review .obligation 5
theorem rule_82a418a2be96_20 (xs : List Item) :
    check_82a418a2be96_20 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_82a418a2be96_20 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_82a418a2be96_20 (List.replicate 5 .yes) = .clear := by decide
example : check_82a418a2be96_20 (List.replicate 5 .unknown) = .pending := by decide
example : check_82a418a2be96_20 (List.replicate 4 .no) = .wrongCount := by decide

/- 《枣庄市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26a3b1b6c01
原文
第二十六条　燃气用户以及相关单位和个人不得实施下列行为：
（一）盗用燃气、损坏燃气设施；
（二）擅自操作公用燃气阀门；
（三）将燃气管道作为负重支架或者接地引线；
（四）从事危害室内燃气设施安全的装饰、装修活动；
（五）安装、使用不符合气源要求或者明令淘汰的燃气燃烧器具；
（六）使用超期限未检验、检验不合格或者报废的气瓶；
（七）擅自拆卸、安装、改装燃气计量装置和燃气设施；
（八）在不具备安全条件的场所使用、储存燃气；
（九）改变燃气用途或者转供燃气；
（十）加热、挤压、摔、砸气瓶或者倒卧使用气瓶；
（十一）倾倒气瓶残液、用气瓶相互倒灌燃气；
（十二）擅自改换气瓶检验标志和漆色；
（十三）法律、法规禁止的其他行为。
分项禁止 · 「燃气用户以及相关单位和个人不得实施下列行为：」
-/
def check_82a418a2be96_26 := review .prohibition 13
theorem rule_82a418a2be96_26 (xs : List Item) :
    check_82a418a2be96_26 xs = .prohibited ↔ xs.length = 13 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 13 xs
example : check_82a418a2be96_26 (.yes :: List.replicate 12 .unknown) = .prohibited := by decide
example : check_82a418a2be96_26 (List.replicate 13 .no) = .clear := by decide
example : check_82a418a2be96_26 (List.replicate 13 .unknown) = .pending := by decide
example : check_82a418a2be96_26 (List.replicate 12 .yes) = .wrongCount := by decide

/- 《枣庄市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26a3b1b6c01
原文
第二十七条　燃气用户使用燃气从事餐饮行业的，除应当遵守本条例第二十六条规定外，还应当遵守下列规定：
（一）不得使用气液两相瓶装燃气，不得违规使用瓶组供气；
（二）室内餐饮场所应当安装燃气泄漏报警装置；使用管道燃气的，应当安装燃气泄漏报警切断装置。
鼓励餐饮场所使用管道燃气。
分项义务 · 「燃气用户使用燃气从事餐饮行业的，除应当遵守本条例第二十六条规定外，还应当遵守下列规定：」
-/
def check_82a418a2be96_27 := review .obligation 2
theorem rule_82a418a2be96_27 (xs : List Item) :
    check_82a418a2be96_27 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_82a418a2be96_27 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_82a418a2be96_27 (List.replicate 2 .yes) = .clear := by decide
example : check_82a418a2be96_27 (List.replicate 2 .unknown) = .pending := by decide
example : check_82a418a2be96_27 (List.replicate 1 .no) = .wrongCount := by decide

/- 《枣庄市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c620aea5363
原文
第二条　本市行政区域内电梯的生产（包括制造、安装、改造、修理）、经营、选型、使用、维护保养、检验、检测、监督管理和应急处置等活动，适用本条例。
本条例所称电梯，包括载人（货）电梯、自动扶梯和自动人行道等，具体范围按照国务院批准的特种设备目录确定。
个人或者单一家庭自用电梯改作公共使用的，适用本条例。
地域和事项 · 「本市行政区域内电梯的生产（包括制造、安装、改造、修理）、经营、选型、使用、维护保养、检验、检测、监督管理和应急处置等活动，适用本条例。」
-/
def domain_89b9dfa76827_2 : Domain := ⟨"山东省", "枣庄市", "电梯的生产（包括制造、安装、改造、修理）、经营、选型、使用、维护保养、检验、检测、监督管理和应急处置等活动", false⟩
def check_89b9dfa76827_2 := route domain_89b9dfa76827_2
theorem rule_89b9dfa76827_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_89b9dfa76827_2 p c fact other = .included ↔ territory domain_89b9dfa76827_2 p c ∧
    fact domain_89b9dfa76827_2.subject = .yes ∧ (domain_89b9dfa76827_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_89b9dfa76827_2 p c fact other
example : check_89b9dfa76827_2 "山东省" "枣庄市" (fun _ => .yes) .no = .included := by decide
example : check_89b9dfa76827_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_89b9dfa76827_2 "山东省" "枣庄市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《枣庄市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c620aea5363
原文
第二十六条　乘客乘用电梯时，应当遵守电梯安全注意事项的要求，不得实施下列行为：
（一）乘用明示停止使用的电梯，或者明示正在施工的电梯；
（二）长时间阻挡电梯关门，或者采用非正常手段开启电梯层门、轿厢门；
（三）在电梯内蹦跳、打闹，或者在运行的自动扶梯、自动人行道上逆行、攀爬扶手装置；
（四）将摩托车、电动自行车等驶入轿厢；
（五）在轿厢内吸烟；
（六）携带易燃易爆物品、危险化学品以及其他可能影响电梯安全运行的物品；
（七）恶意破坏电梯，拆除、毁坏电梯的零部件、附属设施或者标志、标识；
（八）其他影响电梯安全运行的行为。
监护人应当履行对被监护人安全乘用电梯的监护义务。
分项禁止 · 「乘客乘用电梯时，应当遵守电梯安全注意事项的要求，不得实施下列行为：」
-/
def check_89b9dfa76827_26 := review .prohibition 8
theorem rule_89b9dfa76827_26 (xs : List Item) :
    check_89b9dfa76827_26 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_89b9dfa76827_26 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_89b9dfa76827_26 (List.replicate 8 .no) = .clear := by decide
example : check_89b9dfa76827_26 (List.replicate 8 .unknown) = .pending := by decide
example : check_89b9dfa76827_26 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《枣庄市石榴产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192c26ea6846c4a
原文
第二条　本条例适用于本市行政区域内石榴的种质资源保护、种植、加工营销、品牌培育、质量监督管理、产业融合和服务保障等相关活动。
地域和事项 · 「本条例适用于本市行政区域内石榴的种质资源保护、种植、加工营销、品牌培育、质量监督管理、产业融合和服务保障等相关活动。」
-/
def domain_48e95e2d42da_2 : Domain := ⟨"山东省", "枣庄市", "石榴的种质资源保护、种植、加工营销、品牌培育、质量监督管理、产业融合和服务保障等相关活动", false⟩
def check_48e95e2d42da_2 := route domain_48e95e2d42da_2
theorem rule_48e95e2d42da_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_48e95e2d42da_2 p c fact other = .included ↔ territory domain_48e95e2d42da_2 p c ∧
    fact domain_48e95e2d42da_2.subject = .yes ∧ (domain_48e95e2d42da_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_48e95e2d42da_2 p c fact other
example : check_48e95e2d42da_2 "山东省" "枣庄市" (fun _ => .yes) .no = .included := by decide
example : check_48e95e2d42da_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_48e95e2d42da_2 "山东省" "枣庄市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《枣庄市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186353b43b12270
原文
第二条　本市行政区域内网格化服务管理以及相关活动，适用本条例。
地域和事项 · 「本市行政区域内网格化服务管理以及相关活动，适用本条例。」
-/
def domain_6cfade724379_2 : Domain := ⟨"山东省", "枣庄市", "网格化服务管理以及相关活动", false⟩
def check_6cfade724379_2 := route domain_6cfade724379_2
theorem rule_6cfade724379_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6cfade724379_2 p c fact other = .included ↔ territory domain_6cfade724379_2 p c ∧
    fact domain_6cfade724379_2.subject = .yes ∧ (domain_6cfade724379_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6cfade724379_2 p c fact other
example : check_6cfade724379_2 "山东省" "枣庄市" (fun _ => .yes) .no = .included := by decide
example : check_6cfade724379_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6cfade724379_2 "山东省" "枣庄市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《枣庄市锂电产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fcabbc7e2786
原文
第二条　在本市行政区域内从事锂电产业发展促进的相关活动，适用本条例。
本条例所称锂电产业，是指锂电池研发、设计、生产、检验检测、销售、终端应用、回收利用以及锂电池原材料、配套部件生产等相关产业。
地域和事项 · 「在本市行政区域内从事锂电产业发展促进的相关活动，适用本条例。」
-/
def domain_b0b9e1d36b95_2 : Domain := ⟨"山东省", "枣庄市", "从事锂电产业发展促进的相关活动", false⟩
def check_b0b9e1d36b95_2 := route domain_b0b9e1d36b95_2
theorem rule_b0b9e1d36b95_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b0b9e1d36b95_2 p c fact other = .included ↔ territory domain_b0b9e1d36b95_2 p c ∧
    fact domain_b0b9e1d36b95_2.subject = .yes ∧ (domain_b0b9e1d36b95_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b0b9e1d36b95_2 p c fact other
example : check_b0b9e1d36b95_2 "山东省" "枣庄市" (fun _ => .yes) .no = .included := by decide
example : check_b0b9e1d36b95_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b0b9e1d36b95_2 "山东省" "枣庄市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《枣庄市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe70be6129a
原文
第二十六条　环境保护部门应当履行下列职责：
（一）对饮用水水源保护区以及相关流域、区域内影响饮用水水源水质的污染物排放行为进行监督检查；
（二）对饮用水水源水质每月至少进行一次监测，公开水质信息，接受社会监督；对饮用水水源环境状况每年进行一次评估；
（三）法律法规规定的其他监督管理职责。
分项义务 · 「环境保护部门应当履行下列职责：」
-/
def check_c4070f56d359_26 := review .obligation 3
theorem rule_c4070f56d359_26 (xs : List Item) :
    check_c4070f56d359_26 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_c4070f56d359_26 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_c4070f56d359_26 (List.replicate 3 .yes) = .clear := by decide
example : check_c4070f56d359_26 (List.replicate 3 .unknown) = .pending := by decide
example : check_c4070f56d359_26 (List.replicate 2 .no) = .wrongCount := by decide

/- 《枣庄市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe70be6129a
原文
第二十七条　水利渔业部门应当履行下列职责：
（一）合理配置水资源，协调做好饮用水水源宏观调控工作；
（二）做好水土保持和涵养水源工作，制定地下饮用水水源取水用水总量控制指标和限制开采、禁止开采的水位控制指标；负责渔业生产水域污染监督管理，负责农村饮水工程的行业管理和业务指导；
（三）法律法规规定的其他监督管理职责。
分项义务 · 「水利渔业部门应当履行下列职责：」
-/
def check_c4070f56d359_27 := review .obligation 3
theorem rule_c4070f56d359_27 (xs : List Item) :
    check_c4070f56d359_27 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_c4070f56d359_27 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_c4070f56d359_27 (List.replicate 3 .yes) = .clear := by decide
example : check_c4070f56d359_27 (List.replicate 3 .unknown) = .pending := by decide
example : check_c4070f56d359_27 (List.replicate 2 .no) = .wrongCount := by decide

end LocalLaw.Supplement

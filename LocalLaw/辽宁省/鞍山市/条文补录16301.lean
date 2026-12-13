import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文节选
第六十三条（节选）　各级机关和有关部门、单位工作人员违反本条例规定，由有关部门视情节轻重按照下列方式予以责任追究：（一）情节较轻的，给予责令限期整改、责令书面检查、公开道歉、通报批评、诫勉谈话处理；（二）情节较重的，给予停职检查、调整职务、责令辞职、降职、免职等组织调整或者组织处理；
按引导语核对前两项的归属
-/
def check_0935029951d5_63 : Rule :=
  ⟨"各级机关和有关部门、单位工作人员违反本条例规定，由有关部门视情节轻重按照下列方式予以责任追究", .member, "情节较轻的，给予责令限期整改、责令书面检查、公开道歉、通报批评、诫勉谈话处理", "情节较重的，给予停职检查、调整职务、责令辞职、降职、免职等组织调整或者组织处理"⟩
theorem rule_0935029951d5_63 (e : Evidence) (i : Position) :
    review check_0935029951d5_63 e i = .listed ↔
    e.applies check_0935029951d5_63 i (words check_0935029951d5_63 i) = .yes ∧
    e.fact check_0935029951d5_63 i (words check_0935029951d5_63 i) = .yes :=
  positive_iff check_0935029951d5_63 e i
example : tests check_0935029951d5_63 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文节选
第七条（节选）　本市城乡规划组织编制机关应当依法按层级组织编制下列城乡规划，并形成完整的体系：（一）城市总体规划、镇总体规划、乡规划、村庄规划；（二）分区规划、跨行政区域规划；
按引导语核对前两项的归属
-/
def check_57c46b0142f8_7 : Rule :=
  ⟨"本市城乡规划组织编制机关应当依法按层级组织编制下列城乡规划，并形成完整的体系", .member, "城市总体规划、镇总体规划、乡规划、村庄规划", "分区规划、跨行政区域规划"⟩
theorem rule_57c46b0142f8_7 (e : Evidence) (i : Position) :
    review check_57c46b0142f8_7 e i = .listed ↔
    e.applies check_57c46b0142f8_7 i (words check_57c46b0142f8_7 i) = .yes ∧
    e.fact check_57c46b0142f8_7 i (words check_57c46b0142f8_7 i) = .yes :=
  positive_iff check_57c46b0142f8_7 e i
example : tests check_57c46b0142f8_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《鞍山市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0
原文节选
第五十九条（节选）　本条例下列用语的含义：（一）燃气，是指作为燃料使用并符合一定要求的气体燃料，包括天然气（含煤层气）、液化气、人工煤气等。（二）燃气设施，是指人工煤气生产厂、燃气储配站、门站、气化站、混气站、加气站、灌装站、供应站、调压站、市政燃气管网等的总称，包括市政燃气设施、建筑区划内业主专有部分以外的燃气设施及室内燃气设施等。
按引导语核对前两项的归属
-/
def check_8474f0cee302_59 : Rule :=
  ⟨"本条例下列用语的含义", .member, "燃气，是指作为燃料使用并符合一定要求的气体燃料，包括天然气（含煤层气）、液化气、人工煤气等", "燃气设施，是指人工煤气生产厂、燃气储配站、门站、气化站、混气站、加气站、灌装站、供应站、调压站、市政燃气管网等的总称，包括市政燃气设施、建筑区划内业主专有部分以外的燃气设施及室内燃气设施等"⟩
theorem rule_8474f0cee302_59 (e : Evidence) (i : Position) :
    review check_8474f0cee302_59 e i = .listed ↔
    e.applies check_8474f0cee302_59 i (words check_8474f0cee302_59 i) = .yes ∧
    e.fact check_8474f0cee302_59 i (words check_8474f0cee302_59 i) = .yes :=
  positive_iff check_8474f0cee302_59 e i
example : tests check_8474f0cee302_59 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《鞍山市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168833c2caf18c9
原文节选
第四十六条（节选）　本条例所称绿地包括：（一）公园绿地，是指向公众开放，以游憩为主要功能兼具生态、美化、防灾等作用的绿地。包括综合公园、社区公园、专类公园、带状公园、街旁绿地；（二）生产绿地，是指为绿化提供苗木、花草、种子的苗圃、花圃、草圃等圃地；
按引导语核对前两项的归属
-/
def check_b6151985deb4_46 : Rule :=
  ⟨"本条例所称绿地包括", .member, "公园绿地，是指向公众开放，以游憩为主要功能兼具生态、美化、防灾等作用的绿地。包括综合公园、社区公园、专类公园、带状公园、街旁绿地", "生产绿地，是指为绿化提供苗木、花草、种子的苗圃、花圃、草圃等圃地"⟩
theorem rule_b6151985deb4_46 (e : Evidence) (i : Position) :
    review check_b6151985deb4_46 e i = .listed ↔
    e.applies check_b6151985deb4_46 i (words check_b6151985deb4_46 i) = .yes ∧
    e.fact check_b6151985deb4_46 i (words check_b6151985deb4_46 i) = .yes :=
  positive_iff check_b6151985deb4_46 e i
example : tests check_b6151985deb4_46 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《鞍山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a613018114312cf417a8
原文节选
第二十四条（节选）　下列产生含挥发性有机物废气的生产和服务活动，应当使用低挥发性有机物含量的原料，在密闭空间或者设备中进行，并按照规定安装、使用污染防治设施；无法密闭的，应当采取措施减少废气排放：（一）石化、煤化工等含挥发性有机物原料的生产；（二）燃油、溶剂的储存、运输和销售；
按引导语核对前两项的归属
-/
def check_61235a447140_24 : Rule :=
  ⟨"下列产生含挥发性有机物废气的生产和服务活动，应当使用低挥发性有机物含量的原料，在密闭空间或者设备中进行，并按照规定安装、使用污染防治设施；无法密闭的，应当采取措施减少废气排放", .member, "石化、煤化工等含挥发性有机物原料的生产", "燃油、溶剂的储存、运输和销售"⟩
theorem rule_61235a447140_24 (e : Evidence) (i : Position) :
    review check_61235a447140_24 e i = .listed ↔
    e.applies check_61235a447140_24 i (words check_61235a447140_24 i) = .yes ∧
    e.fact check_61235a447140_24 i (words check_61235a447140_24 i) = .yes :=
  positive_iff check_61235a447140_24 e i
example : tests check_61235a447140_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《鞍山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172980eed381208
原文节选
第十七条（节选）　志愿者的义务:(一)遵守志愿服务组织的章程和管理规定;(二)履行志愿服务承诺，参加志愿服务组织安排的志愿服务活动，因个人原因退出志愿服务活动时，应当做好服务交接工作;
按引导语核对前两项的归属
-/
def check_984b0df7da74_17 : Rule :=
  ⟨"志愿者的义务", .member, "遵守志愿服务组织的章程和管理规定", "履行志愿服务承诺，参加志愿服务组织安排的志愿服务活动，因个人原因退出志愿服务活动时，应当做好服务交接工作"⟩
theorem rule_984b0df7da74_17 (e : Evidence) (i : Position) :
    review check_984b0df7da74_17 e i = .listed ↔
    e.applies check_984b0df7da74_17 i (words check_984b0df7da74_17 i) = .yes ∧
    e.fact check_984b0df7da74_17 i (words check_984b0df7da74_17 i) = .yes :=
  positive_iff check_984b0df7da74_17 e i
example : tests check_984b0df7da74_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《鞍山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0c2bb0fbc1759
原文节选
第二十六条（节选）　在城市规划区以及县人民政府所在地镇范围内的裸露泥地，应当由相关责任人进行绿化或者铺装：（一）单位范围内的裸露泥地，由所在单位负责；（二）居住区内的裸露泥地，由物业服务企业负责；没有物业服务企业的由其管理单位或者所在地的街道办事处负责；
按引导语核对前两项的归属
-/
def check_d40a66d9fc36_26 : Rule :=
  ⟨"在城市规划区以及县人民政府所在地镇范围内的裸露泥地，应当由相关责任人进行绿化或者铺装", .member, "单位范围内的裸露泥地，由所在单位负责", "居住区内的裸露泥地，由物业服务企业负责；没有物业服务企业的由其管理单位或者所在地的街道办事处负责"⟩
theorem rule_d40a66d9fc36_26 (e : Evidence) (i : Position) :
    review check_d40a66d9fc36_26 e i = .listed ↔
    e.applies check_d40a66d9fc36_26 i (words check_d40a66d9fc36_26 i) = .yes ∧
    e.fact check_d40a66d9fc36_26 i (words check_d40a66d9fc36_26 i) = .yes :=
  positive_iff check_d40a66d9fc36_26 e i
example : tests check_d40a66d9fc36_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《鞍山市政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bab0bdc350fe8
原文节选
第十五条（节选）　属于下列情形的，热线工作人员按照相应方式分类处理：（一）应当通过110、119、120、122等紧急服务热线处理的紧急事项，即时转至相应热线或者告知诉求人相应专线。涉及自然灾害、事故灾难、公共卫生、社会安全等事项，及时通报应急管理、消防救援、卫生健康、公安等部门，启动应急工作机制；（二）缺少必要材料的，通知诉求人在规定期限内补齐相关材料；
按引导语核对前两项的归属
-/
def check_91d11344c4e4_15 : Rule :=
  ⟨"属于下列情形的，热线工作人员按照相应方式分类处理", .member, "应当通过110、119、120、122等紧急服务热线处理的紧急事项，即时转至相应热线或者告知诉求人相应专线。涉及自然灾害、事故灾难、公共卫生、社会安全等事项，及时通报应急管理、消防救援、卫生健康、公安等部门，启动应急工作机制", "缺少必要材料的，通知诉求人在规定期限内补齐相关材料"⟩
theorem rule_91d11344c4e4_15 (e : Evidence) (i : Position) :
    review check_91d11344c4e4_15 e i = .listed ↔
    e.applies check_91d11344c4e4_15 i (words check_91d11344c4e4_15 i) = .yes ∧
    e.fact check_91d11344c4e4_15 i (words check_91d11344c4e4_15 i) = .yes :=
  positive_iff check_91d11344c4e4_15 e i
example : tests check_91d11344c4e4_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《鞍山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8bb4d9c1212
原文节选
第三十一条（节选）　物业服务企业应当履行以下义务：（一）按照物业服务合同约定，提供物业服务；（二）及时向业主告知安全、合理使用物业的注意事项；
按引导语核对前两项义务
-/
def check_88c5a80c8c16_31 : Rule :=
  ⟨"物业服务企业应当履行以下义务", .must, "按照物业服务合同约定，提供物业服务", "及时向业主告知安全、合理使用物业的注意事项"⟩
theorem rule_88c5a80c8c16_31 (e : Evidence) (i : Position) :
    review check_88c5a80c8c16_31 e i = .fulfilled ↔
    e.applies check_88c5a80c8c16_31 i (words check_88c5a80c8c16_31 i) = .yes ∧
    e.fact check_88c5a80c8c16_31 i (words check_88c5a80c8c16_31 i) = .yes :=
  positive_iff check_88c5a80c8c16_31 e i
example : tests check_88c5a80c8c16_31 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《鞍山市矿产资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182f7fdc40182fd5686a80e62
原文节选
第二十条（节选）　矿山地质环境恢复治理应当达到下列标准：（一）因矿产资源勘查、开采活动引发的崩塌、滑坡、泥石流、地面塌陷等地质灾害隐患已经消除，危及人民生命财产安全或者重要基础设施安全的隐患已经消除；（二）已有露天采场边坡、地下井巷采空区按照矿山闭坑要求进行了治理，固体废弃物破坏的矿山环境得到有效修复；
按引导语核对前两项义务
-/
def check_4e0bb8463de4_20 : Rule :=
  ⟨"矿山地质环境恢复治理应当达到下列标准", .must, "因矿产资源勘查、开采活动引发的崩塌、滑坡、泥石流、地面塌陷等地质灾害隐患已经消除，危及人民生命财产安全或者重要基础设施安全的隐患已经消除", "已有露天采场边坡、地下井巷采空区按照矿山闭坑要求进行了治理，固体废弃物破坏的矿山环境得到有效修复"⟩
theorem rule_4e0bb8463de4_20 (e : Evidence) (i : Position) :
    review check_4e0bb8463de4_20 e i = .fulfilled ↔
    e.applies check_4e0bb8463de4_20 i (words check_4e0bb8463de4_20 i) = .yes ∧
    e.fact check_4e0bb8463de4_20 i (words check_4e0bb8463de4_20 i) = .yes :=
  positive_iff check_4e0bb8463de4_20 e i
example : tests check_4e0bb8463de4_20 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《鞍山玉佛山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6797b36d5
原文节选
第二十二条（节选）　在风景区内禁止下列行为:（一）攀折、钉拴树木，采摘花卉、果实，损坏、踩踏绿地草坪；（二）随地吐痰，乱扔果皮、饮料罐、包装物及其他废弃物，随地便溺等；
按引导语核对前两项禁止事项
-/
def check_f9b6e26766b2_22 : Rule :=
  ⟨"在风景区内禁止下列行为", .ban, "攀折、钉拴树木，采摘花卉、果实，损坏、踩踏绿地草坪", "随地吐痰，乱扔果皮、饮料罐、包装物及其他废弃物，随地便溺等"⟩
theorem rule_f9b6e26766b2_22 (e : Evidence) (i : Position) :
    review check_f9b6e26766b2_22 e i = .prohibited ↔
    e.applies check_f9b6e26766b2_22 i (words check_f9b6e26766b2_22 i) = .yes ∧
    e.fact check_f9b6e26766b2_22 i (words check_f9b6e26766b2_22 i) = .yes :=
  positive_iff check_f9b6e26766b2_22 e i
example : tests check_f9b6e26766b2_22 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《鞍山高新技术产业开发区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592929188b
原文节选
第十条（节选）　高新区建设资金的来源：（一）高新区财政收入；（二）市财政拨款；
按引导语核对前两项的归属
-/
def check_6d29969ce931_10 : Rule :=
  ⟨"高新区建设资金的来源", .member, "高新区财政收入", "市财政拨款"⟩
theorem rule_6d29969ce931_10 (e : Evidence) (i : Position) :
    review check_6d29969ce931_10 e i = .listed ↔
    e.applies check_6d29969ce931_10 i (words check_6d29969ce931_10 i) = .yes ∧
    e.fact check_6d29969ce931_10 i (words check_6d29969ce931_10 i) = .yes :=
  positive_iff check_6d29969ce931_10 e i
example : tests check_6d29969ce931_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement

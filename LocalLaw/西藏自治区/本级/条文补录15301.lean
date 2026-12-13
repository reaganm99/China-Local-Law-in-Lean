import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《西藏自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba01900a75302d68dd
原文节选
第三十条（节选）　人力资源流动，应当遵守法律法规对服务期、从业限制、保密等有关规定，履行与原用人单位签订的有关保守商业秘密、竞业限制等事项的协议。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_be873c80843f_30 : Rule :=
  ⟨"人力资源流动，", "本分句依上下文确定的适用主体", "", "遵守法律法规对服务期、从业限制、保密等有关规定，履行与原用人单位签订的有关保守商业秘密、竞业限制等事项的协议", .duty⟩
theorem rule_be873c80843f_30 (e : Evidence) :
    review check_be873c80843f_30 e = outcome check_be873c80843f_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_be873c80843f_30.context = .yes ∧ e.party check_be873c80843f_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_be873c80843f_30.action = .yes ∧ qualification check_be873c80843f_30 e = .yes :=
  review_iff check_be873c80843f_30 e
example : tests check_be873c80843f_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文节选
第九条（节选）　代表团可以分设若干代表小组。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e0f536742ce6_9 : Rule :=
  ⟨"代表团", "代表团", "", "分设若干代表小组", .choice⟩
theorem rule_e0f536742ce6_9 (e : Evidence) :
    review check_e0f536742ce6_9 e = outcome check_e0f536742ce6_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_e0f536742ce6_9.context = .yes ∧ e.party check_e0f536742ce6_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e0f536742ce6_9.action = .yes ∧ qualification check_e0f536742ce6_9 e = .yes :=
  review_iff check_e0f536742ce6_9 e
example : tests check_e0f536742ce6_9 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《西藏自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926f6956e834c1
原文节选
第五十条（节选）　制定、修改与市场主体生产经营活动密切相关的地方性法规和政府规章以及其他规范性文件，应当通过召开座谈会、听证会、论证会等形式，充分听取市场主体、行业协会商会以及工商业联合会的意见建议；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_dcc6233eef38_50 : Rule :=
  ⟨"制定、修改与市场主体生产经营活动密切相关的地方性法规和政府规章以及其他规范性文件，", "本分句依上下文确定的适用主体", "", "通过召开座谈会、听证会、论证会等形式，充分听取市场主体、行业协会商会以及工商业联合会的意见建议", .duty⟩
theorem rule_dcc6233eef38_50 (e : Evidence) :
    review check_dcc6233eef38_50 e = outcome check_dcc6233eef38_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_dcc6233eef38_50.context = .yes ∧ e.party check_dcc6233eef38_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dcc6233eef38_50.action = .yes ∧ qualification check_dcc6233eef38_50 e = .yes :=
  review_iff check_dcc6233eef38_50 e
example : tests check_dcc6233eef38_50 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a75d412151e
原文节选
第九条（节选）　辅警招聘应当遵循公开、平等、竞争、择优的原则，统一招聘条件和程序，严格选拔聘用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_07d966e92372_9 : Rule :=
  ⟨"辅警招聘", "本分句依上下文确定的适用主体", "", "遵循公开、平等、竞争、择优的原则，统一招聘条件和程序，严格选拔聘用", .duty⟩
theorem rule_07d966e92372_9 (e : Evidence) :
    review check_07d966e92372_9 e = outcome check_07d966e92372_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_07d966e92372_9.context = .yes ∧ e.party check_07d966e92372_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_07d966e92372_9.action = .yes ∧ qualification check_07d966e92372_9 e = .yes :=
  review_iff check_07d966e92372_9 e
example : tests check_07d966e92372_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a75d412151e
原文节选
第十三条（节选）　辅警招聘应当按照公开发布招聘公告、报名、资格审查、笔试、面试、体检、体能测评、政治考察、公示等程序实施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_07d966e92372_13 : Rule :=
  ⟨"辅警招聘", "本分句依上下文确定的适用主体", "", "按照公开发布招聘公告、报名、资格审查、笔试、面试、体检、体能测评、政治考察、公示等程序实施", .duty⟩
theorem rule_07d966e92372_13 (e : Evidence) :
    review check_07d966e92372_13 e = outcome check_07d966e92372_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_07d966e92372_13.context = .yes ∧ e.party check_07d966e92372_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_07d966e92372_13.action = .yes ∧ qualification check_07d966e92372_13 e = .yes :=
  review_iff check_07d966e92372_13 e
example : tests check_07d966e92372_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a75d412151e
原文节选
第十四条（节选）　遇有危害公共安全、社会秩序和公民人身、财产安全的紧急情况，在人民警察的指挥和带领下，可以协助使用约束性警械。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_07d966e92372_14 : Rule :=
  ⟨"遇有危害公共安全、社会秩序和公民人身、财产安全的紧急情况，在人民警察的指挥和带领下，", "本分句依上下文确定的适用主体", "", "协助使用约束性警械", .choice⟩
theorem rule_07d966e92372_14 (e : Evidence) :
    review check_07d966e92372_14 e = outcome check_07d966e92372_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_07d966e92372_14.context = .yes ∧ e.party check_07d966e92372_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_07d966e92372_14.action = .yes ∧ qualification check_07d966e92372_14 e = .yes :=
  review_iff check_07d966e92372_14 e
example : tests check_07d966e92372_14 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《西藏自治区公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a75d412151e
原文节选
第十五条（节选）　辅警不得单独执法或者以个人名义执法。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_07d966e92372_15 : Rule :=
  ⟨"辅警", "本分句依上下文确定的适用主体", "", "单独执法或者以个人名义执法", .ban⟩
theorem rule_07d966e92372_15 (e : Evidence) :
    review check_07d966e92372_15 e = outcome check_07d966e92372_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_07d966e92372_15.context = .yes ∧ e.party check_07d966e92372_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_07d966e92372_15.action = .yes ∧ qualification check_07d966e92372_15 e = .yes :=
  review_iff check_07d966e92372_15 e
example : tests check_07d966e92372_15 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《西藏自治区公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a75d412151e
原文节选
第二十五条（节选）　自治区招录公安机关人民警察时，可以确定一定数量的名额在全区服务期满二年以上符合报考资格条件的优秀辅警中招录。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_07d966e92372_25 : Rule :=
  ⟨"自治区招录公安机关人民警察时，", "本分句依上下文确定的适用主体", "", "确定一定数量的名额在全区服务期满二年以上符合报考资格条件的优秀辅警中招录", .choice⟩
theorem rule_07d966e92372_25 (e : Evidence) :
    review check_07d966e92372_25 e = outcome check_07d966e92372_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_07d966e92372_25.context = .yes ∧ e.party check_07d966e92372_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_07d966e92372_25.action = .yes ∧ qualification check_07d966e92372_25 e = .yes :=
  review_iff check_07d966e92372_25 e
example : tests check_07d966e92372_25 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文节选
第四十六条（节选）　在大中型公路桥梁上、下游各500米、渡口周围300米、公路隧道上方和洞口外200米范围内，不得进行挖砂、取土、倾倒废弃物；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e82a8b2dd0b1_46 : Rule :=
  ⟨"在大中型公路桥梁上、下游各500米、渡口周围300米、公路隧道上方和洞口外200米范围内，", "本分句依上下文确定的适用主体", "", "进行挖砂、取土、倾倒废弃物", .ban⟩
theorem rule_e82a8b2dd0b1_46 (e : Evidence) :
    review check_e82a8b2dd0b1_46 e = outcome check_e82a8b2dd0b1_46.mode true ↔ e.sameEvent = true ∧
    e.applies check_e82a8b2dd0b1_46.context = .yes ∧ e.party check_e82a8b2dd0b1_46.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e82a8b2dd0b1_46.action = .yes ∧ qualification check_e82a8b2dd0b1_46 e = .yes :=
  review_iff check_e82a8b2dd0b1_46 e
example : tests check_e82a8b2dd0b1_46 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《西藏自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850afc24ac00df
原文节选
第二十一条（节选）　通过道路运输鲜肉、冷却肉、冻肉等冷藏、冷冻动物产品的，应当具有冷藏冷冻设施，并符合温度控制要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9996afb87eda_21 : Rule :=
  ⟨"通过道路运输鲜肉、冷却肉、冻肉等冷藏、冷冻动物产品的，", "本分句依上下文确定的适用主体", "", "具有冷藏冷冻设施，并符合温度控制要求", .duty⟩
theorem rule_9996afb87eda_21 (e : Evidence) :
    review check_9996afb87eda_21 e = outcome check_9996afb87eda_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_9996afb87eda_21.context = .yes ∧ e.party check_9996afb87eda_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9996afb87eda_21.action = .yes ∧ qualification check_9996afb87eda_21 e = .yes :=
  review_iff check_9996afb87eda_21 e
example : tests check_9996afb87eda_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850afc24ac00df
原文节选
第二十八条（节选）　在乡村从事动物诊疗活动的乡村兽医应当符合国家规定的条件，并向所在地县级人民政府农业农村主管部门备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9996afb87eda_28 : Rule :=
  ⟨"在乡村从事动物诊疗活动的乡村兽医", "本分句依上下文确定的适用主体", "", "符合国家规定的条件，并向所在地县级人民政府农业农村主管部门备案", .duty⟩
theorem rule_9996afb87eda_28 (e : Evidence) :
    review check_9996afb87eda_28 e = outcome check_9996afb87eda_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_9996afb87eda_28.context = .yes ∧ e.party check_9996afb87eda_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9996afb87eda_28.action = .yes ∧ qualification check_9996afb87eda_28 e = .yes :=
  review_iff check_9996afb87eda_28 e
example : tests check_9996afb87eda_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658dc4a9d50eed
原文节选
第四条（节选）　任何组织和个人未经自治区人民政府司法行政部门登记，不得从事司法鉴定活动。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_81acc089d611_4 : Rule :=
  ⟨"任何组织和个人未经自治区人民政府司法行政部门登记，", "本分句依上下文确定的适用主体", "", "从事司法鉴定活动", .ban⟩
theorem rule_81acc089d611_4 (e : Evidence) :
    review check_81acc089d611_4 e = outcome check_81acc089d611_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_81acc089d611_4.context = .yes ∧ e.party check_81acc089d611_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_81acc089d611_4.action = .yes ∧ qualification check_81acc089d611_4 e = .yes :=
  review_iff check_81acc089d611_4 e
example : tests check_81acc089d611_4 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《西藏自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f16a0239d15e1
原文节选
第三十四条（节选）　自治区人民政府应当组织有关部门编制危险废物集中处置设施、场所的建设规划；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8ec04bb8721f_34 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "组织有关部门编制危险废物集中处置设施、场所的建设规划", .duty⟩
theorem rule_8ec04bb8721f_34 (e : Evidence) :
    review check_8ec04bb8721f_34 e = outcome check_8ec04bb8721f_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_8ec04bb8721f_34.context = .yes ∧ e.party check_8ec04bb8721f_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8ec04bb8721f_34.action = .yes ∧ qualification check_8ec04bb8721f_34 e = .yes :=
  review_iff check_8ec04bb8721f_34 e
example : tests check_8ec04bb8721f_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区国家固边兴边富民行动示范区创建条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbdbef3a5483
原文节选
第九条（节选）　国家固边兴边富民行动示范区创建，应当贯彻总体国家安全观，统筹发展和安全，坚持人民安全、政治安全和国家利益至上有机统一，加强协调配合，合力推进强边固防，促进民族团结进步，建设更高水平的平安西藏。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a6a525d62e0b_9 : Rule :=
  ⟨"国家固边兴边富民行动示范区创建，", "本分句依上下文确定的适用主体", "", "贯彻总体国家安全观，统筹发展和安全，坚持人民安全、政治安全和国家利益至上有机统一，加强协调配合，合力推进强边固防，促进民族团结进步，建设更高水平的平安西藏", .duty⟩
theorem rule_a6a525d62e0b_9 (e : Evidence) :
    review check_a6a525d62e0b_9 e = outcome check_a6a525d62e0b_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_a6a525d62e0b_9.context = .yes ∧ e.party check_a6a525d62e0b_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a6a525d62e0b_9.action = .yes ∧ qualification check_a6a525d62e0b_9 e = .yes :=
  review_iff check_a6a525d62e0b_9 e
example : tests check_a6a525d62e0b_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区国家固边兴边富民行动示范区创建条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbdbef3a5483
原文节选
第二十三条（节选）　边境地区县级以上人民政府及其有关部门应当加快能源规划和建设，优化清洁能源布局，落实涉边重大水电规划项目，加快电力联网，强化电网末端电源支撑，大力推进供电设施建设和改造升级，巩固提升农村电网，推动主电网覆盖边境地区，加大成品油、天然气运储设施建设，建设多能互补、军地共享的综合能源体系；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a6a525d62e0b_23 : Rule :=
  ⟨"边境地区县级以上人民政府及其有关部门", "边境地区县级以上人民政府及其有关部门", "", "加快能源规划和建设，优化清洁能源布局，落实涉边重大水电规划项目，加快电力联网，强化电网末端电源支撑，大力推进供电设施建设和改造升级，巩固提升农村电网，推动主电网覆盖边境地区，加大成品油、天然气运储设施建设，建设多能互补、军地共享的综合能源体系", .duty⟩
theorem rule_a6a525d62e0b_23 (e : Evidence) :
    review check_a6a525d62e0b_23 e = outcome check_a6a525d62e0b_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_a6a525d62e0b_23.context = .yes ∧ e.party check_a6a525d62e0b_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a6a525d62e0b_23.action = .yes ∧ qualification check_a6a525d62e0b_23 e = .yes :=
  review_iff check_a6a525d62e0b_23 e
example : tests check_a6a525d62e0b_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139bb762923b3
原文节选
第四十二条（节选）　火电、水泥、烧结砖、危险废物和生活垃圾焚烧等重点行业，应当依法开展强制性清洁生产审核，减少污染物的产生。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_1c5e40ec8ca9_42 : Rule :=
  ⟨"火电、水泥、烧结砖、危险废物和生活垃圾焚烧等重点行业，", "本分句依上下文确定的适用主体", "依法", "开展强制性清洁生产审核，减少污染物的产生", .duty⟩
theorem rule_1c5e40ec8ca9_42 (e : Evidence) :
    review check_1c5e40ec8ca9_42 e = outcome check_1c5e40ec8ca9_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_1c5e40ec8ca9_42.context = .yes ∧ e.party check_1c5e40ec8ca9_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1c5e40ec8ca9_42.action = .yes ∧ qualification check_1c5e40ec8ca9_42 e = .yes :=
  review_iff check_1c5e40ec8ca9_42 e
example : tests check_1c5e40ec8ca9_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《西藏自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149bd4d3a121b
原文节选
第十七条（节选）　从事危险作业或者生产经营场所、设备和设施存在较大危险因素的，生产经营单位还应当制定专项管理制度。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c565314c7ae0_17 : Rule :=
  ⟨"从事危险作业或者生产经营场所、设备和设施存在较大危险因素的，生产经营单位还", "本分句依上下文确定的适用主体", "", "制定专项管理制度", .duty⟩
theorem rule_c565314c7ae0_17 (e : Evidence) :
    review check_c565314c7ae0_17 e = outcome check_c565314c7ae0_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_c565314c7ae0_17.context = .yes ∧ e.party check_c565314c7ae0_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c565314c7ae0_17.action = .yes ∧ qualification check_c565314c7ae0_17 e = .yes :=
  review_iff check_c565314c7ae0_17 e
example : tests check_c565314c7ae0_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149bd4d3a121b
原文节选
第二十五条（节选）　生产经营单位委托培训的，应当对培训工作进行监督，保证培训质量。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c565314c7ae0_25 : Rule :=
  ⟨"生产经营单位委托培训的，", "本分句依上下文确定的适用主体", "", "对培训工作进行监督，保证培训质量", .duty⟩
theorem rule_c565314c7ae0_25 (e : Evidence) :
    review check_c565314c7ae0_25 e = outcome check_c565314c7ae0_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_c565314c7ae0_25.context = .yes ∧ e.party check_c565314c7ae0_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c565314c7ae0_25.action = .yes ∧ qualification check_c565314c7ae0_25 e = .yes :=
  review_iff check_c565314c7ae0_25 e
example : tests check_c565314c7ae0_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149bd4d3a121b
原文节选
第三十七条（节选）　生产经营单位委托其他单位进行危险作业的，应当在作业前与受托方签订安全生产管理协议，明确各自的安全生产职责，对受托方的安全生产工作进行统一协调、管理，并加强监督检查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c565314c7ae0_37 : Rule :=
  ⟨"生产经营单位委托其他单位进行危险作业的，", "本分句依上下文确定的适用主体", "", "在作业前与受托方签订安全生产管理协议，明确各自的安全生产职责，对受托方的安全生产工作进行统一协调、管理，并加强监督检查", .duty⟩
theorem rule_c565314c7ae0_37 (e : Evidence) :
    review check_c565314c7ae0_37 e = outcome check_c565314c7ae0_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_c565314c7ae0_37.context = .yes ∧ e.party check_c565314c7ae0_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c565314c7ae0_37.action = .yes ∧ qualification check_c565314c7ae0_37 e = .yes :=
  review_iff check_c565314c7ae0_37 e
example : tests check_c565314c7ae0_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149bd4d3a121b
原文节选
第四十条（节选）　学校、科研院所、医疗卫生机构等使用危险物品的，应当建立健全危险物品安全管理制度，开展安全风险辨识评估，落实安全风险管控措施，严格危险物品使用管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c565314c7ae0_40 : Rule :=
  ⟨"学校、科研院所、医疗卫生机构等使用危险物品的，", "本分句依上下文确定的适用主体", "", "建立健全危险物品安全管理制度，开展安全风险辨识评估，落实安全风险管控措施，严格危险物品使用管理", .duty⟩
theorem rule_c565314c7ae0_40 (e : Evidence) :
    review check_c565314c7ae0_40 e = outcome check_c565314c7ae0_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_c565314c7ae0_40.context = .yes ∧ e.party check_c565314c7ae0_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c565314c7ae0_40.action = .yes ∧ qualification check_c565314c7ae0_40 e = .yes :=
  review_iff check_c565314c7ae0_40 e
example : tests check_c565314c7ae0_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149bd4d3a121b
原文节选
第四十一条（节选）　生产经营单位必须依法参加工伤保险，为从业人员缴纳保险费。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c565314c7ae0_41 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "依法", "参加工伤保险，为从业人员缴纳保险费", .duty⟩
theorem rule_c565314c7ae0_41 (e : Evidence) :
    review check_c565314c7ae0_41 e = outcome check_c565314c7ae0_41.mode true ↔ e.sameEvent = true ∧
    e.applies check_c565314c7ae0_41.context = .yes ∧ e.party check_c565314c7ae0_41.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c565314c7ae0_41.action = .yes ∧ qualification check_c565314c7ae0_41 e = .yes :=
  review_iff check_c565314c7ae0_41 e
example : tests check_c565314c7ae0_41 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第四十三条（节选）　宗教团体、宗教院校和宗教活动场所，应当加强宗教活动的组织管理，制定突发事件应急预案，维持现场秩序，采取有效措施防止意外事故的发生，保证活动安全有序。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_72b689561d53_43 : Rule :=
  ⟨"宗教团体、宗教院校和宗教活动场所，", "本分句依上下文确定的适用主体", "", "加强宗教活动的组织管理，制定突发事件应急预案，维持现场秩序，采取有效措施防止意外事故的发生，保证活动安全有序", .duty⟩
theorem rule_72b689561d53_43 (e : Evidence) :
    review check_72b689561d53_43 e = outcome check_72b689561d53_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_72b689561d53_43.context = .yes ∧ e.party check_72b689561d53_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_72b689561d53_43.action = .yes ∧ qualification check_72b689561d53_43 e = .yes :=
  review_iff check_72b689561d53_43 e
example : tests check_72b689561d53_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第六十五条（节选）　补选市辖区、县、乡、民族乡、镇人民代表大会的代表，原选区应当重新核对选民名单，对选民变动情况进行补登或者除名，并在选举日的七日之前予以公布。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_758e72528b0c_65 : Rule :=
  ⟨"补选市辖区、县、乡、民族乡、镇人民代表大会的代表，原选区", "本分句依上下文确定的适用主体", "", "重新核对选民名单，对选民变动情况进行补登或者除名，并在选举日的七日之前予以公布", .duty⟩
theorem rule_758e72528b0c_65 (e : Evidence) :
    review check_758e72528b0c_65 e = outcome check_758e72528b0c_65.mode true ↔ e.sameEvent = true ∧
    e.applies check_758e72528b0c_65.context = .yes ∧ e.party check_758e72528b0c_65.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_758e72528b0c_65.action = .yes ∧ qualification check_758e72528b0c_65 e = .yes :=
  review_iff check_758e72528b0c_65 e
example : tests check_758e72528b0c_65 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081774c72b301776c0f83eb15d9
原文节选
第七条（节选）　居民委员会成员可以兼任下属委员会的主任；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_67c994c5df06_7 : Rule :=
  ⟨"居民委员会成员", "本分句依上下文确定的适用主体", "", "兼任下属委员会的主任", .choice⟩
theorem rule_67c994c5df06_7 (e : Evidence) :
    review check_67c994c5df06_7 e = outcome check_67c994c5df06_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_67c994c5df06_7.context = .yes ∧ e.party check_67c994c5df06_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_67c994c5df06_7.action = .yes ∧ qualification check_67c994c5df06_7 e = .yes :=
  review_iff check_67c994c5df06_7 e
example : tests check_67c994c5df06_7 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《西藏自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f270e70bb0c3a
原文节选
第二十九条（节选）　农村土地承包期内，妇女结婚，在新居住地未取得承包地的，发包方不得调整、收回其原承包地；
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c06d4353a3e2_29 : Rule :=
  ⟨"农村土地承包期内，妇女结婚，在新居住地未取得承包地的，发包方", "本分句依上下文确定的适用主体", "", "调整、收回其原承包地", .ban⟩
theorem rule_c06d4353a3e2_29 (e : Evidence) :
    review check_c06d4353a3e2_29 e = outcome check_c06d4353a3e2_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_c06d4353a3e2_29.context = .yes ∧ e.party check_c06d4353a3e2_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c06d4353a3e2_29.action = .yes ∧ qualification check_c06d4353a3e2_29 e = .yes :=
  review_iff check_c06d4353a3e2_29 e
example : tests check_c06d4353a3e2_29 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《西藏自治区实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cdde450800ba9
原文节选
第五十七条（节选）　职业中介机构、职业培训机构从事经营性活动的收费标准，应当经地(市)以上价格主管部门批准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c2c340bb3ca0_57 : Rule :=
  ⟨"职业中介机构、职业培训机构从事经营性活动的收费标准，", "本分句依上下文确定的适用主体", "", "经地(市)以上价格主管部门批准", .duty⟩
theorem rule_c2c340bb3ca0_57 (e : Evidence) :
    review check_c2c340bb3ca0_57 e = outcome check_c2c340bb3ca0_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_c2c340bb3ca0_57.context = .yes ∧ e.party check_c2c340bb3ca0_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c2c340bb3ca0_57.action = .yes ∧ qualification check_c2c340bb3ca0_57 e = .yes :=
  review_iff check_c2c340bb3ca0_57 e
example : tests check_c2c340bb3ca0_57 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文节选
第二十七条（节选）　学校、幼儿园应当建立健全安全管理制度，对未成年人进行安全教育，完善校园安保设施，配备安保人员，定期开展安全隐患排查，保障未成年人在校、在园期间的人身、财产安全。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4bf38e4a815f_27 : Rule :=
  ⟨"学校、幼儿园", "本分句依上下文确定的适用主体", "", "建立健全安全管理制度，对未成年人进行安全教育，完善校园安保设施，配备安保人员，定期开展安全隐患排查，保障未成年人在校、在园期间的人身、财产安全", .duty⟩
theorem rule_4bf38e4a815f_27 (e : Evidence) :
    review check_4bf38e4a815f_27 e = outcome check_4bf38e4a815f_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_4bf38e4a815f_27.context = .yes ∧ e.party check_4bf38e4a815f_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4bf38e4a815f_27.action = .yes ∧ qualification check_4bf38e4a815f_27 e = .yes :=
  review_iff check_4bf38e4a815f_27 e
example : tests check_4bf38e4a815f_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文节选
第五十七条（节选）　保障标准应当根据当地经济社会发展水平等因素进行动态调整。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4bf38e4a815f_57 : Rule :=
  ⟨"保障标准", "保障标准", "", "根据当地经济社会发展水平等因素进行动态调整", .duty⟩
theorem rule_4bf38e4a815f_57 (e : Evidence) :
    review check_4bf38e4a815f_57 e = outcome check_4bf38e4a815f_57.mode true ↔ e.sameEvent = true ∧
    e.applies check_4bf38e4a815f_57.context = .yes ∧ e.party check_4bf38e4a815f_57.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4bf38e4a815f_57.action = .yes ∧ qualification check_4bf38e4a815f_57 e = .yes :=
  review_iff check_4bf38e4a815f_57 e
example : tests check_4bf38e4a815f_57 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f56fa535a3
原文节选
第二十九条（节选）　发生自然灾害、事故灾难、公共卫生事件、社会安全事件等突发事件后，县级以上人民政府有关主管部门对事件的发生和处置情况所形成的文件材料应当进行收集归档。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2baa97a9bbce_29 : Rule :=
  ⟨"发生自然灾害、事故灾难、公共卫生事件、社会安全事件等突发事件后", "县级以上人民政府有关主管部门对事件的发生和处置情况所形成的文件材料", "", "进行收集归档", .duty⟩
theorem rule_2baa97a9bbce_29 (e : Evidence) :
    review check_2baa97a9bbce_29 e = outcome check_2baa97a9bbce_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_2baa97a9bbce_29.context = .yes ∧ e.party check_2baa97a9bbce_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2baa97a9bbce_29.action = .yes ∧ qualification check_2baa97a9bbce_29 e = .yes :=
  review_iff check_2baa97a9bbce_29 e
example : tests check_2baa97a9bbce_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f56fa535a3
原文节选
第三十八条（节选）　属于集体和个人所有的对国家和社会具有保存价值的或者保密的档案，档案所有者可以向各级综合档案馆捐赠、寄存或者出卖。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2baa97a9bbce_38 : Rule :=
  ⟨"属于集体和个人所有的对国家和社会具有保存价值的或者保密的档案", "档案所有者", "", "向各级综合档案馆捐赠、寄存或者出卖", .choice⟩
theorem rule_2baa97a9bbce_38 (e : Evidence) :
    review check_2baa97a9bbce_38 e = outcome check_2baa97a9bbce_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_2baa97a9bbce_38.context = .yes ∧ e.party check_2baa97a9bbce_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2baa97a9bbce_38.action = .yes ∧ qualification check_2baa97a9bbce_38 e = .yes :=
  review_iff check_2baa97a9bbce_38 e
example : tests check_2baa97a9bbce_38 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《西藏自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f167801f21318
原文节选
第十六条（节选）　县级以上人民政府应当根据本行政区域内森林资源分布状况和森林火灾发生规律，划定森林防火区，规定森林防火期和森林高火险期，并向社会公布。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e48b5233847f_16 : Rule :=
  ⟨"县级以上人民政府", "县级以上人民政府", "", "根据本行政区域内森林资源分布状况和森林火灾发生规律，划定森林防火区，规定森林防火期和森林高火险期，并向社会公布", .duty⟩
theorem rule_e48b5233847f_16 (e : Evidence) :
    review check_e48b5233847f_16 e = outcome check_e48b5233847f_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_e48b5233847f_16.context = .yes ∧ e.party check_e48b5233847f_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e48b5233847f_16.action = .yes ∧ qualification check_e48b5233847f_16 e = .yes :=
  review_iff check_e48b5233847f_16 e
example : tests check_e48b5233847f_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752e79db03a52
原文节选
第十七条（节选）　县级以上卫生健康行政部门审批的医疗、保健机构，应当在专项服务许可证规定的范围内开展母婴保健服务。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2d3f842df26e_17 : Rule :=
  ⟨"县级以上卫生健康行政部门审批的医疗、保健机构，", "本分句依上下文确定的适用主体", "", "在专项服务许可证规定的范围内开展母婴保健服务", .duty⟩
theorem rule_2d3f842df26e_17 (e : Evidence) :
    review check_2d3f842df26e_17 e = outcome check_2d3f842df26e_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d3f842df26e_17.context = .yes ∧ e.party check_2d3f842df26e_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d3f842df26e_17.action = .yes ∧ qualification check_2d3f842df26e_17 e = .yes :=
  review_iff check_2d3f842df26e_17 e
example : tests check_2d3f842df26e_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752e79db03a52
原文节选
第二十条（节选）　从事母婴保健工作的人员应当严格遵守职业道德，为当事人保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2d3f842df26e_20 : Rule :=
  ⟨"从事母婴保健工作的人员", "从事母婴保健工作的人员", "", "严格遵守职业道德，为当事人保密", .duty⟩
theorem rule_2d3f842df26e_20 (e : Evidence) :
    review check_2d3f842df26e_20 e = outcome check_2d3f842df26e_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d3f842df26e_20.context = .yes ∧ e.party check_2d3f842df26e_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d3f842df26e_20.action = .yes ∧ qualification check_2d3f842df26e_20 e = .yes :=
  review_iff check_2d3f842df26e_20 e
example : tests check_2d3f842df26e_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c0599c2408
原文节选
第三十六条（节选）　开发、利用地表水，应当维持河流的合理流量和湖泊、水库的合理水位，维持水体的自然净化能力，防止对生态环境造成破坏。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2a384ddce6c1_36 : Rule :=
  ⟨"开发、利用地表水，", "本分句依上下文确定的适用主体", "", "维持河流的合理流量和湖泊、水库的合理水位，维持水体的自然净化能力，防止对生态环境造成破坏", .duty⟩
theorem rule_2a384ddce6c1_36 (e : Evidence) :
    review check_2a384ddce6c1_36 e = outcome check_2a384ddce6c1_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_2a384ddce6c1_36.context = .yes ∧ e.party check_2a384ddce6c1_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2a384ddce6c1_36.action = .yes ∧ qualification check_2a384ddce6c1_36 e = .yes :=
  review_iff check_2a384ddce6c1_36 e
example : tests check_2a384ddce6c1_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文节选
第六十二条（节选）　因商品或者服务质量争议需要进行检测、鉴定的，消费者与经营者可以约定检测、鉴定的机构或者单位；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_eb986fca3ed3_62 : Rule :=
  ⟨"因商品或者服务质量争议需要进行检测、鉴定的", "消费者与经营者", "", "约定检测、鉴定的机构或者单位", .choice⟩
theorem rule_eb986fca3ed3_62 (e : Evidence) :
    review check_eb986fca3ed3_62 e = outcome check_eb986fca3ed3_62.mode true ↔ e.sameEvent = true ∧
    e.applies check_eb986fca3ed3_62.context = .yes ∧ e.party check_eb986fca3ed3_62.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eb986fca3ed3_62.action = .yes ∧ qualification check_eb986fca3ed3_62 e = .yes :=
  review_iff check_eb986fca3ed3_62 e
example : tests check_eb986fca3ed3_62 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《西藏自治区实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128142f9c54cc
原文节选
第二十七条（节选）　医疗机构和血站可以动员家庭、亲友、所在单位以及社会互助献血。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_942944ab0fa6_27 : Rule :=
  ⟨"医疗机构和血站", "本分句依上下文确定的适用主体", "", "动员家庭、亲友、所在单位以及社会互助献血", .choice⟩
theorem rule_942944ab0fa6_27 (e : Evidence) :
    review check_942944ab0fa6_27 e = outcome check_942944ab0fa6_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_942944ab0fa6_27.context = .yes ∧ e.party check_942944ab0fa6_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_942944ab0fa6_27.action = .yes ∧ qualification check_942944ab0fa6_27 e = .yes :=
  review_iff check_942944ab0fa6_27 e
example : tests check_942944ab0fa6_27 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《西藏自治区实施《中华人民共和国畜牧法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f168ae3ad12a6
原文节选
第十九条（节选）　畜禽养殖者应当严格按照规定，科学规范使用兽药、饲料和饲料添加剂，加强养殖过程质量管控。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ba9b2324490a_19 : Rule :=
  ⟨"畜禽养殖者", "本分句依上下文确定的适用主体", "", "严格按照规定，科学规范使用兽药、饲料和饲料添加剂，加强养殖过程质量管控", .duty⟩
theorem rule_ba9b2324490a_19 (e : Evidence) :
    review check_ba9b2324490a_19 e = outcome check_ba9b2324490a_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_ba9b2324490a_19.context = .yes ∧ e.party check_ba9b2324490a_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ba9b2324490a_19.action = .yes ∧ qualification check_ba9b2324490a_19 e = .yes :=
  review_iff check_ba9b2324490a_19 e
example : tests check_ba9b2324490a_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国畜牧法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f168ae3ad12a6
原文节选
第三十七条（节选）　县级以上人民政府农业农村主管部门和有关部门应当加强宣传和推广蜂授粉农艺措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ba9b2324490a_37 : Rule :=
  ⟨"县级以上人民政府农业农村主管部门和有关部门", "县级以上人民政府农业农村主管部门和有关部门", "", "加强宣传和推广蜂授粉农艺措施", .duty⟩
theorem rule_ba9b2324490a_37 (e : Evidence) :
    review check_ba9b2324490a_37 e = outcome check_ba9b2324490a_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_ba9b2324490a_37.context = .yes ∧ e.party check_ba9b2324490a_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ba9b2324490a_37.action = .yes ∧ qualification check_ba9b2324490a_37 e = .yes :=
  review_iff check_ba9b2324490a_37 e
example : tests check_ba9b2324490a_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文节选
第十六条（节选）　停、送电和移动电缆时，必须使用绝缘防护用品；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6dd67b2d6b66_16 : Rule :=
  ⟨"停、送电和移动电缆时，", "本分句依上下文确定的适用主体", "", "使用绝缘防护用品", .duty⟩
theorem rule_6dd67b2d6b66_16 (e : Evidence) :
    review check_6dd67b2d6b66_16 e = outcome check_6dd67b2d6b66_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_6dd67b2d6b66_16.context = .yes ∧ e.party check_6dd67b2d6b66_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6dd67b2d6b66_16.action = .yes ∧ qualification check_6dd67b2d6b66_16 e = .yes :=
  review_iff check_6dd67b2d6b66_16 e
example : tests check_6dd67b2d6b66_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文节选
第三十条（节选）　矿长必须经过考核，具备安全专业知识，具有领导安全生产和处理矿山事故的能力。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6dd67b2d6b66_30 : Rule :=
  ⟨"矿长", "本分句依上下文确定的适用主体", "", "经过考核，具备安全专业知识，具有领导安全生产和处理矿山事故的能力", .duty⟩
theorem rule_6dd67b2d6b66_30 (e : Evidence) :
    review check_6dd67b2d6b66_30 e = outcome check_6dd67b2d6b66_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_6dd67b2d6b66_30.context = .yes ∧ e.party check_6dd67b2d6b66_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6dd67b2d6b66_30.action = .yes ∧ qualification check_6dd67b2d6b66_30 e = .yes :=
  review_iff check_6dd67b2d6b66_30 e
example : tests check_6dd67b2d6b66_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术普及法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab7dc29b1838
原文节选
第十五条（节选）　科研院（所）、大中专院校、医疗卫生单位和社会团体应当支持和组织科技人员、教师、学生和医疗卫生工作者开展科普活动，进行科普宣传；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e2d48b415f45_15 : Rule :=
  ⟨"科研院（所）、大中专院校、医疗卫生单位和社会团体", "本分句依上下文确定的适用主体", "", "支持和组织科技人员、教师、学生和医疗卫生工作者开展科普活动，进行科普宣传", .duty⟩
theorem rule_e2d48b415f45_15 (e : Evidence) :
    review check_e2d48b415f45_15 e = outcome check_e2d48b415f45_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_e2d48b415f45_15.context = .yes ∧ e.party check_e2d48b415f45_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e2d48b415f45_15.action = .yes ∧ qualification check_e2d48b415f45_15 e = .yes :=
  review_iff check_e2d48b415f45_15 e
example : tests check_e2d48b415f45_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca348ad506fa3
原文节选
第二十四条（节选）　国有资产监督管理机构应当建立有利于科学技术创新的国有企业考核评价机制，将研究开发投入纳入国有企业经营业绩评价内容，在考核时视同企业利润业绩；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_54079843570b_24 : Rule :=
  ⟨"国有资产监督管理机构", "国有资产监督管理机构", "", "建立有利于科学技术创新的国有企业考核评价机制，将研究开发投入纳入国有企业经营业绩评价内容，在考核时视同企业利润业绩", .duty⟩
theorem rule_54079843570b_24 (e : Evidence) :
    review check_54079843570b_24 e = outcome check_54079843570b_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_54079843570b_24.context = .yes ∧ e.party check_54079843570b_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_54079843570b_24.action = .yes ∧ qualification check_54079843570b_24 e = .yes :=
  review_iff check_54079843570b_24 e
example : tests check_54079843570b_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca348ad506fa3
原文节选
第五十三条（节选）　从事科学技术活动，应当遵守科学技术保密制度，保护涉及国家安全和利益的科学技术秘密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_54079843570b_53 : Rule :=
  ⟨"从事科学技术活动，", "本分句依上下文确定的适用主体", "", "遵守科学技术保密制度，保护涉及国家安全和利益的科学技术秘密", .duty⟩
theorem rule_54079843570b_53 (e : Evidence) :
    review check_54079843570b_53 e = outcome check_54079843570b_53.mode true ↔ e.sameEvent = true ∧
    e.applies check_54079843570b_53.context = .yes ∧ e.party check_54079843570b_53.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_54079843570b_53.action = .yes ∧ qualification check_54079843570b_53 e = .yes :=
  review_iff check_54079843570b_53 e
example : tests check_54079843570b_53 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fdacba24d56
原文节选
第十三条（节选）　红十字会应当参与、推动无偿献血的宣传动员和表彰奖励工作；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6a78d5be8e88_13 : Rule :=
  ⟨"红十字会", "本分句依上下文确定的适用主体", "", "参与、推动无偿献血的宣传动员和表彰奖励工作", .duty⟩
theorem rule_6a78d5be8e88_13 (e : Evidence) :
    review check_6a78d5be8e88_13 e = outcome check_6a78d5be8e88_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_6a78d5be8e88_13.context = .yes ∧ e.party check_6a78d5be8e88_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6a78d5be8e88_13.action = .yes ∧ qualification check_6a78d5be8e88_13 e = .yes :=
  review_iff check_6a78d5be8e88_13 e
example : tests check_6a78d5be8e88_13 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fdacba24d56
原文节选
第三十四条（节选）　在自然灾害、事故灾难、公共卫生事件和社会安全事件等突发事件中，公安、交通运输、应急管理等部门应当保障执行救援、救助任务并标有红十字标志的人员、物资和交通工具优先通行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6a78d5be8e88_34 : Rule :=
  ⟨"在自然灾害、事故灾难、公共卫生事件和社会安全事件等突发事件中", "公安、交通运输、应急管理等部门", "", "保障执行救援、救助任务并标有红十字标志的人员、物资和交通工具优先通行", .duty⟩
theorem rule_6a78d5be8e88_34 (e : Evidence) :
    review check_6a78d5be8e88_34 e = outcome check_6a78d5be8e88_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_6a78d5be8e88_34.context = .yes ∧ e.party check_6a78d5be8e88_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6a78d5be8e88_34.action = .yes ∧ qualification check_6a78d5be8e88_34 e = .yes :=
  review_iff check_6a78d5be8e88_34 e
example : tests check_6a78d5be8e88_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866cb152591
原文节选
第十条（节选）　统计机构和统计人员对在统计工作中知悉的国家秘密、商业秘密和个人信息，应当予以保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_e43192586c54_10 : Rule :=
  ⟨"统计机构和统计人员对在统计工作中知悉的国家秘密、商业秘密和个人信息，", "本分句依上下文确定的适用主体", "", "予以保密", .duty⟩
theorem rule_e43192586c54_10 (e : Evidence) :
    review check_e43192586c54_10 e = outcome check_e43192586c54_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_e43192586c54_10.context = .yes ∧ e.party check_e43192586c54_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e43192586c54_10.action = .yes ∧ qualification check_e43192586c54_10 e = .yes :=
  review_iff check_e43192586c54_10 e
example : tests check_e43192586c54_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e891a953b93
原文节选
第二十一条（节选）　实行草原承包经营责任制，应当兼顾野生动物的食草、饮水和迁徙等生存条件。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8d22e6f31869_21 : Rule :=
  ⟨"实行草原承包经营责任制，", "本分句依上下文确定的适用主体", "", "兼顾野生动物的食草、饮水和迁徙等生存条件", .duty⟩
theorem rule_8d22e6f31869_21 (e : Evidence) :
    review check_8d22e6f31869_21 e = outcome check_8d22e6f31869_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_8d22e6f31869_21.context = .yes ∧ e.party check_8d22e6f31869_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8d22e6f31869_21.action = .yes ∧ qualification check_8d22e6f31869_21 e = .yes :=
  review_iff check_8d22e6f31869_21 e
example : tests check_8d22e6f31869_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e891a953b93
原文节选
第二十三条（节选）　自治区人民政府应当鼓励、支持和引导单位及个人进行人工草地建设；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_8d22e6f31869_23 : Rule :=
  ⟨"自治区人民政府", "自治区人民政府", "", "鼓励、支持和引导单位及个人进行人工草地建设", .duty⟩
theorem rule_8d22e6f31869_23 (e : Evidence) :
    review check_8d22e6f31869_23 e = outcome check_8d22e6f31869_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_8d22e6f31869_23.context = .yes ∧ e.party check_8d22e6f31869_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8d22e6f31869_23.action = .yes ∧ qualification check_8d22e6f31869_23 e = .yes :=
  review_iff check_8d22e6f31869_23 e
example : tests check_8d22e6f31869_23 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019780ed630c76ce
原文节选
第十八条（节选）　猎捕者应当按照猎捕证规定的种类、数量、场所、期限、工具、方法进行猎捕。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_87584af74f84_18 : Rule :=
  ⟨"猎捕者", "本分句依上下文确定的适用主体", "", "按照猎捕证规定的种类、数量、场所、期限、工具、方法进行猎捕", .duty⟩
theorem rule_87584af74f84_18 (e : Evidence) :
    review check_87584af74f84_18 e = outcome check_87584af74f84_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_87584af74f84_18.context = .yes ∧ e.party check_87584af74f84_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_87584af74f84_18.action = .yes ∧ qualification check_87584af74f84_18 e = .yes :=
  review_iff check_87584af74f84_18 e
example : tests check_87584af74f84_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019780ed630c76ce
原文节选
第十九条（节选）　因特殊需要使用猎套、鸟网、陷阱捕捉时，必须经县以上人民政府野生动物行政主管部门批准，在指定场所、期限内使用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_87584af74f84_19 : Rule :=
  ⟨"因特殊需要使用猎套、鸟网、陷阱捕捉时，", "本分句依上下文确定的适用主体", "", "经县以上人民政府野生动物行政主管部门批准，在指定场所、期限内使用", .duty⟩
theorem rule_87584af74f84_19 (e : Evidence) :
    review check_87584af74f84_19 e = outcome check_87584af74f84_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_87584af74f84_19.context = .yes ∧ e.party check_87584af74f84_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_87584af74f84_19.action = .yes ∧ qualification check_87584af74f84_19 e = .yes :=
  review_iff check_87584af74f84_19 e
example : tests check_87584af74f84_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019758fa7d6c6b58
原文节选
第十五条（节选）　对于依法举行的集会、游行、示威，主管机关应当派出人民警察维持交通秩序和社会秩序，保障集会、游行、示威的顺利进行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c081b77cdcfa_15 : Rule :=
  ⟨"对于依法举行的集会、游行、示威", "主管机关", "", "派出人民警察维持交通秩序和社会秩序，保障集会、游行、示威的顺利进行", .duty⟩
theorem rule_c081b77cdcfa_15 (e : Evidence) :
    review check_c081b77cdcfa_15 e = outcome check_c081b77cdcfa_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_c081b77cdcfa_15.context = .yes ∧ e.party check_c081b77cdcfa_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c081b77cdcfa_15.action = .yes ∧ qualification check_c081b77cdcfa_15 e = .yes :=
  review_iff check_c081b77cdcfa_15 e
example : tests check_c081b77cdcfa_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019758fa7d6c6b58
原文节选
第十六条（节选）　为了保障依法举行的游行的行进，负责维持交通秩序的人民警察可以临时变通执行交通规则的有关规定。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c081b77cdcfa_16 : Rule :=
  ⟨"为了保障依法举行的游行的行进，负责维持交通秩序的人民警察", "本分句依上下文确定的适用主体", "", "临时变通执行交通规则的有关规定", .choice⟩
theorem rule_c081b77cdcfa_16 (e : Evidence) :
    review check_c081b77cdcfa_16 e = outcome check_c081b77cdcfa_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_c081b77cdcfa_16.context = .yes ∧ e.party check_c081b77cdcfa_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c081b77cdcfa_16.action = .yes ∧ qualification check_c081b77cdcfa_16 e = .yes :=
  review_iff check_c081b77cdcfa_16 e
example : tests check_c081b77cdcfa_16 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《西藏自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019758fa7d6c6b58
原文节选
第二十条（节选）　集会、游行、示威应当按照许可的目的、方式、标语、口号、起止时间、地点、路线及其他事项进行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c081b77cdcfa_20 : Rule :=
  ⟨"集会、游行、示威", "本分句依上下文确定的适用主体", "", "按照许可的目的、方式、标语、口号、起止时间、地点、路线及其他事项进行", .duty⟩
theorem rule_c081b77cdcfa_20 (e : Evidence) :
    review check_c081b77cdcfa_20 e = outcome check_c081b77cdcfa_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_c081b77cdcfa_20.context = .yes ∧ e.party check_c081b77cdcfa_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c081b77cdcfa_20.action = .yes ∧ qualification check_c081b77cdcfa_20 e = .yes :=
  review_iff check_c081b77cdcfa_20 e
example : tests check_c081b77cdcfa_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019758fa7d6c6b58
原文节选
第二十一条（节选）　举行集会、游行、示威的负责人，应当指定一定数量的人员，佩戴统一标志，协助人民警察维持秩序，保障活动依法进行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c081b77cdcfa_21 : Rule :=
  ⟨"举行集会、游行、示威的负责人，", "本分句依上下文确定的适用主体", "", "指定一定数量的人员，佩戴统一标志，协助人民警察维持秩序，保障活动依法进行", .duty⟩
theorem rule_c081b77cdcfa_21 (e : Evidence) :
    review check_c081b77cdcfa_21 e = outcome check_c081b77cdcfa_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_c081b77cdcfa_21.context = .yes ∧ e.party check_c081b77cdcfa_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c081b77cdcfa_21.action = .yes ∧ qualification check_c081b77cdcfa_21 e = .yes :=
  review_iff check_c081b77cdcfa_21 e
example : tests check_c081b77cdcfa_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国青藏高原生态保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e4d2f607547
原文节选
第三条（节选）　生态保护工作应当坚持尊重自然、顺应自然、保护自然；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ded72bf6e466_3 : Rule :=
  ⟨"生态保护工作", "生态保护工作", "", "坚持尊重自然、顺应自然、保护自然", .duty⟩
theorem rule_ded72bf6e466_3 (e : Evidence) :
    review check_ded72bf6e466_3 e = outcome check_ded72bf6e466_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_ded72bf6e466_3.context = .yes ∧ e.party check_ded72bf6e466_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ded72bf6e466_3.action = .yes ∧ qualification check_ded72bf6e466_3 e = .yes :=
  review_iff check_ded72bf6e466_3 e
example : tests check_ded72bf6e466_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbe259c45548
原文节选
第三条（节选）　预防未成年人犯罪，应当坚持中国共产党的领导，坚持以习近平新时代中国特色社会主义思想为指导，以铸牢中华民族共同体意识、推进中华民族共同体建设为主线，优化未成年人成长环境，教育、引导未成年人树立正确的国家观、历史观、民族观、文化观、宗教观，增强对伟大祖国、中华民族、中华文化、中国共产党、中国特色社会主义的认同。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b7d1c1323c52_3 : Rule :=
  ⟨"预防未成年人犯罪，", "本分句依上下文确定的适用主体", "", "坚持中国共产党的领导，坚持以习近平新时代中国特色社会主义思想为指导，以铸牢中华民族共同体意识、推进中华民族共同体建设为主线，优化未成年人成长环境，教育、引导未成年人树立正确的国家观、历史观、民族观、文化观、宗教观，增强对伟大祖国、中华民族、中华文化、中国共产党、中国特色社会主义的认同", .duty⟩
theorem rule_b7d1c1323c52_3 (e : Evidence) :
    review check_b7d1c1323c52_3 e = outcome check_b7d1c1323c52_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_b7d1c1323c52_3.context = .yes ∧ e.party check_b7d1c1323c52_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b7d1c1323c52_3.action = .yes ∧ qualification check_b7d1c1323c52_3 e = .yes :=
  review_iff check_b7d1c1323c52_3 e
example : tests check_b7d1c1323c52_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbe259c45548
原文节选
第五条（节选）　国家机关、人民团体、社会组织、企业事业单位、村（居）民委员会、学校、家庭等应当各负其责、相互配合，共同做好预防未成年人犯罪工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b7d1c1323c52_5 : Rule :=
  ⟨"国家机关、人民团体、社会组织、企业事业单位、村（居）民委员会、学校、家庭等", "本分句依上下文确定的适用主体", "", "各负其责、相互配合，共同做好预防未成年人犯罪工作", .duty⟩
theorem rule_b7d1c1323c52_5 (e : Evidence) :
    review check_b7d1c1323c52_5 e = outcome check_b7d1c1323c52_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_b7d1c1323c52_5.context = .yes ∧ e.party check_b7d1c1323c52_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b7d1c1323c52_5.action = .yes ∧ qualification check_b7d1c1323c52_5 e = .yes :=
  review_iff check_b7d1c1323c52_5 e
example : tests check_b7d1c1323c52_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbe259c45548
原文节选
第三十一条（节选）　对被拘留、逮捕和执行刑罚的未成年人应当与成年人分别关押、管理和教育；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b7d1c1323c52_31 : Rule :=
  ⟨"对被拘留、逮捕和执行刑罚的未成年人", "本分句依上下文确定的适用主体", "", "与成年人分别关押、管理和教育", .duty⟩
theorem rule_b7d1c1323c52_31 (e : Evidence) :
    review check_b7d1c1323c52_31 e = outcome check_b7d1c1323c52_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_b7d1c1323c52_31.context = .yes ∧ e.party check_b7d1c1323c52_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b7d1c1323c52_31.action = .yes ∧ qualification check_b7d1c1323c52_31 e = .yes :=
  review_iff check_b7d1c1323c52_31 e
example : tests check_b7d1c1323c52_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbe259c45548
原文节选
第三十六条（节选）　依法进行查询的单位和个人应当对相关记录信息予以保密。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b7d1c1323c52_36 : Rule :=
  ⟨"依法进行查询的单位和个人", "依法进行查询的单位和个人", "", "对相关记录信息予以保密", .duty⟩
theorem rule_b7d1c1323c52_36 (e : Evidence) :
    review check_b7d1c1323c52_36 e = outcome check_b7d1c1323c52_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_b7d1c1323c52_36.context = .yes ∧ e.party check_b7d1c1323c52_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b7d1c1323c52_36.action = .yes ∧ qualification check_b7d1c1323c52_36 e = .yes :=
  review_iff check_b7d1c1323c52_36 e
example : tests check_b7d1c1323c52_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第二十九条（节选）　监察委员会、人民法院、人民检察院、公安机关、国家安全机关、司法行政机关等应当充分发挥职能作用，依法打击各类违法犯罪行为，根据需要会同有关部门开展专项治理；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_80f33d97f99c_29 : Rule :=
  ⟨"监察委员会、人民法院、人民检察院、公安机关、国家安全机关、司法行政机关等", "本分句依上下文确定的适用主体", "", "充分发挥职能作用，依法打击各类违法犯罪行为，根据需要会同有关部门开展专项治理", .duty⟩
theorem rule_80f33d97f99c_29 (e : Evidence) :
    review check_80f33d97f99c_29 e = outcome check_80f33d97f99c_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_80f33d97f99c_29.context = .yes ∧ e.party check_80f33d97f99c_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_80f33d97f99c_29.action = .yes ∧ qualification check_80f33d97f99c_29 e = .yes :=
  review_iff check_80f33d97f99c_29 e
example : tests check_80f33d97f99c_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第三十七条（节选）　村（居）民委员会应当积极开展法律法规宣传和安全知识教育活动；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_80f33d97f99c_37 : Rule :=
  ⟨"村（居）民委员会", "村（居）民委员会", "", "积极开展法律法规宣传和安全知识教育活动", .duty⟩
theorem rule_80f33d97f99c_37 (e : Evidence) :
    review check_80f33d97f99c_37 e = outcome check_80f33d97f99c_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_80f33d97f99c_37.context = .yes ∧ e.party check_80f33d97f99c_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_80f33d97f99c_37.action = .yes ∧ qualification check_80f33d97f99c_37 e = .yes :=
  review_iff check_80f33d97f99c_37 e
example : tests check_80f33d97f99c_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第四十条（节选）　重要节点和重大节庆活动期间，地（市）行署（人民政府）、县（区）人民政府应当组织开展巡逻防护和重点部位安全守护，开展道路交通、食品药品等安全隐患排查。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_80f33d97f99c_40 : Rule :=
  ⟨"重要节点和重大节庆活动期间", "地（市）行署（人民政府）、县（区）人民政府", "", "组织开展巡逻防护和重点部位安全守护，开展道路交通、食品药品等安全隐患排查", .duty⟩
theorem rule_80f33d97f99c_40 (e : Evidence) :
    review check_80f33d97f99c_40 e = outcome check_80f33d97f99c_40.mode true ↔ e.sameEvent = true ∧
    e.applies check_80f33d97f99c_40.context = .yes ∧ e.party check_80f33d97f99c_40.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_80f33d97f99c_40.action = .yes ∧ qualification check_80f33d97f99c_40 e = .yes :=
  review_iff check_80f33d97f99c_40 e
example : tests check_80f33d97f99c_40 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第七十条（节选）　医疗机构、村（居）民委员会、精神障碍患者监护人等应当做好信息采集、医疗诊治、困难救助等服务，保护精神障碍患者及其家庭成员的合法权益。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_80f33d97f99c_70 : Rule :=
  ⟨"医疗机构、村（居）民委员会、精神障碍患者监护人等", "本分句依上下文确定的适用主体", "", "做好信息采集、医疗诊治、困难救助等服务，保护精神障碍患者及其家庭成员的合法权益", .duty⟩
theorem rule_80f33d97f99c_70 (e : Evidence) :
    review check_80f33d97f99c_70 e = outcome check_80f33d97f99c_70.mode true ↔ e.sameEvent = true ∧
    e.applies check_80f33d97f99c_70.context = .yes ∧ e.party check_80f33d97f99c_70.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_80f33d97f99c_70.action = .yes ∧ qualification check_80f33d97f99c_70 e = .yes :=
  review_iff check_80f33d97f99c_70 e
example : tests check_80f33d97f99c_70 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcefa83dee
原文节选
第四十四条（节选）　其他负有建设工程质量和安全生产监督管理责任的行政执法部门对施工现场依法实施检查时，应当互相配合，实行联合检查；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0fc350cb0dbe_44 : Rule :=
  ⟨"其他负有建设工程质量和安全生产监督管理责任的行政执法部门对施工现场依法实施检查时，", "本分句依上下文确定的适用主体", "", "互相配合，实行联合检查", .duty⟩
theorem rule_0fc350cb0dbe_44 (e : Evidence) :
    review check_0fc350cb0dbe_44 e = outcome check_0fc350cb0dbe_44.mode true ↔ e.sameEvent = true ∧
    e.applies check_0fc350cb0dbe_44.context = .yes ∧ e.party check_0fc350cb0dbe_44.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0fc350cb0dbe_44.action = .yes ∧ qualification check_0fc350cb0dbe_44 e = .yes :=
  review_iff check_0fc350cb0dbe_44 e
example : tests check_0fc350cb0dbe_44 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faf20e3bd5
原文节选
第十六条（节选）　志愿者组织开展志愿服务活动，应当尊重志愿者本人的意愿，根据其时间、能力等条件，组织、推荐志愿者到需要和接受志愿服务的地方开展志愿服务活动，并为其提供必要的生活、安全、卫生、医疗等条件和保障。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4981980315b6_16 : Rule :=
  ⟨"志愿者组织开展志愿服务活动，", "本分句依上下文确定的适用主体", "", "尊重志愿者本人的意愿，根据其时间、能力等条件，组织、推荐志愿者到需要和接受志愿服务的地方开展志愿服务活动，并为其提供必要的生活、安全、卫生、医疗等条件和保障", .duty⟩
theorem rule_4981980315b6_16 (e : Evidence) :
    review check_4981980315b6_16 e = outcome check_4981980315b6_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_4981980315b6_16.context = .yes ∧ e.party check_4981980315b6_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4981980315b6_16.action = .yes ∧ qualification check_4981980315b6_16 e = .yes :=
  review_iff check_4981980315b6_16 e
example : tests check_4981980315b6_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f35d960a1
原文节选
第三十五条（节选）　县级以上人民政府公安机关、交通运输主管部门在抗旱紧急情况下，应当保障运送抗旱救灾物资和人员的交通工具优先通行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cc96109000b4_35 : Rule :=
  ⟨"县级以上人民政府公安机关、交通运输主管部门在抗旱紧急情况下，", "本分句依上下文确定的适用主体", "", "保障运送抗旱救灾物资和人员的交通工具优先通行", .duty⟩
theorem rule_cc96109000b4_35 (e : Evidence) :
    review check_cc96109000b4_35 e = outcome check_cc96109000b4_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_cc96109000b4_35.context = .yes ∧ e.party check_cc96109000b4_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cc96109000b4_35.action = .yes ∧ qualification check_cc96109000b4_35 e = .yes :=
  review_iff check_cc96109000b4_35 e
example : tests check_cc96109000b4_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区拉萨南北山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda34076d47f5
原文节选
第九条（节选）　南北山绿化应当因地制宜、适地适树、以水定绿，宜乔则乔、宜灌则灌、宜草则草，合理搭配乔灌草植被，优先使用乡土树种草种，构建健康稳定的生态系统。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c480ad08e44b_9 : Rule :=
  ⟨"南北山绿化", "本分句依上下文确定的适用主体", "", "因地制宜、适地适树、以水定绿，宜乔则乔、宜灌则灌、宜草则草，合理搭配乔灌草植被，优先使用乡土树种草种，构建健康稳定的生态系统", .duty⟩
theorem rule_c480ad08e44b_9 (e : Evidence) :
    review check_c480ad08e44b_9 e = outcome check_c480ad08e44b_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_c480ad08e44b_9.context = .yes ∧ e.party check_c480ad08e44b_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c480ad08e44b_9.action = .yes ∧ qualification check_c480ad08e44b_9 e = .yes :=
  review_iff check_c480ad08e44b_9 e
example : tests check_c480ad08e44b_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区拉萨南北山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda34076d47f5
原文节选
第十四条（节选）　国有林场应当落实防灭火责任，划定防灭火责任区域，开展防火安全例行巡查，排除火灾隐患，设置明显的防火标志，配备防灭火器材并保持性能完好。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_c480ad08e44b_14 : Rule :=
  ⟨"国有林场", "本分句依上下文确定的适用主体", "", "落实防灭火责任，划定防灭火责任区域，开展防火安全例行巡查，排除火灾隐患，设置明显的防火标志，配备防灭火器材并保持性能完好", .duty⟩
theorem rule_c480ad08e44b_14 (e : Evidence) :
    review check_c480ad08e44b_14 e = outcome check_c480ad08e44b_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_c480ad08e44b_14.context = .yes ∧ e.party check_c480ad08e44b_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_c480ad08e44b_14.action = .yes ∧ qualification check_c480ad08e44b_14 e = .yes :=
  review_iff check_c480ad08e44b_14 e
example : tests check_c480ad08e44b_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16932ba812fa
原文节选
第五十一条（节选）　机关、部队、企业事业单位、宗教活动场所等管理和使用的文物，应当按照文物类型和等级，分别登记建档，并与当地文物行政部门签订文物保护管理责任书，接受文物行政部门对文物保护工作的指导和监督。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_51bd77633b37_51 : Rule :=
  ⟨"机关、部队、企业事业单位、宗教活动场所等管理和使用的文物，", "本分句依上下文确定的适用主体", "", "按照文物类型和等级，分别登记建档，并与当地文物行政部门签订文物保护管理责任书，接受文物行政部门对文物保护工作的指导和监督", .duty⟩
theorem rule_51bd77633b37_51 (e : Evidence) :
    review check_51bd77633b37_51 e = outcome check_51bd77633b37_51.mode true ↔ e.sameEvent = true ∧
    e.applies check_51bd77633b37_51.context = .yes ∧ e.party check_51bd77633b37_51.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_51bd77633b37_51.action = .yes ∧ qualification check_51bd77633b37_51 e = .yes :=
  review_iff check_51bd77633b37_51 e
example : tests check_51bd77633b37_51 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文节选
第二条（节选）　在自治区行政区域内使用无线电频率，设置、使用无线电台（站），研制、生产、进口、销售、维修无线电发射设备，使用辐射无线电波的非无线电设备，进行无线电监测以及相关监督管理活动，应当遵守本条例。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0bb85db506d1_2 : Rule :=
  ⟨"在自治区行政区域内使用无线电频率，设置、使用无线电台（站），研制、生产、进口、销售、维修无线电发射设备，使用辐射无线电波的非无线电设备，进行无线电监测以及相关监督管理活动，", "本分句依上下文确定的适用主体", "", "遵守本条例", .duty⟩
theorem rule_0bb85db506d1_2 (e : Evidence) :
    review check_0bb85db506d1_2 e = outcome check_0bb85db506d1_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_0bb85db506d1_2.context = .yes ∧ e.party check_0bb85db506d1_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0bb85db506d1_2.action = .yes ∧ qualification check_0bb85db506d1_2 e = .yes :=
  review_iff check_0bb85db506d1_2 e
example : tests check_0bb85db506d1_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文节选
第六条（节选）　教育、公安、自然资源、生态环境、住房和城乡建设、应急管理、市场监督管理、气象、广播电视、通信管理、铁路、民航等有关部门和单位，应当按照各自职责，做好无线电管理的相关工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0bb85db506d1_6 : Rule :=
  ⟨"教育、公安、自然资源、生态环境、住房和城乡建设、应急管理、市场监督管理、气象、广播电视、通信管理、铁路、民航等有关部门和单位，", "本分句依上下文确定的适用主体", "", "按照各自职责，做好无线电管理的相关工作", .duty⟩
theorem rule_0bb85db506d1_6 (e : Evidence) :
    review check_0bb85db506d1_6 e = outcome check_0bb85db506d1_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_0bb85db506d1_6.context = .yes ∧ e.party check_0bb85db506d1_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0bb85db506d1_6.action = .yes ∧ qualification check_0bb85db506d1_6 e = .yes :=
  review_iff check_0bb85db506d1_6 e
example : tests check_0bb85db506d1_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文节选
第十八条（节选）　被征用的无线电频率使用完毕，应当及时返还。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0bb85db506d1_18 : Rule :=
  ⟨"被征用的无线电频率使用完毕，", "本分句依上下文确定的适用主体", "", "及时返还", .duty⟩
theorem rule_0bb85db506d1_18 (e : Evidence) :
    review check_0bb85db506d1_18 e = outcome check_0bb85db506d1_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_0bb85db506d1_18.context = .yes ∧ e.party check_0bb85db506d1_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0bb85db506d1_18.action = .yes ∧ qualification check_0bb85db506d1_18 e = .yes :=
  review_iff check_0bb85db506d1_18 e
example : tests check_0bb85db506d1_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文节选
第二十九条（节选）　研制、生产、进口、销售、维修无线电发射设备，应当遵守国家有关规定。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0bb85db506d1_29 : Rule :=
  ⟨"研制、生产、进口、销售、维修无线电发射设备，", "本分句依上下文确定的适用主体", "", "遵守国家有关规定", .duty⟩
theorem rule_0bb85db506d1_29 (e : Evidence) :
    review check_0bb85db506d1_29 e = outcome check_0bb85db506d1_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_0bb85db506d1_29.context = .yes ∧ e.party check_0bb85db506d1_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0bb85db506d1_29.action = .yes ∧ qualification check_0bb85db506d1_29 e = .yes :=
  review_iff check_0bb85db506d1_29 e
example : tests check_0bb85db506d1_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766eba74ea01fa
原文节选
第三十九条（节选）　以威胁、贿赂、伪造选票等不正当手段成为村民委员会成员的，乡、民族乡、镇人民政府或者县(市、区)民政部门可以宣布其任职无效；
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_86caae73d734_39 : Rule :=
  ⟨"以威胁、贿赂、伪造选票等不正当手段成为村民委员会成员的", "乡、民族乡、镇人民政府或者县(市、区)民政部门", "", "宣布其任职无效", .choice⟩
theorem rule_86caae73d734_39 (e : Evidence) :
    review check_86caae73d734_39 e = outcome check_86caae73d734_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_86caae73d734_39.context = .yes ∧ e.party check_86caae73d734_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_86caae73d734_39.action = .yes ∧ qualification check_86caae73d734_39 e = .yes :=
  review_iff check_86caae73d734_39 e
example : tests check_86caae73d734_39 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《西藏自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194967b24167887
原文节选
第六条（节选）　民族团结进步模范区创建，应当以“中华民族一家亲、同心共筑中国梦”为总目标，以共同团结奋斗、共同繁荣发展为主题，以社会主义核心价值观为引领，以加强各民族交往交流交融为重要途径，增强对伟大祖国、中华民族、中华文化、中国共产党、中国特色社会主义的认同，牢固树立休戚与共、荣辱与共、生死与共、命运与共的共同体理念，建设各民族血脉相融、信念相同、文化相通、经济相依、情感相亲的中华民族共同体。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a8e2555458c8_6 : Rule :=
  ⟨"民族团结进步模范区创建，", "本分句依上下文确定的适用主体", "", "以“中华民族一家亲、同心共筑中国梦”为总目标，以共同团结奋斗、共同繁荣发展为主题，以社会主义核心价值观为引领，以加强各民族交往交流交融为重要途径，增强对伟大祖国、中华民族、中华文化、中国共产党、中国特色社会主义的认同，牢固树立休戚与共、荣辱与共、生死与共、命运与共的共同体理念，建设各民族血脉相融、信念相同、文化相通、经济相依、情感相亲的中华民族共同体", .duty⟩
theorem rule_a8e2555458c8_6 (e : Evidence) :
    review check_a8e2555458c8_6 e = outcome check_a8e2555458c8_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_a8e2555458c8_6.context = .yes ∧ e.party check_a8e2555458c8_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a8e2555458c8_6.action = .yes ∧ qualification check_a8e2555458c8_6 e = .yes :=
  review_iff check_a8e2555458c8_6 e
example : tests check_a8e2555458c8_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752f133494531
原文节选
第二十条（节选）　划定为管理范围以内的土地应当依法办理征地手续。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f40b13485c62_20 : Rule :=
  ⟨"划定为管理范围以内的土地", "本分句依上下文确定的适用主体", "依法", "办理征地手续", .duty⟩
theorem rule_f40b13485c62_20 (e : Evidence) :
    review check_f40b13485c62_20 e = outcome check_f40b13485c62_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_f40b13485c62_20.context = .yes ∧ e.party check_f40b13485c62_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f40b13485c62_20.action = .yes ∧ qualification check_f40b13485c62_20 e = .yes :=
  review_iff check_f40b13485c62_20 e
example : tests check_f40b13485c62_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《西藏自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752f133494531
原文节选
第二十五条（节选）　在水利工程保护范围内确需从事取水、钻探、采矿等作业的，必须经人民政府水行政主管部门或者其授权的管理单位批准，并按批准的范围和作业方式进行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_f40b13485c62_25 : Rule :=
  ⟨"在水利工程保护范围内确需从事取水、钻探、采矿等作业的，", "本分句依上下文确定的适用主体", "", "经人民政府水行政主管部门或者其授权的管理单位批准，并按批准的范围和作业方式进行", .duty⟩
theorem rule_f40b13485c62_25 (e : Evidence) :
    review check_f40b13485c62_25 e = outcome check_f40b13485c62_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_f40b13485c62_25.context = .yes ∧ e.party check_f40b13485c62_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f40b13485c62_25.action = .yes ∧ qualification check_f40b13485c62_25 e = .yes :=
  review_iff check_f40b13485c62_25 e
example : tests check_f40b13485c62_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab6301e016d6
原文节选
第十九条（节选）　公安机关应当为流动人口申报居住登记、办理居住证提供便利服务；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_485bb695aa8b_19 : Rule :=
  ⟨"公安机关", "公安机关", "", "为流动人口申报居住登记、办理居住证提供便利服务", .duty⟩
theorem rule_485bb695aa8b_19 (e : Evidence) :
    review check_485bb695aa8b_19 e = outcome check_485bb695aa8b_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_485bb695aa8b_19.context = .yes ∧ e.party check_485bb695aa8b_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_485bb695aa8b_19.action = .yes ∧ qualification check_485bb695aa8b_19 e = .yes :=
  review_iff check_485bb695aa8b_19 e
example : tests check_485bb695aa8b_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab6301e016d6
原文节选
第三十八条（节选）　房屋出租人或者其委托代理人应当在流动人口入住后二十四小时内登记其姓名、身份证件种类和号码等基本情况，并在三个工作日内向居住地公安派出所申报流动人口居住登记。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_485bb695aa8b_38 : Rule :=
  ⟨"房屋出租人或者其委托代理人", "本分句依上下文确定的适用主体", "", "在流动人口入住后二十四小时内登记其姓名、身份证件种类和号码等基本情况，并在三个工作日内向居住地公安派出所申报流动人口居住登记", .duty⟩
theorem rule_485bb695aa8b_38 (e : Evidence) :
    review check_485bb695aa8b_38 e = outcome check_485bb695aa8b_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_485bb695aa8b_38.context = .yes ∧ e.party check_485bb695aa8b_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_485bb695aa8b_38.action = .yes ∧ qualification check_485bb695aa8b_38 e = .yes :=
  review_iff check_485bb695aa8b_38 e
example : tests check_485bb695aa8b_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区测绘条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0fe55d6822ab
原文节选
第三十五条（节选）　向社会公开的地图，应当依法报送有审核权的测绘地理信息主管部门审核。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_b60c080c7ac0_35 : Rule :=
  ⟨"向社会公开的地图，", "本分句依上下文确定的适用主体", "依法", "报送有审核权的测绘地理信息主管部门审核", .duty⟩
theorem rule_b60c080c7ac0_35 (e : Evidence) :
    review check_b60c080c7ac0_35 e = outcome check_b60c080c7ac0_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_b60c080c7ac0_35.context = .yes ∧ e.party check_b60c080c7ac0_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b60c080c7ac0_35.action = .yes ∧ qualification check_b60c080c7ac0_35 e = .yes :=
  review_iff check_b60c080c7ac0_35 e
example : tests check_b60c080c7ac0_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第三十条（节选）　国家综合性消防救援队、专职消防队应当确保消防车辆、设施、器材和装备的完好有效、专物专用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_a62c00e7ea04_30 : Rule :=
  ⟨"国家综合性消防救援队、专职消防队", "本分句依上下文确定的适用主体", "", "确保消防车辆、设施、器材和装备的完好有效、专物专用", .duty⟩
theorem rule_a62c00e7ea04_30 (e : Evidence) :
    review check_a62c00e7ea04_30 e = outcome check_a62c00e7ea04_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_a62c00e7ea04_30.context = .yes ∧ e.party check_a62c00e7ea04_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_a62c00e7ea04_30.action = .yes ∧ qualification check_a62c00e7ea04_30 e = .yes :=
  review_iff check_a62c00e7ea04_30 e
example : tests check_a62c00e7ea04_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850b04bf2000f9
原文节选
第二十条（节选）　已经灭失或者形态已经发生改变的涉案财物，可以根据价格认定提出机关确认的证据材料，比照价格认定基准日同类实物形态价格的中等水平进行价格认定。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d7f4c34d8333_20 : Rule :=
  ⟨"已经灭失或者形态已经发生改变的涉案财物，", "本分句依上下文确定的适用主体", "", "根据价格认定提出机关确认的证据材料，比照价格认定基准日同类实物形态价格的中等水平进行价格认定", .choice⟩
theorem rule_d7f4c34d8333_20 (e : Evidence) :
    review check_d7f4c34d8333_20 e = outcome check_d7f4c34d8333_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_d7f4c34d8333_20.context = .yes ∧ e.party check_d7f4c34d8333_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d7f4c34d8333_20.action = .yes ∧ qualification check_d7f4c34d8333_20 e = .yes :=
  review_iff check_d7f4c34d8333_20 e
example : tests check_d7f4c34d8333_20 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《西藏自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a868c3f7a89
原文节选
第二条（节选）　江河、湖泊等的湿地保护、利用及相关管理活动还应当适用水资源管理、河道管理、水库管理、防洪、水污染防治、渔业管理等相关法律法规。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_78fb7a790ec8_2 : Rule :=
  ⟨"江河、湖泊等的湿地保护、利用及相关管理活动还", "本分句依上下文确定的适用主体", "", "适用水资源管理、河道管理、水库管理、防洪、水污染防治、渔业管理等相关法律法规", .duty⟩
theorem rule_78fb7a790ec8_2 (e : Evidence) :
    review check_78fb7a790ec8_2 e = outcome check_78fb7a790ec8_2.mode true ↔ e.sameEvent = true ∧
    e.applies check_78fb7a790ec8_2.context = .yes ∧ e.party check_78fb7a790ec8_2.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_78fb7a790ec8_2.action = .yes ∧ qualification check_78fb7a790ec8_2 e = .yes :=
  review_iff check_78fb7a790ec8_2 e
example : tests check_78fb7a790ec8_2 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区药品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a84246116bd
原文节选
第三条（节选）　药品管理应当以人民健康为中心，坚持风险管理、全程管控、社会共治的原则，建立科学、严格的监督管理制度，全面提升药品质量，保障药品的安全、有效、可及。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bcd8c72adc58_3 : Rule :=
  ⟨"药品管理", "药品管理", "", "以人民健康为中心，坚持风险管理、全程管控、社会共治的原则，建立科学、严格的监督管理制度，全面提升药品质量，保障药品的安全、有效、可及", .duty⟩
theorem rule_bcd8c72adc58_3 (e : Evidence) :
    review check_bcd8c72adc58_3 e = outcome check_bcd8c72adc58_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_bcd8c72adc58_3.context = .yes ∧ e.party check_bcd8c72adc58_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bcd8c72adc58_3.action = .yes ∧ qualification check_bcd8c72adc58_3 e = .yes :=
  review_iff check_bcd8c72adc58_3 e
example : tests check_bcd8c72adc58_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区药品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a84246116bd
原文节选
第七条（节选）　自治区鼓励单位和个人举报药品研制、生产、经营和使用中的违法行为，受理举报部门应当公布举报电话、通信地址和电子邮件地址，对举报属实者按照有关规定给予奖励。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bcd8c72adc58_7 : Rule :=
  ⟨"自治区鼓励单位和个人举报药品研制、生产、经营和使用中的违法行为", "受理举报部门", "", "公布举报电话、通信地址和电子邮件地址，对举报属实者按照有关规定给予奖励", .duty⟩
theorem rule_bcd8c72adc58_7 (e : Evidence) :
    review check_bcd8c72adc58_7 e = outcome check_bcd8c72adc58_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_bcd8c72adc58_7.context = .yes ∧ e.party check_bcd8c72adc58_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bcd8c72adc58_7.action = .yes ∧ qualification check_bcd8c72adc58_7 e = .yes :=
  review_iff check_bcd8c72adc58_7 e
example : tests check_bcd8c72adc58_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区药品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a84246116bd
原文节选
第十一条（节选）　生产药品所需的原料、辅料，应当符合药用要求以及相应的药品生产质量管理规范的有关要求。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bcd8c72adc58_11 : Rule :=
  ⟨"生产药品所需的原料、辅料，", "本分句依上下文确定的适用主体", "", "符合药用要求以及相应的药品生产质量管理规范的有关要求", .duty⟩
theorem rule_bcd8c72adc58_11 (e : Evidence) :
    review check_bcd8c72adc58_11 e = outcome check_bcd8c72adc58_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_bcd8c72adc58_11.context = .yes ∧ e.party check_bcd8c72adc58_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bcd8c72adc58_11.action = .yes ∧ qualification check_bcd8c72adc58_11 e = .yes :=
  review_iff check_bcd8c72adc58_11 e
example : tests check_bcd8c72adc58_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区药品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a84246116bd
原文节选
第十四条（节选）　药品上市许可持有人、药品生产企业应当建立药品出厂放行规程，明确出厂放行的标准、条件，对药品进行质量检验，并对药品质量检验结果、关键生产记录和偏差控制情况进行审核。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bcd8c72adc58_14 : Rule :=
  ⟨"药品上市许可持有人、药品生产企业", "药品上市许可持有人、药品生产企业", "", "建立药品出厂放行规程，明确出厂放行的标准、条件，对药品进行质量检验，并对药品质量检验结果、关键生产记录和偏差控制情况进行审核", .duty⟩
theorem rule_bcd8c72adc58_14 (e : Evidence) :
    review check_bcd8c72adc58_14 e = outcome check_bcd8c72adc58_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_bcd8c72adc58_14.context = .yes ∧ e.party check_bcd8c72adc58_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bcd8c72adc58_14.action = .yes ∧ qualification check_bcd8c72adc58_14 e = .yes :=
  review_iff check_bcd8c72adc58_14 e
example : tests check_bcd8c72adc58_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区药品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a84246116bd
原文节选
第十五条（节选）　药品包装应当按照规定印有或者贴有标签，并附有说明书。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bcd8c72adc58_15 : Rule :=
  ⟨"药品包装", "本分句依上下文确定的适用主体", "", "按照规定印有或者贴有标签，并附有说明书", .duty⟩
theorem rule_bcd8c72adc58_15 (e : Evidence) :
    review check_bcd8c72adc58_15 e = outcome check_bcd8c72adc58_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_bcd8c72adc58_15.context = .yes ∧ e.party check_bcd8c72adc58_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bcd8c72adc58_15.action = .yes ∧ qualification check_bcd8c72adc58_15 e = .yes :=
  review_iff check_bcd8c72adc58_15 e
example : tests check_bcd8c72adc58_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区药品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a84246116bd
原文节选
第十七条（节选）　县级以上人民政府以及药品监督管理部门，应当完善相关政策措施，规范药品流通和经营，发展药品现代物流和连锁经营，促进药品经营企业整合，鼓励药品经营企业向偏远地区延伸，鼓励应用新技术新载体销售药品。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bcd8c72adc58_17 : Rule :=
  ⟨"县级以上人民政府以及药品监督管理部门，", "本分句依上下文确定的适用主体", "", "完善相关政策措施，规范药品流通和经营，发展药品现代物流和连锁经营，促进药品经营企业整合，鼓励药品经营企业向偏远地区延伸，鼓励应用新技术新载体销售药品", .duty⟩
theorem rule_bcd8c72adc58_17 (e : Evidence) :
    review check_bcd8c72adc58_17 e = outcome check_bcd8c72adc58_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_bcd8c72adc58_17.context = .yes ∧ e.party check_bcd8c72adc58_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bcd8c72adc58_17.action = .yes ∧ qualification check_bcd8c72adc58_17 e = .yes :=
  review_iff check_bcd8c72adc58_17 e
example : tests check_bcd8c72adc58_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区药品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a84246116bd
原文节选
第三十三条（节选）　自治区人民政府医疗保障部门应当建立药品价格信息监测和信息发布制度，制定药品招标采购政策并监督实施；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bcd8c72adc58_33 : Rule :=
  ⟨"自治区人民政府医疗保障部门", "自治区人民政府医疗保障部门", "", "建立药品价格信息监测和信息发布制度，制定药品招标采购政策并监督实施", .duty⟩
theorem rule_bcd8c72adc58_33 (e : Evidence) :
    review check_bcd8c72adc58_33 e = outcome check_bcd8c72adc58_33.mode true ↔ e.sameEvent = true ∧
    e.applies check_bcd8c72adc58_33.context = .yes ∧ e.party check_bcd8c72adc58_33.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bcd8c72adc58_33.action = .yes ∧ qualification check_bcd8c72adc58_33 e = .yes :=
  review_iff check_bcd8c72adc58_33 e
example : tests check_bcd8c72adc58_33 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区药品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a84246116bd
原文节选
第三十四条（节选）　接受捐赠或者赈灾药品，应当向所在地地（市）行署（人民政府）药品监督管理部门备案。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bcd8c72adc58_34 : Rule :=
  ⟨"接受捐赠或者赈灾药品，", "本分句依上下文确定的适用主体", "", "向所在地地（市）行署（人民政府）药品监督管理部门备案", .duty⟩
theorem rule_bcd8c72adc58_34 (e : Evidence) :
    review check_bcd8c72adc58_34 e = outcome check_bcd8c72adc58_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_bcd8c72adc58_34.context = .yes ∧ e.party check_bcd8c72adc58_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bcd8c72adc58_34.action = .yes ∧ qualification check_bcd8c72adc58_34 e = .yes :=
  review_iff check_bcd8c72adc58_34 e
example : tests check_bcd8c72adc58_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区药品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a84246116bd
原文节选
第三十九条（节选）　自治区应当加强农牧区的药品监督管理工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_bcd8c72adc58_39 : Rule :=
  ⟨"自治区", "本分句依上下文确定的适用主体", "", "加强农牧区的药品监督管理工作", .duty⟩
theorem rule_bcd8c72adc58_39 (e : Evidence) :
    review check_bcd8c72adc58_39 e = outcome check_bcd8c72adc58_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_bcd8c72adc58_39.context = .yes ∧ e.party check_bcd8c72adc58_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bcd8c72adc58_39.action = .yes ∧ qualification check_bcd8c72adc58_39 e = .yes :=
  review_iff check_bcd8c72adc58_39 e
example : tests check_bcd8c72adc58_39 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区见义勇为人员表彰奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d483b7081
原文节选
第二十八条（节选）　因负伤造成长期医疗费用个人负担较重的人员，其医疗费用应当由县级以上社会治安综合治理部门协调相关部门，采取减免、城乡医疗救助等方式解决。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_9964549933cd_28 : Rule :=
  ⟨"因负伤造成长期医疗费用个人负担较重的人员", "其医疗费用", "", "由县级以上社会治安综合治理部门协调相关部门，采取减免、城乡医疗救助等方式解决", .duty⟩
theorem rule_9964549933cd_28 (e : Evidence) :
    review check_9964549933cd_28 e = outcome check_9964549933cd_28.mode true ↔ e.sameEvent = true ∧
    e.applies check_9964549933cd_28.context = .yes ∧ e.party check_9964549933cd_28.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9964549933cd_28.action = .yes ∧ qualification check_9964549933cd_28 e = .yes :=
  review_iff check_9964549933cd_28 e
example : tests check_9964549933cd_28 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca33c33fa6dac
原文节选
第二十条（节选）　国家机关、事业单位、政府全额出资的企业以及政府投资为主建设的公共设施的产权人、管理人，在不影响公共安全的前提下，应当免费为电信业务经营者建设和维护基站、机房等通信设施提供必要的场地和便利。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6c815ebee569_20 : Rule :=
  ⟨"国家机关、事业单位、政府全额出资的企业以及政府投资为主建设的公共设施的产权人、管理人，在不影响公共安全的前提下，", "本分句依上下文确定的适用主体", "免费", "为电信业务经营者建设和维护基站、机房等通信设施提供必要的场地和便利", .duty⟩
theorem rule_6c815ebee569_20 (e : Evidence) :
    review check_6c815ebee569_20 e = outcome check_6c815ebee569_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_6c815ebee569_20.context = .yes ∧ e.party check_6c815ebee569_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6c815ebee569_20.action = .yes ∧ qualification check_6c815ebee569_20 e = .yes :=
  review_iff check_6c815ebee569_20 e
example : tests check_6c815ebee569_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《西藏自治区通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca33c33fa6dac
原文节选
第三十五条（节选）　对危害通信设施安全的违法行为，任何组织和个人可以向公安机关或者通信主管部门报案或者举报。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6c815ebee569_35 : Rule :=
  ⟨"对危害通信设施安全的违法行为", "任何组织和个人", "", "向公安机关或者通信主管部门报案或者举报", .choice⟩
theorem rule_6c815ebee569_35 (e : Evidence) :
    review check_6c815ebee569_35 e = outcome check_6c815ebee569_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_6c815ebee569_35.context = .yes ∧ e.party check_6c815ebee569_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6c815ebee569_35.action = .yes ∧ qualification check_6c815ebee569_35 e = .yes :=
  review_iff check_6c815ebee569_35 e
example : tests check_6c815ebee569_35 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第三十一条（节选）　公安机关交通管理部门、农业农村主管部门应当在农牧区合理设置便民的培训、检测和审验点；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cd73cbb174f5_31 : Rule :=
  ⟨"公安机关交通管理部门、农业农村主管部门", "公安机关交通管理部门、农业农村主管部门", "", "在农牧区合理设置便民的培训、检测和审验点", .duty⟩
theorem rule_cd73cbb174f5_31 (e : Evidence) :
    review check_cd73cbb174f5_31 e = outcome check_cd73cbb174f5_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd73cbb174f5_31.context = .yes ∧ e.party check_cd73cbb174f5_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd73cbb174f5_31.action = .yes ∧ qualification check_cd73cbb174f5_31 e = .yes :=
  review_iff check_cd73cbb174f5_31 e
example : tests check_cd73cbb174f5_31 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第六十一条（节选）　交通警察纠正交通违法行为，应当选择不妨碍道路通行和交通安全的地点进行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cd73cbb174f5_61 : Rule :=
  ⟨"交通警察纠正交通违法行为，", "本分句依上下文确定的适用主体", "", "选择不妨碍道路通行和交通安全的地点进行", .duty⟩
theorem rule_cd73cbb174f5_61 (e : Evidence) :
    review check_cd73cbb174f5_61 e = outcome check_cd73cbb174f5_61.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd73cbb174f5_61.context = .yes ∧ e.party check_cd73cbb174f5_61.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd73cbb174f5_61.action = .yes ∧ qualification check_cd73cbb174f5_61 e = .yes :=
  review_iff check_cd73cbb174f5_61 e
example : tests check_cd73cbb174f5_61 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第七十五条（节选）　驾驶拼装的机动车或者已达到报废标准的机动车上道路行驶的，公安机关交通管理部门应当予以收缴，强制报废。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cd73cbb174f5_75 : Rule :=
  ⟨"驾驶拼装的机动车或者已达到报废标准的机动车上道路行驶的", "公安机关交通管理部门", "", "予以收缴，强制报废", .duty⟩
theorem rule_cd73cbb174f5_75 (e : Evidence) :
    review check_cd73cbb174f5_75 e = outcome check_cd73cbb174f5_75.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd73cbb174f5_75.context = .yes ∧ e.party check_cd73cbb174f5_75.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd73cbb174f5_75.action = .yes ∧ qualification check_cd73cbb174f5_75 e = .yes :=
  review_iff check_cd73cbb174f5_75 e
example : tests check_cd73cbb174f5_75 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第八十六条（节选）　造成交通事故后逃逸的，由公安机关交通管理部门吊销机动车驾驶证，且终生不得重新取得机动车驾驶证。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cd73cbb174f5_86 : Rule :=
  ⟨"造成交通事故后逃逸的，由公安机关交通管理部门吊销机动车驾驶证，且终生", "本分句依上下文确定的适用主体", "", "重新取得机动车驾驶证", .ban⟩
theorem rule_cd73cbb174f5_86 (e : Evidence) :
    review check_cd73cbb174f5_86 e = outcome check_cd73cbb174f5_86.mode true ↔ e.sameEvent = true ∧
    e.applies check_cd73cbb174f5_86.context = .yes ∧ e.party check_cd73cbb174f5_86.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cd73cbb174f5_86.action = .yes ∧ qualification check_cd73cbb174f5_86 e = .yes :=
  review_iff check_cd73cbb174f5_86 e
example : tests check_cd73cbb174f5_86 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《西藏自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a7da3697a29
原文节选
第十六条（节选）　客运经营者、危险货物运输经营者应当分别为旅客或者危险货物投保承运人责任险。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_0ee86020247a_16 : Rule :=
  ⟨"客运经营者、危险货物运输经营者", "客运经营者、危险货物运输经营者", "分别", "为旅客或者危险货物投保承运人责任险", .duty⟩
theorem rule_0ee86020247a_16 (e : Evidence) :
    review check_0ee86020247a_16 e = outcome check_0ee86020247a_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_0ee86020247a_16.context = .yes ∧ e.party check_0ee86020247a_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0ee86020247a_16.action = .yes ∧ qualification check_0ee86020247a_16 e = .yes :=
  review_iff check_0ee86020247a_16 e
example : tests check_0ee86020247a_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement

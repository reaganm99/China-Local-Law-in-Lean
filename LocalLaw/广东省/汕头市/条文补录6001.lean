import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《汕头市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b58441b161a
原文节选
第二十条（节选）　机关、社会团体、非生产经营活动的事业单位和其他组织在工作和其他活动中，应当控制音量，不得干扰他人。
同案履行及禁止核对
-/
def check_5c10fbd45c80_20 : Rule :=
  ⟨"机关、社会团体、非生产经营活动的事业单位和其他组织在工作和其他活动中，应当", "控制音量", "不得", "干扰他人", .mustNot⟩
theorem rule_5c10fbd45c80_20 (e : Evidence) :
    review check_5c10fbd45c80_20 e = .met ↔ complete check_5c10fbd45c80_20 e :=
  met_iff check_5c10fbd45c80_20 e
example : tests check_5c10fbd45c80_20 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《汕头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8fc4b284e
原文节选
第二十八条（节选）　新建、改建的城市道路照明设施必须符合有关的设计安装规程规定，并积极采用新光源、新技术、新设备及科学的节能方式。
同案两步履行核对
-/
def check_cd6c3d1270a5_28 : Rule :=
  ⟨"新建、改建的城市道路照明设施必须", "符合有关的设计安装规程规定", "并", "积极采用新光源、新技术、新设备及科学的节能方式", .must⟩
theorem rule_cd6c3d1270a5_28 (e : Evidence) :
    review check_cd6c3d1270a5_28 e = .met ↔ complete check_cd6c3d1270a5_28 e :=
  met_iff check_cd6c3d1270a5_28 e
example : tests check_cd6c3d1270a5_28 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《汕头市旅游资源保护和开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c90d2909e3
原文节选
第十七条（节选）　开发古遗址、名人遗迹、历史纪念地、古寺庙建筑、古园林特色建筑等具有历史人文性质的旅游资源，应当保持其特有的历史风貌，不得擅自改建、迁移或者拆除。
同案履行及禁止核对
-/
def check_80080adb45c9_17 : Rule :=
  ⟨"开发古遗址、名人遗迹、历史纪念地、古寺庙建筑、古园林特色建筑等具有历史人文性质的旅游资源，应当", "保持其特有的历史风貌", "不得", "擅自改建、迁移或者拆除", .mustNot⟩
theorem rule_80080adb45c9_17 (e : Evidence) :
    review check_80080adb45c9_17 e = .met ↔ complete check_80080adb45c9_17 e :=
  met_iff check_80080adb45c9_17 e
example : tests check_80080adb45c9_17 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《汕头市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b53c60a2d
原文节选
第四十五条（节选）　公用工程和其他建设工程后于电力设施建设的，与相邻电力设施的间距必须符合相关规范的要求，不得危及电力设施的安全。
同案履行及禁止核对
-/
def check_efe8b96558f0_45 : Rule :=
  ⟨"公用工程和其他建设工程后于电力设施建设的，与相邻电力设施的间距必须", "符合相关规范的要求", "不得", "危及电力设施的安全", .mustNot⟩
theorem rule_efe8b96558f0_45 (e : Evidence) :
    review check_efe8b96558f0_45 e = .met ↔ complete check_efe8b96558f0_45 e :=
  met_iff check_efe8b96558f0_45 e
example : tests check_efe8b96558f0_45 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《汕头市练江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b5459da6441
原文节选
第十四条（节选）　练江流域水污染防治应当落实生态环境分区管控要求，依法实施重点水污染物排放总量控制、水生态环境质量监测、生态环境影响评价、排污许可管理等制度。
并列行动分别核对
-/
def check_1a86ba00de2b_14 : Rule :=
  ⟨"练江流域水污染防治应当", "落实生态环境分区管控要求", "", "依法实施重点水污染物排放总量控制、水生态环境质量监测、生态环境影响评价、排污许可管理等制度", .must⟩
theorem rule_1a86ba00de2b_14 (e : Evidence) :
    review check_1a86ba00de2b_14 e = .met ↔ complete check_1a86ba00de2b_14 e :=
  met_iff check_1a86ba00de2b_14 e
example : tests check_1a86ba00de2b_14 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《汕头市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f76b23590f72
原文节选
第十一条（节选）　大型群众性活动的主办者或者承办者应当将雷电影响因素纳入应急预案，并根据雷电灾害预报预警信息调整活动时间、活动方案或者采取相应的应急处置措施。
同案两步履行核对
-/
def check_07793d49dbc8_11 : Rule :=
  ⟨"大型群众性活动的主办者或者承办者应当", "将雷电影响因素纳入应急预案", "并", "根据雷电灾害预报预警信息调整活动时间、活动方案或者采取相应的应急处置措施", .must⟩
theorem rule_07793d49dbc8_11 (e : Evidence) :
    review check_07793d49dbc8_11 e = .met ↔ complete check_07793d49dbc8_11 e :=
  met_iff check_07793d49dbc8_11 e
example : tests check_07793d49dbc8_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

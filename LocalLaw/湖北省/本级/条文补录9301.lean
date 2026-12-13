import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《湖北省人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f70df2d95
原文节选
第十七条（节选）　拟重点办理的代表建议、批评和意见根据下列情形确定：（一）事关经济社会发展和人民群众普遍关心的重大问题；（二）代表反映比较集中的问题；（三）综合性强、涉及面广、办理难度大的问题；（四）与省人民代表大会常务委员会和省人民政府年度工作重点相一致的问题。
按项核对办理规定
-/
def check_b3036c6a0651_17 : Rule :=
  ⟨"拟重点办理的代表建议、批评和意见根据下列情形确定：", .standard, ["事关经济社会发展和人民群众普遍关心的重大问题", "代表反映比较集中的问题", "综合性强、涉及面广、办理难度大的问题", "与省人民代表大会常务委员会和省人民政府年度工作重点相一致的问题"]⟩
theorem rule_b3036c6a0651_17 (i : Nat) (e : Evidence) :
    review check_b3036c6a0651_17 i e = positive check_b3036c6a0651_17.mode ↔
    e.scope check_b3036c6a0651_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b3036c6a0651_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b3036c6a0651_17 i e
example : tests check_b3036c6a0651_17 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖北省人民代表大会代表约见国家机关负责人办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f995293a50
原文节选
第三条（节选）　代表可以就下列事项提出约见：（一）宪法、法律、法规的实施中存在的问题；（二）本级及上级人民代表大会及其常务委员会决议、决定的执行中存在的问题；（三）全省改革、发展、稳定的重大问题；（四）人民群众普遍关注的热点、难点问题；（五）代表认为确有必要且属于代表履职范围的其他事项。
按项核对可选方式
-/
def check_72a3a43f4e28_3 : Rule :=
  ⟨"代表可以就下列事项提出约见：", .option, ["宪法、法律、法规的实施中存在的问题", "本级及上级人民代表大会及其常务委员会决议、决定的执行中存在的问题", "全省改革、发展、稳定的重大问题", "人民群众普遍关注的热点、难点问题", "代表认为确有必要且属于代表履职范围的其他事项"]⟩
theorem rule_72a3a43f4e28_3 (i : Nat) (e : Evidence) :
    review check_72a3a43f4e28_3 i e = positive check_72a3a43f4e28_3.mode ↔
    e.scope check_72a3a43f4e28_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_72a3a43f4e28_3 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_72a3a43f4e28_3 i e
example : tests check_72a3a43f4e28_3 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第十四条（节选）　主席团第一次会议在主席团成员中推选常务主席若干人、大会各次全体会议的执行主席若干人，并决定下列事项：（一）会议日程；（二）副秘书长的人选；（三）代表提出议案的截止时间；（四）其他需要决定的事项。
按项核对审议与决定事项
-/
def check_84590a6880d3_14 : Rule :=
  ⟨"主席团第一次会议在主席团成员中推选常务主席若干人、大会各次全体会议的执行主席若干人，并决定下列事项：", .agenda, ["会议日程", "副秘书长的人选", "代表提出议案的截止时间", "其他需要决定的事项"]⟩
theorem rule_84590a6880d3_14 (i : Nat) (e : Evidence) :
    review check_84590a6880d3_14 i e = positive check_84590a6880d3_14.mode ↔
    e.scope check_84590a6880d3_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_84590a6880d3_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_84590a6880d3_14 i e
example : tests check_84590a6880d3_14 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖北省价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128045a0545f6
原文节选
第九条（节选）　经营者不得有下列不公平价格行为：（一）强制、变相强制交易相对人接受交易价格或者有偿服务；（二）收取费用与提供商品或者服务质价不符；（三）在标价之外附加不合理费用或者条件以及在订制和取消计费服务时设置不对等条件；（四）将自身义务转嫁给交易相对人并收取费用；（五）未尽告知义务，单方面收取交易相对人费用；（六）法律、法规禁止的其他不公平价格行为。
按项核对明列禁止
-/
def check_6de1381e0511_9 : Rule :=
  ⟨"经营者不得有下列不公平价格行为：", .ban, ["强制、变相强制交易相对人接受交易价格或者有偿服务", "收取费用与提供商品或者服务质价不符", "在标价之外附加不合理费用或者条件以及在订制和取消计费服务时设置不对等条件", "将自身义务转嫁给交易相对人并收取费用", "未尽告知义务，单方面收取交易相对人费用", "法律、法规禁止的其他不公平价格行为"]⟩
theorem rule_6de1381e0511_9 (i : Nat) (e : Evidence) :
    review check_6de1381e0511_9 i e = positive check_6de1381e0511_9.mode ↔
    e.scope check_6de1381e0511_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6de1381e0511_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6de1381e0511_9 i e
example : tests check_6de1381e0511_9 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖北省企业工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1b28b54c8
原文节选
第十二条（节选）　企业工会委员会定期召开会议，讨论或者决定下列事项：（一）贯彻执行会员大会或者会员代表大会决议和上级工会有关决定、工作部署的措施；（二）提交会员大会或者会员代表大会的工作报告、计划、总结和向上级工会的重要请示、报告；（三）根据企业提议和需要，就涉及企业发展、协调劳动关系等重要事项提出建议；（四）向企业提出保障职工权益等事项的重要建议；（五）提出职工学习培训计划、奖励措施等建议，拟定会员活动管理制度；（六）工会经费预算执行及重大财务支出情况；（七）其他应当由工会委员会讨论和决定的事项。
按项核对审议与决定事项
-/
def check_a5e0560f81e7_12 : Rule :=
  ⟨"企业工会委员会定期召开会议，讨论或者决定下列事项：", .agenda, ["贯彻执行会员大会或者会员代表大会决议和上级工会有关决定、工作部署的措施", "提交会员大会或者会员代表大会的工作报告、计划、总结和向上级工会的重要请示、报告", "根据企业提议和需要，就涉及企业发展、协调劳动关系等重要事项提出建议", "向企业提出保障职工权益等事项的重要建议", "提出职工学习培训计划、奖励措施等建议，拟定会员活动管理制度", "工会经费预算执行及重大财务支出情况", "其他应当由工会委员会讨论和决定的事项"]⟩
theorem rule_a5e0560f81e7_12 (i : Nat) (e : Evidence) :
    review check_a5e0560f81e7_12 i e = positive check_a5e0560f81e7_12.mode ↔
    e.scope check_a5e0560f81e7_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a5e0560f81e7_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a5e0560f81e7_12 i e
example : tests check_a5e0560f81e7_12 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖北省企业工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1b28b54c8
原文节选
第三十九条（节选）　企业工会合并、分立、撤销前，其财产、经费应当在上级工会指导下进行审计，并按照下列规定分别处理：（一）工会合并的，其财产、经费归属合并后的工会所有；（二）工会分立的，其财产、经费按照会员人数的比例分配；（三）工会撤销的，其财产、经费由上级工会处置。
按项核对办理要求
-/
def check_a5e0560f81e7_39 : Rule :=
  ⟨"企业工会合并、分立、撤销前，其财产、经费应当在上级工会指导下进行审计，并按照下列规定分别处理：", .duty, ["工会合并的，其财产、经费归属合并后的工会所有", "工会分立的，其财产、经费按照会员人数的比例分配", "工会撤销的，其财产、经费由上级工会处置"]⟩
theorem rule_a5e0560f81e7_39 (i : Nat) (e : Evidence) :
    review check_a5e0560f81e7_39 i e = positive check_a5e0560f81e7_39.mode ↔
    e.scope check_a5e0560f81e7_39.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a5e0560f81e7_39 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a5e0560f81e7_39 i e
example : tests check_a5e0560f81e7_39 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1fbd254cb
原文节选
第二十条（节选）　企业应当建立和完善厂务公开制度，向职工公开下列事项，接受职工的民主监督：（一）除商业秘密外的企业发展规划和生产经营状况；（二）有关职工劳动报酬、劳动安全卫生、保险福利、职工培训等涉及职工切身利益的情况；（三）企业章程和制度；（四）签订、履行劳动合同、集体合同情况；（五）职工奖惩情况；（六）经企业与工会协商确定的其他事项。
按项核对办理要求
-/
def check_b9e68fa0a43b_20 : Rule :=
  ⟨"企业应当建立和完善厂务公开制度，向职工公开下列事项，接受职工的民主监督：", .duty, ["除商业秘密外的企业发展规划和生产经营状况", "有关职工劳动报酬、劳动安全卫生、保险福利、职工培训等涉及职工切身利益的情况", "企业章程和制度", "签订、履行劳动合同、集体合同情况", "职工奖惩情况", "经企业与工会协商确定的其他事项"]⟩
theorem rule_b9e68fa0a43b_20 (i : Nat) (e : Evidence) :
    review check_b9e68fa0a43b_20 i e = positive check_b9e68fa0a43b_20.mode ↔
    e.scope check_b9e68fa0a43b_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b9e68fa0a43b_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b9e68fa0a43b_20 i e
example : tests check_b9e68fa0a43b_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖北省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cba12317ed1
原文节选
第四十二条（节选）　读者应当遵守公共图书馆的下列规定：（一）爱护公共图书馆的文献信息、设施设备，合法合理利用文献信息；（二）妥善保管借阅的文献信息并按照规定期限归还；（三）遵守文明行为规范，服从管理，不得扰乱公共图书馆秩序、影响其他读者；（四）遵守公共图书馆的其他规章制度。
按项核对办理要求
-/
def check_50741d75a530_42 : Rule :=
  ⟨"读者应当遵守公共图书馆的下列规定：", .duty, ["爱护公共图书馆的文献信息、设施设备，合法合理利用文献信息", "妥善保管借阅的文献信息并按照规定期限归还", "遵守文明行为规范，服从管理，不得扰乱公共图书馆秩序、影响其他读者", "遵守公共图书馆的其他规章制度"]⟩
theorem rule_50741d75a530_42 (i : Nat) (e : Evidence) :
    review check_50741d75a530_42 i e = positive check_50741d75a530_42.mode ↔
    e.scope check_50741d75a530_42.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_50741d75a530_42 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_50741d75a530_42 i e
example : tests check_50741d75a530_42 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文节选
第二十七条（节选）　下列土地应当作为调整用地：（一）集体经济组织预留的机动地；（二）集体新增的土地；（三）承包方依法、自愿交回的土地；（四）发包方依法收回的土地；（五）其他依法可用于调整的土地。
按项核对办理要求
-/
def check_5f82e110aae9_27 : Rule :=
  ⟨"下列土地应当作为调整用地：", .duty, ["集体经济组织预留的机动地", "集体新增的土地", "承包方依法、自愿交回的土地", "发包方依法收回的土地", "其他依法可用于调整的土地"]⟩
theorem rule_5f82e110aae9_27 (i : Nat) (e : Evidence) :
    review check_5f82e110aae9_27 i e = positive check_5f82e110aae9_27.mode ↔
    e.scope check_5f82e110aae9_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5f82e110aae9_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5f82e110aae9_27 i e
example : tests check_5f82e110aae9_27 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖北省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb148bd8260fb
原文节选
第十八条（节选）　下列事项必须经农村集体经济组织成员大会或成员代表大会讨论通过：（一）农村集体经济组织年度财务预算、决算；（二）集体资产经营方式的确定和重大变更；（三）重要固定资产购置和重大项目投资；（四）年度收益分配方案；（五）主要资产处分和其他重大事项。
按项核对办理要求
-/
def check_bf2ee9bb75b2_18 : Rule :=
  ⟨"下列事项必须经农村集体经济组织成员大会或成员代表大会讨论通过：", .duty, ["农村集体经济组织年度财务预算、决算", "集体资产经营方式的确定和重大变更", "重要固定资产购置和重大项目投资", "年度收益分配方案", "主要资产处分和其他重大事项"]⟩
theorem rule_bf2ee9bb75b2_18 (i : Nat) (e : Evidence) :
    review check_bf2ee9bb75b2_18 i e = positive check_bf2ee9bb75b2_18.mode ↔
    e.scope check_bf2ee9bb75b2_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bf2ee9bb75b2_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bf2ee9bb75b2_18 i e
example : tests check_bf2ee9bb75b2_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b8b4dd17aa8
原文节选
第九条（节选）　下列规范性文件，应当报送本级人民代表大会常务委员会备案：（一）省、设区的市、自治州人民政府制定的规章以及对规章作出的解释；（二）县级以上人民政府及其办公厅（室）制定的决定、命令、规定、办法、细则、意见、通告等行政规范性文件，以及县级以上人民政府部门和机构冠经本级人民政府同意制定的行政规范性文件；（三）县级以上监察委员会制定或者由其会同有关国家机关制定的规范、指导监察工作的规定、办法、细则、意见等监察规范性文件；（四）县级以上人民法院、人民检察院制定或者由其会同有关国家机关制定的规范、指导审判、检察工作的规定、办法、细则、意见、会议纪要、指引等司法规范性文件；（五）地方性法规、自治条例和单行条例授权制定的配套性规范性文件；（六）其他依法应当报送本级人民代表大会常务委员会备案的规范性文件。
按项核对办理要求
-/
def check_062169a98956_9 : Rule :=
  ⟨"下列规范性文件，应当报送本级人民代表大会常务委员会备案：", .duty, ["省、设区的市、自治州人民政府制定的规章以及对规章作出的解释", "县级以上人民政府及其办公厅（室）制定的决定、命令、规定、办法、细则、意见、通告等行政规范性文件，以及县级以上人民政府部门和机构冠经本级人民政府同意制定的行政规范性文件", "县级以上监察委员会制定或者由其会同有关国家机关制定的规范、指导监察工作的规定、办法、细则、意见等监察规范性文件", "县级以上人民法院、人民检察院制定或者由其会同有关国家机关制定的规范、指导审判、检察工作的规定、办法、细则、意见、会议纪要、指引等司法规范性文件", "地方性法规、自治条例和单行条例授权制定的配套性规范性文件", "其他依法应当报送本级人民代表大会常务委员会备案的规范性文件"]⟩
theorem rule_062169a98956_9 (i : Nat) (e : Evidence) :
    review check_062169a98956_9 i e = positive check_062169a98956_9.mode ↔
    e.scope check_062169a98956_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_062169a98956_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_062169a98956_9 i e
example : tests check_062169a98956_9 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b8b4dd17aa8
原文节选
第十条（节选）　下列规范性文件，应当报送上一级人民代表大会常务委员会备案：（一）设区的市、自治州，县（市、区）人民代表大会及其常务委员会作出的决议、决定等；（二）设区的市、自治州人民政府制定的规章以及对规章作出的解释；（三）乡镇人民代表大会作出的决议、决定等；（四）其他依法应当报送上一级人民代表大会常务委员会备案的规范性文件。
按项核对办理要求
-/
def check_062169a98956_10 : Rule :=
  ⟨"下列规范性文件，应当报送上一级人民代表大会常务委员会备案：", .duty, ["设区的市、自治州，县（市、区）人民代表大会及其常务委员会作出的决议、决定等", "设区的市、自治州人民政府制定的规章以及对规章作出的解释", "乡镇人民代表大会作出的决议、决定等", "其他依法应当报送上一级人民代表大会常务委员会备案的规范性文件"]⟩
theorem rule_062169a98956_10 (i : Nat) (e : Evidence) :
    review check_062169a98956_10 i e = positive check_062169a98956_10.mode ↔
    e.scope check_062169a98956_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_062169a98956_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_062169a98956_10 i e
example : tests check_062169a98956_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖北省合同监督条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177c9d1c7744fd2
原文节选
第十四条（节选）　下列合同采取格式条款的，格式条款提供者应当在合同订立之前，将格式条款文本报核发其营业执照的市场监督管理部门备案：（一）房屋买卖、租赁及居间、委托合同；（二）物业管理、住宅装修装饰合同；（三）旅游合同；（四）供用电、水、热、气合同；（五）有线电视、邮政、电信合同；（六）消费贷款、人身财产保险合同；（七）省人民政府规定应当备案的其他含有格式条款的合同。
按项核对办理要求
-/
def check_9334f90994ee_14 : Rule :=
  ⟨"下列合同采取格式条款的，格式条款提供者应当在合同订立之前，将格式条款文本报核发其营业执照的市场监督管理部门备案：", .duty, ["房屋买卖、租赁及居间、委托合同", "物业管理、住宅装修装饰合同", "旅游合同", "供用电、水、热、气合同", "有线电视、邮政、电信合同", "消费贷款、人身财产保险合同", "省人民政府规定应当备案的其他含有格式条款的合同"]⟩
theorem rule_9334f90994ee_14 (i : Nat) (e : Evidence) :
    review check_9334f90994ee_14 i e = positive check_9334f90994ee_14.mode ↔
    e.scope check_9334f90994ee_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9334f90994ee_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9334f90994ee_14 i e
example : tests check_9334f90994ee_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖北省合同监督条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177c9d1c7744fd2
原文节选
第十七条（节选）　市场监督管理部门和其他有关行政主管部门查处合同违法行为时，在各自的职责范围内，依法可以行使下列职权：（一）询问当事人、利害关系人和证明人；（二）查阅、复制有关的合同、发票、账册、凭证、业务函件和其他有关资料；（三）依法扣留、封存与合同违法行为有关的财物，通知有关单位依法协助办理；（四）法律、法规规定的其他职权。
按项核对明列职责
-/
def check_9334f90994ee_17 : Rule :=
  ⟨"市场监督管理部门和其他有关行政主管部门查处合同违法行为时，在各自的职责范围内，依法可以行使下列职权：", .role, ["询问当事人、利害关系人和证明人", "查阅、复制有关的合同、发票、账册、凭证、业务函件和其他有关资料", "依法扣留、封存与合同违法行为有关的财物，通知有关单位依法协助办理", "法律、法规规定的其他职权"]⟩
theorem rule_9334f90994ee_17 (i : Nat) (e : Evidence) :
    review check_9334f90994ee_17 i e = positive check_9334f90994ee_17.mode ↔
    e.scope check_9334f90994ee_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9334f90994ee_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9334f90994ee_17 i e
example : tests check_9334f90994ee_17 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .notMatched, .notMatched, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖北省土地管理实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857485c1698
原文节选
第八条（节选）　下列土地权属、用途等发生变更的，应当向县以上土地行政主管部门提出土地变更登记申请，由原土地登记机关办理土地变更登记手续：（一）以出让等方式有偿取得土地使用权后又依法转让（包括出售、交换、赠与、继承）、出租、抵押的；（二）依法改变土地用途的；（三）土地使用者名称变更的；（四）法律、法规、规章规定的其它需要办理土地变更登记的。
按项核对办理要求
-/
def check_4631bcea6ac5_8 : Rule :=
  ⟨"下列土地权属、用途等发生变更的，应当向县以上土地行政主管部门提出土地变更登记申请，由原土地登记机关办理土地变更登记手续：", .duty, ["以出让等方式有偿取得土地使用权后又依法转让（包括出售、交换、赠与、继承）、出租、抵押的", "依法改变土地用途的", "土地使用者名称变更的", "法律、法规、规章规定的其它需要办理土地变更登记的"]⟩
theorem rule_4631bcea6ac5_8 (i : Nat) (e : Evidence) :
    review check_4631bcea6ac5_8 i e = positive check_4631bcea6ac5_8.mode ↔
    e.scope check_4631bcea6ac5_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4631bcea6ac5_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4631bcea6ac5_8 i e
example : tests check_4631bcea6ac5_8 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖北省土地管理实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857485c1698
原文节选
第二十八条（节选）　土地利用总体规划确定的建设用地规模范围内的建设用地，按照下列规定办理：（一）市、县土地行政主管部门根据土地利用总体规划、土地利用年度计划和建设用地标准，按照实施城镇规划占用土地的实际需要，提出相应的农用地转用方案、补充耕地方案、征收土地方案，经市、县人民政府同意后分批次逐级上报有批准权的人民政府。（二）有批准权的人民政府按照《土地管理法》、《实施条例》和本实施办法第二十四条、第二十五条的规定批准农用地转用方案、补充耕地方案、征收土地方案后，由上报该方案的市、县人民政府组织实施。（三）市、县土地行政主管部门对具体建设项目用地申请的有关事项进行审查，拟定采用出让、划拨等方式提供国有土地使用权的供地方案，经市、县人民政府同意，按照本实施办法第二十七条的规定报有批准权的人民政府批准后供地。
按项核对办理规定
-/
def check_4631bcea6ac5_28 : Rule :=
  ⟨"土地利用总体规划确定的建设用地规模范围内的建设用地，按照下列规定办理：", .standard, ["市、县土地行政主管部门根据土地利用总体规划、土地利用年度计划和建设用地标准，按照实施城镇规划占用土地的实际需要，提出相应的农用地转用方案、补充耕地方案、征收土地方案，经市、县人民政府同意后分批次逐级上报有批准权的人民政府", "有批准权的人民政府按照《土地管理法》、《实施条例》和本实施办法第二十四条、第二十五条的规定批准农用地转用方案、补充耕地方案、征收土地方案后，由上报该方案的市、县人民政府组织实施", "市、县土地行政主管部门对具体建设项目用地申请的有关事项进行审查，拟定采用出让、划拨等方式提供国有土地使用权的供地方案，经市、县人民政府同意，按照本实施办法第二十七条的规定报有批准权的人民政府批准后供地"]⟩
theorem rule_4631bcea6ac5_28 (i : Nat) (e : Evidence) :
    review check_4631bcea6ac5_28 i e = positive check_4631bcea6ac5_28.mode ↔
    e.scope check_4631bcea6ac5_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4631bcea6ac5_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4631bcea6ac5_28 i e
example : tests check_4631bcea6ac5_28 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖北省土地管理实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857485c1698
原文节选
第三十条（节选）　应当上缴国家、省的部分，按下列规定执行：（一）新增建设用地涉及土地征收的，由省土地行政主管部门在审核土地征收时收取；（二）新增建设用地不涉及土地征收的，由省土地行政主管部门在审核农用地转用或审核用地时收取，也可以由省土地行政主管部门根据新增建设用地面积核定土地有偿使用费后收取。
按项核对办理要求
-/
def check_4631bcea6ac5_30 : Rule :=
  ⟨"应当上缴国家、省的部分，按下列规定执行：", .duty, ["新增建设用地涉及土地征收的，由省土地行政主管部门在审核土地征收时收取", "新增建设用地不涉及土地征收的，由省土地行政主管部门在审核农用地转用或审核用地时收取，也可以由省土地行政主管部门根据新增建设用地面积核定土地有偿使用费后收取"]⟩
theorem rule_4631bcea6ac5_30 (i : Nat) (e : Evidence) :
    review check_4631bcea6ac5_30 i e = positive check_4631bcea6ac5_30.mode ↔
    e.scope check_4631bcea6ac5_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4631bcea6ac5_30 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4631bcea6ac5_30 i e
example : tests check_4631bcea6ac5_30 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文节选
第十条（节选）　宗教团体应当履行以下职能：(一)协助人民政府宣传和贯彻落实法律、法规、规章和政策，教育、引导信教公民爱国守法，弘扬社会主义核心价值观，维护信教公民的合法权益；(二)指导宗教教务，规范教务活动，加强教风建设，制定有关宗教院校、宗教活动场所、宗教教职人员等方面的规章制度并督促落实；(三)从事宗教文化研究，挖掘教义教规中有利于社会和谐、民族团结、时代进步、健康文明的内容，对教义教规作出符合当代中国发展进步要求、符合中华优秀传统文化的阐释，开展宗教思想建设；(四)开展宗教教育培训，培养宗教教职人员；(五)认定、管理宗教教职人员，健全宗教教职人员奖惩和退出机制；(六)法律、法规、规章和章程规定的其他职能。
按项核对明列职责
-/
def check_eb60720ae008_10 : Rule :=
  ⟨"宗教团体应当履行以下职能：", .role, ["协助人民政府宣传和贯彻落实法律、法规、规章和政策，教育、引导信教公民爱国守法，弘扬社会主义核心价值观，维护信教公民的合法权益", "指导宗教教务，规范教务活动，加强教风建设，制定有关宗教院校、宗教活动场所、宗教教职人员等方面的规章制度并督促落实", "从事宗教文化研究，挖掘教义教规中有利于社会和谐、民族团结、时代进步、健康文明的内容，对教义教规作出符合当代中国发展进步要求、符合中华优秀传统文化的阐释，开展宗教思想建设", "开展宗教教育培训，培养宗教教职人员", "认定、管理宗教教职人员，健全宗教教职人员奖惩和退出机制", "法律、法规、规章和章程规定的其他职能"]⟩
theorem rule_eb60720ae008_10 (i : Nat) (e : Evidence) :
    review check_eb60720ae008_10 i e = positive check_eb60720ae008_10.mode ↔
    e.scope check_eb60720ae008_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_eb60720ae008_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_eb60720ae008_10 i e
example : tests check_eb60720ae008_10 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .notMatched, .notMatched, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00bb363052b3
原文节选
第十六条（节选）　各单位应当建立健全下列内部会计控制制度：（一）支票、财务印鉴分开管理；（二）收据、发票领取与使用分开管理；（三）已办理出纳手续的原始凭证加盖“现金收（付）讫”或“银行收（付）讫”等印戳；（四）其他依法应当建立的会计控制制度。
按项核对办理要求
-/
def check_b2205d435db5_16 : Rule :=
  ⟨"各单位应当建立健全下列内部会计控制制度：", .duty, ["支票、财务印鉴分开管理", "收据、发票领取与使用分开管理", "已办理出纳手续的原始凭证加盖“现金收（付）讫”或“银行收（付）讫”等印戳", "其他依法应当建立的会计控制制度"]⟩
theorem rule_b2205d435db5_16 (i : Nat) (e : Evidence) :
    review check_b2205d435db5_16 i e = positive check_b2205d435db5_16.mode ↔
    e.scope check_b2205d435db5_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b2205d435db5_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b2205d435db5_16 i e
example : tests check_b2205d435db5_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128060c5b47ba
原文节选
第五条（节选）　鼓励台湾同胞投资者在本省投资下列项目：（一）公共基础设施建设和能源、稀缺原材料开发项目；（二）先进制造业项目；（三）高新技术项目；（四）农产品深加工项目和农业综合开发项目；（五）企业技术改造项目；（六）资源综合开发利用、再生资源利用以及环境保护项目；（七）现代服务业项目；（八）国家和省鼓励投资的其他项目。
按项核对政策支持
-/
def check_fad502b8d07c_5 : Rule :=
  ⟨"鼓励台湾同胞投资者在本省投资下列项目：", .support, ["公共基础设施建设和能源、稀缺原材料开发项目", "先进制造业项目", "高新技术项目", "农产品深加工项目和农业综合开发项目", "企业技术改造项目", "资源综合开发利用、再生资源利用以及环境保护项目", "现代服务业项目", "国家和省鼓励投资的其他项目"]⟩
theorem rule_fad502b8d07c_5 (i : Nat) (e : Evidence) :
    review check_fad502b8d07c_5 i e = positive check_fad502b8d07c_5.mode ↔
    e.scope check_fad502b8d07c_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fad502b8d07c_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_fad502b8d07c_5 i e
example : tests check_fad502b8d07c_5 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128060c5b47ba
原文节选
第二十五条（节选）　台湾事务办事机构收到投诉后，应当予以登记，并按下列方式处理：（一）对已经或者依法应当通过诉讼、仲裁、行政复议等法定途径解决的，应当告知投诉人依照有关法律、行政法规规定程序向有关机关提出；（二）对属于其他机关或者部门职责范围处理的投诉事项，应当及时转送相关机关或者部门；（三）对重大投诉事项或者投诉事项需要由几个部门共同处理的，可以提请同级人民政府处理或者上一级台湾事务办事机构处理。
按项核对办理要求
-/
def check_fad502b8d07c_25 : Rule :=
  ⟨"台湾事务办事机构收到投诉后，应当予以登记，并按下列方式处理：", .duty, ["对已经或者依法应当通过诉讼、仲裁、行政复议等法定途径解决的，应当告知投诉人依照有关法律、行政法规规定程序向有关机关提出", "对属于其他机关或者部门职责范围处理的投诉事项，应当及时转送相关机关或者部门", "对重大投诉事项或者投诉事项需要由几个部门共同处理的，可以提请同级人民政府处理或者上一级台湾事务办事机构处理"]⟩
theorem rule_fad502b8d07c_25 (i : Nat) (e : Evidence) :
    review check_fad502b8d07c_25 i e = positive check_fad502b8d07c_25.mode ↔
    e.scope check_fad502b8d07c_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fad502b8d07c_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_fad502b8d07c_25 i e
example : tests check_fad502b8d07c_25 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128692a9927cc
原文节选
第十九条（节选）　常务委员会对计划执行情况的报告，重点审查下列内容：（一）国民经济和社会发展主要计划目标实现情况；（二）对本行政区域经济社会发展有重大影响的事项、重大建设项目（含政府投资的重点项目）以及本级预算内固定资产投资计划的执行情况；（三）本级人民代表大会关于批准计划的决议的执行情况。
按项核对审议与决定事项
-/
def check_7398f4c8ec8c_19 : Rule :=
  ⟨"常务委员会对计划执行情况的报告，重点审查下列内容：", .agenda, ["国民经济和社会发展主要计划目标实现情况", "对本行政区域经济社会发展有重大影响的事项、重大建设项目（含政府投资的重点项目）以及本级预算内固定资产投资计划的执行情况", "本级人民代表大会关于批准计划的决议的执行情况"]⟩
theorem rule_7398f4c8ec8c_19 (i : Nat) (e : Evidence) :
    review check_7398f4c8ec8c_19 i e = positive check_7398f4c8ec8c_19.mode ↔
    e.scope check_7398f4c8ec8c_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7398f4c8ec8c_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7398f4c8ec8c_19 i e
example : tests check_7398f4c8ec8c_19 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a96c4448
原文节选
第十七条（节选）　有违反国家通用语言文字法和本办法行为的，分别按下列规定处理：（一）国家机关、学校和其他教育机构、新闻媒体、出版单位以及公共服务行业不遵守普通话和规范汉字使用规定的，由县级以上人民政府语言文字工作部门下发整改通知书，限期改正，逾期不改的，对主要负责人和直接责任人员予以通报批评；（二）商号、店名、企业名称及其他公共场所的用字不符合国家规范的，由有关行政管理部门责令改正；（三）广告用语用字不符合规定的，由工商行政管理部门责令改正或者停止发布；（四）商标、商品的包装及说明、信息技术产品的用语用字不符合国家规范和标准的，由有关行政管理部门责令改正或者停止销售。
按项核对办理规定
-/
def check_bedfb3cb109e_17 : Rule :=
  ⟨"有违反国家通用语言文字法和本办法行为的，分别按下列规定处理：", .standard, ["国家机关、学校和其他教育机构、新闻媒体、出版单位以及公共服务行业不遵守普通话和规范汉字使用规定的，由县级以上人民政府语言文字工作部门下发整改通知书，限期改正，逾期不改的，对主要负责人和直接责任人员予以通报批评", "商号、店名、企业名称及其他公共场所的用字不符合国家规范的，由有关行政管理部门责令改正", "广告用语用字不符合规定的，由工商行政管理部门责令改正或者停止发布", "商标、商品的包装及说明、信息技术产品的用语用字不符合国家规范和标准的，由有关行政管理部门责令改正或者停止销售"]⟩
theorem rule_bedfb3cb109e_17 (i : Nat) (e : Evidence) :
    review check_bedfb3cb109e_17 i e = positive check_bedfb3cb109e_17.mode ↔
    e.scope check_bedfb3cb109e_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bedfb3cb109e_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bedfb3cb109e_17 i e
example : tests check_bedfb3cb109e_17 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f2c6b77283d
原文节选
第八条（节选）　经批准回本省定居的华侨，各级人民政府和有关部门应当按照下列规定给予安置：（一）对回本省定居的华侨科技人员，凡未达到退休年龄的，应当根据本人专长和双向选择的原则优先安置；（二）对出境定居不满1年复归，出境前有工作单位且出境时办理了离职手续的，原工作单位或原工作单位的上一级主管部门应当负责安置；（三）对回到农村定居、从事农业生产的，当地人民政府应当为其生产和生活提供方便；（四）对其他回省定居的，其居住地人民政府应当妥善安置。
按项核对办理要求
-/
def check_51376753f2ce_8 : Rule :=
  ⟨"经批准回本省定居的华侨，各级人民政府和有关部门应当按照下列规定给予安置：", .duty, ["对回本省定居的华侨科技人员，凡未达到退休年龄的，应当根据本人专长和双向选择的原则优先安置", "对出境定居不满1年复归，出境前有工作单位且出境时办理了离职手续的，原工作单位或原工作单位的上一级主管部门应当负责安置", "对回到农村定居、从事农业生产的，当地人民政府应当为其生产和生活提供方便", "对其他回省定居的，其居住地人民政府应当妥善安置"]⟩
theorem rule_51376753f2ce_8 (i : Nat) (e : Evidence) :
    review check_51376753f2ce_8 i e = positive check_51376753f2ce_8.mode ↔
    e.scope check_51376753f2ce_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_51376753f2ce_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_51376753f2ce_8 i e
example : tests check_51376753f2ce_8 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb133239e5c8f
原文节选
第七条（节选）　文物保护单位保护范围和建设控制地带内的下列要素应当予以保护：（一）组成文物保护单位的各单体建筑物、构筑物、附属建筑、古建筑构件、碑刻、墓葬、遗址、古树名木；（二）附着于文物保护单位与其同期或者后期添加的、确有保存意义的雕塑、装饰、题记、加固或者改建物；（三）建设控制地带以内与文物保护单位相关的历史建筑物、纪念建筑物、街区及其他人文和自然环境风貌等。
按项核对办理要求
-/
def check_803b2cd5f430_7 : Rule :=
  ⟨"文物保护单位保护范围和建设控制地带内的下列要素应当予以保护：", .duty, ["组成文物保护单位的各单体建筑物、构筑物、附属建筑、古建筑构件、碑刻、墓葬、遗址、古树名木", "附着于文物保护单位与其同期或者后期添加的、确有保存意义的雕塑、装饰、题记、加固或者改建物", "建设控制地带以内与文物保护单位相关的历史建筑物、纪念建筑物、街区及其他人文和自然环境风貌等"]⟩
theorem rule_803b2cd5f430_7 (i : Nat) (e : Evidence) :
    review check_803b2cd5f430_7 i e = positive check_803b2cd5f430_7.mode ↔
    e.scope check_803b2cd5f430_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_803b2cd5f430_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_803b2cd5f430_7 i e
example : tests check_803b2cd5f430_7 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487ad84c15aae
原文节选
第三十条（节选）　县级以上人民政府应当对接受教育的残疾人给予下列扶助：（一）对贫困残疾儿童接受普惠性学前教育给予资助和生活补助；（二）对特殊教育学校寄宿的贫困残疾学生，纳入学校所在地城镇居民最低生活保障范围；（三）逐步提高农村义务教育阶段特殊教育班和随班就读寄宿残疾学生生活补助标准；（四）对普通高中就读的残疾学生或者纳入最低生活保障范围的残疾人家庭的普通高中学生，依照有关规定发放助学补助；（五）对普通中等职业学校就读的残疾学生减免学费或者给予生活补助；（六）对普通高等学校就读的贫困残疾学生给予生活补助。
按项核对办理要求
-/
def check_b335d74bc9ca_30 : Rule :=
  ⟨"县级以上人民政府应当对接受教育的残疾人给予下列扶助：", .duty, ["对贫困残疾儿童接受普惠性学前教育给予资助和生活补助", "对特殊教育学校寄宿的贫困残疾学生，纳入学校所在地城镇居民最低生活保障范围", "逐步提高农村义务教育阶段特殊教育班和随班就读寄宿残疾学生生活补助标准", "对普通高中就读的残疾学生或者纳入最低生活保障范围的残疾人家庭的普通高中学生，依照有关规定发放助学补助", "对普通中等职业学校就读的残疾学生减免学费或者给予生活补助", "对普通高等学校就读的贫困残疾学生给予生活补助"]⟩
theorem rule_b335d74bc9ca_30 (i : Nat) (e : Evidence) :
    review check_b335d74bc9ca_30 i e = positive check_b335d74bc9ca_30.mode ↔
    e.scope check_b335d74bc9ca_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b335d74bc9ca_30 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b335d74bc9ca_30 i e
example : tests check_b335d74bc9ca_30 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da5c257e67
原文节选
第十三条（节选）　水土保持方案经批准后，生产建设项目有下列重大变化的，生产建设单位应当依法补充或者修改水土保持方案，并报原审批机关批准：（一）改变生产建设项目地点的；（二）征占地面积或者挖填土石方总量超过原批准方案的百分之三十的；（三）公路、铁路以及供电、供气、供油、供排水等线型项目，线路横向变更二百米以上并且变更超过原批准方案的百分之三十的；（四）其他依法需要补充或者修改水土保持方案的。
按项核对办理要求
-/
def check_278d154d3bcf_13 : Rule :=
  ⟨"水土保持方案经批准后，生产建设项目有下列重大变化的，生产建设单位应当依法补充或者修改水土保持方案，并报原审批机关批准：", .duty, ["改变生产建设项目地点的", "征占地面积或者挖填土石方总量超过原批准方案的百分之三十的", "公路、铁路以及供电、供气、供油、供排水等线型项目，线路横向变更二百米以上并且变更超过原批准方案的百分之三十的", "其他依法需要补充或者修改水土保持方案的"]⟩
theorem rule_278d154d3bcf_13 (i : Nat) (e : Evidence) :
    review check_278d154d3bcf_13 i e = positive check_278d154d3bcf_13.mode ↔
    e.scope check_278d154d3bcf_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_278d154d3bcf_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_278d154d3bcf_13 i e
example : tests check_278d154d3bcf_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bd5d8ae811226
原文节选
第二十五条（节选）　烟草专卖行政主管部门查处违反烟草专卖法律法规的案件时，可以行使下列职权：（一）询问违法案件的当事人、嫌疑人和证人；（二）检查违法案件当事人的经营场所，依法对违法生产或者经营的烟草专卖品进行处理；（三）查阅、复制与违法活动有关的合同、发票、账册、单据、记录、文件、业务函电和其他资料。
按项核对明列职责
-/
def check_2ebef7767791_25 : Rule :=
  ⟨"烟草专卖行政主管部门查处违反烟草专卖法律法规的案件时，可以行使下列职权：", .role, ["询问违法案件的当事人、嫌疑人和证人", "检查违法案件当事人的经营场所，依法对违法生产或者经营的烟草专卖品进行处理", "查阅、复制与违法活动有关的合同、发票、账册、单据、记录、文件、业务函电和其他资料"]⟩
theorem rule_2ebef7767791_25 (i : Nat) (e : Evidence) :
    review check_2ebef7767791_25 i e = positive check_2ebef7767791_25.mode ↔
    e.scope check_2ebef7767791_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2ebef7767791_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2ebef7767791_25 i e
example : tests check_2ebef7767791_25 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .notMatched, .notMatched, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286147e02062
原文节选
第二十条（节选）　举行集会、游行、示威，有下列情形之一的，主管机关应当予以制止：（一）未依法申请或者申请未获许可的；（二）未按照主管机关许可的目的、方式、标语、口号、起止时间、地点、路线进行的；（三）在进行中出现危害公共安全或者严重破坏社会秩序情况的。
按项核对择一事由
-/
def check_f5ce9bba9c43_20 : Rule :=
  ⟨"举行集会、游行、示威，有下列情形之一的，主管机关应当予以制止：", .trigger, ["未依法申请或者申请未获许可的", "未按照主管机关许可的目的、方式、标语、口号、起止时间、地点、路线进行的", "在进行中出现危害公共安全或者严重破坏社会秩序情况的"]⟩
theorem rule_f5ce9bba9c43_20 (i : Nat) (e : Evidence) :
    review check_f5ce9bba9c43_20 i e = positive check_f5ce9bba9c43_20.mode ↔
    e.scope check_f5ce9bba9c43_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f5ce9bba9c43_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f5ce9bba9c43_20 i e
example : tests check_f5ce9bba9c43_20 =
    [.badIndex, .badIndex, .reasonMatch, .reasonMatch, .notMatched, .notMatched, .reasonMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖北省抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d340da45b6
原文节选
第十二条（节选）　发生严重干旱或者特大干旱，采取本条例第十一条规定的措施仍不足以应对时，县级以上人民政府可以采取与干旱可能造成的危害程度和范围相适应的下列措施：（一）压减生产供水指标；（二）限制或暂停高耗水行业用水；（三）限制或者暂停排放工业污水；（四）暂停建设项目新增取水许可审批；（五）缩小农业供水范围或者减少农业供水量；（六）限时或者限量供应城乡居民生活用水，保障基本生活用水。
按项核对可选方式
-/
def check_1adf542f1ca6_12 : Rule :=
  ⟨"发生严重干旱或者特大干旱，采取本条例第十一条规定的措施仍不足以应对时，县级以上人民政府可以采取与干旱可能造成的危害程度和范围相适应的下列措施：", .option, ["压减生产供水指标", "限制或暂停高耗水行业用水", "限制或者暂停排放工业污水", "暂停建设项目新增取水许可审批", "缩小农业供水范围或者减少农业供水量", "限时或者限量供应城乡居民生活用水，保障基本生活用水"]⟩
theorem rule_1adf542f1ca6_12 (i : Nat) (e : Evidence) :
    review check_1adf542f1ca6_12 i e = positive check_1adf542f1ca6_12.mode ↔
    e.scope check_1adf542f1ca6_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1adf542f1ca6_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1adf542f1ca6_12 i e
example : tests check_1adf542f1ca6_12 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖北省林业管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d37cb345b9
原文节选
第二十六条（节选）　采伐林木，必须遵守《森林法》、《实施条例》和以下规定：（一）国家和省规定保护的天然起源林和珍稀林木，严禁采伐；（二）坡度为四十五度以上坡地的林木，严格控制皆伐；（三）皆伐林木可能影响区域环境的，应当征求生态环境主管部门意见。
按项核对办理要求
-/
def check_f689939c800a_26 : Rule :=
  ⟨"采伐林木，必须遵守《森林法》、《实施条例》和以下规定：", .duty, ["国家和省规定保护的天然起源林和珍稀林木，严禁采伐", "坡度为四十五度以上坡地的林木，严格控制皆伐", "皆伐林木可能影响区域环境的，应当征求生态环境主管部门意见"]⟩
theorem rule_f689939c800a_26 (i : Nat) (e : Evidence) :
    review check_f689939c800a_26 i e = positive check_f689939c800a_26.mode ↔
    e.scope check_f689939c800a_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f689939c800a_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f689939c800a_26 i e
example : tests check_f689939c800a_26 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖北省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181612ab9a60399
原文节选
第九条（节选）　涉案财物价格认定应当按照下列程序进行：（一）提出机关提出协助申请；（二）县级以上人民政府价格主管部门受理；（三）县级以上人民政府价格主管部门对涉案财物调查、勘验、测算、论证；（四）县级以上人民政府价格主管部门出具价格认定结论书并送达提出机关。
按项核对办理要求
-/
def check_b5ad06b48b6d_9 : Rule :=
  ⟨"涉案财物价格认定应当按照下列程序进行：", .duty, ["提出机关提出协助申请", "县级以上人民政府价格主管部门受理", "县级以上人民政府价格主管部门对涉案财物调查、勘验、测算、论证", "县级以上人民政府价格主管部门出具价格认定结论书并送达提出机关"]⟩
theorem rule_b5ad06b48b6d_9 (i : Nat) (e : Evidence) :
    review check_b5ad06b48b6d_9 i e = positive check_b5ad06b48b6d_9.mode ↔
    e.scope check_b5ad06b48b6d_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b5ad06b48b6d_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b5ad06b48b6d_9 i e
example : tests check_b5ad06b48b6d_9 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文节选
第十二条（节选）　新建住宅的，建设单位应当按照下列要求在物业区域内配置物业服务用房：（一）不低于总建筑面积千分之二，且最少不低于一百平方米；（二）应当具备通水、通电、通信、采光、通风等基本使用功能和办公条件，配置独立合格的水、电等计量装置。
按项核对办理要求
-/
def check_298c3d502484_12 : Rule :=
  ⟨"新建住宅的，建设单位应当按照下列要求在物业区域内配置物业服务用房：", .duty, ["不低于总建筑面积千分之二，且最少不低于一百平方米", "应当具备通水、通电、通信、采光、通风等基本使用功能和办公条件，配置独立合格的水、电等计量装置"]⟩
theorem rule_298c3d502484_12 (i : Nat) (e : Evidence) :
    review check_298c3d502484_12 i e = positive check_298c3d502484_12.mode ↔
    e.scope check_298c3d502484_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_298c3d502484_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_298c3d502484_12 i e
example : tests check_298c3d502484_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文节选
第二十四条（节选）　业主大会会议讨论决定下列事项：（一）制定和修改业主公约或者管理规约、业主大会议事规则、业主委员会选举办法、业主委员会工作规则；（二）选举业主委员会、更换业主委员会委员或者撤销业主委员会委员职务；（三）选聘、续聘和解聘物业服务企业或者决定自行管理物业；（四）审议业主委员会提交的物业服务合同草案；（五）依法筹集、管理、使用住宅专项维修资金；（六）改建、重建共有建筑物及其附属设施；（七）改变共有部分的用途；（八）共用部位、共用设施设备经营的方式和所得收益的管理、分配、使用；（九）业主大会、业主委员会工作经费的筹集、管理、使用，以及业主委员会委员津贴的来源、支付标准；（十）改变或者撤销业主委员会作出的决定；（十一）法律、法规规定应当由业主共同决定的其他事项。
按项核对审议与决定事项
-/
def check_298c3d502484_24 : Rule :=
  ⟨"业主大会会议讨论决定下列事项：", .agenda, ["制定和修改业主公约或者管理规约、业主大会议事规则、业主委员会选举办法、业主委员会工作规则", "选举业主委员会、更换业主委员会委员或者撤销业主委员会委员职务", "选聘、续聘和解聘物业服务企业或者决定自行管理物业", "审议业主委员会提交的物业服务合同草案", "依法筹集、管理、使用住宅专项维修资金", "改建、重建共有建筑物及其附属设施", "改变共有部分的用途", "共用部位、共用设施设备经营的方式和所得收益的管理、分配、使用", "业主大会、业主委员会工作经费的筹集、管理、使用，以及业主委员会委员津贴的来源、支付标准", "改变或者撤销业主委员会作出的决定", "法律、法规规定应当由业主共同决定的其他事项"]⟩
theorem rule_298c3d502484_24 (i : Nat) (e : Evidence) :
    review check_298c3d502484_24 i e = positive check_298c3d502484_24.mode ↔
    e.scope check_298c3d502484_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_298c3d502484_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_298c3d502484_24 i e
example : tests check_298c3d502484_24 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖北省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ee52b4f3f
原文节选
第三十七条（节选）　电力设施与农作物、林木相互妨碍时，按照下列规定处理：（一）新建、改建或者扩建电力设施作业中，损害农作物或者林木的，电力设施建设单位应当与其所有人或者管理人达成协议，并按照国家和省有关规定给予一次性补偿。（二）在既有电力设施保护区内新种植或者自然生长的林木，可能危及电力设施安全的，电力设施所有人、管理人应当依法及时予以修剪或者砍伐，不予补偿。
按项核对办理规定
-/
def check_1bdfdbe77caf_37 : Rule :=
  ⟨"电力设施与农作物、林木相互妨碍时，按照下列规定处理：", .standard, ["新建、改建或者扩建电力设施作业中，损害农作物或者林木的，电力设施建设单位应当与其所有人或者管理人达成协议，并按照国家和省有关规定给予一次性补偿", "在既有电力设施保护区内新种植或者自然生长的林木，可能危及电力设施安全的，电力设施所有人、管理人应当依法及时予以修剪或者砍伐，不予补偿"]⟩
theorem rule_1bdfdbe77caf_37 (i : Nat) (e : Evidence) :
    review check_1bdfdbe77caf_37 i e = positive check_1bdfdbe77caf_37.mode ↔
    e.scope check_1bdfdbe77caf_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1bdfdbe77caf_37 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1bdfdbe77caf_37 i e
example : tests check_1bdfdbe77caf_37 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖北省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ee52b4f3f
原文节选
第四十六条（节选）　电力行政执法人员依法履行职责时，可以行使下列职权：（一）检查电力设施安全及用户用电情况；（二）查阅、复制必要的资料，询问有关人员；（三）依法收集相关证据；（四）法律、法规规定的其他职权。
按项核对明列职责
-/
def check_1bdfdbe77caf_46 : Rule :=
  ⟨"电力行政执法人员依法履行职责时，可以行使下列职权：", .role, ["检查电力设施安全及用户用电情况", "查阅、复制必要的资料，询问有关人员", "依法收集相关证据", "法律、法规规定的其他职权"]⟩
theorem rule_1bdfdbe77caf_46 (i : Nat) (e : Evidence) :
    review check_1bdfdbe77caf_46 i e = positive check_1bdfdbe77caf_46.mode ↔
    e.scope check_1bdfdbe77caf_46.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1bdfdbe77caf_46 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1bdfdbe77caf_46 i e
example : tests check_1bdfdbe77caf_46 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .notMatched, .notMatched, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖北省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01961492d5bd53fc
原文节选
第三十五条（节选）　既有住宅加装电梯所需资金，可以通过下列途径筹集：（一）加装电梯业主协商分摊；（二）使用符合条件的财政补贴；（三）使用符合规定的住房公积金等资金；（四）社会投资、社会捐赠等其他合法资金。
按项核对可选方式
-/
def check_12ea15f0c5c4_35 : Rule :=
  ⟨"既有住宅加装电梯所需资金，可以通过下列途径筹集：", .option, ["加装电梯业主协商分摊", "使用符合条件的财政补贴", "使用符合规定的住房公积金等资金", "社会投资、社会捐赠等其他合法资金"]⟩
theorem rule_12ea15f0c5c4_35 (i : Nat) (e : Evidence) :
    review check_12ea15f0c5c4_35 i e = positive check_12ea15f0c5c4_35.mode ↔
    e.scope check_12ea15f0c5c4_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_12ea15f0c5c4_35 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_12ea15f0c5c4_35 i e
example : tests check_12ea15f0c5c4_35 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖北省畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cfba074587
原文节选
第十四条（节选）　禁止在下列区域内建设畜禽养殖场：（一）饮用水水源保护区、风景名胜区；（二）自然保护区的核心区和缓冲区；（三）城镇居民区、文化教育科学研究区等人口集中区域；（四）法律、法规规定的其他禁止养殖区域。
按项核对明列禁止
-/
def check_84aaa05e14de_14 : Rule :=
  ⟨"禁止在下列区域内建设畜禽养殖场：", .ban, ["饮用水水源保护区、风景名胜区", "自然保护区的核心区和缓冲区", "城镇居民区、文化教育科学研究区等人口集中区域", "法律、法规规定的其他禁止养殖区域"]⟩
theorem rule_84aaa05e14de_14 (i : Nat) (e : Evidence) :
    review check_84aaa05e14de_14 i e = positive check_84aaa05e14de_14.mode ↔
    e.scope check_84aaa05e14de_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_84aaa05e14de_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_84aaa05e14de_14 i e
example : tests check_84aaa05e14de_14 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖北省种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019058f87a5c136d
原文节选
第八条（节选）　县级以上人民政府农业农村、林业主管部门对下列种质资源应当重点收集并加强保护：（一）列入国家和省重点保护天然种质资源目录的；（二）珍稀、濒危的；（三）本省特有和地方特色农作物种质资源、乡土树种；（四）其他需要重点收集和保护的。
按项核对办理要求
-/
def check_359a14a5b043_8 : Rule :=
  ⟨"县级以上人民政府农业农村、林业主管部门对下列种质资源应当重点收集并加强保护：", .duty, ["列入国家和省重点保护天然种质资源目录的", "珍稀、濒危的", "本省特有和地方特色农作物种质资源、乡土树种", "其他需要重点收集和保护的"]⟩
theorem rule_359a14a5b043_8 (i : Nat) (e : Evidence) :
    review check_359a14a5b043_8 i e = positive check_359a14a5b043_8.mode ↔
    e.scope check_359a14a5b043_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_359a14a5b043_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_359a14a5b043_8 i e
example : tests check_359a14a5b043_8 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖北省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c814d377206
原文节选
第十二条（节选）　县级以上人民政府应当按照下列规定，加强老年教育机构建设，合理布局教育服务网络，扩大老年教育资源供给：（一）市（州）、县（市）应当至少建设一所老年大学；（二）各级开放大学应当面向社会提供老年教育服务，支持开放大学举办老年开放大学；（三）支持具备条件的乡镇（街道）、村（社区）设立老年学校、老年学习点；（四）支持高等学校、中等职业学校结合学校特色面向社会提供老年教育服务。
按项核对办理要求
-/
def check_f8543bf344ec_12 : Rule :=
  ⟨"县级以上人民政府应当按照下列规定，加强老年教育机构建设，合理布局教育服务网络，扩大老年教育资源供给：", .duty, ["市（州）、县（市）应当至少建设一所老年大学", "各级开放大学应当面向社会提供老年教育服务，支持开放大学举办老年开放大学", "支持具备条件的乡镇（街道）、村（社区）设立老年学校、老年学习点", "支持高等学校、中等职业学校结合学校特色面向社会提供老年教育服务"]⟩
theorem rule_f8543bf344ec_12 (i : Nat) (e : Evidence) :
    review check_f8543bf344ec_12 i e = positive check_f8543bf344ec_12.mode ↔
    e.scope check_f8543bf344ec_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f8543bf344ec_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f8543bf344ec_12 i e
example : tests check_f8543bf344ec_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d25b8e51cb
原文节选
第二十九条（节选）　县级以上人民政府通过水价调节、财政补助、税收优惠等方式支持下列节约用水项目、活动：（一）节水型社会示范区和节水载体示范建设；（二）节水技术、工艺、设备和产品的研发、推广和应用；（三）水平衡测试和节水技术改造；（四）非常规水源开发利用；（五）其他节约用水项目、活动。
按项核对政策支持
-/
def check_bc94d2a8ca32_29 : Rule :=
  ⟨"县级以上人民政府通过水价调节、财政补助、税收优惠等方式支持下列节约用水项目、活动：", .support, ["节水型社会示范区和节水载体示范建设", "节水技术、工艺、设备和产品的研发、推广和应用", "水平衡测试和节水技术改造", "非常规水源开发利用", "其他节约用水项目、活动"]⟩
theorem rule_bc94d2a8ca32_29 (i : Nat) (e : Evidence) :
    review check_bc94d2a8ca32_29 i e = positive check_bc94d2a8ca32_29.mode ↔
    e.scope check_bc94d2a8ca32_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bc94d2a8ca32_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bc94d2a8ca32_29 i e
example : tests check_bc94d2a8ca32_29 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖北省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d2ec61c6a
原文节选
第十四条（节选）　行政执法应当有下列依据：（一）宪法；（二）法律；（三）行政法规；（四）地方性法规和自治条例、单行条例；（五）国务院部门规章和省人民政府及设区的市、自治州人民政府的规章。
按项核对办理要求
-/
def check_5c25e84629db_14 : Rule :=
  ⟨"行政执法应当有下列依据：", .duty, ["宪法", "法律", "行政法规", "地方性法规和自治条例、单行条例", "国务院部门规章和省人民政府及设区的市、自治州人民政府的规章"]⟩
theorem rule_5c25e84629db_14 (i : Nat) (e : Evidence) :
    review check_5c25e84629db_14 i e = positive check_5c25e84629db_14.mode ↔
    e.scope check_5c25e84629db_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5c25e84629db_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5c25e84629db_14 i e
example : tests check_5c25e84629db_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖北省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d2ec61c6a
原文节选
第三十三条（节选）　行政执法机关及其行政执法人员不得有下列不履行法定职责的行为：（一）对公民、法人或者其他组织提出的有关申请、投诉和举报应当受理而不受理或者受理后不及时处理；（二）应当履行现场管理职责而不及时履行或者无故拖延；（三）应当保护公民、法人或者其他组织的人身权、财产权及其他权利而不予保护；（四）应当立案、查处、执行和撤案而未依法办理；（五）应当举行听证而不举行听证；（六）应当移送司法机关查处的案件而不予移送；（七）法律、法规、规章规定其他应当作为而不作为。
按项核对明列禁止
-/
def check_5c25e84629db_33 : Rule :=
  ⟨"行政执法机关及其行政执法人员不得有下列不履行法定职责的行为：", .ban, ["对公民、法人或者其他组织提出的有关申请、投诉和举报应当受理而不受理或者受理后不及时处理", "应当履行现场管理职责而不及时履行或者无故拖延", "应当保护公民、法人或者其他组织的人身权、财产权及其他权利而不予保护", "应当立案、查处、执行和撤案而未依法办理", "应当举行听证而不举行听证", "应当移送司法机关查处的案件而不予移送", "法律、法规、规章规定其他应当作为而不作为"]⟩
theorem rule_5c25e84629db_33 (i : Nat) (e : Evidence) :
    review check_5c25e84629db_33 i e = positive check_5c25e84629db_33.mode ↔
    e.scope check_5c25e84629db_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5c25e84629db_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5c25e84629db_33 i e
example : tests check_5c25e84629db_33 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖北省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019614a170082641
原文节选
第十一条（节选）　集体协商双方可以就下列事项进行平等协商，签订工资专项集体合同：（一）劳动定额与工时工价标准；（二）工资标准、工资分配形式、最低工资和工资支付办法；（三）年度工资总额和职工年度平均工资水平及其调整幅度；（四）加班、加点工资及津贴、补贴标准和奖金分配办法；（五）工资调整办法；（六）试用期、病假、事假、休假等期间的工资待遇；（七）特殊情况下职工工资（生活费）支付办法；（八）技术工人薪酬激励；（九）双方需要协商的其他事项。
按项核对可选方式
-/
def check_a22c73038ed0_11 : Rule :=
  ⟨"集体协商双方可以就下列事项进行平等协商，签订工资专项集体合同：", .option, ["劳动定额与工时工价标准", "工资标准、工资分配形式、最低工资和工资支付办法", "年度工资总额和职工年度平均工资水平及其调整幅度", "加班、加点工资及津贴、补贴标准和奖金分配办法", "工资调整办法", "试用期、病假、事假、休假等期间的工资待遇", "特殊情况下职工工资（生活费）支付办法", "技术工人薪酬激励", "双方需要协商的其他事项"]⟩
theorem rule_a22c73038ed0_11 (i : Nat) (e : Evidence) :
    review check_a22c73038ed0_11 i e = positive check_a22c73038ed0_11.mode ↔
    e.scope check_a22c73038ed0_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a22c73038ed0_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a22c73038ed0_11 i e
example : tests check_a22c73038ed0_11 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖北省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019614a170082641
原文节选
第十三条（节选）　集体协商双方可以就下列事项进行平等协商，签订女职工权益保护专项集体合同：（一）女职工禁忌从事的劳动；（二）女职工的教育和培训；（三）女职工的经期、孕期、产期、哺乳期的劳动保护和待遇；（四）女职工定期健康检查和妇科病普查；（五）女职工计划生育方面的待遇；（六）双方需要协商的其他事项。
按项核对可选方式
-/
def check_a22c73038ed0_13 : Rule :=
  ⟨"集体协商双方可以就下列事项进行平等协商，签订女职工权益保护专项集体合同：", .option, ["女职工禁忌从事的劳动", "女职工的教育和培训", "女职工的经期、孕期、产期、哺乳期的劳动保护和待遇", "女职工定期健康检查和妇科病普查", "女职工计划生育方面的待遇", "双方需要协商的其他事项"]⟩
theorem rule_a22c73038ed0_13 (i : Nat) (e : Evidence) :
    review check_a22c73038ed0_13 i e = positive check_a22c73038ed0_13.mode ↔
    e.scope check_a22c73038ed0_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a22c73038ed0_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a22c73038ed0_13 i e
example : tests check_a22c73038ed0_13 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖北省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019614a170082641
原文节选
第十四条（节选）　签订区域性集体合同的集体协商双方，可以就下列事项进行平等协商：（一）本区域的最低工资标准；（二）本区域工资调整幅度；（三）本区域劳动安全卫生标准；（四）本区域的女职工劳动保护待遇；（五）需要协商的其他事项。
按项核对可选方式
-/
def check_a22c73038ed0_14 : Rule :=
  ⟨"签订区域性集体合同的集体协商双方，可以就下列事项进行平等协商：", .option, ["本区域的最低工资标准", "本区域工资调整幅度", "本区域劳动安全卫生标准", "本区域的女职工劳动保护待遇", "需要协商的其他事项"]⟩
theorem rule_a22c73038ed0_14 (i : Nat) (e : Evidence) :
    review check_a22c73038ed0_14 i e = positive check_a22c73038ed0_14.mode ↔
    e.scope check_a22c73038ed0_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a22c73038ed0_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a22c73038ed0_14 i e
example : tests check_a22c73038ed0_14 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖北省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019614a170082641
原文节选
第十五条（节选）　签订行业性集体合同的集体协商双方，可以就下列事项进行平等协商：（一）本行业的最低工资标准；（二）本行业工资调整幅度；（三）本行业同类工种的定额标准；（四）本行业各工种、岗位的劳动安全卫生标准；（五）本行业的女职工劳动保护待遇；（六）本行业各工种、岗位的职工培训制度；（七）需要协商的其他事项。
按项核对可选方式
-/
def check_a22c73038ed0_15 : Rule :=
  ⟨"签订行业性集体合同的集体协商双方，可以就下列事项进行平等协商：", .option, ["本行业的最低工资标准", "本行业工资调整幅度", "本行业同类工种的定额标准", "本行业各工种、岗位的劳动安全卫生标准", "本行业的女职工劳动保护待遇", "本行业各工种、岗位的职工培训制度", "需要协商的其他事项"]⟩
theorem rule_a22c73038ed0_15 (i : Nat) (e : Evidence) :
    review check_a22c73038ed0_15 i e = positive check_a22c73038ed0_15.mode ↔
    e.scope check_a22c73038ed0_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a22c73038ed0_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a22c73038ed0_15 i e
example : tests check_a22c73038ed0_15 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d117157dad
原文节选
第二十四条（节选）　在风景名胜区内从事下列活动，应当经风景名胜区管理机构审核后，依照有关法律法规的规定报有关主管部门批准：（一）设置、张贴商业广告；（二）举办大型游乐、展销或者进行实景演艺、影视拍摄等活动；（三）以围、填、堵、截等方式临时改变水资源、水环境自然状态的活动；（四）其他影响生态和景观的活动。
按项核对办理要求
-/
def check_bb41621a16cb_24 : Rule :=
  ⟨"在风景名胜区内从事下列活动，应当经风景名胜区管理机构审核后，依照有关法律法规的规定报有关主管部门批准：", .duty, ["设置、张贴商业广告", "举办大型游乐、展销或者进行实景演艺、影视拍摄等活动", "以围、填、堵、截等方式临时改变水资源、水环境自然状态的活动", "其他影响生态和景观的活动"]⟩
theorem rule_bb41621a16cb_24 (i : Nat) (e : Evidence) :
    review check_bb41621a16cb_24 i e = positive check_bb41621a16cb_24.mode ↔
    e.scope check_bb41621a16cb_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bb41621a16cb_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bb41621a16cb_24 i e
example : tests check_bb41621a16cb_24 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖北省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d117157dad
原文节选
第二十九条（节选）　风景名胜区管理机构应当在风景名胜区完善以下服务设施：（一）设置服务设施和游览导向等标志；（二）按照规定和标准，设置游客服务中心和供水、供电、公共厕所等配套服务设施以及垃圾分类收运、污水处理等设施；（三）建设残疾人、老年人、未成年人、孕妇旅游服务设施，提供语音提示等无障碍信息服务，配备出行辅助器具。
按项核对办理要求
-/
def check_bb41621a16cb_29 : Rule :=
  ⟨"风景名胜区管理机构应当在风景名胜区完善以下服务设施：", .duty, ["设置服务设施和游览导向等标志", "按照规定和标准，设置游客服务中心和供水、供电、公共厕所等配套服务设施以及垃圾分类收运、污水处理等设施", "建设残疾人、老年人、未成年人、孕妇旅游服务设施，提供语音提示等无障碍信息服务，配备出行辅助器具"]⟩
theorem rule_bb41621a16cb_29 (i : Nat) (e : Evidence) :
    review check_bb41621a16cb_29 i e = positive check_bb41621a16cb_29.mode ↔
    e.scope check_bb41621a16cb_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bb41621a16cb_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bb41621a16cb_29 i e
example : tests check_bb41621a16cb_29 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第四十八条（节选）　禁止食品摊贩经营下列食品：（一）不经复热处理的熟食，自制生鲜乳饮品；（二）发酵酒以外的散装酒；（三）国家和省规定禁止生产经营的其他食品。
按项核对明列禁止
-/
def check_73230c315ebb_48 : Rule :=
  ⟨"禁止食品摊贩经营下列食品：", .ban, ["不经复热处理的熟食，自制生鲜乳饮品", "发酵酒以外的散装酒", "国家和省规定禁止生产经营的其他食品"]⟩
theorem rule_73230c315ebb_48 (i : Nat) (e : Evidence) :
    review check_73230c315ebb_48 i e = positive check_73230c315ebb_48.mode ↔
    e.scope check_73230c315ebb_48.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_73230c315ebb_48 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_73230c315ebb_48 i e
example : tests check_73230c315ebb_48 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湖北省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855288326e261f
原文节选
第三十三条（节选）　在高速公路及其用地范围内从事下列活动，应当报省人民政府交通运输主管部门批准：（一）设置广告等非公路标志标牌；（二）修建跨（穿）越公路的建（构）筑物，架设杆线，埋设管道、缆线；（三）修建出入高速公路的交叉道口；（四）占（利）用、挖掘高速公路及其公路用地；（五）更新、砍伐公路树木。
按项核对办理要求
-/
def check_b3ba3e7c2f82_33 : Rule :=
  ⟨"在高速公路及其用地范围内从事下列活动，应当报省人民政府交通运输主管部门批准：", .duty, ["设置广告等非公路标志标牌", "修建跨（穿）越公路的建（构）筑物，架设杆线，埋设管道、缆线", "修建出入高速公路的交叉道口", "占（利）用、挖掘高速公路及其公路用地", "更新、砍伐公路树木"]⟩
theorem rule_b3ba3e7c2f82_33 (i : Nat) (e : Evidence) :
    review check_b3ba3e7c2f82_33 i e = positive check_b3ba3e7c2f82_33.mode ↔
    e.scope check_b3ba3e7c2f82_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b3ba3e7c2f82_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b3ba3e7c2f82_33 i e
example : tests check_b3ba3e7c2f82_33 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement

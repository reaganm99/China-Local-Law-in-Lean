import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《长春市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a185495b55683c
原文节选
第十六条（节选）　主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任每次大会全体会议的执行主席，并决定下列事项：（一）会议日程；（二）副秘书长的人选；（三）表决议案和通过决议、决定的办法草案；（四）代表提出议案截止时间；（五）需要决定的其他事项。
按项核对审议与决定事项
-/
def check_ba56b5dabdff_16 : Rule :=
  ⟨"主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任每次大会全体会议的执行主席，并决定下列事项：", .agenda, ["会议日程", "副秘书长的人选", "表决议案和通过决议、决定的办法草案", "代表提出议案截止时间", "需要决定的其他事项"]⟩
theorem rule_ba56b5dabdff_16 (i : Nat) (e : Evidence) :
    review check_ba56b5dabdff_16 i e = positive check_ba56b5dabdff_16.mode ↔
    e.scope check_ba56b5dabdff_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ba56b5dabdff_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ba56b5dabdff_16 i e
example : tests check_ba56b5dabdff_16 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第四十七条（节选）　鼓励金融机构在依法、风险可控的前提下，采取下列措施，创新金融产品，优化融资流程，提高融资效率，降低融资成本：（一）对信用良好且符合条件的民营企业、中小微企业提供免担保、利率优惠、审批快捷的融资服务，按市场化原则合理增加中长期信贷投放；（二）通过动产、知识产权、股权、保单、订单质押以及应收账款保理等融资担保形式，拓展经营主体融资渠道；（三）加强与科技企业合作，运用金融科技手段为经营主体提供融资便利；（四）其他金融创新措施。
按项核对政策支持
-/
def check_45549668c7df_47 : Rule :=
  ⟨"鼓励金融机构在依法、风险可控的前提下，采取下列措施，创新金融产品，优化融资流程，提高融资效率，降低融资成本：", .support, ["对信用良好且符合条件的民营企业、中小微企业提供免担保、利率优惠、审批快捷的融资服务，按市场化原则合理增加中长期信贷投放", "通过动产、知识产权、股权、保单、订单质押以及应收账款保理等融资担保形式，拓展经营主体融资渠道", "加强与科技企业合作，运用金融科技手段为经营主体提供融资便利", "其他金融创新措施"]⟩
theorem rule_45549668c7df_47 (i : Nat) (e : Evidence) :
    review check_45549668c7df_47 i e = positive check_45549668c7df_47.mode ↔
    e.scope check_45549668c7df_47.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_45549668c7df_47 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_45549668c7df_47 i e
example : tests check_45549668c7df_47 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《长春市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef43f147e269e
原文节选
第七十九条（节选）　市、县（市）区人民政府营商环境建设工作机构可以依法采取下列方式，开展营商环境监督工作：（一）组织重点督查、专项检查、个别抽查、明察暗访；（二）向有关单位和个人了解情况，收集、调取证据；（三）约谈有关单位负责人；（四）向有权机关提出处理建议；（五）法律、法规规定的其他监督方式。
按项核对可选方式
-/
def check_45549668c7df_79 : Rule :=
  ⟨"市、县（市）区人民政府营商环境建设工作机构可以依法采取下列方式，开展营商环境监督工作：", .option, ["组织重点督查、专项检查、个别抽查、明察暗访", "向有关单位和个人了解情况，收集、调取证据", "约谈有关单位负责人", "向有权机关提出处理建议", "法律、法规规定的其他监督方式"]⟩
theorem rule_45549668c7df_79 (i : Nat) (e : Evidence) :
    review check_45549668c7df_79 i e = positive check_45549668c7df_79.mode ↔
    e.scope check_45549668c7df_79.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_45549668c7df_79 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_45549668c7df_79 i e
example : tests check_45549668c7df_79 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《长春市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941098681647e2
原文节选
第二十四条（节选）　保护对象的保护责任主体应当按照下列规定确定：（一）历史文化名镇、历史文化名村、传统村落的保护责任主体为所在地的乡（镇）人民政府、街道办事处；（二）历史文化街区、历史地段的保护责任主体为所在地的县（市）区人民政府；（三）历史建筑的保护责任主体为其所有权人，所有权人下落不明或者权属不明的，使用人为保护责任主体；（四）保护对象单独设立保护管理单位的，该单位为保护责任主体。
按项核对办理要求
-/
def check_f7ea3c4dc2b8_24 : Rule :=
  ⟨"保护对象的保护责任主体应当按照下列规定确定：", .duty, ["历史文化名镇、历史文化名村、传统村落的保护责任主体为所在地的乡（镇）人民政府、街道办事处", "历史文化街区、历史地段的保护责任主体为所在地的县（市）区人民政府", "历史建筑的保护责任主体为其所有权人，所有权人下落不明或者权属不明的，使用人为保护责任主体", "保护对象单独设立保护管理单位的，该单位为保护责任主体"]⟩
theorem rule_f7ea3c4dc2b8_24 (i : Nat) (e : Evidence) :
    review check_f7ea3c4dc2b8_24 i e = positive check_f7ea3c4dc2b8_24.mode ↔
    e.scope check_f7ea3c4dc2b8_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f7ea3c4dc2b8_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f7ea3c4dc2b8_24 i e
example : tests check_f7ea3c4dc2b8_24 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《长春市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e710108987fb3
原文节选
第二十七条（节选）　作出房屋征收决定的市、县（市）区人民政府应当给予被征收人以下补偿：（一）被征收房屋价值的补偿；（二）因征收房屋造成的搬迁、临时安置的补偿；（三）因征收房屋造成的停产停业损失的补偿。
按项核对办理要求
-/
def check_71d2fef7b361_27 : Rule :=
  ⟨"作出房屋征收决定的市、县（市）区人民政府应当给予被征收人以下补偿：", .duty, ["被征收房屋价值的补偿", "因征收房屋造成的搬迁、临时安置的补偿", "因征收房屋造成的停产停业损失的补偿"]⟩
theorem rule_71d2fef7b361_27 (i : Nat) (e : Evidence) :
    review check_71d2fef7b361_27 i e = positive check_71d2fef7b361_27.mode ↔
    e.scope check_71d2fef7b361_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_71d2fef7b361_27 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_71d2fef7b361_27 i e
example : tests check_71d2fef7b361_27 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《长春市地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189bf5901d11cb7
原文节选
第十条（节选）　建设单位应当将下列地震安全性评价报告报国务院地震工作主管部门审定：（一）国家重大建设工程；（二）跨省、自治区行政区域的建设工程；（三）核电站和核设施建设工程。
按项核对办理要求
-/
def check_2a6b89065aaa_10 : Rule :=
  ⟨"建设单位应当将下列地震安全性评价报告报国务院地震工作主管部门审定：", .duty, ["国家重大建设工程", "跨省、自治区行政区域的建设工程", "核电站和核设施建设工程"]⟩
theorem rule_2a6b89065aaa_10 (i : Nat) (e : Evidence) :
    review check_2a6b89065aaa_10 i e = positive check_2a6b89065aaa_10.mode ↔
    e.scope check_2a6b89065aaa_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2a6b89065aaa_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2a6b89065aaa_10 i e
example : tests check_2a6b89065aaa_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《长春市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8349038c8
原文节选
第六十七条（节选）　城乡规划主管部门应当对建设项目的下列事项进行监督检查：(一)建设工程是否经规划许可；（二）建设工程是否按照建设工程规划许可证内容进行建设；(三)建设工程公示牌设置是否符合规定；(四)建设工程是否验线；（五）依法应当监督检查的其他事项。
按项核对办理要求
-/
def check_5152916e18a2_67 : Rule :=
  ⟨"城乡规划主管部门应当对建设项目的下列事项进行监督检查：", .duty, ["建设工程是否经规划许可", "建设工程是否按照建设工程规划许可证内容进行建设", "建设工程公示牌设置是否符合规定", "建设工程是否验线", "依法应当监督检查的其他事项"]⟩
theorem rule_5152916e18a2_67 (i : Nat) (e : Evidence) :
    review check_5152916e18a2_67 i e = positive check_5152916e18a2_67.mode ↔
    e.scope check_5152916e18a2_67.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5152916e18a2_67 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5152916e18a2_67 i e
example : tests check_5152916e18a2_67 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《长春市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e755e12c12643
原文节选
第四十三条（节选）　住宅供热设施保修期外的维修、养护责任按下列规定划分：（一）已实行分户控制的，入户阀门（含入户阀门）外的供热设施由供热经营企业负责维修、管理，入户阀门内的供热设施由热用户自行维修或者委托维修；（二）未实行分户控制的，热用户建筑热力入口阀门外（含阀门）的供热设施由供热经营企业负责维修、管理，热用户建筑热力入口阀门内的供热设施由热用户自行维修或者委托维修。
按项核对办理规定
-/
def check_50454684dd2d_43 : Rule :=
  ⟨"住宅供热设施保修期外的维修、养护责任按下列规定划分：", .standard, ["已实行分户控制的，入户阀门（含入户阀门）外的供热设施由供热经营企业负责维修、管理，入户阀门内的供热设施由热用户自行维修或者委托维修", "未实行分户控制的，热用户建筑热力入口阀门外（含阀门）的供热设施由供热经营企业负责维修、管理，热用户建筑热力入口阀门内的供热设施由热用户自行维修或者委托维修"]⟩
theorem rule_50454684dd2d_43 (i : Nat) (e : Evidence) :
    review check_50454684dd2d_43 i e = positive check_50454684dd2d_43.mode ↔
    e.scope check_50454684dd2d_43.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_50454684dd2d_43 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_50454684dd2d_43 i e
example : tests check_50454684dd2d_43 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《长春市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017278a68633747f
原文节选
第十六条（节选）　市政、公用、电力、通信等城市管线的设置，应当达到下列要求：（一）新建各类管线应入地敷设，按照设计施工规范不能入地或者现场不具备入地条件的，按照规划要求规范设置；（二）对已有架空管线，权属单位应制定改造计划，逐步将架空管线、楼体附着管线改造入地或采取隐蔽设置;(三)管线标志清晰，档案完备；（四）管线出现脱落、断裂、倾斜等现象时，及时养护维修，废弃的及时撤除。
按项核对办理要求
-/
def check_0b4d06f02c98_16 : Rule :=
  ⟨"市政、公用、电力、通信等城市管线的设置，应当达到下列要求：", .duty, ["新建各类管线应入地敷设，按照设计施工规范不能入地或者现场不具备入地条件的，按照规划要求规范设置", "对已有架空管线，权属单位应制定改造计划，逐步将架空管线、楼体附着管线改造入地或采取隐蔽设置", "管线标志清晰，档案完备", "管线出现脱落、断裂、倾斜等现象时，及时养护维修，废弃的及时撤除"]⟩
theorem rule_0b4d06f02c98_16 (i : Nat) (e : Evidence) :
    review check_0b4d06f02c98_16 i e = positive check_0b4d06f02c98_16.mode ↔
    e.scope check_0b4d06f02c98_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0b4d06f02c98_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0b4d06f02c98_16 i e
example : tests check_0b4d06f02c98_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文节选
第五十三条（节选）　城市排水设施的维修养护管理责任，按照下列规定确定：(一)公共排水设施由市政设施主管部门委托的维护运营单位负责；(二)自建排水设施由产权单位或者其委托单位负责；(三)住宅的化粪井与住宅相连接的管道，由产权单位或者其委托单位负责。
按项核对办理规定
-/
def check_232aed0c9b24_53 : Rule :=
  ⟨"城市排水设施的维修养护管理责任，按照下列规定确定：", .standard, ["公共排水设施由市政设施主管部门委托的维护运营单位负责", "自建排水设施由产权单位或者其委托单位负责", "住宅的化粪井与住宅相连接的管道，由产权单位或者其委托单位负责"]⟩
theorem rule_232aed0c9b24_53 (i : Nat) (e : Evidence) :
    review check_232aed0c9b24_53 i e = positive check_232aed0c9b24_53.mode ↔
    e.scope check_232aed0c9b24_53.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_232aed0c9b24_53 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_232aed0c9b24_53 i e
example : tests check_232aed0c9b24_53 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文节选
第六条（节选）　办理房屋登记，一般依照下列程序进行：（一）申请；（二）受理；（三）审核；（四）记载于登记簿；（五）发放房屋权属证书或者登记证明。
按项核对办理规定
-/
def check_d00e61dcbfa1_6 : Rule :=
  ⟨"办理房屋登记，一般依照下列程序进行：", .standard, ["申请", "受理", "审核", "记载于登记簿", "发放房屋权属证书或者登记证明"]⟩
theorem rule_d00e61dcbfa1_6 (i : Nat) (e : Evidence) :
    review check_d00e61dcbfa1_6 i e = positive check_d00e61dcbfa1_6.mode ↔
    e.scope check_d00e61dcbfa1_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d00e61dcbfa1_6 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d00e61dcbfa1_6 i e
example : tests check_d00e61dcbfa1_6 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文节选
第五十五条（节选）　已经登记的地役权变更、转让或者消灭的，当事人应当提交下列材料，申请变更登记、转移登记、注销登记：（一）申请书；（二）申请人身份证明；（三）登记证明；（四）证明地役权发生变更、转移或者消灭的材料；（五）其他必要材料。
按项核对办理要求
-/
def check_d00e61dcbfa1_55 : Rule :=
  ⟨"已经登记的地役权变更、转让或者消灭的，当事人应当提交下列材料，申请变更登记、转移登记、注销登记：", .duty, ["申请书", "申请人身份证明", "登记证明", "证明地役权发生变更、转移或者消灭的材料", "其他必要材料"]⟩
theorem rule_d00e61dcbfa1_55 (i : Nat) (e : Evidence) :
    review check_d00e61dcbfa1_55 i e = positive check_d00e61dcbfa1_55.mode ↔
    e.scope check_d00e61dcbfa1_55.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d00e61dcbfa1_55 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d00e61dcbfa1_55 i e
example : tests check_d00e61dcbfa1_55 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《长春市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873cc1531bf
原文节选
第九条（节选）　任何单位和个人未经批准禁止在下列区域取土、挖砂、采石：（一）水库库区管理范围内；（二）沟壑边坡、沟头上部、江河两岸容易产生水土流失的区域；（三）饮用水源保护区、风景名胜区、风沙危害区；（四）法律、法规规定的其他区域。
按项核对明列禁止
-/
def check_1bdda1a1df97_9 : Rule :=
  ⟨"任何单位和个人未经批准禁止在下列区域取土、挖砂、采石：", .ban, ["水库库区管理范围内", "沟壑边坡、沟头上部、江河两岸容易产生水土流失的区域", "饮用水源保护区、风景名胜区、风沙危害区", "法律、法规规定的其他区域"]⟩
theorem rule_1bdda1a1df97_9 (i : Nat) (e : Evidence) :
    review check_1bdda1a1df97_9 i e = positive check_1bdda1a1df97_9.mode ↔
    e.scope check_1bdda1a1df97_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1bdda1a1df97_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1bdda1a1df97_9 i e
example : tests check_1bdda1a1df97_9 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《长春市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4fd997e2b
原文节选
第十二条（节选）　下列耕地应当划入永久基本农田：（一）经国务院农业农村主管部门和县级以上人民政府批准确定的粮、棉、油、糖等重要农产品生产基地内的耕地；（二）有良好的水利与水土保持设施的耕地，正在实施改造计划以及可以改造的中、低产田和已建成的高标准农田；（三）蔬菜生产基地；（四）农业科研、教学试验田；（五）国务院规定应当划为永久基本农田的其他耕地。
按项核对办理要求
-/
def check_ed6aa9107147_12 : Rule :=
  ⟨"下列耕地应当划入永久基本农田：", .duty, ["经国务院农业农村主管部门和县级以上人民政府批准确定的粮、棉、油、糖等重要农产品生产基地内的耕地", "有良好的水利与水土保持设施的耕地，正在实施改造计划以及可以改造的中、低产田和已建成的高标准农田", "蔬菜生产基地", "农业科研、教学试验田", "国务院规定应当划为永久基本农田的其他耕地"]⟩
theorem rule_ed6aa9107147_12 (i : Nat) (e : Evidence) :
    review check_ed6aa9107147_12 i e = positive check_ed6aa9107147_12.mode ↔
    e.scope check_ed6aa9107147_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ed6aa9107147_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_ed6aa9107147_12 i e
example : tests check_ed6aa9107147_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《长春市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f1d5f1b0a65
原文节选
第十六条（节选）　建设项目按照下列规定建设海绵城市设施：（一）建筑与小区建设应当因地制宜采取屋顶绿化、雨水调蓄与收集利用等措施，提高建筑与小区的雨水积存和蓄滞能力；（二）道路与广场建设应当改变雨水快排、直排方式，增强道路绿化带对雨水的消纳功能，在非机动车道、人行道、停车场、广场等使用透水铺装，推行道路与广场雨水的收集、净化和利用；（三）公园和绿地建设应当采取雨水花园、下沉式绿地、人工湿地、植被缓冲带、雨水塘、生态堤岸等低影响开发措施，增强公园和绿地系统的城市海绵体功能，消纳自身雨水，并为蓄滞周边区域雨水提供空间；（四）城市排水设施建设应当实施雨污分流，控制初期雨水污染，排入自然水体的雨水须经过岸线净化，推进防涝设施和沿岸截流干管的建设与改造，消除易涝点，控制渗漏和合流制污水溢流污染；（五）城市坑塘、河湖、湿地等水体整治应当注重恢复和保护水系的自然连通，改造河道，培育水生植物，恢复河流的自我净化、自我修复功能，开展河床、护坡整治作业时，应当采用促进水生态修复的技术措施改善水环境质量；（六）落实海绵城市建设的其他要求。
按项核对办理规定
-/
def check_8538a111b5d9_16 : Rule :=
  ⟨"建设项目按照下列规定建设海绵城市设施：", .standard, ["建筑与小区建设应当因地制宜采取屋顶绿化、雨水调蓄与收集利用等措施，提高建筑与小区的雨水积存和蓄滞能力", "道路与广场建设应当改变雨水快排、直排方式，增强道路绿化带对雨水的消纳功能，在非机动车道、人行道、停车场、广场等使用透水铺装，推行道路与广场雨水的收集、净化和利用", "公园和绿地建设应当采取雨水花园、下沉式绿地、人工湿地、植被缓冲带、雨水塘、生态堤岸等低影响开发措施，增强公园和绿地系统的城市海绵体功能，消纳自身雨水，并为蓄滞周边区域雨水提供空间", "城市排水设施建设应当实施雨污分流，控制初期雨水污染，排入自然水体的雨水须经过岸线净化，推进防涝设施和沿岸截流干管的建设与改造，消除易涝点，控制渗漏和合流制污水溢流污染", "城市坑塘、河湖、湿地等水体整治应当注重恢复和保护水系的自然连通，改造河道，培育水生植物，恢复河流的自我净化、自我修复功能，开展河床、护坡整治作业时，应当采用促进水生态修复的技术措施改善水环境质量", "落实海绵城市建设的其他要求"]⟩
theorem rule_8538a111b5d9_16 (i : Nat) (e : Evidence) :
    review check_8538a111b5d9_16 i e = positive check_8538a111b5d9_16.mode ↔
    e.scope check_8538a111b5d9_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8538a111b5d9_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8538a111b5d9_16 i e
example : tests check_8538a111b5d9_16 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《长春市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a454f680a78
原文节选
第十六条（节选）　禁止经营下列电梯及相关产品：（一）不符合国家强制性标准和安全技术规范的；（二）产品存在缺陷，可能危及人身和财产安全的；（三）无制造单位所附电梯技术资料的；（四）无许可制造的；（五）法律、法规禁止经营的其他电梯及相关产品。
按项核对明列禁止
-/
def check_e17ad2032e30_16 : Rule :=
  ⟨"禁止经营下列电梯及相关产品：", .ban, ["不符合国家强制性标准和安全技术规范的", "产品存在缺陷，可能危及人身和财产安全的", "无制造单位所附电梯技术资料的", "无许可制造的", "法律、法规禁止经营的其他电梯及相关产品"]⟩
theorem rule_e17ad2032e30_16 (i : Nat) (e : Evidence) :
    review check_e17ad2032e30_16 i e = positive check_e17ad2032e30_16.mode ↔
    e.scope check_e17ad2032e30_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e17ad2032e30_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e17ad2032e30_16 i e
example : tests check_e17ad2032e30_16 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《长春市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a454f680a78
原文节选
第三十八条（节选）　特种设备监管部门应当将下列电梯列为重点安全监督检查范围：（一）在公众聚集场所使用的；（二）使用年限超过十五年的；（三）故障频率或者投诉率较高的；（四）法律、法规及安全技术规范规定需要实施重点监督检查的。
按项核对办理要求
-/
def check_e17ad2032e30_38 : Rule :=
  ⟨"特种设备监管部门应当将下列电梯列为重点安全监督检查范围：", .duty, ["在公众聚集场所使用的", "使用年限超过十五年的", "故障频率或者投诉率较高的", "法律、法规及安全技术规范规定需要实施重点监督检查的"]⟩
theorem rule_e17ad2032e30_38 (i : Nat) (e : Evidence) :
    review check_e17ad2032e30_38 i e = positive check_e17ad2032e30_38.mode ↔
    e.scope check_e17ad2032e30_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e17ad2032e30_38 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e17ad2032e30_38 i e
example : tests check_e17ad2032e30_38 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《长春市社会科学优秀成果奖励条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887a9403f02
原文节选
第十三条（节选）　参加社会科学优秀成果奖评审的集体或者个人，依照下列规定申报：（一）市级各社会科学社会团体的成员可以直接向所在的社会科学社会团体申报；（二）本市非社会科学社会团体的，可以向评审委员会确定的有关单位（系统）申报；（三）非本市的可以直接向评审委员会申报。
按项核对办理规定
-/
def check_bc76fff56a18_13 : Rule :=
  ⟨"参加社会科学优秀成果奖评审的集体或者个人，依照下列规定申报：", .standard, ["市级各社会科学社会团体的成员可以直接向所在的社会科学社会团体申报", "本市非社会科学社会团体的，可以向评审委员会确定的有关单位（系统）申报", "非本市的可以直接向评审委员会申报"]⟩
theorem rule_bc76fff56a18_13 (i : Nat) (e : Evidence) :
    review check_bc76fff56a18_13 i e = positive check_bc76fff56a18_13.mode ↔
    e.scope check_bc76fff56a18_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bc76fff56a18_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bc76fff56a18_13 i e
example : tests check_bc76fff56a18_13 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第二十一条（节选）　市、县（市）区人民政府相关项目主管部门应当建立以结果管理为导向的科技项目管理体制，通过部门间监督检查结果互认等方式避免对科技创新活动的行政干扰，健全科技项目立项、执行、验收等制度，按照下列要求，对科技项目进行监督管理：（一）精简科技项目申报要求，整合管理环节，对科技管理信息系统已有的材料，不得要求申报人重复提供；（二）自由探索类基础研究项目和实施周期在三年内的项目，以承担单位自我管理为主，以抽查方式实施过程检查；（三）合并财务验收和技术验收，委托项目管理专业机构进行综合评价验收。
按项核对办理要求
-/
def check_61cff7ee9619_21 : Rule :=
  ⟨"市、县（市）区人民政府相关项目主管部门应当建立以结果管理为导向的科技项目管理体制，通过部门间监督检查结果互认等方式避免对科技创新活动的行政干扰，健全科技项目立项、执行、验收等制度，按照下列要求，对科技项目进行监督管理：", .duty, ["精简科技项目申报要求，整合管理环节，对科技管理信息系统已有的材料，不得要求申报人重复提供", "自由探索类基础研究项目和实施周期在三年内的项目，以承担单位自我管理为主，以抽查方式实施过程检查", "合并财务验收和技术验收，委托项目管理专业机构进行综合评价验收"]⟩
theorem rule_61cff7ee9619_21 (i : Nat) (e : Evidence) :
    review check_61cff7ee9619_21 i e = positive check_61cff7ee9619_21.mode ↔
    e.scope check_61cff7ee9619_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_61cff7ee9619_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_61cff7ee9619_21 i e
example : tests check_61cff7ee9619_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《长春市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e754f370278ba
原文节选
第二十二条（节选）　在一级保护区内，除第十七条、第十九条规定的禁止行为外，还禁止下列行为:（一）新建、改建、扩建与供水设施和保护水源无关的建设项目；（二）从事畜禽养殖、网箱养殖、旅游、游泳、垂钓或者其他可能污染水源的活动；（三）新增农业种植和经济林；（四）法律、法规关于一级保护区禁止的其他行为。
按项核对明列禁止
-/
def check_5c11ad1a5271_22 : Rule :=
  ⟨"在一级保护区内，除第十七条、第十九条规定的禁止行为外，还禁止下列行为:", .ban, ["新建、改建、扩建与供水设施和保护水源无关的建设项目", "从事畜禽养殖、网箱养殖、旅游、游泳、垂钓或者其他可能污染水源的活动", "新增农业种植和经济林", "法律、法规关于一级保护区禁止的其他行为"]⟩
theorem rule_5c11ad1a5271_22 (i : Nat) (e : Evidence) :
    review check_5c11ad1a5271_22 i e = positive check_5c11ad1a5271_22.mode ↔
    e.scope check_5c11ad1a5271_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5c11ad1a5271_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5c11ad1a5271_22 i e
example : tests check_5c11ad1a5271_22 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《长春汽车经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7f6893883
原文节选
第十八条（节选）　鼓励投资者在汽开区兴办下列项目：（一）具有国际先进水平的汽车生产制造类项目；（二）具备系统开发能力的汽车关键零部件以及先进产品开发和制造能力的汽车零部件加工类项目；（三）新能源汽车、汽车电子、车用新材料以及汽车装备制造类项目;（四）汽车及零部件贸易、二手车交易，汽车物流、研发、租赁、担保、置换等汽车服务类项目；（五）商务服务、金融保险、信息咨询、教育文化等现代服务类项目；（六）其他符合汽开区产业发展规划的项目。
按项核对政策支持
-/
def check_9a4f77c01dfc_18 : Rule :=
  ⟨"鼓励投资者在汽开区兴办下列项目：", .support, ["具有国际先进水平的汽车生产制造类项目", "具备系统开发能力的汽车关键零部件以及先进产品开发和制造能力的汽车零部件加工类项目", "新能源汽车、汽车电子、车用新材料以及汽车装备制造类项目", "汽车及零部件贸易、二手车交易，汽车物流、研发、租赁、担保、置换等汽车服务类项目", "商务服务、金融保险、信息咨询、教育文化等现代服务类项目", "其他符合汽开区产业发展规划的项目"]⟩
theorem rule_9a4f77c01dfc_18 (i : Nat) (e : Evidence) :
    review check_9a4f77c01dfc_18 i e = positive check_9a4f77c01dfc_18.mode ↔
    e.scope check_9a4f77c01dfc_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9a4f77c01dfc_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_9a4f77c01dfc_18 i e
example : tests check_9a4f77c01dfc_18 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement

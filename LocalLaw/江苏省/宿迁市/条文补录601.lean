import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《宿迁市产业工人服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5663eda3b3d
原文节选
第三十一条（节选）　企业应当依照法律规定和劳动合同的约定支付产业工人劳动报酬，不得克扣或者无故拖欠。
义务与禁止
-/
def check_9dd47e6b6c41_31 : Branch := ⟨.db, "", "企业", "依照法律规定和劳动合同的约定支付产业工人劳动报酬", "克扣或者无故拖欠"⟩
theorem rule_9dd47e6b6c41_31 (e) :
    evaluate check_9dd47e6b6c41_31 e = .opposed ↔ Violated check_9dd47e6b6c41_31 e :=
  conflict_iff _ _
example : tests check_9dd47e6b6c41_31 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《宿迁市优化涉企行政检查条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ff3b604a4
原文节选
第八条（节选）　同一行政检查主体同一时期对同一企业实施多项现场检查的，应当合并进行；
分句条件义务
-/
def check_a7fbb1ecba24_8 : Branch := ⟨.d, "同一行政检查主体同一时期对同一企业实施多项现场检查的", "", "合并进行", ""⟩
theorem rule_a7fbb1ecba24_8 (e) :
    evaluate check_a7fbb1ecba24_8 e = .opposed ↔ Violated check_a7fbb1ecba24_8 e :=
  conflict_iff _ _
example : tests check_a7fbb1ecba24_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宿迁市优化涉企行政检查条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ff3b604a4
原文节选
第十三条（节选）　无法当场确定的，应当在合理期限内告知检查结果。
分句条件义务
-/
def check_a7fbb1ecba24_13 : Branch := ⟨.d, "无法当场确定的", "", "在合理期限内告知检查结果", ""⟩
theorem rule_a7fbb1ecba24_13 (e) :
    evaluate check_a7fbb1ecba24_13 e = .opposed ↔ Violated check_a7fbb1ecba24_13 e :=
  conflict_iff _ _
example : tests check_a7fbb1ecba24_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宿迁市优化涉企行政检查条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ff3b604a4
原文节选
第十六条（节选）　因投诉举报、突发事件、案件查办或者其他法定紧急情况需要紧急检查的，应当在检查后及时补办检查手续，并在涉企行政检查公示与备案系统中备注。
条件下的两项义务
-/
def check_a7fbb1ecba24_16 : Branch := ⟨.dd, "因投诉举报、突发事件、案件查办或者其他法定紧急情况需要紧急检查的", "", "在检查后及时补办检查手续", "在涉企行政检查公示与备案系统中备注"⟩
theorem rule_a7fbb1ecba24_16 (e) :
    evaluate check_a7fbb1ecba24_16 e = .opposed ↔ Violated check_a7fbb1ecba24_16 e :=
  conflict_iff _ _
example : tests check_a7fbb1ecba24_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文节选
第十条（节选）　符合成立业主大会条件的，应当按照有关法律、法规规定的程序筹备成立业主大会。
分句条件义务
-/
def check_9df7081475d8_10 : Branch := ⟨.d, "符合成立业主大会条件的", "", "按照有关法律、法规规定的程序筹备成立业主大会", ""⟩
theorem rule_9df7081475d8_10 (e) :
    evaluate check_9df7081475d8_10 e = .opposed ↔ Violated check_9df7081475d8_10 e :=
  conflict_iff _ _
example : tests check_9df7081475d8_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文节选
第四十六条（节选）　业主对公示内容有异议的，物业服务企业应当予以答复，并根据业主要求提供合同、账务、票据等资料查询。
条件下的两项义务
-/
def check_9df7081475d8_46 : Branch := ⟨.dd, "业主对公示内容有异议的", "物业服务企业", "予以答复", "根据业主要求提供合同、账务、票据等资料查询"⟩
theorem rule_9df7081475d8_46 (e) :
    evaluate check_9df7081475d8_46 e = .opposed ↔ Violated check_9df7081475d8_46 e :=
  conflict_iff _ _
example : tests check_9df7081475d8_46 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宿迁市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185853d09c6179c
原文节选
第十九条（节选）　涉及交通安全、水利等设施的，公安、水利等部门应当参加验收；
分句条件义务
-/
def check_0bdce701464a_19 : Branch := ⟨.d, "涉及交通安全、水利等设施的", "公安、水利等部门", "参加验收", ""⟩
theorem rule_0bdce701464a_19 (e) :
    evaluate check_0bdce701464a_19 e = .opposed ↔ Violated check_0bdce701464a_19 e :=
  conflict_iff _ _
example : tests check_0bdce701464a_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宿迁市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185853d09c6179c
原文节选
第三十一条（节选）　符合交通信号灯安装条件的，应当安装交通信号灯。
分句条件义务
-/
def check_0bdce701464a_31 : Branch := ⟨.d, "符合交通信号灯安装条件的", "", "安装交通信号灯", ""⟩
theorem rule_0bdce701464a_31 (e) :
    evaluate check_0bdce701464a_31 e = .opposed ↔ Violated check_0bdce701464a_31 e :=
  conflict_iff _ _
example : tests check_0bdce701464a_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宿迁市农村水体管护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97bf2bf5283d
原文节选
第十六条（节选）　发现日常管护责任人未履行管护责任的，应当督促其改正；
分句条件义务
-/
def check_29418b13b1a1_16 : Branch := ⟨.d, "发现日常管护责任人未履行管护责任的", "", "督促其改正", ""⟩
theorem rule_29418b13b1a1_16 (e) :
    evaluate check_29418b13b1a1_16 e = .opposed ↔ Violated check_29418b13b1a1_16 e :=
  conflict_iff _ _
example : tests check_29418b13b1a1_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文节选
第十六条（节选）　提出立法计划项目建议的，应当报送项目建议书和地方性法规建议稿。
分句条件义务
-/
def check_293e5007a7be_16 : Branch := ⟨.d, "提出立法计划项目建议的", "", "报送项目建议书和地方性法规建议稿", ""⟩
theorem rule_293e5007a7be_16 (e) :
    evaluate check_293e5007a7be_16 e = .opposed ↔ Violated check_293e5007a7be_16 e :=
  conflict_iff _ _
example : tests check_293e5007a7be_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宿迁市城市绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593
原文节选
第三十二条（节选）　砍伐后，申请人应当补植品种相当、数量相同的树木。
分句条件义务
-/
def check_bd5ad874cf01_32 : Branch := ⟨.d, "砍伐后", "申请人", "补植品种相当、数量相同的树木", ""⟩
theorem rule_bd5ad874cf01_32 (e) :
    evaluate check_bd5ad874cf01_32 e = .opposed ↔ Violated check_bd5ad874cf01_32 e :=
  conflict_iff _ _
example : tests check_bd5ad874cf01_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宿迁市户外广告设施和店招标牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ba9de786e30
原文节选
第七条（节选）　确需调整的，应当按照原审批程序报请批准。
分句条件义务
-/
def check_7efeecd3398a_7 : Branch := ⟨.d, "确需调整的", "", "按照原审批程序报请批准", ""⟩
theorem rule_7efeecd3398a_7 (e) :
    evaluate check_7efeecd3398a_7 e = .opposed ↔ Violated check_7efeecd3398a_7 e :=
  conflict_iff _ _
example : tests check_7efeecd3398a_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宿迁市户外广告设施和店招标牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ba9de786e30
原文节选
第十四条（节选）　未经许可，任何单位和个人不得设置。
分句条件禁止
-/
def check_7efeecd3398a_14 : Branch := ⟨.b, "未经许可", "任何单位和个人", "设置", ""⟩
theorem rule_7efeecd3398a_14 (e) :
    evaluate check_7efeecd3398a_14 e = .opposed ↔ Violated check_7efeecd3398a_14 e :=
  conflict_iff _ _
example : tests check_7efeecd3398a_14 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宿迁市户外广告设施和店招标牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ba9de786e30
原文节选
第二十一条（节选）　符合法定条件、标准的，管理部门应当办理变更手续。
分句条件义务
-/
def check_7efeecd3398a_21 : Branch := ⟨.d, "符合法定条件、标准的", "管理部门", "办理变更手续", ""⟩
theorem rule_7efeecd3398a_21 (e) :
    evaluate check_7efeecd3398a_21 e = .opposed ↔ Violated check_7efeecd3398a_21 e :=
  conflict_iff _ _
example : tests check_7efeecd3398a_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宿迁市户外广告设施和店招标牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ba9de786e30
原文节选
第三十三条（节选）　设置者歇业或者被吊销营业执照的，应当自行拆除店招标牌，恢复附着物原状。
分句条件义务
-/
def check_7efeecd3398a_33 : Branch := ⟨.d, "设置者歇业或者被吊销营业执照的", "", "自行拆除店招标牌，恢复附着物原状", ""⟩
theorem rule_7efeecd3398a_33 (e) :
    evaluate check_7efeecd3398a_33 e = .opposed ↔ Violated check_7efeecd3398a_33 e :=
  conflict_iff _ _
example : tests check_7efeecd3398a_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宿迁市旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a68eb341a0771
原文节选
第二十一条（节选）　符合有关条件的，公安、应急管理、卫生健康、市场监督管理、生态环境等部门应当依法作出许可。
分句条件义务
-/
def check_7bd1d74e24e6_21 : Branch := ⟨.d, "符合有关条件的", "公安、应急管理、卫生健康、市场监督管理、生态环境等部门", "依法作出许可", ""⟩
theorem rule_7bd1d74e24e6_21 (e) :
    evaluate check_7bd1d74e24e6_21 e = .opposed ↔ Violated check_7bd1d74e24e6_21 e :=
  conflict_iff _ _
example : tests check_7bd1d74e24e6_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宿迁市旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a68eb341a0771
原文节选
第三十二条（节选）　非旅游专线道路靠近景区（点）的，应当按照有关规定就近设置上下客站点或者临时停车点。
分句条件义务
-/
def check_7bd1d74e24e6_32 : Branch := ⟨.d, "非旅游专线道路靠近景区（点）的", "", "按照有关规定就近设置上下客站点或者临时停车点", ""⟩
theorem rule_7bd1d74e24e6_32 (e) :
    evaluate check_7bd1d74e24e6_32 e = .opposed ↔ Violated check_7bd1d74e24e6_32 e :=
  conflict_iff _ _
example : tests check_7bd1d74e24e6_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宿迁市海绵城市条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843632dbe02979
原文节选
第十二条（节选）　自然资源和规划部门供应城市建设用地时，应当明确雨水年径流总量控制率、悬浮物总量削减率、可透水地面面积比例等海绵城市建设相关指标，并纳入规划条件。
条件下的两项义务
-/
def check_2e2b94654fd9_12 : Branch := ⟨.dd, "自然资源和规划部门供应城市建设用地时", "", "明确雨水年径流总量控制率、悬浮物总量削减率、可透水地面面积比例等海绵城市建设相关指标", "纳入规划条件"⟩
theorem rule_2e2b94654fd9_12 (e) :
    evaluate check_2e2b94654fd9_12 e = .opposed ↔ Violated check_2e2b94654fd9_12 e :=
  conflict_iff _ _
example : tests check_2e2b94654fd9_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宿迁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ad4d70456
原文节选
第十七条（节选）　既有建筑未设置消防车通道、消防车登高操作场地标识的，建筑物所有人或者物业服务企业应当按照相关规定进行设置，并确保其完好有效。
条件下的两项义务
-/
def check_f98c956b8467_17 : Branch := ⟨.dd, "既有建筑未设置消防车通道、消防车登高操作场地标识的", "建筑物所有人或者物业服务企业", "按照相关规定进行设置", "确保其完好有效"⟩
theorem rule_f98c956b8467_17 (e) :
    evaluate check_f98c956b8467_17 e = .opposed ↔ Violated check_f98c956b8467_17 e :=
  conflict_iff _ _
example : tests check_f98c956b8467_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宿迁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ad4d70456
原文节选
第四十五条（节选）　申请人选择不采用告知承诺方式办理的，消防监管部门应当对该场所进行检查；
分句条件义务
-/
def check_f98c956b8467_45 : Branch := ⟨.d, "申请人选择不采用告知承诺方式办理的", "消防监管部门", "对该场所进行检查", ""⟩
theorem rule_f98c956b8467_45 (e) :
    evaluate check_f98c956b8467_45 e = .opposed ↔ Violated check_f98c956b8467_45 e :=
  conflict_iff _ _
example : tests check_f98c956b8467_45 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宿迁市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee74e0b25ed3
原文节选
第十八条（节选）　确需引进的，应当进行科学评估，并依法取得批准。
条件下的两项义务
-/
def check_9c2b30aeec61_18 : Branch := ⟨.dd, "确需引进的", "", "进行科学评估", "依法取得批准"⟩
theorem rule_9c2b30aeec61_18 (e) :
    evaluate check_9c2b30aeec61_18 e = .opposed ↔ Violated check_9c2b30aeec61_18 e :=
  conflict_iff _ _
example : tests check_9c2b30aeec61_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宿迁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0850aa9302b27
原文节选
第十四条（节选）　生活垃圾分类收集设施设备不符合配置规范的，应当予以改造；
分句条件义务
-/
def check_3d363891cc18_14 : Branch := ⟨.d, "生活垃圾分类收集设施设备不符合配置规范的", "", "予以改造", ""⟩
theorem rule_3d363891cc18_14 (e) :
    evaluate check_3d363891cc18_14 e = .opposed ↔ Violated check_3d363891cc18_14 e :=
  conflict_iff _ _
example : tests check_3d363891cc18_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宿迁市电子商务产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b330010b1a71
原文节选
第三十五条（节选）　电子商务经营者在开展经营活动时，应当依法履行网络、数据安全防护及个人信息保护义务，加强网络数据安全管理。
分句条件义务
-/
def check_6b46de890ed9_35 : Branch := ⟨.d, "电子商务经营者在开展经营活动时", "", "依法履行网络、数据安全防护及个人信息保护义务，加强网络数据安全管理", ""⟩
theorem rule_6b46de890ed9_35 (e) :
    evaluate check_6b46de890ed9_35 e = .opposed ↔ Violated check_6b46de890ed9_35 e :=
  conflict_iff _ _
example : tests check_6b46de890ed9_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宿迁市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0acaf98929ad
原文节选
第三十条（节选）　行业领域信用管理部门作出将社会信用主体列入严重失信主体名单决定前，应当告知当事人作出决定的事由和依据、失信惩戒措施提示、当事人依法享有的权利；
分句条件义务
-/
def check_5079ded6f420_30 : Branch := ⟨.d, "行业领域信用管理部门作出将社会信用主体列入严重失信主体名单决定前", "", "告知当事人作出决定的事由和依据、失信惩戒措施提示、当事人依法享有的权利", ""⟩
theorem rule_5079ded6f420_30 (e) :
    evaluate check_5079ded6f420_30 e = .opposed ↔ Violated check_5079ded6f420_30 e :=
  conflict_iff _ _
example : tests check_5079ded6f420_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宿迁市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0acaf98929ad
原文节选
第四十七条（节选）　失信信息因公示期限届满、信用修复等原因停止公示的，采集、使用该信用信息的社会信用服务机构等单位应当停止使用，并及时在其对外提供服务的平台上撤除该失信信息。
条件下的两项义务
-/
def check_5079ded6f420_47 : Branch := ⟨.dd, "失信信息因公示期限届满、信用修复等原因停止公示的", "采集、使用该信用信息的社会信用服务机构等单位", "停止使用", "及时在其对外提供服务的平台上撤除该失信信息"⟩
theorem rule_5079ded6f420_47 (e) :
    evaluate check_5079ded6f420_47 e = .opposed ↔ Violated check_5079ded6f420_47 e :=
  conflict_iff _ _
example : tests check_5079ded6f420_47 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement

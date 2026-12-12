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

/- 《浙江省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f796d4381d
原文节选
第十四条（节选）　基层工会劳动法律监督员履行职责需要占用工作时间的，用人单位应当支持，不得因其履行职责扣减劳动报酬、福利待遇。
条件下的义务与禁止
-/
def check_27b8b8410cb3_14 : Branch := ⟨.db, "基层工会劳动法律监督员履行职责需要占用工作时间的", "用人单位", "支持", "因其履行职责扣减劳动报酬、福利待遇"⟩
theorem rule_27b8b8410cb3_14 (e) :
    evaluate check_27b8b8410cb3_14 e = .opposed ↔ Violated check_27b8b8410cb3_14 e :=
  conflict_iff _ _
example : tests check_27b8b8410cb3_14 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647fa573e1579
原文节选
第十六条（节选）　社会风险引发突发事件的，应当按照规定启动应急响应和处置。
分句条件义务
-/
def check_444d655d7443_16 : Branch := ⟨.d, "社会风险引发突发事件的", "", "按照规定启动应急响应和处置", ""⟩
theorem rule_444d655d7443_16 (e) :
    evaluate check_444d655d7443_16 e = .opposed ↔ Violated check_444d655d7443_16 e :=
  conflict_iff _ _
example : tests check_444d655d7443_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647fa573e1579
原文节选
第十八条（节选）　各级人民政府及有关部门、企业事业单位、社会团体作出可能对社会稳定、公共安全等造成较大影响的重大决策事项的，应当在决策前按照国家和省有关规定进行社会风险评估，制定社会风险防范措施和处置预案。
分句条件义务
-/
def check_444d655d7443_18 : Branch := ⟨.d, "各级人民政府及有关部门、企业事业单位、社会团体作出可能对社会稳定、公共安全等造成较大影响的重大决策事项的", "", "在决策前按照国家和省有关规定进行社会风险评估，制定社会风险防范措施和处置预案", ""⟩
theorem rule_444d655d7443_18 (e) :
    evaluate check_444d655d7443_18 e = .opposed ↔ Violated check_444d655d7443_18 e :=
  conflict_iff _ _
example : tests check_444d655d7443_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647fa573e1579
原文节选
第六十二条（节选）　有关部门、单位应当对平安建设考核涉及的信息和资料的真实性、完整性、准确性负责，不得瞒报、漏报、拒报。
义务与禁止
-/
def check_444d655d7443_62 : Branch := ⟨.db, "", "有关部门、单位", "对平安建设考核涉及的信息和资料的真实性、完整性、准确性负责", "瞒报、漏报、拒报"⟩
theorem rule_444d655d7443_62 (e) :
    evaluate check_444d655d7443_62 e = .opposed ↔ Violated check_444d655d7443_62 e :=
  conflict_iff _ _
example : tests check_444d655d7443_62 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《浙江省广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741f74a48a7028
原文节选
第九条（节选）　需要剪辑、拼接、修改的，应当重新报送广告审查机关进行广告审查。
分句条件义务
-/
def check_f88a3c505d39_9 : Branch := ⟨.d, "需要剪辑、拼接、修改的", "", "重新报送广告审查机关进行广告审查", ""⟩
theorem rule_f88a3c505d39_9 (e) :
    evaluate check_f88a3c505d39_9 e = .opposed ↔ Violated check_f88a3c505d39_9 e :=
  conflict_iff _ _
example : tests check_f88a3c505d39_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741f74a48a7028
原文节选
第二十六条（节选）　审查批准的，应当及时公开审查结果及广告样稿。
分句条件义务
-/
def check_f88a3c505d39_26 : Branch := ⟨.d, "审查批准的", "", "及时公开审查结果及广告样稿", ""⟩
theorem rule_f88a3c505d39_26 (e) :
    evaluate check_f88a3c505d39_26 e = .opposed ↔ Violated check_f88a3c505d39_26 e :=
  conflict_iff _ _
example : tests check_f88a3c505d39_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbb638db223e
原文节选
第十二条（节选）　业主应当将工程勘察设计项目委托给具备相应资质等级的工程勘察设计单位，不得委托给个人和不具备相应资质等级的单位。
义务与禁止
-/
def check_9a4dde59e5ff_12 : Branch := ⟨.db, "", "业主", "将工程勘察设计项目委托给具备相应资质等级的工程勘察设计单位", "委托给个人和不具备相应资质等级的单位"⟩
theorem rule_9a4dde59e5ff_12 (e) :
    evaluate check_9a4dde59e5ff_12 e = .opposed ↔ Violated check_9a4dde59e5ff_12 e :=
  conflict_iff _ _
example : tests check_9a4dde59e5ff_12 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《浙江省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128002839416f
原文节选
第二十三条（节选）　体格检查和政治审查工作人员应当在体格检查和政治审查表上签字，不得弄虚作假。
义务与禁止
-/
def check_639556777e20_23 : Branch := ⟨.db, "", "体格检查和政治审查工作人员", "在体格检查和政治审查表上签字", "弄虚作假"⟩
theorem rule_639556777e20_23 (e) :
    evaluate check_639556777e20_23 e = .opposed ↔ Violated check_639556777e20_23 e :=
  conflict_iff _ _
example : tests check_639556777e20_23 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《浙江省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128002839416f
原文节选
第三十一条（节选）　原是高等学校学生的，原学校应当准予复学。
分句条件义务
-/
def check_639556777e20_31 : Branch := ⟨.d, "原是高等学校学生的", "原学校", "准予复学", ""⟩
theorem rule_639556777e20_31 (e) :
    evaluate check_639556777e20_31 e = .opposed ↔ Violated check_639556777e20_31 e :=
  conflict_iff _ _
example : tests check_639556777e20_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128002839416f
原文节选
第三十五条（节选）　入伍前是全日制高等学校学生的，退役后原学校应当准予复学，并在学费、升学等方面享受国家和省规定的优惠政策。
条件下的两项义务
-/
def check_639556777e20_35 : Branch := ⟨.dd, "入伍前是全日制高等学校学生的", "退役后原学校", "准予复学", "在学费、升学等方面享受国家和省规定的优惠政策"⟩
theorem rule_639556777e20_35 (e) :
    evaluate check_639556777e20_35 e = .opposed ↔ Violated check_639556777e20_35 e :=
  conflict_iff _ _
example : tests check_639556777e20_35 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165562e389604b1
原文节选
第十八条（节选）　任何组织和个人不得强行指派志愿服务组织提供志愿服务，不得强迫他人从事志愿服务活动。
两项禁止
-/
def check_9333a2f21fd9_18 : Branch := ⟨.bb, "", "任何组织和个人", "强行指派志愿服务组织提供志愿服务", "强迫他人从事志愿服务活动"⟩
theorem rule_9333a2f21fd9_18 (e) :
    evaluate check_9333a2f21fd9_18 e = .opposed ↔ Violated check_9333a2f21fd9_18 e :=
  conflict_iff _ _
example : tests check_9333a2f21fd9_18 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《浙江省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165562e389604b1
原文节选
第二十条（节选）　志愿服务组织收到申请的，应当对有关信息进行核实，并及时予以答复。
条件下的两项义务
-/
def check_9333a2f21fd9_20 : Branch := ⟨.dd, "志愿服务组织收到申请的", "", "对有关信息进行核实", "及时予以答复"⟩
theorem rule_9333a2f21fd9_20 (e) :
    evaluate check_9333a2f21fd9_20 e = .opposed ↔ Violated check_9333a2f21fd9_20 e :=
  conflict_iff _ _
example : tests check_9333a2f21fd9_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1d5a2f67925
原文节选
第二十七条（节选）　从事快递经营活动的，应当符合企业法人条件，并依法取得快递业务经营许可。
条件下的两项义务
-/
def check_8621638f3179_27 : Branch := ⟨.dd, "从事快递经营活动的", "", "符合企业法人条件", "依法取得快递业务经营许可"⟩
theorem rule_8621638f3179_27 (e) :
    evaluate check_8621638f3179_27 e = .opposed ↔ Violated check_8621638f3179_27 e :=
  conflict_iff _ _
example : tests check_8621638f3179_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省快递业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1d5a2f67925
原文节选
第三十六条（节选）　快递经营企业为电子商务平台内经营者提供快递服务的，电子商务平台经营者应当为其提供必要的信息，不得利用服务协议、交易规则以及技术等手段进行不合理限制或者附加不合理条件。
条件下的义务与禁止
-/
def check_8621638f3179_36 : Branch := ⟨.db, "快递经营企业为电子商务平台内经营者提供快递服务的", "电子商务平台经营者", "为其提供必要的信息", "利用服务协议、交易规则以及技术等手段进行不合理限制或者附加不合理条件"⟩
theorem rule_8621638f3179_36 (e) :
    evaluate check_8621638f3179_36 e = .opposed ↔ Violated check_8621638f3179_36 e :=
  conflict_iff _ _
example : tests check_8621638f3179_36 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529ce138a017f
原文节选
第十一条（节选）　未委托物业服务企业实施物业管理的，应当报送居民委员会。
分句条件义务
-/
def check_3386188d33d6_11 : Branch := ⟨.d, "未委托物业服务企业实施物业管理的", "", "报送居民委员会", ""⟩
theorem rule_3386188d33d6_11 (e) :
    evaluate check_3386188d33d6_11 e = .opposed ↔ Violated check_3386188d33d6_11 e :=
  conflict_iff _ _
example : tests check_3386188d33d6_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529ce138a017f
原文节选
第十二条（节选）　可能造成房屋使用安全隐患或者当事人不改正的，应当及时报告县（市、区）住房城乡建设主管部门。
分句条件义务
-/
def check_3386188d33d6_12 : Branch := ⟨.d, "可能造成房屋使用安全隐患或者当事人不改正的", "", "及时报告县（市、区）住房城乡建设主管部门", ""⟩
theorem rule_3386188d33d6_12 (e) :
    evaluate check_3386188d33d6_12 e = .opposed ↔ Violated check_3386188d33d6_12 e :=
  conflict_iff _ _
example : tests check_3386188d33d6_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176892dce4817b7
原文节选
第十三条（节选）　各级人民政府、县级以上人民政府财政和价格部门以及执收单位不得违法设立政府非税收入项目，不得违法改变收费标准或者擅自调整收费范围。
两项禁止
-/
def check_bfbeabfd8dc9_13 : Branch := ⟨.bb, "", "各级人民政府、县级以上人民政府财政和价格部门以及执收单位", "违法设立政府非税收入项目", "违法改变收费标准或者擅自调整收费范围"⟩
theorem rule_bfbeabfd8dc9_13 (e) :
    evaluate check_bfbeabfd8dc9_13 e = .opposed ↔ Violated check_bfbeabfd8dc9_13 e :=
  conflict_iff _ _
example : tests check_bfbeabfd8dc9_13 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《浙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176892dce4817b7
原文节选
第十六条（节选）　执收单位不得隐匿、转移、截留、坐支、挪用和私分政府非税收入，不得开设政府非税收入过渡性账户。
两项禁止
-/
def check_bfbeabfd8dc9_16 : Branch := ⟨.bb, "", "执收单位", "隐匿、转移、截留、坐支、挪用和私分政府非税收入", "开设政府非税收入过渡性账户"⟩
theorem rule_bfbeabfd8dc9_16 (e) :
    evaluate check_bfbeabfd8dc9_16 e = .opposed ↔ Violated check_bfbeabfd8dc9_16 e :=
  conflict_iff _ _
example : tests check_bfbeabfd8dc9_16 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《浙江省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d
原文节选
第三十九条（节选）　国有文物收藏单位之间因举办展览、科学研究等需借用馆藏一级文物的，应当经省文物行政部门批准，并报国务院文物行政部门备案；
条件下的两项义务
-/
def check_50e39c7537f2_39 : Branch := ⟨.dd, "国有文物收藏单位之间因举办展览、科学研究等需借用馆藏一级文物的", "", "经省文物行政部门批准", "报国务院文物行政部门备案"⟩
theorem rule_50e39c7537f2_39 (e) :
    evaluate check_50e39c7537f2_39 e = .opposed ↔ Violated check_50e39c7537f2_39 e :=
  conflict_iff _ _
example : tests check_50e39c7537f2_39 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285be04a1b2d
原文节选
第四十条（节选）　对馆藏二级以下文物取样的，应当报省文物行政部门批准。
分句条件义务
-/
def check_50e39c7537f2_40 : Branch := ⟨.d, "对馆藏二级以下文物取样的", "", "报省文物行政部门批准", ""⟩
theorem rule_50e39c7537f2_40 (e) :
    evaluate check_50e39c7537f2_40 e = .opposed ↔ Violated check_50e39c7537f2_40 e :=
  conflict_iff _ _
example : tests check_50e39c7537f2_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e020498508ef
原文节选
第二十五条（节选）　旅游经营者应当依法经营、诚实守信、公平竞争，不得对与其交易的其他旅游经营者的经营活动实施不合理限制或者附加不合理条件。
义务与禁止
-/
def check_41aaf2065c3f_25 : Branch := ⟨.db, "", "旅游经营者", "依法经营、诚实守信、公平竞争", "对与其交易的其他旅游经营者的经营活动实施不合理限制或者附加不合理条件"⟩
theorem rule_41aaf2065c3f_25 (e) :
    evaluate check_41aaf2065c3f_25 e = .opposed ↔ Violated check_41aaf2065c3f_25 e :=
  conflict_iff _ _
example : tests check_41aaf2065c3f_25 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《浙江省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e020498508ef
原文节选
第二十七条（节选）　旅行社通过网络销售包价旅游服务产品的，应当在销售页面的显著位置公示组团社的名称、住所地、业务经营许可证等信息；
分句条件义务
-/
def check_41aaf2065c3f_27 : Branch := ⟨.d, "旅行社通过网络销售包价旅游服务产品的", "", "在销售页面的显著位置公示组团社的名称、住所地、业务经营许可证等信息", ""⟩
theorem rule_41aaf2065c3f_27 (e) :
    evaluate check_41aaf2065c3f_27 e = .opposed ↔ Violated check_41aaf2065c3f_27 e :=
  conflict_iff _ _
example : tests check_41aaf2065c3f_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e020498508ef
原文节选
第二十八条（节选）　旅行社以外的其他经营者以包价旅游服务产品招徕旅游者的，应当事先取得组团社的委托，并在招徕时向旅游者明示组团社信息、招徕委托书以及包价旅游服务产品的内容和标准。
条件下的两项义务
-/
def check_41aaf2065c3f_28 : Branch := ⟨.dd, "旅行社以外的其他经营者以包价旅游服务产品招徕旅游者的", "", "事先取得组团社的委托", "在招徕时向旅游者明示组团社信息、招徕委托书以及包价旅游服务产品的内容和标准"⟩
theorem rule_41aaf2065c3f_28 (e) :
    evaluate check_41aaf2065c3f_28 e = .opposed ↔ Violated check_41aaf2065c3f_28 e :=
  conflict_iff _ _
example : tests check_41aaf2065c3f_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e020498508ef
原文节选
第三十一条（节选）　提供导游网络预约服务的，应当取得旅行社业务经营许可；
分句条件义务
-/
def check_41aaf2065c3f_31 : Branch := ⟨.d, "提供导游网络预约服务的", "", "取得旅行社业务经营许可", ""⟩
theorem rule_41aaf2065c3f_31 (e) :
    evaluate check_41aaf2065c3f_31 e = .opposed ↔ Violated check_41aaf2065c3f_31 e :=
  conflict_iff _ _
example : tests check_41aaf2065c3f_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e020498508ef
原文节选
第三十三条（节选）　通过自建网站或者第三方平台销售的，应当在销售页面的显著位置公示门票价格和另行收费项目的内容、价格。
分句条件义务
-/
def check_41aaf2065c3f_33 : Branch := ⟨.d, "通过自建网站或者第三方平台销售的", "", "在销售页面的显著位置公示门票价格和另行收费项目的内容、价格", ""⟩
theorem rule_41aaf2065c3f_33 (e) :
    evaluate check_41aaf2065c3f_33 e = .opposed ↔ Violated check_41aaf2065c3f_33 e :=
  conflict_iff _ _
example : tests check_41aaf2065c3f_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e020498508ef
原文节选
第四十二条（节选）　封闭式景区开放经营前，景区的经营管理者应当向景区主管部门申请核定景区瞬时承载量和最大承载量；
分句条件义务
-/
def check_41aaf2065c3f_42 : Branch := ⟨.d, "封闭式景区开放经营前", "景区的经营管理者", "向景区主管部门申请核定景区瞬时承载量和最大承载量", ""⟩
theorem rule_41aaf2065c3f_42 (e) :
    evaluate check_41aaf2065c3f_42 e = .opposed ↔ Violated check_41aaf2065c3f_42 e :=
  conflict_iff _ _
example : tests check_41aaf2065c3f_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964812d4e417c4
原文节选
第十七条（节选）　与通信、市政等基础设施及其附属设施适宜共建共享的，应当实行共建共享。
分句条件义务
-/
def check_733d5bc98035_17 : Branch := ⟨.d, "与通信、市政等基础设施及其附属设施适宜共建共享的", "", "实行共建共享", ""⟩
theorem rule_733d5bc98035_17 (e) :
    evaluate check_733d5bc98035_17 e = .opposed ↔ Violated check_733d5bc98035_17 e :=
  conflict_iff _ _
example : tests check_733d5bc98035_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省曹娥江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176894edf45186d
原文节选
第二十条（节选）　发现水质受到污染的，应当及时依法处理并发出警示。
分句条件义务
-/
def check_cd402b52b1fa_20 : Branch := ⟨.d, "发现水质受到污染的", "", "及时依法处理并发出警示", ""⟩
theorem rule_cd402b52b1fa_20 (e) :
    evaluate check_cd402b52b1fa_20 e = .opposed ↔ Violated check_cd402b52b1fa_20 e :=
  conflict_iff _ _
example : tests check_cd402b52b1fa_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省曹娥江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176894edf45186d
原文节选
第二十六条（节选）　未经依法批准，不得在曹娥江流域新建、扩建蓄水、取水工程；
分句条件禁止
-/
def check_cd402b52b1fa_26 : Branch := ⟨.b, "未经依法批准", "", "在曹娥江流域新建、扩建蓄水、取水工程", ""⟩
theorem rule_cd402b52b1fa_26 (e) :
    evaluate check_cd402b52b1fa_26 e = .opposed ↔ Violated check_cd402b52b1fa_26 e :=
  conflict_iff _ _
example : tests check_cd402b52b1fa_26 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
原文节选
第五十三条（节选）　对情况紧急的，应当立即采取救助保护措施，并及时转介处置。
条件下的两项义务
-/
def check_ccccba7c81f0_53 : Branch := ⟨.dd, "对情况紧急的", "", "立即采取救助保护措施", "及时转介处置"⟩
theorem rule_ccccba7c81f0_53 (e) :
    evaluate check_ccccba7c81f0_53 e = .opposed ↔ Violated check_ccccba7c81f0_53 e :=
  conflict_iff _ _
example : tests check_ccccba7c81f0_53 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b912d1ba0479f
原文节选
第十八条（节选）　正式候选人名额不足的，应当在原投票提名候选人中，按得票多少依次补足并公告。
分句条件义务
-/
def check_0a37f9b61e1a_18 : Branch := ⟨.d, "正式候选人名额不足的", "", "在原投票提名候选人中，按得票多少依次补足并公告", ""⟩
theorem rule_0a37f9b61e1a_18 (e) :
    evaluate check_0a37f9b61e1a_18 e = .opposed ↔ Violated check_0a37f9b61e1a_18 e :=
  conflict_iff _ _
example : tests check_0a37f9b61e1a_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省村经济合作社组织条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176191cc4e6458b
原文节选
第三十九条（节选）　村经济合作社社员合法权益受到侵害的，各级人民政府应当依法处理；
分句条件义务
-/
def check_edb23f184acc_39 : Branch := ⟨.d, "村经济合作社社员合法权益受到侵害的", "各级人民政府", "依法处理", ""⟩
theorem rule_edb23f184acc_39 (e) :
    evaluate check_edb23f184acc_39 e = .opposed ↔ Violated check_edb23f184acc_39 e :=
  conflict_iff _ _
example : tests check_edb23f184acc_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a549a580fa5
原文节选
第十七条（节选）　对审核通过的，应当予以批准并统一编号、发布；
分句条件义务
-/
def check_93dc882ded32_17 : Branch := ⟨.d, "对审核通过的", "", "予以批准并统一编号、发布", ""⟩
theorem rule_93dc882ded32_17 (e) :
    evaluate check_93dc882ded32_17 e = .opposed ↔ Violated check_93dc882ded32_17 e :=
  conflict_iff _ _
example : tests check_93dc882ded32_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a549a580fa5
原文节选
第二十九条（节选）　企业通过电子商务平台销售商品、提供服务的，应当在商品、服务信息页面显著位置标注其执行的标准编号；
分句条件义务
-/
def check_93dc882ded32_29 : Branch := ⟨.d, "企业通过电子商务平台销售商品、提供服务的", "", "在商品、服务信息页面显著位置标注其执行的标准编号", ""⟩
theorem rule_93dc882ded32_29 (e) :
    evaluate check_93dc882ded32_29 e = .opposed ↔ Violated check_93dc882ded32_29 e :=
  conflict_iff _ _
example : tests check_93dc882ded32_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d410eff2848
原文节选
第十八条（节选）　发生机构变动情形时，应当向有关单位或者档案馆移交档案。
分句条件义务
-/
def check_d499ecdbddb1_18 : Branch := ⟨.d, "发生机构变动情形时", "", "向有关单位或者档案馆移交档案", ""⟩
theorem rule_d499ecdbddb1_18 (e) :
    evaluate check_d499ecdbddb1_18 e = .opposed ↔ Violated check_d499ecdbddb1_18 e :=
  conflict_iff _ _
example : tests check_d499ecdbddb1_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d410eff2848
原文节选
第二十七条（节选）　发生档案丢失、损毁、信息泄露等情形的，应当采取补救处理措施并及时告知委托方。
分句条件义务
-/
def check_d499ecdbddb1_27 : Branch := ⟨.d, "发生档案丢失、损毁、信息泄露等情形的", "", "采取补救处理措施并及时告知委托方", ""⟩
theorem rule_d499ecdbddb1_27 (e) :
    evaluate check_d499ecdbddb1_27 e = .opposed ↔ Violated check_d499ecdbddb1_27 e :=
  conflict_iff _ _
example : tests check_d499ecdbddb1_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704
原文节选
第十九条（节选）　计量认证评审人员应当保持独立、客观和公正，不得参与对与其所在单位具有业务竞争关系或者其他利益关系的检验机构的评审；
义务与禁止
-/
def check_07db8d648960_19 : Branch := ⟨.db, "", "计量认证评审人员", "保持独立、客观和公正", "参与对与其所在单位具有业务竞争关系或者其他利益关系的检验机构的评审"⟩
theorem rule_07db8d648960_19 (e) :
    evaluate check_07db8d648960_19 e = .opposed ↔ Violated check_07db8d648960_19 e :=
  conflict_iff _ _
example : tests check_07db8d648960_19 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《浙江省检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704
原文节选
第二十条（节选）　检验机构应当按照计量认证合格证书核定的检验服务项目从事检验服务活动，不得超越检验服务项目范围。
义务与禁止
-/
def check_07db8d648960_20 : Branch := ⟨.db, "", "检验机构", "按照计量认证合格证书核定的检验服务项目从事检验服务活动", "超越检验服务项目范围"⟩
theorem rule_07db8d648960_20 (e) :
    evaluate check_07db8d648960_20 e = .opposed ↔ Violated check_07db8d648960_20 e :=
  conflict_iff _ _
example : tests check_07db8d648960_20 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《浙江省检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704
原文节选
第三十条（节选）　检验机构不得向社会推荐或者参与推荐产品，不得以监制、监销等方式参与产品的生产经营活动。
两项禁止
-/
def check_07db8d648960_30 : Branch := ⟨.bb, "", "检验机构", "向社会推荐或者参与推荐产品", "以监制、监销等方式参与产品的生产经营活动"⟩
theorem rule_07db8d648960_30 (e) :
    evaluate check_07db8d648960_30 e = .opposed ↔ Violated check_07db8d648960_30 e :=
  conflict_iff _ _
example : tests check_07db8d648960_30 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《浙江省检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704
原文节选
第三十五条（节选）　确需委托检验机构抽样的，行政机关应当向受委托的检验机构出具委托抽样任务书，明确抽样数量、抽样要求等内容。
分句条件义务
-/
def check_07db8d648960_35 : Branch := ⟨.d, "确需委托检验机构抽样的", "行政机关", "向受委托的检验机构出具委托抽样任务书，明确抽样数量、抽样要求等内容", ""⟩
theorem rule_07db8d648960_35 (e) :
    evaluate check_07db8d648960_35 e = .opposed ↔ Violated check_07db8d648960_35 e :=
  conflict_iff _ _
example : tests check_07db8d648960_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704
原文节选
第三十九条（节选）　检验机构及其工作人员不得向被检验人索取或者收受财物，不得谋取其他利益。
两项禁止
-/
def check_07db8d648960_39 : Branch := ⟨.bb, "", "检验机构及其工作人员", "向被检验人索取或者收受财物", "谋取其他利益"⟩
theorem rule_07db8d648960_39 (e) :
    evaluate check_07db8d648960_39 e = .opposed ↔ Violated check_07db8d648960_39 e :=
  conflict_iff _ _
example : tests check_07db8d648960_39 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《浙江省检验机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e8f39d90704
原文节选
第四十二条（节选）　检验监督管理部门接到投诉、举报后，应当及时调查处理，并为举报人保密。
条件下的两项义务
-/
def check_07db8d648960_42 : Branch := ⟨.dd, "检验监督管理部门接到投诉、举报后", "", "及时调查处理", "为举报人保密"⟩
theorem rule_07db8d648960_42 (e) :
    evaluate check_07db8d648960_42 e = .opposed ↔ Violated check_07db8d648960_42 e :=
  conflict_iff _ _
example : tests check_07db8d648960_42 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869b825284b
原文节选
第二十八条（节选）　上述人员自发参加的，有关部门应当加以劝阻。
分句条件义务
-/
def check_d5c92af4539d_28 : Branch := ⟨.d, "上述人员自发参加的", "有关部门", "加以劝阻", ""⟩
theorem rule_d5c92af4539d_28 (e) :
    evaluate check_d5c92af4539d_28 e = .opposed ↔ Violated check_d5c92af4539d_28 e :=
  conflict_iff _ _
example : tests check_d5c92af4539d_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869b825284b
原文节选
第三十二条（节选）　上级人民政府以及林业行政主管部门安排森林消防经费时，应当按照统筹规划、分级负担的原则，向森林消防任务重、经济欠发达的地区倾斜。
分句条件义务
-/
def check_d5c92af4539d_32 : Branch := ⟨.d, "上级人民政府以及林业行政主管部门安排森林消防经费时", "", "按照统筹规划、分级负担的原则，向森林消防任务重、经济欠发达的地区倾斜", ""⟩
theorem rule_d5c92af4539d_32 (e) :
    evaluate check_d5c92af4539d_32 e = .opposed ↔ Violated check_d5c92af4539d_32 e :=
  conflict_iff _ _
example : tests check_d5c92af4539d_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78
原文节选
第十四条（节选）　任何单位和个人不得擅自改变国有林场、苗圃的隶属关系，不得侵占国有森林资源。
两项禁止
-/
def check_1c112990b7c6_14 : Branch := ⟨.bb, "", "任何单位和个人", "擅自改变国有林场、苗圃的隶属关系", "侵占国有森林资源"⟩
theorem rule_1c112990b7c6_14 (e) :
    evaluate check_1c112990b7c6_14 e = .opposed ↔ Violated check_1c112990b7c6_14 e :=
  conflict_iff _ _
example : tests check_1c112990b7c6_14 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《浙江省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78
原文节选
第四十八条（节选）　发生纠纷的森林、林木和林地在一个县范围内的，应当按有关规定由县、乡（镇）人民政府负责协商解决；
分句条件义务
-/
def check_1c112990b7c6_48 : Branch := ⟨.d, "发生纠纷的森林、林木和林地在一个县范围内的", "", "按有关规定由县、乡（镇）人民政府负责协商解决", ""⟩
theorem rule_1c112990b7c6_48 (e) :
    evaluate check_1c112990b7c6_48 e = .opposed ↔ Violated check_1c112990b7c6_48 e :=
  conflict_iff _ _
example : tests check_1c112990b7c6_48 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45b4c3472
原文节选
第二十条（节选）　未达到该比例的，应当按其差额人数和上年度该地区职工平均工资的百分之一百缴纳残疾人就业保障金。
分句条件义务
-/
def check_b8ea50ba8504_20 : Branch := ⟨.d, "未达到该比例的", "", "按其差额人数和上年度该地区职工平均工资的百分之一百缴纳残疾人就业保障金", ""⟩
theorem rule_b8ea50ba8504_20 (e) :
    evaluate check_b8ea50ba8504_20 e = .opposed ↔ Violated check_b8ea50ba8504_20 e :=
  conflict_iff _ _
example : tests check_b8ea50ba8504_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45b4c3472
原文节选
第二十一条（节选）　用人单位在招录工作人员时，不得歧视残疾人；
分句条件禁止
-/
def check_b8ea50ba8504_21 : Branch := ⟨.b, "用人单位在招录工作人员时", "", "歧视残疾人", ""⟩
theorem rule_b8ea50ba8504_21 (e) :
    evaluate check_b8ea50ba8504_21 e = .opposed ↔ Violated check_b8ea50ba8504_21 e :=
  conflict_iff _ _
example : tests check_b8ea50ba8504_21 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45b4c3472
原文节选
第三十五条（节选）　有关部门或者单位对侵害残疾人合法权益的行为未依法查处的，残疾人工作委员会应当向同级有关部门发出督促处理书；
分句条件义务
-/
def check_b8ea50ba8504_35 : Branch := ⟨.d, "有关部门或者单位对侵害残疾人合法权益的行为未依法查处的", "残疾人工作委员会", "向同级有关部门发出督促处理书", ""⟩
theorem rule_b8ea50ba8504_35 (e) :
    evaluate check_b8ea50ba8504_35 e = .opposed ↔ Violated check_b8ea50ba8504_35 e :=
  conflict_iff _ _
example : tests check_b8ea50ba8504_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef330c2f09
原文节选
第十七条（节选）　死亡地无火化殡仪馆的，应当就近火化。
分句条件义务
-/
def check_a5d48e7916ba_17 : Branch := ⟨.d, "死亡地无火化殡仪馆的", "", "就近火化", ""⟩
theorem rule_a5d48e7916ba_17 (e) :
    evaluate check_a5d48e7916ba_17 e = .opposed ↔ Violated check_a5d48e7916ba_17 e :=
  conflict_iff _ _
example : tests check_a5d48e7916ba_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef330c2f09
原文节选
第三十三条（节选）　制造、销售丧葬用品、殡葬设备的，应当经民政部门审核，并向工商行政管理部门申领营业执照。
条件下的两项义务
-/
def check_a5d48e7916ba_33 : Branch := ⟨.dd, "制造、销售丧葬用品、殡葬设备的", "", "经民政部门审核", "向工商行政管理部门申领营业执照"⟩
theorem rule_a5d48e7916ba_33 (e) :
    evaluate check_a5d48e7916ba_33 e = .opposed ↔ Violated check_a5d48e7916ba_33 e :=
  conflict_iff _ _
example : tests check_a5d48e7916ba_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省民生实事项目人大代表票决制规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e49a292a4353
原文节选
第六条（节选）　确需跨年度实施的，应当明确年度阶段性目标。
分句条件义务
-/
def check_c7aa86c76a68_6 : Branch := ⟨.d, "确需跨年度实施的", "", "明确年度阶段性目标", ""⟩
theorem rule_c7aa86c76a68_6 (e) :
    evaluate check_c7aa86c76a68_6 e = .opposed ↔ Violated check_c7aa86c76a68_6 e :=
  conflict_iff _ _
example : tests check_c7aa86c76a68_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省民生实事项目人大代表票决制规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e49a292a4353
原文节选
第二十四条（节选）　设区的市、县（市、区）人民代表大会常务委员会、乡镇人民代表大会主席团在民生实事项目实施情况监督工作中发现问题的，应当向本级人民政府、有关部门提出整改意见和建议；
分句条件义务
-/
def check_c7aa86c76a68_24 : Branch := ⟨.d, "设区的市、县（市、区）人民代表大会常务委员会、乡镇人民代表大会主席团在民生实事项目实施情况监督工作中发现问题的", "", "向本级人民政府、有关部门提出整改意见和建议", ""⟩
theorem rule_c7aa86c76a68_24 (e) :
    evaluate check_c7aa86c76a68_24 e = .opposed ↔ Violated check_c7aa86c76a68_24 e :=
  conflict_iff _ _
example : tests check_c7aa86c76a68_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省民用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f369a9f932c52
原文节选
第二十四条（节选）　民用机场运营人发现影响民用机场净空保护情况的，应当立即制止，并及时书面报告影响行为发生地县级以上人民政府。
条件下的两项义务
-/
def check_a1ecc1898a52_24 : Branch := ⟨.dd, "民用机场运营人发现影响民用机场净空保护情况的", "", "立即制止", "及时书面报告影响行为发生地县级以上人民政府"⟩
theorem rule_a1ecc1898a52_24 (e) :
    evaluate check_a1ecc1898a52_24 e = .opposed ↔ Violated check_a1ecc1898a52_24 e :=
  conflict_iff _ _
example : tests check_a1ecc1898a52_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省民营企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170e77b1e523720
原文节选
第三十三条（节选）　以中介服务事项作为办理行政审批条件的，应当有法律、法规或者国务院决定依据；
分句条件义务
-/
def check_e1daa62f07b2_33 : Branch := ⟨.d, "以中介服务事项作为办理行政审批条件的", "", "有法律、法规或者国务院决定依据", ""⟩
theorem rule_e1daa62f07b2_33 (e) :
    evaluate check_e1daa62f07b2_33 e = .opposed ↔ Violated check_e1daa62f07b2_33 e :=
  conflict_iff _ _
example : tests check_e1daa62f07b2_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省民营企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170e77b1e523720
原文节选
第三十六条（节选）　国家机关、事业单位、国有企业不得违反法律、法规规定和合同约定迟延支付民营企业货物、服务、工程等账款，不得在约定的付款方式之外以承兑汇票等形式延长付款期限。
两项禁止
-/
def check_e1daa62f07b2_36 : Branch := ⟨.bb, "", "国家机关、事业单位、国有企业", "违反法律、法规规定和合同约定迟延支付民营企业货物、服务、工程等账款", "在约定的付款方式之外以承兑汇票等形式延长付款期限"⟩
theorem rule_e1daa62f07b2_36 (e) :
    evaluate check_e1daa62f07b2_36 e = .opposed ↔ Violated check_e1daa62f07b2_36 e :=
  conflict_iff _ _
example : tests check_e1daa62f07b2_36 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《浙江省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648038657211f
原文节选
第十二条（节选）　需要调整固定播出时间的，应当事先征得气象台站的同意；
分句条件义务
-/
def check_7934e130489a_12 : Branch := ⟨.d, "需要调整固定播出时间的", "", "事先征得气象台站的同意", ""⟩
theorem rule_7934e130489a_12 (e) :
    evaluate check_7934e130489a_12 e = .opposed ↔ Violated check_7934e130489a_12 e :=
  conflict_iff _ _
example : tests check_7934e130489a_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648038657211f
原文节选
第十九条（节选）　当发生化学危险品泄露、核泄漏等重大突发公共安全事件时，气象主管机构应当根据突发公共事件应急预案要求，启动相应的应急气象服务。
分句条件义务
-/
def check_7934e130489a_19 : Branch := ⟨.d, "当发生化学危险品泄露、核泄漏等重大突发公共安全事件时", "气象主管机构", "根据突发公共事件应急预案要求，启动相应的应急气象服务", ""⟩
theorem rule_7934e130489a_19 (e) :
    evaluate check_7934e130489a_19 e = .opposed ↔ Violated check_7934e130489a_19 e :=
  conflict_iff _ _
example : tests check_7934e130489a_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689314bff17c9
原文节选
第十九条（节选）　其他组织和个人不得向社会发布灾害性天气警报和气象灾害预警信号，不得向社会发布混淆气象灾害预警信号的近似信号。
两项禁止
-/
def check_97c2d006f5e4_19 : Branch := ⟨.bb, "", "其他组织和个人", "向社会发布灾害性天气警报和气象灾害预警信号", "向社会发布混淆气象灾害预警信号的近似信号"⟩
theorem rule_97c2d006f5e4_19 (e) :
    evaluate check_97c2d006f5e4_19 e = .opposed ↔ Violated check_97c2d006f5e4_19 e :=
  conflict_iff _ _
example : tests check_97c2d006f5e4_19 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《浙江省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689314bff17c9
原文节选
第二十八条（节选）　暴雨、暴雪、道路结冰、大雾等引起局部地区出现交通安全隐患的，当地人民政府、有关部门应当采取限制通行等管制措施，并为乘客的基本生活提供保障。
条件下的两项义务
-/
def check_97c2d006f5e4_28 : Branch := ⟨.dd, "暴雨、暴雪、道路结冰、大雾等引起局部地区出现交通安全隐患的", "当地人民政府、有关部门", "采取限制通行等管制措施", "为乘客的基本生活提供保障"⟩
theorem rule_97c2d006f5e4_28 (e) :
    evaluate check_97c2d006f5e4_28 e = .opposed ↔ Violated check_97c2d006f5e4_28 e :=
  conflict_iff _ _
example : tests check_97c2d006f5e4_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a
原文节选
第二十九条（节选）　确需穿越主干航道的，应当保证不影响其他船舶和自身的航行安全。
分句条件义务
-/
def check_b99909327e05_29 : Branch := ⟨.d, "确需穿越主干航道的", "", "保证不影响其他船舶和自身的航行安全", ""⟩
theorem rule_b99909327e05_29 (e) :
    evaluate check_b99909327e05_29 e = .opposed ↔ Violated check_b99909327e05_29 e :=
  conflict_iff _ _
example : tests check_b99909327e05_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d998531017da3a9016f2b1a
原文节选
第四十条（节选）　未经水上搜救机构同意或者宣布结束搜救的，不得擅自停止搜救行动。
分句条件禁止
-/
def check_b99909327e05_40 : Branch := ⟨.b, "未经水上搜救机构同意或者宣布结束搜救的", "", "擅自停止搜救行动", ""⟩
theorem rule_b99909327e05_40 (e) :
    evaluate check_b99909327e05_40 e = .opposed ↔ Violated check_b99909327e05_40 e :=
  conflict_iff _ _
example : tests check_b99909327e05_40 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省水利工程安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893f2de70a18
原文节选
第二十三条（节选）　紧急情况结束后，水利工程管理单位应当返还相关费用。
分句条件义务
-/
def check_5235ea733c1f_23 : Branch := ⟨.d, "紧急情况结束后", "水利工程管理单位", "返还相关费用", ""⟩
theorem rule_5235ea733c1f_23 (e) :
    evaluate check_5235ea733c1f_23 e = .opposed ↔ Violated check_5235ea733c1f_23 e :=
  conflict_iff _ _
example : tests check_5235ea733c1f_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省水利工程安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893f2de70a18
原文节选
第三十二条（节选）　确需利用堤顶、坝顶、渠顶、戗台、护堤地和水闸工作桥兼作道路的，应当经过技术论证，不得危及水利工程的安全和正常运行。
条件下的义务与禁止
-/
def check_5235ea733c1f_32 : Branch := ⟨.db, "确需利用堤顶、坝顶、渠顶、戗台、护堤地和水闸工作桥兼作道路的", "", "经过技术论证", "危及水利工程的安全和正常运行"⟩
theorem rule_5235ea733c1f_32 (e) :
    evaluate check_5235ea733c1f_32 e = .opposed ↔ Violated check_5235ea733c1f_32 e :=
  conflict_iff _ _
example : tests check_5235ea733c1f_32 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省水利工程安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893f2de70a18
原文节选
第三十三条（节选）　不能在商定期限内恢复原状或者改建的，应当给予赔偿。
分句条件义务
-/
def check_5235ea733c1f_33 : Branch := ⟨.d, "不能在商定期限内恢复原状或者改建的", "", "给予赔偿", ""⟩
theorem rule_5235ea733c1f_33 (e) :
    evaluate check_5235ea733c1f_33 e = .opposed ↔ Violated check_5235ea733c1f_33 e :=
  conflict_iff _ _
example : tests check_5235ea733c1f_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768943bb92183b
原文节选
第十八条（节选）　无法避让的，应当提高水土流失防治标准。
分句条件义务
-/
def check_db26658be02c_18 : Branch := ⟨.d, "无法避让的", "", "提高水土流失防治标准", ""⟩
theorem rule_db26658be02c_18 (e) :
    evaluate check_db26658be02c_18 e = .opposed ↔ Violated check_db26658be02c_18 e :=
  conflict_iff _ _
example : tests check_db26658be02c_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768943bb92183b
原文节选
第三十一条（节选）　生产建设活动造成水土流失的，生产建设单位应当按照水土保持方案和技术标准进行治理；
分句条件义务
-/
def check_db26658be02c_31 : Branch := ⟨.d, "生产建设活动造成水土流失的", "生产建设单位", "按照水土保持方案和技术标准进行治理", ""⟩
theorem rule_db26658be02c_31 (e) :
    evaluate check_db26658be02c_31 e = .opposed ↔ Violated check_db26658be02c_31 e :=
  conflict_iff _ _
example : tests check_db26658be02c_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省水文管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017689489b500a52
原文节选
第八条（节选）　有关主管部门在批准前，应当征求省水行政主管部门的意见。
分句条件义务
-/
def check_611dfddf80fa_8 : Branch := ⟨.d, "有关主管部门在批准前", "", "征求省水行政主管部门的意见", ""⟩
theorem rule_611dfddf80fa_8 (e) :
    evaluate check_611dfddf80fa_8 e = .opposed ↔ Violated check_611dfddf80fa_8 e :=
  conflict_iff _ _
example : tests check_611dfddf80fa_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bd0c01bf6
原文节选
第六条（节选）　有关监督管理部门接到举报后，应当及时调查处理。
分句条件义务
-/
def check_f995474ca4e9_6 : Branch := ⟨.d, "有关监督管理部门接到举报后", "", "及时调查处理", ""⟩
theorem rule_f995474ca4e9_6 (e) :
    evaluate check_f995474ca4e9_6 e = .opposed ↔ Violated check_f995474ca4e9_6 e :=
  conflict_iff _ _
example : tests check_f995474ca4e9_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdaae3d5a75cc
原文节选
第二十八条（节选）　开发区（园区）等特定区域开发建设确需调整河湖水系的，有关管理机构应当根据河湖保护治理规划确定的控制指标与保护措施等要求，编制区域水系调整方案。
分句条件义务
-/
def check_0f4c5c2f849f_28 : Branch := ⟨.d, "开发区（园区）等特定区域开发建设确需调整河湖水系的", "有关管理机构", "根据河湖保护治理规划确定的控制指标与保护措施等要求，编制区域水系调整方案", ""⟩
theorem rule_0f4c5c2f849f_28 (e) :
    evaluate check_0f4c5c2f849f_28 e = .opposed ↔ Violated check_0f4c5c2f849f_28 e :=
  conflict_iff _ _
example : tests check_0f4c5c2f849f_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdaae3d5a75cc
原文节选
第四十一条（节选）　在河湖管理范围内开展生态旅游、运动娱乐、休闲露营等活动的，应当符合河湖保护治理规划和相关管理要求；
分句条件义务
-/
def check_0f4c5c2f849f_41 : Branch := ⟨.d, "在河湖管理范围内开展生态旅游、运动娱乐、休闲露营等活动的", "", "符合河湖保护治理规划和相关管理要求", ""⟩
theorem rule_0f4c5c2f849f_41 (e) :
    evaluate check_0f4c5c2f849f_41 e = .opposed ↔ Violated check_0f4c5c2f849f_41 e :=
  conflict_iff _ _
example : tests check_0f4c5c2f849f_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省河湖长制规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a061087fb70529
原文节选
第九条（节选）　无法处理或者劝阻无效的，应当向该河湖的乡级河湖长报告；
分句条件义务
-/
def check_f25a06d57161_9 : Branch := ⟨.d, "无法处理或者劝阻无效的", "", "向该河湖的乡级河湖长报告", ""⟩
theorem rule_f25a06d57161_9 (e) :
    evaluate check_f25a06d57161_9 e = .opposed ↔ Violated check_f25a06d57161_9 e :=
  conflict_iff _ _
example : tests check_f25a06d57161_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f59b8635d3
原文节选
第十六条（节选）　有关部门要求执法协助的，应当予以支持。
分句条件义务
-/
def check_2a1744aeb26f_16 : Branch := ⟨.d, "有关部门要求执法协助的", "", "予以支持", ""⟩
theorem rule_2a1744aeb26f_16 (e) :
    evaluate check_2a1744aeb26f_16 e = .opposed ↔ Violated check_2a1744aeb26f_16 e :=
  conflict_iff _ _
example : tests check_2a1744aeb26f_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855b21c1512
原文节选
第二十五条（节选）　法律服务机构的人员提供法律援助后，法律援助机构应当按规定向其支付办案补贴，办案补贴费在法律援助经费中列支。
分句条件义务
-/
def check_8bd008931384_25 : Branch := ⟨.d, "法律服务机构的人员提供法律援助后", "法律援助机构", "按规定向其支付办案补贴，办案补贴费在法律援助经费中列支", ""⟩
theorem rule_8bd008931384_25 (e) :
    evaluate check_8bd008931384_25 e = .opposed ↔ Violated check_8bd008931384_25 e :=
  conflict_iff _ _
example : tests check_8bd008931384_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省海塘建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018267ecf24743f2
原文节选
第二十七条（节选）　存在安全隐患的，海塘管理机构应当按照文物保护要求编制修缮加固方案，依法经文物主管部门审查同意后组织实施。
分句条件义务
-/
def check_6ee22d207577_27 : Branch := ⟨.d, "存在安全隐患的", "海塘管理机构", "按照文物保护要求编制修缮加固方案，依法经文物主管部门审查同意后组织实施", ""⟩
theorem rule_6ee22d207577_27 (e) :
    evaluate check_6ee22d207577_27 e = .opposed ↔ Violated check_6ee22d207577_27 e :=
  conflict_iff _ _
example : tests check_6ee22d207577_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
原文节选
第十七条（节选）　不能及时消除的，应当报告消防救援机构；
分句条件义务
-/
def check_3c86310b273e_17 : Branch := ⟨.d, "不能及时消除的", "", "报告消防救援机构", ""⟩
theorem rule_3c86310b273e_17 (e) :
    evaluate check_3c86310b273e_17 e = .opposed ↔ Violated check_3c86310b273e_17 e :=
  conflict_iff _ _
example : tests check_3c86310b273e_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
原文节选
第二十条（节选）　农村设有生产生活供水管网的，应当设置室外公共消火栓；
分句条件义务
-/
def check_3c86310b273e_20 : Branch := ⟨.d, "农村设有生产生活供水管网的", "", "设置室外公共消火栓", ""⟩
theorem rule_3c86310b273e_20 (e) :
    evaluate check_3c86310b273e_20 e = .opposed ↔ Violated check_3c86310b273e_20 e :=
  conflict_iff _ _
example : tests check_3c86310b273e_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
原文节选
第二十三条（节选）　其他建设工程经依法抽查不合格的，应当停止使用。
分句条件义务
-/
def check_3c86310b273e_23 : Branch := ⟨.d, "其他建设工程经依法抽查不合格的", "", "停止使用", ""⟩
theorem rule_3c86310b273e_23 (e) :
    evaluate check_3c86310b273e_23 e = .opposed ↔ Violated check_3c86310b273e_23 e :=
  conflict_iff _ _
example : tests check_3c86310b273e_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
原文节选
第二十五条（节选）　确需修改的，应当重新申请消防设计审查。
分句条件义务
-/
def check_3c86310b273e_25 : Branch := ⟨.d, "确需修改的", "", "重新申请消防设计审查", ""⟩
theorem rule_3c86310b273e_25 (e) :
    evaluate check_3c86310b273e_25 e = .opposed ↔ Violated check_3c86310b273e_25 e :=
  conflict_iff _ _
example : tests check_3c86310b273e_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017da39f31eb2ba8
原文节选
第二十七条（节选）　确需改变的，应当向住房城乡建设主管部门重新申请消防验收或者备案。
分句条件义务
-/
def check_3c86310b273e_27 : Branch := ⟨.d, "确需改变的", "", "向住房城乡建设主管部门重新申请消防验收或者备案", ""⟩
theorem rule_3c86310b273e_27 (e) :
    evaluate check_3c86310b273e_27 e = .opposed ↔ Violated check_3c86310b273e_27 e :=
  conflict_iff _ _
example : tests check_3c86310b273e_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文节选
第四十七条（节选）　任何单位和个人不得向无船名号、无船籍港、无渔业船舶证书的渔船和禁渔期内违禁作业的渔船供油、供冰，不得代冻、收购、销售、转载违禁渔获物。
两项禁止
-/
def check_1ff1733f35b3_47 : Branch := ⟨.bb, "", "任何单位和个人", "向无船名号、无船籍港、无渔业船舶证书的渔船和禁渔期内违禁作业的渔船供油、供冰", "代冻、收购、销售、转载违禁渔获物"⟩
theorem rule_1ff1733f35b3_47 (e) :
    evaluate check_1ff1733f35b3_47 e = .opposed ↔ Violated check_1ff1733f35b3_47 e :=
  conflict_iff _ _
example : tests check_1ff1733f35b3_47 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《浙江省渔港渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3a6ea30387
原文节选
第三十二条（节选）　非职务船员从事渔业生产作业的，应当符合国家规定的从业条件；
分句条件义务
-/
def check_2b02537c1054_32 : Branch := ⟨.d, "非职务船员从事渔业生产作业的", "", "符合国家规定的从业条件", ""⟩
theorem rule_2b02537c1054_32 (e) :
    evaluate check_2b02537c1054_32 e = .opposed ↔ Violated check_2b02537c1054_32 e :=
  conflict_iff _ _
example : tests check_2b02537c1054_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省港口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0652b3fc76412
原文节选
第十三条（节选）　港口岸线使用人应当按照批准的范围、功能使用港口岸线，不得擅自改变港口岸线的使用范围、功能。
义务与禁止
-/
def check_8c2858cb0fb8_13 : Branch := ⟨.db, "", "港口岸线使用人", "按照批准的范围、功能使用港口岸线", "擅自改变港口岸线的使用范围、功能"⟩
theorem rule_8c2858cb0fb8_13 (e) :
    evaluate check_8c2858cb0fb8_13 e = .opposed ↔ Violated check_8c2858cb0fb8_13 e :=
  conflict_iff _ _
example : tests check_8c2858cb0fb8_13 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《浙江省港口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0652b3fc76412
原文节选
第二十四条（节选）　承运人不能按时运输旅客的，港口经营人应当及时发布公告；
分句条件义务
-/
def check_8c2858cb0fb8_24 : Branch := ⟨.d, "承运人不能按时运输旅客的", "港口经营人", "及时发布公告", ""⟩
theorem rule_8c2858cb0fb8_24 (e) :
    evaluate check_8c2858cb0fb8_24 e = .opposed ↔ Violated check_8c2858cb0fb8_24 e :=
  conflict_iff _ _
example : tests check_8c2858cb0fb8_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省港口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0652b3fc76412
原文节选
第三十五条（节选）　发现助航标志和导航设施损坏的，应当及时向海事管理机构、航道主管部门报告。
分句条件义务
-/
def check_8c2858cb0fb8_35 : Branch := ⟨.d, "发现助航标志和导航设施损坏的", "", "及时向海事管理机构、航道主管部门报告", ""⟩
theorem rule_8c2858cb0fb8_35 (e) :
    evaluate check_8c2858cb0fb8_35 e = .opposed ↔ Violated check_8c2858cb0fb8_35 e :=
  conflict_iff _ _
example : tests check_8c2858cb0fb8_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省港口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0652b3fc76412
原文节选
第三十七条（节选）　海事管理机构或者所在地港口主管部门发现货物或者其他物体落入港口水域的，应当责令责任人限期清除；
分句条件义务
-/
def check_8c2858cb0fb8_37 : Branch := ⟨.d, "海事管理机构或者所在地港口主管部门发现货物或者其他物体落入港口水域的", "", "责令责任人限期清除", ""⟩
theorem rule_8c2858cb0fb8_37 (e) :
    evaluate check_8c2858cb0fb8_37 e = .opposed ↔ Violated check_8c2858cb0fb8_37 e :=
  conflict_iff _ _
example : tests check_8c2858cb0fb8_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d580f342b87
原文节选
第二十三条（节选）　涉及一般湿地的，应当征求设区的市或者县（市、区）相应类型湿地管理部门意见。
分句条件义务
-/
def check_bb778b941e24_23 : Branch := ⟨.d, "涉及一般湿地的", "", "征求设区的市或者县（市、区）相应类型湿地管理部门意见", ""⟩
theorem rule_bb778b941e24_23 (e) :
    evaluate check_bb778b941e24_23 e = .opposed ↔ Violated check_bb778b941e24_23 e :=
  conflict_iff _ _
example : tests check_bb778b941e24_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d63673015c
原文节选
第二十五条（节选）　燃气燃烧器具安装单位和个人应当按照国家标准和技术规范安装燃气燃烧器具，不得擅自移动燃气计量表和表前燃气设施。
义务与禁止
-/
def check_f8c3d578aea2_25 : Branch := ⟨.db, "", "燃气燃烧器具安装单位和个人", "按照国家标准和技术规范安装燃气燃烧器具", "擅自移动燃气计量表和表前燃气设施"⟩
theorem rule_f8c3d578aea2_25 (e) :
    evaluate check_f8c3d578aea2_25 e = .opposed ↔ Violated check_f8c3d578aea2_25 e :=
  conflict_iff _ _
example : tests check_f8c3d578aea2_25 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《浙江省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d63673015c
原文节选
第三十二条（节选）　建设工程施工可能影响燃气设施安全的，建设单位或者施工单位应当与燃气经营单位和个人协商，并采取相应的安全保护措施。
条件下的两项义务
-/
def check_f8c3d578aea2_32 : Branch := ⟨.dd, "建设工程施工可能影响燃气设施安全的", "建设单位或者施工单位", "与燃气经营单位和个人协商", "采取相应的安全保护措施"⟩
theorem rule_f8c3d578aea2_32 (e) :
    evaluate check_f8c3d578aea2_32 e = .opposed ↔ Violated check_f8c3d578aea2_32 e :=
  conflict_iff _ _
example : tests check_f8c3d578aea2_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d63673015c
原文节选
第三十四条（节选）　燃气设施抢修时，有关单位和个人应当给予配合，不得以任何理由阻挠或者干扰抢修作业。
条件下的义务与禁止
-/
def check_f8c3d578aea2_34 : Branch := ⟨.db, "燃气设施抢修时", "有关单位和个人", "给予配合", "以任何理由阻挠或者干扰抢修作业"⟩
theorem rule_f8c3d578aea2_34 (e) :
    evaluate check_f8c3d578aea2_34 e = .opposed ↔ Violated check_f8c3d578aea2_34 e :=
  conflict_iff _ _
example : tests check_f8c3d578aea2_34 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f11e3515
原文节选
第二十条（节选）　已建的住房无卫生户厕或者户厕未达标准要求的，应当进行建造或者改造。
分句条件义务
-/
def check_798d0aa54709_20 : Branch := ⟨.d, "已建的住房无卫生户厕或者户厕未达标准要求的", "", "进行建造或者改造", ""⟩
theorem rule_798d0aa54709_20 (e) :
    evaluate check_798d0aa54709_20 e = .opposed ↔ Violated check_798d0aa54709_20 e :=
  conflict_iff _ _
example : tests check_798d0aa54709_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4f11e3515
原文节选
第四十二条（节选）　对达不到标准要求的，应当由授予单位取消称号。
分句条件义务
-/
def check_798d0aa54709_42 : Branch := ⟨.d, "对达不到标准要求的", "", "由授予单位取消称号", ""⟩
theorem rule_798d0aa54709_42 (e) :
    evaluate check_798d0aa54709_42 e = .opposed ↔ Violated check_798d0aa54709_42 e :=
  conflict_iff _ _
example : tests check_798d0aa54709_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文节选
第三十六条（节选）　确需委托物业服务人代收有关费用的，应当签订委托代收协议，并支付相应的代收手续费。
条件下的两项义务
-/
def check_5c9164b4ade8_36 : Branch := ⟨.dd, "确需委托物业服务人代收有关费用的", "", "签订委托代收协议", "支付相应的代收手续费"⟩
theorem rule_5c9164b4ade8_36 (e) :
    evaluate check_5c9164b4ade8_36 e = .opposed ↔ Violated check_5c9164b4ade8_36 e :=
  conflict_iff _ _
example : tests check_5c9164b4ade8_36 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文节选
第三十七条（节选）　实行包干制收费方式的，应当定期公布物业共用部位、共用设施设备以及相关场地经营所得的收支情况。
分句条件义务
-/
def check_5c9164b4ade8_37 : Branch := ⟨.d, "实行包干制收费方式的", "", "定期公布物业共用部位、共用设施设备以及相关场地经营所得的收支情况", ""⟩
theorem rule_5c9164b4ade8_37 (e) :
    evaluate check_5c9164b4ade8_37 e = .opposed ↔ Violated check_5c9164b4ade8_37 e :=
  conflict_iff _ _
example : tests check_5c9164b4ade8_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省特种设备安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e81f894067c
原文节选
第九条（节选）　已投入使用的，应当暂停使用。
分句条件义务
-/
def check_1b573c856149_9 : Branch := ⟨.d, "已投入使用的", "", "暂停使用", ""⟩
theorem rule_1b573c856149_9 (e) :
    evaluate check_1b573c856149_9 e = .opposed ↔ Violated check_1b573c856149_9 e :=
  conflict_iff _ _
example : tests check_1b573c856149_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省特种设备安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e81f894067c
原文节选
第十四条（节选）　按照简易程序申请使用物业专项维修资金的，应当将维修内容、维修预算、维修单位等事项在物业管理区域内的显著位置公示，并在物业专项维修资金拨付使用完毕后一个月内将维修资金使用总额及业主分摊情况向全体业主公告。
条件下的两项义务
-/
def check_1b573c856149_14 : Branch := ⟨.dd, "按照简易程序申请使用物业专项维修资金的", "", "将维修内容、维修预算、维修单位等事项在物业管理区域内的显著位置公示", "在物业专项维修资金拨付使用完毕后一个月内将维修资金使用总额及业主分摊情况向全体业主公告"⟩
theorem rule_1b573c856149_14 (e) :
    evaluate check_1b573c856149_14 e = .opposed ↔ Violated check_1b573c856149_14 e :=
  conflict_iff _ _
example : tests check_1b573c856149_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0653115470dad
原文节选
第十五条（节选）　现有的生活垃圾分类投放、分类收集设施不符合国家、省有关标准的，应当按照规定标准逐步改造；
分句条件义务
-/
def check_8356279fe0f8_15 : Branch := ⟨.d, "现有的生活垃圾分类投放、分类收集设施不符合国家、省有关标准的", "", "按照规定标准逐步改造", ""⟩
theorem rule_8356279fe0f8_15 (e) :
    evaluate check_8356279fe0f8_15 e = .opposed ↔ Violated check_8356279fe0f8_15 e :=
  conflict_iff _ _
example : tests check_8356279fe0f8_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第十八条（节选）　确实无法避开需要跨越的，应当对相关建筑物、构筑物依法征收并给予补偿。
分句条件义务
-/
def check_db3c70e51283_18 : Branch := ⟨.d, "确实无法避开需要跨越的", "", "对相关建筑物、构筑物依法征收并给予补偿", ""⟩
theorem rule_db3c70e51283_18 (e) :
    evaluate check_db3c70e51283_18 e = .opposed ↔ Violated check_db3c70e51283_18 e :=
  conflict_iff _ _
example : tests check_db3c70e51283_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第十九条（节选）　建设单位铺（敷）设海底电缆的，应当依法办理路由调查勘测、海域使用、环境影响评价、施工许可等手续；
分句条件义务
-/
def check_db3c70e51283_19 : Branch := ⟨.d, "建设单位铺（敷）设海底电缆的", "", "依法办理路由调查勘测、海域使用、环境影响评价、施工许可等手续", ""⟩
theorem rule_db3c70e51283_19 (e) :
    evaluate check_db3c70e51283_19 e = .opposed ↔ Violated check_db3c70e51283_19 e :=
  conflict_iff _ _
example : tests check_db3c70e51283_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第二十八条（节选）　电源、储能等项目符合国家规定的并网条件、并网标准的，供电企业应当在规定期限内提供并网服务，不得擅自提高或者降低并网标准。
条件下的义务与禁止
-/
def check_db3c70e51283_28 : Branch := ⟨.db, "电源、储能等项目符合国家规定的并网条件、并网标准的", "供电企业", "在规定期限内提供并网服务", "擅自提高或者降低并网标准"⟩
theorem rule_db3c70e51283_28 (e) :
    evaluate check_db3c70e51283_28 e = .opposed ↔ Violated check_db3c70e51283_28 e :=
  conflict_iff _ _
example : tests check_db3c70e51283_28 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第三十三条（节选）　用户对信息有异议的，应当及时予以处理和答复。
分句条件义务
-/
def check_db3c70e51283_33 : Branch := ⟨.d, "用户对信息有异议的", "", "及时予以处理和答复", ""⟩
theorem rule_db3c70e51283_33 (e) :
    evaluate check_db3c70e51283_33 e = .opposed ↔ Violated check_db3c70e51283_33 e :=
  conflict_iff _ _
example : tests check_db3c70e51283_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第五十七条（节选）　用户用电设施设备存在用电安全隐患的，供电企业应当书面向用户反馈检查结果；
分句条件义务
-/
def check_db3c70e51283_57 : Branch := ⟨.d, "用户用电设施设备存在用电安全隐患的", "供电企业", "书面向用户反馈检查结果", ""⟩
theorem rule_db3c70e51283_57 (e) :
    evaluate check_db3c70e51283_57 e = .opposed ↔ Violated check_db3c70e51283_57 e :=
  conflict_iff _ _
example : tests check_db3c70e51283_57 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第五十八条（节选）　发现安全隐患的，应当出具书面整改通知书，并督促用户及时消除用电安全隐患。
条件下的两项义务
-/
def check_db3c70e51283_58 : Branch := ⟨.dd, "发现安全隐患的", "", "出具书面整改通知书", "督促用户及时消除用电安全隐患"⟩
theorem rule_db3c70e51283_58 (e) :
    evaluate check_db3c70e51283_58 e = .opposed ↔ Violated check_db3c70e51283_58 e :=
  conflict_iff _ _
example : tests check_db3c70e51283_58 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第六十九条（节选）　任何单位和个人不得妨碍、阻止电力设施所有人、管理人对电力设施进行巡查、检测、维护、抢修，不得破坏用于电力设施抢修的设备和器材。
两项禁止
-/
def check_db3c70e51283_69 : Branch := ⟨.bb, "", "任何单位和个人", "妨碍、阻止电力设施所有人、管理人对电力设施进行巡查、检测、维护、抢修", "破坏用于电力设施抢修的设备和器材"⟩
theorem rule_db3c70e51283_69 (e) :
    evaluate check_db3c70e51283_69 e = .opposed ↔ Violated check_db3c70e51283_69 e :=
  conflict_iff _ _
example : tests check_db3c70e51283_69 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《浙江省电力条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4a4dae806b8
原文节选
第七十四条（节选）　因农业、水利、交通运输、生态环境保护、测绘等作业需要进行相关活动的，应当征得电力设施所有人、管理人同意。
分句条件义务
-/
def check_db3c70e51283_74 : Branch := ⟨.d, "因农业、水利、交通运输、生态环境保护、测绘等作业需要进行相关活动的", "", "征得电力设施所有人、管理人同意", ""⟩
theorem rule_db3c70e51283_74 (e) :
    evaluate check_db3c70e51283_74 e = .opposed ↔ Violated check_db3c70e51283_74 e :=
  conflict_iff _ _
example : tests check_db3c70e51283_74 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee8017304b1f71b2216
原文节选
第九条（节选）　发现平台内销售的电动自行车违反相关法律、法规规定的，应当依法采取必要的处置措施，并向市场监督管理部门报告。
条件下的两项义务
-/
def check_a30362540735_9 : Branch := ⟨.dd, "发现平台内销售的电动自行车违反相关法律、法规规定的", "", "依法采取必要的处置措施", "向市场监督管理部门报告"⟩
theorem rule_a30362540735_9 (e) :
    evaluate check_a30362540735_9 e = .opposed ↔ Violated check_a30362540735_9 e :=
  conflict_iff _ _
example : tests check_a30362540735_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省电子商务条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1e037b705bd
原文节选
第十七条（节选）　符合确立劳动关系情形的，应当依法签订劳动合同。
分句条件义务
-/
def check_c1d8ab18291e_17 : Branch := ⟨.d, "符合确立劳动关系情形的", "", "依法签订劳动合同", ""⟩
theorem rule_c1d8ab18291e_17 (e) :
    evaluate check_c1d8ab18291e_17 e = .opposed ↔ Violated check_c1d8ab18291e_17 e :=
  conflict_iff _ _
example : tests check_c1d8ab18291e_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e4b4edb74745
原文节选
第十一条（节选）　具备条件的，应当明确实施转化工作的机构。
分句条件义务
-/
def check_d649c9985651_11 : Branch := ⟨.d, "具备条件的", "", "明确实施转化工作的机构", ""⟩
theorem rule_d649c9985651_11 (e) :
    evaluate check_d649c9985651_11 e = .opposed ↔ Violated check_d649c9985651_11 e :=
  conflict_iff _ _
example : tests check_d649c9985651_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e4b4edb74745
原文节选
第十九条（节选）　有条件的，应当建立创新型中小微企业知识产权融资风险补偿机制。
分句条件义务
-/
def check_d649c9985651_19 : Branch := ⟨.d, "有条件的", "", "建立创新型中小微企业知识产权融资风险补偿机制", ""⟩
theorem rule_d649c9985651_19 (e) :
    evaluate check_d649c9985651_19 e = .opposed ↔ Violated check_d649c9985651_19 e :=
  conflict_iff _ _
example : tests check_d649c9985651_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e4b4edb74745
原文节选
第三十五条（节选）　发现场内经营者有侵犯、假冒他人知识产权的违法行为的，应当及时制止，并立即报告所在地负有知识产权保护职责的部门。
条件下的两项义务
-/
def check_d649c9985651_35 : Branch := ⟨.dd, "发现场内经营者有侵犯、假冒他人知识产权的违法行为的", "", "及时制止", "立即报告所在地负有知识产权保护职责的部门"⟩
theorem rule_d649c9985651_35 (e) :
    evaluate check_d649c9985651_35 e = .opposed ↔ Violated check_d649c9985651_35 e :=
  conflict_iff _ _
example : tests check_d649c9985651_35 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e4b4edb74745
原文节选
第三十六条（节选）　展会主办方、承办方接到投诉后，应当采取必要措施，并及时告知被投诉人。
条件下的两项义务
-/
def check_d649c9985651_36 : Branch := ⟨.dd, "展会主办方、承办方接到投诉后", "", "采取必要措施", "及时告知被投诉人"⟩
theorem rule_d649c9985651_36 (e) :
    evaluate check_d649c9985651_36 e = .opposed ↔ Violated check_d649c9985651_36 e :=
  conflict_iff _ _
example : tests check_d649c9985651_36 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d989bba61e70
原文节选
第八条（节选）　选线方案经自然资源主管部门审核符合国土空间规划的，应当依法纳入拟建管道所在地的国土空间规划。
分句条件义务
-/
def check_2076f8be197a_8 : Branch := ⟨.d, "选线方案经自然资源主管部门审核符合国土空间规划的", "", "依法纳入拟建管道所在地的国土空间规划", ""⟩
theorem rule_2076f8be197a_8 (e) :
    evaluate check_2076f8be197a_8 e = .opposed ↔ Violated check_2076f8be197a_8 e :=
  conflict_iff _ _
example : tests check_2076f8be197a_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d989bba61e70
原文节选
第二十七条（节选）　安全防护措施备案后，任何单位和个人不得擅自修改、调整；
分句条件禁止
-/
def check_2076f8be197a_27 : Branch := ⟨.b, "安全防护措施备案后", "任何单位和个人", "擅自修改、调整", ""⟩
theorem rule_2076f8be197a_27 (e) :
    evaluate check_2076f8be197a_27 e = .opposed ↔ Violated check_2076f8be197a_27 e :=
  conflict_iff _ _
example : tests check_2076f8be197a_27 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d989bba61e70
原文节选
第四十条（节选）　未经事故调查部门的同意，不得擅自清理、移动事故现场物品。
分句条件禁止
-/
def check_2076f8be197a_40 : Branch := ⟨.b, "未经事故调查部门的同意", "", "擅自清理、移动事故现场物品", ""⟩
theorem rule_2076f8be197a_40 (e) :
    evaluate check_2076f8be197a_40 e = .opposed ↔ Violated check_2076f8be197a_40 e :=
  conflict_iff _ _
example : tests check_2076f8be197a_40 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285595b414fb
原文节选
第十三条（节选）　矿产资源规划依法批准后，必须严格执行，不得擅自变更；
条件下的义务与禁止
-/
def check_92bb65534183_13 : Branch := ⟨.db, "矿产资源规划依法批准后", "", "严格执行", "擅自变更"⟩
theorem rule_92bb65534183_13 (e) :
    evaluate check_92bb65534183_13 e = .opposed ↔ Violated check_92bb65534183_13 e :=
  conflict_iff _ _
example : tests check_92bb65534183_13 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285595b414fb
原文节选
第二十六条（节选）　开采中型以上矿床的，应当自领取采矿许可证之日起一年内进行建设或者生产；
分句条件义务
-/
def check_92bb65534183_26 : Branch := ⟨.d, "开采中型以上矿床的", "", "自领取采矿许可证之日起一年内进行建设或者生产", ""⟩
theorem rule_92bb65534183_26 (e) :
    evaluate check_92bb65534183_26 e = .opposed ↔ Violated check_92bb65534183_26 e :=
  conflict_iff _ _
example : tests check_92bb65534183_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285595b414fb
原文节选
第二十八条（节选）　采矿权人在采矿过程中，应当按照省地质矿产主管部门的规定，定期测绘并报送井上、井下采矿工程对照图或者露天开采现状图。
分句条件义务
-/
def check_92bb65534183_28 : Branch := ⟨.d, "采矿权人在采矿过程中", "", "按照省地质矿产主管部门的规定，定期测绘并报送井上、井下采矿工程对照图或者露天开采现状图", ""⟩
theorem rule_92bb65534183_28 (e) :
    evaluate check_92bb65534183_28 e = .opposed ↔ Violated check_92bb65534183_28 e :=
  conflict_iff _ _
example : tests check_92bb65534183_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682
原文节选
第十五条（节选）　本人申请有困难的，村民委员会、居民委员会应当协助其提出申请。
分句条件义务
-/
def check_f99aa438d81a_15 : Branch := ⟨.d, "本人申请有困难的", "村民委员会、居民委员会", "协助其提出申请", ""⟩
theorem rule_f99aa438d81a_15 (e) :
    evaluate check_f99aa438d81a_15 e = .opposed ↔ Violated check_f99aa438d81a_15 e :=
  conflict_iff _ _
example : tests check_f99aa438d81a_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91382e65489b
原文节选
第三十条（节选）　被强制隔离戒毒的人员在公安机关的强制隔离戒毒场所执行强制隔离戒毒三个月至六个月后，应当转至司法行政部门的强制隔离戒毒场所继续执行；
分句条件义务
-/
def check_45cded9256a2_30 : Branch := ⟨.d, "被强制隔离戒毒的人员在公安机关的强制隔离戒毒场所执行强制隔离戒毒三个月至六个月后", "", "转至司法行政部门的强制隔离戒毒场所继续执行", ""⟩
theorem rule_45cded9256a2_30 (e) :
    evaluate check_45cded9256a2_30 e = .opposed ↔ Violated check_45cded9256a2_30 e :=
  conflict_iff _ _
example : tests check_45cded9256a2_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91382e65489b
原文节选
第四十三条（节选）　其户籍所在地与现居住地不一致的，应当同时通知现居住地的乡镇人民政府、街道办事处。
分句条件义务
-/
def check_45cded9256a2_43 : Branch := ⟨.d, "其户籍所在地与现居住地不一致的", "", "同时通知现居住地的乡镇人民政府、街道办事处", ""⟩
theorem rule_45cded9256a2_43 (e) :
    evaluate check_45cded9256a2_43 e = .opposed ↔ Violated check_45cded9256a2_43 e :=
  conflict_iff _ _
example : tests check_45cded9256a2_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd3232934cf6
原文节选
第二十七条（节选）　科学技术、农业农村、卫生健康等部门发布科技项目指南时，应当设立科普项目计划；
分句条件义务
-/
def check_3d9c7892e2ec_27 : Branch := ⟨.d, "科学技术、农业农村、卫生健康等部门发布科技项目指南时", "", "设立科普项目计划", ""⟩
theorem rule_3d9c7892e2ec_27 (e) :
    evaluate check_3d9c7892e2ec_27 e = .opposed ↔ Violated check_3d9c7892e2ec_27 e :=
  conflict_iff _ _
example : tests check_3d9c7892e2ec_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c06363b12aeb
原文节选
第十条（节选）　任何单位和个人不得在粮食生产功能区内从事种植多年生经济作物、苗木、草坪和挖塘养殖等破坏耕作层的非粮食生产经营活动，不得从事取土、堆放固体废弃物等毁坏种植条件的活动。
两项禁止
-/
def check_eb63b04da706_10 : Branch := ⟨.bb, "", "任何单位和个人", "在粮食生产功能区内从事种植多年生经济作物、苗木、草坪和挖塘养殖等破坏耕作层的非粮食生产经营活动", "从事取土、堆放固体废弃物等毁坏种植条件的活动"⟩
theorem rule_eb63b04da706_10 (e) :
    evaluate check_eb63b04da706_10 e = .opposed ↔ Violated check_eb63b04da706_10 e :=
  conflict_iff _ _
example : tests check_eb63b04da706_10 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《浙江省精神卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e01fd8a530724
原文节选
第十七条（节选）　诊断结论、病情评估报告表明就诊者为严重精神障碍患者的，应当按照国家和省有关规定做好发病报告工作；
分句条件义务
-/
def check_66259d4643ca_17 : Branch := ⟨.d, "诊断结论、病情评估报告表明就诊者为严重精神障碍患者的", "", "按照国家和省有关规定做好发病报告工作", ""⟩
theorem rule_66259d4643ca_17 (e) :
    evaluate check_66259d4643ca_17 e = .opposed ↔ Violated check_66259d4643ca_17 e :=
  conflict_iff _ _
example : tests check_66259d4643ca_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8e08235473d
原文节选
第三十九条（节选）　任何组织或者个人不得利用红十字标志和名称牟利，不得以任何形式冒用、滥用、篡改红十字标志和名称。
两项禁止
-/
def check_2f95ac4c9517_39 : Branch := ⟨.bb, "", "任何组织或者个人", "利用红十字标志和名称牟利", "以任何形式冒用、滥用、篡改红十字标志和名称"⟩
theorem rule_2f95ac4c9517_39 (e) :
    evaluate check_2f95ac4c9517_39 e = .opposed ↔ Violated check_2f95ac4c9517_39 e :=
  conflict_iff _ _
example : tests check_2f95ac4c9517_39 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《浙江省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f27e09c971f63
原文节选
第二十五条（节选）　非国有不可移动红色资源的保护责任人缺乏修缮能力的，设区的市、县（市、区）人民政府及红色资源保护传承有关部门应当给予支持；
分句条件义务
-/
def check_a0a93f3d2fce_25 : Branch := ⟨.d, "非国有不可移动红色资源的保护责任人缺乏修缮能力的", "设区的市、县（市、区）人民政府及红色资源保护传承有关部门", "给予支持", ""⟩
theorem rule_a0a93f3d2fce_25 (e) :
    evaluate check_a0a93f3d2fce_25 e = .opposed ↔ Violated check_a0a93f3d2fce_25 e :=
  conflict_iff _ _
example : tests check_a0a93f3d2fce_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省统计工作监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f78cd41742b1
原文节选
第十五条（节选）　统计人员因依法履行职责而受到地方、部门、单位领导人打击报复的，有关地方、部门、单位应当及时纠正，并恢复其名誉。
条件下的两项义务
-/
def check_c35b945643f9_15 : Branch := ⟨.dd, "统计人员因依法履行职责而受到地方、部门、单位领导人打击报复的", "有关地方、部门、单位", "及时纠正", "恢复其名誉"⟩
theorem rule_c35b945643f9_15 (e) :
    evaluate check_c35b945643f9_15 e = .opposed ↔ Violated check_c35b945643f9_15 e :=
  conflict_iff _ _
example : tests check_c35b945643f9_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d2d9de0127
原文节选
第十四条（节选）　不符合绿色建筑强制性标准或者未落实节能审查意见的，不得出具施工图设计文件审查合格证书。
分句条件禁止
-/
def check_1084ab218d70_14 : Branch := ⟨.b, "不符合绿色建筑强制性标准或者未落实节能审查意见的", "", "出具施工图设计文件审查合格证书", ""⟩
theorem rule_1084ab218d70_14 (e) :
    evaluate check_1084ab218d70_14 e = .opposed ↔ Violated check_1084ab218d70_14 e :=
  conflict_iff _ _
example : tests check_1084ab218d70_14 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60
原文节选
第四十六条（节选）　用人单位应当如实提供资料，不得拒绝、隐瞒。
义务与禁止
-/
def check_e81b1a594a42_46 : Branch := ⟨.db, "", "用人单位", "如实提供资料", "拒绝、隐瞒"⟩
theorem rule_e81b1a594a42_46 (e) :
    evaluate check_e81b1a594a42_46 e = .opposed ↔ Violated check_e81b1a594a42_46 e :=
  conflict_iff _ _
example : tests check_e81b1a594a42_46 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《浙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176888db0911552
原文节选
第十六条（节选）　造成渔业资源损失的，应当依法予以补偿。
分句条件义务
-/
def check_ca370df2a79b_16 : Branch := ⟨.d, "造成渔业资源损失的", "", "依法予以补偿", ""⟩
theorem rule_ca370df2a79b_16 (e) :
    evaluate check_ca370df2a79b_16 e = .opposed ↔ Violated check_ca370df2a79b_16 e :=
  conflict_iff _ _
example : tests check_ca370df2a79b_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176888db0911552
原文节选
第三十一条（节选）　确实难以保持航道原有船舶通过能力的，应当采取其他相应的补救措施。
分句条件义务
-/
def check_ca370df2a79b_31 : Branch := ⟨.d, "确实难以保持航道原有船舶通过能力的", "", "采取其他相应的补救措施", ""⟩
theorem rule_ca370df2a79b_31 (e) :
    evaluate check_ca370df2a79b_31 e = .opposed ↔ Violated check_ca370df2a79b_31 e :=
  conflict_iff _ _
example : tests check_ca370df2a79b_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176888db0911552
原文节选
第三十六条（节选）　修建涉航建筑物或者设置采砂、打捞、钻探等水上作业区的，有关单位或者个人应当自行或者委托专业航标养护单位，按照有关技术规范设置、维护专用航标和必要的辅助设施。
分句条件义务
-/
def check_ca370df2a79b_36 : Branch := ⟨.d, "修建涉航建筑物或者设置采砂、打捞、钻探等水上作业区的", "有关单位或者个人", "自行或者委托专业航标养护单位，按照有关技术规范设置、维护专用航标和必要的辅助设施", ""⟩
theorem rule_ca370df2a79b_36 (e) :
    evaluate check_ca370df2a79b_36 e = .opposed ↔ Violated check_ca370df2a79b_36 e :=
  conflict_iff _ _
example : tests check_ca370df2a79b_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017684388200039d
原文节选
第二十条（节选）　疾病预防控制机构接到通知后，应当及时进行检测。
分句条件义务
-/
def check_c27d52a2c860_20 : Branch := ⟨.d, "疾病预防控制机构接到通知后", "", "及时进行检测", ""⟩
theorem rule_c27d52a2c860_20 (e) :
    evaluate check_c27d52a2c860_20 e = .opposed ↔ Violated check_c27d52a2c860_20 e :=
  conflict_iff _ _
example : tests check_c27d52a2c860_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176843db29103b1
原文节选
第八条（节选）　公安机关接到申请或者举荐后，应当及时调查、核实；
分句条件义务
-/
def check_a218555e218d_8 : Branch := ⟨.d, "公安机关接到申请或者举荐后", "", "及时调查、核实", ""⟩
theorem rule_a218555e218d_8 (e) :
    evaluate check_a218555e218d_8 e = .opposed ↔ Violated check_a218555e218d_8 e :=
  conflict_iff _ _
example : tests check_a218555e218d_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176843db29103b1
原文节选
第十五条（节选）　医疗单位对见义勇为受伤的人员应当及时组织抢救和治疗，不得以任何借口推诿、拒绝或者拖延。
义务与禁止
-/
def check_a218555e218d_15 : Branch := ⟨.db, "", "医疗单位对见义勇为受伤的人员", "及时组织抢救和治疗", "以任何借口推诿、拒绝或者拖延"⟩
theorem rule_a218555e218d_15 (e) :
    evaluate check_a218555e218d_15 e = .opposed ↔ Violated check_a218555e218d_15 e :=
  conflict_iff _ _
example : tests check_a218555e218d_15 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《浙江省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e9161eb071d
原文节选
第十四条（节选）　未经授权，任何单位和个人不得从事计量器具强制检定。
分句条件禁止
-/
def check_1bc26374fed5_14 : Branch := ⟨.b, "未经授权", "任何单位和个人", "从事计量器具强制检定", ""⟩
theorem rule_1bc26374fed5_14 (e) :
    evaluate check_1bc26374fed5_14 e = .opposed ↔ Violated check_1bc26374fed5_14 e :=
  conflict_iff _ _
example : tests check_1bc26374fed5_14 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e9161eb071d
原文节选
第二十七条（节选）　国家未作规定的，应当在本省规定的范围内。
分句条件义务
-/
def check_1bc26374fed5_27 : Branch := ⟨.d, "国家未作规定的", "", "在本省规定的范围内", ""⟩
theorem rule_1bc26374fed5_27 (e) :
    evaluate check_1bc26374fed5_27 e = .opposed ↔ Violated check_1bc26374fed5_27 e :=
  conflict_iff _ _
example : tests check_1bc26374fed5_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e9161eb071d
原文节选
第二十八条（节选）　集贸市场等商品交易市场、展销会、商场、超市的商品交易以量值作为结算依据的，其举办者或者经营者应当在显著位置设置经强制检定合格的公平秤等计量器具，供公众无偿使用。
分句条件义务
-/
def check_1bc26374fed5_28 : Branch := ⟨.d, "集贸市场等商品交易市场、展销会、商场、超市的商品交易以量值作为结算依据的", "其举办者或者经营者", "在显著位置设置经强制检定合格的公平秤等计量器具，供公众无偿使用", ""⟩
theorem rule_1bc26374fed5_28 (e) :
    evaluate check_1bc26374fed5_28 e = .opposed ↔ Violated check_1bc26374fed5_28 e :=
  conflict_iff _ _
example : tests check_1bc26374fed5_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d8aa02016d
原文节选
第九条（节选）　自然资源主管部门发现城镇违法建筑正在建设中的，应当责令当事人停止建设；
分句条件义务
-/
def check_da4b94333363_9 : Branch := ⟨.d, "自然资源主管部门发现城镇违法建筑正在建设中的", "", "责令当事人停止建设", ""⟩
theorem rule_da4b94333363_9 (e) :
    evaluate check_da4b94333363_9 e = .opposed ↔ Violated check_da4b94333363_9 e :=
  conflict_iff _ _
example : tests check_da4b94333363_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d8aa02016d
原文节选
第十四条（节选）　当事人提出的事实、理由或者证据成立的，应当予以采纳；
分句条件义务
-/
def check_da4b94333363_14 : Branch := ⟨.d, "当事人提出的事实、理由或者证据成立的", "", "予以采纳", ""⟩
theorem rule_da4b94333363_14 (e) :
    evaluate check_da4b94333363_14 e = .opposed ↔ Violated check_da4b94333363_14 e :=
  conflict_iff _ _
example : tests check_da4b94333363_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《浙江省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d8aa02016d
原文节选
第十五条（节选）　违法建筑当事人收到限期拆除违法建筑决定后，应当在决定载明的期限内自行拆除违法建筑；
分句条件义务
-/
def check_da4b94333363_15 : Branch := ⟨.d, "违法建筑当事人收到限期拆除违法建筑决定后", "", "在决定载明的期限内自行拆除违法建筑", ""⟩
theorem rule_da4b94333363_15 (e) :
    evaluate check_da4b94333363_15 e = .opposed ↔ Violated check_da4b94333363_15 e :=
  conflict_iff _ _
example : tests check_da4b94333363_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement

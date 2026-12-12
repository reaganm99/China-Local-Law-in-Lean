import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《承德市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca247eb574d5
原文节选
第四十八条（节选）　市人民代表大会各专门委员会、常务委员会工作机构应当会同有关部门加强法规解读宣传和立法工作宣传，
会同办理
-/
def check_76f97ed2bf2d_48 : Rule := ⟨.joint, "市人民代表大会各专门委员会、常务委员会工作机构", "会同有关部门", "加强法规解读宣传和立法工作宣传"⟩
theorem rule_76f97ed2bf2d_48 (e : Evidence) :
    review check_76f97ed2bf2d_48 e = .complete ↔ fulfilled check_76f97ed2bf2d_48 e :=
  complete_iff check_76f97ed2bf2d_48 e
example : tests check_76f97ed2bf2d_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《承德市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca1f57e47481
原文节选
第十八条（节选）　农业投入品生产者、销售者、使用者应当及时回收农药、兽药、肥料等农业投入品的包装废弃物和农用薄膜，
及时办理
-/
def check_4d5eaad957ba_18 : Rule := ⟨.time, "农业投入品生产者、销售者、使用者", "及时", "回收农药、兽药、肥料等农业投入品的包装废弃物和农用薄膜"⟩
theorem rule_4d5eaad957ba_18 (e : Evidence) :
    review check_4d5eaad957ba_18 e = .complete ↔ fulfilled check_4d5eaad957ba_18 e :=
  complete_iff check_4d5eaad957ba_18 e
example : tests check_4d5eaad957ba_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《承德市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca1f57e47481
原文节选
第二十五条（节选）　发生突发事件造成或者可能造成土壤污染的，各级人民政府及其有关部门、相关企业事业单位以及其他生产经营者应当立即采取相关应急措施，
立即办理
-/
def check_4d5eaad957ba_25 : Rule := ⟨.time, "发生突发事件造成或者可能造成土壤污染的，各级人民政府及其有关部门、相关企业事业单位以及其他生产经营者", "立即", "采取相关应急措施"⟩
theorem rule_4d5eaad957ba_25 (e : Evidence) :
    review check_4d5eaad957ba_25 e = .complete ↔ fulfilled check_4d5eaad957ba_25 e :=
  complete_iff check_4d5eaad957ba_25 e
example : tests check_4d5eaad957ba_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《承德市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca1f57e47481
原文节选
第二十七条（节选）　市人民政府生态环境主管部门应当会同自然资源和规划主管部门建立市级专家评审制度，
会同办理
-/
def check_4d5eaad957ba_27 : Rule := ⟨.joint, "市人民政府生态环境主管部门", "会同自然资源和规划主管部门", "建立市级专家评审制度"⟩
theorem rule_4d5eaad957ba_27 (e : Evidence) :
    review check_4d5eaad957ba_27 e = .complete ↔ fulfilled check_4d5eaad957ba_27 e :=
  complete_iff check_4d5eaad957ba_27 e
example : tests check_4d5eaad957ba_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《承德市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca1f57e47481
原文节选
第三十一条（节选）　有关部门应当向社会公布热线电话、信函地址、电子邮箱、政府网站、微信平台等举报途径，
社会公开
-/
def check_4d5eaad957ba_31 : Rule := ⟨.publicNotice, "有关部门", "向社会", "公布热线电话、信函地址、电子邮箱、政府网站、微信平台等举报途径"⟩
theorem rule_4d5eaad957ba_31 (e : Evidence) :
    review check_4d5eaad957ba_31 e = .complete ↔ fulfilled check_4d5eaad957ba_31 e :=
  complete_iff check_4d5eaad957ba_31 e
example : tests check_4d5eaad957ba_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《承德市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b72d1dd750a5
原文节选
第十三条（节选）　热源单位、供热单位对其运营管理的供热设施，应当定期检查维护、维修和更新改造，
周期办理
-/
def check_8bd86154a2e1_13 : Rule := ⟨.period, "热源单位、供热单位对其运营管理的供热设施，", "定期", "检查维护、维修和更新改造"⟩
theorem rule_8bd86154a2e1_13 (e : Evidence) :
    review check_8bd86154a2e1_13 e = .complete ↔ fulfilled check_8bd86154a2e1_13 e :=
  complete_iff check_8bd86154a2e1_13 e
example : tests check_8bd86154a2e1_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《承德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0e5f5534797
原文节选
第十条（节选）　进行建设工程施工，应当按照有关法律法规规定采取防治污染措施，
依指定依据办理
-/
def check_08bf0beaa2b4_10 : Rule := ⟨.basis, "进行建设工程施工，", "按照有关法律法规规定", "采取防治污染措施"⟩
theorem rule_08bf0beaa2b4_10 (e : Evidence) :
    review check_08bf0beaa2b4_10 e = .complete ↔ fulfilled check_08bf0beaa2b4_10 e :=
  complete_iff check_08bf0beaa2b4_10 e
example : tests check_08bf0beaa2b4_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《承德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0e5f5534797
原文节选
第十一条（节选）　出现污损、缺失、移位等影响市容和公共安全的，责任人应当及时清洁、修复、更换，
及时办理
-/
def check_08bf0beaa2b4_11 : Rule := ⟨.time, "出现污损、缺失、移位等影响市容和公共安全的，责任人", "及时", "清洁、修复、更换"⟩
theorem rule_08bf0beaa2b4_11 (e : Evidence) :
    review check_08bf0beaa2b4_11 e = .complete ↔ fulfilled check_08bf0beaa2b4_11 e :=
  complete_iff check_08bf0beaa2b4_11 e
example : tests check_08bf0beaa2b4_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《承德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0e5f5534797
原文节选
第十六条（节选）　影响交通、消防安全以及居民生活和工作的霓虹灯、电子显示屏，设置单位应当及时整修或者拆除。
及时办理
-/
def check_08bf0beaa2b4_16 : Rule := ⟨.time, "影响交通、消防安全以及居民生活和工作的霓虹灯、电子显示屏，设置单位", "及时", "整修或者拆除"⟩
theorem rule_08bf0beaa2b4_16 (e : Evidence) :
    review check_08bf0beaa2b4_16 e = .complete ↔ fulfilled check_08bf0beaa2b4_16 e :=
  complete_iff check_08bf0beaa2b4_16 e
example : tests check_08bf0beaa2b4_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《承德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0e5f5534797
原文节选
第二十二条（节选）　负责清理的单位或者个人，应当及时清运、消毒、密闭运输，
及时办理
-/
def check_08bf0beaa2b4_22 : Rule := ⟨.time, "负责清理的单位或者个人，", "及时", "清运、消毒、密闭运输"⟩
theorem rule_08bf0beaa2b4_22 (e : Evidence) :
    review check_08bf0beaa2b4_22 e = .complete ↔ fulfilled check_08bf0beaa2b4_22 e :=
  complete_iff check_08bf0beaa2b4_22 e
example : tests check_08bf0beaa2b4_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《承德市城镇住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315f972b52a85
原文节选
第十条（节选）　业主委员会成立后,筹备组应当及时向业主委员会移交筹备期间的全部资料,移交后筹备组自行解散。
及时办理
-/
def check_cde8c0d8a177_10 : Rule := ⟨.time, "业主委员会成立后,筹备组", "及时", "向业主委员会移交筹备期间的全部资料,移交后筹备组自行解散"⟩
theorem rule_cde8c0d8a177_10 (e : Evidence) :
    review check_cde8c0d8a177_10 e = .complete ↔ fulfilled check_cde8c0d8a177_10 e :=
  complete_iff check_cde8c0d8a177_10 e
example : tests check_cde8c0d8a177_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《承德市城镇住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315f972b52a85
原文节选
第三十条（节选）　物业存在安全隐患，危及公共利益及他人合法权益时，物业服务人、相关责任人应当及时组织维修、排除隐患，
及时办理
-/
def check_cde8c0d8a177_30 : Rule := ⟨.time, "物业存在安全隐患，危及公共利益及他人合法权益时，物业服务人、相关责任人", "及时", "组织维修、排除隐患"⟩
theorem rule_cde8c0d8a177_30 (e : Evidence) :
    review check_cde8c0d8a177_30 e = .complete ↔ fulfilled check_cde8c0d8a177_30 e :=
  complete_iff check_cde8c0d8a177_30 e
example : tests check_cde8c0d8a177_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《承德市基层矛盾纠纷排查化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b468f2f337b1
原文节选
第三十二条（节选）　负责矛盾纠纷化解工作的单位、组织，应当及时将矛盾纠纷化解情况备案存档，
及时办理
-/
def check_c6a337a87b6d_32 : Rule := ⟨.time, "负责矛盾纠纷化解工作的单位、组织，", "及时", "将矛盾纠纷化解情况备案存档"⟩
theorem rule_c6a337a87b6d_32 (e : Evidence) :
    review check_c6a337a87b6d_32 e = .complete ↔ fulfilled check_c6a337a87b6d_32 e :=
  complete_iff check_c6a337a87b6d_32 e
example : tests check_c6a337a87b6d_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《承德市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019034ac16e34a48
原文节选
第六条（节选）　生态环境主管部门应当会同相关部门制定生产调控方案，
会同办理
-/
def check_6aecc2db863b_6 : Rule := ⟨.joint, "生态环境主管部门", "会同相关部门", "制定生产调控方案"⟩
theorem rule_6aecc2db863b_6 (e : Evidence) :
    review check_6aecc2db863b_6 e = .complete ↔ fulfilled check_6aecc2db863b_6 e :=
  complete_iff check_6aecc2db863b_6 e
example : tests check_6aecc2db863b_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《承德市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019034ac16e34a48
原文节选
第九条（节选）　企业事业单位和其他生产经营者向大气排放污染物的，应当按照有关规定设置监测点位和采样监测平台，
依指定依据办理
-/
def check_6aecc2db863b_9 : Rule := ⟨.basis, "企业事业单位和其他生产经营者向大气排放污染物的，", "按照有关规定", "设置监测点位和采样监测平台"⟩
theorem rule_6aecc2db863b_9 (e : Evidence) :
    review check_6aecc2db863b_9 e = .complete ↔ fulfilled check_6aecc2db863b_9 e :=
  complete_iff check_6aecc2db863b_9 e
example : tests check_6aecc2db863b_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《承德市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174345a04cf7e26
原文节选
第六条（节选）　市、县（市、区）文物主管部门应当会同有关部门组织编制工业遗产保护与利用专项规划，
会同办理
-/
def check_0e2179c0ff4c_6 : Rule := ⟨.joint, "市、县（市、区）文物主管部门", "会同有关部门", "组织编制工业遗产保护与利用专项规划"⟩
theorem rule_0e2179c0ff4c_6 (e : Evidence) :
    review check_0e2179c0ff4c_6 e = .complete ↔ fulfilled check_0e2179c0ff4c_6 e :=
  complete_iff check_0e2179c0ff4c_6 e
example : tests check_0e2179c0ff4c_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《承德市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174345a04cf7e26
原文节选
第十六条（节选）　工业遗产确定公布后一年内，文物主管部门应当及时设立标识、界桩等保护设施。
及时办理
-/
def check_0e2179c0ff4c_16 : Rule := ⟨.time, "工业遗产确定公布后一年内，文物主管部门", "及时", "设立标识、界桩等保护设施"⟩
theorem rule_0e2179c0ff4c_16 (e : Evidence) :
    review check_0e2179c0ff4c_16 e = .complete ↔ fulfilled check_0e2179c0ff4c_16 e :=
  complete_iff check_0e2179c0ff4c_16 e
example : tests check_0e2179c0ff4c_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《承德市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e052947d10ca1
原文节选
第十九条（节选）　市、县（市、区）人民政府及有关部门、精神文明建设委员会及其办事机构，应当定期组织开展文明城市、文明村镇、文明单位、文明家庭、文明校园等创建活动。
周期办理
-/
def check_f63ef00251ed_19 : Rule := ⟨.period, "市、县（市、区）人民政府及有关部门、精神文明建设委员会及其办事机构，", "定期", "组织开展文明城市、文明村镇、文明单位、文明家庭、文明校园等创建活动"⟩
theorem rule_f63ef00251ed_19 (e : Evidence) :
    review check_f63ef00251ed_19 e = .complete ↔ fulfilled check_f63ef00251ed_19 e :=
  complete_iff check_f63ef00251ed_19 e
example : tests check_f63ef00251ed_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《承德市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018315f634933209
原文节选
第十七条（节选）　旅游者人数可能达到最大承载量时，景区应当向社会公告并向当地人民政府报告，
社会公开
-/
def check_6c421be4ed2c_17 : Rule := ⟨.publicNotice, "旅游者人数可能达到最大承载量时，景区", "向社会", "公告并向当地人民政府报告"⟩
theorem rule_6c421be4ed2c_17 (e : Evidence) :
    review check_6c421be4ed2c_17 e = .complete ↔ fulfilled check_6c421be4ed2c_17 e :=
  complete_iff check_6c421be4ed2c_17 e
example : tests check_6c421be4ed2c_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《承德市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f13cf6750d
原文节选
第二十二条（节选）　公安机关设置和调整道路停车泊位，应当书面征求有关主管部门意见。
书面方式
-/
def check_7715a93d7ca0_22 : Rule := ⟨.written, "公安机关设置和调整道路停车泊位，", "书面", "征求有关主管部门意见"⟩
theorem rule_7715a93d7ca0_22 (e : Evidence) :
    review check_7715a93d7ca0_22 e = .complete ↔ fulfilled check_7715a93d7ca0_22 e :=
  complete_iff check_7715a93d7ca0_22 e
example : tests check_7715a93d7ca0_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《承德市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f13cf6750d
原文节选
第二十四条（节选）　道路停车泊位评估调整情况应当及时向社会公布。
及时办理
-/
def check_7715a93d7ca0_24 : Rule := ⟨.time, "道路停车泊位评估调整情况", "及时", "向社会公布"⟩
theorem rule_7715a93d7ca0_24 (e : Evidence) :
    review check_7715a93d7ca0_24 e = .complete ↔ fulfilled check_7715a93d7ca0_24 e :=
  complete_iff check_7715a93d7ca0_24 e
example : tests check_7715a93d7ca0_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《承德市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51c2a0552f1
原文节选
第二十条（节选）　体育主管部门应当会同有关部门组织实施全民健身计划，
会同办理
-/
def check_aab4eb1745e5_20 : Rule := ⟨.joint, "体育主管部门", "会同有关部门", "组织实施全民健身计划"⟩
theorem rule_aab4eb1745e5_20 (e : Evidence) :
    review check_aab4eb1745e5_20 e = .complete ↔ fulfilled check_aab4eb1745e5_20 e :=
  complete_iff check_aab4eb1745e5_20 e
example : tests check_aab4eb1745e5_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《承德市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee63a29186972
原文节选
第十一条（节选）　政府投资项目所需资金应当按照国家有关规定落实到位，
依指定依据办理
-/
def check_c9bfc578c8ab_11 : Rule := ⟨.basis, "政府投资项目所需资金", "按照国家有关规定", "落实到位"⟩
theorem rule_c9bfc578c8ab_11 (e : Evidence) :
    review check_c9bfc578c8ab_11 e = .complete ↔ fulfilled check_c9bfc578c8ab_11 e :=
  complete_iff check_c9bfc578c8ab_11 e
example : tests check_c9bfc578c8ab_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《承德市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee63a29186972
原文节选
第十八条（节选）　市社会信用主管部门应当及时接收公共信用信息提供单位报送的信息。
及时办理
-/
def check_c9bfc578c8ab_18 : Rule := ⟨.time, "市社会信用主管部门", "及时", "接收公共信用信息提供单位报送的信息"⟩
theorem rule_c9bfc578c8ab_18 (e : Evidence) :
    review check_c9bfc578c8ab_18 e = .complete ↔ fulfilled check_c9bfc578c8ab_18 e :=
  complete_iff check_c9bfc578c8ab_18 e
example : tests check_c9bfc578c8ab_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《承德市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee63a29186972
原文节选
第二十八条（节选）　社会信用主管部门应当会同有关部门建立健全社会信用主体权益保护制度，
会同办理
-/
def check_c9bfc578c8ab_28 : Rule := ⟨.joint, "社会信用主管部门", "会同有关部门", "建立健全社会信用主体权益保护制度"⟩
theorem rule_c9bfc578c8ab_28 (e : Evidence) :
    review check_c9bfc578c8ab_28 e = .complete ↔ fulfilled check_c9bfc578c8ab_28 e :=
  complete_iff check_c9bfc578c8ab_28 e
example : tests check_c9bfc578c8ab_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《承德市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916919262f31ac
原文节选
第二十五条（节选）　市、县级人民政府水行政主管部门应当会同社会信用信息工作主管部门建立健全节约用水信用管理制度，
会同办理
-/
def check_3a026e843f07_25 : Rule := ⟨.joint, "市、县级人民政府水行政主管部门", "会同社会信用信息工作主管部门", "建立健全节约用水信用管理制度"⟩
theorem rule_3a026e843f07_25 (e : Evidence) :
    review check_3a026e843f07_25 e = .complete ↔ fulfilled check_3a026e843f07_25 e :=
  complete_iff check_3a026e843f07_25 e
example : tests check_3a026e843f07_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《承德市非物质文化遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff059b244c6
原文节选
第十五条（节选）　市、县级人民政府旅游和文化主管部门应当会同有关部门加强非物质文化遗产知识产权保护，
会同办理
-/
def check_e1996166b936_15 : Rule := ⟨.joint, "市、县级人民政府旅游和文化主管部门", "会同有关部门", "加强非物质文化遗产知识产权保护"⟩
theorem rule_e1996166b936_15 (e : Evidence) :
    review check_e1996166b936_15 e = .complete ↔ fulfilled check_e1996166b936_15 e :=
  complete_iff check_e1996166b936_15 e
example : tests check_e1996166b936_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

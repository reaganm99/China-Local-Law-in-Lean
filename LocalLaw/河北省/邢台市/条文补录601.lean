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

/- 《邢台市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a61162c782b73
原文节选
第十一条（节选）　确需修改的，应当按照原审批程序报送审批。
分句条件义务
-/
def check_4c5890a747ac_11 : Branch := ⟨.d, "确需修改的", "", "按照原审批程序报送审批", ""⟩
theorem rule_4c5890a747ac_11 (e) :
    evaluate check_4c5890a747ac_11 e = .opposed ↔ Violated check_4c5890a747ac_11 e :=
  conflict_iff _ _
example : tests check_4c5890a747ac_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邢台市住宅小区消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15373c60335ba
原文节选
第十二条（节选）　任何单位、个人不得损坏、挪用或者擅自拆除、停用消防设施、器材，不得埋压、圈占、遮挡消火栓或者占用防火间距；
两项禁止
-/
def check_7ea45063f623_12 : Branch := ⟨.bb, "", "任何单位、个人", "损坏、挪用或者擅自拆除、停用消防设施、器材", "埋压、圈占、遮挡消火栓或者占用防火间距"⟩
theorem rule_7ea45063f623_12 (e) :
    evaluate check_7ea45063f623_12 e = .opposed ↔ Violated check_7ea45063f623_12 e :=
  conflict_iff _ _
example : tests check_7ea45063f623_12 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《邢台市住宅小区消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15373c60335ba
原文节选
第十五条（节选）　没有国家标准的，必须符合行业标准。
分句条件义务
-/
def check_7ea45063f623_15 : Branch := ⟨.d, "没有国家标准的", "", "符合行业标准", ""⟩
theorem rule_7ea45063f623_15 (e) :
    evaluate check_7ea45063f623_15 e = .opposed ↔ Violated check_7ea45063f623_15 e :=
  conflict_iff _ _
example : tests check_7ea45063f623_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邢台市住宅小区消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15373c60335ba
原文节选
第十六条（节选）　在住宅小区租赁房屋的，出租人应当提供符合消防安全要求的房屋，并在房屋租赁合同中明确各方的消防安全责任。
条件下的两项义务
-/
def check_7ea45063f623_16 : Branch := ⟨.dd, "在住宅小区租赁房屋的", "出租人", "提供符合消防安全要求的房屋", "在房屋租赁合同中明确各方的消防安全责任"⟩
theorem rule_7ea45063f623_16 (e) :
    evaluate check_7ea45063f623_16 e = .opposed ↔ Violated check_7ea45063f623_16 e :=
  conflict_iff _ _
example : tests check_7ea45063f623_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邢台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e3abce54023
原文节选
第二十六条（节选）　农业农村部门接到报告后，应当及时采取必要的控制处理措施，并按程序上报。
条件下的两项义务
-/
def check_b4d157941a6c_26 : Branch := ⟨.dd, "农业农村部门接到报告后", "", "及时采取必要的控制处理措施", "按程序上报"⟩
theorem rule_b4d157941a6c_26 (e) :
    evaluate check_b4d157941a6c_26 e = .opposed ↔ Violated check_b4d157941a6c_26 e :=
  conflict_iff _ _
example : tests check_b4d157941a6c_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邢台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e3abce54023
原文节选
第三十二条（节选）　从事犬只诊疗活动的，应当依法办理注册登记，并取得动物诊疗许可证。
条件下的两项义务
-/
def check_b4d157941a6c_32 : Branch := ⟨.dd, "从事犬只诊疗活动的", "", "依法办理注册登记", "取得动物诊疗许可证"⟩
theorem rule_b4d157941a6c_32 (e) :
    evaluate check_b4d157941a6c_32 e = .opposed ↔ Violated check_b4d157941a6c_32 e :=
  conflict_iff _ _
example : tests check_b4d157941a6c_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邢台市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f405b3a117f
原文节选
第三十一条（节选）　供热设施发生故障需要紧急抢修时，供热单位应当先行组织抢修，并按照规定补办相关手续。
条件下的两项义务
-/
def check_80c65d310abd_31 : Branch := ⟨.dd, "供热设施发生故障需要紧急抢修时", "供热单位", "先行组织抢修", "按照规定补办相关手续"⟩
theorem rule_80c65d310abd_31 (e) :
    evaluate check_80c65d310abd_31 e = .opposed ↔ Violated check_80c65d310abd_31 e :=
  conflict_iff _ _
example : tests check_80c65d310abd_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邢台市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b736cc582548
原文节选
第二十六条（节选）　沿街门店经营者应当保持店容店貌整洁，不得擅自超出门、窗或墙体外立面进行店外经营、作业或者展示、宣传、推广商品或服务。
义务与禁止
-/
def check_b29cbe1416e3_26 : Branch := ⟨.db, "", "沿街门店经营者", "保持店容店貌整洁", "擅自超出门、窗或墙体外立面进行店外经营、作业或者展示、宣传、推广商品或服务"⟩
theorem rule_b29cbe1416e3_26 (e) :
    evaluate check_b29cbe1416e3_26 e = .opposed ↔ Violated check_b29cbe1416e3_26 e :=
  conflict_iff _ _
example : tests check_b29cbe1416e3_26 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《邢台市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b736cc582548
原文节选
第二十九条（节选）　其他任何单位和个人不得在城市道路和公共场地擅自设置、取消停车泊位，不得擅自设置隔离墩、地桩、地锁、升降杆等障碍物阻挠、妨碍他人正常使用公共停车泊位。
两项禁止
-/
def check_b29cbe1416e3_29 : Branch := ⟨.bb, "", "其他任何单位和个人", "在城市道路和公共场地擅自设置、取消停车泊位", "擅自设置隔离墩、地桩、地锁、升降杆等障碍物阻挠、妨碍他人正常使用公共停车泊位"⟩
theorem rule_b29cbe1416e3_29 (e) :
    evaluate check_b29cbe1416e3_29 e = .opposed ↔ Violated check_b29cbe1416e3_29 e :=
  conflict_iff _ _
example : tests check_b29cbe1416e3_29 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《邢台市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b736cc582548
原文节选
第三十五条（节选）　餐厨废弃物产生单位不得擅自倾倒、堆放或者出售、倒运餐厨废弃物，不得将餐厨废弃物投放或者排入生活垃圾收集设施、污水排水管道、雨水管道等市政公共设施及河道、渠道、湖泊、水库等场所。
两项禁止
-/
def check_b29cbe1416e3_35 : Branch := ⟨.bb, "", "餐厨废弃物产生单位", "擅自倾倒、堆放或者出售、倒运餐厨废弃物", "将餐厨废弃物投放或者排入生活垃圾收集设施、污水排水管道、雨水管道等市政公共设施及河道、渠道、湖泊、水库等场所"⟩
theorem rule_b29cbe1416e3_35 (e) :
    evaluate check_b29cbe1416e3_35 e = .opposed ↔ Violated check_b29cbe1416e3_35 e :=
  conflict_iff _ _
example : tests check_b29cbe1416e3_35 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《邢台市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b736cc582548
原文节选
第三十八条（节选）　因教学、科研以及其他特殊需要饲养的，应当实行圈养，不得影响环境卫生。
条件下的义务与禁止
-/
def check_b29cbe1416e3_38 : Branch := ⟨.db, "因教学、科研以及其他特殊需要饲养的", "", "实行圈养", "影响环境卫生"⟩
theorem rule_b29cbe1416e3_38 (e) :
    evaluate check_b29cbe1416e3_38 e = .opposed ↔ Violated check_b29cbe1416e3_38 e :=
  conflict_iff _ _
example : tests check_b29cbe1416e3_38 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邢台市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b736cc582548
原文节选
第四十四条（节选）　任何单位和个人不得占用、损毁环境卫生设施，不得擅自拆除、迁移、改建、停用环境卫生设施和改变环境卫生设施用途。
两项禁止
-/
def check_b29cbe1416e3_44 : Branch := ⟨.bb, "", "任何单位和个人", "占用、损毁环境卫生设施", "擅自拆除、迁移、改建、停用环境卫生设施和改变环境卫生设施用途"⟩
theorem rule_b29cbe1416e3_44 (e) :
    evaluate check_b29cbe1416e3_44 e = .opposed ↔ Violated check_b29cbe1416e3_44 e :=
  conflict_iff _ _
example : tests check_b29cbe1416e3_44 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《邢台市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b736cc582548
原文节选
第四十八条（节选）　由财政性资金支付城市市容和环境卫生作业服务费用的，应当通过市场竞争机制，确定具备条件的城市市容和环境卫生作业服务项目承揽单位。
分句条件义务
-/
def check_b29cbe1416e3_48 : Branch := ⟨.d, "由财政性资金支付城市市容和环境卫生作业服务费用的", "", "通过市场竞争机制，确定具备条件的城市市容和环境卫生作业服务项目承揽单位", ""⟩
theorem rule_b29cbe1416e3_48 (e) :
    evaluate check_b29cbe1416e3_48 e = .opposed ↔ Violated check_b29cbe1416e3_48 e :=
  conflict_iff _ _
example : tests check_b29cbe1416e3_48 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邢台市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174670a67017467cf9922034a
原文节选
第九条（节选）　不能自行进行水质检测的，应当委托具有相应资质的水质检测机构进行检测。
分句条件义务
-/
def check_70730fdfe497_9 : Branch := ⟨.d, "不能自行进行水质检测的", "", "委托具有相应资质的水质检测机构进行检测", ""⟩
theorem rule_70730fdfe497_9 (e) :
    evaluate check_70730fdfe497_9 e = .opposed ↔ Violated check_70730fdfe497_9 e :=
  conflict_iff _ _
example : tests check_70730fdfe497_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邢台市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174670a67017467cf9922034a
原文节选
第十六条（节选）　在重要隐蔽工程隐蔽前，施工单位应当通知城镇公共供水单位。
分句条件义务
-/
def check_70730fdfe497_16 : Branch := ⟨.d, "在重要隐蔽工程隐蔽前", "施工单位", "通知城镇公共供水单位", ""⟩
theorem rule_70730fdfe497_16 (e) :
    evaluate check_70730fdfe497_16 e = .opposed ↔ Violated check_70730fdfe497_16 e :=
  conflict_iff _ _
example : tests check_70730fdfe497_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邢台市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174670a67017467cf9922034a
原文节选
第二十一条（节选）　因工程建设确需改装、拆除或者迁移城镇公共供水设施的，建设单位应当征求供水单位意见，并采取相应补救措施,承担相关费用。
条件下的两项义务
-/
def check_70730fdfe497_21 : Branch := ⟨.dd, "因工程建设确需改装、拆除或者迁移城镇公共供水设施的", "建设单位", "征求供水单位意见", "采取相应补救措施,承担相关费用"⟩
theorem rule_70730fdfe497_21 (e) :
    evaluate check_70730fdfe497_21 e = .opposed ↔ Violated check_70730fdfe497_21 e :=
  conflict_iff _ _
example : tests check_70730fdfe497_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邢台市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174670a67017467cf9922034a
原文节选
第四十二条（节选）　供水设施发生故障需要紧急抢修时，供水单位应当采取必要措施先行组织抢修，并按照规定补办相关手续。
条件下的两项义务
-/
def check_70730fdfe497_42 : Branch := ⟨.dd, "供水设施发生故障需要紧急抢修时", "供水单位", "采取必要措施先行组织抢修", "按照规定补办相关手续"⟩
theorem rule_70730fdfe497_42 (e) :
    evaluate check_70730fdfe497_42 e = .opposed ↔ Violated check_70730fdfe497_42 e :=
  conflict_iff _ _
example : tests check_70730fdfe497_42 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邢台市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3f66a03f70
原文节选
第二十一条（节选）　有关部门接到相关求助或者检举、控告的，应当依法及时受理、处置，并以适当方式将处理结果告知相关单位和人员。
条件下的两项义务
-/
def check_bae0cf870a55_21 : Branch := ⟨.dd, "有关部门接到相关求助或者检举、控告的", "", "依法及时受理、处置", "以适当方式将处理结果告知相关单位和人员"⟩
theorem rule_bae0cf870a55_21 (e) :
    evaluate check_bae0cf870a55_21 e = .opposed ↔ Violated check_bae0cf870a55_21 e :=
  conflict_iff _ _
example : tests check_bae0cf870a55_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邢台市工业企业大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172da4962961083
原文节选
第九条（节选）　未取得排污许可证的，不得排放大气污染物。
分句条件禁止
-/
def check_f05aa59b9a07_9 : Branch := ⟨.b, "未取得排污许可证的", "", "排放大气污染物", ""⟩
theorem rule_f05aa59b9a07_9 (e) :
    evaluate check_f05aa59b9a07_9 e = .opposed ↔ Violated check_f05aa59b9a07_9 e :=
  conflict_iff _ _
example : tests check_f05aa59b9a07_9 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邢台市快递业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018edfc69dce4e85
原文节选
第十五条（节选）　智能快件箱终止使用的，智能快件箱运营企业应当及时向邮政管理部门报告，并妥善处置有关设施。
条件下的两项义务
-/
def check_34e1cbc683f0_15 : Branch := ⟨.dd, "智能快件箱终止使用的", "智能快件箱运营企业", "及时向邮政管理部门报告", "妥善处置有关设施"⟩
theorem rule_34e1cbc683f0_15 (e) :
    evaluate check_34e1cbc683f0_15 e = .opposed ↔ Violated check_34e1cbc683f0_15 e :=
  conflict_iff _ _
example : tests check_34e1cbc683f0_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邢台市快递业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018edfc69dce4e85
原文节选
第二十一条（节选）　快递企业、快递末端服务设施运营企业等相关单位在处理用户信息时，应当对快递运单中的个人敏感信息采取去标识化等保护措施，并定期对快递运单实物进行集中销毁。
条件下的两项义务
-/
def check_34e1cbc683f0_21 : Branch := ⟨.dd, "快递企业、快递末端服务设施运营企业等相关单位在处理用户信息时", "", "对快递运单中的个人敏感信息采取去标识化等保护措施", "定期对快递运单实物进行集中销毁"⟩
theorem rule_34e1cbc683f0_21 (e) :
    evaluate check_34e1cbc683f0_21 e = .opposed ↔ Violated check_34e1cbc683f0_21 e :=
  conflict_iff _ _
example : tests check_34e1cbc683f0_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邢台市快递业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018edfc69dce4e85
原文节选
第二十二条（节选）　快递企业应当严格按照所取得的快递业务经营许可证上载明的地域范围经营业务，不得超越地域范围揽收快件。
义务与禁止
-/
def check_34e1cbc683f0_22 : Branch := ⟨.db, "", "快递企业", "严格按照所取得的快递业务经营许可证上载明的地域范围经营业务", "超越地域范围揽收快件"⟩
theorem rule_34e1cbc683f0_22 (e) :
    evaluate check_34e1cbc683f0_22 e = .opposed ↔ Violated check_34e1cbc683f0_22 e :=
  conflict_iff _ _
example : tests check_34e1cbc683f0_22 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《邢台市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02cc727f43b5
原文节选
第十条（节选）　发生变化的，应当及时更新；
分句条件义务
-/
def check_f181d0377f91_10 : Branch := ⟨.d, "发生变化的", "", "及时更新", ""⟩
theorem rule_f181d0377f91_10 (e) :
    evaluate check_f181d0377f91_10 e = .opposed ↔ Violated check_f181d0377f91_10 e :=
  conflict_iff _ _
example : tests check_f181d0377f91_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邢台市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02cc727f43b5
原文节选
第十五条（节选）　申请人在政务服务中心提交的申请材料齐全且符合法定形式的，政务服务机构应当予以当场受理，并出具受理通知书。
条件下的两项义务
-/
def check_f181d0377f91_15 : Branch := ⟨.dd, "申请人在政务服务中心提交的申请材料齐全且符合法定形式的", "政务服务机构", "予以当场受理", "出具受理通知书"⟩
theorem rule_f181d0377f91_15 (e) :
    evaluate check_f181d0377f91_15 e = .opposed ↔ Violated check_f181d0377f91_15 e :=
  conflict_iff _ _
example : tests check_f181d0377f91_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邢台市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02cc727f43b5
原文节选
第二十七条（节选）　集中许可政务服务机构实施的行政许可事项需要进行现场勘验、技术审查、听证论证的，应当由集中许可政务服务机构组织实施；
分句条件义务
-/
def check_f181d0377f91_27 : Branch := ⟨.d, "集中许可政务服务机构实施的行政许可事项需要进行现场勘验、技术审查、听证论证的", "", "由集中许可政务服务机构组织实施", ""⟩
theorem rule_f181d0377f91_27 (e) :
    evaluate check_f181d0377f91_27 e = .opposed ↔ Violated check_f181d0377f91_27 e :=
  conflict_iff _ _
example : tests check_f181d0377f91_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邢台市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02cc727f43b5
原文节选
第三十二条（节选）　发现被许可人实际情况与承诺内容不符的，应当责令限期整改；
分句条件义务
-/
def check_f181d0377f91_32 : Branch := ⟨.d, "发现被许可人实际情况与承诺内容不符的", "", "责令限期整改", ""⟩
theorem rule_f181d0377f91_32 (e) :
    evaluate check_f181d0377f91_32 e = .opposed ↔ Violated check_f181d0377f91_32 e :=
  conflict_iff _ _
example : tests check_f181d0377f91_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邢台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056117db0e48
原文节选
第二十五条（节选）　投诉、举报内容明确具体的，受理举报的行政执法部门应当依法及时处理并告知投诉人、举报人处理结果，并对投诉人、举报人的身份信息予以保密。
条件下的两项义务
-/
def check_21bfd8a7fbb4_25 : Branch := ⟨.dd, "投诉、举报内容明确具体的", "受理举报的行政执法部门", "依法及时处理并告知投诉人、举报人处理结果", "对投诉人、举报人的身份信息予以保密"⟩
theorem rule_21bfd8a7fbb4_25 (e) :
    evaluate check_21bfd8a7fbb4_25 e = .opposed ↔ Violated check_21bfd8a7fbb4_25 e :=
  conflict_iff _ _
example : tests check_21bfd8a7fbb4_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邢台市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a64f9a30aab
原文节选
第六条（节选）　确需变更的，应当依照上述程序办理。
分句条件义务
-/
def check_f451e0e16617_6 : Branch := ⟨.d, "确需变更的", "", "依照上述程序办理", ""⟩
theorem rule_f451e0e16617_6 (e) :
    evaluate check_f451e0e16617_6 e = .opposed ↔ Violated check_f451e0e16617_6 e :=
  conflict_iff _ _
example : tests check_f451e0e16617_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邢台市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818aa15b876041
原文节选
第九条（节选）　确因国家利益、公共利益或者其他法定事由需要改变政府承诺或者合同约定的，应当依照法定权限和程序进行，并依法对相关市场主体的财产损失予以补偿。
条件下的两项义务
-/
def check_14e16e130e0d_9 : Branch := ⟨.dd, "确因国家利益、公共利益或者其他法定事由需要改变政府承诺或者合同约定的", "", "依照法定权限和程序进行", "依法对相关市场主体的财产损失予以补偿"⟩
theorem rule_14e16e130e0d_9 (e) :
    evaluate check_14e16e130e0d_9 e = .opposed ↔ Violated check_14e16e130e0d_9 e :=
  conflict_iff _ _
example : tests check_14e16e130e0d_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邢台市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818aa15b876041
原文节选
第二十三条（节选）　有关国家机关以及法律、法规授权具有管理公共事务职能的组织作出认定严重失信主体决定前，应当告知信用主体作出决定的事实、理由、依据和信用主体依法享有的权利；
分句条件义务
-/
def check_14e16e130e0d_23 : Branch := ⟨.d, "有关国家机关以及法律、法规授权具有管理公共事务职能的组织作出认定严重失信主体决定前", "", "告知信用主体作出决定的事实、理由、依据和信用主体依法享有的权利", ""⟩
theorem rule_14e16e130e0d_23 (e) :
    evaluate check_14e16e130e0d_23 e = .opposed ↔ Violated check_14e16e130e0d_23 e :=
  conflict_iff _ _
example : tests check_14e16e130e0d_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《邢台市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175d900b391049a
原文节选
第十条（节选）　对不听劝阻的，应当及时向公安机关报告。
分句条件义务
-/
def check_2e91f1077eee_10 : Branch := ⟨.d, "对不听劝阻的", "", "及时向公安机关报告", ""⟩
theorem rule_2e91f1077eee_10 (e) :
    evaluate check_2e91f1077eee_10 e = .opposed ↔ Violated check_2e91f1077eee_10 e :=
  conflict_iff _ _
example : tests check_2e91f1077eee_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement

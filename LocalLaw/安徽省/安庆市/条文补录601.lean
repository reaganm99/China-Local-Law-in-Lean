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

/- 《安庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b3327b877ce
原文节选
第三十二条（节选）　因国家利益、社会公共利益需要改变政策承诺、合同约定的，应当依照法定权限和程序进行，并依法对市场主体受到的损失予以补偿。
条件下的两项义务
-/
def check_7cdc6358b6c6_32 : Branch := ⟨.dd, "因国家利益、社会公共利益需要改变政策承诺、合同约定的", "", "依照法定权限和程序进行", "依法对市场主体受到的损失予以补偿"⟩
theorem rule_7cdc6358b6c6_32 (e) :
    evaluate check_7cdc6358b6c6_32 e = .opposed ↔ Violated check_7cdc6358b6c6_32 e :=
  conflict_iff _ _
example : tests check_7cdc6358b6c6_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安庆市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b3327b877ce
原文节选
第三十七条（节选）　人民法院、人民检察院和公安机关在办理涉企案件时，应当依法严格区分经济犯罪与经济纠纷，防止将经济纠纷作为犯罪处理。
分句条件义务
-/
def check_7cdc6358b6c6_37 : Branch := ⟨.d, "人民法院、人民检察院和公安机关在办理涉企案件时", "", "依法严格区分经济犯罪与经济纠纷，防止将经济纠纷作为犯罪处理", ""⟩
theorem rule_7cdc6358b6c6_37 (e) :
    evaluate check_7cdc6358b6c6_37 e = .opposed ↔ Violated check_7cdc6358b6c6_37 e :=
  conflict_iff _ _
example : tests check_7cdc6358b6c6_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安庆市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f6bb03f22c7
原文节选
第十六条（节选）　决定选聘物业服务企业的，应当及时引入物业服务企业。
分句条件义务
-/
def check_469875f9e9c1_16 : Branch := ⟨.d, "决定选聘物业服务企业的", "", "及时引入物业服务企业", ""⟩
theorem rule_469875f9e9c1_16 (e) :
    evaluate check_469875f9e9c1_16 e = .opposed ↔ Violated check_469875f9e9c1_16 e :=
  conflict_iff _ _
example : tests check_469875f9e9c1_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安庆市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f6bb03f22c7
原文节选
第二十六条（节选）　对拒不改正的，物业服务企业应当及时报告有关行政管理部门。
分句条件义务
-/
def check_469875f9e9c1_26 : Branch := ⟨.d, "对拒不改正的", "物业服务企业", "及时报告有关行政管理部门", ""⟩
theorem rule_469875f9e9c1_26 (e) :
    evaluate check_469875f9e9c1_26 e = .opposed ↔ Violated check_469875f9e9c1_26 e :=
  conflict_iff _ _
example : tests check_469875f9e9c1_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安庆市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1f6bb03f22c7
原文节选
第三十条（节选）　住宅专项维修资金余额不足首期筹集金额百分之三十的，业主应当按照国家和省相关规定以及业主大会的决定，续筹住宅专项维修资金。
分句条件义务
-/
def check_469875f9e9c1_30 : Branch := ⟨.d, "住宅专项维修资金余额不足首期筹集金额百分之三十的", "业主", "按照国家和省相关规定以及业主大会的决定，续筹住宅专项维修资金", ""⟩
theorem rule_469875f9e9c1_30 (e) :
    evaluate check_469875f9e9c1_30 e = .opposed ↔ Violated check_469875f9e9c1_30 e :=
  conflict_iff _ _
example : tests check_469875f9e9c1_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安庆市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7016ae657205
原文节选
第十三条（节选）　因免疫、诊疗等原因确需离开护卫场所的，应当将其装入犬袋或者犬笼；
分句条件义务
-/
def check_0c9fa7fb8606_13 : Branch := ⟨.d, "因免疫、诊疗等原因确需离开护卫场所的", "", "将其装入犬袋或者犬笼", ""⟩
theorem rule_0c9fa7fb8606_13 (e) :
    evaluate check_0c9fa7fb8606_13 e = .opposed ↔ Violated check_0c9fa7fb8606_13 e :=
  conflict_iff _ _
example : tests check_0c9fa7fb8606_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安庆市危险化学品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a50df795c02
原文节选
第十六条（节选）　评估未达到相关安全标准的，应当改造达标、搬迁入园或者关闭退出。
分句条件义务
-/
def check_e048c72abd64_16 : Branch := ⟨.d, "评估未达到相关安全标准的", "", "改造达标、搬迁入园或者关闭退出", ""⟩
theorem rule_e048c72abd64_16 (e) :
    evaluate check_e048c72abd64_16 e = .opposed ↔ Violated check_e048c72abd64_16 e :=
  conflict_iff _ _
example : tests check_e048c72abd64_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安庆市危险化学品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a50df795c02
原文节选
第十八条（节选）　化工园区内的企业场所对外出租的，应当符合化工园区产业规划，并报化工园区管理机构备案。
条件下的两项义务
-/
def check_e048c72abd64_18 : Branch := ⟨.dd, "化工园区内的企业场所对外出租的", "", "符合化工园区产业规划", "报化工园区管理机构备案"⟩
theorem rule_e048c72abd64_18 (e) :
    evaluate check_e048c72abd64_18 e = .opposed ↔ Violated check_e048c72abd64_18 e :=
  conflict_iff _ _
example : tests check_e048c72abd64_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安庆市危险化学品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a50df795c02
原文节选
第三十三条（节选）　任何单位和个人不得交寄危险化学品或者在邮件、快件内夹带危险化学品，不得将危险化学品匿报或者谎报为普通物品交寄。
两项禁止
-/
def check_e048c72abd64_33 : Branch := ⟨.bb, "", "任何单位和个人", "交寄危险化学品或者在邮件、快件内夹带危险化学品", "将危险化学品匿报或者谎报为普通物品交寄"⟩
theorem rule_e048c72abd64_33 (e) :
    evaluate check_e048c72abd64_33 e = .opposed ↔ Violated check_e048c72abd64_33 e :=
  conflict_iff _ _
example : tests check_e048c72abd64_33 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《安庆市危险化学品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a50df795c02
原文节选
第三十五条（节选）　不具备自行处置能力的，应当委托具备国家规定资质的单位处置。
分句条件义务
-/
def check_e048c72abd64_35 : Branch := ⟨.d, "不具备自行处置能力的", "", "委托具备国家规定资质的单位处置", ""⟩
theorem rule_e048c72abd64_35 (e) :
    evaluate check_e048c72abd64_35 e = .opposed ↔ Violated check_e048c72abd64_35 e :=
  conflict_iff _ _
example : tests check_e048c72abd64_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安庆市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
原文节选
第十条（节选）　确需变更的，应当依照法定程序进行。
分句条件义务
-/
def check_574d7433afa3_10 : Branch := ⟨.d, "确需变更的", "", "依照法定程序进行", ""⟩
theorem rule_574d7433afa3_10 (e) :
    evaluate check_574d7433afa3_10 e = .opposed ↔ Violated check_574d7433afa3_10 e :=
  conflict_iff _ _
example : tests check_574d7433afa3_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安庆市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
原文节选
第十二条（节选）　未取得核准的，不得从事建筑垃圾运输活动。
分句条件禁止
-/
def check_574d7433afa3_12 : Branch := ⟨.b, "未取得核准的", "", "从事建筑垃圾运输活动", ""⟩
theorem rule_574d7433afa3_12 (e) :
    evaluate check_574d7433afa3_12 e = .opposed ↔ Violated check_574d7433afa3_12 e :=
  conflict_iff _ _
example : tests check_574d7433afa3_12 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安庆市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
原文节选
第二十条（节选）　停车泊位不足的，应当及时改建或者扩建；
分句条件义务
-/
def check_574d7433afa3_20 : Branch := ⟨.d, "停车泊位不足的", "", "及时改建或者扩建", ""⟩
theorem rule_574d7433afa3_20 (e) :
    evaluate check_574d7433afa3_20 e = .opposed ↔ Violated check_574d7433afa3_20 e :=
  conflict_iff _ _
example : tests check_574d7433afa3_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安庆市天柱山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a56544038ce
原文节选
第十二条（节选）　确需修改的，应当报原审批机关批准或者备案。
分句条件义务
-/
def check_1477b432ceba_12 : Branch := ⟨.d, "确需修改的", "", "报原审批机关批准或者备案", ""⟩
theorem rule_1477b432ceba_12 (e) :
    evaluate check_1477b432ceba_12 e = .opposed ↔ Violated check_1477b432ceba_12 e :=
  conflict_iff _ _
example : tests check_1477b432ceba_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安庆市天柱山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a56544038ce
原文节选
第二十四条（节选）　已经建设的，应当按照风景名胜区规划逐步迁出。
分句条件义务
-/
def check_1477b432ceba_24 : Branch := ⟨.d, "已经建设的", "", "按照风景名胜区规划逐步迁出", ""⟩
theorem rule_1477b432ceba_24 (e) :
    evaluate check_1477b432ceba_24 e = .opposed ↔ Violated check_1477b432ceba_24 e :=
  conflict_iff _ _
example : tests check_1477b432ceba_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安庆市天柱山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a56544038ce
原文节选
第二十六条（节选）　因项目建设、林相改造、抚育、更新等需要采伐林木的，应当征求管理机构的意见，并报经林业主管部门批准。
条件下的两项义务
-/
def check_1477b432ceba_26 : Branch := ⟨.dd, "因项目建设、林相改造、抚育、更新等需要采伐林木的", "", "征求管理机构的意见", "报经林业主管部门批准"⟩
theorem rule_1477b432ceba_26 (e) :
    evaluate check_1477b432ceba_26 e = .opposed ↔ Violated check_1477b432ceba_26 e :=
  conflict_iff _ _
example : tests check_1477b432ceba_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fc8f1d53294
原文节选
第十四条（节选）　旅游经营者不得擅自变更旅游行程和交通、住宿、餐饮等旅游服务安排、标准，不得诱导、欺骗、强迫或者变相强迫旅游者购物或者参加另行付费旅游项目。
两项禁止
-/
def check_85609d084b91_14 : Branch := ⟨.bb, "", "旅游经营者", "擅自变更旅游行程和交通、住宿、餐饮等旅游服务安排、标准", "诱导、欺骗、强迫或者变相强迫旅游者购物或者参加另行付费旅游项目"⟩
theorem rule_85609d084b91_14 (e) :
    evaluate check_85609d084b91_14 e = .opposed ↔ Violated check_85609d084b91_14 e :=
  conflict_iff _ _
example : tests check_85609d084b91_14 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《安庆市机动车船和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba086d20a4f05
原文节选
第十二条（节选）　机动车所有人、使用人应当确保在用机动车排气污染控制装置、车载排放诊断系统正常运行，不得擅自拆除、闲置、改装机动车排气污染控制装置或者破坏车载排放诊断系统。
义务与禁止
-/
def check_610e69c3c7a6_12 : Branch := ⟨.db, "", "机动车所有人、使用人", "确保在用机动车排气污染控制装置、车载排放诊断系统正常运行", "擅自拆除、闲置、改装机动车排气污染控制装置或者破坏车载排放诊断系统"⟩
theorem rule_610e69c3c7a6_12 (e) :
    evaluate check_610e69c3c7a6_12 e = .opposed ↔ Violated check_610e69c3c7a6_12 e :=
  conflict_iff _ _
example : tests check_610e69c3c7a6_12 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《安庆市花亭湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a5696b44fe4
原文节选
第十一条（节选）　确需修改的，应当依照法定程序报请批准或者备案。
分句条件义务
-/
def check_d08131d3167d_11 : Branch := ⟨.d, "确需修改的", "", "依照法定程序报请批准或者备案", ""⟩
theorem rule_d08131d3167d_11 (e) :
    evaluate check_d08131d3167d_11 e = .opposed ↔ Violated check_d08131d3167d_11 e :=
  conflict_iff _ _
example : tests check_d08131d3167d_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《安庆市花亭湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a5696b44fe4
原文节选
第十三条（节选）　已经建设的，应当按照风景区规划，逐步迁出。
分句条件义务
-/
def check_d08131d3167d_13 : Branch := ⟨.d, "已经建设的", "", "按照风景区规划，逐步迁出", ""⟩
theorem rule_d08131d3167d_13 (e) :
    evaluate check_d08131d3167d_13 e = .opposed ↔ Violated check_d08131d3167d_13 e :=
  conflict_iff _ _
example : tests check_d08131d3167d_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement

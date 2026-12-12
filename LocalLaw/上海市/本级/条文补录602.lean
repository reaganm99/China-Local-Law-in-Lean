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

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第四十二条（节选）　用人单位系劳务派遣单位的，应当同时提供所派遣劳动者实际用工单位及岗位等信息。
分句条件义务
-/
def check_cec54cbf2876_42 : Branch := ⟨.d, "用人单位系劳务派遣单位的", "", "同时提供所派遣劳动者实际用工单位及岗位等信息", ""⟩
theorem rule_cec54cbf2876_42 (e) :
    evaluate check_cec54cbf2876_42 e = .opposed ↔ Violated check_cec54cbf2876_42 e :=
  conflict_iff _ _
example : tests check_cec54cbf2876_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市居民委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e72237ae379b
原文节选
第二十三条（节选）　政府和有关部门无正当理由的，应当采纳协商结果，并以适当方式反馈。
条件下的两项义务
-/
def check_142b5a1330fc_23 : Branch := ⟨.dd, "政府和有关部门无正当理由的", "", "采纳协商结果", "以适当方式反馈"⟩
theorem rule_142b5a1330fc_23 (e) :
    evaluate check_142b5a1330fc_23 e = .opposed ↔ Violated check_142b5a1330fc_23 e :=
  conflict_iff _ _
example : tests check_142b5a1330fc_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市工会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184a8bd2b8d7a6f
原文节选
第十条（节选）　用人单位有会员二十五人以上的，应当建立基层工会委员会；
分句条件义务
-/
def check_104aa92e6ec7_10 : Branch := ⟨.d, "用人单位有会员二十五人以上的", "", "建立基层工会委员会", ""⟩
theorem rule_104aa92e6ec7_10 (e) :
    evaluate check_104aa92e6ec7_10 e = .opposed ↔ Violated check_104aa92e6ec7_10 e :=
  conflict_iff _ _
example : tests check_104aa92e6ec7_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文节选
第十一条（节选）　绿化市容部门在日常管理中发现违反市容环境卫生管理规定的行为时，应当及时将线索移送城市管理综合执法部门；
分句条件义务
-/
def check_99d08ad3a950_11 : Branch := ⟨.d, "绿化市容部门在日常管理中发现违反市容环境卫生管理规定的行为时", "", "及时将线索移送城市管理综合执法部门", ""⟩
theorem rule_99d08ad3a950_11 (e) :
    evaluate check_99d08ad3a950_11 e = .opposed ↔ Violated check_99d08ad3a950_11 e :=
  conflict_iff _ _
example : tests check_99d08ad3a950_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文节选
第十九条（节选）　外立面破损的，应当及时修复。
分句条件义务
-/
def check_99d08ad3a950_19 : Branch := ⟨.d, "外立面破损的", "", "及时修复", ""⟩
theorem rule_99d08ad3a950_19 (e) :
    evaluate check_99d08ad3a950_19 e = .opposed ↔ Violated check_99d08ad3a950_19 e :=
  conflict_iff _ _
example : tests check_99d08ad3a950_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市市民体育健身条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518251134d01
原文节选
第三十三条（节选）　利用福利彩票公益金建设社会福利设施时，应当按照国家有关规定，设置适合老年人和残疾人体育健身活动的设施。
分句条件义务
-/
def check_35b03af98b37_33 : Branch := ⟨.d, "利用福利彩票公益金建设社会福利设施时", "", "按照国家有关规定，设置适合老年人和残疾人体育健身活动的设施", ""⟩
theorem rule_35b03af98b37_33 (e) :
    evaluate check_35b03af98b37_33 e = .opposed ↔ Violated check_35b03af98b37_33 e :=
  conflict_iff _ _
example : tests check_35b03af98b37_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文节选
第二十四条（节选）　资质类别相同但资质等级不同的企业组成联合体的，应当按照资质等级低的承包单位的资质许可范围承接工程。
分句条件义务
-/
def check_0520e5e1d2ae_24 : Branch := ⟨.d, "资质类别相同但资质等级不同的企业组成联合体的", "", "按照资质等级低的承包单位的资质许可范围承接工程", ""⟩
theorem rule_0520e5e1d2ae_24 (e) :
    evaluate check_0520e5e1d2ae_24 e = .opposed ↔ Violated check_0520e5e1d2ae_24 e :=
  conflict_iff _ _
example : tests check_0520e5e1d2ae_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文节选
第三十条（节选）　招标代理机构、造价咨询机构不得同时接受同一建设工程招标人和投标人的委托，也不得同时接受同一建设工程两个以上投标人的委托。
两项禁止
-/
def check_0520e5e1d2ae_30 : Branch := ⟨.bb, "", "招标代理机构、造价咨询机构", "同时接受同一建设工程招标人和投标人的委托", "同时接受同一建设工程两个以上投标人的委托"⟩
theorem rule_0520e5e1d2ae_30 (e) :
    evaluate check_0520e5e1d2ae_30 e = .opposed ↔ Violated check_0520e5e1d2ae_30 e :=
  conflict_iff _ _
example : tests check_0520e5e1d2ae_30 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《上海市建设工程材料管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955ff6e39c43b0
原文节选
第六条（节选）　建设工程设计对建设工程材料的使用有配套要求的，应当采购符合设计要求的配套材料。
分句条件义务
-/
def check_c911e051243c_6 : Branch := ⟨.d, "建设工程设计对建设工程材料的使用有配套要求的", "", "采购符合设计要求的配套材料", ""⟩
theorem rule_c911e051243c_6 (e) :
    evaluate check_c911e051243c_6 e = .opposed ↔ Violated check_c911e051243c_6 e :=
  conflict_iff _ _
example : tests check_c911e051243c_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市建设工程质量和安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c32501a93
原文节选
第六条（节选）　注册执业人员不得同时在两个以上单位执业，不得准许他人以本人名义执业。
两项禁止
-/
def check_d7062fcb715b_6 : Branch := ⟨.bb, "", "注册执业人员", "同时在两个以上单位执业", "准许他人以本人名义执业"⟩
theorem rule_d7062fcb715b_6 (e) :
    evaluate check_d7062fcb715b_6 e = .opposed ↔ Violated check_d7062fcb715b_6 e :=
  conflict_iff _ _
example : tests check_d7062fcb715b_6 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《上海市建设工程质量和安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c32501a93
原文节选
第十三条（节选）　建设单位应当依法将建设工程发包给具有相应资质等级的单位，不得将建设工程支解发包或者指定分包单位。
义务与禁止
-/
def check_d7062fcb715b_13 : Branch := ⟨.db, "", "建设单位", "依法将建设工程发包给具有相应资质等级的单位", "将建设工程支解发包或者指定分包单位"⟩
theorem rule_d7062fcb715b_13 (e) :
    evaluate check_d7062fcb715b_13 e = .opposed ↔ Violated check_d7062fcb715b_13 e :=
  conflict_iff _ _
example : tests check_d7062fcb715b_13 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《上海市建设工程质量和安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c32501a93
原文节选
第十七条（节选）　建设单位不得对勘察、设计、施工、监理、检测等单位提出不符合法律、法规、规章和强制性技术标准规定的要求，不得违法指定建设工程材料、设备的供应单位。
两项禁止
-/
def check_d7062fcb715b_17 : Branch := ⟨.bb, "", "建设单位", "对勘察、设计、施工、监理、检测等单位提出不符合法律、法规、规章和强制性技术标准规定的要求", "违法指定建设工程材料、设备的供应单位"⟩
theorem rule_d7062fcb715b_17 (e) :
    evaluate check_d7062fcb715b_17 e = .opposed ↔ Violated check_d7062fcb715b_17 e :=
  conflict_iff _ _
example : tests check_d7062fcb715b_17 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《上海市建设工程质量和安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c32501a93
原文节选
第十八条（节选）　建设单位在收到施工单位提交的建设工程竣工报告后，应当及时组织设计、施工、监理等单位进行竣工验收；
分句条件义务
-/
def check_d7062fcb715b_18 : Branch := ⟨.d, "建设单位在收到施工单位提交的建设工程竣工报告后", "", "及时组织设计、施工、监理等单位进行竣工验收", ""⟩
theorem rule_d7062fcb715b_18 (e) :
    evaluate check_d7062fcb715b_18 e = .opposed ↔ Violated check_d7062fcb715b_18 e :=
  conflict_iff _ _
example : tests check_d7062fcb715b_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市建设工程质量和安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c32501a93
原文节选
第二十五条（节选）　施工单位在施工过程中发现勘察、设计文件存在问题的，勘察、设计单位应当应施工单位要求到现场进行处理；
分句条件义务
-/
def check_d7062fcb715b_25 : Branch := ⟨.d, "施工单位在施工过程中发现勘察、设计文件存在问题的", "勘察、设计单位", "应施工单位要求到现场进行处理", ""⟩
theorem rule_d7062fcb715b_25 (e) :
    evaluate check_d7062fcb715b_25 e = .opposed ↔ Violated check_d7062fcb715b_25 e :=
  conflict_iff _ _
example : tests check_d7062fcb715b_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市建设工程质量和安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c32501a93
原文节选
第二十九条（节选）　施工单位在施工前，应当根据建设工程规模、技术复杂程度等实际情况，编制施工组织设计文件。
分句条件义务
-/
def check_d7062fcb715b_29 : Branch := ⟨.d, "施工单位在施工前", "", "根据建设工程规模、技术复杂程度等实际情况，编制施工组织设计文件", ""⟩
theorem rule_d7062fcb715b_29 (e) :
    evaluate check_d7062fcb715b_29 e = .opposed ↔ Violated check_d7062fcb715b_29 e :=
  conflict_iff _ _
example : tests check_d7062fcb715b_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市建设工程质量和安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c32501a93
原文节选
第四十八条（节选）　情况严重的，应当要求施工单位暂停施工，并及时报告建设单位。
条件下的两项义务
-/
def check_d7062fcb715b_48 : Branch := ⟨.dd, "情况严重的", "", "要求施工单位暂停施工", "及时报告建设单位"⟩
theorem rule_d7062fcb715b_48 (e) :
    evaluate check_d7062fcb715b_48 e = .opposed ↔ Violated check_d7062fcb715b_48 e :=
  conflict_iff _ _
example : tests check_d7062fcb715b_48 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b6f3d1ac4
原文节选
第十二条（节选）　在征兵工作期间，应当依法悬挂、张贴有关征兵工作的宣传品。
分句条件义务
-/
def check_881baf7c18cf_12 : Branch := ⟨.d, "在征兵工作期间", "", "依法悬挂、张贴有关征兵工作的宣传品", ""⟩
theorem rule_881baf7c18cf_12 (e) :
    evaluate check_881baf7c18cf_12 e = .opposed ↔ Violated check_881baf7c18cf_12 e :=
  conflict_iff _ _
example : tests check_881baf7c18cf_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第十七条（节选）　慈善组织确需变更募捐方案规定的捐赠财产用途的，应当报民政部门备案；
分句条件义务
-/
def check_c72788648042_17 : Branch := ⟨.d, "慈善组织确需变更募捐方案规定的捐赠财产用途的", "", "报民政部门备案", ""⟩
theorem rule_c72788648042_17 (e) :
    evaluate check_c72788648042_17 e = .opposed ↔ Violated check_c72788648042_17 e :=
  conflict_iff _ _
example : tests check_c72788648042_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第二十九条（节选）　个人通过广播、电视、报刊以及网络服务提供者、电信运营商向社会发布求助信息的，应当对求助信息的真实性负责，不得虚构事实、夸大困难骗取他人捐赠。
条件下的义务与禁止
-/
def check_c72788648042_29 : Branch := ⟨.db, "个人通过广播、电视、报刊以及网络服务提供者、电信运营商向社会发布求助信息的", "", "对求助信息的真实性负责", "虚构事实、夸大困难骗取他人捐赠"⟩
theorem rule_c72788648042_29 (e) :
    evaluate check_c72788648042_29 e = .opposed ↔ Violated check_c72788648042_29 e :=
  conflict_iff _ _
example : tests check_c72788648042_29 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第三十六条（节选）　慈善信托终止的，受托人应当按照规定时限将终止事由、日期、剩余信托财产处分方案等有关情况，报告民政部门。
分句条件义务
-/
def check_c72788648042_36 : Branch := ⟨.d, "慈善信托终止的", "受托人", "按照规定时限将终止事由、日期、剩余信托财产处分方案等有关情况，报告民政部门", ""⟩
theorem rule_c72788648042_36 (e) :
    evaluate check_c72788648042_36 e = .opposed ↔ Violated check_c72788648042_36 e :=
  conflict_iff _ _
example : tests check_c72788648042_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第六十五条（节选）　发现违法违规情形的，应当会同相关部门依法进行查处。
分句条件义务
-/
def check_c72788648042_65 : Branch := ⟨.d, "发现违法违规情形的", "", "会同相关部门依法进行查处", ""⟩
theorem rule_c72788648042_65 (e) :
    evaluate check_c72788648042_65 e = .opposed ↔ Violated check_c72788648042_65 e :=
  conflict_iff _ _
example : tests check_c72788648042_65 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市拆除违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc12025234c2
原文节选
第四条（节选）　物业服务企业在其物业管理区域内发现搭建违法建筑的，应当予以劝阻、制止；
分句条件义务
-/
def check_074fa8033073_4 : Branch := ⟨.d, "物业服务企业在其物业管理区域内发现搭建违法建筑的", "", "予以劝阻、制止", ""⟩
theorem rule_074fa8033073_4 (e) :
    evaluate check_074fa8033073_4 e = .opposed ↔ Violated check_074fa8033073_4 e :=
  conflict_iff _ _
example : tests check_074fa8033073_4 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市拆除违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc12025234c2
原文节选
第十三条（节选）　违法建筑拆除后，当事人应当在清理通知书规定的期限内清理建筑垃圾；
分句条件义务
-/
def check_074fa8033073_13 : Branch := ⟨.d, "违法建筑拆除后", "当事人", "在清理通知书规定的期限内清理建筑垃圾", ""⟩
theorem rule_074fa8033073_13 (e) :
    evaluate check_074fa8033073_13 e = .opposed ↔ Violated check_074fa8033073_13 e :=
  conflict_iff _ _
example : tests check_074fa8033073_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市拆除违法建筑若干规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc12025234c2
原文节选
第十四条（节选）　对当事人的合法财产造成损害的，应当依法予以赔偿。
分句条件义务
-/
def check_074fa8033073_14 : Branch := ⟨.d, "对当事人的合法财产造成损害的", "", "依法予以赔偿", ""⟩
theorem rule_074fa8033073_14 (e) :
    evaluate check_074fa8033073_14 e = .opposed ↔ Violated check_074fa8033073_14 e :=
  conflict_iff _ _
example : tests check_074fa8033073_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051fc91cd6140
原文节选
第十六条（节选）　社会投资主体投资建设城镇排水与污水处理设施的，建设单位应当按照所在地控制性详细规划、排水与污水处理规划，编制建设方案并组织实施。
分句条件义务
-/
def check_efc9d9465cf8_16 : Branch := ⟨.d, "社会投资主体投资建设城镇排水与污水处理设施的", "建设单位", "按照所在地控制性详细规划、排水与污水处理规划，编制建设方案并组织实施", ""⟩
theorem rule_efc9d9465cf8_16 (e) :
    evaluate check_efc9d9465cf8_16 e = .opposed ↔ Violated check_efc9d9465cf8_16 e :=
  conflict_iff _ _
example : tests check_efc9d9465cf8_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051fc91cd6140
原文节选
第十七条（节选）　在旧城区改建和道路建设时，应当统筹雨水、污水分流改造。
分句条件义务
-/
def check_efc9d9465cf8_17 : Branch := ⟨.d, "在旧城区改建和道路建设时", "", "统筹雨水、污水分流改造", ""⟩
theorem rule_efc9d9465cf8_17 (e) :
    evaluate check_efc9d9465cf8_17 e = .opposed ↔ Violated check_efc9d9465cf8_17 e :=
  conflict_iff _ _
example : tests check_efc9d9465cf8_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051fc91cd6140
原文节选
第二十条（节选）　有条件的，应当设置相应的垃圾拦截、清理和初期雨水治理装置。
分句条件义务
-/
def check_efc9d9465cf8_20 : Branch := ⟨.d, "有条件的", "", "设置相应的垃圾拦截、清理和初期雨水治理装置", ""⟩
theorem rule_efc9d9465cf8_20 (e) :
    evaluate check_efc9d9465cf8_20 e = .opposed ↔ Violated check_efc9d9465cf8_20 e :=
  conflict_iff _ _
example : tests check_efc9d9465cf8_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051fc91cd6140
原文节选
第四十二条（节选）　排水与污水处理安全事故或者突发事件发生后，设施运行维护单位应当立即启动本单位应急预案，并向事故发生地的区水务、生态环境部门报告。
条件下的两项义务
-/
def check_efc9d9465cf8_42 : Branch := ⟨.dd, "排水与污水处理安全事故或者突发事件发生后", "设施运行维护单位", "立即启动本单位应急预案", "向事故发生地的区水务、生态环境部门报告"⟩
theorem rule_efc9d9465cf8_42 (e) :
    evaluate check_efc9d9465cf8_42 e = .opposed ↔ Violated check_efc9d9465cf8_42 e :=
  conflict_iff _ _
example : tests check_efc9d9465cf8_42 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e723cb4f377c
原文节选
第十七条（节选）　参与人员应当通过随机方式产生，不得指定。
义务与禁止
-/
def check_e1c0a8b502c2_17 : Branch := ⟨.db, "", "参与人员", "通过随机方式产生", "指定"⟩
theorem rule_e1c0a8b502c2_17 (e) :
    evaluate check_e1c0a8b502c2_17 e = .opposed ↔ Violated check_e1c0a8b502c2_17 e :=
  conflict_iff _ _
example : tests check_e1c0a8b502c2_17 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《上海市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e723cb4f377c
原文节选
第二十四条（节选）　教育督导机构接到反映后，应当及时进行调查核实，并将处理情况反馈给反映人。
条件下的两项义务
-/
def check_e1c0a8b502c2_24 : Branch := ⟨.dd, "教育督导机构接到反映后", "", "及时进行调查核实", "将处理情况反馈给反映人"⟩
theorem rule_e1c0a8b502c2_24 (e) :
    evaluate check_e1c0a8b502c2_24 e = .opposed ↔ Violated check_e1c0a8b502c2_24 e :=
  conflict_iff _ _
example : tests check_e1c0a8b502c2_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第十六条（节选）　要求自然人、法人和非法人组织提供数据的，应当在其履行法定职责的范围内依照法定的条件和程序进行，并明确数据使用的目的、范围、方式、期限。
条件下的两项义务
-/
def check_73ae098bb7c2_16 : Branch := ⟨.dd, "要求自然人、法人和非法人组织提供数据的", "", "在其履行法定职责的范围内依照法定的条件和程序进行", "明确数据使用的目的、范围、方式、期限"⟩
theorem rule_73ae098bb7c2_16 (e) :
    evaluate check_73ae098bb7c2_16 e = .opposed ↔ Violated check_73ae098bb7c2_16 e :=
  conflict_iff _ _
example : tests check_73ae098bb7c2_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第十九条（节选）　基于个人同意处理个人信息的，应当保证个人在充分知情的前提下自愿、明确作出同意，不得通过误导、欺诈、胁迫等违背其真实意愿的方式取得同意。
条件下的义务与禁止
-/
def check_73ae098bb7c2_19 : Branch := ⟨.db, "基于个人同意处理个人信息的", "", "保证个人在充分知情的前提下自愿、明确作出同意", "通过误导、欺诈、胁迫等违背其真实意愿的方式取得同意"⟩
theorem rule_73ae098bb7c2_19 (e) :
    evaluate check_73ae098bb7c2_19 e = .opposed ↔ Violated check_73ae098bb7c2_19 e :=
  conflict_iff _ _
example : tests check_73ae098bb7c2_19 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第二十二条（节选）　处理自然人生物识别信息的，应当具有特定的目的和充分的必要性，并采取严格的保护措施。
条件下的两项义务
-/
def check_73ae098bb7c2_22 : Branch := ⟨.dd, "处理自然人生物识别信息的", "", "具有特定的目的和充分的必要性", "采取严格的保护措施"⟩
theorem rule_73ae098bb7c2_22 (e) :
    evaluate check_73ae098bb7c2_22 e = .opposed ↔ Violated check_73ae098bb7c2_22 e :=
  conflict_iff _ _
example : tests check_73ae098bb7c2_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第二十七条（节选）　已经建成的，应当按照有关规定进行整合。
分句条件义务
-/
def check_73ae098bb7c2_27 : Branch := ⟨.d, "已经建成的", "", "按照有关规定进行整合", ""⟩
theorem rule_73ae098bb7c2_27 (e) :
    evaluate check_73ae098bb7c2_27 e = .opposed ↔ Violated check_73ae098bb7c2_27 e :=
  conflict_iff _ _
example : tests check_73ae098bb7c2_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第四十六条（节选）　通过其他途径签订合同的，应当在公共数据运营平台备案。
分句条件义务
-/
def check_73ae098bb7c2_46 : Branch := ⟨.d, "通过其他途径签订合同的", "", "在公共数据运营平台备案", ""⟩
theorem rule_73ae098bb7c2_46 (e) :
    evaluate check_73ae098bb7c2_46 e = .opposed ↔ Violated check_73ae098bb7c2_46 e :=
  conflict_iff _ _
example : tests check_73ae098bb7c2_46 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市文化娱乐市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852ccf31278
原文节选
第九条（节选）　未经文化行政管理部门批准，不得开办营业性文化娱乐场所和从事文化娱乐经营活动。
分句条件禁止
-/
def check_108575d75441_9 : Branch := ⟨.b, "未经文化行政管理部门批准", "", "开办营业性文化娱乐场所和从事文化娱乐经营活动", ""⟩
theorem rule_108575d75441_9 (e) :
    evaluate check_108575d75441_9 e = .opposed ↔ Violated check_108575d75441_9 e :=
  conflict_iff _ _
example : tests check_108575d75441_9 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed267a2ce7
原文节选
第十七条（节选）　文物保护单位的保护范围和建设控制地带报市和区、县人民政府划定、批准前，市和区、县文物行政管理部门应当组织专家论证，并听取利害关系人的意见。
条件下的两项义务
-/
def check_016c7267f7f9_17 : Branch := ⟨.dd, "文物保护单位的保护范围和建设控制地带报市和区、县人民政府划定、批准前", "市和区、县文物行政管理部门", "组织专家论证", "听取利害关系人的意见"⟩
theorem rule_016c7267f7f9_17 (e) :
    evaluate check_016c7267f7f9_17 e = .opposed ↔ Violated check_016c7267f7f9_17 e :=
  conflict_iff _ _
example : tests check_016c7267f7f9_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed267a2ce7
原文节选
第二十四条（节选）　在地下文物埋藏区或者水下文物保护区内进行大型基本建设工程的，建设单位应当在规划选址阶段，报请市文物行政管理部门组织考古发掘单位进行考古调查、勘探。
分句条件义务
-/
def check_016c7267f7f9_24 : Branch := ⟨.d, "在地下文物埋藏区或者水下文物保护区内进行大型基本建设工程的", "建设单位", "在规划选址阶段，报请市文物行政管理部门组织考古发掘单位进行考古调查、勘探", ""⟩
theorem rule_016c7267f7f9_24 (e) :
    evaluate check_016c7267f7f9_24 e = .opposed ↔ Violated check_016c7267f7f9_24 e :=
  conflict_iff _ _
example : tests check_016c7267f7f9_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文节选
第十五条（节选）　本市制定公共客运规划时，应当听取旅游行政管理部门的意见；
分句条件义务
-/
def check_e522a675232f_15 : Branch := ⟨.d, "本市制定公共客运规划时", "", "听取旅游行政管理部门的意见", ""⟩
theorem rule_e522a675232f_15 (e) :
    evaluate check_e522a675232f_15 e = .opposed ↔ Violated check_e522a675232f_15 e :=
  conflict_iff _ _
example : tests check_e522a675232f_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文节选
第十八条（节选）　相关旅游区域发生自然灾害、疾病流行或者其他可能危及旅游者人身和财产安全情形的，市旅游行政管理部门应当依据相关部门发布的通告，及时向旅游经营者和旅游者发布旅游警示信息。
分句条件义务
-/
def check_e522a675232f_18 : Branch := ⟨.d, "相关旅游区域发生自然灾害、疾病流行或者其他可能危及旅游者人身和财产安全情形的", "市旅游行政管理部门", "依据相关部门发布的通告，及时向旅游经营者和旅游者发布旅游警示信息", ""⟩
theorem rule_e522a675232f_18 (e) :
    evaluate check_e522a675232f_18 e = .opposed ↔ Violated check_e522a675232f_18 e :=
  conflict_iff _ _
example : tests check_e522a675232f_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文节选
第四十七条（节选）　组织出境旅游的，应当按照国家的规定选择境外旅行社。
分句条件义务
-/
def check_e522a675232f_47 : Branch := ⟨.d, "组织出境旅游的", "", "按照国家的规定选择境外旅行社", ""⟩
theorem rule_e522a675232f_47 (e) :
    evaluate check_e522a675232f_47 e = .opposed ↔ Violated check_e522a675232f_47 e :=
  conflict_iff _ _
example : tests check_e522a675232f_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e70dc14a3733
原文节选
第五十九条（节选）　旅游者在邮轮旅游活动中或者在解决纠纷时，不得影响港口、码头的正常秩序，不得损害邮轮公司、旅行社和其他旅游者的合法权益。
条件下的两项禁止
-/
def check_e522a675232f_59 : Branch := ⟨.bb, "旅游者在邮轮旅游活动中或者在解决纠纷时", "", "影响港口、码头的正常秩序", "损害邮轮公司、旅行社和其他旅游者的合法权益"⟩
theorem rule_e522a675232f_59 (e) :
    evaluate check_e522a675232f_59 e = .opposed ↔ Violated check_e522a675232f_59 e :=
  conflict_iff _ _
example : tests check_e522a675232f_59 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第二十四条（节选）　本市在开展城市更新活动过程中，应当将无障碍环境建设要求纳入更新方案，持续改善和提升无障碍环境建设水平。
分句条件义务
-/
def check_8ffd735b1987_24 : Branch := ⟨.d, "本市在开展城市更新活动过程中", "", "将无障碍环境建设要求纳入更新方案，持续改善和提升无障碍环境建设水平", ""⟩
theorem rule_8ffd735b1987_24 (e) :
    evaluate check_8ffd735b1987_24 e = .opposed ↔ Violated check_8ffd735b1987_24 e :=
  conflict_iff _ _
example : tests check_8ffd735b1987_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第二十七条（节选）　停车场管理者对于违规占用无障碍停车位的，应当予以劝阻；
分句条件义务
-/
def check_8ffd735b1987_27 : Branch := ⟨.d, "停车场管理者对于违规占用无障碍停车位的", "", "予以劝阻", ""⟩
theorem rule_8ffd735b1987_27 (e) :
    evaluate check_8ffd735b1987_27 e = .opposed ↔ Violated check_8ffd735b1987_27 e :=
  conflict_iff _ _
example : tests check_8ffd735b1987_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第三十条（节选）　既有公共服务设施未达到无障碍设施工程建设强制性标准相关技术要求的，应当进行必要、合理的改造。
分句条件义务
-/
def check_8ffd735b1987_30 : Branch := ⟨.d, "既有公共服务设施未达到无障碍设施工程建设强制性标准相关技术要求的", "", "进行必要、合理的改造", ""⟩
theorem rule_8ffd735b1987_30 (e) :
    evaluate check_8ffd735b1987_30 e = .opposed ↔ Violated check_8ffd735b1987_30 e :=
  conflict_iff _ _
example : tests check_8ffd735b1987_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第十三条（节选）　发现涉嫌引诱、胁迫、教唆未成年人违法犯罪的，应当立即向公安机关报告。
分句条件义务
-/
def check_c997d5bb5253_13 : Branch := ⟨.d, "发现涉嫌引诱、胁迫、教唆未成年人违法犯罪的", "", "立即向公安机关报告", ""⟩
theorem rule_c997d5bb5253_13 (e) :
    evaluate check_c997d5bb5253_13 e = .opposed ↔ Violated check_c997d5bb5253_13 e :=
  conflict_iff _ _
example : tests check_c997d5bb5253_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第二十九条（节选）　校车运载未成年人时，应当按照规定的路线行驶，并配备随车照管人员。
条件下的两项义务
-/
def check_c997d5bb5253_29 : Branch := ⟨.dd, "校车运载未成年人时", "", "按照规定的路线行驶", "配备随车照管人员"⟩
theorem rule_c997d5bb5253_29 (e) :
    evaluate check_c997d5bb5253_29 e = .opposed ↔ Violated check_c997d5bb5253_29 e :=
  conflict_iff _ _
example : tests check_c997d5bb5253_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第四十二条（节选）　发生自然灾害、事故灾难、公共卫生事件等突发事件时，应当优先救护未成年人，不得组织或者安排未成年人参与突发事件应急救援工作。
条件下的义务与禁止
-/
def check_c997d5bb5253_42 : Branch := ⟨.db, "发生自然灾害、事故灾难、公共卫生事件等突发事件时", "", "优先救护未成年人", "组织或者安排未成年人参与突发事件应急救援工作"⟩
theorem rule_c997d5bb5253_42 (e) :
    evaluate check_c997d5bb5253_42 e = .opposed ↔ Violated check_c997d5bb5253_42 e :=
  conflict_iff _ _
example : tests check_c997d5bb5253_42 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第四十六条（节选）　任何组织或者个人不得违法与未成年人进行与未成年人年龄、智力不相适应的交易行为，不得向未成年人提供文身服务；
两项禁止
-/
def check_c997d5bb5253_46 : Branch := ⟨.bb, "", "任何组织或者个人", "违法与未成年人进行与未成年人年龄、智力不相适应的交易行为", "向未成年人提供文身服务"⟩
theorem rule_c997d5bb5253_46 (e) :
    evaluate check_c997d5bb5253_46 e = .opposed ↔ Violated check_c997d5bb5253_46 e :=
  conflict_iff _ _
example : tests check_c997d5bb5253_46 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第七十一条（节选）　未成年被害人、证人是女性的，应当由女性工作人员进行。
分句条件义务
-/
def check_c997d5bb5253_71 : Branch := ⟨.d, "未成年被害人、证人是女性的", "", "由女性工作人员进行", ""⟩
theorem rule_c997d5bb5253_71 (e) :
    evaluate check_c997d5bb5253_71 e = .opposed ↔ Violated check_c997d5bb5253_71 e :=
  conflict_iff _ _
example : tests check_c997d5bb5253_71 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第八十五条（节选）　情节严重的，居民委员会、村民委员会应当及时向公安机关报告。
分句条件义务
-/
def check_c997d5bb5253_85 : Branch := ⟨.d, "情节严重的", "居民委员会、村民委员会", "及时向公安机关报告", ""⟩
theorem rule_c997d5bb5253_85 (e) :
    evaluate check_c997d5bb5253_85 e = .opposed ↔ Violated check_c997d5bb5253_85 e :=
  conflict_iff _ _
example : tests check_c997d5bb5253_85 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181868d64220186978bf7310490
原文节选
第三十六条（节选）　属于政府采购范围的，应当按照政府采购相关法律法规执行。
分句条件义务
-/
def check_374ee63cd649_36 : Branch := ⟨.d, "属于政府采购范围的", "", "按照政府采购相关法律法规执行", ""⟩
theorem rule_374ee63cd649_36 (e) :
    evaluate check_374ee63cd649_36 e = .opposed ↔ Violated check_374ee63cd649_36 e :=
  conflict_iff _ _
example : tests check_374ee63cd649_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市标准化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d67162b322b84
原文节选
第十三条（节选）　涉及人身安全、生态环境安全、消费者权益保护等社会公共利益的，应当向社会公开征求意见。
分句条件义务
-/
def check_d4b3f4024383_13 : Branch := ⟨.d, "涉及人身安全、生态环境安全、消费者权益保护等社会公共利益的", "", "向社会公开征求意见", ""⟩
theorem rule_d4b3f4024383_13 (e) :
    evaluate check_d4b3f4024383_13 e = .opposed ↔ Violated check_d4b3f4024383_13 e :=
  conflict_iff _ _
example : tests check_d4b3f4024383_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文节选
第十七条（节选）　列入综合档案馆收集范围的，应当全部向综合档案馆移交，不得分散保管。
条件下的义务与禁止
-/
def check_d5645e67f5b6_17 : Branch := ⟨.db, "列入综合档案馆收集范围的", "", "全部向综合档案馆移交", "分散保管"⟩
theorem rule_d5645e67f5b6_17 (e) :
    evaluate check_d5645e67f5b6_17 e = .opposed ↔ Violated check_d5645e67f5b6_17 e :=
  conflict_iff _ _
example : tests check_d5645e67f5b6_17 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文节选
第二十条（节选）　列入市、区重点建设项目或者重大科学技术研究项目的，有关主管部门或者单位应当自通过验收、鉴定之日起六个月内，将档案管理情况向同级档案主管部门报告。
分句条件义务
-/
def check_d5645e67f5b6_20 : Branch := ⟨.d, "列入市、区重点建设项目或者重大科学技术研究项目的", "有关主管部门或者单位", "自通过验收、鉴定之日起六个月内，将档案管理情况向同级档案主管部门报告", ""⟩
theorem rule_d5645e67f5b6_20 (e) :
    evaluate check_d5645e67f5b6_20 e = .opposed ↔ Violated check_d5645e67f5b6_20 e :=
  conflict_iff _ _
example : tests check_d5645e67f5b6_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文节选
第二十三条（节选）　机关、团体、企业事业单位和其他组织向档案馆移交档案时，应当对涉及国家秘密的档案进行审核，依法做好密级变更和解密工作。
分句条件义务
-/
def check_d5645e67f5b6_23 : Branch := ⟨.d, "机关、团体、企业事业单位和其他组织向档案馆移交档案时", "", "对涉及国家秘密的档案进行审核，依法做好密级变更和解密工作", ""⟩
theorem rule_d5645e67f5b6_23 (e) :
    evaluate check_d5645e67f5b6_23 e = .opposed ↔ Violated check_d5645e67f5b6_23 e :=
  conflict_iff _ _
example : tests check_d5645e67f5b6_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文节选
第二十五条（节选）　遇到突发事件和紧急情况时，应当在保证人员安全的基础上，将档案列入优先抢救范围。
分句条件义务
-/
def check_d5645e67f5b6_25 : Branch := ⟨.d, "遇到突发事件和紧急情况时", "", "在保证人员安全的基础上，将档案列入优先抢救范围", ""⟩
theorem rule_d5645e67f5b6_25 (e) :
    evaluate check_d5645e67f5b6_25 e = .opposed ↔ Violated check_d5645e67f5b6_25 e :=
  conflict_iff _ _
example : tests check_d5645e67f5b6_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文节选
第二十六条（节选）　确需出境的，应当向市档案主管部门办理审批手续；
分句条件义务
-/
def check_d5645e67f5b6_26 : Branch := ⟨.d, "确需出境的", "", "向市档案主管部门办理审批手续", ""⟩
theorem rule_d5645e67f5b6_26 (e) :
    evaluate check_d5645e67f5b6_26 e = .opposed ↔ Violated check_d5645e67f5b6_26 e :=
  conflict_iff _ _
example : tests check_d5645e67f5b6_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文节选
第三十九条（节选）　发现红色档案可能严重损毁的，应当立即采取措施予以保护，并及时向档案主管部门和有关主管部门报告。
条件下的两项义务
-/
def check_d5645e67f5b6_39 : Branch := ⟨.dd, "发现红色档案可能严重损毁的", "", "立即采取措施予以保护", "及时向档案主管部门和有关主管部门报告"⟩
theorem rule_d5645e67f5b6_39 (e) :
    evaluate check_d5645e67f5b6_39 e = .opposed ↔ Violated check_d5645e67f5b6_39 e :=
  conflict_iff _ _
example : tests check_d5645e67f5b6_39 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市民用机场地区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b90411ae4
原文节选
第十四条（节选）　机场地区公安部门制定机场控制区人员、车辆通行证件核发和使用规定时，应当征求上级公安部门的意见，并报机场管理机构备案。
条件下的两项义务
-/
def check_a263785f8cf4_14 : Branch := ⟨.dd, "机场地区公安部门制定机场控制区人员、车辆通行证件核发和使用规定时", "", "征求上级公安部门的意见", "报机场管理机构备案"⟩
theorem rule_a263785f8cf4_14 (e) :
    evaluate check_a263785f8cf4_14 e = .opposed ↔ Violated check_a263785f8cf4_14 e :=
  conflict_iff _ _
example : tests check_a263785f8cf4_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市民用机场地区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b90411ae4
原文节选
第十七条（节选）　产生地面油污的，应当立即清除。
分句条件义务
-/
def check_a263785f8cf4_17 : Branch := ⟨.d, "产生地面油污的", "", "立即清除", ""⟩
theorem rule_a263785f8cf4_17 (e) :
    evaluate check_a263785f8cf4_17 e = .opposed ↔ Violated check_a263785f8cf4_17 e :=
  conflict_iff _ _
example : tests check_a263785f8cf4_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市民用机场地区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b90411ae4
原文节选
第三十七条（节选）　图案、文字、灯光显示不全或者破损、污浊、腐蚀、陈旧的，应当及时修复。
分句条件义务
-/
def check_a263785f8cf4_37 : Branch := ⟨.d, "图案、文字、灯光显示不全或者破损、污浊、腐蚀、陈旧的", "", "及时修复", ""⟩
theorem rule_a263785f8cf4_37 (e) :
    evaluate check_a263785f8cf4_37 e = .opposed ↔ Violated check_a263785f8cf4_37 e :=
  conflict_iff _ _
example : tests check_a263785f8cf4_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市民用机场地区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b90411ae4
原文节选
第四十条（节选）　机场管理机构需要向其他企业转让与航空运营有关的项目专营权的，应当遵守国家有关规定，并通过招标的方式择优选择。
条件下的两项义务
-/
def check_a263785f8cf4_40 : Branch := ⟨.dd, "机场管理机构需要向其他企业转让与航空运营有关的项目专营权的", "", "遵守国家有关规定", "通过招标的方式择优选择"⟩
theorem rule_a263785f8cf4_40 (e) :
    evaluate check_a263785f8cf4_40 e = .opposed ↔ Violated check_a263785f8cf4_40 e :=
  conflict_iff _ _
example : tests check_a263785f8cf4_40 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第七十三条（节选）　造成损失的，应当依法承担赔偿责任。
分句条件义务
-/
def check_c452535b2b0c_73 : Branch := ⟨.d, "造成损失的", "", "依法承担赔偿责任", ""⟩
theorem rule_c452535b2b0c_73 (e) :
    evaluate check_c452535b2b0c_73 e = .opposed ↔ Violated check_c452535b2b0c_73 e :=
  conflict_iff _ _
example : tests check_c452535b2b0c_73 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第七十四条（节选）　事实不清、证据不足或者依法不追究刑事责任的，应当依法撤销案件、不起诉、终止审理或者宣告无罪。
分句条件义务
-/
def check_c452535b2b0c_74 : Branch := ⟨.d, "事实不清、证据不足或者依法不追究刑事责任的", "", "依法撤销案件、不起诉、终止审理或者宣告无罪", ""⟩
theorem rule_c452535b2b0c_74 (e) :
    evaluate check_c452535b2b0c_74 e = .opposed ↔ Violated check_c452535b2b0c_74 e :=
  conflict_iff _ _
example : tests check_c452535b2b0c_74 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第八十条（节选）　以中介服务事项作为办理行政审批条件的，应当有法律、法规或者国务院决定依据；
分句条件义务
-/
def check_c452535b2b0c_80 : Branch := ⟨.d, "以中介服务事项作为办理行政审批条件的", "", "有法律、法规或者国务院决定依据", ""⟩
theorem rule_c452535b2b0c_80 (e) :
    evaluate check_c452535b2b0c_80 e = .opposed ↔ Violated check_c452535b2b0c_80 e :=
  conflict_iff _ _
example : tests check_c452535b2b0c_80 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第八十一条（节选）　本市各级人民政府及其有关部门应当履行依法作出的政策承诺以及依法订立的各类合同，不得以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由违约、毁约。
义务与禁止
-/
def check_c452535b2b0c_81 : Branch := ⟨.db, "", "本市各级人民政府及其有关部门", "履行依法作出的政策承诺以及依法订立的各类合同", "以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由违约、毁约"⟩
theorem rule_c452535b2b0c_81 (e) :
    evaluate check_c452535b2b0c_81 e = .opposed ↔ Violated check_c452535b2b0c_81 e :=
  conflict_iff _ _
example : tests check_c452535b2b0c_81 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《上海市民防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0a2b9d7551
原文节选
第三十八条（节选）　单独修建的民防工程竣工验收后，建设单位应当在验收合格之日起十五个工作日内，向市民防办办理竣工验收备案手续。
分句条件义务
-/
def check_aca421d320bd_38 : Branch := ⟨.d, "单独修建的民防工程竣工验收后", "建设单位", "在验收合格之日起十五个工作日内，向市民防办办理竣工验收备案手续", ""⟩
theorem rule_aca421d320bd_38 (e) :
    evaluate check_aca421d320bd_38 e = .opposed ↔ Violated check_aca421d320bd_38 e :=
  conflict_iff _ _
example : tests check_aca421d320bd_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市民防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb0a2b9d7551
原文节选
第四十二条（节选）　确因市政建设、旧城改造等需要拆除民防工程的，必须按照规定报经国家人民防空主管部门或者本市的民防办批准；
分句条件义务
-/
def check_aca421d320bd_42 : Branch := ⟨.d, "确因市政建设、旧城改造等需要拆除民防工程的", "", "按照规定报经国家人民防空主管部门或者本市的民防办批准", ""⟩
theorem rule_aca421d320bd_42 (e) :
    evaluate check_aca421d320bd_42 e = .opposed ↔ Violated check_aca421d320bd_42 e :=
  conflict_iff _ _
example : tests check_aca421d320bd_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019318f20e052871
原文节选
第十七条（节选）　在主要节假日、国家和本市重大活动前，应当发布未来三至七天公众气象预报，并根据天气变化情况及时更新。
条件下的两项义务
-/
def check_3d1bc764b829_17 : Branch := ⟨.dd, "在主要节假日、国家和本市重大活动前", "", "发布未来三至七天公众气象预报", "根据天气变化情况及时更新"⟩
theorem rule_3d1bc764b829_17 (e) :
    evaluate check_3d1bc764b829_17 e = .opposed ↔ Violated check_3d1bc764b829_17 e :=
  conflict_iff _ _
example : tests check_3d1bc764b829_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b28c7c65d9
原文节选
第二十八条（节选）　遇险船舶、设施、航空器不配合救助的，应当依法承担相应责任；
分句条件义务
-/
def check_c2f81e80b2e6_28 : Branch := ⟨.d, "遇险船舶、设施、航空器不配合救助的", "", "依法承担相应责任", ""⟩
theorem rule_c2f81e80b2e6_28 (e) :
    evaluate check_c2f81e80b2e6_28 e = .opposed ↔ Violated check_c2f81e80b2e6_28 e :=
  conflict_iff _ _
example : tests check_c2f81e80b2e6_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b28c7c65d9
原文节选
第二十九条（节选）　客观因素影响消除后，应当立即恢复现场水上搜救行动。
分句条件义务
-/
def check_c2f81e80b2e6_29 : Branch := ⟨.d, "客观因素影响消除后", "", "立即恢复现场水上搜救行动", ""⟩
theorem rule_c2f81e80b2e6_29 (e) :
    evaluate check_c2f81e80b2e6_29 e = .opposed ↔ Violated check_c2f81e80b2e6_29 e :=
  conflict_iff _ _
example : tests check_c2f81e80b2e6_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市水资源管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7873bc9c1580
原文节选
第十四条（节选）　建设污水处理厂的，应当按照规划和相关规定，配建再生水利用设施。
分句条件义务
-/
def check_fd9a52212196_14 : Branch := ⟨.d, "建设污水处理厂的", "", "按照规划和相关规定，配建再生水利用设施", ""⟩
theorem rule_fd9a52212196_14 (e) :
    evaluate check_fd9a52212196_14 e = .opposed ↔ Violated check_fd9a52212196_14 e :=
  conflict_iff _ _
example : tests check_fd9a52212196_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869273ef1907f1
原文节选
第十五条（节选）　河道行政主管部门进行河道整治涉及航道的，应当兼顾航运需要，并事先征求航道行政管理部门的意见。
条件下的两项义务
-/
def check_b15b03ef2e8b_15 : Branch := ⟨.dd, "河道行政主管部门进行河道整治涉及航道的", "", "兼顾航运需要", "事先征求航道行政管理部门的意见"⟩
theorem rule_b15b03ef2e8b_15 (e) :
    evaluate check_b15b03ef2e8b_15 e = .opposed ↔ Violated check_b15b03ef2e8b_15 e :=
  conflict_iff _ _
example : tests check_b15b03ef2e8b_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869273ef1907f1
原文节选
第二十三条（节选）　由于施工原因对河道堤防等水工程设施造成损害或者造成河道淤积的，建设单位应当承担赔偿或者清淤的责任。
分句条件义务
-/
def check_b15b03ef2e8b_23 : Branch := ⟨.d, "由于施工原因对河道堤防等水工程设施造成损害或者造成河道淤积的", "建设单位", "承担赔偿或者清淤的责任", ""⟩
theorem rule_b15b03ef2e8b_23 (e) :
    evaluate check_b15b03ef2e8b_23 e = .opposed ↔ Violated check_b15b03ef2e8b_23 e :=
  conflict_iff _ _
example : tests check_b15b03ef2e8b_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869273ef1907f1
原文节选
第二十五条（节选）　确因建设需要填堵河道的，建设单位应当委托具有相应资质的水利规划设计单位进行规划论证，并报市人民政府批准。
条件下的两项义务
-/
def check_b15b03ef2e8b_25 : Branch := ⟨.dd, "确因建设需要填堵河道的", "建设单位", "委托具有相应资质的水利规划设计单位进行规划论证", "报市人民政府批准"⟩
theorem rule_b15b03ef2e8b_25 (e) :
    evaluate check_b15b03ef2e8b_25 e = .opposed ↔ Violated check_b15b03ef2e8b_25 e :=
  conflict_iff _ _
example : tests check_b15b03ef2e8b_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac98468492e5a
原文节选
第十五条（节选）　因经济困难申请法律援助的，申请人应当如实说明经济困难状况，并授权法律援助机构核查。
条件下的两项义务
-/
def check_3d46e120560d_15 : Branch := ⟨.dd, "因经济困难申请法律援助的", "申请人", "如实说明经济困难状况", "授权法律援助机构核查"⟩
theorem rule_3d46e120560d_15 (e) :
    evaluate check_3d46e120560d_15 e = .opposed ↔ Violated check_3d46e120560d_15 e :=
  conflict_iff _ _
example : tests check_3d46e120560d_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852d29c127c
原文节选
第六条（节选）　单位和个人应当为测绘提供便利，不得妨碍和阻挠测绘人员依法从事测绘活动。
义务与禁止
-/
def check_8babb139263a_6 : Branch := ⟨.db, "", "单位和个人", "为测绘提供便利", "妨碍和阻挠测绘人员依法从事测绘活动"⟩
theorem rule_8babb139263a_6 (e) :
    evaluate check_8babb139263a_6 e = .opposed ↔ Violated check_8babb139263a_6 e :=
  conflict_iff _ _
example : tests check_8babb139263a_6 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《上海市测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852d29c127c
原文节选
第七条（节选）　测绘监督检查人员执行公务时，应当出示检查证件，并对涉及的技术秘密和业务秘密予以保密。
条件下的两项义务
-/
def check_8babb139263a_7 : Branch := ⟨.dd, "测绘监督检查人员执行公务时", "", "出示检查证件", "对涉及的技术秘密和业务秘密予以保密"⟩
theorem rule_8babb139263a_7 (e) :
    evaluate check_8babb139263a_7 e = .opposed ↔ Violated check_8babb139263a_7 e :=
  conflict_iff _ _
example : tests check_8babb139263a_7 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第十九条（节选）　经营者向消费者提供商品或者服务使用格式条款、通知、声明、店堂告示等的，应当以显著方式提请消费者注意与消费者有重大利害关系的内容，并按照消费者的要求予以说明；
条件下的两项义务
-/
def check_f4f5dee5a30b_19 : Branch := ⟨.dd, "经营者向消费者提供商品或者服务使用格式条款、通知、声明、店堂告示等的", "", "以显著方式提请消费者注意与消费者有重大利害关系的内容", "按照消费者的要求予以说明"⟩
theorem rule_f4f5dee5a30b_19 (e) :
    evaluate check_f4f5dee5a30b_19 e = .opposed ↔ Violated check_f4f5dee5a30b_19 e :=
  conflict_iff _ _
example : tests check_f4f5dee5a30b_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第二十九条（节选）　经营者提供商品或者服务的，应当依照国家规定或者交易习惯，向消费者出具发票等购货凭证、服务单据；
分句条件义务
-/
def check_f4f5dee5a30b_29 : Branch := ⟨.d, "经营者提供商品或者服务的", "", "依照国家规定或者交易习惯，向消费者出具发票等购货凭证、服务单据", ""⟩
theorem rule_f4f5dee5a30b_29 (e) :
    evaluate check_f4f5dee5a30b_29 e = .opposed ↔ Violated check_f4f5dee5a30b_29 e :=
  conflict_iff _ _
example : tests check_f4f5dee5a30b_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第三十三条（节选）　从事公用事业的经营者因消费者未支付费用等原因停止提供商品或者服务的，应当事先告知消费者，并给予消费者必要的准备时间。
条件下的两项义务
-/
def check_f4f5dee5a30b_33 : Branch := ⟨.dd, "从事公用事业的经营者因消费者未支付费用等原因停止提供商品或者服务的", "", "事先告知消费者", "给予消费者必要的准备时间"⟩
theorem rule_f4f5dee5a30b_33 (e) :
    evaluate check_f4f5dee5a30b_33 e = .opposed ↔ Violated check_f4f5dee5a30b_33 e :=
  conflict_iff _ _
example : tests check_f4f5dee5a30b_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第三十八条（节选）　经营者利用消费者个人信息进行自动化决策的，应当保证决策的透明度和结果公平、公正，不得对消费者在交易价格等交易条件上实行不合理的差别待遇。
条件下的义务与禁止
-/
def check_f4f5dee5a30b_38 : Branch := ⟨.db, "经营者利用消费者个人信息进行自动化决策的", "", "保证决策的透明度和结果公平、公正", "对消费者在交易价格等交易条件上实行不合理的差别待遇"⟩
theorem rule_f4f5dee5a30b_38 (e) :
    evaluate check_f4f5dee5a30b_38 e = .opposed ↔ Violated check_f4f5dee5a30b_38 e :=
  conflict_iff _ _
example : tests check_f4f5dee5a30b_38 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第五十八条（节选）　消费者组织不得从事商品经营和营利性服务，不得以收取费用或者其他牟取利益的方式向消费者推荐商品和服务。
两项禁止
-/
def check_f4f5dee5a30b_58 : Branch := ⟨.bb, "", "消费者组织", "从事商品经营和营利性服务", "以收取费用或者其他牟取利益的方式向消费者推荐商品和服务"⟩
theorem rule_f4f5dee5a30b_58 (e) :
    evaluate check_f4f5dee5a30b_58 e = .opposed ↔ Violated check_f4f5dee5a30b_58 e :=
  conflict_iff _ _
example : tests check_f4f5dee5a30b_58 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第六十四条（节选）　无法检测、鉴定的，有关技术机构应当说明理由。
分句条件义务
-/
def check_f4f5dee5a30b_64 : Branch := ⟨.d, "无法检测、鉴定的", "有关技术机构", "说明理由", ""⟩
theorem rule_f4f5dee5a30b_64 (e) :
    evaluate check_f4f5dee5a30b_64 e = .opposed ↔ Violated check_f4f5dee5a30b_64 e :=
  conflict_iff _ _
example : tests check_f4f5dee5a30b_64 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0d927f33617
原文节选
第七十五条（节选）　经营者提供商品或者服务存在欺诈行为的，应当按照消费者的要求增加赔偿，增加赔偿的金额为消费者购买商品的价款或者接受服务的费用的三倍；
分句条件义务
-/
def check_f4f5dee5a30b_75 : Branch := ⟨.d, "经营者提供商品或者服务存在欺诈行为的", "", "按照消费者的要求增加赔偿，增加赔偿的金额为消费者购买商品的价款或者接受服务的费用的三倍", ""⟩
theorem rule_f4f5dee5a30b_75 (e) :
    evaluate check_f4f5dee5a30b_75 e = .opposed ↔ Violated check_f4f5dee5a30b_75 e :=
  conflict_iff _ _
example : tests check_f4f5dee5a30b_75 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第二十七条（节选）　确需修改的，建设单位应当向住房城乡建设管理部门重新申请消防设计审查。
分句条件义务
-/
def check_7fa2c991aff9_27 : Branch := ⟨.d, "确需修改的", "建设单位", "向住房城乡建设管理部门重新申请消防设计审查", ""⟩
theorem rule_7fa2c991aff9_27 (e) :
    evaluate check_7fa2c991aff9_27 e = .opposed ↔ Violated check_7fa2c991aff9_27 e :=
  conflict_iff _ _
example : tests check_7fa2c991aff9_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第二十九条（节选）　其他建设工程经依法抽查不合格的，应当停止使用。
分句条件义务
-/
def check_7fa2c991aff9_29 : Branch := ⟨.d, "其他建设工程经依法抽查不合格的", "", "停止使用", ""⟩
theorem rule_7fa2c991aff9_29 (e) :
    evaluate check_7fa2c991aff9_29 e = .opposed ↔ Violated check_7fa2c991aff9_29 e :=
  conflict_iff _ _
example : tests check_7fa2c991aff9_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第三十一条（节选）　出租人发现承租人有违反消防安全规定行为的，应当予以劝阻、制止；
分句条件义务
-/
def check_7fa2c991aff9_31 : Branch := ⟨.d, "出租人发现承租人有违反消防安全规定行为的", "", "予以劝阻、制止", ""⟩
theorem rule_7fa2c991aff9_31 (e) :
    evaluate check_7fa2c991aff9_31 e = .opposed ↔ Violated check_7fa2c991aff9_31 e :=
  conflict_iff _ _
example : tests check_7fa2c991aff9_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第三十三条（节选）　没有国家标准的，应当符合行业标准。
分句条件义务
-/
def check_7fa2c991aff9_33 : Branch := ⟨.d, "没有国家标准的", "", "符合行业标准", ""⟩
theorem rule_7fa2c991aff9_33 (e) :
    evaluate check_7fa2c991aff9_33 e = .opposed ↔ Violated check_7fa2c991aff9_33 e :=
  conflict_iff _ _
example : tests check_7fa2c991aff9_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第三十四条（节选）　没有国家标准的，应当符合行业标准。
分句条件义务
-/
def check_7fa2c991aff9_34 : Branch := ⟨.d, "没有国家标准的", "", "符合行业标准", ""⟩
theorem rule_7fa2c991aff9_34 (e) :
    evaluate check_7fa2c991aff9_34 e = .opposed ↔ Violated check_7fa2c991aff9_34 e :=
  conflict_iff _ _
example : tests check_7fa2c991aff9_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b73ac1ac8
原文节选
第五条（节选）　未经许可，任何单位和个人不得经营、运输烟花爆竹，不得举办焰火晚会以及其他大型焰火燃放活动。
条件下的两项禁止
-/
def check_0ff6f9b14ffd_5 : Branch := ⟨.bb, "未经许可", "任何单位和个人", "经营、运输烟花爆竹", "举办焰火晚会以及其他大型焰火燃放活动"⟩
theorem rule_0ff6f9b14ffd_5 (e) :
    evaluate check_0ff6f9b14ffd_5 e = .opposed ↔ Violated check_0ff6f9b14ffd_5 e :=
  conflict_iff _ _
example : tests check_0ff6f9b14ffd_5 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b73ac1ac8
原文节选
第十九条（节选）　经由本市港口出口烟花爆竹的，应当以集装箱形式运输，不得在本市装箱作业。
条件下的义务与禁止
-/
def check_0ff6f9b14ffd_19 : Branch := ⟨.db, "经由本市港口出口烟花爆竹的", "", "以集装箱形式运输", "在本市装箱作业"⟩
theorem rule_0ff6f9b14ffd_19 (e) :
    evaluate check_0ff6f9b14ffd_19 e = .opposed ↔ Violated check_0ff6f9b14ffd_19 e :=
  conflict_iff _ _
example : tests check_0ff6f9b14ffd_19 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市燃气条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94
原文节选
第二十五条（节选）　燃气企业首次向燃气用户供气前，应当对用气场所和相关燃气设施、燃气燃烧器具等进行检查；
分句条件义务
-/
def check_177d5a71248a_25 : Branch := ⟨.d, "燃气企业首次向燃气用户供气前", "", "对用气场所和相关燃气设施、燃气燃烧器具等进行检查", ""⟩
theorem rule_177d5a71248a_25 (e) :
    evaluate check_177d5a71248a_25 e = .opposed ↔ Violated check_177d5a71248a_25 e :=
  conflict_iff _ _
example : tests check_177d5a71248a_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市燃气条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94
原文节选
第二十九条（节选）　燃气企业关闭燃气供气站点的，应当事先对其服务范围内燃气用户的正常用气作出妥善安排，并在三十个工作日前向市住房城乡建设管理部门报告。
条件下的两项义务
-/
def check_177d5a71248a_29 : Branch := ⟨.dd, "燃气企业关闭燃气供气站点的", "", "事先对其服务范围内燃气用户的正常用气作出妥善安排", "在三十个工作日前向市住房城乡建设管理部门报告"⟩
theorem rule_177d5a71248a_29 (e) :
    evaluate check_177d5a71248a_29 e = .opposed ↔ Violated check_177d5a71248a_29 e :=
  conflict_iff _ _
example : tests check_177d5a71248a_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市燃气条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94
原文节选
第三十四条（节选）　燃气用户在室内公共场所、地下或者半地下建筑物内使用燃气的，应当安装具备燃气泄漏报警和切断功能的安全保护装置，并保障其正常使用。
条件下的两项义务
-/
def check_177d5a71248a_34 : Branch := ⟨.dd, "燃气用户在室内公共场所、地下或者半地下建筑物内使用燃气的", "", "安装具备燃气泄漏报警和切断功能的安全保护装置", "保障其正常使用"⟩
theorem rule_177d5a71248a_34 (e) :
    evaluate check_177d5a71248a_34 e = .opposed ↔ Violated check_177d5a71248a_34 e :=
  conflict_iff _ _
example : tests check_177d5a71248a_34 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市燃气条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94
原文节选
第三十六条（节选）　通过网络销售燃气燃烧器具的，应当明示配送、安装、维修等售后服务支持的地域范围，并提示安装、使用安全注意事项。
条件下的两项义务
-/
def check_177d5a71248a_36 : Branch := ⟨.dd, "通过网络销售燃气燃烧器具的", "", "明示配送、安装、维修等售后服务支持的地域范围", "提示安装、使用安全注意事项"⟩
theorem rule_177d5a71248a_36 (e) :
    evaluate check_177d5a71248a_36 e = .opposed ↔ Violated check_177d5a71248a_36 e :=
  conflict_iff _ _
example : tests check_177d5a71248a_36 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市燃气条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94
原文节选
第四十二条（节选）　建设单位在建设工程开工前，应当查明建设工程施工范围内地下燃气管线的相关情况，并通过地下燃气管线安全防护应用场景发布施工作业信息；
条件下的两项义务
-/
def check_177d5a71248a_42 : Branch := ⟨.dd, "建设单位在建设工程开工前", "", "查明建设工程施工范围内地下燃气管线的相关情况", "通过地下燃气管线安全防护应用场景发布施工作业信息"⟩
theorem rule_177d5a71248a_42 (e) :
    evaluate check_177d5a71248a_42 e = .opposed ↔ Violated check_177d5a71248a_42 e :=
  conflict_iff _ _
example : tests check_177d5a71248a_42 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市燃气条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94
原文节选
第四十三条（节选）　建设工程施工过程中，建设单位、施工单位应当落实燃气设施保护方案确定的安全保护措施。
分句条件义务
-/
def check_177d5a71248a_43 : Branch := ⟨.d, "建设工程施工过程中", "建设单位、施工单位", "落实燃气设施保护方案确定的安全保护措施", ""⟩
theorem rule_177d5a71248a_43 (e) :
    evaluate check_177d5a71248a_43 e = .opposed ↔ Violated check_177d5a71248a_43 e :=
  conflict_iff _ _
example : tests check_177d5a71248a_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市燃气条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94
原文节选
第四十四条（节选）　未告知保护方案的，物业服务企业应当予以劝阻，并及时通知燃气企业。
条件下的两项义务
-/
def check_177d5a71248a_44 : Branch := ⟨.dd, "未告知保护方案的", "物业服务企业", "予以劝阻", "及时通知燃气企业"⟩
theorem rule_177d5a71248a_44 (e) :
    evaluate check_177d5a71248a_44 e = .opposed ↔ Violated check_177d5a71248a_44 e :=
  conflict_iff _ _
example : tests check_177d5a71248a_44 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市燃气条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94
原文节选
第四十六条（节选）　发现危害燃气设施安全情形的，应当及时处理，并向住房城乡建设管理部门报告。
条件下的两项义务
-/
def check_177d5a71248a_46 : Branch := ⟨.dd, "发现危害燃气设施安全情形的", "", "及时处理", "向住房城乡建设管理部门报告"⟩
theorem rule_177d5a71248a_46 (e) :
    evaluate check_177d5a71248a_46 e = .opposed ↔ Violated check_177d5a71248a_46 e :=
  conflict_iff _ _
example : tests check_177d5a71248a_46 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efc5f970f1b
原文节选
第四十二条（节选）　各级人民政府在制定、实施经济社会发展规划和重大政策、重大工程项目时，应当根据实际需要组织开展其对健康影响的评估，并充分吸纳健康影响评估的意见和建议。
条件下的两项义务
-/
def check_998b11a0c8b4_42 : Branch := ⟨.dd, "各级人民政府在制定、实施经济社会发展规划和重大政策、重大工程项目时", "", "根据实际需要组织开展其对健康影响的评估", "充分吸纳健康影响评估的意见和建议"⟩
theorem rule_998b11a0c8b4_42 (e) :
    evaluate check_998b11a0c8b4_42 e = .opposed ↔ Violated check_998b11a0c8b4_42 e :=
  conflict_iff _ _
example : tests check_998b11a0c8b4_42 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市特种行业和公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c516119054e35
原文节选
第十二条（节选）　旅馆接待未成年人入住时，应当记录未成年人父母或者其他监护人的联系方式、入住人员身份关系等有关情况；
分句条件义务
-/
def check_645beb1a974f_12 : Branch := ⟨.d, "旅馆接待未成年人入住时", "", "记录未成年人父母或者其他监护人的联系方式、入住人员身份关系等有关情况", ""⟩
theorem rule_645beb1a974f_12 (e) :
    evaluate check_645beb1a974f_12 e = .opposed ↔ Violated check_645beb1a974f_12 e :=
  conflict_iff _ _
example : tests check_645beb1a974f_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第八条（节选）　乡镇人民政府和街道办事处发现辖区内存在环境污染问题的，应当按照市人民政府确定的执法事项履行执法职责；
分句条件义务
-/
def check_5065a928fc91_8 : Branch := ⟨.d, "乡镇人民政府和街道办事处发现辖区内存在环境污染问题的", "", "按照市人民政府确定的执法事项履行执法职责", ""⟩
theorem rule_5065a928fc91_8 (e) :
    evaluate check_5065a928fc91_8 e = .opposed ↔ Violated check_5065a928fc91_8 e :=
  conflict_iff _ _
example : tests check_5065a928fc91_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第二十五条（节选）　市经济信息化部门会同市发展改革等有关行政管理部门制定本市产业结构调整指导目录时，应当根据本市环境质量状况和重点污染物排放总量控制计划，将高污染、高能耗产业纳入淘汰类、限制类产业目录。
分句条件义务
-/
def check_5065a928fc91_25 : Branch := ⟨.d, "市经济信息化部门会同市发展改革等有关行政管理部门制定本市产业结构调整指导目录时", "", "根据本市环境质量状况和重点污染物排放总量控制计划，将高污染、高能耗产业纳入淘汰类、限制类产业目录", ""⟩
theorem rule_5065a928fc91_25 (e) :
    evaluate check_5065a928fc91_25 e = .opposed ↔ Violated check_5065a928fc91_25 e :=
  conflict_iff _ _
example : tests check_5065a928fc91_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第六十九条（节选）　本市规划编制部门在有关开发利用规划报送审批前，应当向社会公开规划的环境影响评价文件，征求公众意见。
分句条件义务
-/
def check_5065a928fc91_69 : Branch := ⟨.d, "本市规划编制部门在有关开发利用规划报送审批前", "", "向社会公开规划的环境影响评价文件，征求公众意见", ""⟩
theorem rule_5065a928fc91_69 (e) :
    evaluate check_5065a928fc91_69 e = .opposed ↔ Violated check_5065a928fc91_69 e :=
  conflict_iff _ _
example : tests check_5065a928fc91_69 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e81550169b27b26176aeb
原文节选
第二十九条（节选）　收集、运输单位发现所交的生活垃圾不符合分类标准的，应当要求改正；
分句条件义务
-/
def check_247de5fb2342_29 : Branch := ⟨.d, "收集、运输单位发现所交的生活垃圾不符合分类标准的", "", "要求改正", ""⟩
theorem rule_247de5fb2342_29 (e) :
    evaluate check_247de5fb2342_29 e = .opposed ↔ Violated check_247de5fb2342_29 e :=
  conflict_iff _ _
example : tests check_247de5fb2342_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a2e2abe017a31a290d60543
原文节选
第三十二条（节选）　当事人向人民法院申请确认知识产权调解协议的，人民法院应当依法予以审查，并作出是否确认的决定。
条件下的两项义务
-/
def check_e20ebd3c05f8_32 : Branch := ⟨.dd, "当事人向人民法院申请确认知识产权调解协议的", "人民法院", "依法予以审查", "作出是否确认的决定"⟩
theorem rule_e20ebd3c05f8_32 (e) :
    evaluate check_e20ebd3c05f8_32 e = .opposed ↔ Violated check_e20ebd3c05f8_32 e :=
  conflict_iff _ _
example : tests check_e20ebd3c05f8_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市社会信用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282aa9f26d97
原文节选
第十五条（节选）　公共信用信息属于主动公开的政府信息的，各级行政机关应当依照国家和本市规定，通过政府公报、新闻发布会、互联网及报刊、广播和电视等方式发布；
分句条件义务
-/
def check_a75a1106ebe2_15 : Branch := ⟨.d, "公共信用信息属于主动公开的政府信息的", "各级行政机关", "依照国家和本市规定，通过政府公报、新闻发布会、互联网及报刊、广播和电视等方式发布", ""⟩
theorem rule_a75a1106ebe2_15 (e) :
    evaluate check_a75a1106ebe2_15 e = .opposed ↔ Violated check_a75a1106ebe2_15 e :=
  conflict_iff _ _
example : tests check_a75a1106ebe2_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市社会信用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282aa9f26d97
原文节选
第三十四条（节选）　向信息主体提供相关服务的，不得将该服务与个人社会信用信息采集相捆绑，强迫或者变相强迫信息主体接受。
分句条件禁止
-/
def check_a75a1106ebe2_34 : Branch := ⟨.b, "向信息主体提供相关服务的", "", "将该服务与个人社会信用信息采集相捆绑，强迫或者变相强迫信息主体接受", ""⟩
theorem rule_a75a1106ebe2_34 (e) :
    evaluate check_a75a1106ebe2_34 e = .opposed ↔ Violated check_a75a1106ebe2_34 e :=
  conflict_iff _ _
example : tests check_a75a1106ebe2_34 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市社会救助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9
原文节选
第三十条（节选）　公安、城管执法和其他有关部门的工作人员在执行公务时发现流浪乞讨人员的，应当告知其向救助管理机构求助；
分句条件义务
-/
def check_f63336d1b683_30 : Branch := ⟨.d, "公安、城管执法和其他有关部门的工作人员在执行公务时发现流浪乞讨人员的", "", "告知其向救助管理机构求助", ""⟩
theorem rule_f63336d1b683_30 (e) :
    evaluate check_f63336d1b683_30 e = .opposed ↔ Violated check_f63336d1b683_30 e :=
  conflict_iff _ _
example : tests check_f63336d1b683_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市社会救助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9
原文节选
第三十六条（节选）　不予救助的，应当说明理由。
分句条件义务
-/
def check_f63336d1b683_36 : Branch := ⟨.d, "不予救助的", "", "说明理由", ""⟩
theorem rule_f63336d1b683_36 (e) :
    evaluate check_f63336d1b683_36 e = .opposed ↔ Violated check_f63336d1b683_36 e :=
  conflict_iff _ _
example : tests check_f63336d1b683_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市社会救助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9
原文节选
第三十七条（节选）　不予救助的，应当说明理由。
分句条件义务
-/
def check_f63336d1b683_37 : Branch := ⟨.d, "不予救助的", "", "说明理由", ""⟩
theorem rule_f63336d1b683_37 (e) :
    evaluate check_f63336d1b683_37 e = .opposed ↔ Violated check_f63336d1b683_37 e :=
  conflict_iff _ _
example : tests check_f63336d1b683_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea86403c2e00
原文节选
第三十一条（节选）　发现驾驶人员有吸毒行为的，应当责令其停止驾驶，并向交通管理部门和公安机关报告。
条件下的两项义务
-/
def check_65323869b786_31 : Branch := ⟨.dd, "发现驾驶人员有吸毒行为的", "", "责令其停止驾驶", "向交通管理部门和公安机关报告"⟩
theorem rule_65323869b786_31 (e) :
    evaluate check_65323869b786_31 e = .opposed ↔ Violated check_65323869b786_31 e :=
  conflict_iff _ _
example : tests check_65323869b786_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d16ad09ce3c8c
原文节选
第十二条（节选）　占用种质资源库（圃）、种质资源保护区、种质资源保护地的，应当经原设立机关同意，并按照规定办理相关手续。
条件下的两项义务
-/
def check_9e25e61ea8fc_12 : Branch := ⟨.dd, "占用种质资源库（圃）、种质资源保护区、种质资源保护地的", "", "经原设立机关同意", "按照规定办理相关手续"⟩
theorem rule_9e25e61ea8fc_12 (e) :
    evaluate check_9e25e61ea8fc_12 e = .opposed ↔ Violated check_9e25e61ea8fc_12 e :=
  conflict_iff _ _
example : tests check_9e25e61ea8fc_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市种子条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d16ad09ce3c8c
原文节选
第三十五条（节选）　种子生产经营者通过互联网等信息网络销售种子的，应当全面、真实、准确、及时地披露种子类别、品种名称、质量指标、主要性状、主要栽培措施、适应性、风险提示等信息；
分句条件义务
-/
def check_9e25e61ea8fc_35 : Branch := ⟨.d, "种子生产经营者通过互联网等信息网络销售种子的", "", "全面、真实、准确、及时地披露种子类别、品种名称、质量指标、主要性状、主要栽培措施、适应性、风险提示等信息", ""⟩
theorem rule_9e25e61ea8fc_35 (e) :
    evaluate check_9e25e61ea8fc_35 e = .opposed ↔ Violated check_9e25e61ea8fc_35 e :=
  conflict_iff _ _
example : tests check_9e25e61ea8fc_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第二十八条（节选）　任何单位和个人不得侵占、损毁、擅自拆除或者迁移政府投资建设的粮食流通基础设施，不得擅自改变政府投资建设的粮食流通基础设施的用途。
两项禁止
-/
def check_184b7bdb6999_28 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、损毁、擅自拆除或者迁移政府投资建设的粮食流通基础设施", "擅自改变政府投资建设的粮食流通基础设施的用途"⟩
theorem rule_184b7bdb6999_28 (e) :
    evaluate check_184b7bdb6999_28 e = .opposed ↔ Violated check_184b7bdb6999_28 e :=
  conflict_iff _ _
example : tests check_184b7bdb6999_28 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第三十三条（节选）　从事粮食生产、收购、储存、运输、加工、销售的经营者发现所经营的粮食被污染的，应当立即采取措施防止污染扩大，并及时向有关部门报告。
条件下的两项义务
-/
def check_184b7bdb6999_33 : Branch := ⟨.dd, "从事粮食生产、收购、储存、运输、加工、销售的经营者发现所经营的粮食被污染的", "", "立即采取措施防止污染扩大", "及时向有关部门报告"⟩
theorem rule_184b7bdb6999_33 (e) :
    evaluate check_184b7bdb6999_33 e = .opposed ↔ Violated check_184b7bdb6999_33 e :=
  conflict_iff _ _
example : tests check_184b7bdb6999_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第四十八条（节选）　粮食应急状态消除后，市、区人民政府应当及时终止应急处置措施，并恢复应对粮食应急状态的能力。
条件下的两项义务
-/
def check_184b7bdb6999_48 : Branch := ⟨.dd, "粮食应急状态消除后", "市、区人民政府", "及时终止应急处置措施", "恢复应对粮食应急状态的能力"⟩
theorem rule_184b7bdb6999_48 (e) :
    evaluate check_184b7bdb6999_48 e = .opposed ↔ Violated check_184b7bdb6999_48 e :=
  conflict_iff _ _
example : tests check_184b7bdb6999_48 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
原文节选
第二十二条（节选）　作出不予登记决定的，应当书面告知理由。
分句条件义务
-/
def check_fa1fa3a5574d_22 : Branch := ⟨.d, "作出不予登记决定的", "", "书面告知理由", ""⟩
theorem rule_fa1fa3a5574d_22 (e) :
    evaluate check_fa1fa3a5574d_22 e = .opposed ↔ Violated check_fa1fa3a5574d_22 e :=
  conflict_iff _ _
example : tests check_fa1fa3a5574d_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
原文节选
第四十三条（节选）　不属于救助对象的，相关部门应当协助精神卫生医疗机构做好精神障碍患者出院工作。
分句条件义务
-/
def check_fa1fa3a5574d_43 : Branch := ⟨.d, "不属于救助对象的", "相关部门", "协助精神卫生医疗机构做好精神障碍患者出院工作", ""⟩
theorem rule_fa1fa3a5574d_43 (e) :
    evaluate check_fa1fa3a5574d_43 e = .opposed ↔ Violated check_fa1fa3a5574d_43 e :=
  conflict_iff _ _
example : tests check_fa1fa3a5574d_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184e01a8758091c
原文节选
第二十八条（节选）　任何组织和个人不得利用红十字标志和名称牟利，不得以任何形式冒用、滥用、篡改红十字标志和名称。
两项禁止
-/
def check_ed8919f13dc8_28 : Branch := ⟨.bb, "", "任何组织和个人", "利用红十字标志和名称牟利", "以任何形式冒用、滥用、篡改红十字标志和名称"⟩
theorem rule_ed8919f13dc8_28 (e) :
    evaluate check_ed8919f13dc8_28 e = .opposed ↔ Violated check_ed8919f13dc8_28 e :=
  conflict_iff _ _
example : tests check_ed8919f13dc8_28 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《上海市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184e01a8758091c
原文节选
第三十一条（节选）　具体开展公开募捐活动时，应当制定募捐方案，并依法向民政部门备案。
条件下的两项义务
-/
def check_ed8919f13dc8_31 : Branch := ⟨.dd, "具体开展公开募捐活动时", "", "制定募捐方案", "依法向民政部门备案"⟩
theorem rule_ed8919f13dc8_31 (e) :
    evaluate check_ed8919f13dc8_31 e = .opposed ↔ Violated check_ed8919f13dc8_31 e :=
  conflict_iff _ _
example : tests check_ed8919f13dc8_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市红色资源传承弘扬和保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d45c38b8d6874
原文节选
第三十七条（节选）　任何单位和个人不得擅自迁移、拆除红色旧址、纪念设施或者场所，不得擅自在红色遗址原址重建。
两项禁止
-/
def check_37432314a98e_37 : Branch := ⟨.bb, "", "任何单位和个人", "擅自迁移、拆除红色旧址、纪念设施或者场所", "擅自在红色遗址原址重建"⟩
theorem rule_37432314a98e_37 (e) :
    evaluate check_37432314a98e_37 e = .opposed ↔ Violated check_37432314a98e_37 e :=
  conflict_iff _ _
example : tests check_37432314a98e_37 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《上海市绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019318d454c439b3
原文节选
第十九条（节选）　设计单位在编制设计文件时，应当按照建设项目的绿色建筑要求，编制绿色建筑专篇。
分句条件义务
-/
def check_83b95ecc25f1_19 : Branch := ⟨.d, "设计单位在编制设计文件时", "", "按照建设项目的绿色建筑要求，编制绿色建筑专篇", ""⟩
theorem rule_83b95ecc25f1_19 (e) :
    evaluate check_83b95ecc25f1_19 e = .opposed ↔ Violated check_83b95ecc25f1_19 e :=
  conflict_iff _ _
example : tests check_83b95ecc25f1_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019318d454c439b3
原文节选
第二十条（节选）　施工单位在编制施工组织设计文件时，应当按照国家和本市绿色施工有关技术标准以及施工图设计文件绿色建筑专篇内容，编制绿色施工方案。
分句条件义务
-/
def check_83b95ecc25f1_20 : Branch := ⟨.d, "施工单位在编制施工组织设计文件时", "", "按照国家和本市绿色施工有关技术标准以及施工图设计文件绿色建筑专篇内容，编制绿色施工方案", ""⟩
theorem rule_83b95ecc25f1_20 (e) :
    evaluate check_83b95ecc25f1_20 e = .opposed ↔ Violated check_83b95ecc25f1_20 e :=
  conflict_iff _ _
example : tests check_83b95ecc25f1_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019318d454c439b3
原文节选
第二十二条（节选）　建设单位组织建设项目竣工验收时，应当按照施工图设计文件的绿色建筑专篇内容进行查验；
分句条件义务
-/
def check_83b95ecc25f1_22 : Branch := ⟨.d, "建设单位组织建设项目竣工验收时", "", "按照施工图设计文件的绿色建筑专篇内容进行查验", ""⟩
theorem rule_83b95ecc25f1_22 (e) :
    evaluate check_83b95ecc25f1_22 e = .opposed ↔ Violated check_83b95ecc25f1_22 e :=
  conflict_iff _ _
example : tests check_83b95ecc25f1_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019318d454c439b3
原文节选
第二十三条（节选）　新建绿色建筑销售时，建设单位应当在销售合同中载明绿色建筑星级、性能指标、设施设备等内容，并且在销售现场明示上述内容。
条件下的两项义务
-/
def check_83b95ecc25f1_23 : Branch := ⟨.dd, "新建绿色建筑销售时", "建设单位", "在销售合同中载明绿色建筑星级、性能指标、设施设备等内容", "在销售现场明示上述内容"⟩
theorem rule_83b95ecc25f1_23 (e) :
    evaluate check_83b95ecc25f1_23 e = .opposed ↔ Violated check_83b95ecc25f1_23 e :=
  conflict_iff _ _
example : tests check_83b95ecc25f1_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019318d454c439b3
原文节选
第二十九条（节选）　已安装能耗监测装置的，应当通过本市公共建筑碳排放智慧监管平台报送。
分句条件义务
-/
def check_83b95ecc25f1_29 : Branch := ⟨.d, "已安装能耗监测装置的", "", "通过本市公共建筑碳排放智慧监管平台报送", ""⟩
theorem rule_83b95ecc25f1_29 (e) :
    evaluate check_83b95ecc25f1_29 e = .opposed ↔ Violated check_83b95ecc25f1_29 e :=
  conflict_iff _ _
example : tests check_83b95ecc25f1_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019318d454c439b3
原文节选
第三十一条（节选）　施工单位在拆除既有建筑时，应当加强扬尘、噪声等污染防治，并做好建筑垃圾的综合利用。
条件下的两项义务
-/
def check_83b95ecc25f1_31 : Branch := ⟨.dd, "施工单位在拆除既有建筑时", "", "加强扬尘、噪声等污染防治", "做好建筑垃圾的综合利用"⟩
theorem rule_83b95ecc25f1_31 (e) :
    evaluate check_83b95ecc25f1_31 e = .opposed ↔ Violated check_83b95ecc25f1_31 e :=
  conflict_iff _ _
example : tests check_83b95ecc25f1_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c7f741bc0
原文节选
第二十六条（节选）　单位应当组织从事有害作业的劳动者进行上岗前和定期的职业性健康检查，并应当及时将检查结果告知劳动者本人和建立健康档案。
两项明确义务
-/
def check_7e65e32e17f3_26 : Branch := ⟨.dd, "", "单位", "组织从事有害作业的劳动者进行上岗前和定期的职业性健康检查", "及时将检查结果告知劳动者本人和建立健康档案"⟩
theorem rule_7e65e32e17f3_26 (e) :
    evaluate check_7e65e32e17f3_26 e = .opposed ↔ Violated check_7e65e32e17f3_26 e :=
  conflict_iff _ _
example : tests check_7e65e32e17f3_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《上海市航道条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceeebc1e0cd5
原文节选
第十四条（节选）　河道整治、海域利用以及水工程建设等涉及航道的，应当符合航道规划和通航标准要求，并事先征求市、区交通行政管理部门的意见。
条件下的两项义务
-/
def check_3b2b686147cd_14 : Branch := ⟨.dd, "河道整治、海域利用以及水工程建设等涉及航道的", "", "符合航道规划和通航标准要求", "事先征求市、区交通行政管理部门的意见"⟩
theorem rule_3b2b686147cd_14 (e) :
    evaluate check_3b2b686147cd_14 e = .opposed ↔ Violated check_3b2b686147cd_14 e :=
  conflict_iff _ _
example : tests check_3b2b686147cd_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市航道条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceeebc1e0cd5
原文节选
第十七条（节选）　为实施航道建设和养护依法进行测量、疏浚、清障、水文监测以及设置测量标志、航标等活动时，有关单位和个人应当予以配合；
分句条件义务
-/
def check_3b2b686147cd_17 : Branch := ⟨.d, "为实施航道建设和养护依法进行测量、疏浚、清障、水文监测以及设置测量标志、航标等活动时", "有关单位和个人", "予以配合", ""⟩
theorem rule_3b2b686147cd_17 (e) :
    evaluate check_3b2b686147cd_17 e = .opposed ↔ Violated check_3b2b686147cd_17 e :=
  conflict_iff _ _
example : tests check_3b2b686147cd_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市航道条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceeebc1e0cd5
原文节选
第二十八条（节选）　施工期间确实难以保持必要的通航能力的，建设单位应当采取修建临时航道等补救措施。
分句条件义务
-/
def check_3b2b686147cd_28 : Branch := ⟨.d, "施工期间确实难以保持必要的通航能力的", "建设单位", "采取修建临时航道等补救措施", ""⟩
theorem rule_3b2b686147cd_28 (e) :
    evaluate check_3b2b686147cd_28 e = .opposed ↔ Violated check_3b2b686147cd_28 e :=
  conflict_iff _ _
example : tests check_3b2b686147cd_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文节选
第十条（节选）　新建、改建、扩建港口、码头的，应当按照要求建设船舶污染物接收设施，并与主体工程同步设计、同步施工、同步投入使用。
条件下的两项义务
-/
def check_9a97b3fe4cc8_10 : Branch := ⟨.dd, "新建、改建、扩建港口、码头的", "", "按照要求建设船舶污染物接收设施", "与主体工程同步设计、同步施工、同步投入使用"⟩
theorem rule_9a97b3fe4cc8_10 (e) :
    evaluate check_9a97b3fe4cc8_10 e = .opposed ↔ Violated check_9a97b3fe4cc8_10 e :=
  conflict_iff _ _
example : tests check_9a97b3fe4cc8_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文节选
第三十八条（节选）　相关作业船舶、港口经营人及有关作业单位发现船舶及其有关作业活动可能造成水域污染的，应当按照规定立即采取相应的应急处置措施，并向船舶污染防治主管部门报告。
条件下的两项义务
-/
def check_9a97b3fe4cc8_38 : Branch := ⟨.dd, "相关作业船舶、港口经营人及有关作业单位发现船舶及其有关作业活动可能造成水域污染的", "", "按照规定立即采取相应的应急处置措施", "向船舶污染防治主管部门报告"⟩
theorem rule_9a97b3fe4cc8_38 (e) :
    evaluate check_9a97b3fe4cc8_38 e = .opposed ↔ Violated check_9a97b3fe4cc8_38 e :=
  conflict_iff _ _
example : tests check_9a97b3fe4cc8_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文节选
第四十条（节选）　船舶污染事故应急处置使用消油剂的，应当符合国家规定的标准，并在使用前向船舶污染防治主管部门报告。
条件下的两项义务
-/
def check_9a97b3fe4cc8_40 : Branch := ⟨.dd, "船舶污染事故应急处置使用消油剂的", "", "符合国家规定的标准", "在使用前向船舶污染防治主管部门报告"⟩
theorem rule_9a97b3fe4cc8_40 (e) :
    evaluate check_9a97b3fe4cc8_40 e = .opposed ↔ Violated check_9a97b3fe4cc8_40 e :=
  conflict_iff _ _
example : tests check_9a97b3fe4cc8_40 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9aebd101bea
原文节选
第十九条（节选）　开展水资源论证时，应当对取用水必要性和规模合理性、用水水平、节水潜力、节水措施实效性等进行重点分析评价，并纳入建设项目水资源论证报告书。
条件下的两项义务
-/
def check_00e95d6e8d64_19 : Branch := ⟨.dd, "开展水资源论证时", "", "对取用水必要性和规模合理性、用水水平、节水潜力、节水措施实效性等进行重点分析评价", "纳入建设项目水资源论证报告书"⟩
theorem rule_00e95d6e8d64_19 (e) :
    evaluate check_00e95d6e8d64_19 e = .opposed ↔ Violated check_00e95d6e8d64_19 e :=
  conflict_iff _ _
example : tests check_00e95d6e8d64_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee5e85d003cf
原文节选
第三十一条（节选）　本市改建、扩建具备集中供热条件的工业园区、产业基地时，园区管理机构应当制定集中供热的规划和实施方案，并组织实施。
条件下的两项义务
-/
def check_0ed908e1adff_31 : Branch := ⟨.dd, "本市改建、扩建具备集中供热条件的工业园区、产业基地时", "园区管理机构", "制定集中供热的规划和实施方案", "组织实施"⟩
theorem rule_0ed908e1adff_31 (e) :
    evaluate check_0ed908e1adff_31 e = .opposed ↔ Violated check_0ed908e1adff_31 e :=
  conflict_iff _ _
example : tests check_0ed908e1adff_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《上海市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee5e85d003cf
原文节选
第四十八条（节选）　公共机构超过能源消耗定额使用能源或者超标准配置办公电器的，应当向同级机关事务行政管理部门作出说明；
分句条件义务
-/
def check_0ed908e1adff_48 : Branch := ⟨.d, "公共机构超过能源消耗定额使用能源或者超标准配置办公电器的", "", "向同级机关事务行政管理部门作出说明", ""⟩
theorem rule_0ed908e1adff_48 (e) :
    evaluate check_0ed908e1adff_48 e = .opposed ↔ Violated check_0ed908e1adff_48 e :=
  conflict_iff _ _
example : tests check_0ed908e1adff_48 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement

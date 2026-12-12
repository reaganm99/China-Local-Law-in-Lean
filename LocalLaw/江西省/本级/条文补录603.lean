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

/- 《江西省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d2a322b88
原文节选
第十四条（节选）　建筑设计单位在进行工程设计时，应当优先选用资源综合利用建材产品；
分句条件义务
-/
def check_2df9c29578e6_14 : Branch := ⟨.d, "建筑设计单位在进行工程设计时", "", "优先选用资源综合利用建材产品", ""⟩
theorem rule_2df9c29578e6_14 (e) :
    evaluate check_2df9c29578e6_14 e = .opposed ↔ Violated check_2df9c29578e6_14 e :=
  conflict_iff _ _
example : tests check_2df9c29578e6_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文节选
第六十二条（节选）　车辆依法解除扣押后，道路运输管理机构应当通知当事人限期领取车辆；
分句条件义务
-/
def check_27675f8628bd_62 : Branch := ⟨.d, "车辆依法解除扣押后", "道路运输管理机构", "通知当事人限期领取车辆", ""⟩
theorem rule_27675f8628bd_62 (e) :
    evaluate check_27675f8628bd_62 e = .opposed ↔ Violated check_27675f8628bd_62 e :=
  conflict_iff _ _
example : tests check_27675f8628bd_62 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文节选
第六十七条（节选）　拒不整改或者整改后仍不合格的，应当责令停业整顿。
分句条件义务
-/
def check_27675f8628bd_67 : Branch := ⟨.d, "拒不整改或者整改后仍不合格的", "", "责令停业整顿", ""⟩
theorem rule_27675f8628bd_67 (e) :
    evaluate check_27675f8628bd_67 e = .opposed ↔ Violated check_27675f8628bd_67 e :=
  conflict_iff _ _
example : tests check_27675f8628bd_67 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803e5eb4586
原文节选
第二十六条（节选）　参与遗体捐献工作的单位和人员应当对捐献人、接受人的个人信息和资料保密，不得泄露和挪作他用。
义务与禁止
-/
def check_81daaf1c6ef2_26 : Branch := ⟨.db, "", "参与遗体捐献工作的单位和人员", "对捐献人、接受人的个人信息和资料保密", "泄露和挪作他用"⟩
theorem rule_81daaf1c6ef2_26 (e) :
    evaluate check_81daaf1c6ef2_26 e = .opposed ↔ Violated check_81daaf1c6ef2_26 e :=
  conflict_iff _ _
example : tests check_81daaf1c6ef2_26 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省遗体捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803e5eb4586
原文节选
第二十七条（节选）　遗体捐献过程中，遗体接受单位、医务人员不得违背临床移植技术需要摘取器官、组织，不得违背捐献意愿接受遗体或者摘取器官、组织。
条件下的两项禁止
-/
def check_81daaf1c6ef2_27 : Branch := ⟨.bb, "遗体捐献过程中", "遗体接受单位、医务人员", "违背临床移植技术需要摘取器官、组织", "违背捐献意愿接受遗体或者摘取器官、组织"⟩
theorem rule_81daaf1c6ef2_27 (e) :
    evaluate check_81daaf1c6ef2_27 e = .opposed ↔ Violated check_81daaf1c6ef2_27 e :=
  conflict_iff _ _
example : tests check_81daaf1c6ef2_27 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad84c1224e2
原文节选
第二十七条（节选）　邮政企业在上述场所进行转运作业时，应当遵守有关安全规定，并与承运企业签订运邮合同。
条件下的两项义务
-/
def check_16f0dc247c9c_27 : Branch := ⟨.dd, "邮政企业在上述场所进行转运作业时", "", "遵守有关安全规定", "与承运企业签订运邮合同"⟩
theorem rule_16f0dc247c9c_27 (e) :
    evaluate check_16f0dc247c9c_27 e = .opposed ↔ Violated check_16f0dc247c9c_27 e :=
  conflict_iff _ _
example : tests check_16f0dc247c9c_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad84c1224e2
原文节选
第三十六条（节选）　快递企业设立分支机构或者合并、分立的，应当报邮政管理部门备案，并按照规定提交有关材料；
条件下的两项义务
-/
def check_16f0dc247c9c_36 : Branch := ⟨.dd, "快递企业设立分支机构或者合并、分立的", "", "报邮政管理部门备案", "按照规定提交有关材料"⟩
theorem rule_16f0dc247c9c_36 (e) :
    evaluate check_16f0dc247c9c_36 e = .opposed ↔ Violated check_16f0dc247c9c_36 e :=
  conflict_iff _ _
example : tests check_16f0dc247c9c_36 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad84c1224e2
原文节选
第四十一条（节选）　快递企业不得经营由邮政企业专营的信件寄递业务，不得寄递国家机关公文。
两项禁止
-/
def check_16f0dc247c9c_41 : Branch := ⟨.bb, "", "快递企业", "经营由邮政企业专营的信件寄递业务", "寄递国家机关公文"⟩
theorem rule_16f0dc247c9c_41 (e) :
    evaluate check_16f0dc247c9c_41 e = .opposed ↔ Violated check_16f0dc247c9c_41 e :=
  conflict_iff _ _
example : tests check_16f0dc247c9c_41 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省采石取土管理办法》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d99424390835
原文节选
第七条（节选）　采石取土需要占用或者征用土地的，应当依法办理用地审批手续；
分句条件义务
-/
def check_def7f30fb3e0_7 : Branch := ⟨.d, "采石取土需要占用或者征用土地的", "", "依法办理用地审批手续", ""⟩
theorem rule_def7f30fb3e0_7 (e) :
    evaluate check_def7f30fb3e0_7 e = .opposed ↔ Violated check_def7f30fb3e0_7 e :=
  conflict_iff _ _
example : tests check_def7f30fb3e0_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e4501864f26209317ff
原文节选
第七条（节选）　涉及使用非道路移动机械的，建设单位应当在招标文件中明确要求施工单位使用已进行信息登记且符合排放标准的非道路移动机械，并监督实施。
条件下的两项义务
-/
def check_272ee52d9bcb_7 : Branch := ⟨.dd, "涉及使用非道路移动机械的", "建设单位", "在招标文件中明确要求施工单位使用已进行信息登记且符合排放标准的非道路移动机械", "监督实施"⟩
theorem rule_272ee52d9bcb_7 (e) :
    evaluate check_272ee52d9bcb_7 e = .opposed ↔ Violated check_272ee52d9bcb_7 e :=
  conflict_iff _ _
example : tests check_272ee52d9bcb_7 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c20faa54356
原文节选
第二十四条（节选）　预算经本级人民代表大会批准后，县级以上人民政府财政部门应当分别在二十日内向本级各部门批复预算、在三十日和六十日内正式下达对下级人民政府的一般性转移支付和专项转移支付，并将批复的部门预算和批复下级人民政府的转移支付预算抄送本级人民代表大会财政经济委员会、常务委员会预算工作委员会。
条件下的两项义务
-/
def check_3bed69c150c6_24 : Branch := ⟨.dd, "预算经本级人民代表大会批准后", "县级以上人民政府财政部门", "分别在二十日内向本级各部门批复预算、在三十日和六十日内正式下达对下级人民政府的一般性转移支付和专项转移支付", "将批复的部门预算和批复下级人民政府的转移支付预算抄送本级人民代表大会财政经济委员会、常务委员会预算工作委员会"⟩
theorem rule_3bed69c150c6_24 (e) :
    evaluate check_3bed69c150c6_24 e = .opposed ↔ Violated check_3bed69c150c6_24 e :=
  conflict_iff _ _
example : tests check_3bed69c150c6_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省食品小作坊小餐饮小食杂店小摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0f63d03aec
原文节选
第十六条（节选）　房屋出租人明知承租人利用出租房屋进行非法食品生产经营活动的，应当向市场监督管理部门或者其派出机构报告。
分句条件义务
-/
def check_b335a1bc4d0c_16 : Branch := ⟨.d, "房屋出租人明知承租人利用出租房屋进行非法食品生产经营活动的", "", "向市场监督管理部门或者其派出机构报告", ""⟩
theorem rule_b335a1bc4d0c_16 (e) :
    evaluate check_b335a1bc4d0c_16 e = .opposed ↔ Violated check_b335a1bc4d0c_16 e :=
  conflict_iff _ _
example : tests check_b335a1bc4d0c_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省食盐加碘消除碘缺乏危害管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d7bbfb0a93
原文节选
第十三条（节选）　交通运输部门应当将碘盐列为重要运输物资，必须按与盐业主管机构签订的运输合同按时运达。
两项明确义务
-/
def check_b01f28c022a5_13 : Branch := ⟨.dd, "", "交通运输部门", "将碘盐列为重要运输物资", "按与盐业主管机构签订的运输合同按时运达"⟩
theorem rule_b01f28c022a5_13 (e) :
    evaluate check_b01f28c022a5_13 e = .opposed ↔ Violated check_b01f28c022a5_13 e :=
  conflict_iff _ _
example : tests check_b01f28c022a5_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《江西省食盐加碘消除碘缺乏危害管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d7bbfb0a93
原文节选
第二十二条（节选）　碘盐执法人员在执行公务时，必须两人以上，并应当出示合法、有效的行政执法证件。
条件下的两项义务
-/
def check_b01f28c022a5_22 : Branch := ⟨.dd, "碘盐执法人员在执行公务时", "", "两人以上", "出示合法、有效的行政执法证件"⟩
theorem rule_b01f28c022a5_22 (e) :
    evaluate check_b01f28c022a5_22 e = .opposed ↔ Violated check_b01f28c022a5_22 e :=
  conflict_iff _ _
example : tests check_b01f28c022a5_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省龙虎山和龟峰风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a0d01b08c2
原文节选
第九条（节选）　有关部门、公众和专家对龙虎山和龟峰风景名胜区详细规划草案提出重大异议的，省人民政府林业主管部门应当通过召开论证会、听证会等方式进行论证。
分句条件义务
-/
def check_f49e4e0b1b01_9 : Branch := ⟨.d, "有关部门、公众和专家对龙虎山和龟峰风景名胜区详细规划草案提出重大异议的", "省人民政府林业主管部门", "通过召开论证会、听证会等方式进行论证", ""⟩
theorem rule_f49e4e0b1b01_9 (e) :
    evaluate check_f49e4e0b1b01_9 e = .opposed ↔ Violated check_f49e4e0b1b01_9 e :=
  conflict_iff _ _
example : tests check_f49e4e0b1b01_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江西省龙虎山和龟峰风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a0d01b08c2
原文节选
第十七条（节选）　已经建设的，应当按照龙虎山和龟峰风景名胜区规划逐步迁出。
分句条件义务
-/
def check_f49e4e0b1b01_17 : Branch := ⟨.d, "已经建设的", "", "按照龙虎山和龟峰风景名胜区规划逐步迁出", ""⟩
theorem rule_f49e4e0b1b01_17 (e) :
    evaluate check_f49e4e0b1b01_17 e = .opposed ↔ Violated check_f49e4e0b1b01_17 e :=
  conflict_iff _ _
example : tests check_f49e4e0b1b01_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鄱阳湖生态经济区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d9ba080aa8
原文节选
第二十二条（节选）　省人民政府水行政主管部门在制定鄱阳湖采砂规划时，应当会同省交通运输、林业、农业农村、自然资源、生态环境等部门确定可采区、可采期、禁采区和禁采期，并予以公告。
条件下的两项义务
-/
def check_ec50cc93b5b7_22 : Branch := ⟨.dd, "省人民政府水行政主管部门在制定鄱阳湖采砂规划时", "", "会同省交通运输、林业、农业农村、自然资源、生态环境等部门确定可采区、可采期、禁采区和禁采期", "予以公告"⟩
theorem rule_ec50cc93b5b7_22 (e) :
    evaluate check_ec50cc93b5b7_22 e = .opposed ↔ Violated check_ec50cc93b5b7_22 e :=
  conflict_iff _ _
example : tests check_ec50cc93b5b7_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鄱阳湖生态经济区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d9ba080aa8
原文节选
第四十一条（节选）　在线监测装置或者视频监控系统出现故障的，重点排污单位和在线自动监控运营单位应当立即向生态环境主管部门报告，并及时修复。
条件下的两项义务
-/
def check_ec50cc93b5b7_41 : Branch := ⟨.dd, "在线监测装置或者视频监控系统出现故障的", "重点排污单位和在线自动监控运营单位", "立即向生态环境主管部门报告", "及时修复"⟩
theorem rule_ec50cc93b5b7_41 (e) :
    evaluate check_ec50cc93b5b7_41 e = .opposed ↔ Violated check_ec50cc93b5b7_41 e :=
  conflict_iff _ _
example : tests check_ec50cc93b5b7_41 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement

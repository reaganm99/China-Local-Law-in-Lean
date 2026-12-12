import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《南京市中小学幼儿园用地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0009efe6781
原文节选
第九条（节选）　规划行政主管部门编制城市新区开发或者旧区改造规划时，应当预留中小学、幼儿园用地。
阶段义务
-/
def check_2b08650ee011_9 : Clause := .duty "规划行政主管部门编制城市新区开发或者旧区改造规划时" "" "预留中小学、幼儿园用地"
theorem rule_2b08650ee011_9 (f : Key → Fact) :
    evaluate check_2b08650ee011_9 f = .opposed ↔ Opposed check_2b08650ee011_9 f :=
  opposed_iff _ _
example : probes check_2b08650ee011_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市中山陵园风景区保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c32870aff
原文节选
第二十一条（节选）　施工结束后，应当及时恢复原状。
阶段义务
-/
def check_df2e58e35d50_21 : Clause := .duty "施工结束后" "" "及时恢复原状"
theorem rule_df2e58e35d50_21 (f : Key → Fact) :
    evaluate check_df2e58e35d50_21 f = .opposed ↔ Opposed check_df2e58e35d50_21 f :=
  opposed_iff _ _
example : probes check_df2e58e35d50_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市人民代表大会关于审查批准和监督国民经济和社会发展计划及财政预算、决算的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daacda1991
原文节选
第八条（节选）　财经委员会审查结束后，应当向常务委员会主任会议（以下简称主任会议）提出对计划草案和预算草案的初步审查报告草案。
阶段义务
-/
def check_553514854e2c_8 : Clause := .duty "财经委员会审查结束后" "" "向常务委员会主任会议（以下简称主任会议）提出对计划草案和预算草案的初步审查报告草案"
theorem rule_553514854e2c_8 (f : Key → Fact) :
    evaluate check_553514854e2c_8 f = .opposed ↔ Opposed check_553514854e2c_8 f :=
  opposed_iff _ _
example : probes check_553514854e2c_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6ec91c210c65
原文节选
第十三条（节选）　市人大常委会关于重大事项的决议、决定通过后，应当向社会公布。
阶段义务
-/
def check_e6828a162da1_13 : Clause := .duty "市人大常委会关于重大事项的决议、决定通过后" "" "向社会公布"
theorem rule_e6828a162da1_13 (f : Key → Fact) :
    evaluate check_e6828a162da1_13 f = .opposed ↔ Opposed check_e6828a162da1_13 f :=
  opposed_iff _ _
example : probes check_e6828a162da1_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文节选
第十九条（节选）　各代表团审议有关报告时，有关国家机关应当派负责人或者负责人员到会听取意见、回答询问。
阶段义务
-/
def check_7790d977aa8b_19 : Clause := .duty "各代表团审议有关报告时" "有关国家机关" "派负责人或者负责人员到会听取意见、回答询问"
theorem rule_7790d977aa8b_19 (f : Key → Fact) :
    evaluate check_7790d977aa8b_19 f = .opposed ↔ Opposed check_7790d977aa8b_19 f :=
  opposed_iff _ _
example : probes check_7790d977aa8b_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f613c3d365380
原文节选
第四十九条（节选）　常务委员会决定接受辞职后，应当报市人民代表大会下次会议备案。
阶段义务
-/
def check_7790d977aa8b_49 : Clause := .duty "常务委员会决定接受辞职后" "" "报市人民代表大会下次会议备案"
theorem rule_7790d977aa8b_49 (f : Key → Fact) :
    evaluate check_7790d977aa8b_49 f = .opposed ↔ Opposed check_7790d977aa8b_49 f :=
  opposed_iff _ _
example : probes check_7790d977aa8b_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d5ba4fb6f37
原文节选
第三十条（节选）　物业管理区域调整后，应当重新办理物业管理区域备案手续。
阶段义务
-/
def check_0d36b2fd5de1_30 : Clause := .duty "物业管理区域调整后" "" "重新办理物业管理区域备案手续"
theorem rule_0d36b2fd5de1_30 (f : Key → Fact) :
    evaluate check_0d36b2fd5de1_30 f = .opposed ↔ Opposed check_0d36b2fd5de1_30 f :=
  opposed_iff _ _
example : probes check_0d36b2fd5de1_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dac31419a5
原文节选
第四十三条（节选）　管理中心申请人民法院强制执行时，应当提供申请书和限期缴存通知书。
阶段义务
-/
def check_3bb4f3e4859a_43 : Clause := .duty "管理中心申请人民法院强制执行时" "" "提供申请书和限期缴存通知书"
theorem rule_3bb4f3e4859a_43 (f : Key → Fact) :
    evaluate check_3bb4f3e4859a_43 f = .opposed ↔ Opposed check_3bb4f3e4859a_43 f :=
  opposed_iff _ _
example : probes check_3bb4f3e4859a_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588060bbd50cd
原文节选
第四十三条（节选）　采取供水管制措施时，应当优先保障居民基本生活用水。
阶段义务
-/
def check_489c86034bc0_43 : Clause := .duty "采取供水管制措施时" "" "优先保障居民基本生活用水"
theorem rule_489c86034bc0_43 (f : Key → Fact) :
    evaluate check_489c86034bc0_43 f = .opposed ↔ Opposed check_489c86034bc0_43 f :=
  opposed_iff _ _
example : probes check_489c86034bc0_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市促进技术转移条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d75f443db
原文节选
第三十条（节选）　兼职期间，高等院校、科研机构应当保留其人事或者劳动关系。
阶段义务
-/
def check_69fd8b4c0f87_30 : Clause := .duty "兼职期间" "高等院校、科研机构" "保留其人事或者劳动关系"
theorem rule_69fd8b4c0f87_30 (f : Key → Fact) :
    evaluate check_69fd8b4c0f87_30 f = .opposed ↔ Opposed check_69fd8b4c0f87_30 f :=
  opposed_iff _ _
example : probes check_69fd8b4c0f87_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市关于禁止燃放烟花爆竹的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e99cfd2904
原文节选
第九条（节选）　上述活动举办前，作出同意决定的市、区人民政府应当向社会通告活动的主要信息。
阶段义务
-/
def check_25494bda036b_9 : Clause := .duty "上述活动举办前" "作出同意决定的市、区人民政府" "向社会通告活动的主要信息"
theorem rule_25494bda036b_9 (f : Key → Fact) :
    evaluate check_25494bda036b_9 f = .opposed ↔ Opposed check_25494bda036b_9 f :=
  opposed_iff _ _
example : probes check_25494bda036b_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第十四条（节选）　立法规划、立法计划通过前，应当征求省人民代表大会常务委员会的意见。
阶段义务
-/
def check_6e31a4b6b7a9_14 : Clause := .duty "立法规划、立法计划通过前" "" "征求省人民代表大会常务委员会的意见"
theorem rule_6e31a4b6b7a9_14 (f : Key → Fact) :
    evaluate check_6e31a4b6b7a9_14 f = .opposed ↔ Opposed check_6e31a4b6b7a9_14 f :=
  opposed_iff _ _
example : probes check_6e31a4b6b7a9_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第四十一条（节选）　常务委员会会议审议地方性法规案时，应当邀请有关的市人民代表大会代表列席会议。
阶段义务
-/
def check_6e31a4b6b7a9_41 : Clause := .duty "常务委员会会议审议地方性法规案时" "" "邀请有关的市人民代表大会代表列席会议"
theorem rule_6e31a4b6b7a9_41 (f : Key → Fact) :
    evaluate check_6e31a4b6b7a9_41 f = .opposed ↔ Opposed check_6e31a4b6b7a9_41 f :=
  opposed_iff _ _
example : probes check_6e31a4b6b7a9_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第六十一条（节选）　地方性法规经批准后，法制工作委员会应当按照规定做好地方性法规备案的有关工作。
阶段义务
-/
def check_6e31a4b6b7a9_61 : Clause := .duty "地方性法规经批准后" "法制工作委员会" "按照规定做好地方性法规备案的有关工作"
theorem rule_6e31a4b6b7a9_61 (f : Key → Fact) :
    evaluate check_6e31a4b6b7a9_61 f = .opposed ↔ Opposed check_6e31a4b6b7a9_61 f :=
  opposed_iff _ _
example : probes check_6e31a4b6b7a9_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第六十四条（节选）　法制工作委员会进行研究时，应当征求有关专门委员会、常务委员会有关工作机构、市人民政府法制机构、有关部门等方面的意见。
阶段义务
-/
def check_6e31a4b6b7a9_64 : Clause := .duty "法制工作委员会进行研究时" "" "征求有关专门委员会、常务委员会有关工作机构、市人民政府法制机构、有关部门等方面的意见"
theorem rule_6e31a4b6b7a9_64 (f : Key → Fact) :
    evaluate check_6e31a4b6b7a9_64 f = .opposed ↔ Opposed check_6e31a4b6b7a9_64 f :=
  opposed_iff _ _
example : probes check_6e31a4b6b7a9_64 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市动物重大疫病免疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83b512775
原文节选
第二十七条（节选）　动物饲养者或者货主在收购、销售、运输动物时，应当向动物卫生监督机构申报检疫。
阶段义务
-/
def check_7d869faea8dd_27 : Clause := .duty "动物饲养者或者货主在收购、销售、运输动物时" "" "向动物卫生监督机构申报检疫"
theorem rule_7d869faea8dd_27 (f : Key → Fact) :
    evaluate check_7d869faea8dd_27 f = .opposed ↔ Opposed check_7d869faea8dd_27 f :=
  opposed_iff _ _
example : probes check_7d869faea8dd_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167dee724014013
原文节选
第六条（节选）　市、区人民政府在制定涉侨规定时，应当广泛听取华侨人士的意见。
阶段义务
-/
def check_1e1b99f27bb0_6 : Clause := .duty "市、区人民政府在制定涉侨规定时" "" "广泛听取华侨人士的意见"
theorem rule_1e1b99f27bb0_6 (f : Key → Fact) :
    evaluate check_1e1b99f27bb0_6 f = .opposed ↔ Opposed check_1e1b99f27bb0_6 f :=
  opposed_iff _ _
example : probes check_1e1b99f27bb0_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市南朝陵墓石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b72195d92540f
原文节选
第十七条（节选）　公安、规划和自然资源、交通运输、文化和旅游等主管部门制作辖区地图与路标指引、设置旅游交通标志和设施标牌、开发公众服务平台时，应当依法体现南朝陵墓石刻相关内容。
阶段义务
-/
def check_d871679cdd1c_17 : Clause := .duty "公安、规划和自然资源、交通运输、文化和旅游等主管部门制作辖区地图与路标指引、设置旅游交通标志和设施标牌、开发公众服务平台时" "" "依法体现南朝陵墓石刻相关内容"
theorem rule_d871679cdd1c_17 (f : Key → Fact) :
    evaluate check_d871679cdd1c_17 f = .opposed ↔ Opposed check_d871679cdd1c_17 f :=
  opposed_iff _ _
example : probes check_d871679cdd1c_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文节选
第十七条（节选）　国土空间规划经法定程序批准后，任何组织或者个人不得擅自修改。
阶段禁止
-/
def check_569a40208a01_17 : Clause := .ban "国土空间规划经法定程序批准后" "任何组织或者个人" "擅自修改"
theorem rule_569a40208a01_17 (f : Key → Fact) :
    evaluate check_569a40208a01_17 f = .opposed ↔ Opposed check_569a40208a01_17 f :=
  opposed_iff _ _
example : probes check_569a40208a01_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文节选
第四十五条（节选）　建设工程竣工后，建设单位或者个人应当按照规定向规划许可部门申请规划核实。
阶段义务
-/
def check_569a40208a01_45 : Clause := .duty "建设工程竣工后" "建设单位或者个人" "按照规定向规划许可部门申请规划核实"
theorem rule_569a40208a01_45 (f : Key → Fact) :
    evaluate check_569a40208a01_45 f = .opposed ↔ Opposed check_569a40208a01_45 f :=
  opposed_iff _ _
example : probes check_569a40208a01_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市国家公祭保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8f63fb42c7
原文节选
第十六条（节选）　举行国家公祭仪式时，南京大屠杀遇难同胞丛葬地所在地的区人民政府应当在丛葬地同步举行悼念活动。
阶段义务
-/
def check_b818cb4a569f_16 : Clause := .duty "举行国家公祭仪式时" "南京大屠杀遇难同胞丛葬地所在地的区人民政府" "在丛葬地同步举行悼念活动"
theorem rule_b818cb4a569f_16 (f : Key → Fact) :
    evaluate check_b818cb4a569f_16 f = .opposed ↔ Opposed check_b818cb4a569f_16 f :=
  opposed_iff _ _
example : probes check_b818cb4a569f_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市地下文物保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8725834289
原文节选
第二十一条（节选）　考古发掘单位进场后至考古调查、勘探、发掘工作结束前，建设单位应当配合考古发掘单位做好安全防护措施。
阶段义务
-/
def check_e5fb432bb24b_21 : Clause := .duty "考古发掘单位进场后至考古调查、勘探、发掘工作结束前" "建设单位" "配合考古发掘单位做好安全防护措施"
theorem rule_e5fb432bb24b_21 (f : Key → Fact) :
    evaluate check_e5fb432bb24b_21 f = .opposed ↔ Opposed check_e5fb432bb24b_21 f :=
  opposed_iff _ _
example : probes check_e5fb432bb24b_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128739641318a
原文节选
第八条（节选）　未经批准，不得擅自命名和更名。
批准或同意等前提
-/
def check_607306b04582_8 : Clause := .ban "未经批准" "" "擅自命名和更名"
theorem rule_607306b04582_8 (f : Key → Fact) :
    evaluate check_607306b04582_8 f = .opposed ↔ Opposed check_607306b04582_8 f :=
  opposed_iff _ _
example : probes check_607306b04582_8 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128739641318a
原文节选
第十五条（节选）　国土资源部门收回土地使用权后，应当及时通知市、县地名主管部门公示注销该地名。
阶段义务
-/
def check_607306b04582_15 : Clause := .duty "国土资源部门收回土地使用权后" "" "及时通知市、县地名主管部门公示注销该地名"
theorem rule_607306b04582_15 (f : Key → Fact) :
    evaluate check_607306b04582_15 f = .opposed ↔ Opposed check_607306b04582_15 f :=
  opposed_iff _ _
example : probes check_607306b04582_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第三十三条（节选）　物业出现危及安全、影响观瞻或者影响他人正常使用情况时，业主、物业使用人或者物业服务企业应当及时维修、养护或者采取防范措施。
阶段义务
-/
def check_d8a6dd6de064_33 : Clause := .duty "物业出现危及安全、影响观瞻或者影响他人正常使用情况时" "业主、物业使用人或者物业服务企业" "及时维修、养护或者采取防范措施"
theorem rule_d8a6dd6de064_33 (f : Key → Fact) :
    evaluate check_d8a6dd6de064_33 f = .opposed ↔ Opposed check_d8a6dd6de064_33 f :=
  opposed_iff _ _
example : probes check_d8a6dd6de064_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第三十四条（节选）　工程开工前，应当就有关事项与物业服务企业签订住宅装饰装修服务协议。
阶段义务
-/
def check_d8a6dd6de064_34 : Clause := .duty "工程开工前" "" "就有关事项与物业服务企业签订住宅装饰装修服务协议"
theorem rule_d8a6dd6de064_34 (f : Key → Fact) :
    evaluate check_d8a6dd6de064_34 f = .opposed ↔ Opposed check_d8a6dd6de064_34 f :=
  opposed_iff _ _
example : probes check_d8a6dd6de064_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第五十五条（节选）　城市绿线划定后，任何单位和个人不得擅自调整。
阶段禁止
-/
def check_d8a6dd6de064_55 : Clause := .ban "城市绿线划定后" "任何单位和个人" "擅自调整"
theorem rule_d8a6dd6de064_55 (f : Key → Fact) :
    evaluate check_d8a6dd6de064_55 f = .opposed ↔ Opposed check_d8a6dd6de064_55 f :=
  opposed_iff _ _
example : probes check_d8a6dd6de064_55 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e
原文节选
第十三条（节选）　规划行政主管部门核发规划许可证前，应当征求绿化行政主管部门对建设工程项目附属绿化工程设计方案的审查意见。
阶段义务
-/
def check_6b6011b9f5ed_13 : Clause := .duty "规划行政主管部门核发规划许可证前" "" "征求绿化行政主管部门对建设工程项目附属绿化工程设计方案的审查意见"
theorem rule_6b6011b9f5ed_13 (f : Key → Fact) :
    evaluate check_6b6011b9f5ed_13 f = .opposed ↔ Opposed check_6b6011b9f5ed_13 f :=
  opposed_iff _ _
example : probes check_6b6011b9f5ed_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e
原文节选
第十八条（节选）　居住区住宅建设工程项目附属绿化工程竣工后，建设单位应当在居住区的显著位置永久公示绿地平面图。
阶段义务
-/
def check_6b6011b9f5ed_18 : Clause := .duty "居住区住宅建设工程项目附属绿化工程竣工后" "建设单位" "在居住区的显著位置永久公示绿地平面图"
theorem rule_6b6011b9f5ed_18 (f : Key → Fact) :
    evaluate check_6b6011b9f5ed_18 f = .opposed ↔ Opposed check_6b6011b9f5ed_18 f :=
  opposed_iff _ _
example : probes check_6b6011b9f5ed_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6
原文节选
第十四条（节选）　市、区人民政府每年向本级人民代表大会或者其常务委员会报告生态环境状况和生态环境保护目标完成情况时，应当报告大气环境质量限期达标规划执行情况并向社会公开。
阶段义务
-/
def check_7be9f2a3a457_14 : Clause := .duty "市、区人民政府每年向本级人民代表大会或者其常务委员会报告生态环境状况和生态环境保护目标完成情况时" "" "报告大气环境质量限期达标规划执行情况并向社会公开"
theorem rule_7be9f2a3a457_14 (f : Key → Fact) :
    evaluate check_7be9f2a3a457_14 f = .opposed ↔ Opposed check_7be9f2a3a457_14 f :=
  opposed_iff _ _
example : probes check_7be9f2a3a457_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b8ae058f
原文节选
第十条（节选）　区公安机关收到举荐、申报材料后，应当及时进行审查。
阶段义务
-/
def check_7f7dfbdd987e_10 : Clause := .duty "区公安机关收到举荐、申报材料后" "" "及时进行审查"
theorem rule_7f7dfbdd987e_10 (f : Key → Fact) :
    evaluate check_7f7dfbdd987e_10 f = .opposed ↔ Opposed check_7f7dfbdd987e_10 f :=
  opposed_iff _ _
example : probes check_7f7dfbdd987e_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018929165ced45c4
原文节选
第五十二条（节选）　遇到险情时，现场有关人员应当立即向本单位负责人报告。
阶段义务
-/
def check_6ccc1caf355f_52 : Clause := .duty "遇到险情时" "现场有关人员" "立即向本单位负责人报告"
theorem rule_6ccc1caf355f_52 (f : Key → Fact) :
    evaluate check_6ccc1caf355f_52 f = .opposed ↔ Opposed check_6ccc1caf355f_52 f :=
  opposed_iff _ _
example : probes check_6ccc1caf355f_52 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf32f80f15
原文节选
第二十条（节选）　注册志愿者或者经志愿者组织安排的志愿者在从事志愿服务活动时，应当佩戴志愿服务标志。
阶段义务
-/
def check_da3237635d9a_20 : Clause := .duty "注册志愿者或者经志愿者组织安排的志愿者在从事志愿服务活动时" "" "佩戴志愿服务标志"
theorem rule_da3237635d9a_20 (f : Key → Fact) :
    evaluate check_da3237635d9a_20 f = .opposed ↔ Opposed check_da3237635d9a_20 f :=
  opposed_iff _ _
example : probes check_da3237635d9a_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市授予荣誉市民称号条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb706c37c2c24
原文节选
第七条（节选）　市人民政府审核通过荣誉市民人选建议名单后，应当向市人民代表大会常务委员会提出授予荣誉市民称号的议案。
阶段义务
-/
def check_09e123a1c40b_7 : Clause := .duty "市人民政府审核通过荣誉市民人选建议名单后" "" "向市人民代表大会常务委员会提出授予荣誉市民称号的议案"
theorem rule_09e123a1c40b_7 (f : Key → Fact) :
    evaluate check_09e123a1c40b_7 f = .opposed ↔ Opposed check_09e123a1c40b_7 f :=
  opposed_iff _ _
example : probes check_09e123a1c40b_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市排水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f01618cc9bd0a029e
原文节选
第三十条（节选）　排水行政主管部门、环境保护行政主管部门接到报告后，应当及时核查处理。
阶段义务
-/
def check_6c0d80ebec7c_30 : Clause := .duty "排水行政主管部门、环境保护行政主管部门接到报告后" "" "及时核查处理"
theorem rule_6c0d80ebec7c_30 (f : Key → Fact) :
    evaluate check_6c0d80ebec7c_30 f = .opposed ↔ Opposed check_6c0d80ebec7c_30 f :=
  opposed_iff _ _
example : probes check_6c0d80ebec7c_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bb718ffca2d22
原文节选
第二十九条（节选）　综合督导或者专项督导结束后，教育督导机构应当向本级人民政府、江北新区管理机构提交教育督导报告。
阶段义务
-/
def check_b2eec7f81bf0_29 : Clause := .duty "综合督导或者专项督导结束后" "教育督导机构" "向本级人民政府、江北新区管理机构提交教育督导报告"
theorem rule_b2eec7f81bf0_29 (f : Key → Fact) :
    evaluate check_b2eec7f81bf0_29 f = .opposed ↔ Opposed check_b2eec7f81bf0_29 f :=
  opposed_iff _ _
example : probes check_b2eec7f81bf0_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174a0b5719b002c
原文节选
第三十六条（节选）　志愿服务组织和志愿者开展志愿服务活动时，有关单位应当给予支持并提供便利和保障。
阶段义务
-/
def check_df0d94c62513_36 : Clause := .duty "志愿服务组织和志愿者开展志愿服务活动时" "有关单位" "给予支持并提供便利和保障"
theorem rule_df0d94c62513_36 (f : Key → Fact) :
    evaluate check_df0d94c62513_36 f = .opposed ↔ Opposed check_df0d94c62513_36 f :=
  opposed_iff _ _
example : probes check_df0d94c62513_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174a0b5719b002c
原文节选
第四十三条（节选）　文明行为引导员对不文明行为人进行劝阻、制止时，应当文明用语、举止规范。
阶段义务
-/
def check_df0d94c62513_43 : Clause := .duty "文明行为引导员对不文明行为人进行劝阻、制止时" "" "文明用语、举止规范"
theorem rule_df0d94c62513_43 (f : Key → Fact) :
    evaluate check_df0d94c62513_43 f = .opposed ↔ Opposed check_df0d94c62513_43 f :=
  opposed_iff _ _
example : probes check_df0d94c62513_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871c7852fd6
原文节选
第十条（节选）　旅游饭店在未经评定获得星级之前，不得使用星级饭店标志或者以星级饭店称谓从事经营和宣传招徕活动。
阶段禁止
-/
def check_8467310cf4b0_10 : Clause := .ban "旅游饭店在未经评定获得星级之前" "" "使用星级饭店标志或者以星级饭店称谓从事经营和宣传招徕活动"
theorem rule_8467310cf4b0_10 (f : Key → Fact) :
    evaluate check_8467310cf4b0_10 f = .opposed ↔ Opposed check_8467310cf4b0_10 f :=
  opposed_iff _ _
example : probes check_8467310cf4b0_10 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871c7852fd6
原文节选
第十八条（节选）　旅行社在理赔案件发生后，应当将理赔情况报旅游管理部门备案。
阶段义务
-/
def check_8467310cf4b0_18 : Clause := .duty "旅行社在理赔案件发生后" "" "将理赔情况报旅游管理部门备案"
theorem rule_8467310cf4b0_18 (f : Key → Fact) :
    evaluate check_8467310cf4b0_18 f = .opposed ↔ Opposed check_8467310cf4b0_18 f :=
  opposed_iff _ _
example : probes check_8467310cf4b0_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b3f286e38
原文节选
第十五条（节选）　发展和改革、城乡建设、交通运输、农业、文化广电新闻出版、体育等行政主管部门在扶持产业发展和安排资金时，应当对与旅游融合的项目给予支持。
阶段义务
-/
def check_f4392cc579cb_15 : Clause := .duty "发展和改革、城乡建设、交通运输、农业、文化广电新闻出版、体育等行政主管部门在扶持产业发展和安排资金时" "" "对与旅游融合的项目给予支持"
theorem rule_f4392cc579cb_15 (f : Key → Fact) :
    evaluate check_f4392cc579cb_15 f = .opposed ↔ Opposed check_f4392cc579cb_15 f :=
  opposed_iff _ _
example : probes check_f4392cc579cb_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b3f286e38
原文节选
第四十五条（节选）　在给水管网建设、农村环境整治的过程中，应当在乡村旅游度假相对集中的区域同步配置消火栓等设施。
阶段义务
-/
def check_f4392cc579cb_45 : Clause := .duty "在给水管网建设、农村环境整治的过程中" "" "在乡村旅游度假相对集中的区域同步配置消火栓等设施"
theorem rule_f4392cc579cb_45 (f : Key → Fact) :
    evaluate check_f4392cc579cb_45 f = .opposed ↔ Opposed check_f4392cc579cb_45 f :=
  opposed_iff _ _
example : probes check_f4392cc579cb_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
原文节选
第十五条（节选）　在学生上学和放学时，应当在交通拥堵路段安排专人负责疏导交通。
阶段义务
-/
def check_5e2eff7eb2ce_15 : Clause := .duty "在学生上学和放学时" "" "在交通拥堵路段安排专人负责疏导交通"
theorem rule_5e2eff7eb2ce_15 (f : Key → Fact) :
    evaluate check_5e2eff7eb2ce_15 f = .opposed ↔ Opposed check_5e2eff7eb2ce_15 f :=
  opposed_iff _ _
example : probes check_5e2eff7eb2ce_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb6a4c0bc0
原文节选
第十七条（节选）　在传染性疾病爆发流行时，卫生计生行政主管部门应当对未成年人采取优先预防和保护措施。
阶段义务
-/
def check_5e2eff7eb2ce_17 : Clause := .duty "在传染性疾病爆发流行时" "卫生计生行政主管部门" "对未成年人采取优先预防和保护措施"
theorem rule_5e2eff7eb2ce_17 (f : Key → Fact) :
    evaluate check_5e2eff7eb2ce_17 f = .opposed ↔ Opposed check_5e2eff7eb2ce_17 f :=
  opposed_iff _ _
example : probes check_5e2eff7eb2ce_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e98cef28f4
原文节选
第十九条（节选）　法人、其他组织向地方国家档案馆移交档案时，应当一并移交相关的电子文件。
阶段义务
-/
def check_9e9aaedc9ae2_19 : Clause := .duty "法人、其他组织向地方国家档案馆移交档案时" "" "一并移交相关的电子文件"
theorem rule_9e9aaedc9ae2_19 (f : Key → Fact) :
    evaluate check_9e9aaedc9ae2_19 f = .opposed ↔ Opposed check_9e9aaedc9ae2_19 f :=
  opposed_iff _ _
example : probes check_9e9aaedc9ae2_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市水库保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c5fbc815134
原文节选
第二十六条（节选）　水库管理单位利用水库从事水产养殖前，应当征求水库主管单位意见。
阶段义务
-/
def check_92795730f937_26 : Clause := .duty "水库管理单位利用水库从事水产养殖前" "" "征求水库主管单位意见"
theorem rule_92795730f937_26 (f : Key → Fact) :
    evaluate check_92795730f937_26 f = .opposed ↔ Opposed check_92795730f937_26 f :=
  opposed_iff _ _
example : probes check_92795730f937_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市水库保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c5fbc815134
原文节选
第二十七条（节选）　有关部门在审批、核准时，应当征求水行政主管部门意见。
阶段义务
-/
def check_92795730f937_27 : Clause := .duty "有关部门在审批、核准时" "" "征求水行政主管部门意见"
theorem rule_92795730f937_27 (f : Key → Fact) :
    evaluate check_92795730f937_27 f = .opposed ↔ Opposed check_92795730f937_27 f :=
  opposed_iff _ _
example : probes check_92795730f937_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0803ac8bc6ec2
原文节选
第十七条（节选）　政府投资建设的城镇污水集中处理设施和污水管网竣工验收后，应当及时向城镇污水集中处理主管部门移交。
阶段义务
-/
def check_ef787242ea2c_17 : Clause := .duty "政府投资建设的城镇污水集中处理设施和污水管网竣工验收后" "" "及时向城镇污水集中处理主管部门移交"
theorem rule_ef787242ea2c_17 (f : Key → Fact) :
    evaluate check_ef787242ea2c_17 f = .opposed ↔ Opposed check_ef787242ea2c_17 f :=
  opposed_iff _ _
example : probes check_ef787242ea2c_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a2df870238f
原文节选
第二十二条（节选）　本市在制定涉及流动人口重大利益的地方性法规、规章、规范性文件时，应当征求流动人口意见。
阶段义务
-/
def check_7554387f4172_22 : Clause := .duty "本市在制定涉及流动人口重大利益的地方性法规、规章、规范性文件时" "" "征求流动人口意见"
theorem rule_7554387f4172_22 (f : Key → Fact) :
    evaluate check_7554387f4172_22 f = .opposed ↔ Opposed check_7554387f4172_22 f :=
  opposed_iff _ _
example : probes check_7554387f4172_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第二十五条（节选）　国家综合性消防救援队、专职消防队、志愿消防队和微型消防站依法开展火灾扑救和应急救援演练时，有关单位和个人应当配合并提供便利。
阶段义务
-/
def check_46663b52e1c9_25 : Clause := .duty "国家综合性消防救援队、专职消防队、志愿消防队和微型消防站依法开展火灾扑救和应急救援演练时" "有关单位和个人" "配合并提供便利"
theorem rule_46663b52e1c9_25 (f : Key → Fact) :
    evaluate check_46663b52e1c9_25 f = .opposed ↔ Opposed check_46663b52e1c9_25 f :=
  opposed_iff _ _
example : probes check_46663b52e1c9_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf29019541042f6d1cdc
原文节选
第五十七条（节选）　国家综合性消防救援队、政府专职消防救援队等消防组织以及社会应急救援队伍参与灭火与应急救援工作时，应当服从统一调度指挥。
阶段义务
-/
def check_46663b52e1c9_57 : Clause := .duty "国家综合性消防救援队、政府专职消防救援队等消防组织以及社会应急救援队伍参与灭火与应急救援工作时" "" "服从统一调度指挥"
theorem rule_46663b52e1c9_57 (f : Key → Fact) :
    evaluate check_46663b52e1c9_57 f = .opposed ↔ Opposed check_46663b52e1c9_57 f :=
  opposed_iff _ _
example : probes check_46663b52e1c9_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc443f7023098
原文节选
第九条（节选）　城市更新项目实施过程中，应当统筹推进配套燃气设施的建设和改造。
阶段义务
-/
def check_13a148e8e314_9 : Clause := .duty "城市更新项目实施过程中" "" "统筹推进配套燃气设施的建设和改造"
theorem rule_13a148e8e314_9 (f : Key → Fact) :
    evaluate check_13a148e8e314_9 f = .opposed ↔ Opposed check_13a148e8e314_9 f :=
  opposed_iff _ _
example : probes check_13a148e8e314_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc443f7023098
原文节选
第十二条（节选）　建设单位在燃气工程项目开工前，应当按照有关规定办理工程施工许可手续。
阶段义务
-/
def check_13a148e8e314_12 : Clause := .duty "建设单位在燃气工程项目开工前" "" "按照有关规定办理工程施工许可手续"
theorem rule_13a148e8e314_12 (f : Key → Fact) :
    evaluate check_13a148e8e314_12 f = .opposed ↔ Opposed check_13a148e8e314_12 f :=
  opposed_iff _ _
example : probes check_13a148e8e314_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f16da78a04d7
原文节选
第二十四条（节选）　单位完成年度献血计划后，市、区人民政府和江北新区管理机构应当按照省有关规定颁发《完成献血计划证》。
阶段义务
-/
def check_64ce80d6b047_24 : Clause := .duty "单位完成年度献血计划后" "市、区人民政府和江北新区管理机构" "按照省有关规定颁发《完成献血计划证》"
theorem rule_64ce80d6b047_24 (f : Key → Fact) :
    evaluate check_64ce80d6b047_24 f = .opposed ↔ Opposed check_64ce80d6b047_24 f :=
  opposed_iff _ _
example : probes check_64ce80d6b047_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市管线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83
原文节选
第十七条（节选）　任务完成后，应当及时拆除。
阶段义务
-/
def check_6713cf1183f8_17 : Clause := .duty "任务完成后" "" "及时拆除"
theorem rule_6713cf1183f8_17 (f : Key → Fact) :
    evaluate check_6713cf1183f8_17 f = .opposed ↔ Opposed check_6713cf1183f8_17 f :=
  opposed_iff _ _
example : probes check_6713cf1183f8_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市管线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83
原文节选
第二十条（节选）　规划行政主管部门组织验线和复验时，应当通知城市管理行政主管部门参加。
阶段义务
-/
def check_6713cf1183f8_20 : Clause := .duty "规划行政主管部门组织验线和复验时" "" "通知城市管理行政主管部门参加"
theorem rule_6713cf1183f8_20 (f : Key → Fact) :
    evaluate check_6713cf1183f8_20 f = .opposed ↔ Opposed check_6713cf1183f8_20 f :=
  opposed_iff _ _
example : probes check_6713cf1183f8_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市管线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83
原文节选
第二十一条（节选）　管线工程开工后，建设单位应当委托具有相应资质的测绘单位对管线进行跟踪测量。
阶段义务
-/
def check_6713cf1183f8_21 : Clause := .duty "管线工程开工后" "建设单位" "委托具有相应资质的测绘单位对管线进行跟踪测量"
theorem rule_6713cf1183f8_21 (f : Key → Fact) :
    evaluate check_6713cf1183f8_21 f = .opposed ↔ Opposed check_6713cf1183f8_21 f :=
  opposed_iff _ _
example : probes check_6713cf1183f8_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第七条（节选）　公安机关交通管理部门对举报、线索调查核实后，应当根据实际作用和效果予以奖励。
阶段义务
-/
def check_e3b6f3942ad4_7 : Clause := .duty "公安机关交通管理部门对举报、线索调查核实后" "" "根据实际作用和效果予以奖励"
theorem rule_e3b6f3942ad4_7 (f : Key → Fact) :
    evaluate check_e3b6f3942ad4_7 f = .opposed ↔ Opposed check_e3b6f3942ad4_7 f :=
  opposed_iff _ _
example : probes check_e3b6f3942ad4_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第十八条（节选）　公共汽车行驶过程中，不得有谩骂、殴打驾驶人或者抢夺方向盘等妨碍行车安全的行为。
阶段禁止
-/
def check_e3b6f3942ad4_18 : Clause := .ban "公共汽车行驶过程中" "" "有谩骂、殴打驾驶人或者抢夺方向盘等妨碍行车安全的行为"
theorem rule_e3b6f3942ad4_18 (f : Key → Fact) :
    evaluate check_e3b6f3942ad4_18 f = .opposed ↔ Opposed check_e3b6f3942ad4_18 f :=
  opposed_iff _ _
example : probes check_e3b6f3942ad4_18 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168ac0a22b60abc
原文节选
第三十条（节选）　道路竣工验收后，应当明确交通设施的管养单位。
阶段义务
-/
def check_e3b6f3942ad4_30 : Clause := .duty "道路竣工验收后" "" "明确交通设施的管养单位"
theorem rule_e3b6f3942ad4_30 (f : Key → Fact) :
    evaluate check_e3b6f3942ad4_30 f = .opposed ↔ Opposed check_e3b6f3942ad4_30 f :=
  opposed_iff _ _
example : probes check_e3b6f3942ad4_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b0560587
原文节选
第十三条（节选）　捐献人登记后，登记机构应当向其颁发捐献登记证书。
阶段义务
-/
def check_54df3155a453_13 : Clause := .duty "捐献人登记后" "登记机构" "向其颁发捐献登记证书"
theorem rule_54df3155a453_13 (f : Key → Fact) :
    evaluate check_54df3155a453_13 f = .opposed ↔ Opposed check_54df3155a453_13 f :=
  opposed_iff _ _
example : probes check_54df3155a453_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b0560587
原文节选
第十八条（节选）　接受单位接到通知后，应当在二十四小时内完成遗体接受工作。
阶段义务
-/
def check_54df3155a453_18 : Clause := .duty "接受单位接到通知后" "" "在二十四小时内完成遗体接受工作"
theorem rule_54df3155a453_18 (f : Key → Fact) :
    evaluate check_54df3155a453_18 f = .opposed ↔ Opposed check_54df3155a453_18 f :=
  opposed_iff _ _
example : probes check_54df3155a453_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4b0560587
原文节选
第二十九条（节选）　器官捐献完成后，医疗机构应当协助捐献人近亲属做好遗体的后续处理。
阶段义务
-/
def check_54df3155a453_29 : Clause := .duty "器官捐献完成后" "医疗机构" "协助捐献人近亲属做好遗体的后续处理"
theorem rule_54df3155a453_29 (f : Key → Fact) :
    evaluate check_54df3155a453_29 f = .opposed ↔ Opposed check_54df3155a453_29 f :=
  opposed_iff _ _
example : probes check_54df3155a453_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b935017b761ea7281b95
原文节选
第十九条（节选）　未经许可，任何单位和个人不得经营快递业务。
批准或同意等前提
-/
def check_263f170233a2_19 : Clause := .ban "未经许可" "任何单位和个人" "经营快递业务"
theorem rule_263f170233a2_19 (f : Key → Fact) :
    evaluate check_263f170233a2_19 f = .opposed ↔ Opposed check_263f170233a2_19 f :=
  opposed_iff _ _
example : probes check_263f170233a2_19 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《南京市长江桥梁隧道条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ecf5d8208ec
原文节选
第十三条（节选）　长江桥梁隧道建设工程开工前，项目法人或者建设单位应当向交通工程质量监督机构办理长江桥梁隧道工程质量监督手续。
阶段义务
-/
def check_0bd80b8b2bd0_13 : Clause := .duty "长江桥梁隧道建设工程开工前" "项目法人或者建设单位" "向交通工程质量监督机构办理长江桥梁隧道工程质量监督手续"
theorem rule_0bd80b8b2bd0_13 (f : Key → Fact) :
    evaluate check_0bd80b8b2bd0_13 f = .opposed ↔ Opposed check_0bd80b8b2bd0_13 f :=
  opposed_iff _ _
example : probes check_0bd80b8b2bd0_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市雨花台烈士陵园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb670e3a6e30
原文节选
第十三条（节选）　风貌协调区内建设项目在规划批准前，规划和自然资源行政主管部门应当征求文化和旅游行政主管部门、陵园管理机构意见。
阶段义务
-/
def check_3cadbf8f573a_13 : Clause := .duty "风貌协调区内建设项目在规划批准前" "规划和自然资源行政主管部门" "征求文化和旅游行政主管部门、陵园管理机构意见"
theorem rule_3cadbf8f573a_13 (f : Key → Fact) :
    evaluate check_3cadbf8f573a_13 f = .opposed ↔ Opposed check_3cadbf8f573a_13 f :=
  opposed_iff _ _
example : probes check_3cadbf8f573a_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3718812a3
原文节选
第十三条（节选）　培训机构对国家工作人员进行培训时，应当将预防职务犯罪教育列入培训内容。
阶段义务
-/
def check_05ec6cf29c2d_13 : Clause := .duty "培训机构对国家工作人员进行培训时" "" "将预防职务犯罪教育列入培训内容"
theorem rule_05ec6cf29c2d_13 (f : Key → Fact) :
    evaluate check_05ec6cf29c2d_13 f = .opposed ↔ Opposed check_05ec6cf29c2d_13 f :=
  opposed_iff _ _
example : probes check_05ec6cf29c2d_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《南京市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3718812a3
原文节选
第十五条（节选）　人民政府及其职能部门作出有关经济、社会等重大事项决策时，应当同时制定预防职务犯罪措施。
阶段义务
-/
def check_05ec6cf29c2d_15 : Clause := .duty "人民政府及其职能部门作出有关经济、社会等重大事项决策时" "" "同时制定预防职务犯罪措施"
theorem rule_05ec6cf29c2d_15 (f : Key → Fact) :
    evaluate check_05ec6cf29c2d_15 f = .opposed ↔ Opposed check_05ec6cf29c2d_15 f :=
  opposed_iff _ _
example : probes check_05ec6cf29c2d_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

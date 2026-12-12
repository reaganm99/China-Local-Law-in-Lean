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

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
原文节选
第十七条（节选）　涉及需要省人民代表大会常务委员会审查批准的立法项目的，应当报省人民代表大会常务委员会法制工作机构。
条件义务
-/
def check_3ff67212623f_17 : Clause := .duty "涉及需要省人民代表大会常务委员会审查批准的立法项目的" "" "报省人民代表大会常务委员会法制工作机构"
theorem rule_3ff67212623f_17 (f : Key → Fact) :
    evaluate check_3ff67212623f_17 f = .opposed ↔ Opposed check_3ff67212623f_17 f :=
  opposed_iff _ _
example : probes check_3ff67212623f_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
原文节选
第二十四条（节选）　不列入会议议程的，应当向提案人说明。
条件义务
-/
def check_3ff67212623f_24 : Clause := .duty "不列入会议议程的" "" "向提案人说明"
theorem rule_3ff67212623f_24 (f : Key → Fact) :
    evaluate check_3ff67212623f_24 f = .opposed ↔ Opposed check_3ff67212623f_24 f :=
  opposed_iff _ _
example : probes check_3ff67212623f_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
原文节选
第三十七条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_3ff67212623f_37 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_3ff67212623f_37 (f : Key → Fact) :
    evaluate check_3ff67212623f_37 f = .opposed ↔ Opposed check_3ff67212623f_37 f :=
  opposed_iff _ _
example : probes check_3ff67212623f_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
原文节选
第四十六条（节选）　对有关的专门委员会的重要审议意见没有采纳的，应当向有关的专门委员会反馈。
条件义务
-/
def check_3ff67212623f_46 : Clause := .duty "对有关的专门委员会的重要审议意见没有采纳的" "" "向有关的专门委员会反馈"
theorem rule_3ff67212623f_46 (f : Key → Fact) :
    evaluate check_3ff67212623f_46 f = .opposed ↔ Opposed check_3ff67212623f_46 f :=
  opposed_iff _ _
example : probes check_3ff67212623f_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《达州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cd4cdd07e79
原文节选
第六十一条（节选）　市人民代表大会及其常务委员会制定的地方性法规明确要求有关机关对专门事项作出配套规定的，有关机关应当自法规施行之日起一年内作出规定。
条件义务
-/
def check_3ff67212623f_61 : Clause := .duty "市人民代表大会及其常务委员会制定的地方性法规明确要求有关机关对专门事项作出配套规定的" "有关机关" "自法规施行之日起一年内作出规定"
theorem rule_3ff67212623f_61 (f : Key → Fact) :
    evaluate check_3ff67212623f_61 f = .opposed ↔ Opposed check_3ff67212623f_61 f :=
  opposed_iff _ _
example : probes check_3ff67212623f_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《达州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca55c8dbb55ce
原文节选
第十八条（节选）　市级人民政府政务服务管理部门应当编制全市统一的政务服务办事指南，并向社会公开。
并列义务
-/
def check_3940ffaaecd4_18 : Clause := .both "市级人民政府政务服务管理部门" "编制全市统一的政务服务办事指南" "向社会公开"
theorem rule_3940ffaaecd4_18 (f : Key → Fact) :
    evaluate check_3940ffaaecd4_18 f = .opposed ↔ Opposed check_3940ffaaecd4_18 f :=
  opposed_iff _ _
example : probes check_3940ffaaecd4_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《达州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406303f82210f
原文节选
第二十七条（节选）　传统村落规划范围内的传统建筑有损毁危险的，应当按照传统村落保护与利用规划及时维护和修缮。
条件义务
-/
def check_d2db3588535e_27 : Clause := .duty "传统村落规划范围内的传统建筑有损毁危险的" "" "按照传统村落保护与利用规划及时维护和修缮"
theorem rule_d2db3588535e_27 (f : Key → Fact) :
    evaluate check_d2db3588535e_27 f = .opposed ↔ Opposed check_d2db3588535e_27 f :=
  opposed_iff _ _
example : probes check_d2db3588535e_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《达州市传统村落保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019406303f82210f
原文节选
第三十二条（节选）　传统村落被开发为旅游景区的，景区经营者应当保障集体经济组织和当地村民的合理收益。
条件义务
-/
def check_d2db3588535e_32 : Clause := .duty "传统村落被开发为旅游景区的" "景区经营者" "保障集体经济组织和当地村民的合理收益"
theorem rule_d2db3588535e_32 (f : Key → Fact) :
    evaluate check_d2db3588535e_32 f = .opposed ↔ Opposed check_d2db3588535e_32 f :=
  opposed_iff _ _
example : probes check_d2db3588535e_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《达州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a268d98172fc7
原文节选
第十三条（节选）　未按照建设规范进行竣工验收或者验收不合格的，不得投入使用。
条件禁止
-/
def check_f239a5ad7142_13 : Clause := .ban "未按照建设规范进行竣工验收或者验收不合格的" "" "投入使用"
theorem rule_f239a5ad7142_13 (f : Key → Fact) :
    evaluate check_f239a5ad7142_13 f = .opposed ↔ Opposed check_f239a5ad7142_13 f :=
  opposed_iff _ _
example : probes check_f239a5ad7142_13 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《达州市城区机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b31b1043097d
原文节选
第十九条（节选）　设置时段性机动车停放区域和机动车临停快走区域的，公安机关交通管理部门应当在现场公示停放时段、停放范围等内容。
条件义务
-/
def check_845971afebf1_19 : Clause := .duty "设置时段性机动车停放区域和机动车临停快走区域的" "公安机关交通管理部门" "在现场公示停放时段、停放范围等内容"
theorem rule_845971afebf1_19 (f : Key → Fact) :
    evaluate check_845971afebf1_19 f = .opposed ↔ Opposed check_845971afebf1_19 f :=
  opposed_iff _ _
example : probes check_845971afebf1_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《达州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dc2e37112
原文节选
第二十一条（节选）　需要暂停或者终止运营的，应当在九十日前报市、县级道路运输管理机构批准。
条件义务
-/
def check_a1349aab887a_21 : Clause := .duty "需要暂停或者终止运营的" "" "在九十日前报市、县级道路运输管理机构批准"
theorem rule_a1349aab887a_21 (f : Key → Fact) :
    evaluate check_a1349aab887a_21 f = .opposed ↔ Opposed check_a1349aab887a_21 f :=
  opposed_iff _ _
example : probes check_a1349aab887a_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《达州市巴遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477a942f367a
原文节选
第七条（节选）　市、县级人民政府应当将巴遗址遗迹保护纳入国民经济和社会发展规划、土地利用总体规划和城乡建设规划，并将巴遗址遗迹保护所需经费列入本级预算。
并列义务
-/
def check_0938bb995836_7 : Clause := .both "市、县级人民政府" "将巴遗址遗迹保护纳入国民经济和社会发展规划、土地利用总体规划和城乡建设规划" "将巴遗址遗迹保护所需经费列入本级预算"
theorem rule_0938bb995836_7 (f : Key → Fact) :
    evaluate check_0938bb995836_7 f = .opposed ↔ Opposed check_0938bb995836_7 f :=
  opposed_iff _ _
example : probes check_0938bb995836_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《达州市巴遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477a942f367a
原文节选
第二十条（节选）　市、县级人民政府文物主管部门应当提供必要的信息和服务，并进行指导。
并列义务
-/
def check_0938bb995836_20 : Clause := .both "市、县级人民政府文物主管部门" "提供必要的信息和服务" "进行指导"
theorem rule_0938bb995836_20 (f : Key → Fact) :
    evaluate check_0938bb995836_20 f = .opposed ↔ Opposed check_0938bb995836_20 f :=
  opposed_iff _ _
example : probes check_0938bb995836_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文节选
第十八条（节选）　设施出现污浊、腐蚀、破损的，设置单位应当及时清洗、修复、拆除或者更换。
条件义务
-/
def check_efa1d446a626_18 : Clause := .duty "设施出现污浊、腐蚀、破损的" "设置单位" "及时清洗、修复、拆除或者更换"
theorem rule_efa1d446a626_18 (f : Key → Fact) :
    evaluate check_efa1d446a626_18 f = .opposed ↔ Opposed check_efa1d446a626_18 f :=
  opposed_iff _ _
example : probes check_efa1d446a626_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文节选
第二十七条（节选）　绿地（带）损坏、行道树缺株、枯死的，应当及时补植、更换。
条件义务
-/
def check_efa1d446a626_27 : Clause := .duty "绿地（带）损坏、行道树缺株、枯死的" "" "及时补植、更换"
theorem rule_efa1d446a626_27 (f : Key → Fact) :
    evaluate check_efa1d446a626_27 f = .opposed ↔ Opposed check_efa1d446a626_27 f :=
  opposed_iff _ _
example : probes check_efa1d446a626_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文节选
第三十一条（节选）　户外广告外型污损、图文残缺、灯光显示不完整等影响市容的，应当及时修复、更换。
条件义务
-/
def check_efa1d446a626_31 : Clause := .duty "户外广告外型污损、图文残缺、灯光显示不完整等影响市容的" "" "及时修复、更换"
theorem rule_efa1d446a626_31 (f : Key → Fact) :
    evaluate check_efa1d446a626_31 f = .opposed ↔ Opposed check_efa1d446a626_31 f :=
  opposed_iff _ _
example : probes check_efa1d446a626_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文节选
第三十六条（节选）　照明设施的图案、文字、灯光显示不全或者污浊、腐蚀以及损坏的，应当及时清洗、修复、更换。
条件义务
-/
def check_efa1d446a626_36 : Clause := .duty "照明设施的图案、文字、灯光显示不全或者污浊、腐蚀以及损坏的" "" "及时清洗、修复、更换"
theorem rule_efa1d446a626_36 (f : Key → Fact) :
    evaluate check_efa1d446a626_36 f = .opposed ↔ Opposed check_efa1d446a626_36 f :=
  opposed_iff _ _
example : probes check_efa1d446a626_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《达州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477ac4f03681
原文节选
第四十三条（节选）　携带犬只出户的，应当按照规定佩戴犬牌并采取系犬绳、戴嘴套等措施。
条件义务
-/
def check_efa1d446a626_43 : Clause := .duty "携带犬只出户的" "" "按照规定佩戴犬牌并采取系犬绳、戴嘴套等措施"
theorem rule_efa1d446a626_43 (f : Key → Fact) :
    evaluate check_efa1d446a626_43 f = .opposed ↔ Opposed check_efa1d446a626_43 f :=
  opposed_iff _ _
example : probes check_efa1d446a626_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《达州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194063e3f851e46
原文节选
第五条（节选）　县级人民政府应当明确街道办事处（乡镇人民政府）承担指导和监督物业管理活动的工作机构和人员，并保障工作经费。
并列义务
-/
def check_098003c0081d_5 : Clause := .both "县级人民政府" "明确街道办事处（乡镇人民政府）承担指导和监督物业管理活动的工作机构和人员" "保障工作经费"
theorem rule_098003c0081d_5 (f : Key → Fact) :
    evaluate check_098003c0081d_5 f = .opposed ↔ Opposed check_098003c0081d_5 f :=
  opposed_iff _ _
example : probes check_098003c0081d_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《达州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194063e3f851e46
原文节选
第二十七条（节选）　邀请参加物业承接查验的买受人代表应当由县级人民政府住房城乡建设主管部门从公开报名的买受人中确定，并在承接查验十五日前在新建物业显著位置公告。
并列义务
-/
def check_098003c0081d_27 : Clause := .both "邀请参加物业承接查验的买受人代表" "由县级人民政府住房城乡建设主管部门从公开报名的买受人中确定" "在承接查验十五日前在新建物业显著位置公告"
theorem rule_098003c0081d_27 (f : Key → Fact) :
    evaluate check_098003c0081d_27 f = .opposed ↔ Opposed check_098003c0081d_27 f :=
  opposed_iff _ _
example : probes check_098003c0081d_27 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《达州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194063e3f851e46
原文节选
第三十一条（节选）　物业服务人应当对装饰装修活动、设施设备运行等开展日常巡查和监督，并建立相应档案。
并列义务
-/
def check_098003c0081d_31 : Clause := .both "物业服务人" "对装饰装修活动、设施设备运行等开展日常巡查和监督" "建立相应档案"
theorem rule_098003c0081d_31 (f : Key → Fact) :
    evaluate check_098003c0081d_31 f = .opposed ↔ Opposed check_098003c0081d_31 f :=
  opposed_iff _ _
example : probes check_098003c0081d_31 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《达州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194063e3f851e46
原文节选
第三十八条（节选）　违法建设情形消除的，有关主管部门应当及时提请不动产登记机构进行变更备注。
条件义务
-/
def check_098003c0081d_38 : Clause := .duty "违法建设情形消除的" "有关主管部门" "及时提请不动产登记机构进行变更备注"
theorem rule_098003c0081d_38 (f : Key → Fact) :
    evaluate check_098003c0081d_38 f = .opposed ↔ Opposed check_098003c0081d_38 f :=
  opposed_iff _ _
example : probes check_098003c0081d_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《达州市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d755912b61d08
原文节选
第十四条（节选）　市、县级人民政府文化体育和旅游部门应当会同有关部门对列入保护名录的不可移动红色文化遗存保护状况进行定期检查，并督促整改。
并列义务
-/
def check_79bd50ab3973_14 : Clause := .both "市、县级人民政府文化体育和旅游部门" "会同有关部门对列入保护名录的不可移动红色文化遗存保护状况进行定期检查" "督促整改"
theorem rule_79bd50ab3973_14 (f : Key → Fact) :
    evaluate check_79bd50ab3973_14 f = .opposed ↔ Opposed check_79bd50ab3973_14 f :=
  opposed_iff _ _
example : probes check_79bd50ab3973_14 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《达州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153ac902d3ae7
原文节选
第二十三条（节选）　违法建设当事人逾期不拆除的，查处机关应当依法履行催告、公告等程序。
条件义务
-/
def check_6ac9d1651f08_23 : Clause := .duty "违法建设当事人逾期不拆除的" "查处机关" "依法履行催告、公告等程序"
theorem rule_6ac9d1651f08_23 (f : Key → Fact) :
    evaluate check_6ac9d1651f08_23 f = .opposed ↔ Opposed check_6ac9d1651f08_23 f :=
  opposed_iff _ _
example : probes check_6ac9d1651f08_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《达州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153ac902d3ae7
原文节选
第二十五条（节选）　逾期不领取的，实施强制拆除的部门应当按照有关规定处理。
条件义务
-/
def check_6ac9d1651f08_25 : Clause := .duty "逾期不领取的" "实施强制拆除的部门" "按照有关规定处理"
theorem rule_6ac9d1651f08_25 (f : Key → Fact) :
    evaluate check_6ac9d1651f08_25 f = .opposed ↔ Opposed check_6ac9d1651f08_25 f :=
  opposed_iff _ _
example : probes check_6ac9d1651f08_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

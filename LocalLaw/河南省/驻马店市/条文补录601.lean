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

/- 《驻马店市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a3557017aa99101ba4ce0
原文节选
第十五条（节选）　未经批准，任何单位和个人不得改变预留的中小学校、幼儿园建设用地性质，不得将预留的中小学校、幼儿园建设用地改作他用。
条件下的两项禁止
-/
def check_2e9d104412a2_15 : Branch := ⟨.bb, "未经批准", "任何单位和个人", "改变预留的中小学校、幼儿园建设用地性质", "将预留的中小学校、幼儿园建设用地改作他用"⟩
theorem rule_2e9d104412a2_15 (e) :
    evaluate check_2e9d104412a2_15 e = .opposed ↔ Violated check_2e9d104412a2_15 e :=
  conflict_iff _ _
example : tests check_2e9d104412a2_15 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《驻马店市中小学校幼儿园餐饮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b657d155052
原文节选
第十二条（节选）　中小学校不得从伙食费中获取任何经济利益，不得向经营企业收取或者变相收取管理费、承包费、租赁费等费用。
两项禁止
-/
def check_1074fba9df06_12 : Branch := ⟨.bb, "", "中小学校", "从伙食费中获取任何经济利益", "向经营企业收取或者变相收取管理费、承包费、租赁费等费用"⟩
theorem rule_1074fba9df06_12 (e) :
    evaluate check_1074fba9df06_12 e = .opposed ↔ Violated check_1074fba9df06_12 e :=
  conflict_iff _ _
example : tests check_1074fba9df06_12 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《驻马店市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed3cbd92d4f0c
原文节选
第三十一条（节选）　任何单位和个人不得捏造虚假信息或者歪曲事实进行不实报道，不得利用新闻报道向市场主体索取财物或者谋取其他利益。
两项禁止
-/
def check_d031c4f9c2b2_31 : Branch := ⟨.bb, "", "任何单位和个人", "捏造虚假信息或者歪曲事实进行不实报道", "利用新闻报道向市场主体索取财物或者谋取其他利益"⟩
theorem rule_d031c4f9c2b2_31 (e) :
    evaluate check_d031c4f9c2b2_31 e = .opposed ↔ Violated check_d031c4f9c2b2_31 e :=
  conflict_iff _ _
example : tests check_d031c4f9c2b2_31 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《驻马店市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807656e471cd
原文节选
第十八条（节选）　经检测评估符合有关技术标准和专业技术规范的，应当移交城市公共供水企业；
分句条件义务
-/
def check_065526bfbc6a_18 : Branch := ⟨.d, "经检测评估符合有关技术标准和专业技术规范的", "", "移交城市公共供水企业", ""⟩
theorem rule_065526bfbc6a_18 (e) :
    evaluate check_065526bfbc6a_18 e = .opposed ↔ Violated check_065526bfbc6a_18 e :=
  conflict_iff _ _
example : tests check_065526bfbc6a_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《驻马店市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807656e471cd
原文节选
第二十条（节选）　因城市建设确需改装、拆除或者迁移城市公共供水设施的，建设单位应当报经自然资源和规划、城市供水行政主管部门批准，并采取相应的补救措施。
条件下的两项义务
-/
def check_065526bfbc6a_20 : Branch := ⟨.dd, "因城市建设确需改装、拆除或者迁移城市公共供水设施的", "建设单位", "报经自然资源和规划、城市供水行政主管部门批准", "采取相应的补救措施"⟩
theorem rule_065526bfbc6a_20 (e) :
    evaluate check_065526bfbc6a_20 e = .opposed ↔ Violated check_065526bfbc6a_20 e :=
  conflict_iff _ _
example : tests check_065526bfbc6a_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《驻马店市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f0185818deb3d0b76
原文节选
第二十六条（节选）　城市公共汽车客运经营者应当按照特许经营协议要求提供服务，不得擅自停止运营。
义务与禁止
-/
def check_a33f5a33cc2b_26 : Branch := ⟨.db, "", "城市公共汽车客运经营者", "按照特许经营协议要求提供服务", "擅自停止运营"⟩
theorem rule_a33f5a33cc2b_26 (e) :
    evaluate check_a33f5a33cc2b_26 e = .opposed ↔ Violated check_a33f5a33cc2b_26 e :=
  conflict_iff _ _
example : tests check_a33f5a33cc2b_26 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
原文节选
第十七条（节选）　暂不能入地的，应当采取套管、捆扎等措施进行规范，不得凌乱悬挂。
条件下的义务与禁止
-/
def check_6e0584873b33_17 : Branch := ⟨.db, "暂不能入地的", "", "采取套管、捆扎等措施进行规范", "凌乱悬挂"⟩
theorem rule_6e0584873b33_17 (e) :
    evaluate check_6e0584873b33_17 e = .opposed ↔ Violated check_6e0584873b33_17 e :=
  conflict_iff _ _
example : tests check_6e0584873b33_17 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
原文节选
第二十五条（节选）　出现损坏、断亮的，应当及时维修或者更换。
分句条件义务
-/
def check_6e0584873b33_25 : Branch := ⟨.d, "出现损坏、断亮的", "", "及时维修或者更换", ""⟩
theorem rule_6e0584873b33_25 (e) :
    evaluate check_6e0584873b33_25 e = .opposed ↔ Violated check_6e0584873b33_25 e :=
  conflict_iff _ _
example : tests check_6e0584873b33_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
原文节选
第三十五条（节选）　清扫保洁人员应当按照作业规范和环境卫生标准实施清扫保洁，不得将落叶、垃圾或者其他废弃物扫入下水道、绿地和河沟内。
义务与禁止
-/
def check_6e0584873b33_35 : Branch := ⟨.db, "", "清扫保洁人员", "按照作业规范和环境卫生标准实施清扫保洁", "将落叶、垃圾或者其他废弃物扫入下水道、绿地和河沟内"⟩
theorem rule_6e0584873b33_35 (e) :
    evaluate check_6e0584873b33_35 e = .opposed ↔ Violated check_6e0584873b33_35 e :=
  conflict_iff _ _
example : tests check_6e0584873b33_35 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《驻马店市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0807543ea0fa5
原文节选
第三十六条（节选）　维修、挖掘城市道路的，应当在施工现场设置明显标志和安全防围设施；
分句条件义务
-/
def check_6e0584873b33_36 : Branch := ⟨.d, "维修、挖掘城市道路的", "", "在施工现场设置明显标志和安全防围设施", ""⟩
theorem rule_6e0584873b33_36 (e) :
    evaluate check_6e0584873b33_36 e = .opposed ↔ Violated check_6e0584873b33_36 e :=
  conflict_iff _ _
example : tests check_6e0584873b33_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《驻马店市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08075b39871c9
原文节选
第二十九条（节选）　被监督检查的单位和人员应当予以配合，不得妨碍和阻挠监督检查活动。
义务与禁止
-/
def check_7b62e7946981_29 : Branch := ⟨.db, "", "被监督检查的单位和人员", "予以配合", "妨碍和阻挠监督检查活动"⟩
theorem rule_7b62e7946981_29 (e) :
    evaluate check_7b62e7946981_29 e = .opposed ↔ Violated check_7b62e7946981_29 e :=
  conflict_iff _ _
example : tests check_7b62e7946981_29 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《驻马店市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080730f991c40
原文节选
第二十八条（节选）　在用机动车、非道路移动机械等排放大气污染物超过标准的，应当进行维修；
分句条件义务
-/
def check_814908832c88_28 : Branch := ⟨.d, "在用机动车、非道路移动机械等排放大气污染物超过标准的", "", "进行维修", ""⟩
theorem rule_814908832c88_28 (e) :
    evaluate check_814908832c88_28 e = .opposed ↔ Violated check_814908832c88_28 e :=
  conflict_iff _ _
example : tests check_814908832c88_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《驻马店市居民住宅区消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1af8eea4a2a
原文节选
第六条（节选）　供水、供电、供气、供热、通信等企业在居民住宅区进行设备安装、线路敷设和维修时，应当规范施工，不得破坏居民住宅区原有的消防安全条件和设施。
条件下的义务与禁止
-/
def check_3a3abd587f2f_6 : Branch := ⟨.db, "供水、供电、供气、供热、通信等企业在居民住宅区进行设备安装、线路敷设和维修时", "", "规范施工", "破坏居民住宅区原有的消防安全条件和设施"⟩
theorem rule_3a3abd587f2f_6 (e) :
    evaluate check_3a3abd587f2f_6 e = .opposed ↔ Violated check_3a3abd587f2f_6 e :=
  conflict_iff _ _
example : tests check_3a3abd587f2f_6 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《驻马店市居民住宅区消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1af8eea4a2a
原文节选
第九条（节选）　已经建成的居民住宅区未按要求建设电动车集中充电场所的，县、区人民政府应当自本规定实施之日起组织自然资源和规划、住房城乡建设等相关部门及乡镇人民政府、街道办事处，建设电动车集中充电场所。
分句条件义务
-/
def check_3a3abd587f2f_9 : Branch := ⟨.d, "已经建成的居民住宅区未按要求建设电动车集中充电场所的", "县、区人民政府", "自本规定实施之日起组织自然资源和规划、住房城乡建设等相关部门及乡镇人民政府、街道办事处，建设电动车集中充电场所", ""⟩
theorem rule_3a3abd587f2f_9 (e) :
    evaluate check_3a3abd587f2f_9 e = .opposed ↔ Violated check_3a3abd587f2f_9 e :=
  conflict_iff _ _
example : tests check_3a3abd587f2f_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《驻马店市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a4565d0a6f2a
原文节选
第九条（节选）　暂不具备条件的，应当预留燃气设施建设用地、空间。
分句条件义务
-/
def check_7a125f218c58_9 : Branch := ⟨.d, "暂不具备条件的", "", "预留燃气设施建设用地、空间", ""⟩
theorem rule_7a125f218c58_9 (e) :
    evaluate check_7a125f218c58_9 e = .opposed ↔ Violated check_7a125f218c58_9 e :=
  conflict_iff _ _
example : tests check_7a125f218c58_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《驻马店市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190a4565d0a6f2a
原文节选
第三十条（节选）　安全隐患整改到位后，管道燃气经营者应当在二十四小时内进行确认，并恢复供气。
条件下的两项义务
-/
def check_7a125f218c58_30 : Branch := ⟨.dd, "安全隐患整改到位后", "管道燃气经营者", "在二十四小时内进行确认", "恢复供气"⟩
theorem rule_7a125f218c58_30 (e) :
    evaluate check_7a125f218c58_30 e = .opposed ↔ Violated check_7a125f218c58_30 e :=
  conflict_iff _ _
example : tests check_7a125f218c58_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《驻马店市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073d8600f85
原文节选
第十八条（节选）　在饮用水水源保护区划定之前未经批准建设的或者在饮用水水源保护区划定之后建设的，应当限期拆除或者关闭；
分句条件义务
-/
def check_21aab0de83b8_18 : Branch := ⟨.d, "在饮用水水源保护区划定之前未经批准建设的或者在饮用水水源保护区划定之后建设的", "", "限期拆除或者关闭", ""⟩
theorem rule_21aab0de83b8_18 (e) :
    evaluate check_21aab0de83b8_18 e = .opposed ↔ Violated check_21aab0de83b8_18 e :=
  conflict_iff _ _
example : tests check_21aab0de83b8_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《驻马店市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08073d8600f85
原文节选
第二十六条（节选）　生态环境主管部门接到报告后，应当及时向本级人民政府报告，并抄送水行政、应急管理等有关部门。
条件下的两项义务
-/
def check_21aab0de83b8_26 : Branch := ⟨.dd, "生态环境主管部门接到报告后", "", "及时向本级人民政府报告", "抄送水行政、应急管理等有关部门"⟩
theorem rule_21aab0de83b8_26 (e) :
    evaluate check_21aab0de83b8_26 e = .opposed ↔ Violated check_21aab0de83b8_26 e :=
  conflict_iff _ _
example : tests check_21aab0de83b8_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement

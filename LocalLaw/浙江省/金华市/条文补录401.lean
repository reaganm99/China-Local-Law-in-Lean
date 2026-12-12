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

/- 《金华双龙风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101802736d1a171ce
原文节选
第八条（节选）　确需新建住宅的，应当在金华双龙风景名胜区规划确定的居住区内依法建设。
条件义务
-/
def check_acbe2022b5f8_8 : Clause := .duty "确需新建住宅的" "" "在金华双龙风景名胜区规划确定的居住区内依法建设"
theorem rule_acbe2022b5f8_8 (f : Key → Fact) :
    evaluate check_acbe2022b5f8_8 f = .opposed ↔ Opposed check_acbe2022b5f8_8 f :=
  opposed_iff _ _
example : probes check_acbe2022b5f8_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《金华市“后陈经验”传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be49115af212c
原文节选
第十条（节选）　村民对村级事务提出意见的，村务监督委员会应当督促村民委员会及时处理。
条件义务
-/
def check_57f679e08763_10 : Clause := .duty "村民对村级事务提出意见的" "村务监督委员会" "督促村民委员会及时处理"
theorem rule_57f679e08763_10 (f : Key → Fact) :
    evaluate check_57f679e08763_10 f = .opposed ↔ Opposed check_57f679e08763_10 f :=
  opposed_iff _ _
example : probes check_57f679e08763_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《金华市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c0cce6e2889
原文节选
第十九条（节选）　传统村落村民经批准易地建造住宅的，应当与村民委员会或者农村集体经济组织依法就原宅基地上的传统建筑处置达成协议。
条件义务
-/
def check_caf39de3900f_19 : Clause := .duty "传统村落村民经批准易地建造住宅的" "" "与村民委员会或者农村集体经济组织依法就原宅基地上的传统建筑处置达成协议"
theorem rule_caf39de3900f_19 (f : Key → Fact) :
    evaluate check_caf39de3900f_19 f = .opposed ↔ Opposed check_caf39de3900f_19 f :=
  opposed_iff _ _
example : probes check_caf39de3900f_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《金华市养犬管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556a468a0067f
原文节选
第十八条（节选）　从事犬只诊疗、美容、寄养、训练等经营性活动的，应当依法办理工商登记。
条件义务
-/
def check_4b009fa80391_18 : Clause := .duty "从事犬只诊疗、美容、寄养、训练等经营性活动的" "" "依法办理工商登记"
theorem rule_4b009fa80391_18 (f : Key → Fact) :
    evaluate check_4b009fa80391_18 f = .opposed ↔ Opposed check_4b009fa80391_18 f :=
  opposed_iff _ _
example : probes check_4b009fa80391_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《金华市养犬管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556a468a0067f
原文节选
第二十一条（节选）　发现狂犬的，应当立即向养犬主管部门或者乡（镇）人民政府报告。
条件义务
-/
def check_4b009fa80391_21 : Clause := .duty "发现狂犬的" "" "立即向养犬主管部门或者乡（镇）人民政府报告"
theorem rule_4b009fa80391_21 (f : Key → Fact) :
    evaluate check_4b009fa80391_21 f = .opposed ↔ Opposed check_4b009fa80391_21 f :=
  opposed_iff _ _
example : probes check_4b009fa80391_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
原文节选
第七条（节选）　省人民代表大会及其常务委员会对某一事项正在制定地方性法规或者已经将其列入年度立法计划的，市人民代表大会及其常务委员会应当避免就同一事项制定地方性法规。
条件义务
-/
def check_9b09218cc756_7 : Clause := .duty "省人民代表大会及其常务委员会对某一事项正在制定地方性法规或者已经将其列入年度立法计划的" "市人民代表大会及其常务委员会" "避免就同一事项制定地方性法规"
theorem rule_9b09218cc756_7 (f : Key → Fact) :
    evaluate check_9b09218cc756_7 f = .opposed ↔ Opposed check_9b09218cc756_7 f :=
  opposed_iff _ _
example : probes check_9b09218cc756_7 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
原文节选
第九条（节选）　编制的立法规划和年度立法计划在实施过程中需要根据实际情况进行调整的，应当按照规定的程序进行。
条件义务
-/
def check_9b09218cc756_9 : Clause := .duty "编制的立法规划和年度立法计划在实施过程中需要根据实际情况进行调整的" "" "按照规定的程序进行"
theorem rule_9b09218cc756_9 (f : Key → Fact) :
    evaluate check_9b09218cc756_9 f = .opposed ↔ Opposed check_9b09218cc756_9 f :=
  opposed_iff _ _
example : probes check_9b09218cc756_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
原文节选
第十四条（节选）　主席团决定不列入会议议程的，应当向大会报告或者向提案人说明。
条件义务
-/
def check_9b09218cc756_14 : Clause := .duty "主席团决定不列入会议议程的" "" "向大会报告或者向提案人说明"
theorem rule_9b09218cc756_14 (f : Key → Fact) :
    evaluate check_9b09218cc756_14 f = .opposed ↔ Opposed check_9b09218cc756_14 f :=
  opposed_iff _ _
example : probes check_9b09218cc756_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
原文节选
第二十七条（节选）　不列入会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_9b09218cc756_27 : Clause := .duty "不列入会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_9b09218cc756_27 (f : Key → Fact) :
    evaluate check_9b09218cc756_27 f = .opposed ↔ Opposed check_9b09218cc756_27 f :=
  opposed_iff _ _
example : probes check_9b09218cc756_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
原文节选
第三十四条（节选）　对有关专门委员会的重要审议意见没有采纳的，应当向有关专门委员会反馈。
条件义务
-/
def check_9b09218cc756_34 : Clause := .duty "对有关专门委员会的重要审议意见没有采纳的" "" "向有关专门委员会反馈"
theorem rule_9b09218cc756_34 (f : Key → Fact) :
    evaluate check_9b09218cc756_34 f = .opposed ↔ Opposed check_9b09218cc756_34 f :=
  opposed_iff _ _
example : probes check_9b09218cc756_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
原文节选
第五十八条（节选）　修改地方性法规的，应当提交修改前后的对照文本。
条件义务
-/
def check_9b09218cc756_58 : Clause := .duty "修改地方性法规的" "" "提交修改前后的对照文本"
theorem rule_9b09218cc756_58 (f : Key → Fact) :
    evaluate check_9b09218cc756_58 f = .opposed ↔ Opposed check_9b09218cc756_58 f :=
  opposed_iff _ _
example : probes check_9b09218cc756_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
原文节选
第六十五条（节选）　有关国家机关未能在期限内作出配套的具体规定的，应当向市人民代表大会常务委员会说明情况。
条件义务
-/
def check_9b09218cc756_65 : Clause := .duty "有关国家机关未能在期限内作出配套的具体规定的" "" "向市人民代表大会常务委员会说明情况"
theorem rule_9b09218cc756_65 (f : Key → Fact) :
    evaluate check_9b09218cc756_65 f = .opposed ↔ Opposed check_9b09218cc756_65 f :=
  opposed_iff _ _
example : probes check_9b09218cc756_65 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《金华市城市市容和环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709e4e28072dda
原文节选
第八条（节选）　市、县（市、区）人民政府应当建立健全城市市容和环境卫生协调工作机制，并建立举报奖励制度。
并列义务
-/
def check_51bfe6fd98bd_8 : Clause := .both "市、县（市、区）人民政府" "建立健全城市市容和环境卫生协调工作机制" "建立举报奖励制度"
theorem rule_51bfe6fd98bd_8 (f : Key → Fact) :
    evaluate check_51bfe6fd98bd_8 f = .opposed ↔ Opposed check_51bfe6fd98bd_8 f :=
  opposed_iff _ _
example : probes check_51bfe6fd98bd_8 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《金华市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8ef8cf412432
原文节选
第九条（节选）　因调整城市绿地控制线减少规划绿地的，城乡规划行政主管部门应当会同城市绿化行政主管部门按就近原则补足相同类别、相同面积的规划绿地。
条件义务
-/
def check_76c62f684cd1_9 : Clause := .duty "因调整城市绿地控制线减少规划绿地的" "城乡规划行政主管部门" "会同城市绿化行政主管部门按就近原则补足相同类别、相同面积的规划绿地"
theorem rule_76c62f684cd1_9 (f : Key → Fact) :
    evaluate check_76c62f684cd1_9 f = .opposed ↔ Opposed check_76c62f684cd1_9 f :=
  opposed_iff _ _
example : probes check_76c62f684cd1_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《金华市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8ef8cf412432
原文节选
第十五条（节选）　室外公共停车场、停车位具备绿化条件的，应当采取配植庇荫乔木、绿化隔离带、铺设植草地坪等绿化措施。
条件义务
-/
def check_76c62f684cd1_15 : Clause := .duty "室外公共停车场、停车位具备绿化条件的" "" "采取配植庇荫乔木、绿化隔离带、铺设植草地坪等绿化措施"
theorem rule_76c62f684cd1_15 (f : Key → Fact) :
    evaluate check_76c62f684cd1_15 f = .opposed ↔ Opposed check_76c62f684cd1_15 f :=
  opposed_iff _ _
example : probes check_76c62f684cd1_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《金华市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8ef8cf412432
原文节选
第十九条（节选）　城市绿化行政主管部门应当实施监督、检查，并给予技术指导。
并列义务
-/
def check_76c62f684cd1_19 : Clause := .both "城市绿化行政主管部门" "实施监督、检查" "给予技术指导"
theorem rule_76c62f684cd1_19 (f : Key → Fact) :
    evaluate check_76c62f684cd1_19 f = .opposed ↔ Opposed check_76c62f684cd1_19 f :=
  opposed_iff _ _
example : probes check_76c62f684cd1_19 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《金华市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533ce30911c7d
原文节选
第十二条（节选）　新建住宅项目涉及配套建设居家养老服务设施的，市、县人民政府应当在国有建设用地使用权出让合同或者划拨决定书中明确配建、移交养老服务设施的条件和要求。
条件义务
-/
def check_1c4d12b4644d_12 : Clause := .duty "新建住宅项目涉及配套建设居家养老服务设施的" "市、县人民政府" "在国有建设用地使用权出让合同或者划拨决定书中明确配建、移交养老服务设施的条件和要求"
theorem rule_1c4d12b4644d_12 (f : Key → Fact) :
    evaluate check_1c4d12b4644d_12 f = .opposed ↔ Opposed check_1c4d12b4644d_12 f :=
  opposed_iff _ _
example : probes check_1c4d12b4644d_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《金华市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41cbec432a
原文节选
第八条（节选）　举报事项经查证属实的，有关部门应当按照规定给予奖励。
条件义务
-/
def check_9e23f9250b2d_8 : Clause := .duty "举报事项经查证属实的" "有关部门" "按照规定给予奖励"
theorem rule_9e23f9250b2d_8 (f : Key → Fact) :
    evaluate check_9e23f9250b2d_8 f = .opposed ↔ Opposed check_9e23f9250b2d_8 f :=
  opposed_iff _ _
example : probes check_9e23f9250b2d_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《金华市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41cbec432a
原文节选
第二十一条（节选）　从事工业、建筑、餐饮、医疗等活动的排污单位向城镇污水管网排放污水的，应当向住房城乡建设主管部门申请污水排入排水管网许可证。
条件义务
-/
def check_9e23f9250b2d_21 : Clause := .duty "从事工业、建筑、餐饮、医疗等活动的排污单位向城镇污水管网排放污水的" "" "向住房城乡建设主管部门申请污水排入排水管网许可证"
theorem rule_9e23f9250b2d_21 (f : Key → Fact) :
    evaluate check_9e23f9250b2d_21 f = .opposed ↔ Opposed check_9e23f9250b2d_21 f :=
  opposed_iff _ _
example : probes check_9e23f9250b2d_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《金华市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cfc71ab9238d1
原文节选
第十六条（节选）　因运营维护不当造成海绵城市设施损坏或者无法发挥正常功能的，运营维护责任单位应当按照原标准予以恢复。
条件义务
-/
def check_bc4afa78558e_16 : Clause := .duty "因运营维护不当造成海绵城市设施损坏或者无法发挥正常功能的" "运营维护责任单位" "按照原标准予以恢复"
theorem rule_bc4afa78558e_16 (f : Key → Fact) :
    evaluate check_bc4afa78558e_16 f = .opposed ↔ Opposed check_bc4afa78558e_16 f :=
  opposed_iff _ _
example : probes check_bc4afa78558e_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《金华市电梯安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128299dbe6c79
原文节选
第十四条（节选）　住宅小区委托服务企业管理电梯的，应当在与物业服务企业签订物业服务合同时明确约定电梯安全使用管理方面的权利、义务和责任。
条件义务
-/
def check_d935fa7b2b65_14 : Clause := .duty "住宅小区委托服务企业管理电梯的" "" "在与物业服务企业签订物业服务合同时明确约定电梯安全使用管理方面的权利、义务和责任"
theorem rule_d935fa7b2b65_14 (f : Key → Fact) :
    evaluate check_d935fa7b2b65_14 f = .opposed ↔ Opposed check_d935fa7b2b65_14 f :=
  opposed_iff _ _
example : probes check_d935fa7b2b65_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《金华市电梯安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128299dbe6c79
原文节选
第十八条（节选）　在检验、检测中发现电梯存在事故隐患的，应当及时告知电梯管理责任人、电梯维护保养单位。
条件义务
-/
def check_d935fa7b2b65_18 : Clause := .duty "在检验、检测中发现电梯存在事故隐患的" "" "及时告知电梯管理责任人、电梯维护保养单位"
theorem rule_d935fa7b2b65_18 (f : Key → Fact) :
    evaluate check_d935fa7b2b65_18 f = .opposed ↔ Opposed check_d935fa7b2b65_18 f :=
  opposed_iff _ _
example : probes check_d935fa7b2b65_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《金华市禁止销售燃放烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e91fd63e872f3
原文节选
第八条（节选）　公安机关作出准予许可决定的，应当将许可燃放的时间、地点、种类、规格、数量向社会公告。
条件义务
-/
def check_b039450a4050_8 : Clause := .duty "公安机关作出准予许可决定的" "" "将许可燃放的时间、地点、种类、规格、数量向社会公告"
theorem rule_b039450a4050_8 (f : Key → Fact) :
    evaluate check_b039450a4050_8 f = .opposed ↔ Opposed check_b039450a4050_8 f :=
  opposed_iff _ _
example : probes check_b039450a4050_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《金华市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bbe07f29756a0
原文节选
第十七条（节选）　乘客超程乘车的，应当补交超过部分的票款。
条件义务
-/
def check_f0df844969d1_17 : Clause := .duty "乘客超程乘车的" "" "补交超过部分的票款"
theorem rule_f0df844969d1_17 (f : Key → Fact) :
    evaluate check_f0df844969d1_17 f = .opposed ↔ Opposed check_f0df844969d1_17 f :=
  opposed_iff _ _
example : probes check_f0df844969d1_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《金华市轨道交通运营管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017bbe07f29756a0
原文节选
第十八条（节选）　发现违禁品、管制物品、涉嫌违法犯罪人员的，应当报告公安机关。
条件义务
-/
def check_f0df844969d1_18 : Clause := .duty "发现违禁品、管制物品、涉嫌违法犯罪人员的" "" "报告公安机关"
theorem rule_f0df844969d1_18 (f : Key → Fact) :
    evaluate check_f0df844969d1_18 f = .opposed ↔ Opposed check_f0df844969d1_18 f :=
  opposed_iff _ _
example : probes check_f0df844969d1_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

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

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文节选
第三十五条（节选）　前期物业承接时，物业服务企业应当与建设单位共同对物业共用部位、共用设施设备进行查验。
阶段义务
-/
def check_9df7081475d8_35 : Clause := .duty "前期物业承接时" "物业服务企业" "与建设单位共同对物业共用部位、共用设施设备进行查验"
theorem rule_9df7081475d8_35 (f : Key → Fact) :
    evaluate check_9df7081475d8_35 f = .opposed ↔ Opposed check_9df7081475d8_35 f :=
  opposed_iff _ _
example : probes check_9df7081475d8_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a571755613266
原文节选
第七十一条（节选）　物业共用部分、共用设施设备维修和更新、改造时，相关业主应当予以配合。
阶段义务
-/
def check_9df7081475d8_71 : Clause := .duty "物业共用部分、共用设施设备维修和更新、改造时" "相关业主" "予以配合"
theorem rule_9df7081475d8_71 (f : Key → Fact) :
    evaluate check_9df7081475d8_71 f = .opposed ↔ Opposed check_9df7081475d8_71 f :=
  opposed_iff _ _
example : probes check_9df7081475d8_71 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文节选
第三十九条（节选）　常务委员会会议审议地方性法规案时，应当邀请有关的市人民代表大会代表列席会议。
阶段义务
-/
def check_293e5007a7be_39 : Clause := .duty "常务委员会会议审议地方性法规案时" "" "邀请有关的市人民代表大会代表列席会议"
theorem rule_293e5007a7be_39 (f : Key → Fact) :
    evaluate check_293e5007a7be_39 f = .opposed ↔ Opposed check_293e5007a7be_39 f :=
  opposed_iff _ _
example : probes check_293e5007a7be_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市城市管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb
原文节选
第十七条（节选）　抢险救灾、应急保障等特定情况消除后，应当及时拆除临时架空管线。
阶段义务
-/
def check_2321b96cf4fd_17 : Clause := .duty "抢险救灾、应急保障等特定情况消除后" "" "及时拆除临时架空管线"
theorem rule_2321b96cf4fd_17 (f : Key → Fact) :
    evaluate check_2321b96cf4fd_17 f = .opposed ↔ Opposed check_2321b96cf4fd_17 f :=
  opposed_iff _ _
example : probes check_2321b96cf4fd_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市城市管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb
原文节选
第十九条（节选）　管线工程竣工后，管线工程建设单位应当持验线合格单、竣工成果等材料向自然资源和规划主管部门申请规划核实。
阶段义务
-/
def check_2321b96cf4fd_19 : Clause := .duty "管线工程竣工后" "管线工程建设单位" "持验线合格单、竣工成果等材料向自然资源和规划主管部门申请规划核实"
theorem rule_2321b96cf4fd_19 (f : Key → Fact) :
    evaluate check_2321b96cf4fd_19 f = .opposed ↔ Opposed check_2321b96cf4fd_19 f :=
  opposed_iff _ _
example : probes check_2321b96cf4fd_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市城市管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb
原文节选
第二十条（节选）　住房和城乡建设主管部门在制定城市道路年度建设计划时，应当听取有关管线行业主管部门和管线产权单位的意见。
阶段义务
-/
def check_2321b96cf4fd_20 : Clause := .duty "住房和城乡建设主管部门在制定城市道路年度建设计划时" "" "听取有关管线行业主管部门和管线产权单位的意见"
theorem rule_2321b96cf4fd_20 (f : Key → Fact) :
    evaluate check_2321b96cf4fd_20 f = .opposed ↔ Opposed check_2321b96cf4fd_20 f :=
  opposed_iff _ _
example : probes check_2321b96cf4fd_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市城市管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb
原文节选
第二十四条（节选）　住房和城乡建设主管部门在作出城市道路占用、挖掘许可时，应当告知建设单位管线保护责任。
阶段义务
-/
def check_2321b96cf4fd_24 : Clause := .duty "住房和城乡建设主管部门在作出城市道路占用、挖掘许可时" "" "告知建设单位管线保护责任"
theorem rule_2321b96cf4fd_24 (f : Key → Fact) :
    evaluate check_2321b96cf4fd_24 f = .opposed ↔ Opposed check_2321b96cf4fd_24 f :=
  opposed_iff _ _
example : probes check_2321b96cf4fd_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801892a1869575318
原文节选
第五十一条（节选）　生产经营单位发生生产安全事故后，事故现场有关人员应当立即报告本单位负责人。
阶段义务
-/
def check_e7605cb52c4c_51 : Clause := .duty "生产经营单位发生生产安全事故后" "事故现场有关人员" "立即报告本单位负责人"
theorem rule_e7605cb52c4c_51 (f : Key → Fact) :
    evaluate check_e7605cb52c4c_51 f = .opposed ↔ Opposed check_e7605cb52c4c_51 f :=
  opposed_iff _ _
example : probes check_e7605cb52c4c_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市工业固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850a389837c5
原文节选
第三十一条（节选）　市、县（区）人民政府及其有关部门在政府采购过程中，应当优先采购和使用工业固体废物综合利用等有利于保护生态环境的产品、设备、设施和服务。
阶段义务
-/
def check_ba91a7143633_31 : Clause := .duty "市、县（区）人民政府及其有关部门在政府采购过程中" "" "优先采购和使用工业固体废物综合利用等有利于保护生态环境的产品、设备、设施和服务"
theorem rule_ba91a7143633_31 (f : Key → Fact) :
    evaluate check_ba91a7143633_31 f = .opposed ↔ Opposed check_ba91a7143633_31 f :=
  opposed_iff _ _
example : probes check_ba91a7143633_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市户外广告设施和店招标牌管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941ba9de786e30
原文节选
第二十八条（节选）　户外广告设施在建设、维修、更新或者拆除期间，应当采取安全保障措施并在施工现场的明显位置设置警示标志。
阶段义务
-/
def check_7efeecd3398a_28 : Clause := .duty "户外广告设施在建设、维修、更新或者拆除期间" "" "采取安全保障措施并在施工现场的明显位置设置警示标志"
theorem rule_7efeecd3398a_28 (f : Key → Fact) :
    evaluate check_7efeecd3398a_28 f = .opposed ↔ Opposed check_7efeecd3398a_28 f :=
  opposed_iff _ _
example : probes check_7efeecd3398a_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0850831543792
原文节选
第二十五条（节选）　紧急情况消除后，市、县（区）人民政府应当及时发布公告终止应对预案。
阶段义务
-/
def check_b1c05b6a9296_25 : Clause := .duty "紧急情况消除后" "市、县（区）人民政府" "及时发布公告终止应对预案"
theorem rule_b1c05b6a9296_25 (f : Key → Fact) :
    evaluate check_b1c05b6a9296_25 f = .opposed ↔ Opposed check_b1c05b6a9296_25 f :=
  opposed_iff _ _
example : probes check_b1c05b6a9296_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a68eb341a0771
原文节选
第十六条（节选）　发展和改革、工业和信息化、城乡建设、自然资源、生态环境、交通运输、农业农村、体育等部门在扶持产业发展和安排资金时，应当对与旅游融合的项目给予重点支持。
阶段义务
-/
def check_7bd1d74e24e6_16 : Clause := .duty "发展和改革、工业和信息化、城乡建设、自然资源、生态环境、交通运输、农业农村、体育等部门在扶持产业发展和安排资金时" "" "对与旅游融合的项目给予重点支持"
theorem rule_7bd1d74e24e6_16 (f : Key → Fact) :
    evaluate check_7bd1d74e24e6_16 f = .opposed ↔ Opposed check_7bd1d74e24e6_16 f :=
  opposed_iff _ _
example : probes check_7bd1d74e24e6_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市洋河双沟酒产区地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08508c9761103
原文节选
第十一条（节选）　酒产区地下水保护规划报送批准前，编制机关应当采取论证会、听证会等方式充分听取相关部门、专家学者和社会公众的意见。
阶段义务
-/
def check_ec398fad8ef5_11 : Clause := .duty "酒产区地下水保护规划报送批准前" "编制机关" "采取论证会、听证会等方式充分听取相关部门、专家学者和社会公众的意见"
theorem rule_ec398fad8ef5_11 (f : Key → Fact) :
    evaluate check_ec398fad8ef5_11 f = .opposed ↔ Opposed check_ec398fad8ef5_11 f :=
  opposed_iff _ _
example : probes check_ec398fad8ef5_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ad4d70456
原文节选
第十四条（节选）　国家综合性消防救援队伍、专职消防队和志愿消防队依法开展火灾扑救和应急救援演练时，相关单位和个人应当配合并提供便利。
阶段义务
-/
def check_f98c956b8467_14 : Clause := .duty "国家综合性消防救援队伍、专职消防队和志愿消防队依法开展火灾扑救和应急救援演练时" "相关单位和个人" "配合并提供便利"
theorem rule_f98c956b8467_14 (f : Key → Fact) :
    evaluate check_f98c956b8467_14 f = .opposed ↔ Opposed check_f98c956b8467_14 f :=
  opposed_iff _ _
example : probes check_f98c956b8467_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee74e0b25ed3
原文节选
第二十二条（节选）　修复完成后，有关部门应当组织验收。
阶段义务
-/
def check_9c2b30aeec61_22 : Clause := .duty "修复完成后" "有关部门" "组织验收"
theorem rule_9c2b30aeec61_22 (f : Key → Fact) :
    evaluate check_9c2b30aeec61_22 f = .opposed ↔ Opposed check_9c2b30aeec61_22 f :=
  opposed_iff _ _
example : probes check_9c2b30aeec61_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市窨井盖安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a571236992287
原文节选
第十二条（节选）　工程完工后，应当按照相关技术标准恢复原状。
阶段义务
-/
def check_80136d626bf8_12 : Clause := .duty "工程完工后" "" "按照相关技术标准恢复原状"
theorem rule_80136d626bf8_12 (f : Key → Fact) :
    evaluate check_80136d626bf8_12 f = .opposed ↔ Opposed check_80136d626bf8_12 f :=
  opposed_iff _ _
example : probes check_80136d626bf8_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《宿迁市窨井盖安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a571236992287
原文节选
第十三条（节选）　建设单位在向城市建设档案机构移交管线工程档案时，应当同步移交窨井盖的设置地点、数量、规格、分布以及委托的维护管理单位等档案资料。
阶段义务
-/
def check_80136d626bf8_13 : Clause := .duty "建设单位在向城市建设档案机构移交管线工程档案时" "" "同步移交窨井盖的设置地点、数量、规格、分布以及委托的维护管理单位等档案资料"
theorem rule_80136d626bf8_13 (f : Key → Fact) :
    evaluate check_80136d626bf8_13 f = .opposed ↔ Opposed check_80136d626bf8_13 f :=
  opposed_iff _ _
example : probes check_80136d626bf8_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

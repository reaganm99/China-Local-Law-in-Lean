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

/- 《盐城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843628dec319de
原文节选
第三十条（节选）　有关机关和单位接到报告后，应当及时处置。
阶段义务
-/
def check_4fa7f10b09c5_30 : Clause := .duty "有关机关和单位接到报告后" "" "及时处置"
theorem rule_4fa7f10b09c5_30 (f : Key → Fact) :
    evaluate check_4fa7f10b09c5_30 f = .opposed ↔ Opposed check_4fa7f10b09c5_30 f :=
  opposed_iff _ _
example : probes check_4fa7f10b09c5_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第十四条（节选）　市、县（市）人民政府自然资源和规划部门在编制国土空间规划时，应当按照国家和省有关标准分区分级规划养老服务设施用地。
阶段义务
-/
def check_b2f8fe3a0bd9_14 : Clause := .duty "市、县（市）人民政府自然资源和规划部门在编制国土空间规划时" "" "按照国家和省有关标准分区分级规划养老服务设施用地"
theorem rule_b2f8fe3a0bd9_14 (f : Key → Fact) :
    evaluate check_b2f8fe3a0bd9_14 f = .opposed ↔ Opposed check_b2f8fe3a0bd9_14 f :=
  opposed_iff _ _
example : probes check_b2f8fe3a0bd9_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文节选
第六十一条（节选）　法制工作委员会进行研究时，应当征求有关的专门委员会、常务委员会工作机构、市人民政府有关部门的意见。
阶段义务
-/
def check_3cc0e546483a_61 : Clause := .duty "法制工作委员会进行研究时" "" "征求有关的专门委员会、常务委员会工作机构、市人民政府有关部门的意见"
theorem rule_3cc0e546483a_61 (f : Key → Fact) :
    evaluate check_3cc0e546483a_61 f = .opposed ↔ Opposed check_3cc0e546483a_61 f :=
  opposed_iff _ _
example : probes check_3cc0e546483a_61 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《盐城市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb
原文节选
第十一条（节选）　村庄规划在报送审批前，应当经村民会议或者村民代表会议讨论同意。
阶段义务
-/
def check_28c886dec12c_11 : Clause := .duty "村庄规划在报送审批前" "" "经村民会议或者村民代表会议讨论同意"
theorem rule_28c886dec12c_11 (f : Key → Fact) :
    evaluate check_28c886dec12c_11 f = .opposed ↔ Opposed check_28c886dec12c_11 f :=
  opposed_iff _ _
example : probes check_28c886dec12c_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《盐城市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb
原文节选
第十四条（节选）　市、县（市）人民政府在审批城乡规划主管部门组织编制的专项规划时，应当征求其他有关部门的意见。
阶段义务
-/
def check_28c886dec12c_14 : Clause := .duty "市、县（市）人民政府在审批城乡规划主管部门组织编制的专项规划时" "" "征求其他有关部门的意见"
theorem rule_28c886dec12c_14 (f : Key → Fact) :
    evaluate check_28c886dec12c_14 f = .opposed ↔ Opposed check_28c886dec12c_14 f :=
  opposed_iff _ _
example : probes check_28c886dec12c_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《盐城市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a33336d017a37daee0306eb
原文节选
第四十二条（节选）　城乡规划主管部门进行核实时，建设单位或者个人应当提供经依法取得相应测绘资质的单位测绘的竣工图等资料。
阶段义务
-/
def check_28c886dec12c_42 : Clause := .duty "城乡规划主管部门进行核实时" "建设单位或者个人" "提供经依法取得相应测绘资质的单位测绘的竣工图等资料"
theorem rule_28c886dec12c_42 (f : Key → Fact) :
    evaluate check_28c886dec12c_42 f = .opposed ↔ Opposed check_28c886dec12c_42 f :=
  opposed_iff _ _
example : probes check_28c886dec12c_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《盐城市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7
原文节选
第五十八条（节选）　公安机关收到涉及生产安全事故的报警信息后，应当及时通知事故发生地人民政府应急管理部门和其他负有安全生产监督管理职责的部门。
阶段义务
-/
def check_0919c8706069_58 : Clause := .duty "公安机关收到涉及生产安全事故的报警信息后" "" "及时通知事故发生地人民政府应急管理部门和其他负有安全生产监督管理职责的部门"
theorem rule_0919c8706069_58 (f : Key → Fact) :
    evaluate check_0919c8706069_58 f = .opposed ↔ Opposed check_0919c8706069_58 f :=
  opposed_iff _ _
example : probes check_0919c8706069_58 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《盐城市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b
原文节选
第十条（节选）　发展和改革、工业和信息化、自然资源、生态环境、城乡建设、交通运输、水利、农业农村等部门在编制与旅游业发展相关的规划时，应当征求同级旅游主管部门意见。
阶段义务
-/
def check_823df23ae0bf_10 : Clause := .duty "发展和改革、工业和信息化、自然资源、生态环境、城乡建设、交通运输、水利、农业农村等部门在编制与旅游业发展相关的规划时" "" "征求同级旅游主管部门意见"
theorem rule_823df23ae0bf_10 (f : Key → Fact) :
    evaluate check_823df23ae0bf_10 f = .opposed ↔ Opposed check_823df23ae0bf_10 f :=
  opposed_iff _ _
example : probes check_823df23ae0bf_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《盐城市旅游业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168ac463d7c0a7b
原文节选
第四十一条（节选）　旅游高峰期间，公安机关应当采取措施保障旅游景区周边道路安全畅通。
阶段义务
-/
def check_823df23ae0bf_41 : Clause := .duty "旅游高峰期间" "公安机关" "采取措施保障旅游景区周边道路安全畅通"
theorem rule_823df23ae0bf_41 (f : Key → Fact) :
    evaluate check_823df23ae0bf_41 f = .opposed ↔ Opposed check_823df23ae0bf_41 f :=
  opposed_iff _ _
example : probes check_823df23ae0bf_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《盐城市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9797aad4241f
原文节选
第十六条（节选）　建设工程交付使用前，建设单位应当按照规定在消防车通道、消防车登高操作场地设置标识。
阶段义务
-/
def check_95551916b0be_16 : Clause := .duty "建设工程交付使用前" "建设单位" "按照规定在消防车通道、消防车登高操作场地设置标识"
theorem rule_95551916b0be_16 (f : Key → Fact) :
    evaluate check_95551916b0be_16 f = .opposed ↔ Opposed check_95551916b0be_16 f :=
  opposed_iff _ _
example : probes check_95551916b0be_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文节选
第二十九条（节选）　业主委员会在决定物业管理有关事项前，应当公开征求业主意见。
阶段义务
-/
def check_f185a5f37f86_29 : Clause := .duty "业主委员会在决定物业管理有关事项前" "" "公开征求业主意见"
theorem rule_f185a5f37f86_29 (f : Key → Fact) :
    evaluate check_f185a5f37f86_29 f = .opposed ↔ Opposed check_f185a5f37f86_29 f :=
  opposed_iff _ _
example : probes check_f185a5f37f86_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《盐城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
原文节选
第三十六条（节选）　物业服务人承接物业时，应当对物业共用部位、共用设施设备进行查验。
阶段义务
-/
def check_f185a5f37f86_36 : Clause := .duty "物业服务人承接物业时" "" "对物业共用部位、共用设施设备进行查验"
theorem rule_f185a5f37f86_36 (f : Key → Fact) :
    evaluate check_f185a5f37f86_36 f = .opposed ↔ Opposed check_f185a5f37f86_36 f :=
  opposed_iff _ _
example : probes check_f185a5f37f86_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《盐城市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4c22bc166c4
原文节选
第二十九条（节选）　未经电梯使用单位书面同意，电梯维护保养单位不得擅自转包、分包维护保养业务。
批准或同意等前提
-/
def check_47ce0af61449_29 : Clause := .ban "未经电梯使用单位书面同意" "电梯维护保养单位" "擅自转包、分包维护保养业务"
theorem rule_47ce0af61449_29 (f : Key → Fact) :
    evaluate check_47ce0af61449_29 f = .opposed ↔ Opposed check_47ce0af61449_29 f :=
  opposed_iff _ _
example : probes check_47ce0af61449_29 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《盐城市黄海湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d7e3ed271c
原文节选
第二十五条（节选）　有关部门在办理手续前，应当征求与湿地保护级别相对应的林业主管部门意见。
阶段义务
-/
def check_621d53efe274_25 : Clause := .duty "有关部门在办理手续前" "" "征求与湿地保护级别相对应的林业主管部门意见"
theorem rule_621d53efe274_25 (f : Key → Fact) :
    evaluate check_621d53efe274_25 f = .opposed ↔ Opposed check_621d53efe274_25 f :=
  opposed_iff _ _
example : probes check_621d53efe274_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《盐城市黄海湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d7e3ed271c
原文节选
第三十三条（节选）　市或者县（市、区）人民政府接到报告后，应当及时组织有关部门予以有效处置。
阶段义务
-/
def check_621d53efe274_33 : Clause := .duty "市或者县（市、区）人民政府接到报告后" "" "及时组织有关部门予以有效处置"
theorem rule_621d53efe274_33 (f : Key → Fact) :
    evaluate check_621d53efe274_33 f = .opposed ↔ Opposed check_621d53efe274_33 f :=
  opposed_iff _ _
example : probes check_621d53efe274_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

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

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文节选
第二十二条（节选）　由市人民政府组织起草地方性法规草案的，应当主动邀请市人民代表大会有关专门委员会、常务委员会工作机构提前参与地方性法规草案起草、调研论证等相关活动，并接受立法技术指导。
条件下的两项义务
-/
def check_f9df89fcc933_22 : Branch := ⟨.dd, "由市人民政府组织起草地方性法规草案的", "", "主动邀请市人民代表大会有关专门委员会、常务委员会工作机构提前参与地方性法规草案起草、调研论证等相关活动", "接受立法技术指导"⟩
theorem rule_f9df89fcc933_22 (e) :
    evaluate check_f9df89fcc933_22 e = .opposed ↔ Violated check_f9df89fcc933_22 e :=
  conflict_iff _ _
example : tests check_f9df89fcc933_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文节选
第二十七条（节选）　行政机关不得自行增设许可条件和许可环节，不得将法定许可依据之外的非强制性标准作为行政许可的条件和依据。
两项禁止
-/
def check_0935029951d5_27 : Branch := ⟨.bb, "", "行政机关", "自行增设许可条件和许可环节", "将法定许可依据之外的非强制性标准作为行政许可的条件和依据"⟩
theorem rule_0935029951d5_27 (e) :
    evaluate check_0935029951d5_27 e = .opposed ↔ Violated check_0935029951d5_27 e :=
  conflict_iff _ _
example : tests check_0935029951d5_27 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文节选
第四十条（节选）　依法需要采取上述强制措施的，应当按照规定时限通知家属。
分句条件义务
-/
def check_0935029951d5_40 : Branch := ⟨.d, "依法需要采取上述强制措施的", "", "按照规定时限通知家属", ""⟩
theorem rule_0935029951d5_40 (e) :
    evaluate check_0935029951d5_40 e = .opposed ↔ Violated check_0935029951d5_40 e :=
  conflict_iff _ _
example : tests check_0935029951d5_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鞍山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d3627c0cc33f3
原文节选
第五十三条（节选）　需要还款的，市、县人民政府及其有关部门应当与市场主体签订书面还款协议，并依法纳入预算。
条件下的两项义务
-/
def check_0935029951d5_53 : Branch := ⟨.dd, "需要还款的", "市、县人民政府及其有关部门", "与市场主体签订书面还款协议", "依法纳入预算"⟩
theorem rule_0935029951d5_53 (e) :
    evaluate check_0935029951d5_53 e = .opposed ↔ Violated check_0935029951d5_53 e :=
  conflict_iff _ _
example : tests check_0935029951d5_53 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鞍山市劳动争议调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbf4b83ce8
原文节选
第二十六条（节选）　经调解达不成调解协议的，应当做好记录，并在调解意见书上说明情况。
条件下的两项义务
-/
def check_64ea01b7d744_26 : Branch := ⟨.dd, "经调解达不成调解协议的", "", "做好记录", "在调解意见书上说明情况"⟩
theorem rule_64ea01b7d744_26 (e) :
    evaluate check_64ea01b7d744_26 e = .opposed ↔ Violated check_64ea01b7d744_26 e :=
  conflict_iff _ _
example : tests check_64ea01b7d744_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鞍山市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff0c1b80c31
原文节选
第十条（节选）　在检查中发现古树名木生长有异常情况或者环境状况影响古树名木生长的，古树名木保护主管部门应当及时采取保护和救治措施，并将检查情况和采取措施处理过程记入古树名木保护档案。
条件下的两项义务
-/
def check_9f8125b16bc6_10 : Branch := ⟨.dd, "在检查中发现古树名木生长有异常情况或者环境状况影响古树名木生长的", "古树名木保护主管部门", "及时采取保护和救治措施", "将检查情况和采取措施处理过程记入古树名木保护档案"⟩
theorem rule_9f8125b16bc6_10 (e) :
    evaluate check_9f8125b16bc6_10 e = .opposed ↔ Violated check_9f8125b16bc6_10 e :=
  conflict_iff _ _
example : tests check_9f8125b16bc6_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鞍山市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff0c1b80c31
原文节选
第二十三条（节选）　造成损失的，应当依法承担赔偿责任。
分句条件义务
-/
def check_9f8125b16bc6_23 : Branch := ⟨.d, "造成损失的", "", "依法承担赔偿责任", ""⟩
theorem rule_9f8125b16bc6_23 (e) :
    evaluate check_9f8125b16bc6_23 e = .opposed ↔ Violated check_9f8125b16bc6_23 e :=
  conflict_iff _ _
example : tests check_9f8125b16bc6_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鞍山市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff0c1b80c31
原文节选
第二十七条（节选）　造成损失的，应当依法承担赔偿责任。
分句条件义务
-/
def check_9f8125b16bc6_27 : Branch := ⟨.d, "造成损失的", "", "依法承担赔偿责任", ""⟩
theorem rule_9f8125b16bc6_27 (e) :
    evaluate check_9f8125b16bc6_27 e = .opposed ↔ Violated check_9f8125b16bc6_27 e :=
  conflict_iff _ _
example : tests check_9f8125b16bc6_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鞍山市地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf85926d21f71
原文节选
第二十条（节选）　新建的铁路平交道口或因道路改建发生铁路平交道口移设或者加宽的，建设单位必须按照设计要求将铁路道口设施配套齐全，并不得降低原道口等级。
条件下的义务与禁止
-/
def check_cb0a7a86f671_20 : Branch := ⟨.db, "新建的铁路平交道口或因道路改建发生铁路平交道口移设或者加宽的", "建设单位", "按照设计要求将铁路道口设施配套齐全", "降低原道口等级"⟩
theorem rule_cb0a7a86f671_20 (e) :
    evaluate check_cb0a7a86f671_20 e = .opposed ↔ Violated check_cb0a7a86f671_20 e :=
  conflict_iff _ _
example : tests check_cb0a7a86f671_20 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文节选
第四十七条（节选）　被监督检查的单位和人员应当予以配合，不得妨碍和阻挠依法进行的监督检查活动。
义务与禁止
-/
def check_57c46b0142f8_47 : Branch := ⟨.db, "", "被监督检查的单位和人员", "予以配合", "妨碍和阻挠依法进行的监督检查活动"⟩
theorem rule_57c46b0142f8_47 (e) :
    evaluate check_57c46b0142f8_47 e = .opposed ↔ Violated check_57c46b0142f8_47 e :=
  conflict_iff _ _
example : tests check_57c46b0142f8_47 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文节选
第四十八条（节选）　设计、施工、监理以及物业服务等相关单位应当对其业务活动中发现的违法建设活动及时予以劝阻或者制止，并不得参与和协助违法建设活动或者隐瞒不报。
义务与禁止
-/
def check_57c46b0142f8_48 : Branch := ⟨.db, "", "设计、施工、监理以及物业服务等相关单位", "对其业务活动中发现的违法建设活动及时予以劝阻或者制止", "参与和协助违法建设活动或者隐瞒不报"⟩
theorem rule_57c46b0142f8_48 (e) :
    evaluate check_57c46b0142f8_48 e = .opposed ↔ Violated check_57c46b0142f8_48 e :=
  conflict_iff _ _
example : tests check_57c46b0142f8_48 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文节选
第四十九条（节选）　对不属于本部门职责范围的，应当移交有关部门处理，并告知当事人。
条件下的两项义务
-/
def check_57c46b0142f8_49 : Branch := ⟨.dd, "对不属于本部门职责范围的", "", "移交有关部门处理", "告知当事人"⟩
theorem rule_57c46b0142f8_49 (e) :
    evaluate check_57c46b0142f8_49 e = .opposed ↔ Violated check_57c46b0142f8_49 e :=
  conflict_iff _ _
example : tests check_57c46b0142f8_49 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鞍山市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a50b5f40f43
原文节选
第六条（节选）　确需变更的，应当报原批准机关批准。
分句条件义务
-/
def check_320040013689_6 : Branch := ⟨.d, "确需变更的", "", "报原批准机关批准", ""⟩
theorem rule_320040013689_6 (e) :
    evaluate check_320040013689_6 e = .opposed ↔ Violated check_320040013689_6 e :=
  conflict_iff _ _
example : tests check_320040013689_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鞍山市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a50b5f40f43
原文节选
第八条（节选）　建设单位自行建设的，应当保证供热设施设备质量，并与供热单位原有供热设施设备相匹配。
条件下的两项义务
-/
def check_320040013689_8 : Branch := ⟨.dd, "建设单位自行建设的", "", "保证供热设施设备质量", "与供热单位原有供热设施设备相匹配"⟩
theorem rule_320040013689_8 (e) :
    evaluate check_320040013689_8 e = .opposed ↔ Violated check_320040013689_8 e :=
  conflict_iff _ _
example : tests check_320040013689_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鞍山市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a50b5f40f43
原文节选
第二十八条（节选）　抢修后，现场人员应当在抢修单上签字，并共同做好用户财产安全保障工作。
条件下的两项义务
-/
def check_320040013689_28 : Branch := ⟨.dd, "抢修后", "现场人员", "在抢修单上签字", "共同做好用户财产安全保障工作"⟩
theorem rule_320040013689_28 (e) :
    evaluate check_320040013689_28 e = .opposed ↔ Violated check_320040013689_28 e :=
  conflict_iff _ _
example : tests check_320040013689_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鞍山市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a50b5f40f43
原文节选
第三十二条（节选）　发现重大违法、违规问题或者严重影响社会公共利益和安全行为的，应当依法采取有效措施，并立即向本级政府和上级主管部门报告。
条件下的两项义务
-/
def check_320040013689_32 : Branch := ⟨.dd, "发现重大违法、违规问题或者严重影响社会公共利益和安全行为的", "", "依法采取有效措施", "立即向本级政府和上级主管部门报告"⟩
theorem rule_320040013689_32 (e) :
    evaluate check_320040013689_32 e = .opposed ↔ Violated check_320040013689_32 e :=
  conflict_iff _ _
example : tests check_320040013689_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鞍山市城市道路挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019baafd172609c2
原文节选
第十二条（节选）　因气候、地质条件等特殊原因需要移动位置、扩大挖掘面积或者延长挖掘期限的，挖掘单位应当在批准挖掘期限届满前，按照原审批程序办理变更手续。
分句条件义务
-/
def check_b94fc1686d07_12 : Branch := ⟨.d, "因气候、地质条件等特殊原因需要移动位置、扩大挖掘面积或者延长挖掘期限的", "挖掘单位", "在批准挖掘期限届满前，按照原审批程序办理变更手续", ""⟩
theorem rule_b94fc1686d07_12 (e) :
    evaluate check_b94fc1686d07_12 e = .opposed ↔ Violated check_b94fc1686d07_12 e :=
  conflict_iff _ _
example : tests check_b94fc1686d07_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鞍山市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0
原文节选
第十八条（节选）　因气源短缺需限制用户用气量的，应当优先保障居民生活用气，并将限制供气措施提前书面通知燃气用户。
条件下的两项义务
-/
def check_8474f0cee302_18 : Branch := ⟨.dd, "因气源短缺需限制用户用气量的", "", "优先保障居民生活用气", "将限制供气措施提前书面通知燃气用户"⟩
theorem rule_8474f0cee302_18 (e) :
    evaluate check_8474f0cee302_18 e = .opposed ↔ Violated check_8474f0cee302_18 e :=
  conflict_iff _ _
example : tests check_8474f0cee302_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鞍山市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0
原文节选
第四十七条（节选）　任何单位和个人不得侵占、毁损、擅自拆除或移动燃气设施，不得毁损、覆盖、涂改、擅自拆除或移动燃气设施安全警示标志。
两项禁止
-/
def check_8474f0cee302_47 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、毁损、擅自拆除或移动燃气设施", "毁损、覆盖、涂改、擅自拆除或移动燃气设施安全警示标志"⟩
theorem rule_8474f0cee302_47 (e) :
    evaluate check_8474f0cee302_47 e = .opposed ↔ Violated check_8474f0cee302_47 e :=
  conflict_iff _ _
example : tests check_8474f0cee302_47 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《鞍山市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0
原文节选
第四十八条（节选）　因施工不当造成燃气设施损坏的，建设单位或者施工单位应当立即协助燃气经营者进行抢修，并承担有关损失和抢修费用。
条件下的两项义务
-/
def check_8474f0cee302_48 : Branch := ⟨.dd, "因施工不当造成燃气设施损坏的", "建设单位或者施工单位", "立即协助燃气经营者进行抢修", "承担有关损失和抢修费用"⟩
theorem rule_8474f0cee302_48 (e) :
    evaluate check_8474f0cee302_48 e = .opposed ↔ Violated check_8474f0cee302_48 e :=
  conflict_iff _ _
example : tests check_8474f0cee302_48 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鞍山市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168833c2caf18c9
原文节选
第四十条（节选）　造成损失的，应当依法承担赔偿责任。
分句条件义务
-/
def check_b6151985deb4_40 : Branch := ⟨.d, "造成损失的", "", "依法承担赔偿责任", ""⟩
theorem rule_b6151985deb4_40 (e) :
    evaluate check_b6151985deb4_40 e = .opposed ↔ Violated check_b6151985deb4_40 e :=
  conflict_iff _ _
example : tests check_b6151985deb4_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鞍山市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c55214eb0488
原文节选
第十一条（节选）　符合文物认定条件的，文物行政主管部门应当按程序认定并公布为文物；
分句条件义务
-/
def check_217b2e9e0490_11 : Branch := ⟨.d, "符合文物认定条件的", "文物行政主管部门", "按程序认定并公布为文物", ""⟩
theorem rule_217b2e9e0490_11 (e) :
    evaluate check_217b2e9e0490_11 e = .opposed ↔ Violated check_217b2e9e0490_11 e :=
  conflict_iff _ _
example : tests check_217b2e9e0490_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鞍山市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c55214eb0488
原文节选
第十八条（节选）　保护责任人因客观情况无法履行保护责任的，工业遗产所在地县（市）区人民政府应当予以协助，并与保护责任人签订书面保护协议。
条件下的两项义务
-/
def check_217b2e9e0490_18 : Branch := ⟨.dd, "保护责任人因客观情况无法履行保护责任的", "工业遗产所在地县（市）区人民政府", "予以协助", "与保护责任人签订书面保护协议"⟩
theorem rule_217b2e9e0490_18 (e) :
    evaluate check_217b2e9e0490_18 e = .opposed ↔ Violated check_217b2e9e0490_18 e :=
  conflict_iff _ _
example : tests check_217b2e9e0490_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鞍山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0c2bb0fbc1759
原文节选
第二十五条（节选）　行道树栽植后，应当当天完成余土及其他物料清运；
分句条件义务
-/
def check_d40a66d9fc36_25 : Branch := ⟨.d, "行道树栽植后", "", "当天完成余土及其他物料清运", ""⟩
theorem rule_d40a66d9fc36_25 (e) :
    evaluate check_d40a66d9fc36_25 e = .opposed ↔ Violated check_d40a66d9fc36_25 e :=
  conflict_iff _ _
example : tests check_d40a66d9fc36_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鞍山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a0c2bb0fbc1759
原文节选
第二十七条（节选）　不能密闭的，应当设置不低于堆放物高度1.1倍的严密围挡，并采取洒水、防尘网覆盖等措施防治扬尘污染；
条件下的两项义务
-/
def check_d40a66d9fc36_27 : Branch := ⟨.dd, "不能密闭的", "", "设置不低于堆放物高度1.1倍的严密围挡", "采取洒水、防尘网覆盖等措施防治扬尘污染"⟩
theorem rule_d40a66d9fc36_27 (e) :
    evaluate check_d40a66d9fc36_27 e = .opposed ↔ Violated check_d40a66d9fc36_27 e :=
  conflict_iff _ _
example : tests check_d40a66d9fc36_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鞍山市政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bab0bdc350fe8
原文节选
第十四条（节选）　不能直接答复或者处理的，应当由市热线工作机构立即向承办单位派发工单。
分句条件义务
-/
def check_91d11344c4e4_14 : Branch := ⟨.d, "不能直接答复或者处理的", "", "由市热线工作机构立即向承办单位派发工单", ""⟩
theorem rule_91d11344c4e4_14 (e) :
    evaluate check_91d11344c4e4_14 e = .opposed ↔ Violated check_91d11344c4e4_14 e :=
  conflict_iff _ _
example : tests check_91d11344c4e4_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dff6340c0c6f
原文节选
第四十条（节选）　对其中属于违法行为的，应当及时告知有关行政、执法管理部门，并协助取证。
条件下的两项义务
-/
def check_b1296230f444_40 : Branch := ⟨.dd, "对其中属于违法行为的", "", "及时告知有关行政、执法管理部门", "协助取证"⟩
theorem rule_b1296230f444_40 (e) :
    evaluate check_b1296230f444_40 e = .opposed ↔ Violated check_b1296230f444_40 e :=
  conflict_iff _ _
example : tests check_b1296230f444_40 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鞍山市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ed7da0532dc7
原文节选
第二十四条（节选）　气象灾害应急预案启动后，市、县（市）区人民政府应当根据《中华人民共和国突发事件应对法》等法律、法规的有关规定，及时采取应急处置措施。
分句条件义务
-/
def check_7edc535ebdf6_24 : Branch := ⟨.d, "气象灾害应急预案启动后", "市、县（市）区人民政府", "根据《中华人民共和国突发事件应对法》等法律、法规的有关规定，及时采取应急处置措施", ""⟩
theorem rule_7edc535ebdf6_24 (e) :
    evaluate check_7edc535ebdf6_24 e = .opposed ↔ Violated check_7edc535ebdf6_24 e :=
  conflict_iff _ _
example : tests check_7edc535ebdf6_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鞍山市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ed7da0532dc7
原文节选
第二十七条（节选）　气象灾害发生地的单位和个人应当向调查人员如实提供情况，不得隐瞒、谎报、虚报气象灾害情况。
义务与禁止
-/
def check_7edc535ebdf6_27 : Branch := ⟨.db, "", "气象灾害发生地的单位和个人", "向调查人员如实提供情况", "隐瞒、谎报、虚报气象灾害情况"⟩
theorem rule_7edc535ebdf6_27 (e) :
    evaluate check_7edc535ebdf6_27 e = .opposed ↔ Violated check_7edc535ebdf6_27 e :=
  conflict_iff _ _
example : tests check_7edc535ebdf6_27 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《鞍山市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0c2bc858f20b1
原文节选
第二十条（节选）　住宿经营者应当优先采购可重复使用、可再生利用产品，不得在经营活动中主动提供客房一次性日用品。
义务与禁止
-/
def check_6b4fdfd03549_20 : Branch := ⟨.db, "", "住宿经营者", "优先采购可重复使用、可再生利用产品", "在经营活动中主动提供客房一次性日用品"⟩
theorem rule_6b4fdfd03549_20 (e) :
    evaluate check_6b4fdfd03549_20 e = .opposed ↔ Violated check_6b4fdfd03549_20 e :=
  conflict_iff _ _
example : tests check_6b4fdfd03549_20 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《鞍山市矿产资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182f7fdc40182fd5686a80e62
原文节选
第十条（节选）　编制开发利用方案时，应当重点保护山体地形、地标景观等自然风貌。
分句条件义务
-/
def check_4e0bb8463de4_10 : Branch := ⟨.d, "编制开发利用方案时", "", "重点保护山体地形、地标景观等自然风貌", ""⟩
theorem rule_4e0bb8463de4_10 (e) :
    evaluate check_4e0bb8463de4_10 e = .opposed ↔ Violated check_4e0bb8463de4_10 e :=
  conflict_iff _ _
example : tests check_4e0bb8463de4_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鞍山市矿山地质环境治理恢复条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171e912a73a1750
原文节选
第十三条（节选）　扩大开采规模、变更矿区范围或者开采方式的，应当重新编制矿山地质环境保护与土地复垦方案，并经原审批部门审查并公示。
条件下的两项义务
-/
def check_cab53316512f_13 : Branch := ⟨.dd, "扩大开采规模、变更矿区范围或者开采方式的", "", "重新编制矿山地质环境保护与土地复垦方案", "经原审批部门审查并公示"⟩
theorem rule_cab53316512f_13 (e) :
    evaluate check_cab53316512f_13 e = .opposed ↔ Violated check_cab53316512f_13 e :=
  conflict_iff _ _
example : tests check_cab53316512f_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鞍山市矿山扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a765ff230c45
原文节选
第八条（节选）　因生产工艺、设备原因不能封闭的，应当设置有效抑尘措施；
分句条件义务
-/
def check_4ef32c379922_8 : Branch := ⟨.d, "因生产工艺、设备原因不能封闭的", "", "设置有效抑尘措施", ""⟩
theorem rule_4ef32c379922_8 (e) :
    evaluate check_4ef32c379922_8 e = .opposed ↔ Violated check_4ef32c379922_8 e :=
  conflict_iff _ _
example : tests check_4ef32c379922_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鞍山市矿山扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a765ff230c45
原文节选
第九条（节选）　不能密闭的，应当设置不低于堆放物高度的严密围挡，并采取有效覆盖、喷淋等防风抑尘措施；
条件下的两项义务
-/
def check_4ef32c379922_9 : Branch := ⟨.dd, "不能密闭的", "", "设置不低于堆放物高度的严密围挡", "采取有效覆盖、喷淋等防风抑尘措施"⟩
theorem rule_4ef32c379922_9 (e) :
    evaluate check_4ef32c379922_9 e = .opposed ↔ Violated check_4ef32c379922_9 e :=
  conflict_iff _ _
example : tests check_4ef32c379922_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鞍山市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8c9e79a22de
原文节选
第六条（节选）　政府投资项目不符合强制性节能标准的，依法负责项目审批的机关不得批准建设；
分句条件禁止
-/
def check_8849bf7d82dd_6 : Branch := ⟨.b, "政府投资项目不符合强制性节能标准的", "依法负责项目审批的机关", "批准建设", ""⟩
theorem rule_8849bf7d82dd_6 (e) :
    evaluate check_8849bf7d82dd_6 e = .opposed ↔ Violated check_8849bf7d82dd_6 e :=
  conflict_iff _ _
example : tests check_8849bf7d82dd_6 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鞍山市预防和制止家庭暴力办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280965474b47
原文节选
第九条（节选）　对实施家庭暴力构成犯罪的，应当依法侦查；
分句条件义务
-/
def check_0fa431ffb03e_9 : Branch := ⟨.d, "对实施家庭暴力构成犯罪的", "", "依法侦查", ""⟩
theorem rule_0fa431ffb03e_9 (e) :
    evaluate check_0fa431ffb03e_9 e = .opposed ↔ Violated check_0fa431ffb03e_9 e :=
  conflict_iff _ _
example : tests check_0fa431ffb03e_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement

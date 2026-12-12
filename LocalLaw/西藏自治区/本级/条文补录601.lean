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

/- 《西藏自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba01900a75302d68dd
原文节选
第二十九条（节选）　用人单位、人力资源服务机构应当提供平等的就业机会和公平的就业条件，不得实施就业歧视。
义务与禁止
-/
def check_be873c80843f_29 : Branch := ⟨.db, "", "用人单位、人力资源服务机构", "提供平等的就业机会和公平的就业条件", "实施就业歧视"⟩
theorem rule_be873c80843f_29 (e) :
    evaluate check_be873c80843f_29 e = .opposed ↔ Violated check_be873c80843f_29 e :=
  conflict_iff _ _
example : tests check_be873c80843f_29 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《西藏自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c812b7f0c5894
原文节选
第十三条（节选）　代表建议、批评和意见所提事项已经解决或者采纳的，承办单位应当将解决或者采纳的情况明确答复代表；
分句条件义务
-/
def check_845ea936d5af_13 : Branch := ⟨.d, "代表建议、批评和意见所提事项已经解决或者采纳的", "承办单位", "将解决或者采纳的情况明确答复代表", ""⟩
theorem rule_845ea936d5af_13 (e) :
    evaluate check_845ea936d5af_13 e = .opposed ↔ Violated check_845ea936d5af_13 e :=
  conflict_iff _ _
example : tests check_845ea936d5af_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区人民代表大会常务委员会专项工作评议条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fef72b402e
原文节选
第十一条（节选）　自治区人民代表大会常务委员会听取和审议专项工作报告前，常务委员会办事机构应当将常务委员会调研组、专门委员会、常务委员会工作机构、人民代表大会代表和社会各方面对该项工作的意见汇总，交由自治区人民政府、高级人民法院或者人民检察院研究并在专项工作报告中作出回应。
分句条件义务
-/
def check_015693da6be6_11 : Branch := ⟨.d, "自治区人民代表大会常务委员会听取和审议专项工作报告前", "常务委员会办事机构", "将常务委员会调研组、专门委员会、常务委员会工作机构、人民代表大会代表和社会各方面对该项工作的意见汇总，交由自治区人民政府、高级人民法院或者人民检察院研究并在专项工作报告中作出回应", ""⟩
theorem rule_015693da6be6_11 (e) :
    evaluate check_015693da6be6_11 e = .opposed ↔ Violated check_015693da6be6_11 e :=
  conflict_iff _ _
example : tests check_015693da6be6_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a5d3c0942
原文节选
第十条（节选）　不再担任原职务的，应当提请自治区人大常委会免职。
分句条件义务
-/
def check_6075cdd2f89f_10 : Branch := ⟨.d, "不再担任原职务的", "", "提请自治区人大常委会免职", ""⟩
theorem rule_6075cdd2f89f_10 (e) :
    evaluate check_6075cdd2f89f_10 e = .opposed ↔ Violated check_6075cdd2f89f_10 e :=
  conflict_iff _ _
example : tests check_6075cdd2f89f_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b1343ca63117d
原文节选
第三十一条（节选）　当事人书面申请的，应当填写人民调解申请书；
分句条件义务
-/
def check_396b79cd5006_31 : Branch := ⟨.d, "当事人书面申请的", "", "填写人民调解申请书", ""⟩
theorem rule_396b79cd5006_31 (e) :
    evaluate check_396b79cd5006_31 e = .opposed ↔ Violated check_396b79cd5006_31 e :=
  conflict_iff _ _
example : tests check_396b79cd5006_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b1343ca63117d
原文节选
第三十五条（节选）　纠纷一方当事人人数较多的，应当推选五名以下当事人作为代表人参加调解，并确定一名主要代表人。
条件下的两项义务
-/
def check_396b79cd5006_35 : Branch := ⟨.dd, "纠纷一方当事人人数较多的", "", "推选五名以下当事人作为代表人参加调解", "确定一名主要代表人"⟩
theorem rule_396b79cd5006_35 (e) :
    evaluate check_396b79cd5006_35 e = .opposed ↔ Violated check_396b79cd5006_35 e :=
  conflict_iff _ _
example : tests check_396b79cd5006_35 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926f6956e834c1
原文节选
第七条（节选）　接到举报后，应当依法及时处理，并不得泄露举报人信息。
条件下的义务与禁止
-/
def check_dcc6233eef38_7 : Branch := ⟨.db, "接到举报后", "", "依法及时处理", "泄露举报人信息"⟩
theorem rule_dcc6233eef38_7 (e) :
    evaluate check_dcc6233eef38_7 e = .opposed ↔ Violated check_dcc6233eef38_7 e :=
  conflict_iff _ _
example : tests check_dcc6233eef38_7 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926f6956e834c1
原文节选
第十六条（节选）　县级以上人民政府及其有关部门应当依法履行作出的政策承诺以及与市场主体签订的合同，不得以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由违约毁约。
义务与禁止
-/
def check_dcc6233eef38_16 : Branch := ⟨.db, "", "县级以上人民政府及其有关部门", "依法履行作出的政策承诺以及与市场主体签订的合同", "以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由违约毁约"⟩
theorem rule_dcc6233eef38_16 (e) :
    evaluate check_dcc6233eef38_16 e = .opposed ↔ Violated check_dcc6233eef38_16 e :=
  conflict_iff _ _
example : tests check_dcc6233eef38_16 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《西藏自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926f6956e834c1
原文节选
第十九条（节选）　县级以上人民政府及其有关部门、事业单位不得违约拖欠市场主体货物、工程、服务等账款，不得要求市场主体接受不合理的付款期限、方式、条件和违约责任等。
两项禁止
-/
def check_dcc6233eef38_19 : Branch := ⟨.bb, "", "县级以上人民政府及其有关部门、事业单位", "违约拖欠市场主体货物、工程、服务等账款", "要求市场主体接受不合理的付款期限、方式、条件和违约责任等"⟩
theorem rule_dcc6233eef38_19 (e) :
    evaluate check_dcc6233eef38_19 e = .opposed ↔ Violated check_dcc6233eef38_19 e :=
  conflict_iff _ _
example : tests check_dcc6233eef38_19 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《西藏自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926f6956e834c1
原文节选
第二十条（节选）　政府有关部门和公用企事业单位不得强迫市场主体接受指定设计单位、采购单位、施工安装单位、监理单位等不合理的服务条件，不得以任何名义收取不合理费用。
两项禁止
-/
def check_dcc6233eef38_20 : Branch := ⟨.bb, "", "政府有关部门和公用企事业单位", "强迫市场主体接受指定设计单位、采购单位、施工安装单位、监理单位等不合理的服务条件", "以任何名义收取不合理费用"⟩
theorem rule_dcc6233eef38_20 (e) :
    evaluate check_dcc6233eef38_20 e = .opposed ↔ Violated check_dcc6233eef38_20 e :=
  conflict_iff _ _
example : tests check_dcc6233eef38_20 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《西藏自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926f6956e834c1
原文节选
第二十一条（节选）　市场主体投资建设的小型工程项目需要附属接入市政公用设施的，供电、供水、供气、供热等市政公用企事业单位应当根据国家和自治区相关规定，提供快速便捷服务。
分句条件义务
-/
def check_dcc6233eef38_21 : Branch := ⟨.d, "市场主体投资建设的小型工程项目需要附属接入市政公用设施的", "供电、供水、供气、供热等市政公用企事业单位", "根据国家和自治区相关规定，提供快速便捷服务", ""⟩
theorem rule_dcc6233eef38_21 (e) :
    evaluate check_dcc6233eef38_21 e = .opposed ↔ Violated check_dcc6233eef38_21 e :=
  conflict_iff _ _
example : tests check_dcc6233eef38_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926f6956e834c1
原文节选
第四十八条（节选）　采用非强制性手段能够达到行政管理目的的，不得实施行政强制；
分句条件禁止
-/
def check_dcc6233eef38_48 : Branch := ⟨.b, "采用非强制性手段能够达到行政管理目的的", "", "实施行政强制", ""⟩
theorem rule_dcc6233eef38_48 (e) :
    evaluate check_dcc6233eef38_48 e = .opposed ↔ Violated check_dcc6233eef38_48 e :=
  conflict_iff _ _
example : tests check_dcc6233eef38_48 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861606d3ea04a1
原文节选
第四十六条（节选）　同一部门对中小企业实施的多项监督检查能够合并进行的，应当合并进行；
分句条件义务
-/
def check_f0133d5db50e_46 : Branch := ⟨.d, "同一部门对中小企业实施的多项监督检查能够合并进行的", "", "合并进行", ""⟩
theorem rule_f0133d5db50e_46 (e) :
    evaluate check_f0133d5db50e_46 e = .opposed ↔ Violated check_f0133d5db50e_46 e :=
  conflict_iff _ _
example : tests check_f0133d5db50e_46 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文节选
第九条（节选）　需要埋设管（杆）线等设施的，应当征求交通主管部门或公路管理机构的意见。
分句条件义务
-/
def check_e82a8b2dd0b1_9 : Branch := ⟨.d, "需要埋设管（杆）线等设施的", "", "征求交通主管部门或公路管理机构的意见", ""⟩
theorem rule_e82a8b2dd0b1_9 (e) :
    evaluate check_e82a8b2dd0b1_9 e = .opposed ↔ Violated check_e82a8b2dd0b1_9 e :=
  conflict_iff _ _
example : tests check_e82a8b2dd0b1_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文节选
第五十一条（节选）　运输不可解体的超限物品的，应当按照指定的时间、路线、速度行驶，并悬挂明显标志。
条件下的两项义务
-/
def check_e82a8b2dd0b1_51 : Branch := ⟨.dd, "运输不可解体的超限物品的", "", "按照指定的时间、路线、速度行驶", "悬挂明显标志"⟩
theorem rule_e82a8b2dd0b1_51 (e) :
    evaluate check_e82a8b2dd0b1_51 e = .opposed ↔ Violated check_e82a8b2dd0b1_51 e :=
  conflict_iff _ _
example : tests check_e82a8b2dd0b1_51 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f16a0239d15e1
原文节选
第三十八条（节选）　填埋危险废物的经营设施服役期届满后，危险废物经营单位应当按照有关规定对填埋过危险废物的土地采取封闭措施，并在划定的封闭区域设置永久性标记。
条件下的两项义务
-/
def check_8ec04bb8721f_38 : Branch := ⟨.dd, "填埋危险废物的经营设施服役期届满后", "危险废物经营单位", "按照有关规定对填埋过危险废物的土地采取封闭措施", "在划定的封闭区域设置永久性标记"⟩
theorem rule_8ec04bb8721f_38 (e) :
    evaluate check_8ec04bb8721f_38 e = .opposed ↔ Violated check_8ec04bb8721f_38 e :=
  conflict_iff _ _
example : tests check_8ec04bb8721f_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139bb762923b3
原文节选
第二十条（节选）　县级以上人民政府每年在向本级人民代表大会或者常务委员会报告生态环境状况和生态环境保护目标完成情况时，应当报告大气环境质量限期达标规划执行情况，并向社会公开。
条件下的两项义务
-/
def check_1c5e40ec8ca9_20 : Branch := ⟨.dd, "县级以上人民政府每年在向本级人民代表大会或者常务委员会报告生态环境状况和生态环境保护目标完成情况时", "", "报告大气环境质量限期达标规划执行情况", "向社会公开"⟩
theorem rule_1c5e40ec8ca9_20 (e) :
    evaluate check_1c5e40ec8ca9_20 e = .opposed ↔ Violated check_1c5e40ec8ca9_20 e :=
  conflict_iff _ _
example : tests check_1c5e40ec8ca9_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139bb762923b3
原文节选
第二十八条（节选）　不能密闭的，应当设置不低于堆放物高度的严密围挡，并采取有效覆盖措施防治沙（扬）尘污染。
条件下的两项义务
-/
def check_1c5e40ec8ca9_28 : Branch := ⟨.dd, "不能密闭的", "", "设置不低于堆放物高度的严密围挡", "采取有效覆盖措施防治沙（扬）尘污染"⟩
theorem rule_1c5e40ec8ca9_28 (e) :
    evaluate check_1c5e40ec8ca9_28 e = .opposed ↔ Violated check_1c5e40ec8ca9_28 e :=
  conflict_iff _ _
example : tests check_1c5e40ec8ca9_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139bb762923b3
原文节选
第三十一条（节选）　矿产资源开采过程中，应当在矿山开采现场、堆场以及尾矿库等易产生扬尘的场所配套建设、使用控制扬尘和粉尘等污染治理设施，确保达标排放。
分句条件义务
-/
def check_1c5e40ec8ca9_31 : Branch := ⟨.d, "矿产资源开采过程中", "", "在矿山开采现场、堆场以及尾矿库等易产生扬尘的场所配套建设、使用控制扬尘和粉尘等污染治理设施，确保达标排放", ""⟩
theorem rule_1c5e40ec8ca9_31 (e) :
    evaluate check_1c5e40ec8ca9_31 e = .opposed ↔ Violated check_1c5e40ec8ca9_31 e :=
  conflict_iff _ _
example : tests check_1c5e40ec8ca9_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139bb762923b3
原文节选
第四十七条（节选）　无法密闭的，应当采取措施减少废气排放；
分句条件义务
-/
def check_1c5e40ec8ca9_47 : Branch := ⟨.d, "无法密闭的", "", "采取措施减少废气排放", ""⟩
theorem rule_1c5e40ec8ca9_47 (e) :
    evaluate check_1c5e40ec8ca9_47 e = .opposed ↔ Violated check_1c5e40ec8ca9_47 e :=
  conflict_iff _ _
example : tests check_1c5e40ec8ca9_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149bd4d3a121b
原文节选
第十九条（节选）　从业人员在一百人以下的，应当配备专职或者兼职安全生产管理人员。
分句条件义务
-/
def check_c565314c7ae0_19 : Branch := ⟨.d, "从业人员在一百人以下的", "", "配备专职或者兼职安全生产管理人员", ""⟩
theorem rule_c565314c7ae0_19 (e) :
    evaluate check_c565314c7ae0_19 e = .opposed ↔ Violated check_c565314c7ae0_19 e :=
  conflict_iff _ _
example : tests check_c565314c7ae0_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149bd4d3a121b
原文节选
第三十三条（节选）　生产经营单位组织商品展销、促销以及展览、庆典、营业性演出等大型经营活动的，应当制定安全保障方案和突发事件应急预案，并按照有关规定履行审批手续；
条件下的两项义务
-/
def check_c565314c7ae0_33 : Branch := ⟨.dd, "生产经营单位组织商品展销、促销以及展览、庆典、营业性演出等大型经营活动的", "", "制定安全保障方案和突发事件应急预案", "按照有关规定履行审批手续"⟩
theorem rule_c565314c7ae0_33 (e) :
    evaluate check_c565314c7ae0_33 e = .opposed ↔ Violated check_c565314c7ae0_33 e :=
  conflict_iff _ _
example : tests check_c565314c7ae0_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149bd4d3a121b
原文节选
第四十七条（节选）　被检查单位应当配合监督检查，不得阻碍执法活动。
义务与禁止
-/
def check_c565314c7ae0_47 : Branch := ⟨.db, "", "被检查单位", "配合监督检查", "阻碍执法活动"⟩
theorem rule_c565314c7ae0_47 (e) :
    evaluate check_c565314c7ae0_47 e = .opposed ↔ Violated check_c565314c7ae0_47 e :=
  conflict_iff _ _
example : tests check_c565314c7ae0_47 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《西藏自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149bd4d3a121b
原文节选
第五十三条（节选）　接到举报后，应当依法及时处理，并不得泄露举报人信息。
条件下的义务与禁止
-/
def check_c565314c7ae0_53 : Branch := ⟨.db, "接到举报后", "", "依法及时处理", "泄露举报人信息"⟩
theorem rule_c565314c7ae0_53 (e) :
    evaluate check_c565314c7ae0_53 e = .opposed ↔ Violated check_c565314c7ae0_53 e :=
  conflict_iff _ _
example : tests check_c565314c7ae0_53 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第三条（节选）　任何组织或者个人不得强制公民信仰宗教或者不信仰宗教，不得歧视信仰宗教的公民（以下称信教公民）或者不信仰宗教的公民（以下称不信教公民）。
两项禁止
-/
def check_72b689561d53_3 : Branch := ⟨.bb, "", "任何组织或者个人", "强制公民信仰宗教或者不信仰宗教", "歧视信仰宗教的公民（以下称信教公民）或者不信仰宗教的公民（以下称不信教公民）"⟩
theorem rule_72b689561d53_3 (e) :
    evaluate check_72b689561d53_3 e = .opposed ↔ Violated check_72b689561d53_3 e :=
  conflict_iff _ _
example : tests check_72b689561d53_3 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第四十八条（节选）　任何组织或者个人不得侵占、哄抢、私分、损毁或者非法查封、扣押、冻结、没收、处分宗教团体、宗教院校、宗教活动场所的合法财产，不得损毁宗教团体、宗教院校、宗教活动场所占有、使用的文物。
两项禁止
-/
def check_72b689561d53_48 : Branch := ⟨.bb, "", "任何组织或者个人", "侵占、哄抢、私分、损毁或者非法查封、扣押、冻结、没收、处分宗教团体、宗教院校、宗教活动场所的合法财产", "损毁宗教团体、宗教院校、宗教活动场所占有、使用的文物"⟩
theorem rule_72b689561d53_48 (e) :
    evaluate check_72b689561d53_48 e = .opposed ↔ Violated check_72b689561d53_48 e :=
  conflict_iff _ _
example : tests check_72b689561d53_48 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第五十四条（节选）　产权变更、转移的，应当及时办理变更、转移登记。
分句条件义务
-/
def check_72b689561d53_54 : Branch := ⟨.d, "产权变更、转移的", "", "及时办理变更、转移登记", ""⟩
theorem rule_72b689561d53_54 (e) :
    evaluate check_72b689561d53_54 e = .opposed ↔ Violated check_72b689561d53_54 e :=
  conflict_iff _ _
example : tests check_72b689561d53_54 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbcb103cbb
原文节选
第二十三条（节选）　学校不得违反国家和自治区规定收取费用，不得向学生推销或者变相推销商品、或以各种服务方式谋取利益。
两项禁止
-/
def check_b7c3d480147a_23 : Branch := ⟨.bb, "", "学校", "违反国家和自治区规定收取费用", "向学生推销或者变相推销商品、或以各种服务方式谋取利益"⟩
theorem rule_b7c3d480147a_23 (e) :
    evaluate check_b7c3d480147a_23 e = .opposed ↔ Violated check_b7c3d480147a_23 e :=
  conflict_iff _ _
example : tests check_b7c3d480147a_23 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《西藏自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca333184e53af
原文节选
第十一条（节选）　常委会听取和审议专项工作报告前，常委会办事机构应当将各方面意见汇总，交由本级人民政府、监察委员会、人民法院或者人民检察院研究并在专项工作报告中作出回应。
分句条件义务
-/
def check_f88e84215aea_11 : Branch := ⟨.d, "常委会听取和审议专项工作报告前", "常委会办事机构", "将各方面意见汇总，交由本级人民政府、监察委员会、人民法院或者人民检察院研究并在专项工作报告中作出回应", ""⟩
theorem rule_f88e84215aea_11 (e) :
    evaluate check_f88e84215aea_11 e = .opposed ↔ Violated check_f88e84215aea_11 e :=
  conflict_iff _ _
example : tests check_f88e84215aea_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca333184e53af
原文节选
第十二条（节选）　人民政府、监察委员会、人民法院或者人民检察院对报告修改后，应当在常委会举行会议的十日前送交常委会；
分句条件义务
-/
def check_f88e84215aea_12 : Branch := ⟨.d, "人民政府、监察委员会、人民法院或者人民检察院对报告修改后", "", "在常委会举行会议的十日前送交常委会", ""⟩
theorem rule_f88e84215aea_12 (e) :
    evaluate check_f88e84215aea_12 e = .opposed ↔ Violated check_f88e84215aea_12 e :=
  conflict_iff _ _
example : tests check_f88e84215aea_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc98db5775c04
原文节选
第十七条（节选）　没有条件开垦或者开垦的耕地不符合要求的，应当按照自治区有关规定缴纳耕地开垦费，专款用于开垦新的耕地。
分句条件义务
-/
def check_b0e19c782bc7_17 : Branch := ⟨.d, "没有条件开垦或者开垦的耕地不符合要求的", "", "按照自治区有关规定缴纳耕地开垦费，专款用于开垦新的耕地", ""⟩
theorem rule_b0e19c782bc7_17 (e) :
    evaluate check_b0e19c782bc7_17 e = .opposed ↔ Violated check_b0e19c782bc7_17 e :=
  conflict_iff _ _
example : tests check_b0e19c782bc7_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc98db5775c04
原文节选
第二十条（节选）　一年以上未动工建设的，应当按照规定缴纳闲置费；
分句条件义务
-/
def check_b0e19c782bc7_20 : Branch := ⟨.d, "一年以上未动工建设的", "", "按照规定缴纳闲置费", ""⟩
theorem rule_b0e19c782bc7_20 (e) :
    evaluate check_b0e19c782bc7_20 e = .opposed ↔ Violated check_b0e19c782bc7_20 e :=
  conflict_iff _ _
example : tests check_b0e19c782bc7_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc98db5775c04
原文节选
第二十八条（节选）　需要申请选址意见书的，自然资源主管部门应当将建设项目用地选址和用地预审合并办理，核发建设项目用地预审与选址意见书。
分句条件义务
-/
def check_b0e19c782bc7_28 : Branch := ⟨.d, "需要申请选址意见书的", "自然资源主管部门", "将建设项目用地选址和用地预审合并办理，核发建设项目用地预审与选址意见书", ""⟩
theorem rule_b0e19c782bc7_28 (e) :
    evaluate check_b0e19c782bc7_28 e = .opposed ↔ Violated check_b0e19c782bc7_28 e :=
  conflict_iff _ _
example : tests check_b0e19c782bc7_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f270e70bb0c3a
原文节选
第二十八条（节选）　在讨论决定土地权益等事项时，不得以妇女未婚、结婚、离婚、丧偶为由，侵害妇女在农村土地承包经营、集体收益分配、股权分配、土地征收补偿费使用分配以及宅基地分配、使用等方面依法享有的与男子平等的权益。
分句条件禁止
-/
def check_c06d4353a3e2_28 : Branch := ⟨.b, "在讨论决定土地权益等事项时", "", "以妇女未婚、结婚、离婚、丧偶为由，侵害妇女在农村土地承包经营、集体收益分配、股权分配、土地征收补偿费使用分配以及宅基地分配、使用等方面依法享有的与男子平等的权益", ""⟩
theorem rule_c06d4353a3e2_28 (e) :
    evaluate check_c06d4353a3e2_28 e = .opposed ↔ Violated check_c06d4353a3e2_28 e :=
  conflict_iff _ _
example : tests check_c06d4353a3e2_28 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c80c03893104b
原文节选
第十一条（节选）　用人单位有会员二十五人以上的，应当建立基层工会委员会；
分句条件义务
-/
def check_6b3e1c481ee2_11 : Branch := ⟨.d, "用人单位有会员二十五人以上的", "", "建立基层工会委员会", ""⟩
theorem rule_6b3e1c481ee2_11 (e) :
    evaluate check_6b3e1c481ee2_11 e = .opposed ↔ Violated check_6b3e1c481ee2_11 e :=
  conflict_iff _ _
example : tests check_6b3e1c481ee2_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文节选
第二十三条（节选）　劝返无效的，应当及时向乡镇人民政府（街道办事处）和县级人民政府教育行政部门书面报告。
分句条件义务
-/
def check_4bf38e4a815f_23 : Branch := ⟨.d, "劝返无效的", "", "及时向乡镇人民政府（街道办事处）和县级人民政府教育行政部门书面报告", ""⟩
theorem rule_4bf38e4a815f_23 (e) :
    evaluate check_4bf38e4a815f_23 e = .opposed ↔ Violated check_4bf38e4a815f_23 e :=
  conflict_iff _ _
example : tests check_4bf38e4a815f_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文节选
第六十二条（节选）　未成年被害人、证人是女性的，应当由女性工作人员进行。
分句条件义务
-/
def check_4bf38e4a815f_62 : Branch := ⟨.d, "未成年被害人、证人是女性的", "", "由女性工作人员进行", ""⟩
theorem rule_4bf38e4a815f_62 (e) :
    evaluate check_4bf38e4a815f_62 e = .opposed ↔ Violated check_4bf38e4a815f_62 e :=
  conflict_iff _ _
example : tests check_4bf38e4a815f_62 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文节选
第六十六条（节选）　公安机关、人民检察院、人民法院在办理案件过程中发现未成年人的父母或者其他监护人存在上述情形的，应当予以训诫，并责令其接受家庭教育指导。
条件下的两项义务
-/
def check_4bf38e4a815f_66 : Branch := ⟨.dd, "公安机关、人民检察院、人民法院在办理案件过程中发现未成年人的父母或者其他监护人存在上述情形的", "", "予以训诫", "责令其接受家庭教育指导"⟩
theorem rule_4bf38e4a815f_66 (e) :
    evaluate check_4bf38e4a815f_66 e = .opposed ↔ Violated check_4bf38e4a815f_66 e :=
  conflict_iff _ _
example : tests check_4bf38e4a815f_66 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f56fa535a3
原文节选
第三十六条（节选）　任何单位和个人不得伪造、变造、篡改档案，不得擅自销毁档案。
两项禁止
-/
def check_2baa97a9bbce_36 : Branch := ⟨.bb, "", "任何单位和个人", "伪造、变造、篡改档案", "擅自销毁档案"⟩
theorem rule_2baa97a9bbce_36 (e) :
    evaluate check_2baa97a9bbce_36 e = .opposed ↔ Violated check_2baa97a9bbce_36 e :=
  conflict_iff _ _
example : tests check_2baa97a9bbce_36 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《西藏自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f56fa535a3
原文节选
第四十七条（节选）　公民、法人或者其他组织利用档案的，应当保持档案的完整和安全，不得勾抹、描摹、涂改或者剪裁、抽取档案。
条件下的义务与禁止
-/
def check_2baa97a9bbce_47 : Branch := ⟨.db, "公民、法人或者其他组织利用档案的", "", "保持档案的完整和安全", "勾抹、描摹、涂改或者剪裁、抽取档案"⟩
theorem rule_2baa97a9bbce_47 (e) :
    evaluate check_2baa97a9bbce_47 e = .opposed ↔ Violated check_2baa97a9bbce_47 e :=
  conflict_iff _ _
example : tests check_2baa97a9bbce_47 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f167801f21318
原文节选
第四十三条（节选）　木材经营加工企业应当建立原料和产品出入库台账，不得伪造、涂改。
义务与禁止
-/
def check_e48b5233847f_43 : Branch := ⟨.db, "", "木材经营加工企业", "建立原料和产品出入库台账", "伪造、涂改"⟩
theorem rule_e48b5233847f_43 (e) :
    evaluate check_e48b5233847f_43 e = .opposed ↔ Violated check_e48b5233847f_43 e :=
  conflict_iff _ _
example : tests check_e48b5233847f_43 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《西藏自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752e65b9a44d8
原文节选
第六十条（节选）　残疾人联合会对残疾人通过诉讼维护其合法权益需要帮助的，应当给予支持；
分句条件义务
-/
def check_1dfd55235607_60 : Branch := ⟨.d, "残疾人联合会对残疾人通过诉讼维护其合法权益需要帮助的", "", "给予支持", ""⟩
theorem rule_1dfd55235607_60 (e) :
    evaluate check_1dfd55235607_60 e = .opposed ↔ Violated check_1dfd55235607_60 e :=
  conflict_iff _ _
example : tests check_1dfd55235607_60 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c1b5a7240f
原文节选
第十四条（节选）　需要修改的，应当按照规划编制程序报原批准机关批准。
分句条件义务
-/
def check_e236ca883642_14 : Branch := ⟨.d, "需要修改的", "", "按照规划编制程序报原批准机关批准", ""⟩
theorem rule_e236ca883642_14 (e) :
    evaluate check_e236ca883642_14 e = .opposed ↔ Violated check_e236ca883642_14 e :=
  conflict_iff _ _
example : tests check_e236ca883642_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c0599c2408
原文节选
第三十五条（节选）　在河道、湖泊管理范围内进行采砂、取土以及开采其他矿产资源的，应当向所在地县级以上人民政府水行政主管部门依法申请许可证；
分句条件义务
-/
def check_2a384ddce6c1_35 : Branch := ⟨.d, "在河道、湖泊管理范围内进行采砂、取土以及开采其他矿产资源的", "", "向所在地县级以上人民政府水行政主管部门依法申请许可证", ""⟩
theorem rule_2a384ddce6c1_35 (e) :
    evaluate check_2a384ddce6c1_35 e = .opposed ↔ Violated check_2a384ddce6c1_35 e :=
  conflict_iff _ _
example : tests check_2a384ddce6c1_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文节选
第二十八条（节选）　经营者制定的服务公约或者承诺等对消费者有利的，应当作为解决争议的依据；
分句条件义务
-/
def check_eb986fca3ed3_28 : Branch := ⟨.d, "经营者制定的服务公约或者承诺等对消费者有利的", "", "作为解决争议的依据", ""⟩
theorem rule_eb986fca3ed3_28 (e) :
    evaluate check_eb986fca3ed3_28 e = .opposed ↔ Violated check_eb986fca3ed3_28 e :=
  conflict_iff _ _
example : tests check_eb986fca3ed3_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文节选
第四十一条（节选）　供水、供电、供气、邮政、电信、有线电视等行业的公用企业、事业单位和其他独家经营者在提供商品或者服务时，不得强制、变相强制消费者购买、使用其提供的或者其指定经营者提供的商品或者服务，不得以不公平条款增加消费者义务。
条件下的两项禁止
-/
def check_eb986fca3ed3_41 : Branch := ⟨.bb, "供水、供电、供气、邮政、电信、有线电视等行业的公用企业、事业单位和其他独家经营者在提供商品或者服务时", "", "强制、变相强制消费者购买、使用其提供的或者其指定经营者提供的商品或者服务", "以不公平条款增加消费者义务"⟩
theorem rule_eb986fca3ed3_41 (e) :
    evaluate check_eb986fca3ed3_41 e = .opposed ↔ Violated check_eb986fca3ed3_41 e :=
  conflict_iff _ _
example : tests check_eb986fca3ed3_41 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文节选
第六十七条（节选）　经营者提供商品或者服务造成消费者人身伤害、残疾、死亡的，应当按照国家有关规定予以赔偿；
分句条件义务
-/
def check_eb986fca3ed3_67 : Branch := ⟨.d, "经营者提供商品或者服务造成消费者人身伤害、残疾、死亡的", "", "按照国家有关规定予以赔偿", ""⟩
theorem rule_eb986fca3ed3_67 (e) :
    evaluate check_eb986fca3ed3_67 e = .opposed ↔ Violated check_eb986fca3ed3_67 e :=
  conflict_iff _ _
example : tests check_eb986fca3ed3_67 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8af45d3f0820
原文节选
第八条（节选）　需要采集或者采伐自治区重点保护的天然种质资源的，应当经自治区人民政府农业农村、林业和草原主管部门批准。
分句条件义务
-/
def check_ff32757226c4_8 : Branch := ⟨.d, "需要采集或者采伐自治区重点保护的天然种质资源的", "", "经自治区人民政府农业农村、林业和草原主管部门批准", ""⟩
theorem rule_ff32757226c4_8 (e) :
    evaluate check_ff32757226c4_8 e = .opposed ↔ Violated check_ff32757226c4_8 e :=
  conflict_iff _ _
example : tests check_ff32757226c4_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8af45d3f0820
原文节选
第十八条（节选）　未经登记的，不得发布广告、推广，不得以登记品种的名义销售。
条件下的两项禁止
-/
def check_ff32757226c4_18 : Branch := ⟨.bb, "未经登记的", "", "发布广告、推广", "以登记品种的名义销售"⟩
theorem rule_ff32757226c4_18 (e) :
    evaluate check_ff32757226c4_18 e = .opposed ↔ Violated check_ff32757226c4_18 e :=
  conflict_iff _ _
example : tests check_ff32757226c4_18 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca348ad506fa3
原文节选
第二十六条（节选）　有条件的，应当向公众开放普及科学技术的场馆或者设施，组织开展科学技术普及活动。
分句条件义务
-/
def check_54079843570b_26 : Branch := ⟨.d, "有条件的", "", "向公众开放普及科学技术的场馆或者设施，组织开展科学技术普及活动", ""⟩
theorem rule_54079843570b_26 (e) :
    evaluate check_54079843570b_26 e = .opposed ↔ Violated check_54079843570b_26 e :=
  conflict_iff _ _
example : tests check_54079843570b_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术进步法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca348ad506fa3
原文节选
第三十八条（节选）　科学技术人员在艰苦、边远地区和基层一线或者恶劣、危险、有毒有害环境中工作的，所在单位应当按照国家和自治区有关规定给予补贴，提供相应的职业健康卫生保护和安全保障。
分句条件义务
-/
def check_54079843570b_38 : Branch := ⟨.d, "科学技术人员在艰苦、边远地区和基层一线或者恶劣、危险、有毒有害环境中工作的", "所在单位", "按照国家和自治区有关规定给予补贴，提供相应的职业健康卫生保护和安全保障", ""⟩
theorem rule_54079843570b_38 (e) :
    evaluate check_54079843570b_38 e = .opposed ↔ Violated check_54079843570b_38 e :=
  conflict_iff _ _
example : tests check_54079843570b_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fdacba24d56
原文节选
第十九条（节选）　开展公开募捐的，应当取得同级人民政府民政部门发给的公开募捐资格证书；
分句条件义务
-/
def check_6a78d5be8e88_19 : Branch := ⟨.d, "开展公开募捐的", "", "取得同级人民政府民政部门发给的公开募捐资格证书", ""⟩
theorem rule_6a78d5be8e88_19 (e) :
    evaluate check_6a78d5be8e88_19 e = .opposed ↔ Violated check_6a78d5be8e88_19 e :=
  conflict_iff _ _
example : tests check_6a78d5be8e88_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866cb152591
原文节选
第五十一条（节选）　境外的组织、个人需要在自治区行政区域内进行统计调查活动的，应当按照国家有关规定，委托具有涉外调查资格的机构进行并报经自治区人民政府统计机构审批。
分句条件义务
-/
def check_e43192586c54_51 : Branch := ⟨.d, "境外的组织、个人需要在自治区行政区域内进行统计调查活动的", "", "按照国家有关规定，委托具有涉外调查资格的机构进行并报经自治区人民政府统计机构审批", ""⟩
theorem rule_e43192586c54_51 (e) :
    evaluate check_e43192586c54_51 e = .opposed ↔ Violated check_e43192586c54_51 e :=
  conflict_iff _ _
example : tests check_e43192586c54_51 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed102b2cce
原文节选
第十一条（节选）　子女或者有赡养义务的孙子女、外孙子女、遗赠扶养义务人应当主动关心、照料年迈病残或者丧失自理能力的老年人，不得侮辱、虐待、遗弃老年人。
义务与禁止
-/
def check_d526e8aaf9ea_11 : Branch := ⟨.db, "", "子女或者有赡养义务的孙子女、外孙子女、遗赠扶养义务人", "主动关心、照料年迈病残或者丧失自理能力的老年人", "侮辱、虐待、遗弃老年人"⟩
theorem rule_d526e8aaf9ea_11 (e) :
    evaluate check_d526e8aaf9ea_11 e = .opposed ↔ Violated check_d526e8aaf9ea_11 e :=
  conflict_iff _ _
example : tests check_d526e8aaf9ea_11 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《西藏自治区实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e891a953b93
原文节选
第十六条（节选）　草原使用或经营中发生争议的，应当按照勘界执行；
分句条件义务
-/
def check_8d22e6f31869_16 : Branch := ⟨.d, "草原使用或经营中发生争议的", "", "按照勘界执行", ""⟩
theorem rule_8d22e6f31869_16 (e) :
    evaluate check_8d22e6f31869_16 e = .opposed ↔ Violated check_8d22e6f31869_16 e :=
  conflict_iff _ _
example : tests check_8d22e6f31869_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e891a953b93
原文节选
第三十八条（节选）　开采矿产资源的，应当依法办理有关手续。
分句条件义务
-/
def check_8d22e6f31869_38 : Branch := ⟨.d, "开采矿产资源的", "", "依法办理有关手续", ""⟩
theorem rule_8d22e6f31869_38 (e) :
    evaluate check_8d22e6f31869_38 e = .opposed ↔ Violated check_8d22e6f31869_38 e :=
  conflict_iff _ _
example : tests check_8d22e6f31869_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e891a953b93
原文节选
第四十二条（节选）　确需拆除的，应当经所在地人民政府同意。
分句条件义务
-/
def check_8d22e6f31869_42 : Branch := ⟨.d, "确需拆除的", "", "经所在地人民政府同意", ""⟩
theorem rule_8d22e6f31869_42 (e) :
    evaluate check_8d22e6f31869_42 e = .opposed ↔ Violated check_8d22e6f31869_42 e :=
  conflict_iff _ _
example : tests check_8d22e6f31869_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019780ed630c76ce
原文节选
第三十条（节选）　各级人民政府野生动物行政主管部门的工作人员在执行任务时，必须出示人民政府野生动物行政主管部门颁发的有效证件；
分句条件义务
-/
def check_87584af74f84_30 : Branch := ⟨.d, "各级人民政府野生动物行政主管部门的工作人员在执行任务时", "", "出示人民政府野生动物行政主管部门颁发的有效证件", ""⟩
theorem rule_87584af74f84_30 (e) :
    evaluate check_87584af74f84_30 e = .opposed ↔ Violated check_87584af74f84_30 e :=
  conflict_iff _ _
example : tests check_87584af74f84_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac2e875e24bf
原文节选
第十四条（节选）　确认影响水库安全和管理的，应当拆除。
分句条件义务
-/
def check_ccf0a55f88fc_14 : Branch := ⟨.d, "确认影响水库安全和管理的", "", "拆除", ""⟩
theorem rule_ccf0a55f88fc_14 (e) :
    evaluate check_ccf0a55f88fc_14 e = .opposed ↔ Violated check_ccf0a55f88fc_14 e :=
  conflict_iff _ _
example : tests check_ccf0a55f88fc_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文节选
第十五条（节选）　因震情形势变化和经济社会发展的需要确需修改的，应当按照原审批程序报送审批。
分句条件义务
-/
def check_c8a4fd7ea7a5_15 : Branch := ⟨.d, "因震情形势变化和经济社会发展的需要确需修改的", "", "按照原审批程序报送审批", ""⟩
theorem rule_c8a4fd7ea7a5_15 (e) :
    evaluate check_c8a4fd7ea7a5_15 e = .opposed ↔ Violated check_c8a4fd7ea7a5_15 e :=
  conflict_iff _ _
example : tests check_c8a4fd7ea7a5_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文节选
第二十四条（节选）　任何单位和个人不得侵占、毁损、拆除或者擅自移动地震监测设施，不得危害地震观测环境。
两项禁止
-/
def check_c8a4fd7ea7a5_24 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、毁损、拆除或者擅自移动地震监测设施", "危害地震观测环境"⟩
theorem rule_c8a4fd7ea7a5_24 (e) :
    evaluate check_c8a4fd7ea7a5_24 e = .opposed ↔ Violated check_c8a4fd7ea7a5_24 e :=
  conflict_iff _ _
example : tests check_c8a4fd7ea7a5_24 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文节选
第六十三条（节选）　重大、较大及一般地震灾害发生后，自治区人民政府应当根据实际需要，组织有关部门和地震灾区的市（地）、县（市、区）人民政府编制地震灾后恢复重建规划。
分句条件义务
-/
def check_c8a4fd7ea7a5_63 : Branch := ⟨.d, "重大、较大及一般地震灾害发生后", "自治区人民政府", "根据实际需要，组织有关部门和地震灾区的市（地）、县（市、区）人民政府编制地震灾后恢复重建规划", ""⟩
theorem rule_c8a4fd7ea7a5_63 (e) :
    evaluate check_c8a4fd7ea7a5_63 e = .opposed ↔ Violated check_c8a4fd7ea7a5_63 e :=
  conflict_iff _ _
example : tests check_c8a4fd7ea7a5_63 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2c8b832a8
原文节选
第二十五条（节选）　发现保护规划未能有效实施或者保护工作不力的，应当及时纠正、处理。
分句条件义务
-/
def check_2f78473c90f6_25 : Branch := ⟨.d, "发现保护规划未能有效实施或者保护工作不力的", "", "及时纠正、处理", ""⟩
theorem rule_2f78473c90f6_25 (e) :
    evaluate check_2f78473c90f6_25 e = .opposed ↔ Violated check_2f78473c90f6_25 e :=
  conflict_iff _ _
example : tests check_2f78473c90f6_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbe259c45548
原文节选
第十五条（节选）　发现未成年学生可能患有精神障碍的，应当立即告知其父母或者其他监护人送相关专业机构诊治；
分句条件义务
-/
def check_b7d1c1323c52_15 : Branch := ⟨.d, "发现未成年学生可能患有精神障碍的", "", "立即告知其父母或者其他监护人送相关专业机构诊治", ""⟩
theorem rule_b7d1c1323c52_15 (e) :
    evaluate check_b7d1c1323c52_15 e = .opposed ↔ Violated check_b7d1c1323c52_15 e :=
  conflict_iff _ _
example : tests check_b7d1c1323c52_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019afbe259c45548
原文节选
第二十四条（节选）　学校、村（居）民委员会发现未成年人有严重不良行为的，应当及时制止、加强管教，并向公安机关报告。
条件下的两项义务
-/
def check_b7d1c1323c52_24 : Branch := ⟨.dd, "学校、村（居）民委员会发现未成年人有严重不良行为的", "", "及时制止、加强管教", "向公安机关报告"⟩
theorem rule_b7d1c1323c52_24 (e) :
    evaluate check_b7d1c1323c52_24 e = .opposed ↔ Violated check_b7d1c1323c52_24 e :=
  conflict_iff _ _
example : tests check_b7d1c1323c52_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第二十二条（节选）　国家机关、人民团体、企业事业单位以及其他社会组织在资源权属争议、征地拆迁、工程建设、环境保护、教育卫生、跟踪帮扶、招录招聘、就学就业、劳动争议、婚姻家庭等领域作出重大决策前，应当对可能引起的社会稳定风险进行分析评估，提出防范和化解风险措施。
分句条件义务
-/
def check_80f33d97f99c_22 : Branch := ⟨.d, "国家机关、人民团体、企业事业单位以及其他社会组织在资源权属争议、征地拆迁、工程建设、环境保护、教育卫生、跟踪帮扶、招录招聘、就学就业、劳动争议、婚姻家庭等领域作出重大决策前", "", "对可能引起的社会稳定风险进行分析评估，提出防范和化解风险措施", ""⟩
theorem rule_80f33d97f99c_22 (e) :
    evaluate check_80f33d97f99c_22 e = .opposed ↔ Violated check_80f33d97f99c_22 e :=
  conflict_iff _ _
example : tests check_80f33d97f99c_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019afbeb461e56dd
原文节选
第七条（节选）　任何企业或者个人不得涂改、倒卖、出租、出借资质证书或者以其他形式非法转让资质证书，不得超出资质范围从事建筑活动。
两项禁止
-/
def check_06ac4c5cfcec_7 : Branch := ⟨.bb, "", "任何企业或者个人", "涂改、倒卖、出租、出借资质证书或者以其他形式非法转让资质证书", "超出资质范围从事建筑活动"⟩
theorem rule_06ac4c5cfcec_7 (e) :
    evaluate check_06ac4c5cfcec_7 e = .opposed ↔ Violated check_06ac4c5cfcec_7 e :=
  conflict_iff _ _
example : tests check_06ac4c5cfcec_7 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《西藏自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019afbeb461e56dd
原文节选
第二十一条（节选）　建设单位应当按照合同约定及时拨付工程款，不得将未完成审计和财务评价作为延期支付工程款、拖欠和拒付工程款的理由。
义务与禁止
-/
def check_06ac4c5cfcec_21 : Branch := ⟨.db, "", "建设单位", "按照合同约定及时拨付工程款", "将未完成审计和财务评价作为延期支付工程款、拖欠和拒付工程款的理由"⟩
theorem rule_06ac4c5cfcec_21 (e) :
    evaluate check_06ac4c5cfcec_21 e = .opposed ↔ Violated check_06ac4c5cfcec_21 e :=
  conflict_iff _ _
example : tests check_06ac4c5cfcec_21 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《西藏自治区建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcefa83dee
原文节选
第三十二条（节选）　建设工程施工实行总承包的，总承包单位应当对全部建设工程施工现场的安全生产管理负责；
分句条件义务
-/
def check_0fc350cb0dbe_32 : Branch := ⟨.d, "建设工程施工实行总承包的", "总承包单位", "对全部建设工程施工现场的安全生产管理负责", ""⟩
theorem rule_0fc350cb0dbe_32 (e) :
    evaluate check_0fc350cb0dbe_32 e = .opposed ↔ Violated check_0fc350cb0dbe_32 e :=
  conflict_iff _ _
example : tests check_0fc350cb0dbe_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcefa83dee
原文节选
第五十二条（节选）　住房和城乡建设主管部门或者其他有关部门在建设工程安全生产监督检查中发现勘察、设计、施工、工程监理、检验检测等单位不符合相应资质条件的，应当责令其限期改正；
分句条件义务
-/
def check_0fc350cb0dbe_52 : Branch := ⟨.d, "住房和城乡建设主管部门或者其他有关部门在建设工程安全生产监督检查中发现勘察、设计、施工、工程监理、检验检测等单位不符合相应资质条件的", "", "责令其限期改正", ""⟩
theorem rule_0fc350cb0dbe_52 (e) :
    evaluate check_0fc350cb0dbe_52 e = .opposed ↔ Violated check_0fc350cb0dbe_52 e :=
  conflict_iff _ _
example : tests check_0fc350cb0dbe_52 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faf20e3bd5
原文节选
第九条（节选）　组织未成年人参加志愿服务活动的，应当符合其年龄身心状况，并征得其监护人同意。
条件下的两项义务
-/
def check_4981980315b6_9 : Branch := ⟨.dd, "组织未成年人参加志愿服务活动的", "", "符合其年龄身心状况", "征得其监护人同意"⟩
theorem rule_4981980315b6_9 (e) :
    evaluate check_4981980315b6_9 e = .opposed ↔ Violated check_4981980315b6_9 e :=
  conflict_iff _ _
example : tests check_4981980315b6_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f35d960a1
原文节选
第二十二条（节选）　旱情解除后，应当及时解除相关应急措施，并及时通报有关部门。
条件下的两项义务
-/
def check_cc96109000b4_22 : Branch := ⟨.dd, "旱情解除后", "", "及时解除相关应急措施", "及时通报有关部门"⟩
theorem rule_cc96109000b4_22 (e) :
    evaluate check_cc96109000b4_22 e = .opposed ↔ Violated check_cc96109000b4_22 e :=
  conflict_iff _ _
example : tests check_cc96109000b4_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f35d960a1
原文节选
第二十四条（节选）　特大干旱旱情缓解后，自治区人民政府防汛抗旱指挥机构应当以公告形式宣布结束紧急抗旱期，并及时报告国家防汛抗旱总指挥部。
条件下的两项义务
-/
def check_cc96109000b4_24 : Branch := ⟨.dd, "特大干旱旱情缓解后", "自治区人民政府防汛抗旱指挥机构", "以公告形式宣布结束紧急抗旱期", "及时报告国家防汛抗旱总指挥部"⟩
theorem rule_cc96109000b4_24 (e) :
    evaluate check_cc96109000b4_24 e = .opposed ↔ Violated check_cc96109000b4_24 e :=
  conflict_iff _ _
example : tests check_cc96109000b4_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f35d960a1
原文节选
第二十五条（节选）　旱情缓解后，有关人民政府防汛抗旱指挥机构应当及时归还紧急抗旱期征用的物资、设备、交通运输工具等，并按照有关法律规定给予补偿。
条件下的两项义务
-/
def check_cc96109000b4_25 : Branch := ⟨.dd, "旱情缓解后", "有关人民政府防汛抗旱指挥机构", "及时归还紧急抗旱期征用的物资、设备、交通运输工具等", "按照有关法律规定给予补偿"⟩
theorem rule_cc96109000b4_25 (e) :
    evaluate check_cc96109000b4_25 e = .opposed ↔ Violated check_cc96109000b4_25 e :=
  conflict_iff _ _
example : tests check_cc96109000b4_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f35d960a1
原文节选
第二十九条（节选）　旱情缓解后，县级以上人民政府水行政主管部门应当对水利工程进行检查评估，并及时组织修复遭受干旱灾害损坏的水利工程；
条件下的两项义务
-/
def check_cc96109000b4_29 : Branch := ⟨.dd, "旱情缓解后", "县级以上人民政府水行政主管部门", "对水利工程进行检查评估", "及时组织修复遭受干旱灾害损坏的水利工程"⟩
theorem rule_cc96109000b4_29 (e) :
    evaluate check_cc96109000b4_29 e = .opposed ↔ Violated check_cc96109000b4_29 e :=
  conflict_iff _ _
example : tests check_cc96109000b4_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区拉萨南北山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda34076d47f5
原文节选
第十二条（节选）　承包方不履行管护责任的，应当依照法律、协议承担责任；
分句条件义务
-/
def check_c480ad08e44b_12 : Branch := ⟨.d, "承包方不履行管护责任的", "", "依照法律、协议承担责任", ""⟩
theorem rule_c480ad08e44b_12 (e) :
    evaluate check_c480ad08e44b_12 e = .opposed ↔ Violated check_c480ad08e44b_12 e :=
  conflict_iff _ _
example : tests check_c480ad08e44b_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文节选
第三十六条（节选）　未经审查的，不得演出、展览。
分句条件禁止
-/
def check_b62d991f8e76_36 : Branch := ⟨.b, "未经审查的", "", "演出、展览", ""⟩
theorem rule_b62d991f8e76_36 (e) :
    evaluate check_b62d991f8e76_36 e = .opposed ↔ Violated check_b62d991f8e76_36 e :=
  conflict_iff _ _
example : tests check_b62d991f8e76_36 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16932ba812fa
原文节选
第二十六条（节选）　需要配合进行考古发掘工作的，自治区人民政府文物行政部门应当在勘探工作的基础上提出发掘计划，报国务院文物行政部门批准。
分句条件义务
-/
def check_51bd77633b37_26 : Branch := ⟨.d, "需要配合进行考古发掘工作的", "自治区人民政府文物行政部门", "在勘探工作的基础上提出发掘计划，报国务院文物行政部门批准", ""⟩
theorem rule_51bd77633b37_26 (e) :
    evaluate check_51bd77633b37_26 e = .opposed ↔ Violated check_51bd77633b37_26 e :=
  conflict_iff _ _
example : tests check_51bd77633b37_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16932ba812fa
原文节选
第三十四条（节选）　交换馆藏文物的，应当经自治区人民政府文物行政部门批准，并报国务院文物行政部门备案。
条件下的两项义务
-/
def check_51bd77633b37_34 : Branch := ⟨.dd, "交换馆藏文物的", "", "经自治区人民政府文物行政部门批准", "报国务院文物行政部门备案"⟩
theorem rule_51bd77633b37_34 (e) :
    evaluate check_51bd77633b37_34 e = .opposed ↔ Violated check_51bd77633b37_34 e :=
  conflict_iff _ _
example : tests check_51bd77633b37_34 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16932ba812fa
原文节选
第三十八条（节选）　文物销售单位不得从事文物拍卖经营活动，不得设立文物拍卖企业。
两项禁止
-/
def check_51bd77633b37_38 : Branch := ⟨.bb, "", "文物销售单位", "从事文物拍卖经营活动", "设立文物拍卖企业"⟩
theorem rule_51bd77633b37_38 (e) :
    evaluate check_51bd77633b37_38 e = .opposed ↔ Violated check_51bd77633b37_38 e :=
  conflict_iff _ _
example : tests check_51bd77633b37_38 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文节选
第四十三条（节选）　合并团的，不得将不同游览行程和不同服务标准的游客合并同一团队接待。
分句条件禁止
-/
def check_88912db05c36_43 : Branch := ⟨.b, "合并团的", "", "将不同游览行程和不同服务标准的游客合并同一团队接待", ""⟩
theorem rule_88912db05c36_43 (e) :
    evaluate check_88912db05c36_43 e = .opposed ↔ Violated check_88912db05c36_43 e :=
  conflict_iff _ _
example : tests check_88912db05c36_43 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017cdddc106e061a
原文节选
第七十八条（节选）　对于举报、投诉内容不属于本部门职责范围的，应当及时书面通知并移交有关部门查处。
分句条件义务
-/
def check_88912db05c36_78 : Branch := ⟨.d, "对于举报、投诉内容不属于本部门职责范围的", "", "及时书面通知并移交有关部门查处", ""⟩
theorem rule_88912db05c36_78 (e) :
    evaluate check_88912db05c36_78 e = .opposed ↔ Violated check_88912db05c36_78 e :=
  conflict_iff _ _
example : tests check_88912db05c36_78 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文节选
第四十条（节选）　任何单位或者个人不得损坏或者擅自拆除无线电监测设施，不得妨碍其正常运行。
两项禁止
-/
def check_0bb85db506d1_40 : Branch := ⟨.bb, "", "任何单位或者个人", "损坏或者擅自拆除无线电监测设施", "妨碍其正常运行"⟩
theorem rule_0bb85db506d1_40 (e) :
    evaluate check_0bb85db506d1_40 e = .opposed ↔ Violated check_0bb85db506d1_40 e :=
  conflict_iff _ _
example : tests check_0bb85db506d1_40 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文节选
第四十七条（节选）　被检查单位或者个人应当予以配合，不得拒绝、妨碍或者阻挠。
义务与禁止
-/
def check_0bb85db506d1_47 : Branch := ⟨.db, "", "被检查单位或者个人", "予以配合", "拒绝、妨碍或者阻挠"⟩
theorem rule_0bb85db506d1_47 (e) :
    evaluate check_0bb85db506d1_47 e = .opposed ↔ Violated check_0bb85db506d1_47 e :=
  conflict_iff _ _
example : tests check_0bb85db506d1_47 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《西藏自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790724c1125d4b
原文节选
第四十九条（节选）　任何单位或者个人不得向境外组织或者个人提供涉及国家安全的境内电波参数资料，不得利用无线电从事影响民族团结、社会和谐稳定的活动。
两项禁止
-/
def check_0bb85db506d1_49 : Branch := ⟨.bb, "", "任何单位或者个人", "向境外组织或者个人提供涉及国家安全的境内电波参数资料", "利用无线电从事影响民族团结、社会和谐稳定的活动"⟩
theorem rule_0bb85db506d1_49 (e) :
    evaluate check_0bb85db506d1_49 e = .opposed ↔ Violated check_0bb85db506d1_49 e :=
  conflict_iff _ _
example : tests check_0bb85db506d1_49 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《西藏自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766eba74ea01fa
原文节选
第三十五条（节选）　村民委员会成员因被罢免或辞职出现缺额时，应当按照村民委员会的选举程序及时进行补选，补选工作由村民委员会主持。
分句条件义务
-/
def check_86caae73d734_35 : Branch := ⟨.d, "村民委员会成员因被罢免或辞职出现缺额时", "", "按照村民委员会的选举程序及时进行补选，补选工作由村民委员会主持", ""⟩
theorem rule_86caae73d734_35 (e) :
    evaluate check_86caae73d734_35 e = .opposed ↔ Violated check_86caae73d734_35 e :=
  conflict_iff _ _
example : tests check_86caae73d734_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文节选
第二十条（节选）　需要民用机场所在地县（市、区）人民政府或者相关主管部门予以配合的，应当立即报告民用机场所在地县（市、区）人民政府或者相关主管部门。
分句条件义务
-/
def check_655d09f74285_20 : Branch := ⟨.d, "需要民用机场所在地县（市、区）人民政府或者相关主管部门予以配合的", "", "立即报告民用机场所在地县（市、区）人民政府或者相关主管部门", ""⟩
theorem rule_655d09f74285_20 (e) :
    evaluate check_655d09f74285_20 e = .opposed ↔ Violated check_655d09f74285_20 e :=
  conflict_iff _ _
example : tests check_655d09f74285_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf018616a04d97752a
原文节选
第十条（节选）　需要迁移国家基准气候站、基本气象站及其设施的，应当提前经自治区气象主管机构报国务院气象主管机构批准。
分句条件义务
-/
def check_dab0a617fa17_10 : Branch := ⟨.d, "需要迁移国家基准气候站、基本气象站及其设施的", "", "提前经自治区气象主管机构报国务院气象主管机构批准", ""⟩
theorem rule_dab0a617fa17_10 (e) :
    evaluate check_dab0a617fa17_10 e = .opposed ↔ Violated check_dab0a617fa17_10 e :=
  conflict_iff _ _
example : tests check_dab0a617fa17_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752f133494531
原文节选
第十二条（节选）　水利工程竣工后，建设单位应当按照国家和自治区有关水利工程竣工验收的规定，及时申请水行政主管部门进行竣工验收。
分句条件义务
-/
def check_f40b13485c62_12 : Branch := ⟨.d, "水利工程竣工后", "建设单位", "按照国家和自治区有关水利工程竣工验收的规定，及时申请水行政主管部门进行竣工验收", ""⟩
theorem rule_f40b13485c62_12 (e) :
    evaluate check_f40b13485c62_12 e = .opposed ↔ Violated check_f40b13485c62_12 e :=
  conflict_iff _ _
example : tests check_f40b13485c62_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752f133494531
原文节选
第十三条（节选）　国家投资兴建的水利工程竣工验收合格的，建设单位应当向相应的国有资产管理部门进行水利工程产权登记，申领《国有资产产权登记证》；
分句条件义务
-/
def check_f40b13485c62_13 : Branch := ⟨.d, "国家投资兴建的水利工程竣工验收合格的", "建设单位", "向相应的国有资产管理部门进行水利工程产权登记，申领《国有资产产权登记证》", ""⟩
theorem rule_f40b13485c62_13 (e) :
    evaluate check_f40b13485c62_13 e = .opposed ↔ Violated check_f40b13485c62_13 e :=
  conflict_iff _ _
example : tests check_f40b13485c62_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a139c366f43f45
原文节选
第二十二条（节选）　对不符合国家和自治区有关规定的，应当依法处理。
分句条件义务
-/
def check_1b3607fc53e0_22 : Branch := ⟨.d, "对不符合国家和自治区有关规定的", "", "依法处理", ""⟩
theorem rule_1b3607fc53e0_22 (e) :
    evaluate check_1b3607fc53e0_22 e = .opposed ↔ Violated check_1b3607fc53e0_22 e :=
  conflict_iff _ _
example : tests check_1b3607fc53e0_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeba5c511626
原文节选
第二十条（节选）　地方性法规、政府规章的制定过程中，应当通过公开征求意见、召开座谈会、论证会等形式扩大社会公众参与，把法治宣传教育纳入制定过程。
分句条件义务
-/
def check_ea614c42eb4b_20 : Branch := ⟨.d, "地方性法规、政府规章的制定过程中", "", "通过公开征求意见、召开座谈会、论证会等形式扩大社会公众参与，把法治宣传教育纳入制定过程", ""⟩
theorem rule_ea614c42eb4b_20 (e) :
    evaluate check_ea614c42eb4b_20 e = .opposed ↔ Violated check_ea614c42eb4b_20 e :=
  conflict_iff _ _
example : tests check_ea614c42eb4b_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab6301e016d6
原文节选
第三十七条（节选）　流动人口中的成年育龄妇女在离开户籍所在地前，应当在户籍所在地乡(镇)人民政府或者街道办事处办理婚育证明；
分句条件义务
-/
def check_485bb695aa8b_37 : Branch := ⟨.d, "流动人口中的成年育龄妇女在离开户籍所在地前", "", "在户籍所在地乡(镇)人民政府或者街道办事处办理婚育证明", ""⟩
theorem rule_485bb695aa8b_37 (e) :
    evaluate check_485bb695aa8b_37 e = .opposed ↔ Violated check_485bb695aa8b_37 e :=
  conflict_iff _ _
example : tests check_485bb695aa8b_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区测绘条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0fe55d6822ab
原文节选
第二十三条（节选）　取得测绘资质的单位变更名称、注册地址或者法定代表人的，应当申请办理变更登记；
分句条件义务
-/
def check_b60c080c7ac0_23 : Branch := ⟨.d, "取得测绘资质的单位变更名称、注册地址或者法定代表人的", "", "申请办理变更登记", ""⟩
theorem rule_b60c080c7ac0_23 (e) :
    evaluate check_b60c080c7ac0_23 e = .opposed ↔ Violated check_b60c080c7ac0_23 e :=
  conflict_iff _ _
example : tests check_b60c080c7ac0_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区测绘条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0fe55d6822ab
原文节选
第三十六条（节选）　编制公益性地图的，应当表示水系、地貌、交通、居民点、行政区划、境界线等要素，不得进行地理要素的有偿标注和广告登载。
条件下的义务与禁止
-/
def check_b60c080c7ac0_36 : Branch := ⟨.db, "编制公益性地图的", "", "表示水系、地貌、交通、居民点、行政区划、境界线等要素", "进行地理要素的有偿标注和广告登载"⟩
theorem rule_b60c080c7ac0_36 (e) :
    evaluate check_b60c080c7ac0_36 e = .opposed ↔ Violated check_b60c080c7ac0_36 e :=
  conflict_iff _ _
example : tests check_b60c080c7ac0_36 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第二十五条（节选）　达到消防技术标准要求的，应当建立政府专职消防队。
分句条件义务
-/
def check_a62c00e7ea04_25 : Branch := ⟨.d, "达到消防技术标准要求的", "", "建立政府专职消防队", ""⟩
theorem rule_a62c00e7ea04_25 (e) :
    evaluate check_a62c00e7ea04_25 e = .opposed ↔ Violated check_a62c00e7ea04_25 e :=
  conflict_iff _ _
example : tests check_a62c00e7ea04_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第三十三条（节选）　未经消防设计审查或者审查不合格的，建设单位、施工单位不得施工。
分句条件禁止
-/
def check_a62c00e7ea04_33 : Branch := ⟨.b, "未经消防设计审查或者审查不合格的", "建设单位、施工单位", "施工", ""⟩
theorem rule_a62c00e7ea04_33 (e) :
    evaluate check_a62c00e7ea04_33 e = .opposed ↔ Violated check_a62c00e7ea04_33 e :=
  conflict_iff _ _
example : tests check_a62c00e7ea04_33 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第三十四条（节选）　其他建设工程经依法抽查不合格的，应当停止使用。
分句条件义务
-/
def check_a62c00e7ea04_34 : Branch := ⟨.d, "其他建设工程经依法抽查不合格的", "", "停止使用", ""⟩
theorem rule_a62c00e7ea04_34 (e) :
    evaluate check_a62c00e7ea04_34 e = .opposed ↔ Violated check_a62c00e7ea04_34 e :=
  conflict_iff _ _
example : tests check_a62c00e7ea04_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第三十七条（节选）　没有国家标准的，必须符合行业标准。
分句条件义务
-/
def check_a62c00e7ea04_37 : Branch := ⟨.d, "没有国家标准的", "", "符合行业标准", ""⟩
theorem rule_a62c00e7ea04_37 (e) :
    evaluate check_a62c00e7ea04_37 e = .opposed ↔ Violated check_a62c00e7ea04_37 e :=
  conflict_iff _ _
example : tests check_a62c00e7ea04_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第四十六条（节选）　在生产、储存、经营、装卸易燃易爆危险品场所和公众聚集场所使用电焊、气焊、加温等明火作业的，应当按照单位的用火管理制度办理审批手续，采取消防安全防范措施；
分句条件义务
-/
def check_a62c00e7ea04_46 : Branch := ⟨.d, "在生产、储存、经营、装卸易燃易爆危险品场所和公众聚集场所使用电焊、气焊、加温等明火作业的", "", "按照单位的用火管理制度办理审批手续，采取消防安全防范措施", ""⟩
theorem rule_a62c00e7ea04_46 (e) :
    evaluate check_a62c00e7ea04_46 e = .opposed ↔ Violated check_a62c00e7ea04_46 e :=
  conflict_iff _ _
example : tests check_a62c00e7ea04_46 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第四十七条（节选）　在营业或者开放期间，应当保证疏散通道和安全出口指示标志以及应急照明的完好有效；
分句条件义务
-/
def check_a62c00e7ea04_47 : Branch := ⟨.d, "在营业或者开放期间", "", "保证疏散通道和安全出口指示标志以及应急照明的完好有效", ""⟩
theorem rule_a62c00e7ea04_47 (e) :
    evaluate check_a62c00e7ea04_47 e = .opposed ↔ Violated check_a62c00e7ea04_47 e :=
  conflict_iff _ _
example : tests check_a62c00e7ea04_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第四十九条（节选）　使用人改变建筑物使用性质的，应当符合相应的消防安全要求。
分句条件义务
-/
def check_a62c00e7ea04_49 : Branch := ⟨.d, "使用人改变建筑物使用性质的", "", "符合相应的消防安全要求", ""⟩
theorem rule_a62c00e7ea04_49 (e) :
    evaluate check_a62c00e7ea04_49 e = .opposed ↔ Violated check_a62c00e7ea04_49 e :=
  conflict_iff _ _
example : tests check_a62c00e7ea04_49 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01850b04bf2000f9
原文节选
第三十一条（节选）　撤销原价格认定结论或者复核决定的，应当作出新的价格认定结论。
分句条件义务
-/
def check_d7f4c34d8333_31 : Branch := ⟨.d, "撤销原价格认定结论或者复核决定的", "", "作出新的价格认定结论", ""⟩
theorem rule_d7f4c34d8333_31 (e) :
    evaluate check_d7f4c34d8333_31 e = .opposed ↔ Violated check_d7f4c34d8333_31 e :=
  conflict_iff _ _
example : tests check_d7f4c34d8333_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a868c3f7a89
原文节选
第十四条（节选）　涉及一般湿地的，应当按照管理权限，征求县级以上人民政府授权的部门的意见。
分句条件义务
-/
def check_78fb7a790ec8_14 : Branch := ⟨.d, "涉及一般湿地的", "", "按照管理权限，征求县级以上人民政府授权的部门的意见", ""⟩
theorem rule_78fb7a790ec8_14 (e) :
    evaluate check_78fb7a790ec8_14 e = .opposed ↔ Violated check_78fb7a790ec8_14 e :=
  conflict_iff _ _
example : tests check_78fb7a790ec8_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a868c3f7a89
原文节选
第三十七条（节选）　有关单位和个人应当予以配合，不得拒绝、阻碍。
义务与禁止
-/
def check_78fb7a790ec8_37 : Branch := ⟨.db, "", "有关单位和个人", "予以配合", "拒绝、阻碍"⟩
theorem rule_78fb7a790ec8_37 (e) :
    evaluate check_78fb7a790ec8_37 e = .opposed ↔ Violated check_78fb7a790ec8_37 e :=
  conflict_iff _ _
example : tests check_78fb7a790ec8_37 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《西藏自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a868c3f7a89
原文节选
第四十条（节选）　接到投诉举报后，应当依法及时处理，并保护投诉举报人的合法权益。
条件下的两项义务
-/
def check_78fb7a790ec8_40 : Branch := ⟨.dd, "接到投诉举报后", "", "依法及时处理", "保护投诉举报人的合法权益"⟩
theorem rule_78fb7a790ec8_40 (e) :
    evaluate check_78fb7a790ec8_40 e = .opposed ↔ Violated check_78fb7a790ec8_40 e :=
  conflict_iff _ _
example : tests check_78fb7a790ec8_40 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区登山条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a0d5e93c123ea
原文节选
第十二条（节选）　确需变更的，应当重新办理登山审批手续。
分句条件义务
-/
def check_f134837770a5_12 : Branch := ⟨.d, "确需变更的", "", "重新办理登山审批手续", ""⟩
theorem rule_f134837770a5_12 (e) :
    evaluate check_f134837770a5_12 e = .opposed ↔ Violated check_f134837770a5_12 e :=
  conflict_iff _ _
example : tests check_f134837770a5_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文节选
第四十九条（节选）　需要排放污染物的，必须符合国家和自治区规定的排污标准。
分句条件义务
-/
def check_94352a7cabee_49 : Branch := ⟨.d, "需要排放污染物的", "", "符合国家和自治区规定的排污标准", ""⟩
theorem rule_94352a7cabee_49 (e) :
    evaluate check_94352a7cabee_49 e = .opposed ↔ Violated check_94352a7cabee_49 e :=
  conflict_iff _ _
example : tests check_94352a7cabee_49 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区网络信息安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186c40c43dc02a1
原文节选
第十四条（节选）　任何公民、法人和其他组织不得浏览明知含有分裂国家、破坏国家统一内容的网站平台，不得下载、使用明知用于分裂国家、破坏国家统一活动的应用程序。
两项禁止
-/
def check_40f5add89353_14 : Branch := ⟨.bb, "", "任何公民、法人和其他组织", "浏览明知含有分裂国家、破坏国家统一内容的网站平台", "下载、使用明知用于分裂国家、破坏国家统一活动的应用程序"⟩
theorem rule_40f5add89353_14 (e) :
    evaluate check_40f5add89353_14 e = .opposed ↔ Violated check_40f5add89353_14 e :=
  conflict_iff _ _
example : tests check_40f5add89353_14 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《西藏自治区药品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a84246116bd
原文节选
第二十二条（节选）　药品上市许可持有人、药品生产企业、药品经营企业委托储存、运输药品的，应当对受托方质量保证能力和风险管理能力进行评估，与其签订委托协议；
分句条件义务
-/
def check_bcd8c72adc58_22 : Branch := ⟨.d, "药品上市许可持有人、药品生产企业、药品经营企业委托储存、运输药品的", "", "对受托方质量保证能力和风险管理能力进行评估，与其签订委托协议", ""⟩
theorem rule_bcd8c72adc58_22 (e) :
    evaluate check_bcd8c72adc58_22 e = .opposed ↔ Violated check_bcd8c72adc58_22 e :=
  conflict_iff _ _
example : tests check_bcd8c72adc58_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区药品管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a84246116bd
原文节选
第二十八条（节选）　医疗机构调配药品需要对原最小包装的药品拆零的，应当做好拆零记录，并保留原最小包装物和药品说明书至销售完为止。
条件下的两项义务
-/
def check_bcd8c72adc58_28 : Branch := ⟨.dd, "医疗机构调配药品需要对原最小包装的药品拆零的", "", "做好拆零记录", "保留原最小包装物和药品说明书至销售完为止"⟩
theorem rule_bcd8c72adc58_28 (e) :
    evaluate check_bcd8c72adc58_28 e = .opposed ↔ Violated check_bcd8c72adc58_28 e :=
  conflict_iff _ _
example : tests check_bcd8c72adc58_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801b914433c
原文节选
第二十一条（节选）　财政部门查询存款时，应当持有县级以上人民政府财政部门签发的查询存款通知书，并负有保密义务。
条件下的两项义务
-/
def check_0ca0e597db78_21 : Branch := ⟨.dd, "财政部门查询存款时", "", "持有县级以上人民政府财政部门签发的查询存款通知书", "负有保密义务"⟩
theorem rule_0ca0e597db78_21 (e) :
    evaluate check_0ca0e597db78_21 e = .opposed ↔ Violated check_0ca0e597db78_21 e :=
  conflict_iff _ _
example : tests check_0ca0e597db78_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca33c33fa6dac
原文节选
第七条（节选）　任何组织和个人不得危害通信设施安全，不得阻碍依法实施的通信设施建设和维护。
两项禁止
-/
def check_6c815ebee569_7 : Branch := ⟨.bb, "", "任何组织和个人", "危害通信设施安全", "阻碍依法实施的通信设施建设和维护"⟩
theorem rule_6c815ebee569_7 (e) :
    evaluate check_6c815ebee569_7 e = .opposed ↔ Violated check_6c815ebee569_7 e :=
  conflict_iff _ _
example : tests check_6c815ebee569_7 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《西藏自治区通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019ca33c33fa6dac
原文节选
第二十五条（节选）　有关组织和个人应当为应急通信保障和通信设施抢修、抢险提供便利，不得阻挠通信设施抢修、抢险车辆以及人员进入通信保障应急处置场所或者通信设施抢修、抢险现场。
义务与禁止
-/
def check_6c815ebee569_25 : Branch := ⟨.db, "", "有关组织和个人", "为应急通信保障和通信设施抢修、抢险提供便利", "阻挠通信设施抢修、抢险车辆以及人员进入通信保障应急处置场所或者通信设施抢修、抢险现场"⟩
theorem rule_6c815ebee569_25 (e) :
    evaluate check_6c815ebee569_25 e = .opposed ↔ Violated check_6c815ebee569_25 e :=
  conflict_iff _ _
example : tests check_6c815ebee569_25 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第四十七条（节选）　驾驭人离开车辆时，应当拴系牲畜。
分句条件义务
-/
def check_cd73cbb174f5_47 : Branch := ⟨.d, "驾驭人离开车辆时", "", "拴系牲畜", ""⟩
theorem rule_cd73cbb174f5_47 (e) :
    evaluate check_cd73cbb174f5_47 e = .opposed ↔ Violated check_cd73cbb174f5_47 e :=
  conflict_iff _ _
example : tests check_cd73cbb174f5_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第四十九条（节选）　公安机关交通管理部门接到交通事故报警后，应当及时赶赴现场、处理事故、尽快恢复交通；
分句条件义务
-/
def check_cd73cbb174f5_49 : Branch := ⟨.d, "公安机关交通管理部门接到交通事故报警后", "", "及时赶赴现场、处理事故、尽快恢复交通", ""⟩
theorem rule_cd73cbb174f5_49 (e) :
    evaluate check_cd73cbb174f5_49 e = .opposed ↔ Violated check_cd73cbb174f5_49 e :=
  conflict_iff _ _
example : tests check_cd73cbb174f5_49 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第六十二条（节选）　交通警察对交通违法行为作出罚款处罚的，应当依照有关法律、法规的规定，实施罚款决定与罚款收缴分离。
分句条件义务
-/
def check_cd73cbb174f5_62 : Branch := ⟨.d, "交通警察对交通违法行为作出罚款处罚的", "", "依照有关法律、法规的规定，实施罚款决定与罚款收缴分离", ""⟩
theorem rule_cd73cbb174f5_62 (e) :
    evaluate check_cd73cbb174f5_62 e = .opposed ↔ Violated check_cd73cbb174f5_62 e :=
  conflict_iff _ _
example : tests check_cd73cbb174f5_62 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第六十五条（节选）　因采取不正确的方法拖车造成机动车损坏的，应当承担补偿责任。
分句条件义务
-/
def check_cd73cbb174f5_65 : Branch := ⟨.d, "因采取不正确的方法拖车造成机动车损坏的", "", "承担补偿责任", ""⟩
theorem rule_cd73cbb174f5_65 (e) :
    evaluate check_cd73cbb174f5_65 e = .opposed ↔ Violated check_cd73cbb174f5_65 e :=
  conflict_iff _ _
example : tests check_cd73cbb174f5_65 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601861698725165d0
原文节选
第九十一条（节选）　交通警察受到开除处分或者被辞退的，应当取消警衔；
分句条件义务
-/
def check_cd73cbb174f5_91 : Branch := ⟨.d, "交通警察受到开除处分或者被辞退的", "", "取消警衔", ""⟩
theorem rule_cd73cbb174f5_91 (e) :
    evaluate check_cd73cbb174f5_91 e = .opposed ↔ Violated check_cd73cbb174f5_91 e :=
  conflict_iff _ _
example : tests check_cd73cbb174f5_91 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a7da3697a29
原文节选
第二十条（节选）　班车客运经营者应当按照批准的线路、时间、停靠站点、营运方式和班次从事经营活动，不得擅自暂停、终止客运经营服务或者转让班车客运经营权。
义务与禁止
-/
def check_0ee86020247a_20 : Branch := ⟨.db, "", "班车客运经营者", "按照批准的线路、时间、停靠站点、营运方式和班次从事经营活动", "擅自暂停、终止客运经营服务或者转让班车客运经营权"⟩
theorem rule_0ee86020247a_20 (e) :
    evaluate check_0ee86020247a_20 e = .opposed ↔ Violated check_0ee86020247a_20 e :=
  conflict_iff _ _
example : tests check_0ee86020247a_20 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《西藏自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a7da3697a29
原文节选
第四十三条（节选）　机动车维修经营者应当按照备案的维修车型种类、服务能力和经营项目挂牌经营，不得超出备案的经营范围开展维修服务。
义务与禁止
-/
def check_0ee86020247a_43 : Branch := ⟨.db, "", "机动车维修经营者", "按照备案的维修车型种类、服务能力和经营项目挂牌经营", "超出备案的经营范围开展维修服务"⟩
theorem rule_0ee86020247a_43 (e) :
    evaluate check_0ee86020247a_43 e = .opposed ↔ Violated check_0ee86020247a_43 e :=
  conflict_iff _ _
example : tests check_0ee86020247a_43 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《西藏自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a7da3697a29
原文节选
第五十七条（节选）　县级以上人民政府交通运输主管部门工作人员应当严格按照职责权限和程序进行监督检查，不得将与道路运输无关的内容作为监督检查项目。
义务与禁止
-/
def check_0ee86020247a_57 : Branch := ⟨.db, "", "县级以上人民政府交通运输主管部门工作人员", "严格按照职责权限和程序进行监督检查", "将与道路运输无关的内容作为监督检查项目"⟩
theorem rule_0ee86020247a_57 (e) :
    evaluate check_0ee86020247a_57 e = .opposed ↔ Violated check_0ee86020247a_57 e :=
  conflict_iff _ _
example : tests check_0ee86020247a_57 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《西藏自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a7da3697a29
原文节选
第六十条（节选）　对提供车辆营运证等有效证明的，县级以上人民政府交通运输主管部门应当及时退还被暂扣的车辆；
分句条件义务
-/
def check_0ee86020247a_60 : Branch := ⟨.d, "对提供车辆营运证等有效证明的", "县级以上人民政府交通运输主管部门", "及时退还被暂扣的车辆", ""⟩
theorem rule_0ee86020247a_60 (e) :
    evaluate check_0ee86020247a_60 e = .opposed ↔ Violated check_0ee86020247a_60 e :=
  conflict_iff _ _
example : tests check_0ee86020247a_60 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cddf0630e0c0c
原文节选
第十四条（节选）　尚未设立的，邮政企业应当与乡（镇）人民政府签订妥收、妥投邮件的协议。
分句条件义务
-/
def check_0d2d1d5d9e34_14 : Branch := ⟨.d, "尚未设立的", "邮政企业", "与乡（镇）人民政府签订妥收、妥投邮件的协议", ""⟩
theorem rule_0d2d1d5d9e34_14 (e) :
    evaluate check_0d2d1d5d9e34_14 e = .opposed ↔ Violated check_0d2d1d5d9e34_14 e :=
  conflict_iff _ _
example : tests check_0d2d1d5d9e34_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cddf0630e0c0c
原文节选
第十八条（节选）　邮政企业应当保证邮政设施的正常使用，不得擅自改变邮政设施的使用性质。
义务与禁止
-/
def check_0d2d1d5d9e34_18 : Branch := ⟨.db, "", "邮政企业", "保证邮政设施的正常使用", "擅自改变邮政设施的使用性质"⟩
theorem rule_0d2d1d5d9e34_18 (e) :
    evaluate check_0d2d1d5d9e34_18 e = .opposed ↔ Violated check_0d2d1d5d9e34_18 e :=
  conflict_iff _ _
example : tests check_0d2d1d5d9e34_18 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《西藏自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cddf0630e0c0c
原文节选
第二十四条（节选）　机关、企业事业单位、社会团体收发人员、邮件代收点和村民委员会指定的邮件代收人接收邮政企业提交的邮件时，应当当场核对、签收，并负有邮件的保管、及时转交和保密义务；
条件下的两项义务
-/
def check_0d2d1d5d9e34_24 : Branch := ⟨.dd, "机关、企业事业单位、社会团体收发人员、邮件代收点和村民委员会指定的邮件代收人接收邮政企业提交的邮件时", "", "当场核对、签收", "负有邮件的保管、及时转交和保密义务"⟩
theorem rule_0d2d1d5d9e34_24 (e) :
    evaluate check_0d2d1d5d9e34_24 e = .opposed ↔ Violated check_0d2d1d5d9e34_24 e :=
  conflict_iff _ _
example : tests check_0d2d1d5d9e34_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cddf0630e0c0c
原文节选
第三十七条（节选）　带有邮政专用标志并用于提供邮政普遍服务的车辆运递邮件时发生轻微事故的，应当适用简易程序处理后予以放行；
分句条件义务
-/
def check_0d2d1d5d9e34_37 : Branch := ⟨.d, "带有邮政专用标志并用于提供邮政普遍服务的车辆运递邮件时发生轻微事故的", "", "适用简易程序处理后予以放行", ""⟩
theorem rule_0d2d1d5d9e34_37 (e) :
    evaluate check_0d2d1d5d9e34_37 e = .opposed ↔ Violated check_0d2d1d5d9e34_37 e :=
  conflict_iff _ _
example : tests check_0d2d1d5d9e34_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cddf0630e0c0c
原文节选
第四十条（节选）　跨自治区经营或者经营国际快递业务的，应当依法取得国务院邮政管理部门的快递业务经营许可，并向自治区邮政管理机构备案。
条件下的两项义务
-/
def check_0d2d1d5d9e34_40 : Branch := ⟨.dd, "跨自治区经营或者经营国际快递业务的", "", "依法取得国务院邮政管理部门的快递业务经营许可", "向自治区邮政管理机构备案"⟩
theorem rule_0d2d1d5d9e34_40 (e) :
    evaluate check_0d2d1d5d9e34_40 e = .opposed ↔ Violated check_0d2d1d5d9e34_40 e :=
  conflict_iff _ _
example : tests check_0d2d1d5d9e34_40 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cddf0630e0c0c
原文节选
第四十七条（节选）　小型客车作为城市快件运输专用车辆的，应当经公安机关交通管理部门、交通运输管理机构同意，并按规定改装。
条件下的两项义务
-/
def check_0d2d1d5d9e34_47 : Branch := ⟨.dd, "小型客车作为城市快件运输专用车辆的", "", "经公安机关交通管理部门、交通运输管理机构同意", "按规定改装"⟩
theorem rule_0d2d1d5d9e34_47 (e) :
    evaluate check_0d2d1d5d9e34_47 e = .opposed ↔ Violated check_0d2d1d5d9e34_47 e :=
  conflict_iff _ _
example : tests check_0d2d1d5d9e34_47 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《西藏自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cddf0630e0c0c
原文节选
第四十八条（节选）　快递企业接受网络购物、电视购物和邮购等经营者的委托提供快递服务的，应当与委托方签订安全保障协议和诚信经营承诺协议，并报自治区邮政管理机构备案。
条件下的两项义务
-/
def check_0d2d1d5d9e34_48 : Branch := ⟨.dd, "快递企业接受网络购物、电视购物和邮购等经营者的委托提供快递服务的", "", "与委托方签订安全保障协议和诚信经营承诺协议", "报自治区邮政管理机构备案"⟩
theorem rule_0d2d1d5d9e34_48 (e) :
    evaluate check_0d2d1d5d9e34_48 e = .opposed ↔ Violated check_0d2d1d5d9e34_48 e :=
  conflict_iff _ _
example : tests check_0d2d1d5d9e34_48 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement

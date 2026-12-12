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

/- 《辽宁省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c58f7702741ac
原文节选
第三十三条（节选）　专利权人在其专利成为标准必要专利后，应当遵守公平、合理和无歧视原则，不得利用标准必要专利权人的地位实施排除、限制竞争的行为。
条件下的义务与禁止
-/
def check_250f920bf3a6_33 : Branch := ⟨.db, "专利权人在其专利成为标准必要专利后", "", "遵守公平、合理和无歧视原则", "利用标准必要专利权人的地位实施排除、限制竞争的行为"⟩
theorem rule_250f920bf3a6_33 (e) :
    evaluate check_250f920bf3a6_33 e = .opposed ↔ Violated check_250f920bf3a6_33 e :=
  conflict_iff _ _
example : tests check_250f920bf3a6_33 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f832b01882f7b
原文节选
第十二条（节选）　不符合矿山安全规程和行业技术规范的，不得验收，不得投入生产。
条件下的两项禁止
-/
def check_df5549b40c7b_12 : Branch := ⟨.bb, "不符合矿山安全规程和行业技术规范的", "", "验收", "投入生产"⟩
theorem rule_df5549b40c7b_12 (e) :
    evaluate check_df5549b40c7b_12 e = .opposed ↔ Violated check_df5549b40c7b_12 e :=
  conflict_iff _ _
example : tests check_df5549b40c7b_12 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f832b01882f7b
原文节选
第十六条（节选）　不符合国家安全标准或者行业安全标准的，不得使用。
分句条件禁止
-/
def check_df5549b40c7b_16 : Branch := ⟨.b, "不符合国家安全标准或者行业安全标准的", "", "使用", ""⟩
theorem rule_df5549b40c7b_16 (e) :
    evaluate check_df5549b40c7b_16 e = .opposed ↔ Violated check_df5549b40c7b_16 e :=
  conflict_iff _ _
example : tests check_df5549b40c7b_16 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f832b01882f7b
原文节选
第二十条（节选）　尾矿库按照相关程序闭库后，矿山企业应当严格按照矿山地质环境保护与土地复垦方案要求完成土地复垦义务，并及时向所在地自然资源主管部门申请验收。
条件下的两项义务
-/
def check_df5549b40c7b_20 : Branch := ⟨.dd, "尾矿库按照相关程序闭库后", "矿山企业", "严格按照矿山地质环境保护与土地复垦方案要求完成土地复垦义务", "及时向所在地自然资源主管部门申请验收"⟩
theorem rule_df5549b40c7b_20 (e) :
    evaluate check_df5549b40c7b_20 e = .opposed ↔ Violated check_df5549b40c7b_20 e :=
  conflict_iff _ _
example : tests check_df5549b40c7b_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0981fcf02039
原文节选
第三十九条（节选）　修复完成后，社会信用主管部门、公共信用信息工作机构应当按照程序及时停止披露，终止实施惩戒措施。
分句条件义务
-/
def check_3605e77d032a_39 : Branch := ⟨.d, "修复完成后", "社会信用主管部门、公共信用信息工作机构", "按照程序及时停止披露，终止实施惩戒措施", ""⟩
theorem rule_3605e77d032a_39 (e) :
    evaluate check_3605e77d032a_39 e = .opposed ↔ Violated check_3605e77d032a_39 e :=
  conflict_iff _ _
example : tests check_3605e77d032a_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0981fcf02039
原文节选
第四十六条（节选）　省、市、县人民政府应当履行向市场主体依法作出的政策承诺以及依法订立的各类合同，不得以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由违约毁约。
义务与禁止
-/
def check_3605e77d032a_46 : Branch := ⟨.db, "", "省、市、县人民政府", "履行向市场主体依法作出的政策承诺以及依法订立的各类合同", "以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由违约毁约"⟩
theorem rule_3605e77d032a_46 (e) :
    evaluate check_3605e77d032a_46 e = .opposed ↔ Violated check_3605e77d032a_46 e :=
  conflict_iff _ _
example : tests check_3605e77d032a_46 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《辽宁省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b34c496217f81
原文节选
第二十条（节选）　发现场所内有涉毒违法犯罪活动的，应当立即向公安机关报告并协助调查。
分句条件义务
-/
def check_cb6b65fc9be5_20 : Branch := ⟨.d, "发现场所内有涉毒违法犯罪活动的", "", "立即向公安机关报告并协助调查", ""⟩
theorem rule_cb6b65fc9be5_20 (e) :
    evaluate check_cb6b65fc9be5_20 e = .opposed ↔ Violated check_cb6b65fc9be5_20 e :=
  conflict_iff _ _
example : tests check_cb6b65fc9be5_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7
原文节选
第十二条（节选）　情节严重的，应当及时向有关部门反映情况；
分句条件义务
-/
def check_02b3454c6206_12 : Branch := ⟨.d, "情节严重的", "", "及时向有关部门反映情况", ""⟩
theorem rule_02b3454c6206_12 (e) :
    evaluate check_02b3454c6206_12 e = .opposed ↔ Violated check_02b3454c6206_12 e :=
  conflict_iff _ _
example : tests check_02b3454c6206_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7
原文节选
第二十二条（节选）　市、县人民政府及其住房城乡建设等有关部门在实施公共租赁住房等住房保障制度时，应当优先保障符合条件的老年人；
分句条件义务
-/
def check_02b3454c6206_22 : Branch := ⟨.d, "市、县人民政府及其住房城乡建设等有关部门在实施公共租赁住房等住房保障制度时", "", "优先保障符合条件的老年人", ""⟩
theorem rule_02b3454c6206_22 (e) :
    evaluate check_02b3454c6206_22 e = .opposed ↔ Violated check_02b3454c6206_22 e :=
  conflict_iff _ _
example : tests check_02b3454c6206_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a75f548450eef
原文节选
第三十一条（节选）　实习单位应当保障学生在实习期间按照规定享受休息休假、获得劳动安全卫生保护、接受职业技能指导等权利，不得向学生收取押金、培训费、管理费等任何形式的实习费用。
义务与禁止
-/
def check_b0b24fbeb586_31 : Branch := ⟨.db, "", "实习单位", "保障学生在实习期间按照规定享受休息休假、获得劳动安全卫生保护、接受职业技能指导等权利", "向学生收取押金、培训费、管理费等任何形式的实习费用"⟩
theorem rule_b0b24fbeb586_31 (e) :
    evaluate check_b0b24fbeb586_31 e = .opposed ↔ Violated check_b0b24fbeb586_31 e :=
  conflict_iff _ _
example : tests check_b0b24fbeb586_31 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《辽宁省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710674f39778ae
原文节选
第二十五条（节选）　职工代表是工会主席或者副主席的，应当向上一级工会说明原因并征得同意。
分句条件义务
-/
def check_8c9a21e0286c_25 : Branch := ⟨.d, "职工代表是工会主席或者副主席的", "", "向上一级工会说明原因并征得同意", ""⟩
theorem rule_8c9a21e0286c_25 (e) :
    evaluate check_8c9a21e0286c_25 e = .opposed ↔ Violated check_8c9a21e0286c_25 e :=
  conflict_iff _ _
example : tests check_8c9a21e0286c_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710674f39778ae
原文节选
第四十四条（节选）　给职工造成损害的，应当承担赔偿责任。
分句条件义务
-/
def check_8c9a21e0286c_44 : Branch := ⟨.d, "给职工造成损害的", "", "承担赔偿责任", ""⟩
theorem rule_8c9a21e0286c_44 (e) :
    evaluate check_8c9a21e0286c_44 e = .opposed ↔ Violated check_8c9a21e0286c_44 e :=
  conflict_iff _ _
example : tests check_8c9a21e0286c_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016882fae06918d0
原文节选
第二十四条（节选）　已建成的公共建筑未使用节水型器具的，应当限期更换。
分句条件义务
-/
def check_cb89febb3c18_24 : Branch := ⟨.d, "已建成的公共建筑未使用节水型器具的", "", "限期更换", ""⟩
theorem rule_cb89febb3c18_24 (e) :
    evaluate check_cb89febb3c18_24 e = .opposed ↔ Violated check_cb89febb3c18_24 e :=
  conflict_iff _ _
example : tests check_cb89febb3c18_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b122b7464ae
原文节选
第二十一条（节选）　供能单位应当依照法律、法规的规定和合同的约定向用能单位保质保量供应能源，不得随意缓供、减供、停供。
义务与禁止
-/
def check_4aae65160395_21 : Branch := ⟨.db, "", "供能单位", "依照法律、法规的规定和合同的约定向用能单位保质保量供应能源", "随意缓供、减供、停供"⟩
theorem rule_4aae65160395_21 (e) :
    evaluate check_4aae65160395_21 e = .opposed ↔ Violated check_4aae65160395_21 e :=
  conflict_iff _ _
example : tests check_4aae65160395_21 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《辽宁省行政审批中介服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1ffa5c217495
原文节选
第二十三条（节选）　中介服务机构应当在经营场所或者门户网站显著位置公示中介服务流程、办理时限、收费依据、收费标准、提供材料等，不得以任何理由违反公示内容提供中介服务。
义务与禁止
-/
def check_01a393f85d34_23 : Branch := ⟨.db, "", "中介服务机构", "在经营场所或者门户网站显著位置公示中介服务流程、办理时限、收费依据、收费标准、提供材料等", "以任何理由违反公示内容提供中介服务"⟩
theorem rule_01a393f85d34_23 (e) :
    evaluate check_01a393f85d34_23 e = .opposed ↔ Violated check_01a393f85d34_23 e :=
  conflict_iff _ _
example : tests check_01a393f85d34_23 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《辽宁省行政审批中介服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1ffa5c217495
原文节选
第二十五条（节选）　具有竞争关系的中介服务机构应当依法开展正当中介服务竞争，不得达成有关服务价格、服务范围、服务地域等垄断协议。
义务与禁止
-/
def check_01a393f85d34_25 : Branch := ⟨.db, "", "具有竞争关系的中介服务机构", "依法开展正当中介服务竞争", "达成有关服务价格、服务范围、服务地域等垄断协议"⟩
theorem rule_01a393f85d34_25 (e) :
    evaluate check_01a393f85d34_25 e = .opposed ↔ Violated check_01a393f85d34_25 e :=
  conflict_iff _ _
example : tests check_01a393f85d34_25 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《辽宁省行政审批中介服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1ffa5c217495
原文节选
第三十条（节选）　行政审批部门应当委托与自身职能、人员、财务等无直接和间接利益关系的中介服务机构开展中介服务，不得委托被列入异常经营名录、严重违法失信名单、失信中介服务机构管理名单的中介服务机构开展中介服务。
义务与禁止
-/
def check_01a393f85d34_30 : Branch := ⟨.db, "", "行政审批部门", "委托与自身职能、人员、财务等无直接和间接利益关系的中介服务机构开展中介服务", "委托被列入异常经营名录、严重违法失信名单、失信中介服务机构管理名单的中介服务机构开展中介服务"⟩
theorem rule_01a393f85d34_30 (e) :
    evaluate check_01a393f85d34_30 e = .opposed ↔ Violated check_01a393f85d34_30 e :=
  conflict_iff _ _
example : tests check_01a393f85d34_30 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《辽宁省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ede4c219076d
原文节选
第六条（节选）　任何单位和个人不得拒绝、阻碍行政执法人员依法执行职务，不得违法干预行政执法。
两项禁止
-/
def check_3c0159d4cd24_6 : Branch := ⟨.bb, "", "任何单位和个人", "拒绝、阻碍行政执法人员依法执行职务", "违法干预行政执法"⟩
theorem rule_3c0159d4cd24_6 (e) :
    evaluate check_3c0159d4cd24_6 e = .opposed ↔ Violated check_3c0159d4cd24_6 e :=
  conflict_iff _ _
example : tests check_3c0159d4cd24_6 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《辽宁省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ede4c219076d
原文节选
第十六条（节选）　法律、法规、规章对行政执法程序未作规定的，有关行政执法机关应当依照相关法律、法规、规章的规定，制定体现公正和效率要求的行政执法程序。
分句条件义务
-/
def check_3c0159d4cd24_16 : Branch := ⟨.d, "法律、法规、规章对行政执法程序未作规定的", "有关行政执法机关", "依照相关法律、法规、规章的规定，制定体现公正和效率要求的行政执法程序", ""⟩
theorem rule_3c0159d4cd24_16 (e) :
    evaluate check_3c0159d4cd24_16 e = .opposed ↔ Violated check_3c0159d4cd24_16 e :=
  conflict_iff _ _
example : tests check_3c0159d4cd24_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ede4c219076d
原文节选
第二十二条（节选）　行政执法机关依法作出涉及当事人权利和义务的决定前，应当告知当事人享有陈述权、申辩权和依法要求举行听证的权利；
分句条件义务
-/
def check_3c0159d4cd24_22 : Branch := ⟨.d, "行政执法机关依法作出涉及当事人权利和义务的决定前", "", "告知当事人享有陈述权、申辩权和依法要求举行听证的权利", ""⟩
theorem rule_3c0159d4cd24_22 (e) :
    evaluate check_3c0159d4cd24_22 e = .opposed ↔ Violated check_3c0159d4cd24_22 e :=
  conflict_iff _ _
example : tests check_3c0159d4cd24_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ede4c219076d
原文节选
第三十五条（节选）　在行政执法监督中发现行政执法机关或行政执法人员违纪的，有关机关应当及时移送监察机关处理；
分句条件义务
-/
def check_3c0159d4cd24_35 : Branch := ⟨.d, "在行政执法监督中发现行政执法机关或行政执法人员违纪的", "有关机关", "及时移送监察机关处理", ""⟩
theorem rule_3c0159d4cd24_35 (e) :
    evaluate check_3c0159d4cd24_35 e = .opposed ↔ Violated check_3c0159d4cd24_35 e :=
  conflict_iff _ _
example : tests check_3c0159d4cd24_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206848dbd36aa
原文节选
第十七条（节选）　未经检定或者检定不合格的，不得出厂。
分句条件禁止
-/
def check_f7b27afeea21_17 : Branch := ⟨.b, "未经检定或者检定不合格的", "", "出厂", ""⟩
theorem rule_f7b27afeea21_17 (e) :
    evaluate check_f7b27afeea21_17 e = .opposed ↔ Violated check_f7b27afeea21_17 e :=
  conflict_iff _ _
example : tests check_f7b27afeea21_17 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206848dbd36aa
原文节选
第二十三条（节选）　没有配备的，不得从事经营活动。
分句条件禁止
-/
def check_f7b27afeea21_23 : Branch := ⟨.b, "没有配备的", "", "从事经营活动", ""⟩
theorem rule_f7b27afeea21_23 (e) :
    evaluate check_f7b27afeea21_23 e = .opposed ↔ Violated check_f7b27afeea21_23 e :=
  conflict_iff _ _
example : tests check_f7b27afeea21_23 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206848dbd36aa
原文节选
第二十九条（节选）　任何单位和个人不得拒绝计量行政部门进行计量监督检查，不得纵容、包庇计量违法行为。
两项禁止
-/
def check_f7b27afeea21_29 : Branch := ⟨.bb, "", "任何单位和个人", "拒绝计量行政部门进行计量监督检查", "纵容、包庇计量违法行为"⟩
theorem rule_f7b27afeea21_29 (e) :
    evaluate check_f7b27afeea21_29 e = .opposed ↔ Violated check_f7b27afeea21_29 e :=
  conflict_iff _ _
example : tests check_f7b27afeea21_29 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《辽宁省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdd3863ee7
原文节选
第九条（节选）　被监督单位或者个人应当如实提供有关情况和资料，不得拒绝、隐匿、谎报。
义务与禁止
-/
def check_3a5c9980dd4d_9 : Branch := ⟨.db, "", "被监督单位或者个人", "如实提供有关情况和资料", "拒绝、隐匿、谎报"⟩
theorem rule_3a5c9980dd4d_9 (e) :
    evaluate check_3a5c9980dd4d_9 e = .opposed ↔ Violated check_3a5c9980dd4d_9 e :=
  conflict_iff _ _
example : tests check_3a5c9980dd4d_9 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《辽宁省货物运输车辆超限超载治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e5074b332e1
原文节选
第十九条（节选）　超过协议约定保管期限的，公路管理机构等部门应当告知承运人限期清理；
分句条件义务
-/
def check_1d06e046d1dc_19 : Branch := ⟨.d, "超过协议约定保管期限的", "公路管理机构等部门", "告知承运人限期清理", ""⟩
theorem rule_1d06e046d1dc_19 (e) :
    evaluate check_1d06e046d1dc_19 e = .opposed ↔ Violated check_1d06e046d1dc_19 e :=
  conflict_iff _ _
example : tests check_1d06e046d1dc_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff7fc1c6514
原文节选
第七条（节选）　在进行监督检查时，执法人员应当按照有关规定着制式服装，并向当事人出示执法证件。
条件下的两项义务
-/
def check_6d5bdf5144eb_7 : Branch := ⟨.dd, "在进行监督检查时", "执法人员", "按照有关规定着制式服装", "向当事人出示执法证件"⟩
theorem rule_6d5bdf5144eb_7 (e) :
    evaluate check_6d5bdf5144eb_7 e = .opposed ↔ Violated check_6d5bdf5144eb_7 e :=
  conflict_iff _ _
example : tests check_6d5bdf5144eb_7 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff7fc1c6514
原文节选
第十条（节选）　不予许可的，应当书面通知申请人并说明理由。
分句条件义务
-/
def check_6d5bdf5144eb_10 : Branch := ⟨.d, "不予许可的", "", "书面通知申请人并说明理由", ""⟩
theorem rule_6d5bdf5144eb_10 (e) :
    evaluate check_6d5bdf5144eb_10 e = .opposed ↔ Violated check_6d5bdf5144eb_10 e :=
  conflict_iff _ _
example : tests check_6d5bdf5144eb_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff7fc1c6514
原文节选
第十三条（节选）　客运经营者、货运经营者应当使用符合国家规定标准的车辆从事道路运输经营，不得使用报废的、擅自改装的和其他不符合国家规定的车辆从事道路运输经营。
义务与禁止
-/
def check_6d5bdf5144eb_13 : Branch := ⟨.db, "", "客运经营者、货运经营者", "使用符合国家规定标准的车辆从事道路运输经营", "使用报废的、擅自改装的和其他不符合国家规定的车辆从事道路运输经营"⟩
theorem rule_6d5bdf5144eb_13 (e) :
    evaluate check_6d5bdf5144eb_13 e = .opposed ↔ Violated check_6d5bdf5144eb_13 e :=
  conflict_iff _ _
example : tests check_6d5bdf5144eb_13 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《辽宁省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff7fc1c6514
原文节选
第十八条（节选）　因住宿或者发生影响正常运输的情况需要较长时间停车的，应当停放在专用区域，并采取相应的安全防范措施。
条件下的两项义务
-/
def check_6d5bdf5144eb_18 : Branch := ⟨.dd, "因住宿或者发生影响正常运输的情况需要较长时间停车的", "", "停放在专用区域", "采取相应的安全防范措施"⟩
theorem rule_6d5bdf5144eb_18 (e) :
    evaluate check_6d5bdf5144eb_18 e = .opposed ↔ Violated check_6d5bdf5144eb_18 e :=
  conflict_iff _ _
example : tests check_6d5bdf5144eb_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff7fc1c6514
原文节选
第二十条（节选）　班线客运经营者取得道路运输经营许可证后，应当向公众连续提供运输服务，不得擅自暂停、终止或者转让班线运输。
条件下的义务与禁止
-/
def check_6d5bdf5144eb_20 : Branch := ⟨.db, "班线客运经营者取得道路运输经营许可证后", "", "向公众连续提供运输服务", "擅自暂停、终止或者转让班线运输"⟩
theorem rule_6d5bdf5144eb_20 (e) :
    evaluate check_6d5bdf5144eb_20 e = .opposed ↔ Violated check_6d5bdf5144eb_20 e :=
  conflict_iff _ _
example : tests check_6d5bdf5144eb_20 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff7fc1c6514
原文节选
第三十二条（节选）　造成车辆损坏的，应当依法承担赔偿责任。
分句条件义务
-/
def check_6d5bdf5144eb_32 : Branch := ⟨.d, "造成车辆损坏的", "", "依法承担赔偿责任", ""⟩
theorem rule_6d5bdf5144eb_32 (e) :
    evaluate check_6d5bdf5144eb_32 e = .opposed ↔ Violated check_6d5bdf5144eb_32 e :=
  conflict_iff _ _
example : tests check_6d5bdf5144eb_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b144c0764cb
原文节选
第二十一条（节选）　任何单位和个人不得通过普通邮政或者快递渠道寄递国家秘密载体，不得邮寄国家秘密载体出境。
两项禁止
-/
def check_d654b16c1caf_21 : Branch := ⟨.bb, "", "任何单位和个人", "通过普通邮政或者快递渠道寄递国家秘密载体", "邮寄国家秘密载体出境"⟩
theorem rule_d654b16c1caf_21 (e) :
    evaluate check_d654b16c1caf_21 e = .opposed ↔ Violated check_d654b16c1caf_21 e :=
  conflict_iff _ _
example : tests check_d654b16c1caf_21 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《辽宁省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810c552512e
原文节选
第八条（节选）　未完成防沙治沙年度目标任务的，应当向上一级人民政府书面报告，并采取必要的补救措施。
条件下的两项义务
-/
def check_d260a09f575a_8 : Branch := ⟨.dd, "未完成防沙治沙年度目标任务的", "", "向上一级人民政府书面报告", "采取必要的补救措施"⟩
theorem rule_d260a09f575a_8 (e) :
    evaluate check_d260a09f575a_8 e = .opposed ↔ Violated check_d260a09f575a_8 e :=
  conflict_iff _ _
example : tests check_d260a09f575a_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第二十七条（节选）　农产品生产企业、农民专业合作社以及农产品收购者通过网络食品交易第三方平台销售食用农产品的，应当按照规定附具承诺达标合格证，并在网络食品交易第三方平台展示。
条件下的两项义务
-/
def check_7eb974fe22eb_27 : Branch := ⟨.dd, "农产品生产企业、农民专业合作社以及农产品收购者通过网络食品交易第三方平台销售食用农产品的", "", "按照规定附具承诺达标合格证", "在网络食品交易第三方平台展示"⟩
theorem rule_7eb974fe22eb_27 (e) :
    evaluate check_7eb974fe22eb_27 e = .opposed ↔ Violated check_7eb974fe22eb_27 e :=
  conflict_iff _ _
example : tests check_7eb974fe22eb_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第三十三条（节选）　信息发生变更的，应当及时更新。
分句条件义务
-/
def check_7eb974fe22eb_33 : Branch := ⟨.d, "信息发生变更的", "", "及时更新", ""⟩
theorem rule_7eb974fe22eb_33 (e) :
    evaluate check_7eb974fe22eb_33 e = .opposed ↔ Violated check_7eb974fe22eb_33 e :=
  conflict_iff _ _
example : tests check_7eb974fe22eb_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第四十五条（节选）　无专用餐具饮具清洗消毒设施的，应当使用符合食品安全要求的集中消毒餐具饮具或者一次性餐具饮具；
分句条件义务
-/
def check_7eb974fe22eb_45 : Branch := ⟨.d, "无专用餐具饮具清洗消毒设施的", "", "使用符合食品安全要求的集中消毒餐具饮具或者一次性餐具饮具", ""⟩
theorem rule_7eb974fe22eb_45 (e) :
    evaluate check_7eb974fe22eb_45 e = .opposed ↔ Violated check_7eb974fe22eb_45 e :=
  conflict_iff _ _
example : tests check_7eb974fe22eb_45 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《辽宁省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681c2826cf
原文节选
第十八条（节选）　车辆驶离高速公路时，必须按照出口预告标志，进入指定车道减速行驶。
分句条件义务
-/
def check_8f1a263e830b_18 : Branch := ⟨.d, "车辆驶离高速公路时", "", "按照出口预告标志，进入指定车道减速行驶", ""⟩
theorem rule_8f1a263e830b_18 (e) :
    evaluate check_8f1a263e830b_18 e = .opposed ↔ Violated check_8f1a263e830b_18 e :=
  conflict_iff _ _
example : tests check_8f1a263e830b_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement

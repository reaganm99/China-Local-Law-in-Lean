import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《浙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1d191ef0574
原文节选
第十七条（节选）　中医养生保健机构应当遵守国家有关商业宣传、广告管理规定，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_baf7d672ccde_17 : Rule :=
  ⟨"本条适用范围与共同条件", "中医养生保健机构", "", "遵守国家有关商业宣传、广告管理规定", .duty⟩
theorem rule_baf7d672ccde_17 (e : Evidence) :
    review check_baf7d672ccde_17 e = outcome check_baf7d672ccde_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_baf7d672ccde_17.context = .yes ∧ e.party check_baf7d672ccde_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_baf7d672ccde_17.action = .yes ∧ qualification check_baf7d672ccde_17 e = .yes :=
  review_iff check_baf7d672ccde_17 e
example : tests check_baf7d672ccde_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863cc7622ce
原文节选
第九条（节选）　禁止任何单位和个人为生产、销售本条例第八条规定的产品提供生产场地、运输、保管、仓储等便利条件。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1987789056d3_9 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "任何单位和个人为生产、销售本条例第八条规定的产品提供生产场地、运输、保管、仓储等便利条件", .ban⟩
theorem rule_1987789056d3_9 (e : Evidence) :
    review check_1987789056d3_9 e = outcome check_1987789056d3_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_1987789056d3_9.context = .yes ∧ e.party check_1987789056d3_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1987789056d3_9.action = .yes ∧ qualification check_1987789056d3_9 e = .yes :=
  review_iff check_1987789056d3_9 e
example : tests check_1987789056d3_9 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《浙江省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863cc7622ce
原文节选
第十条（节选）　禁止服务业经营者将本条例第八条规定的产品用于经营性服务。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1987789056d3_10 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "服务业经营者将本条例第八条规定的产品用于经营性服务", .ban⟩
theorem rule_1987789056d3_10 (e : Evidence) :
    review check_1987789056d3_10 e = outcome check_1987789056d3_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_1987789056d3_10.context = .yes ∧ e.party check_1987789056d3_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1987789056d3_10.action = .yes ∧ qualification check_1987789056d3_10 e = .yes :=
  review_iff check_1987789056d3_10 e
example : tests check_1987789056d3_10 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《浙江省人民代表大会代表建议、批评和意见办理的规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c6c5fdc965289
原文节选
第十条（节选）　代表提出建议、批评和意见，应当实事求是、一事一议、明确具体，做到有情况、有分析，提出改进工作、解决问题、完善政策的具体意见和可行性措施。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_79caa0aa885c_10 : Rule :=
  ⟨"代表提出建议、批评和意见，", "本分句依上下文确定的适用主体", "", "实事求是、一事一议、明确具体，做到有情况、有分析，提出改进工作、解决问题、完善政策的具体意见和可行性措施", .duty⟩
theorem rule_79caa0aa885c_10 (e : Evidence) :
    review check_79caa0aa885c_10 e = outcome check_79caa0aa885c_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_79caa0aa885c_10.context = .yes ∧ e.party check_79caa0aa885c_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_79caa0aa885c_10.action = .yes ∧ qualification check_79caa0aa885c_10 e = .yes :=
  review_iff check_79caa0aa885c_10 e
example : tests check_79caa0aa885c_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d78630dc61632
原文节选
第十七条（节选）　依法必须进行招标项目的招标人和政府采购的采购人，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_fd3f4ddfd8a6_17 : Rule :=
  ⟨"依法", "本分句依上下文确定的适用主体", "", "进行招标项目的招标人和政府采购的采购人", .duty⟩
theorem rule_fd3f4ddfd8a6_17 (e : Evidence) :
    review check_fd3f4ddfd8a6_17 e = outcome check_fd3f4ddfd8a6_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_fd3f4ddfd8a6_17.context = .yes ∧ e.party check_fd3f4ddfd8a6_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fd3f4ddfd8a6_17.action = .yes ∧ qualification check_fd3f4ddfd8a6_17 e = .yes :=
  review_iff check_fd3f4ddfd8a6_17 e
example : tests check_fd3f4ddfd8a6_17 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第三条（节选）　示范区建设应当践行新发展理念，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_e6b96dfa6709_3 : Rule :=
  ⟨"本条适用范围与共同条件", "示范区建设", "", "践行新发展理念", .duty⟩
theorem rule_e6b96dfa6709_3 (e : Evidence) :
    review check_e6b96dfa6709_3 e = outcome check_e6b96dfa6709_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_e6b96dfa6709_3.context = .yes ∧ e.party check_e6b96dfa6709_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_e6b96dfa6709_3.action = .yes ∧ qualification check_e6b96dfa6709_3 e = .yes :=
  review_iff check_e6b96dfa6709_3 e
example : tests check_e6b96dfa6709_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省军人军属权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef26af4064b
原文节选
第二十一条（节选）　义务兵退出现役，可以免试进入中等职业学校学习；
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_bf0e4d708f81_21 : Rule :=
  ⟨"义务兵退出现役，", "本分句依上下文确定的适用主体", "", "免试进入中等职业学校学习", .choice⟩
theorem rule_bf0e4d708f81_21 (e : Evidence) :
    review check_bf0e4d708f81_21 e = outcome check_bf0e4d708f81_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_bf0e4d708f81_21.context = .yes ∧ e.party check_bf0e4d708f81_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_bf0e4d708f81_21.action = .yes ∧ qualification check_bf0e4d708f81_21 e = .yes :=
  review_iff check_bf0e4d708f81_21 e
example : tests check_bf0e4d708f81_21 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《浙江省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a26b6fc02ce
原文节选
第五十二条（节选）　本条例的其他条款，乡镇（街道）集体经济组织和村内集体经济组织可以参照执行。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_5d5bd3105c82_52 : Rule :=
  ⟨"本条例的其他条款", "乡镇（街道）集体经济组织和村内集体经济组织", "", "参照执行", .choice⟩
theorem rule_5d5bd3105c82_52 (e : Evidence) :
    review check_5d5bd3105c82_52 e = outcome check_5d5bd3105c82_52.mode true ↔ e.sameEvent = true ∧
    e.applies check_5d5bd3105c82_52.context = .yes ∧ e.party check_5d5bd3105c82_52.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5d5bd3105c82_52.action = .yes ∧ qualification check_5d5bd3105c82_52 e = .yes :=
  review_iff check_5d5bd3105c82_52 e
example : tests check_5d5bd3105c82_52 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《浙江省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c2a031b6e
原文节选
第三十条（节选）　任何单位和个人不得非法干扰和阻挠，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_148161758c79_30 : Rule :=
  ⟨"本条适用范围与共同条件", "任何单位和个人", "", "非法干扰和阻挠", .ban⟩
theorem rule_148161758c79_30 (e : Evidence) :
    review check_148161758c79_30 e = outcome check_148161758c79_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_148161758c79_30.context = .yes ∧ e.party check_148161758c79_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_148161758c79_30.action = .yes ∧ qualification check_148161758c79_30 e = .yes :=
  review_iff check_148161758c79_30 e
example : tests check_148161758c79_30 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《浙江省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304ad0daf2317
原文节选
第五十条（节选）　本条例规定由省地方金融监督管理部门行使的行政处罚，省地方金融监督管理部门可以委托符合《中华人民共和国行政处罚法》规定条件的组织实施。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_2aa226d2ee0f_50 : Rule :=
  ⟨"本条例规定由省地方金融监督管理部门行使的行政处罚", "省地方金融监督管理部门", "", "委托符合《中华人民共和国行政处罚法》规定条件的组织实施", .choice⟩
theorem rule_2aa226d2ee0f_50 (e : Evidence) :
    review check_2aa226d2ee0f_50 e = outcome check_2aa226d2ee0f_50.mode true ↔ e.sameEvent = true ∧
    e.applies check_2aa226d2ee0f_50.context = .yes ∧ e.party check_2aa226d2ee0f_50.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2aa226d2ee0f_50.action = .yes ∧ qualification check_2aa226d2ee0f_50 e = .yes :=
  review_iff check_2aa226d2ee0f_50 e
example : tests check_2aa226d2ee0f_50 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《浙江省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e2a161d61
原文节选
第三十八条（节选）　从事专业性强、技术要求高的体育经营活动，应当配备必要的体育指导人员，为消费者提供专业技术指导和咨询服务；
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_f0cabe18ee21_38 : Rule :=
  ⟨"从事专业性强、技术要求高的体育经营活动，", "本分句依上下文确定的适用主体", "", "配备必要的体育指导人员，为消费者提供专业技术指导和咨询服务", .duty⟩
theorem rule_f0cabe18ee21_38 (e : Evidence) :
    review check_f0cabe18ee21_38 e = outcome check_f0cabe18ee21_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_f0cabe18ee21_38.context = .yes ∧ e.party check_f0cabe18ee21_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f0cabe18ee21_38.action = .yes ∧ qualification check_f0cabe18ee21_38 e = .yes :=
  review_iff check_f0cabe18ee21_38 e
example : tests check_f0cabe18ee21_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a9c6e31f53
原文节选
第二十条（节选）　任何单位或者个人不得侵占、冒领，
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_964c4b0f9b44_20 : Rule :=
  ⟨"本条适用范围与共同条件", "任何单位或者个人", "", "侵占、冒领", .ban⟩
theorem rule_964c4b0f9b44_20 (e : Evidence) :
    review check_964c4b0f9b44_20 e = outcome check_964c4b0f9b44_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_964c4b0f9b44_20.context = .yes ∧ e.party check_964c4b0f9b44_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_964c4b0f9b44_20.action = .yes ∧ qualification check_964c4b0f9b44_20 e = .yes :=
  review_iff check_964c4b0f9b44_20 e
example : tests check_964c4b0f9b44_20 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第二十七条（节选）　机动车驾驶人发生人身伤亡交通事故负有同等以上责任尚不构成犯罪的，在交通事故处理完毕后，应当接受交通事故发生地公安机关交通管理部门组织的为期两日的道路交通安全法律、法规和相关知识的教育。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8466f6c8c5a3_27 : Rule :=
  ⟨"机动车驾驶人发生人身伤亡交通事故负有同等以上责任尚不构成犯罪的，在交通事故处理完毕后，", "本分句依上下文确定的适用主体", "", "接受交通事故发生地公安机关交通管理部门组织的为期两日的道路交通安全法律、法规和相关知识的教育", .duty⟩
theorem rule_8466f6c8c5a3_27 (e : Evidence) :
    review check_8466f6c8c5a3_27 e = outcome check_8466f6c8c5a3_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_8466f6c8c5a3_27.context = .yes ∧ e.party check_8466f6c8c5a3_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8466f6c8c5a3_27.action = .yes ∧ qualification check_8466f6c8c5a3_27 e = .yes :=
  review_iff check_8466f6c8c5a3_27 e
example : tests check_8466f6c8c5a3_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第七十九条（节选）　机动车驾驶人驾驶公路客运车辆载客超过额定乘员一人的，处二百元罚款，超过额定乘员未达百分之二十的，每多超一人加处一百元罚款，但最高罚款不得超过五百元；
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_8466f6c8c5a3_79 : Rule :=
  ⟨"机动车驾驶人驾驶公路客运车辆载客超过额定乘员一人的，处二百元罚款，超过额定乘员未达百分之二十的，每多超一人加处一百元罚款，但最高罚款", "本分句依上下文确定的适用主体", "", "超过五百元", .ban⟩
theorem rule_8466f6c8c5a3_79 (e : Evidence) :
    review check_8466f6c8c5a3_79 e = outcome check_8466f6c8c5a3_79.mode true ↔ e.sameEvent = true ∧
    e.applies check_8466f6c8c5a3_79.context = .yes ∧ e.party check_8466f6c8c5a3_79.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8466f6c8c5a3_79.action = .yes ∧ qualification check_8466f6c8c5a3_79 e = .yes :=
  review_iff check_8466f6c8c5a3_79 e
example : tests check_8466f6c8c5a3_79 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《浙江省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752afaea0604d7
原文节选
第十八条（节选）　市、县社会保险行政部门对受理的工伤认定申请，应当依照《工伤保险条例》规定在法定期限内及时作出是否属于工伤的认定决定。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_01e6c2befb13_18 : Rule :=
  ⟨"市、县社会保险行政部门对受理的工伤认定申请，", "本分句依上下文确定的适用主体", "", "依照《工伤保险条例》规定在法定期限内及时作出是否属于工伤的认定决定", .duty⟩
theorem rule_01e6c2befb13_18 (e : Evidence) :
    review check_01e6c2befb13_18 e = outcome check_01e6c2befb13_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_01e6c2befb13_18.context = .yes ∧ e.party check_01e6c2befb13_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_01e6c2befb13_18.action = .yes ∧ qualification check_01e6c2befb13_18 e = .yes :=
  review_iff check_01e6c2befb13_18 e
example : tests check_01e6c2befb13_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
原文节选
第八条（节选）　未成年人的父母或者其他监护人应当创造良好、和睦、文明的家庭环境，尊重和保障未成年人在人身、财产、受教育等方面的权利，依法履行对未成年人的监护职责和抚养义务。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ccccba7c81f0_8 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "创造良好、和睦、文明的家庭环境，尊重和保障未成年人在人身、财产、受教育等方面的权利，依法履行对未成年人的监护职责和抚养义务", .duty⟩
theorem rule_ccccba7c81f0_8 (e : Evidence) :
    review check_ccccba7c81f0_8 e = outcome check_ccccba7c81f0_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_ccccba7c81f0_8.context = .yes ∧ e.party check_ccccba7c81f0_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ccccba7c81f0_8.action = .yes ∧ qualification check_ccccba7c81f0_8 e = .yes :=
  review_iff check_ccccba7c81f0_8 e
example : tests check_ccccba7c81f0_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
原文节选
第九条（节选）　未成年人的父母或者其他监护人应当教育和指导未成年人养成良好的生活、学习习惯，增强自理自律能力和情绪管理能力。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ccccba7c81f0_9 : Rule :=
  ⟨"未成年人的父母或者其他监护人", "本分句依上下文确定的适用主体", "", "教育和指导未成年人养成良好的生活、学习习惯，增强自理自律能力和情绪管理能力", .duty⟩
theorem rule_ccccba7c81f0_9 (e : Evidence) :
    review check_ccccba7c81f0_9 e = outcome check_ccccba7c81f0_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_ccccba7c81f0_9.context = .yes ∧ e.party check_ccccba7c81f0_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ccccba7c81f0_9.action = .yes ∧ qualification check_ccccba7c81f0_9 e = .yes :=
  review_iff check_ccccba7c81f0_9 e
example : tests check_ccccba7c81f0_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
原文节选
第三十八条（节选）　禁止向未成年人销售烟（含电子烟等新型烟草制品）、酒、彩票或者兑付彩票奖金；
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_ccccba7c81f0_38 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "向未成年人销售烟（含电子烟等新型烟草制品）、酒、彩票或者兑付彩票奖金", .ban⟩
theorem rule_ccccba7c81f0_38 (e : Evidence) :
    review check_ccccba7c81f0_38 e = outcome check_ccccba7c81f0_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_ccccba7c81f0_38.context = .yes ∧ e.party check_ccccba7c81f0_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ccccba7c81f0_38.action = .yes ∧ qualification check_ccccba7c81f0_38 e = .yes :=
  review_iff check_ccccba7c81f0_38 e
example : tests check_ccccba7c81f0_38 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《浙江省森林消防条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869b825284b
原文节选
第二十六条（节选）　执行扑救森林火灾任务的消防车辆在保证安全的前提下，不受行驶路线、行驶方向、行驶速度和信号灯的限制，其他车辆和行人应当主动让行。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d5c92af4539d_26 : Rule :=
  ⟨"执行扑救森林火灾任务的消防车辆在保证安全的前提下，不受行驶路线、行驶方向、行驶速度和信号灯的限制，其他车辆和行人", "本分句依上下文确定的适用主体", "", "主动让行", .duty⟩
theorem rule_d5c92af4539d_26 (e : Evidence) :
    review check_d5c92af4539d_26 e = outcome check_d5c92af4539d_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5c92af4539d_26.context = .yes ∧ e.party check_d5c92af4539d_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5c92af4539d_26.action = .yes ∧ qualification check_d5c92af4539d_26 e = .yes :=
  review_iff check_d5c92af4539d_26 e
example : tests check_d5c92af4539d_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省水文管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017689489b500a52
原文节选
第三十条（节选）　本条例规定的行政处罚，省、设区的市人民政府水行政主管部门可以委托其直属的水文机构依法实施。
单独分句中的选择办理
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_611dfddf80fa_30 : Rule :=
  ⟨"本条例规定的行政处罚", "省、设区的市人民政府水行政主管部门", "", "委托其直属的水文机构依法实施", .choice⟩
theorem rule_611dfddf80fa_30 (e : Evidence) :
    review check_611dfddf80fa_30 e = outcome check_611dfddf80fa_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_611dfddf80fa_30.context = .yes ∧ e.party check_611dfddf80fa_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_611dfddf80fa_30.action = .yes ∧ qualification check_611dfddf80fa_30 e = .yes :=
  review_iff check_611dfddf80fa_30 e
example : tests check_611dfddf80fa_30 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《浙江省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a3c1535033c
原文节选
第三十八条（节选）　禁止养殖、销售未经国家或者省批准的外来水生物种。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_1ff1733f35b3_38 : Rule :=
  ⟨"本条适用范围与共同条件", "本分句依上下文确定的适用主体", "", "养殖、销售未经国家或者省批准的外来水生物种", .ban⟩
theorem rule_1ff1733f35b3_38 (e : Evidence) :
    review check_1ff1733f35b3_38 e = outcome check_1ff1733f35b3_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_1ff1733f35b3_38.context = .yes ∧ e.party check_1ff1733f35b3_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1ff1733f35b3_38.action = .yes ∧ qualification check_1ff1733f35b3_38 e = .yes :=
  review_iff check_1ff1733f35b3_38 e
example : tests check_1ff1733f35b3_38 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《浙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91382e65489b
原文节选
第九条（节选）　对举报有功人员，应当按照有关规定给予奖励。
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_45cded9256a2_9 : Rule :=
  ⟨"对举报有功人员，", "本分句依上下文确定的适用主体", "", "按照有关规定给予奖励", .duty⟩
theorem rule_45cded9256a2_9 (e : Evidence) :
    review check_45cded9256a2_9 e = outcome check_45cded9256a2_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_45cded9256a2_9.context = .yes ∧ e.party check_45cded9256a2_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_45cded9256a2_9.action = .yes ∧ qualification check_45cded9256a2_9 e = .yes :=
  review_iff check_45cded9256a2_9 e
example : tests check_45cded9256a2_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《浙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01826831bad744f2
原文节选
第三十八条（节选）　货主不得在托运普通货物时夹带危险品以及其他禁运物品。
单独分句中的禁止行为
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_d5b278273081_38 : Rule :=
  ⟨"货主", "本分句依上下文确定的适用主体", "", "在托运普通货物时夹带危险品以及其他禁运物品", .ban⟩
theorem rule_d5b278273081_38 (e : Evidence) :
    review check_d5b278273081_38 e = outcome check_d5b278273081_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5b278273081_38.context = .yes ∧ e.party check_d5b278273081_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5b278273081_38.action = .yes ∧ qualification check_d5b278273081_38 e = .yes :=
  review_iff check_d5b278273081_38 e
example : tests check_d5b278273081_38 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《浙江省院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a14e441cf3cfd
原文节选
第二十四条（节选）　医疗机构应当落实首诊负责制，
单独分句中的履行义务
-/
-- 只核对所引行为，前置限定与主体合读。省略条件和主体、后续分支及例外须按原条核实。
def check_eadb481e1c82_24 : Rule :=
  ⟨"本条适用范围与共同条件", "医疗机构", "", "落实首诊负责制", .duty⟩
theorem rule_eadb481e1c82_24 (e : Evidence) :
    review check_eadb481e1c82_24 e = outcome check_eadb481e1c82_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_eadb481e1c82_24.context = .yes ∧ e.party check_eadb481e1c82_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_eadb481e1c82_24.action = .yes ∧ qualification check_eadb481e1c82_24 e = .yes :=
  review_iff check_eadb481e1c82_24 e
example : tests check_eadb481e1c82_24 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

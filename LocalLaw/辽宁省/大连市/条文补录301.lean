import LocalLaw.Criteria

/- 核对范围限于文中标出的适用句或编号清单。原文按版本定位，尚未逐条人工复核。
地域按省级地区和市州的规范全称输入，省级立法不限定下属城市。地域指法条要求的联系地点。
事项由外部按完整描述核定，other 仅表示转引条款所说的其他规定是否存在。
清单依次输入第（一）项到最后一项。义务项输入是否履行，禁止项输入行为是否发生，情形项输入是否成立。
适用主体、各项例外、多个行为之间的关系及法律后果另核。条件不适用填 exempt，尚未核实填 unknown。
clear 只表示在适用项中未找到确定的未履行项、禁止行为或触发情形，且没有未知项。
-/

namespace LocalLaw.Supplement
open LocalLaw.Criteria

/- 《大连市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e82e54833b5
原文
第二条　本市行政区域内公共供水（包括二次供水）、自建设施供水、使用公共供水及其相关管理活动，适用本条例。
地域和事项 · 「本市行政区域内公共供水（包括二次供水）、自建设施供水、使用公共供水及其相关管理活动，适用本条例。」
-/
def domain_eebe28fada6e_2 : Domain := ⟨"辽宁省", "大连市", "公共供水（包括二次供水）、自建设施供水、使用公共供水及其相关管理活动", false⟩
def check_eebe28fada6e_2 := route domain_eebe28fada6e_2
theorem rule_eebe28fada6e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_eebe28fada6e_2 p c fact other = .included ↔ territory domain_eebe28fada6e_2 p c ∧
    fact domain_eebe28fada6e_2.subject = .yes ∧ (domain_eebe28fada6e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_eebe28fada6e_2 p c fact other
example : check_eebe28fada6e_2 "辽宁省" "大连市" (fun _ => .yes) .no = .included := by decide
example : check_eebe28fada6e_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_eebe28fada6e_2 "辽宁省" "大连市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《大连市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad0c9b00be8
原文
第二条　本市行政区域内供热用热及相关管理活动，适用本条例。
地域和事项 · 「本市行政区域内供热用热及相关管理活动，适用本条例。」
-/
def domain_374104cb7bb5_2 : Domain := ⟨"辽宁省", "大连市", "供热用热及相关管理活动", false⟩
def check_374104cb7bb5_2 := route domain_374104cb7bb5_2
theorem rule_374104cb7bb5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_374104cb7bb5_2 p c fact other = .included ↔ territory domain_374104cb7bb5_2 p c ∧
    fact domain_374104cb7bb5_2.subject = .yes ∧ (domain_374104cb7bb5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_374104cb7bb5_2 p c fact other
example : check_374104cb7bb5_2 "辽宁省" "大连市" (fun _ => .yes) .no = .included := by decide
example : check_374104cb7bb5_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_374104cb7bb5_2 "辽宁省" "大连市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《大连市劳动和社会保险监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa0f8b3ad0
原文
第七条　劳动保障监察机构履行下列职责：
（一）宣传劳动和社会保险法律、法规；
（二）监督检查用人单位遵守劳动和社会保险法律、法规的情况；
（三）受理公民、法人和其他组织对违反劳动和社会保险法律、法规行为的投诉或举报；
（四）纠正和查处违反劳动和社会保险法律、法规的行为；
（五）法律、法规规定的其他监察职责。
分项义务 · 「劳动保障监察机构履行下列职责：」
-/
def check_2b221d147d5a_7 := review .obligation 5
theorem rule_2b221d147d5a_7 (xs : List Item) :
    check_2b221d147d5a_7 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_2b221d147d5a_7 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_2b221d147d5a_7 (List.replicate 5 .yes) = .clear := by decide
example : check_2b221d147d5a_7 (List.replicate 5 .unknown) = .pending := by decide
example : check_2b221d147d5a_7 (List.replicate 4 .no) = .wrongCount := by decide

/- 《大连市医疗卫生设施规划建设条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f1e4e2194732
原文
第十一条　专业公共卫生机构的规划应当符合下列要求：
（一）全市应当规划一个血液中心及一个核辐射应急救治基地；
（二）市及区（市）县应当在本行政区域内分别规划一个疾病预防控制中心及一个妇幼健康服务机构；
（三）市及县（市）应当在本行政区域内规划一个急救中心。
其他专业公共卫生机构的布局规划按照相关规定执行。
分项义务 · 「专业公共卫生机构的规划应当符合下列要求：」
-/
def check_4aac768808f1_11 := review .obligation 3
theorem rule_4aac768808f1_11 (xs : List Item) :
    check_4aac768808f1_11 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_4aac768808f1_11 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_4aac768808f1_11 (List.replicate 3 .yes) = .clear := by decide
example : check_4aac768808f1_11 (List.replicate 3 .unknown) = .pending := by decide
example : check_4aac768808f1_11 (List.replicate 2 .no) = .wrongCount := by decide

/- 《大连市医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182fd065fb82bef
原文
第二条　本市行政区域内医疗纠纷的预防和处理，适用本条例。
本条例所称医疗纠纷，是指医患双方因诊疗活动引发的争议。
本条例所称诊疗活动，是指医疗机构及其医务人员通过各种检查，使用药物、器械及手术等方法，对疾病作出判断和消除疾病、缓解病情、减轻痛苦、改善功能、延长生命、帮助患者恢复健康的活动。
地域和事项 · 「本市行政区域内医疗纠纷的预防和处理，适用本条例。」
-/
def domain_f52d7f10f5c5_2 : Domain := ⟨"辽宁省", "大连市", "医疗纠纷的预防和处理", false⟩
def check_f52d7f10f5c5_2 := route domain_f52d7f10f5c5_2
theorem rule_f52d7f10f5c5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f52d7f10f5c5_2 p c fact other = .included ↔ territory domain_f52d7f10f5c5_2 p c ∧
    fact domain_f52d7f10f5c5_2.subject = .yes ∧ (domain_f52d7f10f5c5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f52d7f10f5c5_2 p c fact other
example : check_f52d7f10f5c5_2 "辽宁省" "大连市" (fun _ => .yes) .no = .included := by decide
example : check_f52d7f10f5c5_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f52d7f10f5c5_2 "辽宁省" "大连市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《大连市医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182fd065fb82bef
原文
第十三条　医疗机构及其医务人员在诊疗活动中不得实施下列行为：
（一）违反诊疗规范实施不必要的检查、治疗；
（二）违法违规开展医疗技术临床应用或者使用药品、医疗器械、消毒药剂、血液等；
（三）篡改、伪造、隐匿、毁灭、丢弃病历资料；
（四）利用职务之便索要、非法收受财物或者牟取其他不正当利益；
（五）法律、法规和诊疗规范、常规禁止的其他行为。
分项禁止 · 「医疗机构及其医务人员在诊疗活动中不得实施下列行为：」
-/
def check_f52d7f10f5c5_13 := review .prohibition 5
theorem rule_f52d7f10f5c5_13 (xs : List Item) :
    check_f52d7f10f5c5_13 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_f52d7f10f5c5_13 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_f52d7f10f5c5_13 (List.replicate 5 .no) = .clear := by decide
example : check_f52d7f10f5c5_13 (List.replicate 5 .unknown) = .pending := by decide
example : check_f52d7f10f5c5_13 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《大连市医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182fd065fb82bef
原文
第十四条　患者及其近亲属在诊疗活动中应当遵守下列规定：
（一）遵守诊疗制度和医疗秩序，尊重医务人员；
（二）如实陈述病情、病史，配合医务人员进行符合诊疗规范的检查、诊断、治疗和护理；
（三）根据疾病转归情况，配合医疗机构转诊或者出院的安排；
（四）按照规定支付医疗费用；
（五）对诊疗行为有异议的，通过合法途径表达意见和诉求；
（六）在突发公共卫生事件中，配合接受隔离治疗、医学观察等措施。
分项义务 · 「患者及其近亲属在诊疗活动中应当遵守下列规定：」
-/
def check_f52d7f10f5c5_14 := review .obligation 6
theorem rule_f52d7f10f5c5_14 (xs : List Item) :
    check_f52d7f10f5c5_14 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_f52d7f10f5c5_14 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_f52d7f10f5c5_14 (List.replicate 6 .yes) = .clear := by decide
example : check_f52d7f10f5c5_14 (List.replicate 6 .unknown) = .pending := by decide
example : check_f52d7f10f5c5_14 (List.replicate 5 .no) = .wrongCount := by decide

/- 《大连市医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182fd065fb82bef
原文
第二十条　发生医疗纠纷后，任何组织和个人不得实施下列行为：
（一）在医疗机构私设灵堂、摆放花圈、焚烧纸钱、悬挂横幅、堵塞大门或者以其他方式扰乱医疗秩序；
（二）在医疗机构违规停放尸体；
（三）非法携带易燃、易爆等危险物品和管制器具进入医疗机构；
（四）抢夺、毁灭病历资料；
（五）殴打医务人员或者故意伤害医务人员身体、故意损毁公私财物；
（六）以不准离开工作场所等方式非法限制医务人员人身自由；
（七）公然侮辱、恐吓医务人员；
（八）故意扩大事态，教唆他人对医疗机构或者医务人员实施违法行为，或者以受他人委托处理医疗纠纷为名实施敲诈勒索、寻衅滋事等行为；
（九）编造、传播虚假信息扰乱社会秩序；
（十）其他扰乱医疗秩序的行为。
分项禁止 · 「发生医疗纠纷后，任何组织和个人不得实施下列行为：」
-/
def check_f52d7f10f5c5_20 := review .prohibition 10
theorem rule_f52d7f10f5c5_20 (xs : List Item) :
    check_f52d7f10f5c5_20 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_f52d7f10f5c5_20 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_f52d7f10f5c5_20 (List.replicate 10 .no) = .clear := by decide
example : check_f52d7f10f5c5_20 (List.replicate 10 .unknown) = .pending := by decide
example : check_f52d7f10f5c5_20 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《大连市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f744beb4a2119
原文
第二条　本市行政区域内华侨合法权益的保护，适用本条例。
本条例所称华侨,是指定居在国外的中国公民。华侨身份的认定，由市及区（市）县侨务主管部门按照国家有关规定执行。
地域和事项 · 「本市行政区域内华侨合法权益的保护，适用本条例。」
-/
def domain_54ae7fbd9045_2 : Domain := ⟨"辽宁省", "大连市", "华侨合法权益的保护", false⟩
def check_54ae7fbd9045_2 := route domain_54ae7fbd9045_2
theorem rule_54ae7fbd9045_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_54ae7fbd9045_2 p c fact other = .included ↔ territory domain_54ae7fbd9045_2 p c ∧
    fact domain_54ae7fbd9045_2.subject = .yes ∧ (domain_54ae7fbd9045_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_54ae7fbd9045_2 p c fact other
example : check_54ae7fbd9045_2 "辽宁省" "大连市" (fun _ => .yes) .no = .included := by decide
example : check_54ae7fbd9045_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_54ae7fbd9045_2 "辽宁省" "大连市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《大连市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfa58cd40a19
原文
第三十六条　有下列情形之一的，建设单位或者个人在申请办理规划许可时，提交的规划方案应当包含历史保护专题：
（一）在历史文化名镇、历史文化名村、历史文化街区核心保护范围内，依法进行新建、扩建必要的基础设施和公共服务设施活动的；
（二）在历史文化名镇、历史文化名村、历史文化街区建设控制地带内，历史文化风貌区、历史建筑的保护范围内，依法进行新建、改建、扩建活动的。
市、县（市）人民政府自然资源主管部门在作出规划许可前，应当征求同级文物主管部门的意见。
列举情形之一 · 「有下列情形之一的，建设单位或者个人在申请办理规划许可时，提交的规划方案应当包含历史保护专题：」
-/
def check_2028b2c6187d_36 := review .alternative 2
theorem rule_2028b2c6187d_36 (xs : List Item) :
    check_2028b2c6187d_36 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_2028b2c6187d_36 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_2028b2c6187d_36 (List.replicate 2 .no) = .clear := by decide
example : check_2028b2c6187d_36 (List.replicate 2 .unknown) = .pending := by decide
example : check_2028b2c6187d_36 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《大连市商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1a163ade
原文
第三条　本市行政区域内市场的设立、经营管理、场内交易以及相关监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内市场的设立、经营管理、场内交易以及相关监督管理活动，适用本条例。」
-/
def domain_ba7d9dd75abb_3 : Domain := ⟨"辽宁省", "大连市", "市场的设立、经营管理、场内交易以及相关监督管理活动", false⟩
def check_ba7d9dd75abb_3 := route domain_ba7d9dd75abb_3
theorem rule_ba7d9dd75abb_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ba7d9dd75abb_3 p c fact other = .included ↔ territory domain_ba7d9dd75abb_3 p c ∧
    fact domain_ba7d9dd75abb_3.subject = .yes ∧ (domain_ba7d9dd75abb_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_ba7d9dd75abb_3 p c fact other
example : check_ba7d9dd75abb_3 "辽宁省" "大连市" (fun _ => .yes) .no = .included := by decide
example : check_ba7d9dd75abb_3 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ba7d9dd75abb_3 "辽宁省" "大连市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文
第二条　本条例适用于本市行政区域内国土空间规划的制定、修改、实施、监督检查以及国土空间用途管制等相关活动。
本条例所称国土空间，包括本市陆域空间和管理的海域空间。
地域和事项 · 「本条例适用于本市行政区域内国土空间规划的制定、修改、实施、监督检查以及国土空间用途管制等相关活动。」
-/
def domain_a10de80f26eb_2 : Domain := ⟨"辽宁省", "大连市", "国土空间规划的制定、修改、实施、监督检查以及国土空间用途管制等相关活动", false⟩
def check_a10de80f26eb_2 := route domain_a10de80f26eb_2
theorem rule_a10de80f26eb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a10de80f26eb_2 p c fact other = .included ↔ territory domain_a10de80f26eb_2 p c ∧
    fact domain_a10de80f26eb_2.subject = .yes ∧ (domain_a10de80f26eb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a10de80f26eb_2 p c fact other
example : check_a10de80f26eb_2 "辽宁省" "大连市" (fun _ => .yes) .no = .included := by decide
example : check_a10de80f26eb_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a10de80f26eb_2 "辽宁省" "大连市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《大连市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e4bd6a67ed6
原文
第四十二条　从事城市生活垃圾经营性清扫、收集、运输活动，应当遵守下列规定：
（一）按照环境卫生作业标准、作业规范在规定的时间内清扫、收运生活垃圾；
（二）将收集的生活垃圾运到环境卫生主管部门确定的处置场所；
（三）作业后及时对垃圾收集、处置设施进行保洁复位，清理作业场地，保持垃圾收集设施和周边环境的干净整洁。
分项义务 · 「从事城市生活垃圾经营性清扫、收集、运输活动，应当遵守下列规定：」
-/
def check_48e1b85af5a7_42 := review .obligation 3
theorem rule_48e1b85af5a7_42 (xs : List Item) :
    check_48e1b85af5a7_42 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_48e1b85af5a7_42 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_48e1b85af5a7_42 (List.replicate 3 .yes) = .clear := by decide
example : check_48e1b85af5a7_42 (List.replicate 3 .unknown) = .pending := by decide
example : check_48e1b85af5a7_42 (List.replicate 2 .no) = .wrongCount := by decide

/- 《大连市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e4bd6a67ed6
原文
第四十三条　从事城市生活垃圾经营性处置活动，应当遵守下列规定：
（一）按照国家有关规定和技术标准处置生活垃圾；
（二）按照规定处理处置过程中产生的污水、废气、废渣、粉尘等，防止二次污染；
（三）按照要求定期进行水、气、土壤等环境影响监测，对垃圾处理设施的性能和环保指标进行检测、评价，向环境卫生管理机构报告检测、评价结果。
分项义务 · 「从事城市生活垃圾经营性处置活动，应当遵守下列规定：」
-/
def check_48e1b85af5a7_43 := review .obligation 3
theorem rule_48e1b85af5a7_43 (xs : List Item) :
    check_48e1b85af5a7_43 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_48e1b85af5a7_43 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_48e1b85af5a7_43 (List.replicate 3 .yes) = .clear := by decide
example : check_48e1b85af5a7_43 (List.replicate 3 .unknown) = .pending := by decide
example : check_48e1b85af5a7_43 (List.replicate 2 .no) = .wrongCount := by decide

/- 《大连市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba7f0656b0f73
原文
第三十五条　燃气用户及相关单位和个人应当遵守法律法规有关安全用气的管理规定，并不得有下列行为：
（一）在地下室、半地下室或者高层民用建筑使用瓶装燃气；
（二）使用明火检查燃气泄漏；
（三）拆卸、改装、加热、摔砸燃气气瓶，或者倒置、横卧使用燃气气瓶；
（四）自行涂改燃气气瓶检验标志，拆修瓶阀、附件；
（五）使用超期未检验、检验不合格或者报废燃气气瓶。
餐饮经营者使用瓶装燃气的，还不得违反国家、省和本市有关餐饮经营者瓶装燃气安全使用条件中的强制性要求。
分项禁止 · 「燃气用户及相关单位和个人应当遵守法律法规有关安全用气的管理规定，并不得有下列行为：」
-/
def check_5f04f24adbbb_35 := review .prohibition 5
theorem rule_5f04f24adbbb_35 (xs : List Item) :
    check_5f04f24adbbb_35 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_5f04f24adbbb_35 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_5f04f24adbbb_35 (List.replicate 5 .no) = .clear := by decide
example : check_5f04f24adbbb_35 (List.replicate 5 .unknown) = .pending := by decide
example : check_5f04f24adbbb_35 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《大连市外商投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018ba7ed09ff0e32
原文
第二条　本市行政区域内的外商投资促进活动，适用本条例。
地域和事项 · 「本市行政区域内的外商投资促进活动，适用本条例。」
-/
def domain_f976b1814a85_2 : Domain := ⟨"辽宁省", "大连市", "的外商投资促进活动", false⟩
def check_f976b1814a85_2 := route domain_f976b1814a85_2
theorem rule_f976b1814a85_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f976b1814a85_2 p c fact other = .included ↔ territory domain_f976b1814a85_2 p c ∧
    fact domain_f976b1814a85_2.subject = .yes ∧ (domain_f976b1814a85_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f976b1814a85_2 p c fact other
example : check_f976b1814a85_2 "辽宁省" "大连市" (fun _ => .yes) .no = .included := by decide
example : check_f976b1814a85_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f976b1814a85_2 "辽宁省" "大连市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《大连市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e38ef6b3d4237
原文
第二十六条　生产经营单位进行危险作业时，应当遵守下列规定：
（一）对作业内容进行危险有害因素辨识，严格实施作业前风险分析；
（二）制定作业方案和应急处置方案，设置作业现场安全区域，明确安全防范和应急处置措施，并严格执行内部审批程序；
（三）按照规定开具危险作业票证，并对危险作业票证进行现场查验，确认安全措施落实情况、作业环境和条件、作业人员上岗资格；
（四）指定专门人员进行现场统一指挥、管理和监护，并对作业现场负责人、作业人员、救护人员和监护人员等进行现场安全培训和安全技术交底；
（五）作业人员应当服从现场的统一指挥和调度，严格遵守作业方案、操作规程和安全防护措施；
（六）在作业现场采取照明、通风、检测、通信、监测和设立安全警示标志等措施；
（七）按规定配备劳动防护用品和应急救援器材，确保应急疏散通道畅通；
（八）法律、法规和国家标准或者行业标准规定的其他安全管理要求。
生产经营单位委托其他单位进行危险作业的，应当在作业前与受托方签订安全生产管理协议，协议中明确各自的安全生产职责。
分项义务 · 「生产经营单位进行危险作业时，应当遵守下列规定：」
-/
def check_a35407d43299_26 := review .obligation 8
theorem rule_a35407d43299_26 (xs : List Item) :
    check_a35407d43299_26 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_a35407d43299_26 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_a35407d43299_26 (List.replicate 8 .yes) = .clear := by decide
example : check_a35407d43299_26 (List.replicate 8 .unknown) = .pending := by decide
example : check_a35407d43299_26 (List.replicate 7 .no) = .wrongCount := by decide

/- 《大连市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e38ef6b3d4237
原文
第二十八条　歌舞厅、影剧院、体育场（馆）、宾馆、饭店、商（市）场、旅游景区、游乐场、网吧、酒吧、养老院、车站、码头、机场等人员密集场所，以及剧本杀、密室逃脱等剧本娱乐经营场所的经营单位，应当遵守下列规定：
（一）不得违法改变经营场所建筑的主体和承重结构；
（二）设置标志明显的安全出口和符合疏散要求的疏散通道，并保持畅通；
（三）按照规定配备应急广播和指挥系统、应急照明设施、消防器材，安装安全监控系统，并确保完好、有效；
（四）经营场所实际容纳的人员不得超过规定的容纳人数；
（五）有关责任人能够熟练使用应急广播和指挥系统，掌握应急救援预案的全部内容；
（六）从业人员能够熟练使用消防器材等应急装备，知晓安全出口和疏散通道的位置及本岗位的应急救援职责；
（七）法律、法规的其他有关规定。
分项义务 · 「歌舞厅、影剧院、体育场（馆）、宾馆、饭店、商（市）场、旅游景区、游乐场、网吧、酒吧、养老院、车站、码头、机场等人员密集场所，以及剧本杀、密室逃脱等剧本娱乐经营场所的经营单位，应当遵守下列规定：」
-/
def check_a35407d43299_28 := review .obligation 7
theorem rule_a35407d43299_28 (xs : List Item) :
    check_a35407d43299_28 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_a35407d43299_28 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_a35407d43299_28 (List.replicate 7 .yes) = .clear := by decide
example : check_a35407d43299_28 (List.replicate 7 .unknown) = .pending := by decide
example : check_a35407d43299_28 (List.replicate 6 .no) = .wrongCount := by decide

/- 《大连市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189445eee6f1247
原文
第二条　本条例适用于本市行政区域内的客运出租汽车经营和管理活动。
地域和事项 · 「本条例适用于本市行政区域内的客运出租汽车经营和管理活动。」
-/
def domain_968474dd1085_2 : Domain := ⟨"辽宁省", "大连市", "的客运出租汽车经营和管理活动", false⟩
def check_968474dd1085_2 := route domain_968474dd1085_2
theorem rule_968474dd1085_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_968474dd1085_2 p c fact other = .included ↔ territory domain_968474dd1085_2 p c ∧
    fact domain_968474dd1085_2.subject = .yes ∧ (domain_968474dd1085_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_968474dd1085_2 p c fact other
example : check_968474dd1085_2 "辽宁省" "大连市" (fun _ => .yes) .no = .included := by decide
example : check_968474dd1085_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_968474dd1085_2 "辽宁省" "大连市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《大连市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189445eee6f1247
原文
第二十七条　客运出租汽车经营者应当遵守下列规定：
（一）接受市交通主管部门的管理和业务培训，协助客运出租汽车管理机构处理投诉、举报；
（二）执行市价格主管部门规定的租价标准，按规定使用税务部门制发的票据，依法缴纳有关税费；
（三）依法办理乘客意外伤害保险；
（四）保证车辆技术状况完好，建立单车技术档案，按时接受车辆审验和车辆检测；
（五）对驾驶员进行安全教育、职业道德教育，确保营运安全和规范；
（六）收取承包费、日收班费等费用执行市人民政府规定的标准；
（七）法律、法规的其他规定。
分项义务 · 「客运出租汽车经营者应当遵守下列规定：」
-/
def check_968474dd1085_27 := review .obligation 7
theorem rule_968474dd1085_27 (xs : List Item) :
    check_968474dd1085_27 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_968474dd1085_27 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_968474dd1085_27 (List.replicate 7 .yes) = .clear := by decide
example : check_968474dd1085_27 (List.replicate 7 .unknown) = .pending := by decide
example : check_968474dd1085_27 (List.replicate 6 .no) = .wrongCount := by decide

/- 《大连市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189445eee6f1247
原文
第二十八条　客运出租汽车驾驶员应当遵守下列规定：
（一）营运时携带客运出租汽车驾驶员从业资格证和车辆营运证，按照客运出租汽车管理机构的规定着装，仪表整洁；
（二）保持车辆号牌齐全清晰，按照客运出租汽车管理机构的规定及时更换坐椅套并定期消毒；
（三）礼貌待客、文明服务、安全行车，按照合理路线或者乘客要求的路线行驶；
（四）按照乘客合理要求使用空调、音响，按规定使用对讲通信设施；
（五）按照规定使用出租汽车计价器和车载收费设施，按出租汽车计价器显示金额收费，并按规定使用票据；
（六）不得拒绝载客，不得采取欺骗、威胁等方式招揽他人同乘；
（七）遵守停车场（站）、乘降点、返程搭载站点秩序，服从调度管理；
（八）发现有违法犯罪嫌疑的人员及时报告公安机关；
（九）接受市交通主管部门的管理和岗位培训；
（十）执行法律、法规和国家、省、市人民政府其他有关客运服务的规定。
分项义务 · 「客运出租汽车驾驶员应当遵守下列规定：」
-/
def check_968474dd1085_28 := review .obligation 10
theorem rule_968474dd1085_28 (xs : List Item) :
    check_968474dd1085_28 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_968474dd1085_28 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_968474dd1085_28 (List.replicate 10 .yes) = .clear := by decide
example : check_968474dd1085_28 (List.replicate 10 .unknown) = .pending := by decide
example : check_968474dd1085_28 (List.replicate 9 .no) = .wrongCount := by decide

/- 《大连市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe5de03f81
原文
第二条　本条例适用于本市行政区域内的志愿服务活动。
地域和事项 · 「本条例适用于本市行政区域内的志愿服务活动。」
-/
def domain_674908747713_2 : Domain := ⟨"辽宁省", "大连市", "的志愿服务活动", false⟩
def check_674908747713_2 := route domain_674908747713_2
theorem rule_674908747713_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_674908747713_2 p c fact other = .included ↔ territory domain_674908747713_2 p c ∧
    fact domain_674908747713_2.subject = .yes ∧ (domain_674908747713_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_674908747713_2 p c fact other
example : check_674908747713_2 "辽宁省" "大连市" (fun _ => .yes) .no = .included := by decide
example : check_674908747713_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_674908747713_2 "辽宁省" "大连市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《大连市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe5de03f81
原文
第十条　志愿者应当履行下列义务：
（一）提供志愿服务时应当尊重志愿服务对象，征得志愿服务对象的同意，并明示所提供的服务为志愿服务；
（二）履行志愿服务承诺；
（三）维护志愿服务对象的合法权益，保守志愿服务对象的秘密；
（四）不能继续从事志愿服务活动时，应当及时告知志愿服务组织或者志愿服务对象；
（五）参加志愿服务组织的，应当接受志愿服务组织的安排和管理，维护志愿服务组织的声誉和形象；
（六）法律、法规规定的其他义务。
分项义务 · 「志愿者应当履行下列义务：」
-/
def check_674908747713_10 := review .obligation 6
theorem rule_674908747713_10 (xs : List Item) :
    check_674908747713_10 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_674908747713_10 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_674908747713_10 (List.replicate 6 .yes) = .clear := by decide
example : check_674908747713_10 (List.replicate 6 .unknown) = .pending := by decide
example : check_674908747713_10 (List.replicate 5 .no) = .wrongCount := by decide

/- 《大连市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe5de03f81
原文
第十七条　志愿服务组织应当履行下列职责：
（一）制定志愿服务计划和项目，组织实施志愿服务活动；
（二）负责志愿者的招募、登记、注册、培训、考核；
（三）为志愿者提供必要的帮助，维护志愿者的合法权益；
（四）依法接收、使用和管理志愿服务活动的资金、物资；
（五）建立志愿服务档案，记录志愿服务信息，根据志愿者要求，如实开具志愿服务证明；
（六）履行法律、法规规定的其他职责。
分项义务 · 「志愿服务组织应当履行下列职责：」
-/
def check_674908747713_17 := review .obligation 6
theorem rule_674908747713_17 (xs : List Item) :
    check_674908747713_17 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_674908747713_17 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_674908747713_17 (List.replicate 6 .yes) = .clear := by decide
example : check_674908747713_17 (List.replicate 6 .unknown) = .pending := by decide
example : check_674908747713_17 (List.replicate 5 .no) = .wrongCount := by decide

/- 《大连市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c51a155b0350
原文
第十二条　禁止吸烟场所（区域）的经营者、管理者应当履行下列责任：
（一）建立控制吸烟的管理制度，开展控制吸烟工作的宣传教育；
（二）设置明显的禁止吸烟标识，并公示监督投诉电话；
（三）不在禁止吸烟场所（区域）放置烟具；
（四）对吸烟人员予以劝阻和制止。
鼓励经营者、管理者依法采用烟雾报警、浓度监测、视频图像采集等技术手段，加强对控制吸烟工作的管理。
分项义务 · 「禁止吸烟场所（区域）的经营者、管理者应当履行下列责任：」
-/
def check_5201e509f8de_12 := review .obligation 4
theorem rule_5201e509f8de_12 (xs : List Item) :
    check_5201e509f8de_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_5201e509f8de_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_5201e509f8de_12 (List.replicate 4 .yes) = .clear := by decide
example : check_5201e509f8de_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_5201e509f8de_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《大连市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932ad3246c5350
原文
第二条　本市行政区域内的文明行为促进工作，适用本条例。
地域和事项 · 「本市行政区域内的文明行为促进工作，适用本条例。」
-/
def domain_32261f92ae51_2 : Domain := ⟨"辽宁省", "大连市", "的文明行为促进工作", false⟩
def check_32261f92ae51_2 := route domain_32261f92ae51_2
theorem rule_32261f92ae51_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_32261f92ae51_2 p c fact other = .included ↔ territory domain_32261f92ae51_2 p c ∧
    fact domain_32261f92ae51_2.subject = .yes ∧ (domain_32261f92ae51_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_32261f92ae51_2 p c fact other
example : check_32261f92ae51_2 "辽宁省" "大连市" (fun _ => .yes) .no = .included := by decide
example : check_32261f92ae51_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_32261f92ae51_2 "辽宁省" "大连市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《大连市残疾人保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280173e142ec
原文
第二条　本市行政区域内的残疾人保障，适用本规定。
地域和事项 · 「本市行政区域内的残疾人保障，适用本规定。」
-/
def domain_074fdcd7c4ad_2 : Domain := ⟨"辽宁省", "大连市", "的残疾人保障", false⟩
def check_074fdcd7c4ad_2 := route domain_074fdcd7c4ad_2
theorem rule_074fdcd7c4ad_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_074fdcd7c4ad_2 p c fact other = .included ↔ territory domain_074fdcd7c4ad_2 p c ∧
    fact domain_074fdcd7c4ad_2.subject = .yes ∧ (domain_074fdcd7c4ad_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_074fdcd7c4ad_2 p c fact other
example : check_074fdcd7c4ad_2 "辽宁省" "大连市" (fun _ => .yes) .no = .included := by decide
example : check_074fdcd7c4ad_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_074fdcd7c4ad_2 "辽宁省" "大连市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《大连市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727e6108730049
原文
第二条　本市行政区域内的殡葬活动及其管理，适用本条例。
地域和事项 · 「本市行政区域内的殡葬活动及其管理，适用本条例。」
-/
def domain_e2dbbb55ca39_2 : Domain := ⟨"辽宁省", "大连市", "的殡葬活动及其管理", false⟩
def check_e2dbbb55ca39_2 := route domain_e2dbbb55ca39_2
theorem rule_e2dbbb55ca39_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e2dbbb55ca39_2 p c fact other = .included ↔ territory domain_e2dbbb55ca39_2 p c ∧
    fact domain_e2dbbb55ca39_2.subject = .yes ∧ (domain_e2dbbb55ca39_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e2dbbb55ca39_2 p c fact other
example : check_e2dbbb55ca39_2 "辽宁省" "大连市" (fun _ => .yes) .no = .included := by decide
example : check_e2dbbb55ca39_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e2dbbb55ca39_2 "辽宁省" "大连市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《大连市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c30bf38c73115
原文
第二条　在本市行政区域内从事水土保持活动，适用本条例。
地域和事项 · 「在本市行政区域内从事水土保持活动，适用本条例。」
-/
def domain_fe93f5db987d_2 : Domain := ⟨"辽宁省", "大连市", "从事水土保持活动", false⟩
def check_fe93f5db987d_2 := route domain_fe93f5db987d_2
theorem rule_fe93f5db987d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fe93f5db987d_2 p c fact other = .included ↔ territory domain_fe93f5db987d_2 p c ∧
    fact domain_fe93f5db987d_2.subject = .yes ∧ (domain_fe93f5db987d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fe93f5db987d_2 p c fact other
example : check_fe93f5db987d_2 "辽宁省" "大连市" (fun _ => .yes) .no = .included := by decide
example : check_fe93f5db987d_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fe93f5db987d_2 "辽宁省" "大连市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《大连市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f09e30b24084
原文
第二条　本市行政区域内开发、利用、节约、保护、管理水资源，适用本条例。
地域和事项 · 「本市行政区域内开发、利用、节约、保护、管理水资源，适用本条例。」
-/
def domain_0e48293ea89e_2 : Domain := ⟨"辽宁省", "大连市", "开发、利用、节约、保护、管理水资源", false⟩
def check_0e48293ea89e_2 := route domain_0e48293ea89e_2
theorem rule_0e48293ea89e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0e48293ea89e_2 p c fact other = .included ↔ territory domain_0e48293ea89e_2 p c ∧
    fact domain_0e48293ea89e_2.subject = .yes ∧ (domain_0e48293ea89e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0e48293ea89e_2 p c fact other
example : check_0e48293ea89e_2 "辽宁省" "大连市" (fun _ => .yes) .no = .included := by decide
example : check_0e48293ea89e_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0e48293ea89e_2 "辽宁省" "大连市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《大连市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280210c443a1
原文
第十七条　公民申请代理、刑事辩护的法律援助，应当提交下列材料：
（一）身份证或者其他有效的身份证明，代理申请人还应当提交有代理权的证明；
（二）经济状况证明表，并由申请人户籍所在地或者经常居住地的街道办事处或者乡、镇人民政府加盖公章；
（三）与所申请法律援助事项相关的材料。
分项义务 · 「公民申请代理、刑事辩护的法律援助，应当提交下列材料：」
-/
def check_ba7f9f4980ba_17 := review .obligation 3
theorem rule_ba7f9f4980ba_17 (xs : List Item) :
    check_ba7f9f4980ba_17 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_ba7f9f4980ba_17 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_ba7f9f4980ba_17 (List.replicate 3 .yes) = .clear := by decide
example : check_ba7f9f4980ba_17 (List.replicate 3 .unknown) = .pending := by decide
example : check_ba7f9f4980ba_17 (List.replicate 2 .no) = .wrongCount := by decide

/- 《大连市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280210c443a1
原文
第二十五条　有下列情形之一的，法律援助人员应当向法律援助机构报告，法律援助机构经审查核实，应当决定终止法律援助：
（一）受援人以欺骗、隐瞒等不正当方式获得法律援助的；
（二）受援人经济状况发生变化，不再符合法律援助条件的；
（三）案件终止审理或者已被撤销的；
（四）受援人又自行委托律师或者其他代理人的；
（五）受援人要求终止法律援助的；
（六）受援人利用法律援助从事违法活动的；
（七）受援人故意隐瞒与案件有关的重要事实或者提供虚假证据的；
（八）法律、法规规定应当终止的其他情形。
法律援助机构决定终止援助，应当制作终止法律援助决定书并发送受援人，同时在三个工作日内函告法律援助人员所属单位以及诉讼程序中相关的公安机关、人民检察院、人民法院。
未经法律援助机构审查核实，法律援助人员不得终止援助。
列举情形之一 · 「有下列情形之一的，法律援助人员应当向法律援助机构报告，法律援助机构经审查核实，应当决定终止法律援助：」
-/
def check_ba7f9f4980ba_25 := review .alternative 8
theorem rule_ba7f9f4980ba_25 (xs : List Item) :
    check_ba7f9f4980ba_25 xs = .matched ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 8 xs
example : check_ba7f9f4980ba_25 (.yes :: List.replicate 7 .unknown) = .matched := by decide
example : check_ba7f9f4980ba_25 (List.replicate 8 .no) = .clear := by decide
example : check_ba7f9f4980ba_25 (List.replicate 8 .unknown) = .pending := by decide
example : check_ba7f9f4980ba_25 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《大连市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280210c443a1
原文
第二十九条　法律援助机构及其工作人员有下列情形之一的，对直接负责的主管人员以及其他直接责任人员依法给予处分：
（一）为不符合法律援助条件的人员提供法律援助，或者拒绝为符合法律援助条件的人员提供法律援助的；
（二）办理法律援助案件收取财物的；
（三）从事有偿法律服务的；
（四）侵占、私分、挪用法律援助经费的。
办理法律援助案件收取的财物，由司法行政部门责令退还；从事有偿法律服务的违法所得，由司法行政部门予以没收；侵占、私分、挪用法律援助经费的，由司法行政部门责令追回。
列举情形之一 · 「法律援助机构及其工作人员有下列情形之一的，对直接负责的主管人员以及其他直接责任人员依法给予处分：」
-/
def check_ba7f9f4980ba_29 := review .alternative 4
theorem rule_ba7f9f4980ba_29 (xs : List Item) :
    check_ba7f9f4980ba_29 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_ba7f9f4980ba_29 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_ba7f9f4980ba_29 (List.replicate 4 .no) = .clear := by decide
example : check_ba7f9f4980ba_29 (List.replicate 4 .unknown) = .pending := by decide
example : check_ba7f9f4980ba_29 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《大连市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdcc173ede
原文
第二十四条　海域使用权在使用年限内可以依法转让、出租、抵押、作价入股和继承。
转让海域使用权应当具备下列条件：
（一）开发利用海域满一年；
（二）不改变海域用途；
（三）已缴清海域使用金；
（四）除海域使用金以外，实际投资已达计划投资总额百分之二十以上；
（五）原海域使用权人无违法用海行为，或者违法用海行为已依法处理。
海域使用权出租的，承租人应当按照海域使用权证书确定的面积、年限和用途使用海域。海域使用权取得时免缴或者减缴海域使用金的，补缴海域使用金后方可出租。
出租、抵押、作价入股海域使用权的，应当向审批海域使用权的人民政府所属海洋行政主管部门备案。继承、转让海域使用权或者实现抵押权的，应当到审批海域使用权的人民政府海洋行政主管部门办理变更登记。
分项义务 · 「转让海域使用权应当具备下列条件：」
-/
def check_b0d9c219fc9c_24 := review .obligation 5
theorem rule_b0d9c219fc9c_24 (xs : List Item) :
    check_b0d9c219fc9c_24 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_b0d9c219fc9c_24 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_b0d9c219fc9c_24 (List.replicate 5 .yes) = .clear := by decide
example : check_b0d9c219fc9c_24 (List.replicate 5 .unknown) = .pending := by decide
example : check_b0d9c219fc9c_24 (List.replicate 4 .no) = .wrongCount := by decide

/- 《大连市海域使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdcc173ede
原文
第二十七条　海域使用权人使用海域应当履行下列义务：
（一）依法保护和合理利用海域；
（二）不得擅自炸礁、造礁及从事其他破坏海洋生态环境的行为；
（三）不得擅自扩大用海范围；
（四）所使用海域的自然资源和自然条件发生重大变化的，及时报告海洋行政主管部门和环境保护主管部门；
（五）海域使用权终止后，应当在规定期限内拆除可能造成海洋环境污染或者影响其他用海项目的用海设施和构筑物；
（六）对不妨害其依法使用海域的非排他性用海活动，不得阻挠；
（七）接受海洋行政主管部门及其所属的中国海监机构依法进行的监督检查；
（八）法律、法规规定的其他义务。
分项义务 · 「海域使用权人使用海域应当履行下列义务：」
-/
def check_b0d9c219fc9c_27 := review .obligation 8
theorem rule_b0d9c219fc9c_27 (xs : List Item) :
    check_b0d9c219fc9c_27 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_b0d9c219fc9c_27 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_b0d9c219fc9c_27 (List.replicate 8 .yes) = .clear := by decide
example : check_b0d9c219fc9c_27 (List.replicate 8 .unknown) = .pending := by decide
example : check_b0d9c219fc9c_27 (List.replicate 7 .no) = .wrongCount := by decide

/- 《大连市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e93fe66340d
原文
第二条　本市行政区域内的防火、灭火和相关应急救援工作，适用本条例。
地域和事项 · 「本市行政区域内的防火、灭火和相关应急救援工作，适用本条例。」
-/
def domain_f8dcfaf8042b_2 : Domain := ⟨"辽宁省", "大连市", "的防火、灭火和相关应急救援工作", false⟩
def check_f8dcfaf8042b_2 := route domain_f8dcfaf8042b_2
theorem rule_f8dcfaf8042b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f8dcfaf8042b_2 p c fact other = .included ↔ territory domain_f8dcfaf8042b_2 p c ∧
    fact domain_f8dcfaf8042b_2.subject = .yes ∧ (domain_f8dcfaf8042b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f8dcfaf8042b_2 p c fact other
example : check_f8dcfaf8042b_2 "辽宁省" "大连市" (fun _ => .yes) .no = .included := by decide
example : check_f8dcfaf8042b_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f8dcfaf8042b_2 "辽宁省" "大连市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《大连市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932acef5ad0be4
原文
第二十六条　推行环境污染防治协议制度。
有下列情形之一的，生态环境主管部门可以与相关企业事业单位和其他生产经营者签订污染防治协议，明确污染物排放要求以及相应的权利和义务：
（一）根据本市环境治理要求，对排放污染物的企业事业单位和其他生产经营者提出严于法律、法规、国家和地方有关标准，以及排污许可证规定的排放要求的；
（二）排放污染物的企业事业单位和其他生产经营者根据自身技术改进可能和污染防治水平，主动提出削减排放要求的。
排放污染物的企业事业单位和其他生产经营者与生态环境主管部门签订污染防治协议，并实现约定的污染物减排目标的，生态环境主管部门应当给予奖励和支持。
列举情形之一 · 「有下列情形之一的，生态环境主管部门可以与相关企业事业单位和其他生产经营者签订污染防治协议，明确污染物排放要求以及相应的权利和义务：」
-/
def check_320925f3caed_26 := review .alternative 2
theorem rule_320925f3caed_26 (xs : List Item) :
    check_320925f3caed_26 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_320925f3caed_26 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_320925f3caed_26 (List.replicate 2 .no) = .clear := by decide
example : check_320925f3caed_26 (List.replicate 2 .unknown) = .pending := by decide
example : check_320925f3caed_26 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《大连市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175974dd34d6784
原文
第二条　本市行政区域内生活垃圾的源头减量、分类投放、分类收集、分类运输、分类处置、资源化利用及其监督管理等活动，适用本条例。
本条例所称生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律、行政法规规定视为生活垃圾的固体废物。
工业固体废物、建筑垃圾、农业固体废物、危险废物等固体废物以及废弃电器电子产品、动物尸体的管理，按照相关法律、法规和规定执行。
地域和事项 · 「本市行政区域内生活垃圾的源头减量、分类投放、分类收集、分类运输、分类处置、资源化利用及其监督管理等活动，适用本条例。」
-/
def domain_4f9a76a581cd_2 : Domain := ⟨"辽宁省", "大连市", "生活垃圾的源头减量、分类投放、分类收集、分类运输、分类处置、资源化利用及其监督管理等活动", false⟩
def check_4f9a76a581cd_2 := route domain_4f9a76a581cd_2
theorem rule_4f9a76a581cd_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4f9a76a581cd_2 p c fact other = .included ↔ territory domain_4f9a76a581cd_2 p c ∧
    fact domain_4f9a76a581cd_2.subject = .yes ∧ (domain_4f9a76a581cd_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4f9a76a581cd_2 p c fact other
example : check_4f9a76a581cd_2 "辽宁省" "大连市" (fun _ => .yes) .no = .included := by decide
example : check_4f9a76a581cd_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4f9a76a581cd_2 "辽宁省" "大连市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《大连市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175974dd34d6784
原文
第四十六条　生活垃圾处置服务单位应当遵守下列规定：
（一）按照技术标准对已分类的生活垃圾进行分类处置；
（二）处置过程中产生的污水、废气、废渣、粉尘、噪声等按照相关规定进行防治污染处理；
（三）建立生活垃圾分类处置管理台账，计量每日处置的生活垃圾，按照要求将统计数据和报表报送所在地生活垃圾分类管理主管部门；
（四）有关生活垃圾分类处置的其他规定。
分项义务 · 「生活垃圾处置服务单位应当遵守下列规定：」
-/
def check_4f9a76a581cd_46 := review .obligation 4
theorem rule_4f9a76a581cd_46 (xs : List Item) :
    check_4f9a76a581cd_46 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_4f9a76a581cd_46 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_4f9a76a581cd_46 (List.replicate 4 .yes) = .clear := by decide
example : check_4f9a76a581cd_46 (List.replicate 4 .unknown) = .pending := by decide
example : check_4f9a76a581cd_46 (List.replicate 3 .no) = .wrongCount := by decide

/- 《大连市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019abded5b0d5e93
原文
第二条　本市行政区域内的知识产权保护、促进以及相关活动，适用本条例。
本条例所称知识产权，是指权利人依法就作品、发明、实用新型、外观设计、商标、地理标志、商业秘密、集成电路布图设计、植物新品种以及法律规定的其他客体享有的专有权利。
地域和事项 · 「本市行政区域内的知识产权保护、促进以及相关活动，适用本条例。」
-/
def domain_7c7a67370032_2 : Domain := ⟨"辽宁省", "大连市", "的知识产权保护、促进以及相关活动", false⟩
def check_7c7a67370032_2 := route domain_7c7a67370032_2
theorem rule_7c7a67370032_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7c7a67370032_2 p c fact other = .included ↔ territory domain_7c7a67370032_2 p c ∧
    fact domain_7c7a67370032_2.subject = .yes ∧ (domain_7c7a67370032_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7c7a67370032_2 p c fact other
example : check_7c7a67370032_2 "辽宁省" "大连市" (fun _ => .yes) .no = .included := by decide
example : check_7c7a67370032_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7c7a67370032_2 "辽宁省" "大连市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《大连市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad40ab30bf8
原文
第二条　本市行政区域内社会信用信息管理、守信激励与失信惩戒、社会信用主体权益保障、信用服务行业规范发展以及社会信用环境建设等活动，适用本条例。
地域和事项 · 「本市行政区域内社会信用信息管理、守信激励与失信惩戒、社会信用主体权益保障、信用服务行业规范发展以及社会信用环境建设等活动，适用本条例。」
-/
def domain_d15e3820234d_2 : Domain := ⟨"辽宁省", "大连市", "社会信用信息管理、守信激励与失信惩戒、社会信用主体权益保障、信用服务行业规范发展以及社会信用环境建设等活动", false⟩
def check_d15e3820234d_2 := route domain_d15e3820234d_2
theorem rule_d15e3820234d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d15e3820234d_2 p c fact other = .included ↔ territory domain_d15e3820234d_2 p c ∧
    fact domain_d15e3820234d_2.subject = .yes ∧ (domain_d15e3820234d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d15e3820234d_2 p c fact other
example : check_d15e3820234d_2 "辽宁省" "大连市" (fun _ => .yes) .no = .included := by decide
example : check_d15e3820234d_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d15e3820234d_2 "辽宁省" "大连市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《大连市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101932ad40ab30bf8
原文
第二十五条　社会信用主管部门、公共信用信息工作机构、公共信用信息提供主体及其工作人员不得实施下列行为：
（一）越权查询公共信用信息；
（二）篡改、虚构、违规删除公共信用信息；
（三）违反规定泄露、披露、使用公共信用信息；
（四）违反规定获取或者出售公共信用信息；
（五）法律、法规禁止的其他行为。
分项禁止 · 「社会信用主管部门、公共信用信息工作机构、公共信用信息提供主体及其工作人员不得实施下列行为：」
-/
def check_d15e3820234d_25 := review .prohibition 5
theorem rule_d15e3820234d_25 (xs : List Item) :
    check_d15e3820234d_25 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_d15e3820234d_25 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_d15e3820234d_25 (List.replicate 5 .no) = .clear := by decide
example : check_d15e3820234d_25 (List.replicate 5 .unknown) = .pending := by decide
example : check_d15e3820234d_25 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《大连市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b2527318f1ac0
原文
第二条　本条例适用于本市行政区域内轨道交通的规划、建设、运营、安全及其相关管理活动。
地域和事项 · 「本条例适用于本市行政区域内轨道交通的规划、建设、运营、安全及其相关管理活动。」
-/
def domain_146540e08c10_2 : Domain := ⟨"辽宁省", "大连市", "轨道交通的规划、建设、运营、安全及其相关管理活动", false⟩
def check_146540e08c10_2 := route domain_146540e08c10_2
theorem rule_146540e08c10_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_146540e08c10_2 p c fact other = .included ↔ territory domain_146540e08c10_2 p c ∧
    fact domain_146540e08c10_2.subject = .yes ∧ (domain_146540e08c10_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_146540e08c10_2 p c fact other
example : check_146540e08c10_2 "辽宁省" "大连市" (fun _ => .yes) .no = .included := by decide
example : check_146540e08c10_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_146540e08c10_2 "辽宁省" "大连市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《大连市邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feda38400b
原文
第二条　本市行政区域内邮政业的规划、建设、服务和监督管理，适用本条例。
地域和事项 · 「本市行政区域内邮政业的规划、建设、服务和监督管理，适用本条例。」
-/
def domain_282d85aeb833_2 : Domain := ⟨"辽宁省", "大连市", "邮政业的规划、建设、服务和监督管理", false⟩
def check_282d85aeb833_2 := route domain_282d85aeb833_2
theorem rule_282d85aeb833_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_282d85aeb833_2 p c fact other = .included ↔ territory domain_282d85aeb833_2 p c ∧
    fact domain_282d85aeb833_2.subject = .yes ∧ (domain_282d85aeb833_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_282d85aeb833_2 p c fact other
example : check_282d85aeb833_2 "辽宁省" "大连市" (fun _ => .yes) .no = .included := by decide
example : check_282d85aeb833_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_282d85aeb833_2 "辽宁省" "大连市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《大连市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f6a1e60dd
原文
第二条　在本市行政区域内从事防震减灾活动，适用本条例。
地域和事项 · 「在本市行政区域内从事防震减灾活动，适用本条例。」
-/
def domain_ed5be2a05b62_2 : Domain := ⟨"辽宁省", "大连市", "从事防震减灾活动", false⟩
def check_ed5be2a05b62_2 := route domain_ed5be2a05b62_2
theorem rule_ed5be2a05b62_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ed5be2a05b62_2 p c fact other = .included ↔ territory domain_ed5be2a05b62_2 p c ∧
    fact domain_ed5be2a05b62_2.subject = .yes ∧ (domain_ed5be2a05b62_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ed5be2a05b62_2 p c fact other
example : check_ed5be2a05b62_2 "辽宁省" "大连市" (fun _ => .yes) .no = .included := by decide
example : check_ed5be2a05b62_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ed5be2a05b62_2 "辽宁省" "大连市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《大连市防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f6a1e60dd
原文
第十四条　新建、扩建、改建建设工程的抗震设防要求，应当遵守下列规定：
（一）重大建设工程、可能发生严重次生灾害的建设工程，应当按照国务院有关规定进行地震安全性评价，并按照审定的地震安全性评价报告确定抗震设防要求；
（二）一般建设工程按照地震动参数区划图或者地震小区划结果确定抗震设防要求；
（三）学校、医院等人员密集场所的建设工程，应当按照高于当地房屋建筑的抗震设防要求进行设计和施工。
分项义务 · 「新建、扩建、改建建设工程的抗震设防要求，应当遵守下列规定：」
-/
def check_ed5be2a05b62_14 := review .obligation 3
theorem rule_ed5be2a05b62_14 (xs : List Item) :
    check_ed5be2a05b62_14 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_ed5be2a05b62_14 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_ed5be2a05b62_14 (List.replicate 3 .yes) = .clear := by decide
example : check_ed5be2a05b62_14 (List.replicate 3 .unknown) = .pending := by decide
example : check_ed5be2a05b62_14 (List.replicate 2 .no) = .wrongCount := by decide

/- 《大连港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8a2483942
原文
第三十二条　有下列情形之一的，危险货物作业企业应当立即停止作业，并向港口主管部门报告：
（一）发现未申报或者申报不实的危险货物；
（二）在普通货物中发现危险货物；
（三）在已申报的危险货物中发现性质相抵触的危险货物。
港口主管部门接到报告后应当及时提出处理意见，通知危险货物作业企业。
列举情形之一 · 「有下列情形之一的，危险货物作业企业应当立即停止作业，并向港口主管部门报告：」
-/
def check_073d63c669fb_32 := review .alternative 3
theorem rule_073d63c669fb_32 (xs : List Item) :
    check_073d63c669fb_32 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_073d63c669fb_32 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_073d63c669fb_32 (List.replicate 3 .no) = .clear := by decide
example : check_073d63c669fb_32 (List.replicate 3 .unknown) = .pending := by decide
example : check_073d63c669fb_32 (List.replicate 2 .yes) = .wrongCount := by decide

end LocalLaw.Supplement

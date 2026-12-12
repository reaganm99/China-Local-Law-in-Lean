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

/- 《保山市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dc15fcb435a5a
原文
第五条　县（市、区）人民政府应当对乡村清洁工作实施动态管理和监督，履行下列职责：
（一）制定推进乡村清洁的政策措施和乡村清洁基础设施建设规划；
（二）建设垃圾处置和污水处理等乡村清洁基础设施并保障其正常运行，配备卫生保洁专用设施设备；
（三）综合整治农村水系，治理农村污水；
（四）支持社会投资主体参与乡村清洁基础设施建设、运营管理和资源化利用；
（五）通过政府购买服务聘请乡村清洁服务商等方式，为乡村清洁提供专业化、标准化服务；
（六）创新乡村清洁管理机制，推广使用垃圾、污水处理新技术；
（七）其他有关乡村清洁的事项。
分项义务 · 「县（市、区）人民政府应当对乡村清洁工作实施动态管理和监督，履行下列职责：」
-/
def check_84cd01a5f514_5 := review .obligation 7
theorem rule_84cd01a5f514_5 (xs : List Item) :
    check_84cd01a5f514_5 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_84cd01a5f514_5 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_84cd01a5f514_5 (List.replicate 7 .yes) = .clear := by decide
example : check_84cd01a5f514_5 (List.replicate 7 .unknown) = .pending := by decide
example : check_84cd01a5f514_5 (List.replicate 6 .no) = .wrongCount := by decide

/- 《保山市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dc15fcb435a5a
原文
第六条　乡（镇）人民政府、街道办事处负责组织实施本行政区域内的乡村清洁工作，履行下列职责：
（一）制定和组织实施乡村清洁工作计划；
（二）组织或者协助实施乡村清洁基础设施建设；
（三）确定保洁方式和服务标准；
（四）组织开展垃圾的清扫、分类收集、转运和处理；
（五）治理农村污水；
（六）组织开展乡村卫生整治和清洁公益活动，维护公共场所清洁；
（七）组织清理乡村河流、池塘、沟渠、道路等的垃圾、淤泥、污水；
（八）督促、指导村（居）民委员会和有关单位履行乡村清洁工作职责；
（九）对乡村清洁投入的资金、收取的费用和支出情况进行监督；
（十）建立、落实乡村清洁监督和举报等制度；
（十一）其他有关乡村清洁的事项。
分项义务 · 「乡（镇）人民政府、街道办事处负责组织实施本行政区域内的乡村清洁工作，履行下列职责：」
-/
def check_84cd01a5f514_6 := review .obligation 11
theorem rule_84cd01a5f514_6 (xs : List Item) :
    check_84cd01a5f514_6 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_84cd01a5f514_6 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_84cd01a5f514_6 (List.replicate 11 .yes) = .clear := by decide
example : check_84cd01a5f514_6 (List.replicate 11 .unknown) = .pending := by decide
example : check_84cd01a5f514_6 (List.replicate 10 .no) = .wrongCount := by decide

/- 《保山市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dc15fcb435a5a
原文
第二十一条　在乡村范围内活动的单位和个人应当自觉维护乡村清洁，不得从事下列行为：
（一）随意倾倒、抛撒、堆放或者焚烧生活垃圾；
（二）擅自倾倒、抛撒或者堆放建筑垃圾；
（三）随意丢弃农用薄膜、肥料和农药等农业投入品的包装废弃物；
（四）向水体排放、倾倒工业废渣、城镇垃圾或者其他废弃物；
（五）在农村公路及其用地范围内打场晒粮、倾倒垃圾、堆放或者焚烧物品；
（六）法律法规规定的其他禁止性行为。
分项禁止 · 「在乡村范围内活动的单位和个人应当自觉维护乡村清洁，不得从事下列行为：」
-/
def check_84cd01a5f514_21 := review .prohibition 6
theorem rule_84cd01a5f514_21 (xs : List Item) :
    check_84cd01a5f514_21 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_84cd01a5f514_21 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_84cd01a5f514_21 (List.replicate 6 .no) = .clear := by decide
example : check_84cd01a5f514_21 (List.replicate 6 .unknown) = .pending := by decide
example : check_84cd01a5f514_21 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《保山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06f879892f70
原文
第二条　本市行政区域内的养老服务及其扶持保障、监督管理等活动，适用本条例。
本条例所称养老服务，是指在家庭成员承担赡养、扶养义务的基础上，由政府和社会为老年人提供的生活照料、医疗保健、康复护理、文体娱乐、精神慰藉、紧急救援、安宁疗护等服务。
地域和事项 · 「本市行政区域内的养老服务及其扶持保障、监督管理等活动，适用本条例。」
-/
def domain_a71f237d9f2d_2 : Domain := ⟨"云南省", "保山市", "的养老服务及其扶持保障、监督管理等活动", false⟩
def check_a71f237d9f2d_2 := route domain_a71f237d9f2d_2
theorem rule_a71f237d9f2d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a71f237d9f2d_2 p c fact other = .included ↔ territory domain_a71f237d9f2d_2 p c ∧
    fact domain_a71f237d9f2d_2.subject = .yes ∧ (domain_a71f237d9f2d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a71f237d9f2d_2 p c fact other
example : check_a71f237d9f2d_2 "云南省" "保山市" (fun _ => .yes) .no = .included := by decide
example : check_a71f237d9f2d_2 "云南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a71f237d9f2d_2 "云南省" "保山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《保山市和顺古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808181799df4000179ad2f0f801497
原文
第六条　腾冲市人民政府负责和顺古镇保护和管理的机构履行下列职责：
（一）宣传、贯彻有关法律、法规；
（二）组织实施保护规划、保护详细规划和具体管理措施；
（三）维护基础设施、公共设施和文物古迹；
（四）负责安全和卫生管理，维护社会秩序；
（五）依法行使与和顺古镇保护管理有关的部分行政处罚权；
（六）其他有关保护和管理工作。
分项义务 · 「腾冲市人民政府负责和顺古镇保护和管理的机构履行下列职责：」
-/
def check_28c0b26859f3_6 := review .obligation 6
theorem rule_28c0b26859f3_6 (xs : List Item) :
    check_28c0b26859f3_6 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_28c0b26859f3_6 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_28c0b26859f3_6 (List.replicate 6 .yes) = .clear := by decide
example : check_28c0b26859f3_6 (List.replicate 6 .unknown) = .pending := by decide
example : check_28c0b26859f3_6 (List.replicate 5 .no) = .wrongCount := by decide

/- 《保山市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cf518367a1f8e
原文
第十二条　责任人应当履行下列职责：
（一）保持责任区内环境卫生整洁，按照要求规范垃圾收集和投放，无暴露垃圾、粪便、污水、渣土和引发病媒生物孳生的其他污染源；
（二）保持环境卫生设施完好、整洁；
（三）法律、法规规定的其他城市环境卫生工作。
分项义务 · 「责任人应当履行下列职责：」
-/
def check_d7c4982696b7_12 := review .obligation 3
theorem rule_d7c4982696b7_12 (xs : List Item) :
    check_d7c4982696b7_12 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_d7c4982696b7_12 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_d7c4982696b7_12 (List.replicate 3 .yes) = .clear := by decide
example : check_d7c4982696b7_12 (List.replicate 3 .unknown) = .pending := by decide
example : check_d7c4982696b7_12 (List.replicate 2 .no) = .wrongCount := by decide

/- 《保山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a85c9ae65f0
原文
第二条　本市行政区域内的文明行为促进工作，适用本条例。
本条例所称文明行为，是指遵守宪法和法律、法规规定，恪守社会主义道德，遵循公序良俗，引领社会风尚，推动社会文明进步的行为。
地域和事项 · 「本市行政区域内的文明行为促进工作，适用本条例。」
-/
def domain_124ce75c09d8_2 : Domain := ⟨"云南省", "保山市", "的文明行为促进工作", false⟩
def check_124ce75c09d8_2 := route domain_124ce75c09d8_2
theorem rule_124ce75c09d8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_124ce75c09d8_2 p c fact other = .included ↔ territory domain_124ce75c09d8_2 p c ∧
    fact domain_124ce75c09d8_2.subject = .yes ∧ (domain_124ce75c09d8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_124ce75c09d8_2 p c fact other
example : check_124ce75c09d8_2 "云南省" "保山市" (fun _ => .yes) .no = .included := by decide
example : check_124ce75c09d8_2 "云南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_124ce75c09d8_2 "云南省" "保山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《保山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf26dd1ac7bf5
原文
第二条　本条例适用于本市行政区域内集中式饮用水水源地的保护和管理。
本条例所称的集中式饮用水水源地，是指进入输水管网送到用户和供水人口一般大于1000人的在用、备用和规划水源地，包括地表水饮用水水源地和地下水饮用水水源地。
地域和事项 · 「本条例适用于本市行政区域内集中式饮用水水源地的保护和管理。」
-/
def domain_98ccfe2faed2_2 : Domain := ⟨"云南省", "保山市", "集中式饮用水水源地的保护和管理", false⟩
def check_98ccfe2faed2_2 := route domain_98ccfe2faed2_2
theorem rule_98ccfe2faed2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_98ccfe2faed2_2 p c fact other = .included ↔ territory domain_98ccfe2faed2_2 p c ∧
    fact domain_98ccfe2faed2_2.subject = .yes ∧ (domain_98ccfe2faed2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_98ccfe2faed2_2 p c fact other
example : check_98ccfe2faed2_2 "云南省" "保山市" (fun _ => .yes) .no = .included := by decide
example : check_98ccfe2faed2_2 "云南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_98ccfe2faed2_2 "云南省" "保山市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《保山市龙陵松山战役战场遗址保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016684ab6c2b05b3
原文
第七条　龙陵县人民政府文物行政主管部门负责松山战役战场遗址保护和管理工作，履行下列职责：
（一）制定松山战役战场遗址保护管理措施；
（二）组织实施保护规划和保护管理措施；
（三）开展日常管护、巡查活动；
（四）受理举报，依法查处破坏、损毁遗址的违法行为；
（五）做好经批准的考古调查、勘探、发掘、修缮、迁移、重建工作；
（六）树立标志说明碑、保护范围和建设控制地带的界桩并建立档案；
（七）组织开展松山战役历史、文化研究；
（八）完成上级文物行政主管部门和县人民政府安排的其他工作。
龙陵县人民政府相关职能部门应当在各自职责范围内做好保护工作。
分项义务 · 「龙陵县人民政府文物行政主管部门负责松山战役战场遗址保护和管理工作，履行下列职责：」
-/
def check_43f55ebdc6cc_7 := review .obligation 8
theorem rule_43f55ebdc6cc_7 (xs : List Item) :
    check_43f55ebdc6cc_7 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_43f55ebdc6cc_7 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_43f55ebdc6cc_7 (List.replicate 8 .yes) = .clear := by decide
example : check_43f55ebdc6cc_7 (List.replicate 8 .unknown) = .pending := by decide
example : check_43f55ebdc6cc_7 (List.replicate 7 .no) = .wrongCount := by decide

end LocalLaw.Supplement

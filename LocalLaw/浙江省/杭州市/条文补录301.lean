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

/- 《杭州市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecdeb22c9a
原文
第二条　本市行政区域内的专利管理及其相关活动，适用本条例。
地域和事项 · 「本市行政区域内的专利管理及其相关活动，适用本条例。」
-/
def domain_515045575a24_2 : Domain := ⟨"浙江省", "杭州市", "的专利管理及其相关活动", false⟩
def check_515045575a24_2 := route domain_515045575a24_2
theorem rule_515045575a24_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_515045575a24_2 p c fact other = .included ↔ territory domain_515045575a24_2 p c ∧
    fact domain_515045575a24_2.subject = .yes ∧ (domain_515045575a24_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_515045575a24_2 p c fact other
example : check_515045575a24_2 "浙江省" "杭州市" (fun _ => .yes) .no = .included := by decide
example : check_515045575a24_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_515045575a24_2 "浙江省" "杭州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《杭州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900b22afd284a
原文
第六条　乡镇人民政府负责组织实施本辖区的乡村建设工作，落实乡村建设管理工作人员，并履行下列职责：
（一）编制村庄规划并组织实施；
（二）按照职责分工负责乡村公共基础设施的建设和日常管理，依法对负有公共基础设施维护管理责任的单位进行指导、监督；
（三）负责农村住房建设质量安全的日常监督检查；
（四）开展乡村建设法律、法规及政策宣传；
（五）法律、法规和上级人民政府规定的其他事项。
分项义务 · 「乡镇人民政府负责组织实施本辖区的乡村建设工作，落实乡村建设管理工作人员，并履行下列职责：」
-/
def check_b5495c42a799_6 := review .obligation 5
theorem rule_b5495c42a799_6 (xs : List Item) :
    check_b5495c42a799_6 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_b5495c42a799_6 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_b5495c42a799_6 (List.replicate 5 .yes) = .clear := by decide
example : check_b5495c42a799_6 (List.replicate 5 .unknown) = .pending := by decide
example : check_b5495c42a799_6 (List.replicate 4 .no) = .wrongCount := by decide

/- 《杭州市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ece3cd2c9e
原文
第四条　人民调解工作应当遵循下列原则：
（一）依据法律、法规、规章、政策进行调解，法律、法规、规章和政策没有明确规定的，依据社会公德进行调解；
（二）在双方当事人自愿平等的基础上进行调解；
（三）尊重当事人的诉讼权利，不得因未经调解或调解不成而阻止当事人向人民法院起诉。
分项义务 · 「人民调解工作应当遵循下列原则：」
-/
def check_dffff1f9936f_4 := review .obligation 3
theorem rule_dffff1f9936f_4 (xs : List Item) :
    check_dffff1f9936f_4 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_dffff1f9936f_4 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_dffff1f9936f_4 (List.replicate 3 .yes) = .clear := by decide
example : check_dffff1f9936f_4 (List.replicate 3 .unknown) = .pending := by decide
example : check_dffff1f9936f_4 (List.replicate 2 .no) = .wrongCount := by decide

/- 《杭州市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ece3cd2c9e
原文
第四十四条　人民调解协议书的内容由纠纷当事人约定，一般应当载明下列事项：
（一）纠纷当事人的基本情况，有委托代理人的，应当写明委托代理人的基本情况以及代理权限；
（二）纠纷简要事实、争议事项；
（三）纠纷当事人的民事权利义务；
（四）履行协议的方式、地点、期限。
人民调解协议书应当由参加调解的纠纷当事人、委托代理人、调解人员签名或者盖章，并加盖人民调解委员会印章。
人民调解协议书由纠纷当事人各执一份，人民调解委员会留存一份。有委托代理人的，人民调解协议书也应送达委托代理人。
分项义务 · 「人民调解协议书的内容由纠纷当事人约定，一般应当载明下列事项：」
-/
def check_dffff1f9936f_44 := review .obligation 4
theorem rule_dffff1f9936f_44 (xs : List Item) :
    check_dffff1f9936f_44 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_dffff1f9936f_44 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_dffff1f9936f_44 (List.replicate 4 .yes) = .clear := by decide
example : check_dffff1f9936f_44 (List.replicate 4 .unknown) = .pending := by decide
example : check_dffff1f9936f_44 (List.replicate 3 .no) = .wrongCount := by decide

/- 《杭州市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec4e222c05
原文
第二条　本市行政区域内的企业、行业或者区域开展工资集体协商,签订、履行、变更、解除工资专项集体合同，适用本条例。
地域和事项 · 「本市行政区域内的企业、行业或者区域开展工资集体协商,签订、履行、变更、解除工资专项集体合同，适用本条例。」
-/
def domain_e54f0ca5cc62_2 : Domain := ⟨"浙江省", "杭州市", "的企业、行业或者区域开展工资集体协商,签订、履行、变更、解除工资专项集体合同", false⟩
def check_e54f0ca5cc62_2 := route domain_e54f0ca5cc62_2
theorem rule_e54f0ca5cc62_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e54f0ca5cc62_2 p c fact other = .included ↔ territory domain_e54f0ca5cc62_2 p c ∧
    fact domain_e54f0ca5cc62_2.subject = .yes ∧ (domain_e54f0ca5cc62_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e54f0ca5cc62_2 p c fact other
example : check_e54f0ca5cc62_2 "浙江省" "杭州市" (fun _ => .yes) .no = .included := by decide
example : check_e54f0ca5cc62_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e54f0ca5cc62_2 "浙江省" "杭州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《杭州市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec4e222c05
原文
第三十八条　有下列情形之一的，可以变更或者解除工资专项集体合同：
（一）订立工资专项集体合同所依据的法律、法规被修改或者废止的；
（二）因不可抗力致使工资专项集体合同部分不能履行或者全部不能履行的；
（三）企业发生破产、兼并、解散等重大变化，致使工资专项集体合同无法履行的；
（四）工资专项集体合同约定的变更或者解除条件出现的；
（五）法律、法规规定可以变更或者解除的其他情形。
一方提出变更或者解除工资专项集体合同要求的，应当提供相关证明材料并说明理由。
列举情形之一 · 「有下列情形之一的，可以变更或者解除工资专项集体合同：」
-/
def check_e54f0ca5cc62_38 := review .alternative 5
theorem rule_e54f0ca5cc62_38 (xs : List Item) :
    check_e54f0ca5cc62_38 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_e54f0ca5cc62_38 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_e54f0ca5cc62_38 (List.replicate 5 .no) = .clear := by decide
example : check_e54f0ca5cc62_38 (List.replicate 5 .unknown) = .pending := by decide
example : check_e54f0ca5cc62_38 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《杭州市会展业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d981670de
原文
第二条　本市行政区域内会展业的促进，会展活动的服务和管理，适用本条例。
地域和事项 · 「本市行政区域内会展业的促进，会展活动的服务和管理，适用本条例。」
-/
def domain_4334ea68a10f_2 : Domain := ⟨"浙江省", "杭州市", "会展业的促进，会展活动的服务和管理", false⟩
def check_4334ea68a10f_2 := route domain_4334ea68a10f_2
theorem rule_4334ea68a10f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4334ea68a10f_2 p c fact other = .included ↔ territory domain_4334ea68a10f_2 p c ∧
    fact domain_4334ea68a10f_2.subject = .yes ∧ (domain_4334ea68a10f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4334ea68a10f_2 p c fact other
example : check_4334ea68a10f_2 "浙江省" "杭州市" (fun _ => .yes) .no = .included := by decide
example : check_4334ea68a10f_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4334ea68a10f_2 "浙江省" "杭州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《杭州市促进具身智能机器人产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdb255083187
原文
第二条　本市行政区域内促进具身智能机器人产业发展的相关活动，适用本条例。
地域和事项 · 「本市行政区域内促进具身智能机器人产业发展的相关活动，适用本条例。」
-/
def domain_abe2750c26eb_2 : Domain := ⟨"浙江省", "杭州市", "促进具身智能机器人产业发展的相关活动", false⟩
def check_abe2750c26eb_2 := route domain_abe2750c26eb_2
theorem rule_abe2750c26eb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_abe2750c26eb_2 p c fact other = .included ↔ territory domain_abe2750c26eb_2 p c ∧
    fact domain_abe2750c26eb_2.subject = .yes ∧ (domain_abe2750c26eb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_abe2750c26eb_2 p c fact other
example : check_abe2750c26eb_2 "浙江省" "杭州市" (fun _ => .yes) .no = .included := by decide
example : check_abe2750c26eb_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_abe2750c26eb_2 "浙江省" "杭州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《杭州市促进具身智能机器人产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdb255083187
原文
第四十三条　从事具身智能机器人研发、生产、应用及服务活动的单位和个人，不得有下列行为：
（一）提供危害国家安全或者社会公共安全的产品和服务；
（二）提供危害用户人身或者财产安全、侵害个人隐私或者个人信息权益的产品和服务；
（三）实施垄断或者不正当竞争等行为；
（四）其他违反有关法律、法规和公序良俗的行为。
违反前款规定的，依照国家安全、个人信息保护、产品质量、消费者权益保护等有关法律、法规，追究相应法律责任。
分项禁止 · 「从事具身智能机器人研发、生产、应用及服务活动的单位和个人，不得有下列行为：」
-/
def check_abe2750c26eb_43 := review .prohibition 4
theorem rule_abe2750c26eb_43 (xs : List Item) :
    check_abe2750c26eb_43 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_abe2750c26eb_43 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_abe2750c26eb_43 (List.replicate 4 .no) = .clear := by decide
example : check_abe2750c26eb_43 (List.replicate 4 .unknown) = .pending := by decide
example : check_abe2750c26eb_43 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《杭州市全民健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91f19ffe50b8
原文
第二条　本市行政区域内的全民健康促进工作（以下简称健康促进工作）及相关保障、监督活动，适用本条例。
地域和事项 · 「本市行政区域内的全民健康促进工作（以下简称健康促进工作）及相关保障、监督活动，适用本条例。」
-/
def domain_f7979d994ea1_2 : Domain := ⟨"浙江省", "杭州市", "的全民健康促进工作（以下简称健康促进工作）及相关保障、监督活动", false⟩
def check_f7979d994ea1_2 := route domain_f7979d994ea1_2
theorem rule_f7979d994ea1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f7979d994ea1_2 p c fact other = .included ↔ territory domain_f7979d994ea1_2 p c ∧
    fact domain_f7979d994ea1_2.subject = .yes ∧ (domain_f7979d994ea1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f7979d994ea1_2 p c fact other
example : check_f7979d994ea1_2 "浙江省" "杭州市" (fun _ => .yes) .no = .included := by decide
example : check_f7979d994ea1_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f7979d994ea1_2 "浙江省" "杭州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《杭州市全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b96a62a12
原文
第二条　本条例适用于本市行政区域内的全民健身活动及其管理工作。
本条例所称的全民健身活动，是指政府倡导、市民参与，以增进身心健康为目的的群众性健身活动。
地域和事项 · 「本条例适用于本市行政区域内的全民健身活动及其管理工作。」
-/
def domain_30e8f663053d_2 : Domain := ⟨"浙江省", "杭州市", "的全民健身活动及其管理工作", false⟩
def check_30e8f663053d_2 := route domain_30e8f663053d_2
theorem rule_30e8f663053d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_30e8f663053d_2 p c fact other = .included ↔ territory domain_30e8f663053d_2 p c ∧
    fact domain_30e8f663053d_2.subject = .yes ∧ (domain_30e8f663053d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_30e8f663053d_2 p c fact other
example : check_30e8f663053d_2 "浙江省" "杭州市" (fun _ => .yes) .no = .included := by decide
example : check_30e8f663053d_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_30e8f663053d_2 "浙江省" "杭州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《杭州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301670727af52145f
原文
第十条　禁止吸烟场所和限制吸烟场所的经营者或者管理者应当履行下列职责：
（一）建立禁止吸烟或者限制吸烟的管理制度，加强禁止吸烟的宣传；
（二）在本单位禁止吸烟场所或者区域设置明显的禁止吸烟标识；
（三）不在本单位禁止吸烟场所或者区域内设置烟具；
（四）不在本单位设置附有烟草广告的标识和物品；
（五）对在本单位禁止吸烟场所或者区域内的吸烟者，劝其停止吸烟或者离开该场所、区域；对不听劝阻者，报告有关控烟监管部门处理。
鼓励场所经营者或者管理者采用烟雾报警、视频图像采集等技术手段，加强对本场所的管理。
鼓励创建无烟单位和无烟环境，并将控制吸烟工作作为文明单位评价考核的内容之一。
分项义务 · 「禁止吸烟场所和限制吸烟场所的经营者或者管理者应当履行下列职责：」
-/
def check_7fbaf7880c02_10 := review .obligation 5
theorem rule_7fbaf7880c02_10 (xs : List Item) :
    check_7fbaf7880c02_10 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_7fbaf7880c02_10 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_7fbaf7880c02_10 (List.replicate 5 .yes) = .clear := by decide
example : check_7fbaf7880c02_10 (List.replicate 5 .unknown) = .pending := by decide
example : check_7fbaf7880c02_10 (List.replicate 4 .no) = .wrongCount := by decide

/- 《杭州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecbb722c79
原文
第二条　本条例适用于本市行政区域内公共汽车客运的规划、建设、营运、管理及其相关活动。
地域和事项 · 「本条例适用于本市行政区域内公共汽车客运的规划、建设、营运、管理及其相关活动。」
-/
def domain_817154cf3755_2 : Domain := ⟨"浙江省", "杭州市", "公共汽车客运的规划、建设、营运、管理及其相关活动", false⟩
def check_817154cf3755_2 := route domain_817154cf3755_2
theorem rule_817154cf3755_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_817154cf3755_2 p c fact other = .included ↔ territory domain_817154cf3755_2 p c ∧
    fact domain_817154cf3755_2.subject = .yes ∧ (domain_817154cf3755_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_817154cf3755_2 p c fact other
example : check_817154cf3755_2 "浙江省" "杭州市" (fun _ => .yes) .no = .included := by decide
example : check_817154cf3755_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_817154cf3755_2 "浙江省" "杭州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《杭州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecbb722c79
原文
第四十三条　驾驶员、乘务员在作业时应当遵守下列规定：
（一）及时、清晰提示线路、站点和行车安全；
（二）积极疏导乘客，为老、弱、病、残、孕和怀抱婴幼儿乘客提供必要的乘车帮助；
（三）因车辆临时故障不能营运时，向乘客说明，并安排乘客免费改乘随后同线路、同方向的车辆；
（四）按规定进站上下客，不得擅自越线、越站；
（五）按照核准的营运收费标准收费，向乘客提供票据；
（六）维护车内秩序。
分项义务 · 「驾驶员、乘务员在作业时应当遵守下列规定：」
-/
def check_817154cf3755_43 := review .obligation 6
theorem rule_817154cf3755_43 (xs : List Item) :
    check_817154cf3755_43 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_817154cf3755_43 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_817154cf3755_43 (List.replicate 6 .yes) = .clear := by decide
example : check_817154cf3755_43 (List.replicate 6 .unknown) = .pending := by decide
example : check_817154cf3755_43 (List.replicate 5 .no) = .wrongCount := by decide

/- 《杭州市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cbef81bf9
原文
第二十八条　凡需在公园内从事经营活动的经营者，应当先征得公园业主单位的同意，经工商行政管理等部门批准后，持有关证照，在商业服务网点规划确定的区域或设施内经营。在公园内从事商品经营的经营者应当遵守下列规定：
（一）经营活动场所应当向公众开放；
（二）经营服务人员应当佩带服务证上岗，文明经商，礼貌待客；
（三）不得擅自扩大经营面积，搭建经营设施，占用绿地、道路从事经营活动；
（四）商品的陈列、宣传不得影响景观和周围环境；
（五）物价、工商、食品卫生、治安等有关法律、法规的规定。
分项义务 · 「在公园内从事商品经营的经营者应当遵守下列规定：」
-/
def check_f8c0ebd8656b_28 := review .obligation 5
theorem rule_f8c0ebd8656b_28 (xs : List Item) :
    check_f8c0ebd8656b_28 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_f8c0ebd8656b_28 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_f8c0ebd8656b_28 (List.replicate 5 .yes) = .clear := by decide
example : check_f8c0ebd8656b_28 (List.replicate 5 .unknown) = .pending := by decide
example : check_f8c0ebd8656b_28 (List.replicate 4 .no) = .wrongCount := by decide

/- 《杭州市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5300475b632c
原文
第二条　本市行政区域内农村公路的规划、建设、养护、运营和管理等活动，适用本条例。
本条例所称农村公路，包括县道、乡道、村道及其附属设施。
地域和事项 · 「本市行政区域内农村公路的规划、建设、养护、运营和管理等活动，适用本条例。」
-/
def domain_70255d153d62_2 : Domain := ⟨"浙江省", "杭州市", "农村公路的规划、建设、养护、运营和管理等活动", false⟩
def check_70255d153d62_2 := route domain_70255d153d62_2
theorem rule_70255d153d62_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_70255d153d62_2 p c fact other = .included ↔ territory domain_70255d153d62_2 p c ∧
    fact domain_70255d153d62_2.subject = .yes ∧ (domain_70255d153d62_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_70255d153d62_2 p c fact other
example : check_70255d153d62_2 "浙江省" "杭州市" (fun _ => .yes) .no = .included := by decide
example : check_70255d153d62_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_70255d153d62_2 "浙江省" "杭州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《杭州市农村集体经济组织财务管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bd0d21d4750fe
原文
第二条　本市行政区域内农村集体经济组织的财务管理活动，适用本规定。
本规定所称农村集体经济组织包括村级集体经济组织和组级集体经济组织。
依法代行农村集体经济组织职能的村民小组的财务管理活动，纳入所在村的农村集体经济组织进行管理，但不得改变其资产所有权、使用权、审批权和监督权。
地域和事项 · 「本市行政区域内农村集体经济组织的财务管理活动，适用本规定。」
-/
def domain_e52333f8db5c_2 : Domain := ⟨"浙江省", "杭州市", "农村集体经济组织的财务管理活动", false⟩
def check_e52333f8db5c_2 := route domain_e52333f8db5c_2
theorem rule_e52333f8db5c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e52333f8db5c_2 p c fact other = .included ↔ territory domain_e52333f8db5c_2 p c ∧
    fact domain_e52333f8db5c_2.subject = .yes ∧ (domain_e52333f8db5c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e52333f8db5c_2 p c fact other
example : check_e52333f8db5c_2 "浙江省" "杭州市" (fun _ => .yes) .no = .included := by decide
example : check_e52333f8db5c_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e52333f8db5c_2 "浙江省" "杭州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《杭州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e58df3fb4f0b
原文
第二条　本市行政区域内历史文化名城保护工作和相关活动，适用本条例。
地域和事项 · 「本市行政区域内历史文化名城保护工作和相关活动，适用本条例。」
-/
def domain_f480ea87c881_2 : Domain := ⟨"浙江省", "杭州市", "历史文化名城保护工作和相关活动", false⟩
def check_f480ea87c881_2 := route domain_f480ea87c881_2
theorem rule_f480ea87c881_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f480ea87c881_2 p c fact other = .included ↔ territory domain_f480ea87c881_2 p c ∧
    fact domain_f480ea87c881_2.subject = .yes ∧ (domain_f480ea87c881_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f480ea87c881_2 p c fact other
example : check_f480ea87c881_2 "浙江省" "杭州市" (fun _ => .yes) .no = .included := by decide
example : check_f480ea87c881_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f480ea87c881_2 "浙江省" "杭州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《杭州市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8af66d26803
原文
第二条　在本市行政区域内，因公共利益需要实施国有土地上房屋征收与补偿，适用本条例。
前款所称因公共利益需要，是指符合《国有土地上房屋征收与补偿条例》第八条规定的情形。
地域和事项 · 「在本市行政区域内，因公共利益需要实施国有土地上房屋征收与补偿，适用本条例。」
-/
def domain_054605e2efb7_2 : Domain := ⟨"浙江省", "杭州市", "，因公共利益需要实施国有土地上房屋征收与补偿", false⟩
def check_054605e2efb7_2 := route domain_054605e2efb7_2
theorem rule_054605e2efb7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_054605e2efb7_2 p c fact other = .included ↔ territory domain_054605e2efb7_2 p c ∧
    fact domain_054605e2efb7_2.subject = .yes ∧ (domain_054605e2efb7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_054605e2efb7_2 p c fact other
example : check_054605e2efb7_2 "浙江省" "杭州市" (fun _ => .yes) .no = .included := by decide
example : check_054605e2efb7_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_054605e2efb7_2 "浙江省" "杭州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《杭州市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8af66d26803
原文
第十七条　房屋征收部门在调查登记、核实工作结束后，应当拟定征收补偿方案，报送本级人民政府。
征收补偿方案应当包括下列内容：
（一）房屋征收事由和目的；
（二）房屋征收范围和被征收房屋情况；
（三）补偿方式；
（四）被征收房屋价值（含房屋装饰装修价值）补偿标准；
（五）用于产权调换房屋、周转用房的基本情况和交付时间；房屋尚未建成的，应当明确其区位、建设进度以及配套设施等基本情况和交付时间；
（六）搬迁过渡方式和期限以及超过过渡期限未能交付用于产权调换房屋时需要承担的责任；
（七）搬迁费和临时安置费标准；
（八）停产停业损失补偿标准；
（九）补助和奖励标准；
（十）签约期限；
（十一）其他事项。
因自然间不可分割、被征收人改善居住条件等原因所增加的建筑面积需要优惠结算的，应当在征收补偿方案中注明。
分项义务 · 「征收补偿方案应当包括下列内容：」
-/
def check_054605e2efb7_17 := review .obligation 11
theorem rule_054605e2efb7_17 (xs : List Item) :
    check_054605e2efb7_17 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_054605e2efb7_17 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_054605e2efb7_17 (List.replicate 11 .yes) = .clear := by decide
example : check_054605e2efb7_17 (List.replicate 11 .unknown) = .pending := by decide
example : check_054605e2efb7_17 (List.replicate 10 .no) = .wrongCount := by decide

/- 《杭州市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8412438d5
原文
第五条　地名的命名和更名应当遵循下列规定：
（一）维护国家主权、领土完整和民族尊严，有利于人民团结；
（二）体现当地历史、文化、地理或者经济特征，与城市规划所确定的使用功能相适应；
（三）含义健康，符合社会道德风尚；
（四）一般不以人名、外国地名命名本市地名，禁止使用国家领导人的名字作地名；
（五）用字符合国家通用语言文字法规定；
（六）一地一名，名实相符，使用方便；
（七）派生地名与主地名相协调。
分项义务 · 「地名的命名和更名应当遵循下列规定：」
-/
def check_de0b118bafec_5 := review .obligation 7
theorem rule_de0b118bafec_5 (xs : List Item) :
    check_de0b118bafec_5 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_de0b118bafec_5 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_de0b118bafec_5 (List.replicate 7 .yes) = .clear := by decide
example : check_de0b118bafec_5 (List.replicate 7 .unknown) = .pending := by decide
example : check_de0b118bafec_5 (List.replicate 6 .no) = .wrongCount := by decide

/- 《杭州市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8412438d5
原文
第十八条　地名有下列情形之一的，可以更名：
（一）因行政区划调整，需要变更区、县（市）、乡、镇、街道、居民区、村等名称的；
（二）因道路走向发生变化，需要变更路名的；
（三）因产权所有人提出申请，需要变更建筑物、构筑物名称的；
（四）因路名变更、路型变化或者道路延伸，需要变更门牌号、住宅楼幢号的；
（五）经县级以上地方人民政府或国务院及其有关部门批准变更地名的。
不符合本办法第五条、第六条规定的，市或者区、县（市）地名主管部门应当发出地名更名通知书。有关单位或者个人应当自收到通知书之日起一个月内办理更名手续。
地名更名的申报、审批程序按照本章规定的地名申报、审批程序进行。
列举情形之一 · 「地名有下列情形之一的，可以更名：」
-/
def check_de0b118bafec_18 := review .alternative 5
theorem rule_de0b118bafec_18 (xs : List Item) :
    check_de0b118bafec_18 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_de0b118bafec_18 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_de0b118bafec_18 (List.replicate 5 .no) = .clear := by decide
example : check_de0b118bafec_18 (List.replicate 5 .unknown) = .pending := by decide
example : check_de0b118bafec_18 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《杭州市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8412438d5
原文
第三十七条　任何单位和个人都有保护地名标志的义务，禁止下列行为：
（一）涂改、玷污地名标志；
（二）遮挡、覆盖地名标志；
（三）擅自移动、拆除地名标志；
（四）损坏地名标志的其他行为。
需要移动或者拆除地名标志的，应当与地名标志的设置人协商一致，经有关主管部门或者区、县（市）地名主管部门同意并承担相应的补偿费用后，方可实施。
分项禁止 · 「任何单位和个人都有保护地名标志的义务，禁止下列行为：」
-/
def check_de0b118bafec_37 := review .prohibition 4
theorem rule_de0b118bafec_37 (xs : List Item) :
    check_de0b118bafec_37 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_de0b118bafec_37 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_de0b118bafec_37 (List.replicate 4 .no) = .clear := by decide
example : check_de0b118bafec_37 (List.replicate 4 .unknown) = .pending := by decide
example : check_de0b118bafec_37 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《杭州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebafbc0e37306
原文
第四十八条　未取得建设工程规划许可证或者未按照建设工程规划许可证许可内容进行建设，可采取改正措施消除对规划实施影响的，由市、县（市）人民政府城乡规划主管部门发放停止建设通知书，责令其限期改正，并处违法建设部分所属单项建设工程造价百分之五以上百分之十以下罚款。
有下列情形之一的，应当认定为无法采取改正措施消除影响，由市、县（市）人民政府城乡规划主管部门责令限期拆除，不能拆除的，没收实物或者违法收入，并处违法建设部分所属单项建设工程造价百分之五以上百分之十以下罚款：
（一）超过建设工程规划许可证确定的建筑面积（计算容积率部分）且超出合理误差范围的；
（二）超过建设工程规划许可证确定的建筑高度且超出合理误差范围，或者影响景观控制或者日照等权益的；
（三）侵占城市道路、消防通道、广场、公共绿地等公共设施、公共场所用地的；
（四）在已竣工验收的建设工程用地范围内或者利用建设工程擅自新建、搭建建筑物、构筑物的；
（五）严重违反风景名胜区、历史文物、历史建筑、生态、水系等保护规定的；
（六）其他无法采取改正措施消除影响的。
前款规定的无法采取改正措施消除影响的认定标准，由市人民政府城乡规划主管部门会同有关部门按照国家和省有关规定制定，经市人民政府批准后实施。
列举情形之一 · 「有下列情形之一的，应当认定为无法采取改正措施消除影响，由市、县（市）人民政府城乡规划主管部门责令限期拆除，不能拆除的，没收实物或者违法收入，并处违法建设部分所属单项建设工程造价百分之五以上百分之十以下罚款：」
-/
def check_6e1d1f706004_48 := review .alternative 6
theorem rule_6e1d1f706004_48 (xs : List Item) :
    check_6e1d1f706004_48 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_6e1d1f706004_48 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_6e1d1f706004_48 (List.replicate 6 .no) = .clear := by decide
example : check_6e1d1f706004_48 (List.replicate 6 .unknown) = .pending := by decide
example : check_6e1d1f706004_48 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《杭州市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900ad00fe280e
原文
第二条　本市行政区域内的城市国际化促进工作，适用本条例。
地域和事项 · 「本市行政区域内的城市国际化促进工作，适用本条例。」
-/
def domain_b7fbb9fe4361_2 : Domain := ⟨"浙江省", "杭州市", "的城市国际化促进工作", false⟩
def check_b7fbb9fe4361_2 := route domain_b7fbb9fe4361_2
theorem rule_b7fbb9fe4361_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b7fbb9fe4361_2 p c fact other = .included ↔ territory domain_b7fbb9fe4361_2 p c ∧
    fact domain_b7fbb9fe4361_2.subject = .yes ∧ (domain_b7fbb9fe4361_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b7fbb9fe4361_2 p c fact other
example : check_b7fbb9fe4361_2 "浙江省" "杭州市" (fun _ => .yes) .no = .included := by decide
example : check_b7fbb9fe4361_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b7fbb9fe4361_2 "浙江省" "杭州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《杭州市城市地下管线建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bbb20e74b79
原文
第二条　本市行政区域内的城市地下管线建设管理，适用本条例。
本条例所称城市地下管线，是指建设于城市地下的供水、排水、燃气、热力、电力、通信、广播电视等管线及其附属设施，以及用于敷设上述管线的综合管廊、缆线管沟等设施。
军用地下管线建设管理依照有关法律、法规执行。
地域和事项 · 「本市行政区域内的城市地下管线建设管理，适用本条例。」
-/
def domain_1173fc86e5ae_2 : Domain := ⟨"浙江省", "杭州市", "的城市地下管线建设管理", false⟩
def check_1173fc86e5ae_2 := route domain_1173fc86e5ae_2
theorem rule_1173fc86e5ae_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1173fc86e5ae_2 p c fact other = .included ↔ territory domain_1173fc86e5ae_2 p c ∧
    fact domain_1173fc86e5ae_2.subject = .yes ∧ (domain_1173fc86e5ae_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1173fc86e5ae_2 p c fact other
example : check_1173fc86e5ae_2 "浙江省" "杭州市" (fun _ => .yes) .no = .included := by decide
example : check_1173fc86e5ae_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1173fc86e5ae_2 "浙江省" "杭州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《杭州市城市地下管线建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bbb20e74b79
原文
第二十条　管线运营维护监督管理部门应当履行下列职责：
（一）制定城市地下管线行业应急预案，指导管线产权单位编制应急预案；
（二）检查管线产权单位安全隐患排查治理情况；
（三）督促管线产权单位做好城市地下管线维护、维修；
（四）定期评估管线产权单位运营维护情况；
（五）法律、法规规定的其他职责。
分项义务 · 「管线运营维护监督管理部门应当履行下列职责：」
-/
def check_1173fc86e5ae_20 := review .obligation 5
theorem rule_1173fc86e5ae_20 (xs : List Item) :
    check_1173fc86e5ae_20 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_1173fc86e5ae_20 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_1173fc86e5ae_20 (List.replicate 5 .yes) = .clear := by decide
example : check_1173fc86e5ae_20 (List.replicate 5 .unknown) = .pending := by decide
example : check_1173fc86e5ae_20 (List.replicate 4 .no) = .wrongCount := by decide

/- 《杭州市城市房地产开发经营管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b91f8c2f54a10
原文
第十二条　以出让方式取得国有建设用地使用权的，转让房地产开发项目应当符合下列条件：
（一）出让人已支付全部国有建设用地使用权出让金并取得国有建设用地使用权属证书；
（二）出让人已完成房地产开发项目投资总额的百分之二十五以上；
（三）受让人具有相应的房地产开发资质；
（四）法律、法规规定的其他条件。
依照前款规定转让房地产开发项目的，出让人和受让人应当持转让合同以及能够证明前款规定事项的材料共同向规划和自然资源行政主管部门办理国有建设用地使用权变更登记手续。
分项义务 · 「以出让方式取得国有建设用地使用权的，转让房地产开发项目应当符合下列条件：」
-/
def check_77ddcffda703_12 := review .obligation 4
theorem rule_77ddcffda703_12 (xs : List Item) :
    check_77ddcffda703_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_77ddcffda703_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_77ddcffda703_12 (List.replicate 4 .yes) = .clear := by decide
example : check_77ddcffda703_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_77ddcffda703_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《杭州市大型群众性活动安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804f1018f67371
原文
第十一条　承办者应当在大型群众性活动举办日的二十日前向公安机关提出安全许可申请，提出申请时应当提交下列材料：
（一）承办者合法成立的证明以及安全责任人的身份证明；
（二）大型群众性活动方案及其说明；由两个以上承办者共同承办的，应当提交联合承办协议，明确安全责任；
（三）大型群众性活动安全工作方案；
（四）场所管理者同意提供活动场所的证明。
法律、行政法规对承办者有资质、资格要求的，承办者应当提交有关资质、资格证明。
申请材料可以通过政府共享信息平台查询取得的，公安机关不得再要求承办者提供。
分项义务 · 「承办者应当在大型群众性活动举办日的二十日前向公安机关提出安全许可申请，提出申请时应当提交下列材料：」
-/
def check_0c25d030c634_11 := review .obligation 4
theorem rule_0c25d030c634_11 (xs : List Item) :
    check_0c25d030c634_11 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_0c25d030c634_11 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_0c25d030c634_11 (List.replicate 4 .yes) = .clear := by decide
example : check_0c25d030c634_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_0c25d030c634_11 (List.replicate 3 .no) = .wrongCount := by decide

/- 《杭州市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecb16e2c6d
原文
第二条　本条例适用于本市行政区域内的学前教育。
本条例所称学前教育，是指为学龄前三年儿童提供保育和教育服务活动的总称。
本条例所称学前教育机构，是指招收学龄前三年儿童进行集体保育和教育的全日制或者半日制的幼儿园。
地域和事项 · 「本条例适用于本市行政区域内的学前教育。」
-/
def domain_6414920be96c_2 : Domain := ⟨"浙江省", "杭州市", "的学前教育", false⟩
def check_6414920be96c_2 := route domain_6414920be96c_2
theorem rule_6414920be96c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6414920be96c_2 p c fact other = .included ↔ territory domain_6414920be96c_2 p c ∧
    fact domain_6414920be96c_2.subject = .yes ∧ (domain_6414920be96c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6414920be96c_2 p c fact other
example : check_6414920be96c_2 "浙江省" "杭州市" (fun _ => .yes) .no = .included := by decide
example : check_6414920be96c_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6414920be96c_2 "浙江省" "杭州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《杭州市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda2422d5e
原文
第三十七条　负有安全生产监督管理职责的部门应当履行下列监督管理职责：
（一）宣传安全生产法律、法规和规章；
（二）监督检查生产经营单位遵守安全生产法律、法规、规章和执行国家标准、行业标准、地方标准的情况；
（三）受理对违反安全生产法律、法规和规章行为的举报、投诉；
（四）依法纠正和查处违反安全生产法律、法规和规章的行为；
（五）组织或者参与有关生产安全事故的调查；
（六）法律、法规和规章赋予的其他监督管理职责。
分项义务 · 「负有安全生产监督管理职责的部门应当履行下列监督管理职责：」
-/
def check_818fff0eb814_37 := review .obligation 6
theorem rule_818fff0eb814_37 (xs : List Item) :
    check_818fff0eb814_37 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_818fff0eb814_37 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_818fff0eb814_37 (List.replicate 6 .yes) = .clear := by decide
example : check_818fff0eb814_37 (List.replicate 6 .unknown) = .pending := by decide
example : check_818fff0eb814_37 (List.replicate 5 .no) = .wrongCount := by decide

/- 《杭州市安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eda2422d5e
原文
第五十一条　有下列情形之一的，由公安机关交通管理部门扣留车辆直至当事人提供相应的证明或者补办相应的手续，并依照道路交通安全法律法规予以处罚：
（一）驾驶依法不予登记的车辆或机具上道路行驶；
（二）上道路行驶的机动车未悬挂机动车号牌，未放置检验合格标志、保险标志，或者未随车携带行驶证、驾驶证的；
（三）驾驶未经登记或者未悬挂号牌的人力三轮车、电动自行车、残疾人机动轮椅车的。
对当事人提供的证明的合法性、真实性，公安机关交通管理部门应当认真核实。
列举情形之一 · 「有下列情形之一的，由公安机关交通管理部门扣留车辆直至当事人提供相应的证明或者补办相应的手续，并依照道路交通安全法律法规予以处罚：」
-/
def check_818fff0eb814_51 := review .alternative 3
theorem rule_818fff0eb814_51 (xs : List Item) :
    check_818fff0eb814_51 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_818fff0eb814_51 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_818fff0eb814_51 (List.replicate 3 .no) = .clear := by decide
example : check_818fff0eb814_51 (List.replicate 3 .unknown) = .pending := by decide
example : check_818fff0eb814_51 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《杭州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe87790705b
原文
第二条　本市行政区域内的客运出租汽车经营活动及其监督管理，适用本条例。
前款所称客运出租汽车包括巡游出租汽车（以下简称巡游出租车）和网络预约出租汽车（以下简称网约出租车）。
地域和事项 · 「本市行政区域内的客运出租汽车经营活动及其监督管理，适用本条例。」
-/
def domain_4aceeae286f2_2 : Domain := ⟨"浙江省", "杭州市", "的客运出租汽车经营活动及其监督管理", false⟩
def check_4aceeae286f2_2 := route domain_4aceeae286f2_2
theorem rule_4aceeae286f2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4aceeae286f2_2 p c fact other = .included ↔ territory domain_4aceeae286f2_2 p c ∧
    fact domain_4aceeae286f2_2.subject = .yes ∧ (domain_4aceeae286f2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4aceeae286f2_2 p c fact other
example : check_4aceeae286f2_2 "浙江省" "杭州市" (fun _ => .yes) .no = .included := by decide
example : check_4aceeae286f2_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4aceeae286f2_2 "浙江省" "杭州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《杭州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe87790705b
原文
第十四条　有下列情形之一的，道路运输管理机构应当及时办理巡游出租车运输证的注销手续：
（一）巡游出租车运输证有效期届满或者被依法吊销的；
（二）车辆已达到机动车报废标准的；
（三）车辆退出巡游出租车经营的；
（四）车辆所有权发生转移的；
（五）车辆对应的车辆经营权被依法收回的。
巡游出租车运输证被注销后车辆继续使用的，车辆所有人应当按照有关规定向公安机关交通管理部门申请变更登记，并清除与巡游出租车相关的车身颜色和标志、标识。
列举情形之一 · 「有下列情形之一的，道路运输管理机构应当及时办理巡游出租车运输证的注销手续：」
-/
def check_4aceeae286f2_14 := review .alternative 5
theorem rule_4aceeae286f2_14 (xs : List Item) :
    check_4aceeae286f2_14 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_4aceeae286f2_14 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_4aceeae286f2_14 (List.replicate 5 .no) = .clear := by decide
example : check_4aceeae286f2_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_4aceeae286f2_14 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《杭州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe87790705b
原文
第二十五条　驾驶员应当遵守下列规定：
（一）按照规定的经营类型从事服务；
（二）安全行车、服务规范、衣着整洁、举止文明；
（三）不得在禁止停车路段停车待租或者上下乘客；
（四）未经乘客同意不得搭载其他人员；
（五）载客运营途中不得中断服务，有正当理由的除外；
（六）发现乘客遗失物品应当归还失主，难以确定失主的，应当二十四小时内交给经营者、道路运输管理机构或者公安机关等有关部门；
（七）不得对投诉其服务质量或者对其服务作出不满意评价的乘客实施报复；
（八）发生运输安全事故按照规定及时向经营者或者道路运输管理机构报告。
分项义务 · 「驾驶员应当遵守下列规定：」
-/
def check_4aceeae286f2_25 := review .obligation 8
theorem rule_4aceeae286f2_25 (xs : List Item) :
    check_4aceeae286f2_25 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_4aceeae286f2_25 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_4aceeae286f2_25 (List.replicate 8 .yes) = .clear := by decide
example : check_4aceeae286f2_25 (List.replicate 8 .unknown) = .pending := by decide
example : check_4aceeae286f2_25 (List.replicate 7 .no) = .wrongCount := by decide

/- 《杭州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe87790705b
原文
第二十六条　乘客应当遵守下列规定：
（一）不得携带易燃、易爆、有毒和其他危害公共安全的物品乘车；
（二）不得携带影响车内卫生的物品乘车；
（三）不得携带无必要约束措施的动物乘车，导盲犬除外；
（四）不得损坏、污损车辆或者车辆设施设备；
（五）不得向驾驶员提出违反道路交通安全规定的要求；
（六）不得在禁止停车路段召车；
（七）醉酒者或者精神病患者无陪同人员或者监护人员随行不得单独乘车；
（八）使用预约方式召车的，按照约定时间和地点等候乘车；因故取消的，应当及时告知相关预约服务平台。
乘客有前款第一项至第七项情形，拒绝改正的，驾驶员有权拒绝或者终止服务。
分项义务 · 「乘客应当遵守下列规定：」
-/
def check_4aceeae286f2_26 := review .obligation 8
theorem rule_4aceeae286f2_26 (xs : List Item) :
    check_4aceeae286f2_26 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_4aceeae286f2_26 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_4aceeae286f2_26 (List.replicate 8 .yes) = .clear := by decide
example : check_4aceeae286f2_26 (List.replicate 8 .unknown) = .pending := by decide
example : check_4aceeae286f2_26 (List.replicate 7 .no) = .wrongCount := by decide

/- 《杭州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe87790705b
原文
第三十条　巡游出租车经营者应当遵守下列规定：
（一）用于经营的车辆依法取得巡游出租车运输证；
（二）从事服务的驾驶员依法取得客运出租汽车驾驶员从业资格证，并按照规定办理注册，取得服务监督卡；
（三）车容车貌符合道路运输管理机构规定；
（四）保持计程计价设备完好，按照规定申请检定。
分项义务 · 「巡游出租车经营者应当遵守下列规定：」
-/
def check_4aceeae286f2_30 := review .obligation 4
theorem rule_4aceeae286f2_30 (xs : List Item) :
    check_4aceeae286f2_30 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_4aceeae286f2_30 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_4aceeae286f2_30 (List.replicate 4 .yes) = .clear := by decide
example : check_4aceeae286f2_30 (List.replicate 4 .unknown) = .pending := by decide
example : check_4aceeae286f2_30 (List.replicate 3 .no) = .wrongCount := by decide

/- 《杭州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe87790705b
原文
第三十一条　驾驶员在从事巡游出租车服务过程中应当遵守下列规定：
（一）随车携带客运出租汽车运输证和客运出租汽车驾驶员从业资格证，在车内放置服务监督卡；
（二）按照规定使用智能终端、计程计价设备、顶灯和显示运营状态的标志；
（三）不得离开驾驶座位兜揽乘客；
（四）按照乘客指定的目的地选择合理路线，不得绕道行驶；
（五）按照规定及计程计价设备显示的金额收取车费，提供符合税务部门规定的发票；
（六）在规定的经营区域内从事服务，超出经营区域时，起讫点一端应当在经营区域内（送客回程顺路搭载乘客除外）；
（七）在机场、车站、码头、景区等公共场所的专用通道或者泊位候客时，按序排队走车，服从调度和管理。
分项义务 · 「驾驶员在从事巡游出租车服务过程中应当遵守下列规定：」
-/
def check_4aceeae286f2_31 := review .obligation 7
theorem rule_4aceeae286f2_31 (xs : List Item) :
    check_4aceeae286f2_31 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_4aceeae286f2_31 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_4aceeae286f2_31 (List.replicate 7 .yes) = .clear := by decide
example : check_4aceeae286f2_31 (List.replicate 7 .unknown) = .pending := by decide
example : check_4aceeae286f2_31 (List.replicate 6 .no) = .wrongCount := by decide

/- 《杭州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fbe87790705b
原文
第三十七条　驾驶员在从事网约出租车服务过程中应当遵守下列规定：
（一）约车成功后主动与乘客联系，确认上车时间、地点等信息；
（二）根据网络平台规划线路或者乘客意愿选择合理路线，不得绕道行驶；
（三）按照承诺提供预约服务；
（四）在机场、车站、码头、景区等公共场所的泊位候客时，服从管理。
分项义务 · 「驾驶员在从事网约出租车服务过程中应当遵守下列规定：」
-/
def check_4aceeae286f2_37 := review .obligation 4
theorem rule_4aceeae286f2_37 (xs : List Item) :
    check_4aceeae286f2_37 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_4aceeae286f2_37 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_4aceeae286f2_37 (List.replicate 4 .yes) = .clear := by decide
example : check_4aceeae286f2_37 (List.replicate 4 .unknown) = .pending := by decide
example : check_4aceeae286f2_37 (List.replicate 3 .no) = .wrongCount := by decide

/- 《杭州市富阳新登古城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13d4c63a38b5
原文
第六条　富阳区人民政府确定的古城墙保护管理机构（以下简称保护管理机构），具体负责古城墙的保护、管理和利用工作，依法履行下列职责：
（一）组织古城墙保护规划的实施；
（二）负责古城墙的安全检查、日常监测和风险评估等工作；
（三）组织古城墙的修缮、加固工作；
（四）负责古城墙的宣传、档案管理工作，开展有关学术研究和交流活动；
（五）其他与古城墙保护、管理和利用有关的工作。
分项义务 · 「富阳区人民政府确定的古城墙保护管理机构（以下简称保护管理机构），具体负责古城墙的保护、管理和利用工作，依法履行下列职责：」
-/
def check_310a62bb0129_6 := review .obligation 5
theorem rule_310a62bb0129_6 (xs : List Item) :
    check_310a62bb0129_6 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_310a62bb0129_6 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_310a62bb0129_6 (List.replicate 5 .yes) = .clear := by decide
example : check_310a62bb0129_6 (List.replicate 5 .unknown) = .pending := by decide
example : check_310a62bb0129_6 (List.replicate 4 .no) = .wrongCount := by decide

/- 《杭州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b387017356f7360906cf
原文
第二条　本市行政区域内的居家养老服务及其监督管理，适用本条例。
本条例所称居家养老服务，是指以家庭为基础，以社区（村）为依托，以社会保障制度为支撑，由政府基本公共服务、企事业单位和社会组织专业化服务、基层群众性自治组织和志愿者公益服务共同组成的，为居家老年人提供的养老服务。
地域和事项 · 「本市行政区域内的居家养老服务及其监督管理，适用本条例。」
-/
def domain_c8036594617d_2 : Domain := ⟨"浙江省", "杭州市", "的居家养老服务及其监督管理", false⟩
def check_c8036594617d_2 := route domain_c8036594617d_2
theorem rule_c8036594617d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c8036594617d_2 p c fact other = .included ↔ territory domain_c8036594617d_2 p c ∧
    fact domain_c8036594617d_2.subject = .yes ∧ (domain_c8036594617d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c8036594617d_2 p c fact other
example : check_c8036594617d_2 "浙江省" "杭州市" (fun _ => .yes) .no = .included := by decide
example : check_c8036594617d_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c8036594617d_2 "浙江省" "杭州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《杭州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b387017356f7360906cf
原文
第五条　市人民政府统筹规划、指导协调全市居家养老服务工作，将居家老年人特别是特殊困难老年人居家养老服务保障纳入动态监测指标体系，建立与人口老龄化和经济社会发展水平相适应的财政统筹和保障机制，完善政策措施，引导培育规范养老服务产业。
区、县（市）人民政府履行下列职责：
（一）将居家养老服务工作纳入本区域国民经济和社会发展规划和政府年度工作计划；
（二）建立与人口老龄化和经济社会发展水平相适应的财政保障机制；
（三）统筹规划和按规定建设居家养老服务设施；
（四）明确相关部门居家养老服务工作职责，完善工作机制，加强统筹协调和监督检查；
（五）培育养老服务产业，引导支持社会力量参与居家养老服务工作；
（六）其他居家养老服务相关工作。
分项义务 · 「区、县（市）人民政府履行下列职责：」
-/
def check_c8036594617d_5 := review .obligation 6
theorem rule_c8036594617d_5 (xs : List Item) :
    check_c8036594617d_5 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_c8036594617d_5 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_c8036594617d_5 (List.replicate 6 .yes) = .clear := by decide
example : check_c8036594617d_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_c8036594617d_5 (List.replicate 5 .no) = .wrongCount := by decide

/- 《杭州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b387017356f7360906cf
原文
第七条　乡（镇）人民政府、街道办事处履行下列职责：
（一）整合辖区内养老服务资源，协调居家养老服务工作，宣传落实居家养老服务政策，推进"一刻钟"居家养老服务圈建设；
（二）建设居家养老服务设施并引进专业机构运营，发挥区域性居家养老服务机构的作用；
（三）指导居民委员会、村民委员会开展居家养老服务，探索和支持居家养老服务新模式；
（四）引导和支持企事业单位、社会组织和个人参与居家养老服务，并协助做好相关监督管理工作；
（五）市和区、县（市）人民政府规定的其他职责。
分项义务 · 「乡（镇）人民政府、街道办事处履行下列职责：」
-/
def check_c8036594617d_7 := review .obligation 5
theorem rule_c8036594617d_7 (xs : List Item) :
    check_c8036594617d_7 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c8036594617d_7 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c8036594617d_7 (List.replicate 5 .yes) = .clear := by decide
example : check_c8036594617d_7 (List.replicate 5 .unknown) = .pending := by decide
example : check_c8036594617d_7 (List.replicate 4 .no) = .wrongCount := by decide

/- 《杭州市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec94422c4d
原文
第三条　本市行政区域内的工会进行劳动法律监督，适用本条例。
地域和事项 · 「本市行政区域内的工会进行劳动法律监督，适用本条例。」
-/
def domain_b19ab68d1b0c_3 : Domain := ⟨"浙江省", "杭州市", "的工会进行劳动法律监督", false⟩
def check_b19ab68d1b0c_3 := route domain_b19ab68d1b0c_3
theorem rule_b19ab68d1b0c_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b19ab68d1b0c_3 p c fact other = .included ↔ territory domain_b19ab68d1b0c_3 p c ∧
    fact domain_b19ab68d1b0c_3.subject = .yes ∧ (domain_b19ab68d1b0c_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_b19ab68d1b0c_3 p c fact other
example : check_b19ab68d1b0c_3 "浙江省" "杭州市" (fun _ => .yes) .no = .included := by decide
example : check_b19ab68d1b0c_3 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b19ab68d1b0c_3 "浙江省" "杭州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《杭州市市政公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec99982c51
原文
第十四条　特许经营项目实施方案应当包括下列内容：
（一）项目名称；
（二）项目基本经济技术指标及产品或者服务质量标准；
（三）选址和其他规划条件；
（四）特许经营的形式、主要内容、范围及期限；
（五）部门间协同保障机制及谈判组织形式、人员构成、咨询方式；
（六）经营者应当具备的条件及选择方式；
（七）特许经营权使用费及其减免；
（八）投资回报和价格的测算；
（九）财政补贴及其他优惠措施；
（十）政府的监督管理措施；
（十一）其他应当明确的事项。
分项义务 · 「特许经营项目实施方案应当包括下列内容：」
-/
def check_e7856c8760e3_14 := review .obligation 11
theorem rule_e7856c8760e3_14 (xs : List Item) :
    check_e7856c8760e3_14 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_e7856c8760e3_14 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_e7856c8760e3_14 (List.replicate 11 .yes) = .clear := by decide
example : check_e7856c8760e3_14 (List.replicate 11 .unknown) = .pending := by decide
example : check_e7856c8760e3_14 (List.replicate 10 .no) = .wrongCount := by decide

/- 《杭州市市政公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec99982c51
原文
第十五条　特许经营协议应当包括下列内容：
（一）项目名称、内容；
（二）特许经营方式、区域、范围、期限；
（三）项目公司的经营范围、注册资本、股东出资方式和出资比例、股权转让限制等；
（四）产品或者服务的数量、质量和标准；
（五）投融资期限和方式；
（六）投资回报方式及其确定、调整机制；
（七）特许经营权使用费的收取；
（八）特许经营者的权利和义务；
（九）特许经营设施的权属与处置；
（十）履约保函或者其他担保方式；
（十一）安全管理与应急预案；
（十二）特许经营项目移交及临时接管的标准、方式、程序；
（十三）政府监管及社会监督的内容；
（十四）违约责任及争议解决方式；
（十五）需要约定的其他事项。
特许经营协议内容应当符合特许经营项目实施方案。
分项义务 · 「特许经营协议应当包括下列内容：」
-/
def check_e7856c8760e3_15 := review .obligation 15
theorem rule_e7856c8760e3_15 (xs : List Item) :
    check_e7856c8760e3_15 xs = .unmet ↔ xs.length = 15 ∧ Item.no ∈ xs :=
  finding_iff .obligation 15 xs
example : check_e7856c8760e3_15 (.no :: List.replicate 14 .unknown) = .unmet := by decide
example : check_e7856c8760e3_15 (List.replicate 15 .yes) = .clear := by decide
example : check_e7856c8760e3_15 (List.replicate 15 .unknown) = .pending := by decide
example : check_e7856c8760e3_15 (List.replicate 14 .no) = .wrongCount := by decide

/- 《杭州市市政公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec99982c51
原文
第三十一条　市市政公用事业行政主管部门对特许经营履行下列职责：
（一）组织制定公共产品和服务质量标准；
（二）协助相关部门核算和监控企业成本；
（三）监督特许经营者履行法定义务和特许经营协议约定的义务；
（四）对特许经营者的经营计划提出意见和建议并监督实施；
（五）对特许经营者提供的产品和服务质量以及安全生产情况进行监督；
（六）向市政府提交对特许经营者的年度监督检查报告；
（七）组织特许经营项目的中期评估和终期评估；
（八）紧急情况时组织临时接管特许经营项目；
（九）受理、处理公众对特许经营活动的投诉；
（十）法律、法规规定的其他职责。
分项义务 · 「市市政公用事业行政主管部门对特许经营履行下列职责：」
-/
def check_e7856c8760e3_31 := review .obligation 10
theorem rule_e7856c8760e3_31 (xs : List Item) :
    check_e7856c8760e3_31 xs = .unmet ↔ xs.length = 10 ∧ Item.no ∈ xs :=
  finding_iff .obligation 10 xs
example : check_e7856c8760e3_31 (.no :: List.replicate 9 .unknown) = .unmet := by decide
example : check_e7856c8760e3_31 (List.replicate 10 .yes) = .clear := by decide
example : check_e7856c8760e3_31 (List.replicate 10 .unknown) = .pending := by decide
example : check_e7856c8760e3_31 (List.replicate 9 .no) = .wrongCount := by decide

/- 《杭州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7e1215c2e5a
原文
第十七条　在城市道路设施管理范围内，禁止下列行为：
（一）擅自占用、挖掘城市道路设施；
（二）擅自搭建建筑物、构筑物；
（三）冲洗机动车辆；
（四）擅自在人行道、非机动车专用道上行驶、停放机动车或者设置隔离设施；
（五）在人行道、广场等公共场所派发印刷品广告；
（六）在路面焚烧垃圾及其他物品；
（七）擅自设置广告、灯箱等设施；
（八）堆放易燃易爆、有毒、放射性、恶臭、粉尘飞扬的物品；
（九）擅自占用城市道路辟建市场或者设摊营业；
（十）直接在车行道、人行道上搅拌水泥沙浆、混凝土及其他拌合物；
（十一）擅自修筑或者封闭道路出入口或者在车行道与人行道之间设置接坡；
（十二）擅自通行履带车、铁轮车和其他对道路有直接损害的车辆；
（十三）擅自在城市道路设施管理范围内设置停车泊位、停车场；
（十四）移动或者毁损道路附属设施；
（十五）其他侵占、损害城市道路设施或者的行为。
分项禁止 · 「在城市道路设施管理范围内，禁止下列行为：」
-/
def check_8afb9d0ad596_17 := review .prohibition 15
theorem rule_8afb9d0ad596_17 (xs : List Item) :
    check_8afb9d0ad596_17 xs = .prohibited ↔ xs.length = 15 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 15 xs
example : check_8afb9d0ad596_17 (.yes :: List.replicate 14 .unknown) = .prohibited := by decide
example : check_8afb9d0ad596_17 (List.replicate 15 .no) = .clear := by decide
example : check_8afb9d0ad596_17 (List.replicate 15 .unknown) = .pending := by decide
example : check_8afb9d0ad596_17 (List.replicate 14 .yes) = .wrongCount := by decide

/- 《杭州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7e1215c2e5a
原文
第二十条　有下列情形之一的，应当经市政设施主管部门批准：
（一）在已建成的城市道路设施上增设、迁移交通设施、管线等各种公共设施，影响城市道路设施完好使用的；
（二）城市公交站点的设置或者移位。
前款规定的设施在城市道路扩建、改建、维修时，应当予以及时拆除、迁移。
列举情形之一 · 「有下列情形之一的，应当经市政设施主管部门批准：」
-/
def check_8afb9d0ad596_20 := review .alternative 2
theorem rule_8afb9d0ad596_20 (xs : List Item) :
    check_8afb9d0ad596_20 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_8afb9d0ad596_20 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_8afb9d0ad596_20 (List.replicate 2 .no) = .clear := by decide
example : check_8afb9d0ad596_20 (List.replicate 2 .unknown) = .pending := by decide
example : check_8afb9d0ad596_20 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《杭州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7e1215c2e5a
原文
第三十一条　车辆、船只和飞行器通过桥涵有下列情形之一的，其所有者或者经营者应当经市政设施主管部门和相关部门批准，按照批准部门指定的时间、方式通过，并按照市政设施主管部门和相关部门的要求采取相应的保护措施，承担由此所发生的费用：
（一）车辆总重量超过桥涵限载规定；
（二）车、船装载不可分割的大型物件超过桥涵限高、限宽规定；
（三）飞行器穿越桥涵。
列举情形之一 · 「车辆、船只和飞行器通过桥涵有下列情形之一的，其所有者或者经营者应当经市政设施主管部门和相关部门批准，按照批准部门指定的时间、方式通过，并按照市政设施主管部门和相关部门的要求采取相应的保护措施，承担由此所发生的费用：」
-/
def check_8afb9d0ad596_31 := review .alternative 3
theorem rule_8afb9d0ad596_31 (xs : List Item) :
    check_8afb9d0ad596_31 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_8afb9d0ad596_31 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_8afb9d0ad596_31 (List.replicate 3 .no) = .clear := by decide
example : check_8afb9d0ad596_31 (List.replicate 3 .unknown) = .pending := by decide
example : check_8afb9d0ad596_31 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《杭州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964819a2242388
原文
第二条　本市行政区域内建筑垃圾的产生、收集、贮存、运输、利用、处置等活动及其监督管理，适用本条例。
本条例所称建筑垃圾，是指建设单位、施工单位新建、改建、扩建和拆除各类建筑物、构筑物、管网等，以及居民装饰装修房屋过程中产生的弃土、弃料和其他固体废物。
地域和事项 · 「本市行政区域内建筑垃圾的产生、收集、贮存、运输、利用、处置等活动及其监督管理，适用本条例。」
-/
def domain_e93747391600_2 : Domain := ⟨"浙江省", "杭州市", "建筑垃圾的产生、收集、贮存、运输、利用、处置等活动及其监督管理", false⟩
def check_e93747391600_2 := route domain_e93747391600_2
theorem rule_e93747391600_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e93747391600_2 p c fact other = .included ↔ territory domain_e93747391600_2 p c ∧
    fact domain_e93747391600_2.subject = .yes ∧ (domain_e93747391600_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e93747391600_2 p c fact other
example : check_e93747391600_2 "浙江省" "杭州市" (fun _ => .yes) .no = .included := by decide
example : check_e93747391600_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e93747391600_2 "浙江省" "杭州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《杭州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964819a2242388
原文
第二十条　装修垃圾管理责任人应当履行下列义务：
（一）保持装修垃圾集置点整洁，采取措施防止扬尘污染；
（二）明确装修垃圾投放规范、投放时间、监督投诉方式等事项；
（三）按照规定向所在地的区、县（市）环境卫生主管部门报送装修垃圾产生、收集、贮存、运输、利用、处置等信息；
（四）劝阻、制止未按照规定投放装修垃圾的单位和个人，必要时应当向所在地的乡镇人民政府、街道办事处报告；
（五）法律、法规的其他规定。
分项义务 · 「装修垃圾管理责任人应当履行下列义务：」
-/
def check_e93747391600_20 := review .obligation 5
theorem rule_e93747391600_20 (xs : List Item) :
    check_e93747391600_20 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_e93747391600_20 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_e93747391600_20 (List.replicate 5 .yes) = .clear := by decide
example : check_e93747391600_20 (List.replicate 5 .unknown) = .pending := by decide
example : check_e93747391600_20 (List.replicate 4 .no) = .wrongCount := by decide

/- 《杭州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964819a2242388
原文
第二十一条　依法不需要办理施工许可的装饰装修活动产生装修垃圾的，应当遵守下列规定：
（一）在装饰装修前，将装修时间、地点、规模等信息告知装修垃圾管理责任人；
（二）按照规定将装修垃圾分类袋装或者捆装后投放至指定的装修垃圾集置点，不得与生活垃圾混合投放。
分项义务 · 「依法不需要办理施工许可的装饰装修活动产生装修垃圾的，应当遵守下列规定：」
-/
def check_e93747391600_21 := review .obligation 2
theorem rule_e93747391600_21 (xs : List Item) :
    check_e93747391600_21 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_e93747391600_21 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_e93747391600_21 (List.replicate 2 .yes) = .clear := by decide
example : check_e93747391600_21 (List.replicate 2 .unknown) = .pending := by decide
example : check_e93747391600_21 (List.replicate 1 .no) = .wrongCount := by decide

/- 《杭州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964819a2242388
原文
第二十六条　建筑垃圾道路运输作业应当遵守下列规定：
（一）按照建筑垃圾处置核准文件要求及核定的时间、路线，装载、运输建筑垃圾；
（二）车辆保持密闭化运输，不得沿途滴漏、遗撒；
（三）车辆冲洗后方可离开施工现场，不得车轮带泥、车体挂泥上路行驶；
（四）不得超限超载运输；
（五）法律、法规的其他规定。
分项义务 · 「建筑垃圾道路运输作业应当遵守下列规定：」
-/
def check_e93747391600_26 := review .obligation 5
theorem rule_e93747391600_26 (xs : List Item) :
    check_e93747391600_26 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_e93747391600_26 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_e93747391600_26 (List.replicate 5 .yes) = .clear := by decide
example : check_e93747391600_26 (List.replicate 5 .unknown) = .pending := by decide
example : check_e93747391600_26 (List.replicate 4 .no) = .wrongCount := by decide

/- 《杭州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964819a2242388
原文
第二十七条　建筑垃圾水路运输作业应当遵守下列规定：
（一）装载建筑垃圾处置核准文件确定的建筑垃圾；
（二）货舱保持覆盖，不得沿途滴漏、遗撒；
（三）运输至建筑垃圾处置核准文件确定的利用处置场所；
（四）法律、法规的其他规定。
分项义务 · 「建筑垃圾水路运输作业应当遵守下列规定：」
-/
def check_e93747391600_27 := review .obligation 4
theorem rule_e93747391600_27 (xs : List Item) :
    check_e93747391600_27 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_e93747391600_27 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_e93747391600_27 (List.replicate 4 .yes) = .clear := by decide
example : check_e93747391600_27 (List.replicate 4 .unknown) = .pending := by decide
example : check_e93747391600_27 (List.replicate 3 .no) = .wrongCount := by decide

/- 《杭州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964819a2242388
原文
第二十八条　施工单位采用管道输送方式运输工程渣土或者工程泥浆的，应当遵守下列规定：
（一）运输至建筑垃圾处置核准文件确定的利用处置场所；
（二）做好输送管道和配套设施的日常运营维护，不得沿途滴漏、污染河道水体等；
（三）法律、法规的其他规定。
采用管道输送方式依法需要取得环境卫生、河道、市政、城市绿化等部门批准的，由环境卫生主管部门协调相关部门实行一次收文、联合办理、一次办结。
分项义务 · 「施工单位采用管道输送方式运输工程渣土或者工程泥浆的，应当遵守下列规定：」
-/
def check_e93747391600_28 := review .obligation 3
theorem rule_e93747391600_28 (xs : List Item) :
    check_e93747391600_28 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_e93747391600_28 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_e93747391600_28 (List.replicate 3 .yes) = .clear := by decide
example : check_e93747391600_28 (List.replicate 3 .unknown) = .pending := by decide
example : check_e93747391600_28 (List.replicate 2 .no) = .wrongCount := by decide

/- 《杭州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964819a2242388
原文
第三十条　建筑垃圾中转场地、利用处置场所的经营单位应当遵守下列规定：
（一）按照建筑垃圾处置核准文件确定的种类和数量接收、处置建筑垃圾；
（二）采取扬尘污染、水污染防控措施，保持场区、出入口、通行道路、附属设施以及周边环境整洁；
（三）按照规定在出口设置车辆冲洗设施并确保正常使用，安排现场管理人员对进出场运输车辆进行指挥，引导其有序进场、倾卸以及出场；
（四）落实环境保护和安全生产主体责任；
（五）法律、法规的其他规定。
分项义务 · 「建筑垃圾中转场地、利用处置场所的经营单位应当遵守下列规定：」
-/
def check_e93747391600_30 := review .obligation 5
theorem rule_e93747391600_30 (xs : List Item) :
    check_e93747391600_30 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_e93747391600_30 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_e93747391600_30 (List.replicate 5 .yes) = .clear := by decide
example : check_e93747391600_30 (List.replicate 5 .unknown) = .pending := by decide
example : check_e93747391600_30 (List.replicate 4 .no) = .wrongCount := by decide

/- 《杭州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964819a2242388
原文
第三十一条　采用堆填或者填埋方式处置建筑垃圾的，除遵守本条例第三十条规定外，还应当遵守下列规定：
（一）按照相关技术规范和标准作业，达到设计标高后，及时封场复绿；
（二）根据设计在堆体内设置集水排水设施，并根据作业情况完善防洪排涝工程措施；
（三）按照规定组织开展堆体和坝体的沉降、位移、含水量等指标监测和安全稳定性评估。
分项义务 · 「采用堆填或者填埋方式处置建筑垃圾的，除遵守本条例第三十条规定外，还应当遵守下列规定：」
-/
def check_e93747391600_31 := review .obligation 3
theorem rule_e93747391600_31 (xs : List Item) :
    check_e93747391600_31 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_e93747391600_31 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_e93747391600_31 (List.replicate 3 .yes) = .clear := by decide
example : check_e93747391600_31 (List.replicate 3 .unknown) = .pending := by decide
example : check_e93747391600_31 (List.replicate 2 .no) = .wrongCount := by decide

/- 《杭州市户外广告设施和招牌指示牌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed59be2d1c
原文
第十九条　因举办各类展销会、订货会、交易会、开业庆典等活动需要设置临时性大型户外广告设施的，举办人应当在活动举办十日前向所在地的区市容环卫主管部门提出申请，办理行政许可手续，申请时应当提交下列材料：
（一）按照要求填写的临时性大型户外广告设施设置申请表；
（二）营业执照或者其他证明主体资格合法有效的文件；
（三）临时性户外广告设施设置形式和范围的书面说明；
（四）法律、法规规定的其他应当提供的材料。
设置其他临时性户外广告设施的，设置前应当报区市容环卫主管部门备案。
分项义务 · 「因举办各类展销会、订货会、交易会、开业庆典等活动需要设置临时性大型户外广告设施的，举办人应当在活动举办十日前向所在地的区市容环卫主管部门提出申请，办理行政许可手续，申请时应当提交下列材料：」
-/
def check_614877fca674_19 := review .obligation 4
theorem rule_614877fca674_19 (xs : List Item) :
    check_614877fca674_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_614877fca674_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_614877fca674_19 (List.replicate 4 .yes) = .clear := by decide
example : check_614877fca674_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_614877fca674_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《杭州市户外广告设施和招牌指示牌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed59be2d1c
原文
第二十三条　设置户外广告设施和招牌、指示牌应当遵守下列规定：
（一）符合户外广告设施和招牌、指示牌设置规划要求；
（二）符合户外广告设施和招牌、指示牌设置技术规范要求；
（三）与城市夜景灯光设置相结合；
（四）在城市道路、公共广场上设置的户外广告设施应当与公交服务亭（公共候车亭、公共自行车亭）、报刊亭、路灯杆、交通标志杆等公共设施进行整合；
（五）严格执行有关安全技术规范和标准，保障施工安全和设施牢固；
（六）符合节能和环保要求。
大型户外广告设施上应当标明市容环卫主管部门的许可文件号。
禁止利用横幅、直幅、条幅进行商业广告宣传。
分项义务 · 「设置户外广告设施和招牌、指示牌应当遵守下列规定：」
-/
def check_614877fca674_23 := review .obligation 6
theorem rule_614877fca674_23 (xs : List Item) :
    check_614877fca674_23 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_614877fca674_23 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_614877fca674_23 (List.replicate 6 .yes) = .clear := by decide
example : check_614877fca674_23 (List.replicate 6 .unknown) = .pending := by decide
example : check_614877fca674_23 (List.replicate 5 .no) = .wrongCount := by decide

/- 《杭州市户外广告设施和招牌指示牌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed59be2d1c
原文
第二十四条　设置招牌、指示牌除应当遵守本条例第二十三条第一款规定外，还应当遵守下列规定：
（一）仅限于标明本单位的名称、联系方式、地址、标识，不得推介产品、发布经营服务信息；
（二）不得妨碍建筑物日照、采光、通风、消防以及结构安全；
（三）在建（构）筑物外立面设置的招牌、指示牌，应当与建（构）筑物本身及相邻招牌、指示牌的高度、形式、造型、规格、色彩等相协调；
（四）多个单位共用一个场所或者一个建筑物内有多个单位的，设置招牌、指示牌应当由该场所或者建筑物的所有人或者管理人整体规划设计、制作。
分项义务 · 「设置招牌、指示牌除应当遵守本条例第二十三条第一款规定外，还应当遵守下列规定：」
-/
def check_614877fca674_24 := review .obligation 4
theorem rule_614877fca674_24 (xs : List Item) :
    check_614877fca674_24 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_614877fca674_24 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_614877fca674_24 (List.replicate 4 .yes) = .clear := by decide
example : check_614877fca674_24 (List.replicate 4 .unknown) = .pending := by decide
example : check_614877fca674_24 (List.replicate 3 .no) = .wrongCount := by decide

/- 《杭州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c87d4e68705f
原文
第二十六条　经鉴定为危险房屋的，区、县（市）住房城乡建设主管部门收到房屋安全鉴定报告后，应当在规定时间内向房屋使用安全责任人发出督促解危通知书，提出对危险房屋的处理意见和解危期限，同时书面告知乡镇人民政府或者街道办事处和同级相关部门。
有下列情形之一的，督促解危通知书应当提出立即停止使用的意见：
（一）房屋安全鉴定报告提出停止使用或者拆除意见的；
（二）用于生产经营、公益事业、出租或者人员集聚的房屋被鉴定为危险房屋的。
督促解危通知书提出立即停止使用意见的，区、县（市）住房城乡建设主管部门应当同时提请本级人民政府按照规定采取应急处置措施。
列举情形之一 · 「有下列情形之一的，督促解危通知书应当提出立即停止使用的意见：」
-/
def check_f55caa1537d5_26 := review .alternative 2
theorem rule_f55caa1537d5_26 (xs : List Item) :
    check_f55caa1537d5_26 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_f55caa1537d5_26 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_f55caa1537d5_26 (List.replicate 2 .no) = .clear := by decide
example : check_f55caa1537d5_26 (List.replicate 2 .unknown) = .pending := by decide
example : check_f55caa1537d5_26 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《杭州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019449caa21672ff
原文
第十七条　有下列情形之一的，项目单位应当在初步设计批复前，重新报请原审批机关批准项目可行性研究报告：
（一）投资概算超过经批准的可行性研究报告提出的投资估算百分之十的；
（二）项目单位、建设性质、建设规模、建设内容、技术方案等发生重大变更的；
（三）项目建设地点发生重大变更，其用地预审与选址意见书重新报批的。
初步设计批复后，原则上不予调整可行性研究报告；确需调整的，应当有充分、合理的理由并接受审批机关重新审查。
列举情形之一 · 「有下列情形之一的，项目单位应当在初步设计批复前，重新报请原审批机关批准项目可行性研究报告：」
-/
def check_97a4c46834ed_17 := review .alternative 3
theorem rule_97a4c46834ed_17 (xs : List Item) :
    check_97a4c46834ed_17 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_97a4c46834ed_17 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_97a4c46834ed_17 (List.replicate 3 .no) = .clear := by decide
example : check_97a4c46834ed_17 (List.replicate 3 .unknown) = .pending := by decide
example : check_97a4c46834ed_17 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《杭州市数字贸易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cabed9d319b
原文
第二条　本市行政区域内促进数字贸易发展相关工作，适用本条例。
本条例所称数字贸易，是指以数据资源为关键要素、数字服务为核心、数字订购或者数字交付为主要特征的对外贸易活动。其中，数字交付贸易包括数字技术贸易、数字服务贸易、数字产品贸易和数据贸易等，数字订购贸易包括跨境电子商务活动等。
地域和事项 · 「本市行政区域内促进数字贸易发展相关工作，适用本条例。」
-/
def domain_eb661f87f076_2 : Domain := ⟨"浙江省", "杭州市", "促进数字贸易发展相关工作", false⟩
def check_eb661f87f076_2 := route domain_eb661f87f076_2
theorem rule_eb661f87f076_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_eb661f87f076_2 p c fact other = .included ↔ territory domain_eb661f87f076_2 p c ∧
    fact domain_eb661f87f076_2.subject = .yes ∧ (domain_eb661f87f076_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_eb661f87f076_2 p c fact other
example : check_eb661f87f076_2 "浙江省" "杭州市" (fun _ => .yes) .no = .included := by decide
example : check_eb661f87f076_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_eb661f87f076_2 "浙江省" "杭州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《杭州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5fe61cd32456
原文
第二条　本市行政区域内的文明行为促进工作，适用本条例。
地域和事项 · 「本市行政区域内的文明行为促进工作，适用本条例。」
-/
def domain_6f77528500ac_2 : Domain := ⟨"浙江省", "杭州市", "的文明行为促进工作", false⟩
def check_6f77528500ac_2 := route domain_6f77528500ac_2
theorem rule_6f77528500ac_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6f77528500ac_2 p c fact other = .included ↔ territory domain_6f77528500ac_2 p c ∧
    fact domain_6f77528500ac_2.subject = .yes ∧ (domain_6f77528500ac_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6f77528500ac_2 p c fact other
example : check_6f77528500ac_2 "浙江省" "杭州市" (fun _ => .yes) .no = .included := by decide
example : check_6f77528500ac_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6f77528500ac_2 "浙江省" "杭州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《杭州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5fe61cd32456
原文
第四条　市和区、县（市）精神文明建设委员会统一领导本区域内的文明行为促进工作。
市和区、县（市）精神文明建设工作指导机构具体负责本区域内的文明行为促进工作，履行下列职责：
（一）制定文明行为促进工作相关规划和计划；
（二）指导、协调相关单位开展文明行为促进工作；
（三）督促、检查文明行为促进工作落实情况；
（四）受理并按照规定办理有关建议、投诉；
（五）定期评估和通报本条例的实施情况。
市和区、县（市）人民政府有关部门应当明确责任、积极配合，在各自职责范围内做好文明行为促进工作。
分项义务 · 「市和区、县（市）精神文明建设工作指导机构具体负责本区域内的文明行为促进工作，履行下列职责：」
-/
def check_6f77528500ac_4 := review .obligation 5
theorem rule_6f77528500ac_4 (xs : List Item) :
    check_6f77528500ac_4 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_6f77528500ac_4 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_6f77528500ac_4 (List.replicate 5 .yes) = .clear := by decide
example : check_6f77528500ac_4 (List.replicate 5 .unknown) = .pending := by decide
example : check_6f77528500ac_4 (List.replicate 4 .no) = .wrongCount := by decide

/- 《杭州市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65
原文
第二条　本市行政区域内旅游资源的保护和开发，旅游业发展的促进，旅游经营活动和旅游者的旅游活动以及相关的监督管理，适用本条例。
本条例所称的旅游业，是指利用旅游资源，为旅游者提供观光游览、休闲度假、文化体验、商务会展以及吃、住、行、游、购、娱等服务的综合性产业。
本条例所称的旅游资源，是指可以为旅游业开发利用，具有经济效益、社会效益和环境效益的自然资源、历史人文资源和其他资源。
地域和事项 · 「本市行政区域内旅游资源的保护和开发，旅游业发展的促进，旅游经营活动和旅游者的旅游活动以及相关的监督管理，适用本条例。」
-/
def domain_03816d55ea45_2 : Domain := ⟨"浙江省", "杭州市", "旅游资源的保护和开发，旅游业发展的促进，旅游经营活动和旅游者的旅游活动以及相关的监督管理", false⟩
def check_03816d55ea45_2 := route domain_03816d55ea45_2
theorem rule_03816d55ea45_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_03816d55ea45_2 p c fact other = .included ↔ territory domain_03816d55ea45_2 p c ∧
    fact domain_03816d55ea45_2.subject = .yes ∧ (domain_03816d55ea45_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_03816d55ea45_2 p c fact other
example : check_03816d55ea45_2 "浙江省" "杭州市" (fun _ => .yes) .no = .included := by decide
example : check_03816d55ea45_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_03816d55ea45_2 "浙江省" "杭州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《杭州市智能网联车辆测试与应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cb63eb53200
原文
第二十九条　智能网联车辆测试主体、应用主体有下列情形之一的，由市经济和信息化主管部门责令暂停相关道路测试、创新应用活动并限期整改：
（一）未按照规定将相关数据上传至市智能网联车辆测试与应用管理服务平台的；
（二）技术能力、车辆或者紧急接管能力等发生变化，不再符合经确认的安全性自我声明的；
（三）未按照经确认的安全性自我声明载明的时间、路段、区域和项目等开展相关道路测试、创新应用活动的；
（四）未按照要求放置智能网联车辆临时行驶车号牌或者车辆识别标牌的；
（五）对智能网联车辆进行软件升级、硬件变更，未按照规定报告的；
（六）违反载人、载货有关规定的；
（七）智能网联车辆发生故障、违法行为或者交通事故，未按照规定及时采取相应措施的；
（八）未按照规定传输和保存车辆故障、事故信息，或者未提交分析报告的；
（九）智能网联车辆存在重大软件、硬件系统性缺陷，或者经过道路测试证明不符合要求的；
（十）发生网络安全或者数据安全事故的；
（十一）法律、法规规定其他应当暂停道路测试、创新应用活动的。
市经济和信息化主管部门责令智能网联车辆测试主体、应用主体暂停相关道路测试、创新应用活动的，应当及时告知道路测试、创新应用活动所在地的区、县（市）人民政府。
智能网联车辆测试主体、应用主体按照要求完成整改后，方可恢复相关道路测试、创新应用活动。
列举情形之一 · 「智能网联车辆测试主体、应用主体有下列情形之一的，由市经济和信息化主管部门责令暂停相关道路测试、创新应用活动并限期整改：」
-/
def check_c16ee67cd9bd_29 := review .alternative 11
theorem rule_c16ee67cd9bd_29 (xs : List Item) :
    check_c16ee67cd9bd_29 xs = .matched ↔ xs.length = 11 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 11 xs
example : check_c16ee67cd9bd_29 (.yes :: List.replicate 10 .unknown) = .matched := by decide
example : check_c16ee67cd9bd_29 (List.replicate 11 .no) = .clear := by decide
example : check_c16ee67cd9bd_29 (List.replicate 11 .unknown) = .pending := by decide
example : check_c16ee67cd9bd_29 (List.replicate 10 .yes) = .wrongCount := by decide

/- 《杭州市智能网联车辆测试与应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2cb63eb53200
原文
第三十条　智能网联车辆测试主体、应用主体有下列情形之一的，由市经济和信息化主管部门责令终止相关道路测试、创新应用活动，存在违法行为的，由有关主管部门依法处理：
（一）道路测试或者创新应用活动被责令暂停后，拒不整改或者经整改仍不符合要求的；
（二）隐瞒有关情况或者提供虚假材料申请安全性自我声明确认的；
（三）道路测试、创新应用期间发生造成人员重伤、死亡等严重情形的交通事故，并承担主要或者全部责任的；
（四）安全性自我声明未经确认或者未取得临时行驶车号牌、车辆识别标牌擅自开展相关活动的；
（五）对国家安全、公共安全造成危害，或者存在重大安全风险的；
（六）法律、法规规定其他应当终止道路测试、创新应用活动的。
市经济和信息化主管部门责令智能网联车辆测试主体、应用主体终止相关道路测试、创新应用活动的，应当及时告知道路测试、创新应用活动所在地的区、县（市）人民政府。
列举情形之一 · 「智能网联车辆测试主体、应用主体有下列情形之一的，由市经济和信息化主管部门责令终止相关道路测试、创新应用活动，存在违法行为的，由有关主管部门依法处理：」
-/
def check_c16ee67cd9bd_30 := review .alternative 6
theorem rule_c16ee67cd9bd_30 (xs : List Item) :
    check_c16ee67cd9bd_30 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_c16ee67cd9bd_30 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_c16ee67cd9bd_30 (List.replicate 6 .no) = .clear := by decide
example : check_c16ee67cd9bd_30 (List.replicate 6 .unknown) = .pending := by decide
example : check_c16ee67cd9bd_30 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《杭州市档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eca1eb2c59
原文
第二十二条　公民、法人和其他组织持合法有效证明可以利用已经开放的档案。
需利用未开放档案的，须经国家档案馆同意。
公民、法人和其他组织利用档案时，应当遵守下列规定：
（一）不得涂改、伪造、损毁、丢失档案；
（二）不得泄露保密内容；
（三）未经档案馆或档案所有者同意，不得抄录、复制档案；
（四）公布、利用涉及在知识产权保护期限内的知识产权档案的，应当征得知识产权所有者的同意；
（五）其他有关法律、法规的规定。
分项义务 · 「公民、法人和其他组织利用档案时，应当遵守下列规定：」
-/
def check_36b6f5904303_22 := review .obligation 5
theorem rule_36b6f5904303_22 (xs : List Item) :
    check_36b6f5904303_22 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_36b6f5904303_22 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_36b6f5904303_22 (List.replicate 5 .yes) = .clear := by decide
example : check_36b6f5904303_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_36b6f5904303_22 (List.replicate 4 .no) = .wrongCount := by decide

/- 《杭州市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd6b9b3e6d
原文
第二十九条　有下列情形之一的，法律援助机构可以先决定提供法律援助，再进行审查：
(一)距时效期间或者法定期限届满不足七日，需要及时提起诉讼或者申请仲裁、行政复议的；
(二)需要立即申请财产保全、证据保全或者先予执行的；
(三)其他紧急或者特殊情况。
先行提供法律援助的，受援人应当在法律援助机构确定的期限内补交规定的申请材料。法律援助机构经审查认为受援人不符合法律援助条件的，应当终止法律援助，并依据本条例第三十七条第二款的规定办理。
列举情形之一 · 「有下列情形之一的，法律援助机构可以先决定提供法律援助，再进行审查：」
-/
def check_d8f27f9cc890_29 := review .alternative 3
theorem rule_d8f27f9cc890_29 (xs : List Item) :
    check_d8f27f9cc890_29 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_d8f27f9cc890_29 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_d8f27f9cc890_29 (List.replicate 3 .no) = .clear := by decide
example : check_d8f27f9cc890_29 (List.replicate 3 .unknown) = .pending := by decide
example : check_d8f27f9cc890_29 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《杭州市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd6b9b3e6d
原文
第三十七条　有下列情形之一的，应当终止法律援助：
（一）受援人不再符合法律援助经济困难标准的；
（二）案件依法终止办理或者被撤销的；
（三）受援人自行委托其他代理人或者辩护人的；
（四）受援人要求终止法律援助的；
（五）受援人利用法律援助从事违法活动的；
（六）受援人故意隐瞒与案件有关的重要事实或者提供虚假证据的；
（七）法律、法规规定应当终止的其他情形。
有上述情形的，法律援助人员应当向法律援助机构报告。法律援助机构经审查核实，决定终止法律援助的，应当制作终止法律援助决定书，并发送受援人，同时函告法律援助人员所在机构和有关单位。法律援助人员所在机构应当与受援人解除法律援助协议。
受援人对法律援助机构终止法律援助的决定有异议的，依据本条例第三十条的规定办理。
列举情形之一 · 「有下列情形之一的，应当终止法律援助：」
-/
def check_d8f27f9cc890_37 := review .alternative 7
theorem rule_d8f27f9cc890_37 (xs : List Item) :
    check_d8f27f9cc890_37 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_d8f27f9cc890_37 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_d8f27f9cc890_37 (List.replicate 7 .no) = .clear := by decide
example : check_d8f27f9cc890_37 (List.replicate 7 .unknown) = .pending := by decide
example : check_d8f27f9cc890_37 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《杭州市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd6b9b3e6d
原文
第三十九条　法律援助机构负责审查和批准法律援助申请的工作人员有下列情形之一的，应当自行回避，法律援助申请人也有权申请他们回避：
（一）是所申请事项的当事人或者当事人的近亲属；
（二）与所申请事项有直接利害关系，可能影响公正办理该申请的。
负责审查和批准法律援助申请的工作人员的回避，由法律援助机构负责人决定。
法律援助申请人申请回避的，法律援助机构负责人应当在收到申请之日起三个工作日内作出决定。申请人对决定不服的，可以在收到决定时申请复议一次。对复议申请，法律援助机构负责人应当在三个工作日内作出复议决定。
列举情形之一 · 「法律援助机构负责审查和批准法律援助申请的工作人员有下列情形之一的，应当自行回避，法律援助申请人也有权申请他们回避：」
-/
def check_d8f27f9cc890_39 := review .alternative 2
theorem rule_d8f27f9cc890_39 (xs : List Item) :
    check_d8f27f9cc890_39 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_d8f27f9cc890_39 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_d8f27f9cc890_39 (List.replicate 2 .no) = .clear := by decide
example : check_d8f27f9cc890_39 (List.replicate 2 .unknown) = .pending := by decide
example : check_d8f27f9cc890_39 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《杭州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187e593b1604e91
原文
第十六条　湿地管护责任单位应当履行下列义务：
（一）协助有关部门实施湿地资源调查、监测工作；
（二）制定并实施与湿地保护有关的各项管理制度和应急预案；
（三）依法进行湿地合理利用，配合开展湿地生态修复工作；
（四）开展湿地保护宣传教育和科学知识普及工作；
（五）组织巡护管理，及时劝阻、报告破坏湿地的违法行为，并配合湿地保护执法工作；
（六）其他与湿地保护、利用、修复等相关的义务。
分项义务 · 「湿地管护责任单位应当履行下列义务：」
-/
def check_c2bb5514f5c1_16 := review .obligation 6
theorem rule_c2bb5514f5c1_16 (xs : List Item) :
    check_c2bb5514f5c1_16 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_c2bb5514f5c1_16 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_c2bb5514f5c1_16 (List.replicate 6 .yes) = .clear := by decide
example : check_c2bb5514f5c1_16 (List.replicate 6 .unknown) = .pending := by decide
example : check_c2bb5514f5c1_16 (List.replicate 5 .no) = .wrongCount := by decide

/- 《杭州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de150fa0e2d1e
原文
第二条　本市行政区域内燃气发展规划与应急保障、燃气经营服务与燃气使用、燃气设施保护与安全管理及相关监督管理工作，适用本条例。
地域和事项 · 「本市行政区域内燃气发展规划与应急保障、燃气经营服务与燃气使用、燃气设施保护与安全管理及相关监督管理工作，适用本条例。」
-/
def domain_3538b5e4481e_2 : Domain := ⟨"浙江省", "杭州市", "燃气发展规划与应急保障、燃气经营服务与燃气使用、燃气设施保护与安全管理及相关监督管理工作", false⟩
def check_3538b5e4481e_2 := route domain_3538b5e4481e_2
theorem rule_3538b5e4481e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3538b5e4481e_2 p c fact other = .included ↔ territory domain_3538b5e4481e_2 p c ∧
    fact domain_3538b5e4481e_2.subject = .yes ∧ (domain_3538b5e4481e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3538b5e4481e_2 p c fact other
example : check_3538b5e4481e_2 "浙江省" "杭州市" (fun _ => .yes) .no = .included := by decide
example : check_3538b5e4481e_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3538b5e4481e_2 "浙江省" "杭州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文
第二十四条　业主委员会是业主大会的执行机构，履行下列职责：
（一）召集业主大会会议，制作、保存业主大会会议记录；
（二）按照业主大会议事规则的约定报告业主委员会履职情况；
（三）拟定物业服务人选聘、续聘、解聘方案并提请业主大会决定，根据业主大会的决定代表业主与物业服务人订立、解除物业服务合同，监督和协助物业服务人履行物业服务合同；
（四）拟定共有部分以及共有收入的使用、管理方案，提请业主大会决定；
（五）监督管理规约的执行；
（六）调解因物业使用、维护和管理产生的纠纷；
（七）法律、法规规定和业主大会赋予的其他职责。
分项义务 · 「业主委员会是业主大会的执行机构，履行下列职责：」
-/
def check_2b7f3803d975_24 := review .obligation 7
theorem rule_2b7f3803d975_24 (xs : List Item) :
    check_2b7f3803d975_24 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_2b7f3803d975_24 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_2b7f3803d975_24 (List.replicate 7 .yes) = .clear := by decide
example : check_2b7f3803d975_24 (List.replicate 7 .unknown) = .pending := by decide
example : check_2b7f3803d975_24 (List.replicate 6 .no) = .wrongCount := by decide

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文
第三十一条　业主委员会成员、候补成员不得有下列行为：
（一）挪用、侵占业主共有财产；
（二）索取、非法收受建设单位、物业服务人或者其他利害关系人提供的利益、报酬，或者利用职务之便要求物业服务人减免物业费等相关费用；
（三）泄露业主个人信息或者将业主个人信息用于与物业管理无关的活动；
（四）伪造或者指使他人伪造业主的选票、表决票、书面委托书或者业主签名，冒充业主或者指使他人冒充业主进行电子投票；
（五）不妥善保管会计凭证、会计账簿、财务会计报告等会计资料，伪造、变造、隐匿、故意销毁会计资料或者不按照规定提供、移交会计资料；
（六）不按照规定刻制、使用、移交业主大会或者业主委员会印章；
（七）损害业主共同利益或者不正当履行职责的其他行为。
业主委员会成员、候补成员有前款规定行为之一或者不再具备业主大会议事规则约定的资格条件的，除已依照本条例规定自行终止职务的外，百分之二十以上业主可以提议业主大会罢免其职务，业主委员会也可以按照业主大会议事规则的约定提议业主大会罢免其职务。
被提出罢免的业主委员会成员、候补成员有权向业主大会提出申辩意见。业主委员会成员、候补成员向业主大会提出申辩意见的，业主大会应当在听取申辩意见后作出决定。
分项禁止 · 「业主委员会成员、候补成员不得有下列行为：」
-/
def check_2b7f3803d975_31 := review .prohibition 7
theorem rule_2b7f3803d975_31 (xs : List Item) :
    check_2b7f3803d975_31 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_2b7f3803d975_31 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_2b7f3803d975_31 (List.replicate 7 .no) = .clear := by decide
example : check_2b7f3803d975_31 (List.replicate 7 .unknown) = .pending := by decide
example : check_2b7f3803d975_31 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文
第三十七条　有下列情形之一的，业主委员会应当委托专业机构对共有收入的收支情况和业主大会、业主委员会运行经费的使用情况等进行审计：
（一）业主委员会任期届满的；
（二）业主委员会主任或者负责财务管理的业主委员会成员在任期内职务终止的；
（三）管理规约、业主大会议事规则约定的其他情形。
业主委员会任期届满或者在任期内终止的，应当由新一届业主委员会委托审计；新一届业主委员会尚未产生的，由物业管理委员会委托审计；业主委员会、物业管理委员会拒绝委托审计的，居民委员会可以代为委托。
审计结果应当向全体业主公布，审计费用可以在共有收入中列支。
列举情形之一 · 「有下列情形之一的，业主委员会应当委托专业机构对共有收入的收支情况和业主大会、业主委员会运行经费的使用情况等进行审计：」
-/
def check_2b7f3803d975_37 := review .alternative 3
theorem rule_2b7f3803d975_37 (xs : List Item) :
    check_2b7f3803d975_37 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_2b7f3803d975_37 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_2b7f3803d975_37 (List.replicate 3 .no) = .clear := by decide
example : check_2b7f3803d975_37 (List.replicate 3 .unknown) = .pending := by decide
example : check_2b7f3803d975_37 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文
第三十八条　有下列情形之一的，所在地的街道办事处、乡镇人民政府应当及时组建物业管理委员会，区、县（市）房产主管部门应当予以指导，并会同民政部门对物业管理委员会成员开展相关培训：
（一）新交付物业项目尚不具备召开首次业主大会会议条件的；
（二）新交付物业项目具备召开首次业主大会会议条件但是尚未成立业主大会的；
（三）业主委员会任期届满需要换届选举的；
（四）业主委员会因缺额、被罢免等原因在任期内终止需要重新选举的；
（五）已经划分物业管理区域但是尚未实施物业管理的建成居住区需要实施物业管理的。
列举情形之一 · 「有下列情形之一的，所在地的街道办事处、乡镇人民政府应当及时组建物业管理委员会，区、县（市）房产主管部门应当予以指导，并会同民政部门对物业管理委员会成员开展相关培训：」
-/
def check_2b7f3803d975_38 := review .alternative 5
theorem rule_2b7f3803d975_38 (xs : List Item) :
    check_2b7f3803d975_38 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_2b7f3803d975_38 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_2b7f3803d975_38 (List.replicate 5 .no) = .clear := by decide
example : check_2b7f3803d975_38 (List.replicate 5 .unknown) = .pending := by decide
example : check_2b7f3803d975_38 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文
第五十三条　因职工最低工资标准调整或者其他物业服务成本发生较大变化等原因，需要调整物业服务收费标准的，应当遵守下列规定：
（一）物业服务人委托专业机构对上一年度本物业服务项目的经营情况进行审计，并将审计报告提交业主委员会；
（二）物业服务人拟定收费标准调整方案，包括调整范围和理由，提交业主委员会；
（三）业主委员会将审计报告、收费标准调整方案公示三十日以上；
（四）业主委员会将调整方案提交业主大会决定。
物业服务人应当将物业收费标准的调整事项和结果及时报告所在地的街道办事处、乡镇人民政府和相关的居民委员会。
分项义务 · 「因职工最低工资标准调整或者其他物业服务成本发生较大变化等原因，需要调整物业服务收费标准的，应当遵守下列规定：」
-/
def check_2b7f3803d975_53 := review .obligation 4
theorem rule_2b7f3803d975_53 (xs : List Item) :
    check_2b7f3803d975_53 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_2b7f3803d975_53 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_2b7f3803d975_53 (List.replicate 4 .yes) = .clear := by decide
example : check_2b7f3803d975_53 (List.replicate 4 .unknown) = .pending := by decide
example : check_2b7f3803d975_53 (List.replicate 3 .no) = .wrongCount := by decide

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文
第六十一条　业主、非业主使用人应当遵守法律、法规、规章及临时管理规约、管理规约，按照规划用途合理、安全地使用物业。
业主、非业主使用人、物业服务人不得实施下列行为：
（一）违法拆除、变动建筑主体或者承重结构；
（二）将无防水要求的房间或者阳台改为卫生间、厨房，或者将卫生间改在下层住户的卧室、起居室（厅）、书房和厨房的上方；
（三）违法搭建、改建建筑物、构筑物，违法挖掘房屋地下空间，或者违法改变建筑物外立面；
（四）擅自改变房屋用途或者将配套设施挪作他用；
（五）擅自占用公共用地；
（六）违法饲养动物或者不履行饲养人义务，严重影响其他业主生活；
（七）违反生活垃圾分类管理规定投放垃圾；
（八）从建筑物中抛掷物品；
（九）损坏、挪用或者擅自拆除、停用消防设施、器材，埋压、圈占、遮挡消火栓，占用防火间距，占用、堵塞、封闭疏散通道、安全出口、消防车通道、消防车登高场地；
（十）违反消防安全管理规定为电动汽车、电动摩托车、电动自行车充电；
（十一）法律、法规、规章和临时管理规约、管理规约禁止的其他行为。
发现前款行为的，业主有权投诉、举报；物业服务人应当进行劝阻、制止，必要时应当向相关主管部门报告，相关主管部门应当依法及时处理。
对违法占用、堵塞、封闭疏散通道、安全出口、消防车通道、消防车登高场地的，物业服务人还可以按照物业服务合同、临时管理规约、管理规约的约定予以清理。
分项禁止 · 「业主、非业主使用人、物业服务人不得实施下列行为：」
-/
def check_2b7f3803d975_61 := review .prohibition 11
theorem rule_2b7f3803d975_61 (xs : List Item) :
    check_2b7f3803d975_61 xs = .prohibited ↔ xs.length = 11 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 11 xs
example : check_2b7f3803d975_61 (.yes :: List.replicate 10 .unknown) = .prohibited := by decide
example : check_2b7f3803d975_61 (List.replicate 11 .no) = .clear := by decide
example : check_2b7f3803d975_61 (List.replicate 11 .unknown) = .pending := by decide
example : check_2b7f3803d975_61 (List.replicate 10 .yes) = .wrongCount := by decide

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文
第六十三条　物业管理区域内规划用于停放机动车的车位、车库应当首先满足业主的需要。
占用物业管理区域内业主共有的道路或者其他场地停放机动车、非机动车的，应当遵守下列规定：
（一）业主大会成立前，车辆停放管理制度由物业管理委员会组织制定；尚未成立物业管理委员会的，由物业服务人在街道办事处、乡镇人民政府指导下制定；
（二）业主大会成立后，相关管理制度由业主大会制定；
（三）对车辆停放收费的，应当确定收费标准。
利用人民防空工程停放机动车、非机动车的，应当遵守《中华人民共和国人民防空法》等法律、法规、规章的规定。
分项义务 · 「占用物业管理区域内业主共有的道路或者其他场地停放机动车、非机动车的，应当遵守下列规定：」
-/
def check_2b7f3803d975_63 := review .obligation 3
theorem rule_2b7f3803d975_63 (xs : List Item) :
    check_2b7f3803d975_63 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_2b7f3803d975_63 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_2b7f3803d975_63 (List.replicate 3 .yes) = .clear := by decide
example : check_2b7f3803d975_63 (List.replicate 3 .unknown) = .pending := by decide
example : check_2b7f3803d975_63 (List.replicate 2 .no) = .wrongCount := by decide

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文
第七十四条　市房产主管部门负责本市行政区域内物业管理活动的监督管理，履行下列职责：
（一）制定本市物业管理相关政策；
（二）建立和完善物业服务信用管理制度，对本市物业服务行业进行监督管理；
（三）建立、维护本市物业管理信息网络系统；
（四）负责本市物业专项维修资金的归集和使用管理，建立年度公布及日常查询制度，接受业主监督；
（五）制定管理规约、业主大会议事规则、物业服务合同等示范文本；
（六）指导和监督本市物业管理协会开展行业自律和服务工作；
（七）法律、法规、规章规定的其他职责。
市房产主管部门应当督促区、县（市）房产主管部门支持、指导街道办事处、乡镇人民政府做好物业管理活动的监督管理。
分项义务 · 「市房产主管部门负责本市行政区域内物业管理活动的监督管理，履行下列职责：」
-/
def check_2b7f3803d975_74 := review .obligation 7
theorem rule_2b7f3803d975_74 (xs : List Item) :
    check_2b7f3803d975_74 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_2b7f3803d975_74 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_2b7f3803d975_74 (List.replicate 7 .yes) = .clear := by decide
example : check_2b7f3803d975_74 (List.replicate 7 .unknown) = .pending := by decide
example : check_2b7f3803d975_74 (List.replicate 6 .no) = .wrongCount := by decide

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文
第七十五条　区、县（市）房产主管部门负责本行政区域内物业管理活动的监督管理，履行下列职责：
（一）依法划定、调整物业管理区域；
（二）监督管理物业专项维修资金的归集、使用，建立年度公布及日常查询制度，接受业主监督；
（三）受理物业服务合同备案；
（四）依法对物业服务人和从业人员的物业服务活动进行监督管理；
（五）定期组织业主委员会成员、物业管理委员会成员、物业服务从业人员、居民委员会人员开展物业管理知识培训；
（六）法律、法规、规章规定的其他职责。
分项义务 · 「区、县（市）房产主管部门负责本行政区域内物业管理活动的监督管理，履行下列职责：」
-/
def check_2b7f3803d975_75 := review .obligation 6
theorem rule_2b7f3803d975_75 (xs : List Item) :
    check_2b7f3803d975_75 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_2b7f3803d975_75 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_2b7f3803d975_75 (List.replicate 6 .yes) = .clear := by decide
example : check_2b7f3803d975_75 (List.replicate 6 .unknown) = .pending := by decide
example : check_2b7f3803d975_75 (List.replicate 5 .no) = .wrongCount := by decide

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文
第七十七条　街道办事处、乡镇人民政府应当将物业管理活动纳入基层治理工作，根据需要建立物业管理联席会议等制度，落实人员、经费，履行下列职责：
（一）指导、监督、协助业主成立业主大会，指导、监督业主委员会换届选举，办理业主委员会备案手续，对相关人员进行培训；
（二）指导、监督业主大会、业主委员会履行职责；
（三）组建物业管理委员会并指导、监督其运行；
（四）监督物业承接查验；
（五）法律、法规、规章规定的其他职责。
居民委员会协助街道办事处、乡镇人民政府开展相关工作，向街道办事处、乡镇人民政府反映业主的意见、要求和提出建议。
分项义务 · 「街道办事处、乡镇人民政府应当将物业管理活动纳入基层治理工作，根据需要建立物业管理联席会议等制度，落实人员、经费，履行下列职责：」
-/
def check_2b7f3803d975_77 := review .obligation 5
theorem rule_2b7f3803d975_77 (xs : List Item) :
    check_2b7f3803d975_77 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_2b7f3803d975_77 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_2b7f3803d975_77 (List.replicate 5 .yes) = .clear := by decide
example : check_2b7f3803d975_77 (List.replicate 5 .unknown) = .pending := by decide
example : check_2b7f3803d975_77 (List.replicate 4 .no) = .wrongCount := by decide

/- 《杭州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bb405d84b28
原文
第四十条　生活垃圾收集、运输单位在作业时，应当遵守下列规定：
（一）作业车辆应当具备分类收贮生活垃圾的功能，或者按照分类后不同的生活垃圾类别，分别配置相应的作业车辆；
（二）作业车辆应当标示明显的分类收集、运输标志，并保持功能完好、外观整洁；
（三）收集、运输生活垃圾后，将生活垃圾收集容器复位，清扫作业场地；
（四）使用密闭的收集容器、运输工具收集、运输生活垃圾，不得在收集、运输过程中对生活垃圾进行敞开式压缩、分拣、转运；
（五）不得在运输过程中丢弃、遗撒生活垃圾；
（六）将生活垃圾运送至有关部门确定的处理场所。
分项义务 · 「生活垃圾收集、运输单位在作业时，应当遵守下列规定：」
-/
def check_29d522835563_40 := review .obligation 6
theorem rule_29d522835563_40 (xs : List Item) :
    check_29d522835563_40 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_29d522835563_40 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_29d522835563_40 (List.replicate 6 .yes) = .clear := by decide
example : check_29d522835563_40 (List.replicate 6 .unknown) = .pending := by decide
example : check_29d522835563_40 (List.replicate 5 .no) = .wrongCount := by decide

/- 《杭州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bb405d84b28
原文
第四十六条　生活垃圾处理单位应当遵守下列规定：
（一）按照有关规定接收生活垃圾；
（二）按照有关规定和技术标准分类处理生活垃圾；
（三）保持生活垃圾处理设施设备正常运行；
（四）处理过程中排放污水、废气、残渣等污染物，应当符合排污许可证的要求；
（五）按照国家规定安装使用监测设备，实时监测污染物的排放情况，将污染排放数据实时向社会公开；监测设备应当与所在地生态环境主管部门的监控设备联网；
（六）按照国家规定制定突发生态环境事件应急预案，并报生态环境等有关部门备案；
（七）法律、法规的其他规定。
分项义务 · 「生活垃圾处理单位应当遵守下列规定：」
-/
def check_29d522835563_46 := review .obligation 7
theorem rule_29d522835563_46 (xs : List Item) :
    check_29d522835563_46 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_29d522835563_46 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_29d522835563_46 (List.replicate 7 .yes) = .clear := by decide
example : check_29d522835563_46 (List.replicate 7 .unknown) = .pending := by decide
example : check_29d522835563_46 (List.replicate 6 .no) = .wrongCount := by decide

/- 《杭州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bb405d84b28
原文
第六十一条　相关行政主管部门履行下列职责：
（一）商务主管部门负责生活垃圾中可回收物回收的监管，制定可回收物回收规范，积极推广净菜上市和洁净农副产品进城，对商务领域执行国家有关禁止、限制使用不可降解塑料袋等一次性塑料制品规定和报告塑料袋等一次性塑料制品使用、回收情况实施监督管理；
（二）房产主管部门配合做好对物业服务人实施生活垃圾分类与减量工作的指导、监督；
（三）生态环境主管部门负责审批生活垃圾分类设施建设项目环境影响评价文件，监管污染物排放，指导和监督有害垃圾中危险废物的处理；
（四）发展和改革主管部门负责将生活垃圾处理设施建设纳入国民经济和社会发展规划，依法做好生活垃圾处理等重大项目的立项工作，做好生活垃圾处理成本监审工作，研究制定生活垃圾处理收费政策；
（五）规划和自然资源主管部门负责将环境卫生设施专项规划相关内容纳入国土空间规划，预留和控制相应的设施用地，保障生活垃圾分类设施建设用地；
（六）建设主管部门负责生活垃圾处理设施建设的监督管理；
（七）市场监督管理部门负责对执行国家有关禁止、限制生产、销售不可降解塑料袋等一次性塑料制品规定情况实施监督管理；
（八）财政部门负责制定支持生活垃圾分类与减量工作的财政政策，落实经费保障；
（九）文化旅游主管部门负责生活垃圾分类的公益宣传，引导媒体普及生活垃圾分类常识；
（十）教育主管部门负责将生活垃圾分类知识纳入教育内容，指导生活垃圾分类教育和实践等活动；
（十一）公安机关负责生活垃圾运输车辆的道路交通安全管理，依法查处利用生活垃圾加工食用油脂危害环境与人身健康等犯罪行为；
（十二）其他相关行政主管部门按照职责做好生活垃圾管理工作。
分项义务 · 「相关行政主管部门履行下列职责：」
-/
def check_29d522835563_61 := review .obligation 12
theorem rule_29d522835563_61 (xs : List Item) :
    check_29d522835563_61 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_29d522835563_61 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_29d522835563_61 (List.replicate 12 .yes) = .clear := by decide
example : check_29d522835563_61 (List.replicate 12 .unknown) = .pending := by decide
example : check_29d522835563_61 (List.replicate 11 .no) = .wrongCount := by decide

/- 《杭州市生活饮用水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1f7dfdade2e53
原文
第十三条　在饮用水源一级保护区内，除遵守本条例第十二条的规定外，还应当遵守下列规定：
（一）禁止新建、扩建、改建与供水设施和保护水源无关的建设项目，已建成的与供水设施和保护水源无关的建设项目，由县级以上人民政府责令拆除或者关闭；
（二）禁止向饮用水源水域排放污水；
（三）禁止设置码头；
（四）禁止设置油库和建立墓地；
（五）禁止从事畜禽等动物养殖和网箱养殖；
（六）禁止从事旅游、洗涤、游泳和其他可能污染饮用水源的活动；
（七）禁止与饮用水源保护无关的船舶停泊；
（八）禁止运输剧毒物品的车辆通行。
分项义务 · 「在饮用水源一级保护区内，除遵守本条例第十二条的规定外，还应当遵守下列规定：」
-/
def check_12a0eb08ee46_13 := review .obligation 8
theorem rule_12a0eb08ee46_13 (xs : List Item) :
    check_12a0eb08ee46_13 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_12a0eb08ee46_13 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_12a0eb08ee46_13 (List.replicate 8 .yes) = .clear := by decide
example : check_12a0eb08ee46_13 (List.replicate 8 .unknown) = .pending := by decide
example : check_12a0eb08ee46_13 (List.replicate 7 .no) = .wrongCount := by decide

/- 《杭州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a62ee6529b8
原文
第二条　本市行政区域内的电梯生产（包括设计、制造、安装、改造、修理）、经营、使用、维护保养、检验、检测和电梯安全的监督管理，适用本条例。
地域和事项 · 「本市行政区域内的电梯生产（包括设计、制造、安装、改造、修理）、经营、使用、维护保养、检验、检测和电梯安全的监督管理，适用本条例。」
-/
def domain_def53be66664_2 : Domain := ⟨"浙江省", "杭州市", "的电梯生产（包括设计、制造、安装、改造、修理）、经营、使用、维护保养、检验、检测和电梯安全的监督管理", false⟩
def check_def53be66664_2 := route domain_def53be66664_2
theorem rule_def53be66664_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_def53be66664_2 p c fact other = .included ↔ territory domain_def53be66664_2 p c ∧
    fact domain_def53be66664_2.subject = .yes ∧ (domain_def53be66664_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_def53be66664_2 p c fact other
example : check_def53be66664_2 "浙江省" "杭州市" (fun _ => .yes) .no = .included := by decide
example : check_def53be66664_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_def53be66664_2 "浙江省" "杭州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《杭州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a62ee6529b8
原文
第二十二条　乘客乘用电梯时，应当遵守电梯安全使用说明和安全注意事项的要求，不得实施下列行为：
（一）乘用明示停止使用或者正在施工的电梯；
（二）强行或者采用非正常手段开启电梯层门、轿厢门；
（三）在电梯轿厢内蹦跳、嬉戏打闹、吸烟；
（四）用乘客电梯运载摩托车、电动自行车；
（五）拆除、损毁电梯零部件、通话报警装置、智慧电梯系统、各类标志；
（六）超过额定载荷使用电梯；
（七）在运行的自动扶梯、自动人行道上攀爬、逆行或者在出入口滞留；
（八）携带易燃易爆物品、危险物质或者其他可能影响电梯安全的物品；
（九）其他影响电梯安全运行的行为。
住宅小区业主使用电梯运送装饰装修材料、建筑废弃物或者大件物品的，应当遵守电梯安全使用规范。
分项禁止 · 「乘客乘用电梯时，应当遵守电梯安全使用说明和安全注意事项的要求，不得实施下列行为：」
-/
def check_def53be66664_22 := review .prohibition 9
theorem rule_def53be66664_22 (xs : List Item) :
    check_def53be66664_22 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_def53be66664_22 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_def53be66664_22 (List.replicate 9 .no) = .clear := by decide
example : check_def53be66664_22 (List.replicate 9 .unknown) = .pending := by decide
example : check_def53be66664_22 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《杭州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a62ee6529b8
原文
第二十八条　电梯维护保养单位应当遵守下列规定：
（一）根据电梯安全技术规范、相关标准和电梯使用的实际情况，制定安全管理制度、维护保养计划；
（二）现场作业人员应当具有相应资格，维护保养现场应当采取必要的安全防护措施，防护围栏不足以保障安全的，应当派专人保护现场施工安全；
（三）更换的电梯零部件应当具有产品质量合格证明，安全保护装置应当具有型式试验证明；
（四）发现故障或者接到故障通知后，应当及时排除故障；故障暂时难以排除的，应当将解决方案书面通知电梯使用单位，并告知电梯使用单位在故障排除前停止使用电梯；
（五）如实记载维护保养和故障处置情况，建立维护保养和故障处置记录，记录可以采取电子化方式，并至少保存四年。
分项义务 · 「电梯维护保养单位应当遵守下列规定：」
-/
def check_def53be66664_28 := review .obligation 5
theorem rule_def53be66664_28 (xs : List Item) :
    check_def53be66664_28 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_def53be66664_28 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_def53be66664_28 (List.replicate 5 .yes) = .clear := by decide
example : check_def53be66664_28 (List.replicate 5 .unknown) = .pending := by decide
example : check_def53be66664_28 (List.replicate 4 .no) = .wrongCount := by decide

/- 《杭州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a62ee6529b8
原文
第二十九条　电梯维护保养单位对其维护保养的电梯安全性能负责，维护保养后的电梯应当符合下列要求：
（一）门锁紧和闭合验证装置可靠有效；
（二）电梯平衡系数符合标准要求；
（三）限速器安全钳联动装置可靠有效；
（四）主机曳引能力和制动能力符合安全技术规范要求；
（五）自动扶梯配备附加制动器的，确保其可靠有效；
（六）法律、法规和安全技术规范规定的其他强制性要求。
分项义务 · 「电梯维护保养单位对其维护保养的电梯安全性能负责，维护保养后的电梯应当符合下列要求：」
-/
def check_def53be66664_29 := review .obligation 6
theorem rule_def53be66664_29 (xs : List Item) :
    check_def53be66664_29 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_def53be66664_29 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_def53be66664_29 (List.replicate 6 .yes) = .clear := by decide
example : check_def53be66664_29 (List.replicate 6 .unknown) = .pending := by decide
example : check_def53be66664_29 (List.replicate 5 .no) = .wrongCount := by decide

/- 《杭州市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a62ee6529b8
原文
第三十二条　电梯有下列情形之一的，电梯使用单位可以委托电梯检验、检测机构进行安全风险评估，根据评估结论确定继续使用电梯或者对电梯进行修理、改造、更新：
（一）使用期限超过十五年的；
（二）曾遭受水浸、火灾、雷击、地震等灾害影响的；
（三）主要零部件达到设计使用年限或者次数的；
（四）运行故障率高，影响使用的；
（五）其他需要安全风险评估的情形。
住宅小区电梯经安全风险评估后，电梯使用单位应当将评估结论张贴在电梯轿厢内或者出入口处的显著位置。
为保障大型群众性活动、重大公共活动安全或者排除电梯系统性安全风险，市场监督管理部门可以委托电梯检验、检测机构对相关电梯进行安全风险评估。
电梯安全风险评估规范由市市场监督管理部门制定。
列举情形之一 · 「电梯有下列情形之一的，电梯使用单位可以委托电梯检验、检测机构进行安全风险评估，根据评估结论确定继续使用电梯或者对电梯进行修理、改造、更新：」
-/
def check_def53be66664_32 := review .alternative 5
theorem rule_def53be66664_32 (xs : List Item) :
    check_def53be66664_32 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_def53be66664_32 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_def53be66664_32 (List.replicate 5 .no) = .clear := by decide
example : check_def53be66664_32 (List.replicate 5 .unknown) = .pending := by decide
example : check_def53be66664_32 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《杭州市矛盾纠纷预防和多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a7079e03835
原文
第二条　本市行政区域内矛盾纠纷预防和多元化解工作及相关活动，适用本条例。
本条例所称矛盾纠纷预防和多元化解，是指通过开展源头预防，减少矛盾纠纷，并通过和解、调解、行政裁决、行政复议、仲裁、诉讼等途径，构建有机衔接、协调联动、高效便捷的多元化解机制，化解矛盾纠纷，增进社会和谐的活动。
地域和事项 · 「本市行政区域内矛盾纠纷预防和多元化解工作及相关活动，适用本条例。」
-/
def domain_903ecd00d8eb_2 : Domain := ⟨"浙江省", "杭州市", "矛盾纠纷预防和多元化解工作及相关活动", false⟩
def check_903ecd00d8eb_2 := route domain_903ecd00d8eb_2
theorem rule_903ecd00d8eb_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_903ecd00d8eb_2 p c fact other = .included ↔ territory domain_903ecd00d8eb_2 p c ∧
    fact domain_903ecd00d8eb_2.subject = .yes ∧ (domain_903ecd00d8eb_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_903ecd00d8eb_2 p c fact other
example : check_903ecd00d8eb_2 "浙江省" "杭州市" (fun _ => .yes) .no = .included := by decide
example : check_903ecd00d8eb_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_903ecd00d8eb_2 "浙江省" "杭州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《杭州市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448fd99460a8d
原文
第二条　本市行政区域内知识产权保护和促进以及相关活动，适用本条例。
地域和事项 · 「本市行政区域内知识产权保护和促进以及相关活动，适用本条例。」
-/
def domain_4b9eec68d12d_2 : Domain := ⟨"浙江省", "杭州市", "知识产权保护和促进以及相关活动", false⟩
def check_4b9eec68d12d_2 := route domain_4b9eec68d12d_2
theorem rule_4b9eec68d12d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4b9eec68d12d_2 p c fact other = .included ↔ territory domain_4b9eec68d12d_2 p c ∧
    fact domain_4b9eec68d12d_2.subject = .yes ∧ (domain_4b9eec68d12d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4b9eec68d12d_2 p c fact other
example : check_4b9eec68d12d_2 "浙江省" "杭州市" (fun _ => .yes) .no = .included := by decide
example : check_4b9eec68d12d_2 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4b9eec68d12d_2 "浙江省" "杭州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《杭州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edc8752d8b
原文
第三条　本市行政区域内的国家机关、社会团体、企业事业单位、其他组织和个人开展科普活动，适用本条例。
地域和事项 · 「本市行政区域内的国家机关、社会团体、企业事业单位、其他组织和个人开展科普活动，适用本条例。」
-/
def domain_beb278225c00_3 : Domain := ⟨"浙江省", "杭州市", "的国家机关、社会团体、企业事业单位、其他组织和个人开展科普活动", false⟩
def check_beb278225c00_3 := route domain_beb278225c00_3
theorem rule_beb278225c00_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_beb278225c00_3 p c fact other = .included ↔ territory domain_beb278225c00_3 p c ∧
    fact domain_beb278225c00_3.subject = .yes ∧ (domain_beb278225c00_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_beb278225c00_3 p c fact other
example : check_beb278225c00_3 "浙江省" "杭州市" (fun _ => .yes) .no = .included := by decide
example : check_beb278225c00_3 "浙江省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_beb278225c00_3 "浙江省" "杭州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《杭州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd5ce63e61
原文
第三十四条　医疗机构发现住院治疗的精神障碍患者擅自离院的，应当立即寻找，并及时通知其监护人或者近亲属。有下列情形之一的，应当立即向当地公安机关报告：
（一）精神障碍患者已经发生伤害自身的行为，或者有伤害自身的危险的；
（二）精神障碍患者已经发生危害他人安全的行为，或者有危害他人安全的危险的。
精神障碍患者的监护人、近亲属或者公安机关发现擅自离院的精神障碍患者，应当及时通知其住院治疗的医疗机构，并协助将其送回医疗机构。
列举情形之一 · 「有下列情形之一的，应当立即向当地公安机关报告：」
-/
def check_75bf4d77c42c_34 := review .alternative 2
theorem rule_75bf4d77c42c_34 (xs : List Item) :
    check_75bf4d77c42c_34 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_75bf4d77c42c_34 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_75bf4d77c42c_34 (List.replicate 2 .no) = .clear := by decide
example : check_75bf4d77c42c_34 (List.replicate 2 .unknown) = .pending := by decide
example : check_75bf4d77c42c_34 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《杭州市绩效管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa39183aff
原文
第四条　市和区、县（市）绩效管理委员会统一领导本行政区域内的绩效管理工作，履行下列职责：
（一）统筹协调绩效管理工作；
（二）批准本级绩效管理总体规划、绩效评估制度和年度绩效评估工作方案；
（三）批准绩效评估结果；
（四）审议、决定有关绩效管理的其他重要事项。
分项义务 · 「市和区、县（市）绩效管理委员会统一领导本行政区域内的绩效管理工作，履行下列职责：」
-/
def check_1fa10459c64f_4 := review .obligation 4
theorem rule_1fa10459c64f_4 (xs : List Item) :
    check_1fa10459c64f_4 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_1fa10459c64f_4 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_1fa10459c64f_4 (List.replicate 4 .yes) = .clear := by decide
example : check_1fa10459c64f_4 (List.replicate 4 .unknown) = .pending := by decide
example : check_1fa10459c64f_4 (List.replicate 3 .no) = .wrongCount := by decide

/- 《杭州市绩效管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa39183aff
原文
第五条　市和区、县（市）绩效管理机构具体负责本行政区域内的绩效管理有关工作，履行下列职责：
（一）拟定本级绩效管理总体规划、绩效评估制度和年度绩效评估工作方案，经批准后组织实施；
（二）批准绩效责任单位的绩效管理规划，审核和调整绩效责任单位的年度绩效目标，依法规范、协调各类考核事项；
（三）负责绩效管理的日常工作，对绩效责任单位的绩效管理工作进行指导、管理和监督；
（四）协调相关部门共同推进绩效管理工作；
（五）制定绩效管理规划、年度绩效目标、绩效自评报告的范本；
（六）和绩效管理相关的其他具体工作事项。
区、县（市）绩效管理机构在业务上接受市绩效管理机构的指导。
分项义务 · 「市和区、县（市）绩效管理机构具体负责本行政区域内的绩效管理有关工作，履行下列职责：」
-/
def check_1fa10459c64f_5 := review .obligation 6
theorem rule_1fa10459c64f_5 (xs : List Item) :
    check_1fa10459c64f_5 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_1fa10459c64f_5 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_1fa10459c64f_5 (List.replicate 6 .yes) = .clear := by decide
example : check_1fa10459c64f_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_1fa10459c64f_5 (List.replicate 5 .no) = .wrongCount := by decide

end LocalLaw.Supplement

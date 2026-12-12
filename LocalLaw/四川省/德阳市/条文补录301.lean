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

/- 《德阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2687ea352f7b
原文
第二条　本条例适用于本市行政区域内的优化营商环境工作。
地域和事项 · 「本条例适用于本市行政区域内的优化营商环境工作。」
-/
def domain_493a3e7989c6_2 : Domain := ⟨"四川省", "德阳市", "的优化营商环境工作", false⟩
def check_493a3e7989c6_2 := route domain_493a3e7989c6_2
theorem rule_493a3e7989c6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_493a3e7989c6_2 p c fact other = .included ↔ territory domain_493a3e7989c6_2 p c ∧
    fact domain_493a3e7989c6_2.subject = .yes ∧ (domain_493a3e7989c6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_493a3e7989c6_2 p c fact other
example : check_493a3e7989c6_2 "四川省" "德阳市" (fun _ => .yes) .no = .included := by decide
example : check_493a3e7989c6_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_493a3e7989c6_2 "四川省" "德阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《德阳市华强沟水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0424d77620cac
原文
第九条　华强沟水库饮用水水源保护区、准保护区内除应当遵守国家、省有关法律法规的禁止性规定外，还应当遵守下列规定：
（一）禁止在二级保护区水域范围内从事游泳、垂钓、水上娱乐等污染水库水体的活动；
（二）禁止在二级保护区水库消落区从事农作物种植或者畜禽、水产养殖。
在华强沟水库饮用水水源保护区、准保护区及人民渠沿线从事生产经营的单位和个人应当采取有效措施，加强生产生活污水、垃圾、农作物秸秆和其他废弃物的管理，不得抛撒、倾倒、排放进入水库和渠道。
分项义务 · 「华强沟水库饮用水水源保护区、准保护区内除应当遵守国家、省有关法律法规的禁止性规定外，还应当遵守下列规定：」
-/
def check_423f8109b586_9 := review .obligation 2
theorem rule_423f8109b586_9 (xs : List Item) :
    check_423f8109b586_9 xs = .unmet ↔ xs.length = 2 ∧ Item.no ∈ xs :=
  finding_iff .obligation 2 xs
example : check_423f8109b586_9 (.no :: List.replicate 1 .unknown) = .unmet := by decide
example : check_423f8109b586_9 (List.replicate 2 .yes) = .clear := by decide
example : check_423f8109b586_9 (List.replicate 2 .unknown) = .pending := by decide
example : check_423f8109b586_9 (List.replicate 1 .no) = .wrongCount := by decide

/- 《德阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e79250e3a48
原文
第二条　本条例适用于本市行政区域内的大气污染防治及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内的大气污染防治及其监督管理活动。」
-/
def domain_2f28138581ab_2 : Domain := ⟨"四川省", "德阳市", "的大气污染防治及其监督管理活动", false⟩
def check_2f28138581ab_2 := route domain_2f28138581ab_2
theorem rule_2f28138581ab_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2f28138581ab_2 p c fact other = .included ↔ territory domain_2f28138581ab_2 p c ∧
    fact domain_2f28138581ab_2.subject = .yes ∧ (domain_2f28138581ab_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2f28138581ab_2 p c fact other
example : check_2f28138581ab_2 "四川省" "德阳市" (fun _ => .yes) .no = .included := by decide
example : check_2f28138581ab_2 "四川省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2f28138581ab_2 "四川省" "德阳市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《德阳市孝文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153993e893a5d
原文
第十三条　对列入保护名录的孝文化资源，公民、法人和其他组织不得实施下列行为：
（一）侵占、破坏孝文化物质资源；
（二）刻划、涂污、损毁或者擅自移动孝文化物质资源保护标识；
（三）歪曲、贬损、丑化孝文化非物质资源；
（四）法律法规禁止的其他行为。
分项禁止 · 「对列入保护名录的孝文化资源，公民、法人和其他组织不得实施下列行为：」
-/
def check_14dd5fec70dc_13 := review .prohibition 4
theorem rule_14dd5fec70dc_13 (xs : List Item) :
    check_14dd5fec70dc_13 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_14dd5fec70dc_13 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_14dd5fec70dc_13 (List.replicate 4 .no) = .clear := by decide
example : check_14dd5fec70dc_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_14dd5fec70dc_13 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《德阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e93f9f743a4
原文
第十五条　在维护公共秩序方面，应当遵守下列文明行为规范：
（一）文明用语，不讲粗话、脏话，在公共场所不高声喧哗，使用通讯工具不影响他人；
（二）着装整洁得体，不在公共场所赤膊；
（三）等候服务依次排队，保持社交距离，礼让老、弱、病、残、孕及携带婴幼儿的人员；
（四）乘坐电梯先下后上，上下楼梯靠右侧通行；
（五）娱乐、健身时合理使用场地、设施设备，不干扰他人；
（六）在观看演出、比赛或者参观场馆时，尊重参演、参赛、导览人员，文明喝彩，爱护场馆设施和展品；
（七）遇突发事件，服从组织指挥，如实提供有关情况，配合应急处置；
（八）其他维护公共秩序的文明行为规范。
分项义务 · 「在维护公共秩序方面，应当遵守下列文明行为规范：」
-/
def check_75944c281c74_15 := review .obligation 8
theorem rule_75944c281c74_15 (xs : List Item) :
    check_75944c281c74_15 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_75944c281c74_15 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_75944c281c74_15 (List.replicate 8 .yes) = .clear := by decide
example : check_75944c281c74_15 (List.replicate 8 .unknown) = .pending := by decide
example : check_75944c281c74_15 (List.replicate 7 .no) = .wrongCount := by decide

/- 《德阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e93f9f743a4
原文
第十六条　在维护公共卫生方面，应当遵守下列文明行为规范：
（一）爱护公共卫生设施，维护公共场所整洁；
（二）推行分餐，配备、使用公筷公勺；
（三）爱护公厕卫生，文明如厕；
（四）在公共场所咳嗽、打喷嚏时遮掩口鼻，患有流行性感冒等传染性呼吸道疾病时佩戴口罩；
（五）文明观鸟，保护野生动物，不非法猎捕、交易、运输、食用野生动物；
（六）其他维护公共卫生的文明行为规范。
分项义务 · 「在维护公共卫生方面，应当遵守下列文明行为规范：」
-/
def check_75944c281c74_16 := review .obligation 6
theorem rule_75944c281c74_16 (xs : List Item) :
    check_75944c281c74_16 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_75944c281c74_16 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_75944c281c74_16 (List.replicate 6 .yes) = .clear := by decide
example : check_75944c281c74_16 (List.replicate 6 .unknown) = .pending := by decide
example : check_75944c281c74_16 (List.replicate 5 .no) = .wrongCount := by decide

/- 《德阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e93f9f743a4
原文
第十七条　在维护交通秩序方面，应当遵守下列文明行为规范：
（一）遵守交通规则，按照交通信号灯指示和道路标志、标线通行；
（二）驾驶机动车在遇有交通阻塞或者前方车辆缓慢行驶时，互相礼让，按顺序通行；
（三）驾驶机动车行经交通路口、人行横道或者有积水、泥泞、易产生扬尘的道路时，应当减速慢行，避让行人或者非机动车驾驶人；
（四）乘坐公共交通工具应当维护乘坐秩序，保障驾驶人安全驾驶；
（五）爱护共享交通工具及设施，使用后在规定地点有序停放；
（六）其他维护交通秩序的文明行为规范。
分项义务 · 「在维护交通秩序方面，应当遵守下列文明行为规范：」
-/
def check_75944c281c74_17 := review .obligation 6
theorem rule_75944c281c74_17 (xs : List Item) :
    check_75944c281c74_17 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_75944c281c74_17 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_75944c281c74_17 (List.replicate 6 .yes) = .clear := by decide
example : check_75944c281c74_17 (List.replicate 6 .unknown) = .pending := by decide
example : check_75944c281c74_17 (List.replicate 5 .no) = .wrongCount := by decide

/- 《德阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e93f9f743a4
原文
第十八条　在维护社区和谐方面，应当遵守下列文明行为规范：
（一）服务规范、管理有序，全面履行物业服务合同义务；
（二）遵守业主公约和小区物业管理规定；
（三）控制家庭室内噪声，友善处理邻里关系；
（四）合理、安全使用公共空间和公用设施设备；
（五）爱护小区环境，规范停放车辆；
（六）文明祭祀，不在城市道路、居民区和其他公共区域焚烧、抛撒丧葬祭奠物品；
（七）其他维护社区和谐的文明行为规范。
分项义务 · 「在维护社区和谐方面，应当遵守下列文明行为规范：」
-/
def check_75944c281c74_18 := review .obligation 7
theorem rule_75944c281c74_18 (xs : List Item) :
    check_75944c281c74_18 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_75944c281c74_18 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_75944c281c74_18 (List.replicate 7 .yes) = .clear := by decide
example : check_75944c281c74_18 (List.replicate 7 .unknown) = .pending := by decide
example : check_75944c281c74_18 (List.replicate 6 .no) = .wrongCount := by decide

/- 《德阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e93f9f743a4
原文
第十九条　在维护乡村文明方面，应当遵守下列行为规范：
（一）勤劳致富，发展生态农业，保护绿水青山和文化古迹；
（二）遵守村规民约，培养科学文明健康的生活方式；
（三）形成好风气，破除薄养厚葬、大操大办、人情攀比等陈规陋习；
（四）养成好习惯，保持房前屋后、村庄、沟渠、塘堰卫生、整洁，有序堆放土石、农具、柴草等；
（五）讲究家庭和个人卫生，推进改厨、改灶、改水、改厕，规范处理生活垃圾、畜禽尸体和粪便；
（六）安全用火，不在山林等易引发火灾的区域焚烧丧葬祭奠物品；
（七）其他维护乡村文明的行为规范。
分项义务 · 「在维护乡村文明方面，应当遵守下列行为规范：」
-/
def check_75944c281c74_19 := review .obligation 7
theorem rule_75944c281c74_19 (xs : List Item) :
    check_75944c281c74_19 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_75944c281c74_19 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_75944c281c74_19 (List.replicate 7 .yes) = .clear := by decide
example : check_75944c281c74_19 (List.replicate 7 .unknown) = .pending := by decide
example : check_75944c281c74_19 (List.replicate 6 .no) = .wrongCount := by decide

/- 《德阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e93f9f743a4
原文
第二十条　在维护旅游文明方面，应当遵守下列行为规范：
（一）服从行业管理，遵守自律公约，不欺客宰客；
（二）加强景区景点管理，维护场所、设施设备运行安全；
（三）尊重当地风俗习惯、文化传统和宗教信仰；
（四）爱护文物古迹、风景名胜和旅游设施；
（五）服从景区景点引导和管理；
（六）其他维护旅游文明的行为规范。
分项义务 · 「在维护旅游文明方面，应当遵守下列行为规范：」
-/
def check_75944c281c74_20 := review .obligation 6
theorem rule_75944c281c74_20 (xs : List Item) :
    check_75944c281c74_20 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_75944c281c74_20 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_75944c281c74_20 (List.replicate 6 .yes) = .clear := by decide
example : check_75944c281c74_20 (List.replicate 6 .unknown) = .pending := by decide
example : check_75944c281c74_20 (List.replicate 5 .no) = .wrongCount := by decide

/- 《德阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e93f9f743a4
原文
第二十一条　在维护网络文明方面，应当遵守下列行为规范：
（一）保障和引导未成年人安全、合理使用网络；
（二）尊重他人权利，拒绝网络暴力；
（三）抵制网络谣言和不良信息，不造谣、不信谣、不传谣；
（四）文明互动，理性表达；
（五）其他维护网络文明的行为规范。
分项义务 · 「在维护网络文明方面，应当遵守下列行为规范：」
-/
def check_75944c281c74_21 := review .obligation 5
theorem rule_75944c281c74_21 (xs : List Item) :
    check_75944c281c74_21 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_75944c281c74_21 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_75944c281c74_21 (List.replicate 5 .yes) = .clear := by decide
example : check_75944c281c74_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_75944c281c74_21 (List.replicate 4 .no) = .wrongCount := by decide

/- 《德阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e93f9f743a4
原文
第二十二条　在维护医疗秩序方面，应当遵守下列文明行为规范：
（一）尊重和爱护医护人员，遵守诊疗制度；
（二）保护患者的合法权益，遵守医护礼仪；
（三）文明、理性表达诉求，通过协商、调解、诉讼等途径解决医疗纠纷；
（四）其他维护医疗秩序的文明行为规范。
分项义务 · 「在维护医疗秩序方面，应当遵守下列文明行为规范：」
-/
def check_75944c281c74_22 := review .obligation 4
theorem rule_75944c281c74_22 (xs : List Item) :
    check_75944c281c74_22 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_75944c281c74_22 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_75944c281c74_22 (List.replicate 4 .yes) = .clear := by decide
example : check_75944c281c74_22 (List.replicate 4 .unknown) = .pending := by decide
example : check_75944c281c74_22 (List.replicate 3 .no) = .wrongCount := by decide

/- 《德阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e93f9f743a4
原文
第二十三条　在维护教育教学秩序方面，应当遵守下列文明行为规范：
（一）加强思想道德教育，践行社会主义核心价值观，传承中华优秀传统文化；
（二）加强校风师德建设，尊师重教敬教，尊重爱护学生；
（三）学校、家庭、社会相互配合，加强文明礼仪教育，培养良好文明行为习惯；
（四）定期排查校园安全隐患，加强学校及周边环境治理，建设安全文明校园；
（五）其他维护教育教学秩序的文明行为规范。
分项义务 · 「在维护教育教学秩序方面，应当遵守下列文明行为规范：」
-/
def check_75944c281c74_23 := review .obligation 5
theorem rule_75944c281c74_23 (xs : List Item) :
    check_75944c281c74_23 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_75944c281c74_23 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_75944c281c74_23 (List.replicate 5 .yes) = .clear := by decide
example : check_75944c281c74_23 (List.replicate 5 .unknown) = .pending := by decide
example : check_75944c281c74_23 (List.replicate 4 .no) = .wrongCount := by decide

/- 《德阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940646ce42216e
原文
第六条　市和区（市、县）人民政府住房城乡建设主管部门负责物业管理活动的指导和监督管理，履行下列职责：
（一）依法对物业服务人进行指导和监督管理；
（二）依法对建筑物及其附属设施维修资金进行指导和监督管理；
（三）指导、督促街道办事处（乡镇人民政府）开展物业管理相关工作；
（四）指导、监督物业服务行业组织开展行业自律和服务工作；
（五）依照国家和省有关规定，完善物业管理领域信用评价机制；
（六）宣传物业管理相关法律法规、政策；
（七）组织街道办事处（乡镇人民政府）、居（村）民委员会、业主委员会及物业服务人等开展培训；
（八）法律法规规定的其他职责。
区（市、县）人民政府住房城乡建设主管部门除履行第一款规定的职责外，负责推动建立物业纠纷人民调解委员会，办理物业服务区域划分、物业服务合同和管理规约以及承接查验备案。
分项义务 · 「市和区（市、县）人民政府住房城乡建设主管部门负责物业管理活动的指导和监督管理，履行下列职责：」
-/
def check_aaa98b92eee5_6 := review .obligation 8
theorem rule_aaa98b92eee5_6 (xs : List Item) :
    check_aaa98b92eee5_6 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_aaa98b92eee5_6 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_aaa98b92eee5_6 (List.replicate 8 .yes) = .clear := by decide
example : check_aaa98b92eee5_6 (List.replicate 8 .unknown) = .pending := by decide
example : check_aaa98b92eee5_6 (List.replicate 7 .no) = .wrongCount := by decide

/- 《德阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940646ce42216e
原文
第八条　街道办事处（乡镇人民政府）应当履行下列职责：
（一）调解处理在业主大会设立、业主委员会选举及换届、物业服务人交接等物业管理活动中出现的重大矛盾纠纷，协调社区建设与物业管理的关系；
（二）组织、指导、协调本辖区内业主大会的设立及业主委员会的选举、换届；
（三）指导、督促业主大会、业主委员会、物业服务人依法履行职责；
（四）指导业主自行管理，或者组织实施老旧住宅小区（院落）基本物业服务；
（五）组织成立物业管理委员会，指导、监督物业管理委员会依法履行职责；
（六）对共有资金使用和收支情况开展检查并在物业服务区域显著位置公示；
（七）物业服务区域突发失管状态或者物业服务合同重大矛盾纠纷时，确定应急物业服务人，提供维持业主基本生活服务事项的应急服务；
（八）实施市、区（市、县）地方人民政府依法采取的应急管理措施；
（九）法律法规规定的与物业管理活动相关的其他职责。
居（村）民委员会协助街道办事处（乡镇人民政府）和相关部门，依法履行派员参与业主大会筹备组，推荐业主委员会成员候选人，指导、监督业主委员会履行职责，依法代为申请紧急使用建筑物及其附属设施维修资金和协助开展老旧住宅小区基本物业服务等职责，做好辖区内物业管理相关工作。
分项义务 · 「街道办事处（乡镇人民政府）应当履行下列职责：」
-/
def check_aaa98b92eee5_8 := review .obligation 9
theorem rule_aaa98b92eee5_8 (xs : List Item) :
    check_aaa98b92eee5_8 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_aaa98b92eee5_8 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_aaa98b92eee5_8 (List.replicate 9 .yes) = .clear := by decide
example : check_aaa98b92eee5_8 (List.replicate 9 .unknown) = .pending := by decide
example : check_aaa98b92eee5_8 (List.replicate 8 .no) = .wrongCount := by decide

end LocalLaw.Supplement

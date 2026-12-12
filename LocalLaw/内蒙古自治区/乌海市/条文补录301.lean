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

/- 《乌海市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816bb0b2ea26aa
原文
第二条　本市行政区域内的住宅物业管理及监督活动，适用本条例。
本条例所称住宅物业管理，是指住宅区内的业主通过选聘物业服务人，由业主和物业服务人按照物业服务合同约定，对建筑物及配套的设施设备和相关场地进行维修、养护、管理，维护物业管理区域内的环境卫生和相关秩序的活动。
地域和事项 · 「本市行政区域内的住宅物业管理及监督活动，适用本条例。」
-/
def domain_c3302dcfc62a_2 : Domain := ⟨"内蒙古自治区", "乌海市", "的住宅物业管理及监督活动", false⟩
def check_c3302dcfc62a_2 := route domain_c3302dcfc62a_2
theorem rule_c3302dcfc62a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c3302dcfc62a_2 p c fact other = .included ↔ territory domain_c3302dcfc62a_2 p c ∧
    fact domain_c3302dcfc62a_2.subject = .yes ∧ (domain_c3302dcfc62a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c3302dcfc62a_2 p c fact other
example : check_c3302dcfc62a_2 "内蒙古自治区" "乌海市" (fun _ => .yes) .no = .included := by decide
example : check_c3302dcfc62a_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c3302dcfc62a_2 "内蒙古自治区" "乌海市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《乌海市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816bb0b2ea26aa
原文
第六条　市、区人民政府住宅物业行政主管部门履行下列职责：
（一）贯彻执行国家、自治区物业管理相关法律法规，研究制定本市物业管理相关政策、制度并组织实施；
（二）制定管理规约、业主大会议事规则、物业服务合同等示范文本和相关行业标准；
（三）指导和监督前期物业管理招标投标、物业承接查验、维修资金使用等物业管理活动；
（四）负责依法划定、调整物业管理区域；
（五）协同相关部门实施物业管理方面的监督管理职责；
（六）组织开展物业管理相关法律、法规的宣传和培训。
市、区人民政府发展和改革、自然资源、城市管理综合执法、市场监督管理、卫生健康、消防救援、财政、民政、公安、人民防空等部门按照各自的职责，协同住宅物业行政主管部门做好物业管理工作，确保物业管理行政执法全覆盖。
分项义务 · 「市、区人民政府住宅物业行政主管部门履行下列职责：」
-/
def check_c3302dcfc62a_6 := review .obligation 6
theorem rule_c3302dcfc62a_6 (xs : List Item) :
    check_c3302dcfc62a_6 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_c3302dcfc62a_6 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_c3302dcfc62a_6 (List.replicate 6 .yes) = .clear := by decide
example : check_c3302dcfc62a_6 (List.replicate 6 .unknown) = .pending := by decide
example : check_c3302dcfc62a_6 (List.replicate 5 .no) = .wrongCount := by decide

/- 《乌海市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816bb0b2ea26aa
原文
第七条　区人民政府所辖镇人民政府、街道办事处履行下列职责：
（一）组织、指导本辖区内业主大会成立和业主委员会选举、换届和物业管理委员会组建，并办理相关备案手续；
（二）指导、监督业主大会、业主委员会、物业管理委员会依法履行职责；
（三）参加物业承接查验，指导、监督辖区内物业管理项目的移交和接管；
（四）指导、监督物业服务人依法履行义务，调处物业管理纠纷，统筹协调、监督管理辖区内物业管理活动。
分项义务 · 「区人民政府所辖镇人民政府、街道办事处履行下列职责：」
-/
def check_c3302dcfc62a_7 := review .obligation 4
theorem rule_c3302dcfc62a_7 (xs : List Item) :
    check_c3302dcfc62a_7 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_c3302dcfc62a_7 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_c3302dcfc62a_7 (List.replicate 4 .yes) = .clear := by decide
example : check_c3302dcfc62a_7 (List.replicate 4 .unknown) = .pending := by decide
example : check_c3302dcfc62a_7 (List.replicate 3 .no) = .wrongCount := by decide

/- 《乌海市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816bb0b2ea26aa
原文
第二十二条　业主委员会应当执行业主大会的决定，接受业主大会和业主的监督，并履行下列职责：
(一)召集业主大会会议，报告年度物业管理的实施情况、业主委员会履职情况；
(二)代表业主与业主大会选聘的物业服务人签订物业服务合同，与解聘的物业服务人进行交接；
(三)拟定共有部分、共有资金使用与管理办法；
(四)监督专项维修资金的使用以及组织专项维修资金的补建、再次筹集；
(五)及时了解业主、物业使用人的意见和建议，督促业主交纳物业服务费，监督物业服务人履行物业服务合同；
(六)监督管理规约的实施，对业主、物业使用人违反管理规约的行为进行制止；
(七)制作和保管会议记录、共有部分的档案、会计凭证和账簿、财务报表等有关文件；
(八)定期向业主通报工作情况，公示业主委员会委员、候补委员交纳物业服务费等费用情况；
(九)协调解决因物业使用、维护和管理产生的纠纷；
(十)引导业主进行垃圾分类投放；
(十一)在物业管理区域内配合行政执法部门开展执法工作；
(十二)配合、支持社区依法履行职责，并接受其指导和监督；
(十三)业主大会赋予的其他职责。
分项义务 · 「业主委员会应当执行业主大会的决定，接受业主大会和业主的监督，并履行下列职责：」
-/
def check_c3302dcfc62a_22 := review .obligation 13
theorem rule_c3302dcfc62a_22 (xs : List Item) :
    check_c3302dcfc62a_22 xs = .unmet ↔ xs.length = 13 ∧ Item.no ∈ xs :=
  finding_iff .obligation 13 xs
example : check_c3302dcfc62a_22 (.no :: List.replicate 12 .unknown) = .unmet := by decide
example : check_c3302dcfc62a_22 (List.replicate 13 .yes) = .clear := by decide
example : check_c3302dcfc62a_22 (List.replicate 13 .unknown) = .pending := by decide
example : check_c3302dcfc62a_22 (List.replicate 12 .no) = .wrongCount := by decide

/- 《乌海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009852c503a8
原文
第十五条　申请养犬登记的，应当提交下列材料：
（一）养犬人身份及住所证明；
（二）申请表和文明养犬承诺书；
（三）犬只狂犬病免疫证明；
（四）主管部门规定应当提交的其他资料。
分项义务 · 「申请养犬登记的，应当提交下列材料：」
-/
def check_5e5821c84c33_15 := review .obligation 4
theorem rule_5e5821c84c33_15 (xs : List Item) :
    check_5e5821c84c33_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_5e5821c84c33_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_5e5821c84c33_15 (List.replicate 4 .yes) = .clear := by decide
example : check_5e5821c84c33_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_5e5821c84c33_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《乌海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194009852c503a8
原文
第二十九条　从事犬只养殖、销售、诊疗、美容等经营活动，应当遵守下列规定：
（一）依法办理营业执照等相关手续；
（二）具备犬只隔离设施，防止影响环境卫生；
（三）遵守犬只登记和免疫相关规定，并在犬只交付他人时提供相关合法证明；
（四）不得占用道路、桥梁、人行天桥、地下通道、公园等公共场所开展经营活动；
（五）不得在住宅楼内、办公楼内进行犬只相关经营活动；
（六）不得在重点管理区内从事禁养犬只经营活动。
分项义务 · 「从事犬只养殖、销售、诊疗、美容等经营活动，应当遵守下列规定：」
-/
def check_5e5821c84c33_29 := review .obligation 6
theorem rule_5e5821c84c33_29 (xs : List Item) :
    check_5e5821c84c33_29 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_5e5821c84c33_29 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_5e5821c84c33_29 (List.replicate 6 .yes) = .clear := by decide
example : check_5e5821c84c33_29 (List.replicate 6 .unknown) = .pending := by decide
example : check_5e5821c84c33_29 (List.replicate 5 .no) = .wrongCount := by decide

/- 《乌海市地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0573abf017fb8
原文
第二条　本市行政区域内从事地下水保护、开发利用和监督管理，适用本条例。
本条例所称地下水，是指赋存于地表以下含水层中的水。
地域和事项 · 「本市行政区域内从事地下水保护、开发利用和监督管理，适用本条例。」
-/
def domain_219fd1f3191a_2 : Domain := ⟨"内蒙古自治区", "乌海市", "从事地下水保护、开发利用和监督管理", false⟩
def check_219fd1f3191a_2 := route domain_219fd1f3191a_2
theorem rule_219fd1f3191a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_219fd1f3191a_2 p c fact other = .included ↔ territory domain_219fd1f3191a_2 p c ∧
    fact domain_219fd1f3191a_2.subject = .yes ∧ (domain_219fd1f3191a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_219fd1f3191a_2 p c fact other
example : check_219fd1f3191a_2 "内蒙古自治区" "乌海市" (fun _ => .yes) .no = .included := by decide
example : check_219fd1f3191a_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_219fd1f3191a_2 "内蒙古自治区" "乌海市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《乌海市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009c94800eb5
原文
第二条　本条例适用于本市行政区域内的城市综合管理活动。
地域和事项 · 「本条例适用于本市行政区域内的城市综合管理活动。」
-/
def domain_86381279d0c8_2 : Domain := ⟨"内蒙古自治区", "乌海市", "的城市综合管理活动", false⟩
def check_86381279d0c8_2 := route domain_86381279d0c8_2
theorem rule_86381279d0c8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_86381279d0c8_2 p c fact other = .included ↔ territory domain_86381279d0c8_2 p c ∧
    fact domain_86381279d0c8_2.subject = .yes ∧ (domain_86381279d0c8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_86381279d0c8_2 p c fact other
example : check_86381279d0c8_2 "内蒙古自治区" "乌海市" (fun _ => .yes) .no = .included := by decide
example : check_86381279d0c8_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_86381279d0c8_2 "内蒙古自治区" "乌海市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《乌海市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009c94800eb5
原文
第十九条　环境卫生设施、消防设施、供电设施、通讯设施、绿化设施、亮化设施等市政公用设施的管理、使用单位，应当保持设施完好、干净、整洁。
任何单位和个人不得实施下列行为：
（一）在城市公用设施上刻画、涂写等；
（二）擅自在城市公用设施上搭建、悬挂、张贴附外设施或者其他物品装置等；
（三）擅自设置、占用、拆除、改动、迁移城市公用设施等；
（四）其他可能影响城市公用设施正常运行的行为。
分项禁止 · 「任何单位和个人不得实施下列行为：」
-/
def check_86381279d0c8_19 := review .prohibition 4
theorem rule_86381279d0c8_19 (xs : List Item) :
    check_86381279d0c8_19 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_86381279d0c8_19 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_86381279d0c8_19 (List.replicate 4 .no) = .clear := by decide
example : check_86381279d0c8_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_86381279d0c8_19 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《乌海市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009c94800eb5
原文
第二十条　城市建设工程工地、市政工程工地、建（构）筑物和设施的拆除工地、闲置建设用地区域及周边环境卫生管理应当符合下列要求：
（一）施工现场应当按照规定设置围墙（围挡），实行封闭施工，影响交通的，应当经公安交通管理部门批准，并按照规定设置交通引导警示标志、公示交通秩序恢复时间；
（二）工地出入口及施工通道应当进行硬化，出入口设置冲洗设施，车辆驶出工地前应当按照规定进行冲洗除尘，封闭运输；
（三）易产生扬尘的建筑材料、土石方及可能产生扬尘的施工活动，应当采取有效的防尘、降尘措施；
（四）合理安排施工时段，严格控制建筑施工噪声；
（五）不得擅自利用待建工地从事经营活动，三个月内不能开工建设的，应当对工地区域进行临时绿化、铺装或者有效覆盖，不得倒存垃圾；
（六）建筑垃圾、工程渣土应当及时清运并进行场地平整。
分项义务 · 「城市建设工程工地、市政工程工地、建（构）筑物和设施的拆除工地、闲置建设用地区域及周边环境卫生管理应当符合下列要求：」
-/
def check_86381279d0c8_20 := review .obligation 6
theorem rule_86381279d0c8_20 (xs : List Item) :
    check_86381279d0c8_20 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_86381279d0c8_20 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_86381279d0c8_20 (List.replicate 6 .yes) = .clear := by decide
example : check_86381279d0c8_20 (List.replicate 6 .unknown) = .pending := by decide
example : check_86381279d0c8_20 (List.replicate 5 .no) = .wrongCount := by decide

/- 《乌海市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009c94800eb5
原文
第二十一条　市政道路应当符合下列要求：
（一）路面干净整洁，主干道设有盲道、路缘石坡道等无障碍设施，并保持完好畅通；
（二）道路交通信号、技术监控设备、护栏隔离桩等安全设施的设置符合有关规定，地名标志等公共标识规范清洁；
（三）机动车停车场、非机动车存车处设置合理，管理有序，车辆停靠整齐、朝向一致，无违规占路和占压便道、盲道等不文明行为；
（四）有关城市道路的其他规定。
分项义务 · 「市政道路应当符合下列要求：」
-/
def check_86381279d0c8_21 := review .obligation 4
theorem rule_86381279d0c8_21 (xs : List Item) :
    check_86381279d0c8_21 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_86381279d0c8_21 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_86381279d0c8_21 (List.replicate 4 .yes) = .clear := by decide
example : check_86381279d0c8_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_86381279d0c8_21 (List.replicate 3 .no) = .wrongCount := by decide

/- 《乌海市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009c94800eb5
原文
第二十二条　占用、挖掘市政道路的，应当符合下列规定：
（一）应当按照相关部门批准的位置、面积、期限占用或者挖掘，超过审批期限的应当申请延期；
（二）施工现场应当设置明显的安全标志和防护设施；
（三）临时封闭道路的，应当报公安交通管理部门和城市管理综合执法部门备案，并予以公告；
（四）工程完工，应当及时清理现场并恢复原状。
分项义务 · 「占用、挖掘市政道路的，应当符合下列规定：」
-/
def check_86381279d0c8_22 := review .obligation 4
theorem rule_86381279d0c8_22 (xs : List Item) :
    check_86381279d0c8_22 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_86381279d0c8_22 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_86381279d0c8_22 (List.replicate 4 .yes) = .clear := by decide
example : check_86381279d0c8_22 (List.replicate 4 .unknown) = .pending := by decide
example : check_86381279d0c8_22 (List.replicate 3 .no) = .wrongCount := by decide

/- 《乌海市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009c94800eb5
原文
第二十四条　城市临街的各类门店从事经营活动，应当符合下列要求：
（一）经营活动要在店内进行，不得在店外堆放物品、进行经营作业；
（二）不得使用高音喇叭，或者采用其他高噪声的方式招揽顾客；
（三）从事餐饮等经营的，应当按规定处置餐厨垃圾，不得将餐厨垃圾等排入污水排放管道，或者直接倒入树坑、绿地内；
（四）门店内应当设置垃圾容器、排水设施等，保持环境整洁。
分项义务 · 「城市临街的各类门店从事经营活动，应当符合下列要求：」
-/
def check_86381279d0c8_24 := review .obligation 4
theorem rule_86381279d0c8_24 (xs : List Item) :
    check_86381279d0c8_24 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_86381279d0c8_24 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_86381279d0c8_24 (List.replicate 4 .yes) = .clear := by decide
example : check_86381279d0c8_24 (List.replicate 4 .unknown) = .pending := by decide
example : check_86381279d0c8_24 (List.replicate 3 .no) = .wrongCount := by decide

/- 《乌海市工业用地土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0573b27d14ae2
原文
第十条　市人民政府生态环境主管部门应当按照国务院生态环境主管部门的规定，根据有毒有害物质排放等情况，制定公布土壤污染重点监管单位名录并适时更新。
土壤污染重点监管单位应当履行下列义务：
（一）严格控制有毒有害物质排放，并按年度向生态环境主管部门报告排放情况；
（二）建立土壤、地下水污染隐患排查整治制度，保证持续有效防止有毒有害物质渗漏、流失、扬散；
（三）制定、实施自行监测方案，并将监测数据报送生态环境主管部门；
（四）将贮存有毒有害物质的地下储罐信息报送生态环境主管部门。
前款规定的义务应当在排污许可证中记载。
生态环境主管部门发现土壤污染重点监管单位监测数据异常，应当及时进行调查。市人民政府生态环境主管部门应当定期对土壤污染重点监管单位周边土壤、地下水进行监测。
分项义务 · 「土壤污染重点监管单位应当履行下列义务：」
-/
def check_f521d3dd0251_10 := review .obligation 4
theorem rule_f521d3dd0251_10 (xs : List Item) :
    check_f521d3dd0251_10 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_f521d3dd0251_10 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_f521d3dd0251_10 (List.replicate 4 .yes) = .clear := by decide
example : check_f521d3dd0251_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_f521d3dd0251_10 (List.replicate 3 .no) = .wrongCount := by decide

/- 《乌海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187c065728c629a
原文
第二条　本条例适用于本市行政区域内取水、供水、用水、排水等各环节的节约用水及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内取水、供水、用水、排水等各环节的节约用水及其监督管理活动。」
-/
def domain_8e3948ef8961_2 : Domain := ⟨"内蒙古自治区", "乌海市", "取水、供水、用水、排水等各环节的节约用水及其监督管理活动", false⟩
def check_8e3948ef8961_2 := route domain_8e3948ef8961_2
theorem rule_8e3948ef8961_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8e3948ef8961_2 p c fact other = .included ↔ territory domain_8e3948ef8961_2 p c ∧
    fact domain_8e3948ef8961_2.subject = .yes ∧ (domain_8e3948ef8961_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8e3948ef8961_2 p c fact other
example : check_8e3948ef8961_2 "内蒙古自治区" "乌海市" (fun _ => .yes) .no = .included := by decide
example : check_8e3948ef8961_2 "内蒙古自治区" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8e3948ef8961_2 "内蒙古自治区" "乌海市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《乌海市黄河河道保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197beda16321e78
原文
第十五条　在黄河河道管理范围内，禁止下列行为：
（一）电鱼、毒鱼、炸鱼等破坏渔业资源和水域生态的捕捞行为；
（二）新建、改建、扩建围堤、阻水渠道、阻水道路、阻水桥梁等行为；
（三）在堤防和护堤地建房、开渠、打井、挖窖、葬坟、存放物料、开采地下资源、进行考古发掘行为以及开展集市贸易活动；
（四）建设光伏发电、风力发电等设施；
（五）以风雨廊桥等名义建设房屋；
（六）种植阻碍行洪的高秆作物和林木（堤防防护林除外）；
（七）围垦河道、筑坝拦汊；
（八）向河道排放、倾倒、处置油类、酸液、碱液或者剧毒废液污染物等；
（九）弃置、倾倒、堆放、掩埋固体废物（矿渣、石渣、煤灰、泥土、垃圾等）；
（十）弃置病死动物；
（十一）损毁堤防、护岸、闸坝等水工程建筑物和防汛设施、水文监测和测量设施、河岸地质监测设施以及通信照明等设施；
（十二）从事影响河势稳定、妨碍河道行洪、危害河岸堤防安全的其他行为。
分项禁止 · 「在黄河河道管理范围内，禁止下列行为：」
-/
def check_913cf19ad073_15 := review .prohibition 12
theorem rule_913cf19ad073_15 (xs : List Item) :
    check_913cf19ad073_15 xs = .prohibited ↔ xs.length = 12 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 12 xs
example : check_913cf19ad073_15 (.yes :: List.replicate 11 .unknown) = .prohibited := by decide
example : check_913cf19ad073_15 (List.replicate 12 .no) = .clear := by decide
example : check_913cf19ad073_15 (List.replicate 12 .unknown) = .pending := by decide
example : check_913cf19ad073_15 (List.replicate 11 .yes) = .wrongCount := by decide

end LocalLaw.Supplement

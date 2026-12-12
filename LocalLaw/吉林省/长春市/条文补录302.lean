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

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文
第五十七条　申请预购商品房预告登记，应当提交下列材料：
（一）申请书；
（二）申请人身份证明；
（三）已登记备案的商品房预售合同；
（四）当事人关于预告登记的约定；
（五）其他必要材料。
预售人未按约定与预购人申请预告登记的，预购人可以单方申请预告登记。
预购人单方申请预购商品房预告登记，预售人与预购人在商品房预售合同中对预告登记附有条件和期限的，预购人应当提交相应的证明材料。
分项义务 · 「申请预购商品房预告登记，应当提交下列材料：」
-/
def check_d00e61dcbfa1_57 := review .obligation 5
theorem rule_d00e61dcbfa1_57 (xs : List Item) :
    check_d00e61dcbfa1_57 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_d00e61dcbfa1_57 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_d00e61dcbfa1_57 (List.replicate 5 .yes) = .clear := by decide
example : check_d00e61dcbfa1_57 (List.replicate 5 .unknown) = .pending := by decide
example : check_d00e61dcbfa1_57 (List.replicate 4 .no) = .wrongCount := by decide

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文
第五十八条　申请预购商品房抵押权预告登记，应当提交下列材料：
（一）申请书；
（二）申请人身份证明；
（三）预购商品房预告登记证明；
（四）主债权合同；
（五）抵押合同；
（六）当事人关于预告登记的约定；
（七）其他必要材料。
分项义务 · 「申请预购商品房抵押权预告登记，应当提交下列材料：」
-/
def check_d00e61dcbfa1_58 := review .obligation 7
theorem rule_d00e61dcbfa1_58 (xs : List Item) :
    check_d00e61dcbfa1_58 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_d00e61dcbfa1_58 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_d00e61dcbfa1_58 (List.replicate 7 .yes) = .clear := by decide
example : check_d00e61dcbfa1_58 (List.replicate 7 .unknown) = .pending := by decide
example : check_d00e61dcbfa1_58 (List.replicate 6 .no) = .wrongCount := by decide

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文
第五十九条　申请房屋所有权转移预告登记，应当提交下列材料：
（一）申请书；
（二）申请人身份证明；
（三）房屋所有权证书；
（四）房屋所有权转让合同；
（五）当事人关于预告登记的约定；
（六）其他必要材料。
分项义务 · 「申请房屋所有权转移预告登记，应当提交下列材料：」
-/
def check_d00e61dcbfa1_59 := review .obligation 6
theorem rule_d00e61dcbfa1_59 (xs : List Item) :
    check_d00e61dcbfa1_59 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_d00e61dcbfa1_59 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_d00e61dcbfa1_59 (List.replicate 6 .yes) = .clear := by decide
example : check_d00e61dcbfa1_59 (List.replicate 6 .unknown) = .pending := by decide
example : check_d00e61dcbfa1_59 (List.replicate 5 .no) = .wrongCount := by decide

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文
第六十条　申请房屋抵押权预告登记，应当提交下列材料：
（一）申请书；
（二）申请人身份证明；
（三）房屋所有权证书或者房屋所有权转移登记的预告证明；
（四）主债权合同；
（五）抵押合同；
（六）当事人关于预告登记的约定；
（七）其他必要材料。
分项义务 · 「申请房屋抵押权预告登记，应当提交下列材料：」
-/
def check_d00e61dcbfa1_60 := review .obligation 7
theorem rule_d00e61dcbfa1_60 (xs : List Item) :
    check_d00e61dcbfa1_60 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_d00e61dcbfa1_60 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_d00e61dcbfa1_60 (List.replicate 7 .yes) = .clear := by decide
example : check_d00e61dcbfa1_60 (List.replicate 7 .unknown) = .pending := by decide
example : check_d00e61dcbfa1_60 (List.replicate 6 .no) = .wrongCount := by decide

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文
第六十一条　权利人、利害关系人认为房屋登记簿记载的事项有错误的，可以申请更正登记。申请更正登记应当提交下列材料：
（一）申请书；
（二）申请人身份证明；
（三）证明房屋登记簿记载错误的材料。
申请更正登记的事项涉及第三人房屋权利的，有关权利人应当共同申请。
利害关系人申请更正登记的，还应当提供权利人书面同意的证明。
房屋登记簿记载确有错误的，应当予以更正；需要更正房屋权属证书内容的，应当书面通知权利人换领房屋权属证书；房屋登记簿记载无误的，不予更正，并书面通知申请人。
分项义务 · 「申请更正登记应当提交下列材料：」
-/
def check_d00e61dcbfa1_61 := review .obligation 3
theorem rule_d00e61dcbfa1_61 (xs : List Item) :
    check_d00e61dcbfa1_61 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_d00e61dcbfa1_61 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_d00e61dcbfa1_61 (List.replicate 3 .yes) = .clear := by decide
example : check_d00e61dcbfa1_61 (List.replicate 3 .unknown) = .pending := by decide
example : check_d00e61dcbfa1_61 (List.replicate 2 .no) = .wrongCount := by decide

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文
第六十三条　利害关系人认为房屋登记簿记载的事项错误，房屋登记簿记载的房屋权利人不同意更正，且利害关系人不能提交人民法院、仲裁委员会已经发生法律效力的文书或者行政机关有效文件，证明房屋登记簿记载的有关内容侵害利害关系人的合法权益的，可以申请异议登记。申请异议登记应当提交下列材料：
（一）申请书；
（二）申请人身份证明；
（三）证明房屋登记簿记载错误的材料；
（四）其他必要材料。
分项义务 · 「申请异议登记应当提交下列材料：」
-/
def check_d00e61dcbfa1_63 := review .obligation 4
theorem rule_d00e61dcbfa1_63 (xs : List Item) :
    check_d00e61dcbfa1_63 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d00e61dcbfa1_63 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d00e61dcbfa1_63 (List.replicate 4 .yes) = .clear := by decide
example : check_d00e61dcbfa1_63 (List.replicate 4 .unknown) = .pending := by decide
example : check_d00e61dcbfa1_63 (List.replicate 3 .no) = .wrongCount := by decide

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文
第七十二条　依法建造房屋申请房屋所有权初始登记的，应当提交下列材料：
（一）申请书；
（二）申请人身份证明；
（三）宅基地使用权证明或者集体所有建设用地使用权证明；
（四）符合城乡规划要求的证明；
（五）房屋测绘报告或者村民住房平面图；
（六）其他必要材料。
申请村民住房所有权初始登记的，申请人还应当提交其属于房屋所在地农村集体经济组织成员的证明。
分项义务 · 「依法建造房屋申请房屋所有权初始登记的，应当提交下列材料：」
-/
def check_d00e61dcbfa1_72 := review .obligation 6
theorem rule_d00e61dcbfa1_72 (xs : List Item) :
    check_d00e61dcbfa1_72 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_d00e61dcbfa1_72 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_d00e61dcbfa1_72 (List.replicate 6 .yes) = .clear := by decide
example : check_d00e61dcbfa1_72 (List.replicate 6 .unknown) = .pending := by decide
example : check_d00e61dcbfa1_72 (List.replicate 5 .no) = .wrongCount := by decide

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文
第七十四条　申请房屋所有权转移登记的，应当提交下列材料：
（一）申请书；
（二）申请人身份证明；
（三）房屋所有权证书；
（四）宅基地使用权证明或者集体所有建设用地使用权证明；
（五）证明房屋所有权发生转移的材料；
（六）其他必要材料。
申请村民住房所有权转移登记的，还应当提交农村集体经济组织同意转移的证明。
农村集体经济组织申请房屋所有权转移登记的，还应当提交经村民会议或者由村民会议授权经村民代表会议同意的证明。
分项义务 · 「申请房屋所有权转移登记的，应当提交下列材料：」
-/
def check_d00e61dcbfa1_74 := review .obligation 6
theorem rule_d00e61dcbfa1_74 (xs : List Item) :
    check_d00e61dcbfa1_74 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_d00e61dcbfa1_74 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_d00e61dcbfa1_74 (List.replicate 6 .yes) = .clear := by decide
example : check_d00e61dcbfa1_74 (List.replicate 6 .unknown) = .pending := by decide
example : check_d00e61dcbfa1_74 (List.replicate 5 .no) = .wrongCount := by decide

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文
第七十五条　依法以乡镇、村企业的厂房等建筑物设立抵押，申请抵押权登记的，应当提交下列材料：
（一）申请书；
（二）申请人身份证明；
（三）主债权合同；
（四）抵押合同；
（五）集体所有建设用地使用权证明；
（六）房屋所有权证书；
（七）其他必要材料。
分项义务 · 「依法以乡镇、村企业的厂房等建筑物设立抵押，申请抵押权登记的，应当提交下列材料：」
-/
def check_d00e61dcbfa1_75 := review .obligation 7
theorem rule_d00e61dcbfa1_75 (xs : List Item) :
    check_d00e61dcbfa1_75 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_d00e61dcbfa1_75 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_d00e61dcbfa1_75 (List.replicate 7 .yes) = .clear := by decide
example : check_d00e61dcbfa1_75 (List.replicate 7 .unknown) = .pending := by decide
example : check_d00e61dcbfa1_75 (List.replicate 6 .no) = .wrongCount := by decide

/- 《长春市散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e756455b87b26
原文
第二条　在本市行政区域内从事水泥和预拌混凝土、预拌砂浆的生产、经营、运输、使用以及与其相关的监督管理活动，适用本条例。
地域和事项 · 「在本市行政区域内从事水泥和预拌混凝土、预拌砂浆的生产、经营、运输、使用以及与其相关的监督管理活动，适用本条例。」
-/
def domain_5123af847c24_2 : Domain := ⟨"吉林省", "长春市", "从事水泥和预拌混凝土、预拌砂浆的生产、经营、运输、使用以及与其相关的监督管理活动", false⟩
def check_5123af847c24_2 := route domain_5123af847c24_2
theorem rule_5123af847c24_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5123af847c24_2 p c fact other = .included ↔ territory domain_5123af847c24_2 p c ∧
    fact domain_5123af847c24_2.subject = .yes ∧ (domain_5123af847c24_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5123af847c24_2 p c fact other
example : check_5123af847c24_2 "吉林省" "长春市" (fun _ => .yes) .no = .included := by decide
example : check_5123af847c24_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5123af847c24_2 "吉林省" "长春市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长春市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba3676001fd9
原文
第二条　本条例适用于本市行政区域内的文物保护。
地域和事项 · 「本条例适用于本市行政区域内的文物保护。」
-/
def domain_5308d29a92f2_2 : Domain := ⟨"吉林省", "长春市", "的文物保护", false⟩
def check_5308d29a92f2_2 := route domain_5308d29a92f2_2
theorem rule_5308d29a92f2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5308d29a92f2_2 p c fact other = .included ↔ territory domain_5308d29a92f2_2 p c ∧
    fact domain_5308d29a92f2_2.subject = .yes ∧ (domain_5308d29a92f2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5308d29a92f2_2 p c fact other
example : check_5308d29a92f2_2 "吉林省" "长春市" (fun _ => .yes) .no = .included := by decide
example : check_5308d29a92f2_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5308d29a92f2_2 "吉林省" "长春市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长春市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882468a2e275c0
原文
第二条　本市行政区域内有关旅游业发展的规划引导、政策扶持、产业促进、服务和管理等活动，适用本条例。
地域和事项 · 「本市行政区域内有关旅游业发展的规划引导、政策扶持、产业促进、服务和管理等活动，适用本条例。」
-/
def domain_a355a167776d_2 : Domain := ⟨"吉林省", "长春市", "有关旅游业发展的规划引导、政策扶持、产业促进、服务和管理等活动", false⟩
def check_a355a167776d_2 := route domain_a355a167776d_2
theorem rule_a355a167776d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a355a167776d_2 p c fact other = .included ↔ territory domain_a355a167776d_2 p c ∧
    fact domain_a355a167776d_2.subject = .yes ∧ (domain_a355a167776d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a355a167776d_2 p c fact other
example : check_a355a167776d_2 "吉林省" "长春市" (fun _ => .yes) .no = .included := by decide
example : check_a355a167776d_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a355a167776d_2 "吉林省" "长春市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长春市无规定动物疫病区建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882470fd11038c
原文
第二条　在本市行政区域内从事动物饲养、屠宰、经营、隔离、无害化处理、运输和动物产品生产、经营、加工、贮藏、运输，以及无规定动物疫病区建设管理等活动，适用本条例。
地域和事项 · 「在本市行政区域内从事动物饲养、屠宰、经营、隔离、无害化处理、运输和动物产品生产、经营、加工、贮藏、运输，以及无规定动物疫病区建设管理等活动，适用本条例。」
-/
def domain_415d0b1a74dd_2 : Domain := ⟨"吉林省", "长春市", "从事动物饲养、屠宰、经营、隔离、无害化处理、运输和动物产品生产、经营、加工、贮藏、运输，以及无规定动物疫病区建设管理等活动", false⟩
def check_415d0b1a74dd_2 := route domain_415d0b1a74dd_2
theorem rule_415d0b1a74dd_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_415d0b1a74dd_2 p c fact other = .included ↔ territory domain_415d0b1a74dd_2 p c ∧
    fact domain_415d0b1a74dd_2.subject = .yes ∧ (domain_415d0b1a74dd_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_415d0b1a74dd_2 p c fact other
example : check_415d0b1a74dd_2 "吉林省" "长春市" (fun _ => .yes) .no = .included := by decide
example : check_415d0b1a74dd_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_415d0b1a74dd_2 "吉林省" "长春市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长春市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500188280fc3131a70
原文
第六条　市人民政府、区人民政府有关部门履行下列职责：
（一）建设主管部门负责停车场的规划、建设、使用和管理等工作；
（二）规划和自然资源主管部门负责停车场规划和用地审批、竣工规划核实和验收等工作；
（三）公安机关交通管理部门负责道路停车泊位的设置和机动车道路停放秩序的管理等工作；
（四）发展和改革主管部门负责政府定价、政府指导价的停车收费标准制定等工作；
（五）市场监督管理部门负责对经营性停车场的价格行为、无照经营行为进行监督管理等工作。
其他有关部门按照各自职责，做好停车场管理相关工作。
分项义务 · 「市人民政府、区人民政府有关部门履行下列职责：」
-/
def check_a13915b9f595_6 := review .obligation 5
theorem rule_a13915b9f595_6 (xs : List Item) :
    check_a13915b9f595_6 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_a13915b9f595_6 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_a13915b9f595_6 (List.replicate 5 .yes) = .clear := by decide
example : check_a13915b9f595_6 (List.replicate 5 .unknown) = .pending := by decide
example : check_a13915b9f595_6 (List.replicate 4 .no) = .wrongCount := by decide

/- 《长春市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500188280fc3131a70
原文
第二十一条　停车场经营者应当遵守下列规定：
（一）制定车辆停放、安全保障、消防等管理制度以及突发事件应急预案；
（二）在停车场入口处显著位置设置停车场标志和公示牌，公示牌应当标明停车场名称、停车泊位数量、收费标准、经营时间以及监督电话；
（三）保持照明、通讯、排水、通风、消防等设施的正常运行，保持场内交通标志和标线的清晰、准确、醒目和完好；
（四）配备满足停车场管理需求的管理人员；
（五）不得在停车区域阻碍车辆通行和停放；
（六）按照备案的停车泊位数量提供服务；
（七）法律、法规的其他规定。
对违法占用消防通道停车的，停车场经营者应当予以劝阻。对不听劝阻的，应当及时向所在地消防救援机构报告。
分项义务 · 「停车场经营者应当遵守下列规定：」
-/
def check_a13915b9f595_21 := review .obligation 7
theorem rule_a13915b9f595_21 (xs : List Item) :
    check_a13915b9f595_21 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_a13915b9f595_21 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_a13915b9f595_21 (List.replicate 7 .yes) = .clear := by decide
example : check_a13915b9f595_21 (List.replicate 7 .unknown) = .pending := by decide
example : check_a13915b9f595_21 (List.replicate 6 .no) = .wrongCount := by decide

/- 《长春市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500188280fc3131a70
原文
第二十二条　机动车驾驶人在公共停车场停车时，应当遵守下列规定：
（一）服从停车场管理人员指挥，有序停放车辆；
（二）按照公示的收费标准交纳停车费；
（三）正确使用停车场设施、设备；
（四）非残疾人专用车辆不得占用残疾人专用停车泊位；
（五）非电动汽车不得占用电动汽车停车泊位；
（六）法律、法规的其他规定。
分项义务 · 「机动车驾驶人在公共停车场停车时，应当遵守下列规定：」
-/
def check_a13915b9f595_22 := review .obligation 6
theorem rule_a13915b9f595_22 (xs : List Item) :
    check_a13915b9f595_22 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_a13915b9f595_22 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_a13915b9f595_22 (List.replicate 6 .yes) = .clear := by decide
example : check_a13915b9f595_22 (List.replicate 6 .unknown) = .pending := by decide
example : check_a13915b9f595_22 (List.replicate 5 .no) = .wrongCount := by decide

/- 《长春市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500188280fc3131a70
原文
第二十八条　施划道路停车泊位应当符合下列要求：
（一）不影响行人、车辆通行及消防安全；
（二）符合区域道路停车总量控制要求；
（三）与区域停放车辆供求状况、车辆通行条件和道路承载能力相适应。
分项义务 · 「施划道路停车泊位应当符合下列要求：」
-/
def check_a13915b9f595_28 := review .obligation 3
theorem rule_a13915b9f595_28 (xs : List Item) :
    check_a13915b9f595_28 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_a13915b9f595_28 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_a13915b9f595_28 (List.replicate 3 .yes) = .clear := by decide
example : check_a13915b9f595_28 (List.replicate 3 .unknown) = .pending := by decide
example : check_a13915b9f595_28 (List.replicate 2 .no) = .wrongCount := by decide

/- 《长春市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500188280fc3131a70
原文
第二十九条　有下列情形之一的，公安机关交通管理部门应当会同建设主管部门对道路停车泊位进行调整：
（一）道路交通状况发生变化，道路停车泊位已经影响车辆、行人通行的；
（二）道路周边的公共停车场已经能够满足停车需求的；
（三）因城市基础设施建设或者其他公共项目建设需要调整的；
（四）其他需要调整的情形。
道路停车泊位被撤除的，公安机关交通管理部门应当及时组织清除其标志、标线、标牌。
列举情形之一 · 「有下列情形之一的，公安机关交通管理部门应当会同建设主管部门对道路停车泊位进行调整：」
-/
def check_a13915b9f595_29 := review .alternative 4
theorem rule_a13915b9f595_29 (xs : List Item) :
    check_a13915b9f595_29 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_a13915b9f595_29 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_a13915b9f595_29 (List.replicate 4 .no) = .clear := by decide
example : check_a13915b9f595_29 (List.replicate 4 .unknown) = .pending := by decide
example : check_a13915b9f595_29 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《长春市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500188280fc3131a70
原文
第三十二条　收费道路停车泊位管理者应当遵守下列规定：
（一）制定相关管理制度；
（二）标志、标线清晰、醒目、规范，设施、设备运行正常；
（三）工作人员佩戴统一标志上岗；
（四）在显著位置设置公示牌，明示收费依据、收费标准、计费方式等信息，采用电子计费的，在显著位置明示使用说明；
（五）法律、法规的其他规定。
分项义务 · 「收费道路停车泊位管理者应当遵守下列规定：」
-/
def check_a13915b9f595_32 := review .obligation 5
theorem rule_a13915b9f595_32 (xs : List Item) :
    check_a13915b9f595_32 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_a13915b9f595_32 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_a13915b9f595_32 (List.replicate 5 .yes) = .clear := by decide
example : check_a13915b9f595_32 (List.replicate 5 .unknown) = .pending := by decide
example : check_a13915b9f595_32 (List.replicate 4 .no) = .wrongCount := by decide

/- 《长春市档案安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef43eed1b2c32
原文
第二条　本市行政区域内市、县（市）、区的档案安全保护工作，均适用本条例。
地域和事项 · 「本市行政区域内市、县（市）、区的档案安全保护工作，均适用本条例。」
-/
def domain_9ee2f44c6a15_2 : Domain := ⟨"吉林省", "长春市", "市、县（市）、区的档案安全保护工作", false⟩
def check_9ee2f44c6a15_2 := route domain_9ee2f44c6a15_2
theorem rule_9ee2f44c6a15_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9ee2f44c6a15_2 p c fact other = .included ↔ territory domain_9ee2f44c6a15_2 p c ∧
    fact domain_9ee2f44c6a15_2.subject = .yes ∧ (domain_9ee2f44c6a15_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9ee2f44c6a15_2 p c fact other
example : check_9ee2f44c6a15_2 "吉林省" "长春市" (fun _ => .yes) .no = .included := by decide
example : check_9ee2f44c6a15_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9ee2f44c6a15_2 "吉林省" "长春市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长春市档案安全保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef43eed1b2c32
原文
第三十四条　档案管理人员在提供档案时必须遵守下列规定：
（一）提供利用档案时必须办理借阅手续；
（二）对需要保密的档案应当严格按照审批程序办理借阅；
（三）档案馆的档案原件一般不得借出馆外，如有特殊需要，必须经主管领导人批准方可借出馆外；
（四）对用后返还的档案应当进行检查，如有丢页、污损、毁坏等情况要及时补救。
分项义务 · 「档案管理人员在提供档案时必须遵守下列规定：」
-/
def check_9ee2f44c6a15_34 := review .obligation 4
theorem rule_9ee2f44c6a15_34 (xs : List Item) :
    check_9ee2f44c6a15_34 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_9ee2f44c6a15_34 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_9ee2f44c6a15_34 (List.replicate 4 .yes) = .clear := by decide
example : check_9ee2f44c6a15_34 (List.replicate 4 .unknown) = .pending := by decide
example : check_9ee2f44c6a15_34 (List.replicate 3 .no) = .wrongCount := by decide

/- 《长春市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666b2e8d34b72
原文
第二十八条　用地单位在向林业行政主管部门提出使用林地申请时，必须提供下列文件：
（一）用地单位的申请报告；
（二）所使用林地的权属凭证；
（三）使用林地项目设计书及交纳林地补偿费、林木补偿费、森林植被恢复费和安置补助费协议书，采伐林木的，还应当有采伐林木申请和采伐林木设计书；
（四）占用、征用林地的，还应当提供县级以上人民政府按照国家基本建设程序批准的设计任务书或者批准文件。
分项义务 · 「用地单位在向林业行政主管部门提出使用林地申请时，必须提供下列文件：」
-/
def check_08b28a7c83e7_28 := review .obligation 4
theorem rule_08b28a7c83e7_28 (xs : List Item) :
    check_08b28a7c83e7_28 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_08b28a7c83e7_28 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_08b28a7c83e7_28 (List.replicate 4 .yes) = .clear := by decide
example : check_08b28a7c83e7_28 (List.replicate 4 .unknown) = .pending := by decide
example : check_08b28a7c83e7_28 (List.replicate 3 .no) = .wrongCount := by decide

/- 《长春市残疾人保障若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f680a936dd
原文
第二条　本市行政区域内的残疾人保障，适用本规定。
地域和事项 · 「本市行政区域内的残疾人保障，适用本规定。」
-/
def domain_173809891173_2 : Domain := ⟨"吉林省", "长春市", "的残疾人保障", false⟩
def check_173809891173_2 := route domain_173809891173_2
theorem rule_173809891173_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_173809891173_2 p c fact other = .included ↔ territory domain_173809891173_2 p c ∧
    fact domain_173809891173_2.subject = .yes ∧ (domain_173809891173_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_173809891173_2 p c fact other
example : check_173809891173_2 "吉林省" "长春市" (fun _ => .yes) .no = .included := by decide
example : check_173809891173_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_173809891173_2 "吉林省" "长春市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长春市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188298650b17fa1
原文
第二条　本条例适用于本市行政区域内水资源的开发、利用、节约、保护和管理，任何单位和个人均须遵守本条例。
地域和事项 · 「本条例适用于本市行政区域内水资源的开发、利用、节约、保护和管理，任何单位和个人均须遵守本条例。」
-/
def domain_16ca5008cc00_2 : Domain := ⟨"吉林省", "长春市", "水资源的开发、利用、节约、保护和管理，任何单位和个人均须遵守本条例", false⟩
def check_16ca5008cc00_2 := route domain_16ca5008cc00_2
theorem rule_16ca5008cc00_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_16ca5008cc00_2 p c fact other = .included ↔ territory domain_16ca5008cc00_2 p c ∧
    fact domain_16ca5008cc00_2.subject = .yes ∧ (domain_16ca5008cc00_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_16ca5008cc00_2 p c fact other
example : check_16ca5008cc00_2 "吉林省" "长春市" (fun _ => .yes) .no = .included := by decide
example : check_16ca5008cc00_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_16ca5008cc00_2 "吉林省" "长春市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长春市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4fd997e2b
原文
第三条　本条例适用于本市行政区域内永久基本农田的划定、保护和监督管理。
地域和事项 · 「本条例适用于本市行政区域内永久基本农田的划定、保护和监督管理。」
-/
def domain_ed6aa9107147_3 : Domain := ⟨"吉林省", "长春市", "永久基本农田的划定、保护和监督管理", false⟩
def check_ed6aa9107147_3 := route domain_ed6aa9107147_3
theorem rule_ed6aa9107147_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ed6aa9107147_3 p c fact other = .included ↔ territory domain_ed6aa9107147_3 p c ∧
    fact domain_ed6aa9107147_3.subject = .yes ∧ (domain_ed6aa9107147_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_ed6aa9107147_3 p c fact other
example : check_ed6aa9107147_3 "吉林省" "长春市" (fun _ => .yes) .no = .included := by decide
example : check_ed6aa9107147_3 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ed6aa9107147_3 "吉林省" "长春市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长春市永久基本农田保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666b4fd997e2b
原文
第二十七条　市、县级人民政府应当与下一级人民政府签订永久基本农田保护责任书，乡级人民政府应当与农村集体经济组织或者村民委员会签订永久基本农田保护责任书。
责任书应当包括下列内容：
（一）永久基本农田的范围、面积、地块；
（二）永久基本农田的等级；
（三）保护措施；
（四）当事人的权利与义务；
（五）奖励与处罚。
农业承包合同应当载明承包农户和专业队（组）对永久基本农田的保护责任。
分项义务 · 「责任书应当包括下列内容：」
-/
def check_ed6aa9107147_27 := review .obligation 5
theorem rule_ed6aa9107147_27 (xs : List Item) :
    check_ed6aa9107147_27 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_ed6aa9107147_27 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_ed6aa9107147_27 (List.replicate 5 .yes) = .clear := by decide
example : check_ed6aa9107147_27 (List.replicate 5 .unknown) = .pending := by decide
example : check_ed6aa9107147_27 (List.replicate 4 .no) = .wrongCount := by decide

/- 《长春市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f1d5f1b0a65
原文
第二条　本市行政区域内海绵城市规划建设、运行维护和监督管理等活动，适用本条例。
本条例所称海绵城市，是指通过加强城市规划建设管理，充分发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，提升城市蓄水、渗水和涵养水的能力，有效控制雨水径流，实现水的自然积存、自然渗透、自然净化的城市发展方式。
地域和事项 · 「本市行政区域内海绵城市规划建设、运行维护和监督管理等活动，适用本条例。」
-/
def domain_8538a111b5d9_2 : Domain := ⟨"吉林省", "长春市", "海绵城市规划建设、运行维护和监督管理等活动", false⟩
def check_8538a111b5d9_2 := route domain_8538a111b5d9_2
theorem rule_8538a111b5d9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8538a111b5d9_2 p c fact other = .included ↔ territory domain_8538a111b5d9_2 p c ∧
    fact domain_8538a111b5d9_2.subject = .yes ∧ (domain_8538a111b5d9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8538a111b5d9_2 p c fact other
example : check_8538a111b5d9_2 "吉林省" "长春市" (fun _ => .yes) .no = .included := by decide
example : check_8538a111b5d9_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8538a111b5d9_2 "吉林省" "长春市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长春市燃放烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7f9f63887
原文
第八条　燃放烟花爆竹应当遵守下列规定：
（一）不得向人群、车辆、建筑物抛掷烟花爆竹；
（二）不得在建筑物内、屋顶、楼房阳台、楼道燃放或者向外抛掷烟花爆竹；
（三）不得妨碍行人、车辆安全通行；
（四）不得采用其他危害国家、集体和他人人身、财产安全的方式燃放烟花爆竹。
分项义务 · 「燃放烟花爆竹应当遵守下列规定：」
-/
def check_6ec4b6f58f1c_8 := review .obligation 4
theorem rule_6ec4b6f58f1c_8 (xs : List Item) :
    check_6ec4b6f58f1c_8 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_6ec4b6f58f1c_8 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_6ec4b6f58f1c_8 (List.replicate 4 .yes) = .clear := by decide
example : check_6ec4b6f58f1c_8 (List.replicate 4 .unknown) = .pending := by decide
example : check_6ec4b6f58f1c_8 (List.replicate 3 .no) = .wrongCount := by decide

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文
第二十八条　使用液化石油气气瓶供应燃气的经营企业，应当遵守下列规定：
（一）不得用不合格的液化石油气气瓶充装液化石油气；
（二）不得用液化石油气槽车直接向液化石油气气瓶充装液化石油气；
（三）不得用液化石油气气瓶相互转充液化石油气；
（四）不得购买或销售无出厂合格证的液化石油气；
（五）不得在公共建筑和居民住宅建筑内集中存放装有液化石油气的气瓶；
（六）不得擅自为非自有气瓶充装液化石油气；
（七）不得销售未经许可的充装单位充装的液化石油气；
（八）不得销售充装单位擅自为非自有气瓶充装的液化石油气；
（九）应当抽出残液后充装液化石油气；
（十）按法定计量单位计量，保证足量，并公开价格；
（十一）按照国家规定将液化石油气气瓶定期送检，及时更新。
分项义务 · 「使用液化石油气气瓶供应燃气的经营企业，应当遵守下列规定：」
-/
def check_efdbfeede6b7_28 := review .obligation 11
theorem rule_efdbfeede6b7_28 (xs : List Item) :
    check_efdbfeede6b7_28 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_efdbfeede6b7_28 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_efdbfeede6b7_28 (List.replicate 11 .yes) = .clear := by decide
example : check_efdbfeede6b7_28 (List.replicate 11 .unknown) = .pending := by decide
example : check_efdbfeede6b7_28 (List.replicate 10 .no) = .wrongCount := by decide

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文
第四十四条　燃气用户应当遵守下列规定：
（一）遵守安全用气规则，使用合格的燃气燃烧器具和气瓶；
（二）按照约定支付燃气费用；
（三）配合燃气经营企业依法进行安全检查、维修；
（四）管道燃气经营企业需要入户操作公用阀门时，予以配合；
（五）发现燃气设施存在异常情况，立即停止使用并告知燃气经营企业；
（六）及时更换国家明令淘汰或者已超过使用年限的燃气燃烧器具、连接胶（软）管等。
单位燃气用户还应当建立健全安全管理制度，加强操作维护人员燃气安全知识和操作技能的培训。
分项义务 · 「燃气用户应当遵守下列规定：」
-/
def check_efdbfeede6b7_44 := review .obligation 6
theorem rule_efdbfeede6b7_44 (xs : List Item) :
    check_efdbfeede6b7_44 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_efdbfeede6b7_44 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_efdbfeede6b7_44 (List.replicate 6 .yes) = .clear := by decide
example : check_efdbfeede6b7_44 (List.replicate 6 .unknown) = .pending := by decide
example : check_efdbfeede6b7_44 (List.replicate 5 .no) = .wrongCount := by decide

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文
第四十五条　餐饮场所的燃气用户除遵守第四十四条规定外，还应当遵守下列规定：
（一）不得在地下室、半地下室、人员密集场所的用餐区以及不具备安全条件的场所使用液化石油气；
（二）燃气设施设备的放置和使用符合国家有关标准和要求；
（三）使用液化石油气应当与燃气经营企业签订安全供气合同，使用取得燃气经营许可证的供应企业提供的合格的液化石油气气瓶，并留存记载液化石油气气瓶注册登记代码的购气凭证；
（四）用气场所安装燃气气体浓度报警装置，并配备干粉灭火器等消防器材；
（五）不得使用无警示标签、无充装标识、过期或者报废的气瓶；
（六）定期进行燃气安全检查，并制定燃气安全应急处置方案。
本条例所称餐饮场所，是指从事餐饮服务的企业、个体工商户，机关、企事业单位以及其他单位的食堂或者餐厅。
分项义务 · 「餐饮场所的燃气用户除遵守第四十四条规定外，还应当遵守下列规定：」
-/
def check_efdbfeede6b7_45 := review .obligation 6
theorem rule_efdbfeede6b7_45 (xs : List Item) :
    check_efdbfeede6b7_45 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_efdbfeede6b7_45 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_efdbfeede6b7_45 (List.replicate 6 .yes) = .clear := by decide
example : check_efdbfeede6b7_45 (List.replicate 6 .unknown) = .pending := by decide
example : check_efdbfeede6b7_45 (List.replicate 5 .no) = .wrongCount := by decide

/- 《长春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a96f8da04dc
原文
第二十五条　生活垃圾分类投放管理责任人应当履行下列职责：
（一）建立生活垃圾分类投放管理制度；
（二）对生活垃圾分类投放工作进行宣传、引导，对不符合分类投放要求的行为予以劝告、制止；
（三）根据生活垃圾产生的数量和分类方法，按照相关规定设置生活垃圾分类收集容器，并保持生活垃圾分类收集容器完好和整洁美观；出现破旧、污损或者丢失的，及时维修、更换、清洗或者补设；
（四）明确不同种类生活垃圾的投放时间、地点，分类暂存生活垃圾；
（五）将分类投放的生活垃圾分类收集、分类运输，或者交由政府通过招投标方式依法确定的服务企业上门分类收集、运输；
（六）指导、督促生活垃圾分类投放单位和个人按照生活垃圾分类标准分类投放生活垃圾；
（七）及时制止翻拣、混合已分类投放的生活垃圾的行为；
（八）按照规定及时向所在地城市管理主管部门报送生活垃圾分类投放的相关数据；
（九）法律、法规规定的其他职责。
乡（镇）人民政府、街道办事处应当与生活垃圾分类投放管理责任人签订责任书。
分项义务 · 「生活垃圾分类投放管理责任人应当履行下列职责：」
-/
def check_37a5d2476fb6_25 := review .obligation 9
theorem rule_37a5d2476fb6_25 (xs : List Item) :
    check_37a5d2476fb6_25 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_37a5d2476fb6_25 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_37a5d2476fb6_25 (List.replicate 9 .yes) = .clear := by decide
example : check_37a5d2476fb6_25 (List.replicate 9 .unknown) = .pending := by decide
example : check_37a5d2476fb6_25 (List.replicate 8 .no) = .wrongCount := by decide

/- 《长春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a96f8da04dc
原文
第三十三条　从事生活垃圾分类处置的单位应当遵守下列规定：
（一）按照规定配置处理设施以及相应的管理人员和操作人员；
（二）对生活垃圾进行称重计量，记录每日生活垃圾的处置种类和数量，将相关数据及时报送市、县（市）区城市管理主管部门；
（三）按照规定处理生活垃圾处置过程中产生的污水、废气、废渣、粉尘等，定期进行水、气、噪声、土壤等环境影响监测，防止污染周边环境；
（四）对生活垃圾处理设施的性能和环保指标进行检测、评价，并向所在地城市管理主管部门报告检测、评价结果；
（五）不得擅自停业、歇业；
（六）国家、省和本市有关生活垃圾分类处置的其他规定。
分项义务 · 「从事生活垃圾分类处置的单位应当遵守下列规定：」
-/
def check_37a5d2476fb6_33 := review .obligation 6
theorem rule_37a5d2476fb6_33 (xs : List Item) :
    check_37a5d2476fb6_33 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_37a5d2476fb6_33 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_37a5d2476fb6_33 (List.replicate 6 .yes) = .clear := by decide
example : check_37a5d2476fb6_33 (List.replicate 6 .unknown) = .pending := by decide
example : check_37a5d2476fb6_33 (List.replicate 5 .no) = .wrongCount := by decide

/- 《长春市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a454f680a78
原文
第二十条　住宅小区电梯管理应当遵守下列规定：
（一）开发建设单位、业主大会或者业主委员会与物业服务企业签订物业服务合同时，应当确定电梯安全使用管理方面的权利、义务；
（二）物业服务企业应当每六个月公开一次电梯安全管理的相关记录和电梯运行维护费用使用情况；
（三）业主应当配合物业服务企业做好电梯使用管理工作，监督物业服务企业履行电梯使用管理职责。
分项义务 · 「住宅小区电梯管理应当遵守下列规定：」
-/
def check_e17ad2032e30_20 := review .obligation 3
theorem rule_e17ad2032e30_20 (xs : List Item) :
    check_e17ad2032e30_20 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_e17ad2032e30_20 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_e17ad2032e30_20 (List.replicate 3 .yes) = .clear := by decide
example : check_e17ad2032e30_20 (List.replicate 3 .unknown) = .pending := by decide
example : check_e17ad2032e30_20 (List.replicate 2 .no) = .wrongCount := by decide

/- 《长春市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a454f680a78
原文
第二十五条　乘客乘用电梯时，应当遵守安全使用说明和注意事项，不得有下列行为：
（一）乘用明示处于非正常状态下的电梯；
（二）采用非正常手段开启电梯层门或者轿门；
（三）拆除、毁坏电梯的部件或者标志；
（四）乘用超过额定载荷的电梯或者运载超过额定载荷的货物；
（五）违反电梯安全警示标志操作电梯；
（六）其他危及电梯安全运行的行为。
学龄前儿童应当在具有看护能力的成年人的看护下乘用电梯。
乘用的电梯发生故障时，乘客应当及时与电梯安全管理人员取得联系，服从电梯安全管理人员的指挥。
分项禁止 · 「乘客乘用电梯时，应当遵守安全使用说明和注意事项，不得有下列行为：」
-/
def check_e17ad2032e30_25 := review .prohibition 6
theorem rule_e17ad2032e30_25 (xs : List Item) :
    check_e17ad2032e30_25 xs = .prohibited ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 6 xs
example : check_e17ad2032e30_25 (.yes :: List.replicate 5 .unknown) = .prohibited := by decide
example : check_e17ad2032e30_25 (List.replicate 6 .no) = .clear := by decide
example : check_e17ad2032e30_25 (List.replicate 6 .unknown) = .pending := by decide
example : check_e17ad2032e30_25 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《长春市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a454f680a78
原文
第二十八条　电梯维护保养单位应当与电梯使用管理单位签订维护保养合同，维护保养合同应当包括下列内容：
（一）双方在电梯维护保养中的权利、义务；
（二）电梯维护保养的施工性质、内容、执行的标准；
（三）电梯维护保养起止日期和维护保养的频次；
（四）协助电梯使用管理单位编制电梯突发事件和安全事故应急处置预案的义务；
（五）故障报修和应急救援抵达时间；
（六）其他需要约定的内容。
分项义务 · 「电梯维护保养单位应当与电梯使用管理单位签订维护保养合同，维护保养合同应当包括下列内容：」
-/
def check_e17ad2032e30_28 := review .obligation 6
theorem rule_e17ad2032e30_28 (xs : List Item) :
    check_e17ad2032e30_28 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_e17ad2032e30_28 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_e17ad2032e30_28 (List.replicate 6 .yes) = .clear := by decide
example : check_e17ad2032e30_28 (List.replicate 6 .unknown) = .pending := by decide
example : check_e17ad2032e30_28 (List.replicate 5 .no) = .wrongCount := by decide

/- 《长春市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8a454f680a78
原文
第三十三条　电梯检验、检测机构应当遵守下列规定：
（一）检验、检测、安全评估活动符合国家和省相关规定；
（二）出具检验、检测报告或者安全评估报告，并对出具的报告负责；
（三）对检验、检测、安全评估活动中知悉的商业秘密负有保密义务；
（四）检验、检测、安全评估活动中发现电梯存在事故隐患的，应当书面告知电梯使用管理单位采取相应措施；属于严重事故隐患的，还应当书面向电梯所在地的特种设备监管部门报告。
分项义务 · 「电梯检验、检测机构应当遵守下列规定：」
-/
def check_e17ad2032e30_33 := review .obligation 4
theorem rule_e17ad2032e30_33 (xs : List Item) :
    check_e17ad2032e30_33 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_e17ad2032e30_33 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_e17ad2032e30_33 (List.replicate 4 .yes) = .clear := by decide
example : check_e17ad2032e30_33 (List.replicate 4 .unknown) = .pending := by decide
example : check_e17ad2032e30_33 (List.replicate 3 .no) = .wrongCount := by decide

/- 《长春市知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0137e073a0059
原文
第二条　本市行政区域内知识产权创造、运用、保护、管理、服务以及相关活动，适用本条例。
本条例所称知识产权是权利人依法就下列客体享有的专有的权利：
（一）作品；
（二）发明、实用新型、外观设计；
（三）商标；
（四）地理标志；
（五）商业秘密；
（六）集成电路布图设计；
（七）植物新品种；
（八）法律规定的其他客体。
地域和事项 · 「本市行政区域内知识产权创造、运用、保护、管理、服务以及相关活动，适用本条例。」
-/
def domain_1aab154be14b_2 : Domain := ⟨"吉林省", "长春市", "知识产权创造、运用、保护、管理、服务以及相关活动", false⟩
def check_1aab154be14b_2 := route domain_1aab154be14b_2
theorem rule_1aab154be14b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1aab154be14b_2 p c fact other = .included ↔ territory domain_1aab154be14b_2 p c ∧
    fact domain_1aab154be14b_2.subject = .yes ∧ (domain_1aab154be14b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1aab154be14b_2 p c fact other
example : check_1aab154be14b_2 "吉林省" "长春市" (fun _ => .yes) .no = .included := by decide
example : check_1aab154be14b_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1aab154be14b_2 "吉林省" "长春市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长春市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666aae09c4a5d
原文
第二条　本市行政区域内的社会急救医疗及其监督管理活动，适用本条例。
地域和事项 · 「本市行政区域内的社会急救医疗及其监督管理活动，适用本条例。」
-/
def domain_ce4d30c74586_2 : Domain := ⟨"吉林省", "长春市", "的社会急救医疗及其监督管理活动", false⟩
def check_ce4d30c74586_2 := route domain_ce4d30c74586_2
theorem rule_ce4d30c74586_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ce4d30c74586_2 p c fact other = .included ↔ territory domain_ce4d30c74586_2 p c ∧
    fact domain_ce4d30c74586_2.subject = .yes ∧ (domain_ce4d30c74586_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ce4d30c74586_2 p c fact other
example : check_ce4d30c74586_2 "吉林省" "长春市" (fun _ => .yes) .no = .included := by decide
example : check_ce4d30c74586_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ce4d30c74586_2 "吉林省" "长春市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长春市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666aae09c4a5d
原文
第十三条　急救中心应当履行下列职责：
（一）健全社会急救医疗网络制度，保证社会急救医疗网络正常运作；
（二）对急救站（点）进行业务指导和管理；
（三）负责本行政区域内社会急救医疗的组织、调度工作；
（四）设置“120”呼叫受理系统和指挥中心，设立“120”急救呼叫电话，二十四小时受理急救呼叫；
（五）负责急救医疗资料的登记、汇总、统计、保管、审查和上报工作；
（六）负责大型社会公益活动的急救医疗保障及突发事件的紧急医疗救援工作；
（七）组织培训考核调度员、院前医疗急救人员，开展医疗急救科学研究和宣传教育；
（八）法律、法规规定的其他职责。
分项义务 · 「急救中心应当履行下列职责：」
-/
def check_ce4d30c74586_13 := review .obligation 8
theorem rule_ce4d30c74586_13 (xs : List Item) :
    check_ce4d30c74586_13 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_ce4d30c74586_13 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_ce4d30c74586_13 (List.replicate 8 .yes) = .clear := by decide
example : check_ce4d30c74586_13 (List.replicate 8 .unknown) = .pending := by decide
example : check_ce4d30c74586_13 (List.replicate 7 .no) = .wrongCount := by decide

/- 《长春市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666aae09c4a5d
原文
第十九条　急救站（点）应当履行下列职责：
（一）服从急救中心的统一调度，负责患者的现场救护、途中监护和转送等院前医疗急救工作；
（二）按照相关规定做好急救医疗资料的登记、保管和上报工作；
（三）开展急救知识的宣传普及；
（四）法律、法规规定的其他职责。
分项义务 · 「急救站（点）应当履行下列职责：」
-/
def check_ce4d30c74586_19 := review .obligation 4
theorem rule_ce4d30c74586_19 (xs : List Item) :
    check_ce4d30c74586_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_ce4d30c74586_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_ce4d30c74586_19 (List.replicate 4 .yes) = .clear := by decide
example : check_ce4d30c74586_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_ce4d30c74586_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《长春市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666aae09c4a5d
原文
第二十四条　具有下列情形之一的，院前医疗急救人员应当按照就近、就急、满足专业需要的原则将患者送往相应的医疗机构，除本条第四项的情形外，应当告知患者或者其监护人、近亲属理由并如实记录，患者或者其监护人、近亲属应当配合：
（一）患者病情危急或者有生命危险的；
（二）患者为传染病病人、疑似传染病病人，依法需要隔离治疗的；
（三）患者或者其监护人、近亲属要求送往其指定的医疗机构，但是拒绝签字确认自行承担风险的；
（四）患者处于昏迷状态，且无监护人、近亲属在场的；
（五）应对突发事件需要的；
（六）法律、法规规定的其他情形。
列举情形之一 · 「具有下列情形之一的，院前医疗急救人员应当按照就近、就急、满足专业需要的原则将患者送往相应的医疗机构，除本条第四项的情形外，应当告知患者或者其监护人、近亲属理由并如实记录，患者或者其监护人、近亲属应当配合：」
-/
def check_ce4d30c74586_24 := review .alternative 6
theorem rule_ce4d30c74586_24 (xs : List Item) :
    check_ce4d30c74586_24 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_ce4d30c74586_24 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_ce4d30c74586_24 (List.replicate 6 .no) = .clear := by decide
example : check_ce4d30c74586_24 (List.replicate 6 .unknown) = .pending := by decide
example : check_ce4d30c74586_24 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文
第二条　本条例适用于本市行政区域内的科技创新及其相关活动。
地域和事项 · 「本条例适用于本市行政区域内的科技创新及其相关活动。」
-/
def domain_61cff7ee9619_2 : Domain := ⟨"吉林省", "长春市", "的科技创新及其相关活动", false⟩
def check_61cff7ee9619_2 := route domain_61cff7ee9619_2
theorem rule_61cff7ee9619_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_61cff7ee9619_2 p c fact other = .included ↔ territory domain_61cff7ee9619_2 p c ∧
    fact domain_61cff7ee9619_2.subject = .yes ∧ (domain_61cff7ee9619_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_61cff7ee9619_2 p c fact other
example : check_61cff7ee9619_2 "吉林省" "长春市" (fun _ => .yes) .no = .included := by decide
example : check_61cff7ee9619_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_61cff7ee9619_2 "吉林省" "长春市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长春市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec75392c30
原文
第二条　本市行政区域内开展维护和增进公民心理健康、预防和治疗精神障碍、促进精神障碍患者康复的活动，适用本条例。
地域和事项 · 「本市行政区域内开展维护和增进公民心理健康、预防和治疗精神障碍、促进精神障碍患者康复的活动，适用本条例。」
-/
def domain_8107e6000256_2 : Domain := ⟨"吉林省", "长春市", "开展维护和增进公民心理健康、预防和治疗精神障碍、促进精神障碍患者康复的活动", false⟩
def check_8107e6000256_2 := route domain_8107e6000256_2
theorem rule_8107e6000256_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8107e6000256_2 p c fact other = .included ↔ territory domain_8107e6000256_2 p c ∧
    fact domain_8107e6000256_2.subject = .yes ∧ (domain_8107e6000256_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8107e6000256_2 p c fact other
example : check_8107e6000256_2 "吉林省" "长春市" (fun _ => .yes) .no = .included := by decide
example : check_8107e6000256_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8107e6000256_2 "吉林省" "长春市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长春市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec75392c30
原文
第二十一条　单位或者个人可以依法设立心理咨询机构，提供心理咨询服务。
心理咨询机构应当在开业之日起三十日内到卫生计生部门备案。
备案应当提供下列材料：
（一）心理咨询机构的营业执照或者登记证书；
（二）心理咨询人员及其他从业人员的资质证书；
（三）营业场所的产权证明或者在租赁管理部门备案的租赁合同；
（四）法律、法规规定的其他开业证明材料。
备案内容发生变更的，应当在变更发生之日起三十日内到卫生计生部门办理备案变更手续。
心理咨询人员应当按照心理咨询师国家职业标准，经考试合格取得国家职业资格证书，并在依法设立的心理咨询机构或者精神卫生医疗机构实习一年，经实习单位考核合格后，方可从事心理咨询服务。
分项义务 · 「备案应当提供下列材料：」
-/
def check_8107e6000256_21 := review .obligation 4
theorem rule_8107e6000256_21 (xs : List Item) :
    check_8107e6000256_21 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_8107e6000256_21 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_8107e6000256_21 (List.replicate 4 .yes) = .clear := by decide
example : check_8107e6000256_21 (List.replicate 4 .unknown) = .pending := by decide
example : check_8107e6000256_21 (List.replicate 3 .no) = .wrongCount := by decide

/- 《长春市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170850120710ca8
原文
第三条　本条例适用于本市行政区域内的统计活动和对统计工作的监督管理。
地域和事项 · 「本条例适用于本市行政区域内的统计活动和对统计工作的监督管理。」
-/
def domain_b878de13e74a_3 : Domain := ⟨"吉林省", "长春市", "的统计活动和对统计工作的监督管理", false⟩
def check_b878de13e74a_3 := route domain_b878de13e74a_3
theorem rule_b878de13e74a_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b878de13e74a_3 p c fact other = .included ↔ territory domain_b878de13e74a_3 p c ∧
    fact domain_b878de13e74a_3.subject = .yes ∧ (domain_b878de13e74a_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_b878de13e74a_3 p c fact other
example : check_b878de13e74a_3 "吉林省" "长春市" (fun _ => .yes) .no = .included := by decide
example : check_b878de13e74a_3 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b878de13e74a_3 "吉林省" "长春市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长春市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170850120710ca8
原文
第八条　市、县（市）区、乡（镇）人民政府，市、县（市）区人民政府统计机构和有关部门及其负责人应当保障统计活动依法进行，不得实施下列行为：
（一）侵犯统计机构、统计人员独立行使统计调查、统计报告、统计监督职权；
（二）自行修改统计机构、统计人员依法搜集、整理的统计资料或者编造虚假统计数据；
（三）以任何方式要求统计机构、统计人员或者其他单位、人员伪造、篡改统计资料；
（四）以任何方式授意、指使、强令统计调查对象或者其他单位、人员编造虚假统计资料；
（五）对依法履行职责或者拒绝、抵制统计违法行为的统计人员打击报复。
分项禁止 · 「市、县（市）区、乡（镇）人民政府，市、县（市）区人民政府统计机构和有关部门及其负责人应当保障统计活动依法进行，不得实施下列行为：」
-/
def check_b878de13e74a_8 := review .prohibition 5
theorem rule_b878de13e74a_8 (xs : List Item) :
    check_b878de13e74a_8 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_b878de13e74a_8 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_b878de13e74a_8 (List.replicate 5 .no) = .clear := by decide
example : check_b878de13e74a_8 (List.replicate 5 .unknown) = .pending := by decide
example : check_b878de13e74a_8 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《长春市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170850120710ca8
原文
第二十五条　有下列情形之一的，统计调查对象有权拒绝统计调查：
（一）统计调查项目及其统计调查制度未经批准或者虽经批准但是未依法公布的；
（二）统计调查表未标明法定标志或者法定标志不完整的；
（三）统计调查表超过有效期限的；
（四）现场调查时，统计人员未出示国家、省或者市、县（市）区人民政府统计机构或者有关部门制发的工作证件的；聘用的统计调查人员未出示省人民政府统计机构颁发的统计调查证的；
（五）大型普查、调查时，普查指导员和普查人员未出示国家、省或者市、县（市）区人民政府普查机构颁发的普查指导员证和普查证的。
列举情形之一 · 「有下列情形之一的，统计调查对象有权拒绝统计调查：」
-/
def check_b878de13e74a_25 := review .alternative 5
theorem rule_b878de13e74a_25 (xs : List Item) :
    check_b878de13e74a_25 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_b878de13e74a_25 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_b878de13e74a_25 (List.replicate 5 .no) = .clear := by decide
example : check_b878de13e74a_25 (List.replicate 5 .unknown) = .pending := by decide
example : check_b878de13e74a_25 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《长春市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba360d4b27f8
原文
第二条　本市行政区域内的老年人合法权益保障工作，适用本条例。
本条例所称老年人是指六十周岁以上的公民。
地域和事项 · 「本市行政区域内的老年人合法权益保障工作，适用本条例。」
-/
def domain_9463d9cc8fa7_2 : Domain := ⟨"吉林省", "长春市", "的老年人合法权益保障工作", false⟩
def check_9463d9cc8fa7_2 := route domain_9463d9cc8fa7_2
theorem rule_9463d9cc8fa7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9463d9cc8fa7_2 p c fact other = .included ↔ territory domain_9463d9cc8fa7_2 p c ∧
    fact domain_9463d9cc8fa7_2.subject = .yes ∧ (domain_9463d9cc8fa7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9463d9cc8fa7_2 p c fact other
example : check_9463d9cc8fa7_2 "吉林省" "长春市" (fun _ => .yes) .no = .included := by decide
example : check_9463d9cc8fa7_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9463d9cc8fa7_2 "吉林省" "长春市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长春市肉品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bbac8087e2cf5
原文
第二条　本条例适用于本市行政区域内的肉品管理。
地域和事项 · 「本条例适用于本市行政区域内的肉品管理。」
-/
def domain_d77b6c85b624_2 : Domain := ⟨"吉林省", "长春市", "的肉品管理", false⟩
def check_d77b6c85b624_2 := route domain_d77b6c85b624_2
theorem rule_d77b6c85b624_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d77b6c85b624_2 p c fact other = .included ↔ territory domain_d77b6c85b624_2 p c ∧
    fact domain_d77b6c85b624_2.subject = .yes ∧ (domain_d77b6c85b624_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d77b6c85b624_2 p c fact other
example : check_d77b6c85b624_2 "吉林省" "长春市" (fun _ => .yes) .no = .included := by decide
example : check_d77b6c85b624_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d77b6c85b624_2 "吉林省" "长春市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长春市肉品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bbac8087e2cf5
原文
第二十二条　销售肉品应当遵守下列规定：
（一）在摊位（柜台）明显位置，明示销售者姓名或者名称等有关信息、肉品来源、检疫和检验合格证明；
（二）销售清真肉品，在摊位（柜台）明显位置，明示清真标志，使用清真专用柜台，并同非清真肉品销售柜台相隔离；
（三）销售种公母猪和晚阉猪肉品，在销售场所明示告知消费者；
（四）使用肉品销售专用工具和防蝇、防尘设施，禁止露天销售肉品；
（五）销售直接入口的熟肉制品必须使用售货工具，售货工具、柜台及有关设施必须符合食品安全有关规定。
分项义务 · 「销售肉品应当遵守下列规定：」
-/
def check_d77b6c85b624_22 := review .obligation 5
theorem rule_d77b6c85b624_22 (xs : List Item) :
    check_d77b6c85b624_22 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_d77b6c85b624_22 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_d77b6c85b624_22 (List.replicate 5 .yes) = .clear := by decide
example : check_d77b6c85b624_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_d77b6c85b624_22 (List.replicate 4 .no) = .wrongCount := by decide

/- 《长春市肉品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bbac8087e2cf5
原文
第二十六条　肉品生产、加工及经营者自行或者委托他人贮存肉品，应当符合下列要求：
（一）保证贮存场所环境清洁，与有毒、有害物质以及其他污染源保持规定的距离；
（二）在贮存位置标明肉品名称、产地、生产者或者供货者名称、联系方式；
（三）贮存、装卸肉品使用的材料、容器、器具、工具应当安全、无害、无污染；
（四）配备并使用必要的冷藏、冷冻设施、设备，温度、湿度符合肉品质量安全规定。
分项义务 · 「肉品生产、加工及经营者自行或者委托他人贮存肉品，应当符合下列要求：」
-/
def check_d77b6c85b624_26 := review .obligation 4
theorem rule_d77b6c85b624_26 (xs : List Item) :
    check_d77b6c85b624_26 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_d77b6c85b624_26 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_d77b6c85b624_26 (List.replicate 4 .yes) = .clear := by decide
example : check_d77b6c85b624_26 (List.replicate 4 .unknown) = .pending := by decide
example : check_d77b6c85b624_26 (List.replicate 3 .no) = .wrongCount := by decide

/- 《长春市节约用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161daca497b0b5d
原文
第二条　本市行政区域内的节约用水及其管理活动，适用本条例。
本条例所称节约用水，是指采取经济、技术、行政等综合措施，降低水资源消耗和损失，防止用水浪费，优化用水结构，合理高效利用水资源的各类活动。
地域和事项 · 「本市行政区域内的节约用水及其管理活动，适用本条例。」
-/
def domain_3cc866b87cd9_2 : Domain := ⟨"吉林省", "长春市", "的节约用水及其管理活动", false⟩
def check_3cc866b87cd9_2 := route domain_3cc866b87cd9_2
theorem rule_3cc866b87cd9_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3cc866b87cd9_2 p c fact other = .included ↔ territory domain_3cc866b87cd9_2 p c ∧
    fact domain_3cc866b87cd9_2.subject = .yes ∧ (domain_3cc866b87cd9_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3cc866b87cd9_2 p c fact other
example : check_3cc866b87cd9_2 "吉林省" "长春市" (fun _ => .yes) .no = .included := by decide
example : check_3cc866b87cd9_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3cc866b87cd9_2 "吉林省" "长春市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长春市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5ecc33630
原文
第二条　本条例适用于本市行政区域内的节约能源（以下简称节能）工作及其相关管理活动。
地域和事项 · 「本条例适用于本市行政区域内的节约能源（以下简称节能）工作及其相关管理活动。」
-/
def domain_a3affde58831_2 : Domain := ⟨"吉林省", "长春市", "的节约能源（以下简称节能）工作及其相关管理活动", false⟩
def check_a3affde58831_2 := route domain_a3affde58831_2
theorem rule_a3affde58831_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a3affde58831_2 p c fact other = .included ↔ territory domain_a3affde58831_2 p c ∧
    fact domain_a3affde58831_2.subject = .yes ∧ (domain_a3affde58831_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a3affde58831_2 p c fact other
example : check_a3affde58831_2 "吉林省" "长春市" (fun _ => .yes) .no = .included := by decide
example : check_a3affde58831_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a3affde58831_2 "吉林省" "长春市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长春市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301862577b86747b3
原文
第二条　本市行政区域内街道办事处工作，适用本条例。
地域和事项 · 「本市行政区域内街道办事处工作，适用本条例。」
-/
def domain_f05c7bb461dc_2 : Domain := ⟨"吉林省", "长春市", "街道办事处工作", false⟩
def check_f05c7bb461dc_2 := route domain_f05c7bb461dc_2
theorem rule_f05c7bb461dc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f05c7bb461dc_2 p c fact other = .included ↔ territory domain_f05c7bb461dc_2 p c ∧
    fact domain_f05c7bb461dc_2.subject = .yes ∧ (domain_f05c7bb461dc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f05c7bb461dc_2 p c fact other
example : check_f05c7bb461dc_2 "吉林省" "长春市" (fun _ => .yes) .no = .included := by decide
example : check_f05c7bb461dc_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f05c7bb461dc_2 "吉林省" "长春市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长春市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f69d4036ff
原文
第二条　本市行政区域内轨道交通的规划、建设、运营及其相关管理活动，适用本条例。
地域和事项 · 「本市行政区域内轨道交通的规划、建设、运营及其相关管理活动，适用本条例。」
-/
def domain_2ed894ca30c5_2 : Domain := ⟨"吉林省", "长春市", "轨道交通的规划、建设、运营及其相关管理活动", false⟩
def check_2ed894ca30c5_2 := route domain_2ed894ca30c5_2
theorem rule_2ed894ca30c5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2ed894ca30c5_2 p c fact other = .included ↔ territory domain_2ed894ca30c5_2 p c ∧
    fact domain_2ed894ca30c5_2.subject = .yes ∧ (domain_2ed894ca30c5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2ed894ca30c5_2 p c fact other
example : check_2ed894ca30c5_2 "吉林省" "长春市" (fun _ => .yes) .no = .included := by decide
example : check_2ed894ca30c5_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2ed894ca30c5_2 "吉林省" "长春市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长春市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f69d4036ff
原文
第三十三条　在车站和列车内，禁止下列行为：
（一）未经轨道交通运营单位同意，派发印刷品或者从事销售活动；
（二）随意涂写、刻画、张贴或者悬挂物品；
（三）堆放杂物或者停放车辆；
（四）乞讨、卖艺，躺卧、踩踏车站及列车内的座椅；
（五）在车站或者列车内吸烟、随地吐痰、便溺、吐口香糖，乱扔果皮（核）、纸屑等废弃物；
（六）携带重量、体积超过乘客守则规定的物品进站、乘车；
（七）携带易污损、有严重异味、无包装易碎的物品进站、乘车；
（八）携带宠物（盲人携带导盲犬除外）、活禽以及其他可能妨碍轨道交通运营的动物进站、乘车；
（九）使用滑轮鞋、滑板等进站、乘车。
分项禁止 · 「在车站和列车内，禁止下列行为：」
-/
def check_2ed894ca30c5_33 := review .prohibition 9
theorem rule_2ed894ca30c5_33 (xs : List Item) :
    check_2ed894ca30c5_33 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_2ed894ca30c5_33 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_2ed894ca30c5_33 (List.replicate 9 .no) = .clear := by decide
example : check_2ed894ca30c5_33 (List.replicate 9 .unknown) = .pending := by decide
example : check_2ed894ca30c5_33 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《长春市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f458cbb0a2722
原文
第二条　本市行政区域内邮政业的规划、建设、服务、保障及其监督管理，适用本条例。
地域和事项 · 「本市行政区域内邮政业的规划、建设、服务、保障及其监督管理，适用本条例。」
-/
def domain_ecc38452e79c_2 : Domain := ⟨"吉林省", "长春市", "邮政业的规划、建设、服务、保障及其监督管理", false⟩
def check_ecc38452e79c_2 := route domain_ecc38452e79c_2
theorem rule_ecc38452e79c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ecc38452e79c_2 p c fact other = .included ↔ territory domain_ecc38452e79c_2 p c ∧
    fact domain_ecc38452e79c_2.subject = .yes ∧ (domain_ecc38452e79c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ecc38452e79c_2 p c fact other
example : check_ecc38452e79c_2 "吉林省" "长春市" (fun _ => .yes) .no = .included := by decide
example : check_ecc38452e79c_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ecc38452e79c_2 "吉林省" "长春市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长春市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f458cbb0a2722
原文
第二十条　邮政企业、快递企业及其从业人员不得实施下列行为：
（一）私自开拆、隐匿、毁弃、盗窃邮件、快件；
（二）无故拒绝、拖延、中断邮政业务、快递业务；
（三）擅自增加收费项目，强迫、误导用户使用高资费邮政业务；
（四）强行搭售商品或者强迫订阅报纸杂志等；
（五）法律、法规禁止的其他行为。
分项禁止 · 「邮政企业、快递企业及其从业人员不得实施下列行为：」
-/
def check_ecc38452e79c_20 := review .prohibition 5
theorem rule_ecc38452e79c_20 (xs : List Item) :
    check_ecc38452e79c_20 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_ecc38452e79c_20 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_ecc38452e79c_20 (List.replicate 5 .no) = .clear := by decide
example : check_ecc38452e79c_20 (List.replicate 5 .unknown) = .pending := by decide
example : check_ecc38452e79c_20 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《长春市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba3715e82820
原文
第二条　本市行政区域内预防和制止家庭暴力工作，适用本条例。
地域和事项 · 「本市行政区域内预防和制止家庭暴力工作，适用本条例。」
-/
def domain_b285b05dbf89_2 : Domain := ⟨"吉林省", "长春市", "预防和制止家庭暴力工作", false⟩
def check_b285b05dbf89_2 := route domain_b285b05dbf89_2
theorem rule_b285b05dbf89_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b285b05dbf89_2 p c fact other = .included ↔ territory domain_b285b05dbf89_2 p c ∧
    fact domain_b285b05dbf89_2.subject = .yes ∧ (domain_b285b05dbf89_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b285b05dbf89_2 p c fact other
example : check_b285b05dbf89_2 "吉林省" "长春市" (fun _ => .yes) .no = .included := by decide
example : check_b285b05dbf89_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b285b05dbf89_2 "吉林省" "长春市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长春市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e754f370278ba
原文
第二条　本条例适用于本市行政区域内饮用水水源的保护及有关管理活动。
地域和事项 · 「本条例适用于本市行政区域内饮用水水源的保护及有关管理活动。」
-/
def domain_5c11ad1a5271_2 : Domain := ⟨"吉林省", "长春市", "饮用水水源的保护及有关管理活动", false⟩
def check_5c11ad1a5271_2 := route domain_5c11ad1a5271_2
theorem rule_5c11ad1a5271_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5c11ad1a5271_2 p c fact other = .included ↔ territory domain_5c11ad1a5271_2 p c ∧
    fact domain_5c11ad1a5271_2.subject = .yes ∧ (domain_5c11ad1a5271_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5c11ad1a5271_2 p c fact other
example : check_5c11ad1a5271_2 "吉林省" "长春市" (fun _ => .yes) .no = .included := by decide
example : check_5c11ad1a5271_2 "吉林省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5c11ad1a5271_2 "吉林省" "长春市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《长春市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e754f370278ba
原文
第二十条　在二级保护区内从事生产经营活动，应当遵守下列规定：
（一）分散式畜禽养殖做到养殖废物全部资源化利用，不得向水体直接倾倒畜禽粪便和排放养殖污水；
（二）城镇生活污水经收集后引到保护区外处理排放，或者全部收集到污水处理厂（设施），处理后引到保护区下游排放；
（三）城镇生活垃圾全部集中收集并在保护区外进行无害化处置，生活垃圾转运站要采取封闭和防渗漏措施；
（四）从事网箱养殖、旅游等活动的，按照规定采取措施，防止污染饮用水水体。
分项义务 · 「在二级保护区内从事生产经营活动，应当遵守下列规定：」
-/
def check_5c11ad1a5271_20 := review .obligation 4
theorem rule_5c11ad1a5271_20 (xs : List Item) :
    check_5c11ad1a5271_20 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_5c11ad1a5271_20 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_5c11ad1a5271_20 (List.replicate 4 .yes) = .clear := by decide
example : check_5c11ad1a5271_20 (List.replicate 4 .unknown) = .pending := by decide
example : check_5c11ad1a5271_20 (List.replicate 3 .no) = .wrongCount := by decide

/- 《长春市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e754f370278ba
原文
第二十三条　在保护范围内，禁止下列行为：
（一）设置渗水的厕所、粪坑、垃圾堆、畜圈、渗水坑、化粪池；
（二）设立粪便、生活垃圾的收集、转运站；
（三）堆放医疗垃圾、有毒有害物质和化学物质，设立有毒、有害化学物品仓库、堆栈；
（四）施用高残留、高毒农药，随意丢弃和处置农药包装物及清洗器械；
（五）建设畜禽养殖设施；
（六）新建、改建、扩建排放污染物的建设项目；
（七）从事洗涤、旅游、水产养殖或者其他可能污染饮用水水体的活动。
在保护范围内已建成排放污染物的建设项目，应当依法予以拆除或关闭；现有公共设施应当进行污水防渗处理。
分项禁止 · 「在保护范围内，禁止下列行为：」
-/
def check_5c11ad1a5271_23 := review .prohibition 7
theorem rule_5c11ad1a5271_23 (xs : List Item) :
    check_5c11ad1a5271_23 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_5c11ad1a5271_23 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_5c11ad1a5271_23 (List.replicate 7 .no) = .clear := by decide
example : check_5c11ad1a5271_23 (List.replicate 7 .unknown) = .pending := by decide
example : check_5c11ad1a5271_23 (List.replicate 6 .yes) = .wrongCount := by decide

end LocalLaw.Supplement

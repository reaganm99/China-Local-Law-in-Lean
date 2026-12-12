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

/- 《湛江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e7bf77f010f
原文
第二条　本条例适用于本市行政区域内优化营商环境工作。
地域和事项 · 「本条例适用于本市行政区域内优化营商环境工作。」
-/
def domain_5f37970b3d5d_2 : Domain := ⟨"广东省", "湛江市", "优化营商环境工作", false⟩
def check_5f37970b3d5d_2 := route domain_5f37970b3d5d_2
theorem rule_5f37970b3d5d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5f37970b3d5d_2 p c fact other = .included ↔ territory domain_5f37970b3d5d_2 p c ∧
    fact domain_5f37970b3d5d_2.subject = .yes ∧ (domain_5f37970b3d5d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5f37970b3d5d_2 p c fact other
example : check_5f37970b3d5d_2 "广东省" "湛江市" (fun _ => .yes) .no = .included := by decide
example : check_5f37970b3d5d_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5f37970b3d5d_2 "广东省" "湛江市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湛江市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168f07af75913b7
原文
第十七条　公园管理机构应当履行下列职责：
（一）建立健全公园管理制度；
（二）建立公园档案并妥善保存；
（三）保持绿化景观和园容园貌良好，维护正常游览秩序；
（四）做好公园内蚊、蝇、鼠、蟑螂、白蚁等有害生物的防治；
（五）保持公共设施的数量和种类，并保证其正常使用；
（六）制止破坏公园设施、景观的行为；
（七）保护古树名木、文物古迹和历史建筑；
（八）法律、法规规定的其他职责。
分项义务 · 「公园管理机构应当履行下列职责：」
-/
def check_ef5102b19337_17 := review .obligation 8
theorem rule_ef5102b19337_17 (xs : List Item) :
    check_ef5102b19337_17 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_ef5102b19337_17 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_ef5102b19337_17 (List.replicate 8 .yes) = .clear := by decide
example : check_ef5102b19337_17 (List.replicate 8 .unknown) = .pending := by decide
example : check_ef5102b19337_17 (List.replicate 7 .no) = .wrongCount := by decide

/- 《湛江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc1aab75e22fb
原文
第二条　本条例适用于本市行政区域内历史建筑的保护、利用和管理。
地域和事项 · 「本条例适用于本市行政区域内历史建筑的保护、利用和管理。」
-/
def domain_80df0ed8ef3c_2 : Domain := ⟨"广东省", "湛江市", "历史建筑的保护、利用和管理", false⟩
def check_80df0ed8ef3c_2 := route domain_80df0ed8ef3c_2
theorem rule_80df0ed8ef3c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_80df0ed8ef3c_2 p c fact other = .included ↔ territory domain_80df0ed8ef3c_2 p c ∧
    fact domain_80df0ed8ef3c_2.subject = .yes ∧ (domain_80df0ed8ef3c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_80df0ed8ef3c_2 p c fact other
example : check_80df0ed8ef3c_2 "广东省" "湛江市" (fun _ => .yes) .no = .included := by decide
example : check_80df0ed8ef3c_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_80df0ed8ef3c_2 "广东省" "湛江市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湛江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc1aab75e22fb
原文
第十四条　自然资源主管部门组织编制历史建筑保护规划，经征求专家委员会、所有权人、其他利害关系人和公众意见后，报本级人民政府审批。
历史建筑保护规划应当包括下列内容：
（一）历史建筑的位置、建筑类型、年代、风貌及历史价值等基本情况；
（二）历史建筑的核心保护范围和建设控制地带；
（三）历史建筑保护图则；
（四）历史建筑的合理利用和维护修缮指引；
（五）保护措施与建议；
（六）历史建筑保护规划要求的其他内容。
分项义务 · 「历史建筑保护规划应当包括下列内容：」
-/
def check_80df0ed8ef3c_14 := review .obligation 6
theorem rule_80df0ed8ef3c_14 (xs : List Item) :
    check_80df0ed8ef3c_14 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_80df0ed8ef3c_14 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_80df0ed8ef3c_14 (List.replicate 6 .yes) = .clear := by decide
example : check_80df0ed8ef3c_14 (List.replicate 6 .unknown) = .pending := by decide
example : check_80df0ed8ef3c_14 (List.replicate 5 .no) = .wrongCount := by decide

/- 《湛江市城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e94847bcd2b62
原文
第十三条　责任人应当依法履行下列义务：
（一）按照规定设置环境卫生设施，并保持其整洁、完好；
（二）保持市容整洁，无乱设摊、乱搭建、乱张贴、乱涂写、乱刻画、乱吊挂、乱堆放、乱挖掘、乱停放等行为；
（三）保持环境卫生整洁，无暴露垃圾、粪便、污水，无污迹，无渣土，无鼠蝇蚊蟑等病媒生物孳生地等。
责任人对责任区内违反市容和环境卫生管理规定的行为有权予以制止，并向市容环境卫生主管部门报告。
分项义务 · 「责任人应当依法履行下列义务：」
-/
def check_da9342de2aa1_13 := review .obligation 3
theorem rule_da9342de2aa1_13 (xs : List Item) :
    check_da9342de2aa1_13 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_da9342de2aa1_13 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_da9342de2aa1_13 (List.replicate 3 .yes) = .clear := by decide
example : check_da9342de2aa1_13 (List.replicate 3 .unknown) = .pending := by decide
example : check_da9342de2aa1_13 (List.replicate 2 .no) = .wrongCount := by decide

/- 《湛江市城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e94847bcd2b62
原文
第四十条　建筑施工单位在施工时应当遵守下列规定：
（一）施工工地应当设置硬质密闭围挡；
（二）采取覆盖、分段作业、择时施工、洒水抑尘等有效防尘降尘措施；
（三）施工现场进出路口实行硬底化，并对施工现场进出路口及出场车辆进行冲洗和清理，防止出场车辆带泥污染道路；
（四）禁止将泥浆水直接排入城市雨水或者污水管道。
分项义务 · 「建筑施工单位在施工时应当遵守下列规定：」
-/
def check_da9342de2aa1_40 := review .obligation 4
theorem rule_da9342de2aa1_40 (xs : List Item) :
    check_da9342de2aa1_40 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_da9342de2aa1_40 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_da9342de2aa1_40 (List.replicate 4 .yes) = .clear := by decide
example : check_da9342de2aa1_40 (List.replicate 4 .unknown) = .pending := by decide
example : check_da9342de2aa1_40 (List.replicate 3 .no) = .wrongCount := by decide

/- 《湛江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533d36c671caf
原文
第二条　本条例适用于本市行政区域内的文明行为促进工作及相关活动。
本条例所称文明行为，是指遵守宪法和法律法规，符合社会主义道德要求，体现社会文明进步的行为。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进工作及相关活动。」
-/
def domain_ac42e859a8df_2 : Domain := ⟨"广东省", "湛江市", "的文明行为促进工作及相关活动", false⟩
def check_ac42e859a8df_2 := route domain_ac42e859a8df_2
theorem rule_ac42e859a8df_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ac42e859a8df_2 p c fact other = .included ↔ territory domain_ac42e859a8df_2 p c ∧
    fact domain_ac42e859a8df_2.subject = .yes ∧ (domain_ac42e859a8df_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ac42e859a8df_2 p c fact other
example : check_ac42e859a8df_2 "广东省" "湛江市" (fun _ => .yes) .no = .included := by decide
example : check_ac42e859a8df_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ac42e859a8df_2 "广东省" "湛江市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湛江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75ed977a79c6
原文
第六条　乡镇人民政府、街道办事处应当将物业管理纳入社区治理工作，依法履行下列职责：
（一）指导、协调、监督本辖区内业主大会的设立和业主委员会选举、换届，对组建的物业管理委员会给予指导、协助并实施监督；
（二）指导、监督业主大会、业主委员会、物业服务人依法履行职责；
（三）建立物业管理各方主体共同参与的议事协调机制和纠纷投诉调解机制，协调社区建设与物业管理的关系；
（四）引导村（居）民协商确定无物业管理住宅小区的托管、代管或者自管工作；
（五）县（市、区）人民政府交办的其他物业管理指导监督工作。
村（居）民委员会协助乡镇人民政府、街道办事处做好物业管理具体工作，可以就业主反映的物业管理事项向业主大会、业主委员会进行询问，引导业主自治组织规范运作；指导、监督物业服务人依法履行义务；调解物业管理纠纷等。
分项义务 · 「乡镇人民政府、街道办事处应当将物业管理纳入社区治理工作，依法履行下列职责：」
-/
def check_fe565ba2ea69_6 := review .obligation 5
theorem rule_fe565ba2ea69_6 (xs : List Item) :
    check_fe565ba2ea69_6 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_fe565ba2ea69_6 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_fe565ba2ea69_6 (List.replicate 5 .yes) = .clear := by decide
example : check_fe565ba2ea69_6 (List.replicate 5 .unknown) = .pending := by decide
example : check_fe565ba2ea69_6 (List.replicate 4 .no) = .wrongCount := by decide

/- 《湛江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75ed977a79c6
原文
第十九条　同一物业管理区域内有两幢以上房屋的，可以以幢、单元、楼层为单位成立业主小组。业主小组由该幢、单元、楼层的全体业主组成。
业主小组应当履行下列职责：
（一）推选业主代表出席业主大会会议，表达本小组业主的意愿，如涉及投票，则须另行取得业主的授权；
（二）决定本幢、单元、楼层范围内住宅共用部分、共用设施设备的维修、养护、更新和改造；
（三）决定本小组范围内的其他事项。
业主小组议事由该业主小组推选的一名业主代表主持。业主小组履行职责时不得违反业主大会或者业主大会授权的业主委员会作出的决定。业主小组履行职责的程序，参照本物业管理区域业主大会议事规则执行。
分项义务 · 「业主小组应当履行下列职责：」
-/
def check_fe565ba2ea69_19 := review .obligation 3
theorem rule_fe565ba2ea69_19 (xs : List Item) :
    check_fe565ba2ea69_19 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_fe565ba2ea69_19 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_fe565ba2ea69_19 (List.replicate 3 .yes) = .clear := by decide
example : check_fe565ba2ea69_19 (List.replicate 3 .unknown) = .pending := by decide
example : check_fe565ba2ea69_19 (List.replicate 2 .no) = .wrongCount := by decide

/- 《湛江市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce6f184e15c80
原文
第二条　本市行政区域内的生活垃圾分类投放、收集、运输、处理、源头减量和资源化利用及其监督管理等活动，适用本条例。
本条例所称生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律、行政法规规定视为生活垃圾的固体废物。
地域和事项 · 「本市行政区域内的生活垃圾分类投放、收集、运输、处理、源头减量和资源化利用及其监督管理等活动，适用本条例。」
-/
def domain_2c29fa8beeac_2 : Domain := ⟨"广东省", "湛江市", "的生活垃圾分类投放、收集、运输、处理、源头减量和资源化利用及其监督管理等活动", false⟩
def check_2c29fa8beeac_2 := route domain_2c29fa8beeac_2
theorem rule_2c29fa8beeac_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2c29fa8beeac_2 p c fact other = .included ↔ territory domain_2c29fa8beeac_2 p c ∧
    fact domain_2c29fa8beeac_2.subject = .yes ∧ (domain_2c29fa8beeac_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2c29fa8beeac_2 p c fact other
example : check_2c29fa8beeac_2 "广东省" "湛江市" (fun _ => .yes) .no = .included := by decide
example : check_2c29fa8beeac_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2c29fa8beeac_2 "广东省" "湛江市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湛江市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eafde7d7392e
原文
第二条　本条例适用于本市行政区域内电动自行车的销售、登记、通行、消防安全、废铅蓄电池回收以及相关管理活动。
地域和事项 · 「本条例适用于本市行政区域内电动自行车的销售、登记、通行、消防安全、废铅蓄电池回收以及相关管理活动。」
-/
def domain_78d00f07eaef_2 : Domain := ⟨"广东省", "湛江市", "电动自行车的销售、登记、通行、消防安全、废铅蓄电池回收以及相关管理活动", false⟩
def check_78d00f07eaef_2 := route domain_78d00f07eaef_2
theorem rule_78d00f07eaef_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_78d00f07eaef_2 p c fact other = .included ↔ territory domain_78d00f07eaef_2 p c ∧
    fact domain_78d00f07eaef_2.subject = .yes ∧ (domain_78d00f07eaef_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_78d00f07eaef_2 p c fact other
example : check_78d00f07eaef_2 "广东省" "湛江市" (fun _ => .yes) .no = .included := by decide
example : check_78d00f07eaef_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_78d00f07eaef_2 "广东省" "湛江市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湛江市红树林湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d5e6ad55e0f35
原文
第二条　本市行政区域内红树林湿地的保护和管理，适用本条例。
地域和事项 · 「本市行政区域内红树林湿地的保护和管理，适用本条例。」
-/
def domain_40ff8699c5b7_2 : Domain := ⟨"广东省", "湛江市", "红树林湿地的保护和管理", false⟩
def check_40ff8699c5b7_2 := route domain_40ff8699c5b7_2
theorem rule_40ff8699c5b7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_40ff8699c5b7_2 p c fact other = .included ↔ territory domain_40ff8699c5b7_2 p c ∧
    fact domain_40ff8699c5b7_2.subject = .yes ∧ (domain_40ff8699c5b7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_40ff8699c5b7_2 p c fact other
example : check_40ff8699c5b7_2 "广东省" "湛江市" (fun _ => .yes) .no = .included := by decide
example : check_40ff8699c5b7_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_40ff8699c5b7_2 "广东省" "湛江市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《湛江市鹤地水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdb362cd5270
原文
第二条　本条例适用于本市行政区域内鹤地水库饮用水水源保护区的水质保护。
地域和事项 · 「本条例适用于本市行政区域内鹤地水库饮用水水源保护区的水质保护。」
-/
def domain_ee0619a55864_2 : Domain := ⟨"广东省", "湛江市", "鹤地水库饮用水水源保护区的水质保护", false⟩
def check_ee0619a55864_2 := route domain_ee0619a55864_2
theorem rule_ee0619a55864_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ee0619a55864_2 p c fact other = .included ↔ territory domain_ee0619a55864_2 p c ∧
    fact domain_ee0619a55864_2.subject = .yes ∧ (domain_ee0619a55864_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ee0619a55864_2 p c fact other
example : check_ee0619a55864_2 "广东省" "湛江市" (fun _ => .yes) .no = .included := by decide
example : check_ee0619a55864_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ee0619a55864_2 "广东省" "湛江市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement

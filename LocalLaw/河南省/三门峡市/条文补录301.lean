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

/- 《三门峡市仰韶文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1ba7b314ae5
原文
第十七条　在仰韶文化遗址保护范围内禁止下列行为：
（一）擅自移动、拆除保护标志和界桩；
（二）损坏文物保护设施；
（三）种植危害遗址安全的深根系植物；
（四）其他可能影响仰韶文化遗址安全及其环境的行为。
市文物主管部门应当会同林业、农业农村等部门，制定前款规定的深根系植物名录并公布。
分项禁止 · 「在仰韶文化遗址保护范围内禁止下列行为：」
-/
def check_249386732b22_17 := review .prohibition 4
theorem rule_249386732b22_17 (xs : List Item) :
    check_249386732b22_17 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_249386732b22_17 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_249386732b22_17 (List.replicate 4 .no) = .clear := by decide
example : check_249386732b22_17 (List.replicate 4 .unknown) = .pending := by decide
example : check_249386732b22_17 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《三门峡市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b52ea8762fa
原文
第二条　本市行政区域内传统村落的保护、发展和监督管理工作，适用本条例。
本条例所称传统村落，是指拥有物质形态和非物质形态文化遗产，具备较高的历史、文化、科学、艺术、社会、经济价值，列入国家级、省级传统村落名录的村落。
本条例所称传统建筑，是指使用传统材料、具有传统形制、运用传统工艺建造，建成年代较早，具有一定历史、文化、科学、艺术、社会等价值，能够反映特定时期传统风貌、民族和地方特色，未公布为不可移动文物或者历史建筑的建（构）筑物。
本条例未作规定的，适用有关法律、法规的规定。
地域和事项 · 「本市行政区域内传统村落的保护、发展和监督管理工作，适用本条例。」
-/
def domain_f9f1e2a64f0d_2 : Domain := ⟨"河南省", "三门峡市", "传统村落的保护、发展和监督管理工作", false⟩
def check_f9f1e2a64f0d_2 := route domain_f9f1e2a64f0d_2
theorem rule_f9f1e2a64f0d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f9f1e2a64f0d_2 p c fact other = .included ↔ territory domain_f9f1e2a64f0d_2 p c ∧
    fact domain_f9f1e2a64f0d_2.subject = .yes ∧ (domain_f9f1e2a64f0d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f9f1e2a64f0d_2 p c fact other
example : check_f9f1e2a64f0d_2 "河南省" "三门峡市" (fun _ => .yes) .no = .included := by decide
example : check_f9f1e2a64f0d_2 "河南省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f9f1e2a64f0d_2 "河南省" "三门峡市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《三门峡市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b52ea8762fa
原文
第六条　传统村落所在地乡镇人民政府、街道办事处应当履行下列职责：
（一）组织编制传统村落保护发展规划；
（二）制定并组织实施传统村落保护发展方案；
（三）完善传统村落基础设施和公共服务设施；
（四）维护传统风貌，合理利用村落资源，改善人居环境；
（五）做好传统村落消防安全工作；
（六）指导、督促村民委员会做好传统村落保护工作；
（七）法律、法规规定的其他职责。
分项义务 · 「传统村落所在地乡镇人民政府、街道办事处应当履行下列职责：」
-/
def check_f9f1e2a64f0d_6 := review .obligation 7
theorem rule_f9f1e2a64f0d_6 (xs : List Item) :
    check_f9f1e2a64f0d_6 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_f9f1e2a64f0d_6 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_f9f1e2a64f0d_6 (List.replicate 7 .yes) = .clear := by decide
example : check_f9f1e2a64f0d_6 (List.replicate 7 .unknown) = .pending := by decide
example : check_f9f1e2a64f0d_6 (List.replicate 6 .no) = .wrongCount := by decide

/- 《三门峡市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804fb1a31ace
原文
第三十二条　环境卫生作业单位清扫、收集、运输城市生活垃圾，应当遵守下列规定：
（一）按照环境卫生行政主管部门确定的标准、规范进行作业；
（二）当日内将收集的垃圾运到环境卫生行政主管部门确定的处置场所；
（三）作业后及时对垃圾收集、运输设施保洁复位，清理作业场地，保持垃圾收集设施、运输设备和周边环境的干净整洁；
（四）禁止任意倾倒、抛洒或者堆放垃圾，禁止在运输过程中丢弃、遗撒垃圾或者直接将垃圾扫进排水管网。
从事城市生活垃圾经营性清扫、收集、运输的企业，未经批准不得擅自停业、歇业。
分项义务 · 「环境卫生作业单位清扫、收集、运输城市生活垃圾，应当遵守下列规定：」
-/
def check_82213b7c4ea9_32 := review .obligation 4
theorem rule_82213b7c4ea9_32 (xs : List Item) :
    check_82213b7c4ea9_32 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_82213b7c4ea9_32 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_82213b7c4ea9_32 (List.replicate 4 .yes) = .clear := by decide
example : check_82213b7c4ea9_32 (List.replicate 4 .unknown) = .pending := by decide
example : check_82213b7c4ea9_32 (List.replicate 3 .no) = .wrongCount := by decide

/- 《三门峡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019197fd460c2a5b
原文
第十四条　电梯乘用人应当遵守电梯安全使用规定，不得实施下列行为：
（一）采用非安全手段开启电梯层门、轿门或者使用禁止使用的电梯；
（二）携带易燃、易爆等危险物品以及其他可能影响电梯安全运行的物品乘坐电梯；
（三）使用乘客电梯运载电动自行车等带蓄电池的交通工具或者将电动自行车蓄电池带入电梯；
（四）在电梯内打闹、蹦跳、敲打等；
（五）损坏电梯操作按键、标识标志、报警装置及其他附属设施；
（六）在运行的自动扶梯、自动人行道攀爬、逆行以及在其出入口滞留或者将头、手等身体部位伸出安全区域外；
（七）非紧急状态下使用紧急停止装置；
（八）其他影响电梯安全运行的行为。
分项禁止 · 「电梯乘用人应当遵守电梯安全使用规定，不得实施下列行为：」
-/
def check_15acfa3d6f96_14 := review .prohibition 8
theorem rule_15acfa3d6f96_14 (xs : List Item) :
    check_15acfa3d6f96_14 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_15acfa3d6f96_14 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_15acfa3d6f96_14 (List.replicate 8 .no) = .clear := by decide
example : check_15acfa3d6f96_14 (List.replicate 8 .unknown) = .pending := by decide
example : check_15acfa3d6f96_14 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《三门峡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019197fd460c2a5b
原文
第十七条　电梯检验、检测机构应当履行下列义务：
（一）不得转包分包，或者变相转包分包电梯检验、检测和安全评估业务；
（二）在规定期限内完成检验、检测或者安全评估工作，并出具检验、检测或者安全评估报告；
（三）发现电梯存在事故隐患的，应当及时书面告知电梯使用单位；属于严重事故隐患的，应当立即书面告知电梯使用单位暂停使用电梯，同时向电梯所在地特种设备安全监督管理部门报告；
（四）遵守法律、法规和安全技术规范及相关标准等其他规定。
分项义务 · 「电梯检验、检测机构应当履行下列义务：」
-/
def check_15acfa3d6f96_17 := review .obligation 4
theorem rule_15acfa3d6f96_17 (xs : List Item) :
    check_15acfa3d6f96_17 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_15acfa3d6f96_17 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_15acfa3d6f96_17 (List.replicate 4 .yes) = .clear := by decide
example : check_15acfa3d6f96_17 (List.replicate 4 .unknown) = .pending := by decide
example : check_15acfa3d6f96_17 (List.replicate 3 .no) = .wrongCount := by decide

/- 《三门峡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019197fd460c2a5b
原文
第十八条　电梯有下列情形之一的，使用单位应当按照技术规范的要求通过检验，或者委托有资质的单位开展安全评估工作，并根据评估结论确定是否继续使用电梯或者对电梯进行修理、改造、更新：
（一）故障频率较高、影响正常使用的；
（二）遭遇水浸、火灾、雷击、地震等灾害影响的；
（三）使用期限超过十五年的；
（四）其他需要进行安全评估的情形。
电梯使用单位应当将评估结论在电梯轿厢内或者出入口处的显著位置公示。
列举情形之一 · 「电梯有下列情形之一的，使用单位应当按照技术规范的要求通过检验，或者委托有资质的单位开展安全评估工作，并根据评估结论确定是否继续使用电梯或者对电梯进行修理、改造、更新：」
-/
def check_15acfa3d6f96_18 := review .alternative 4
theorem rule_15acfa3d6f96_18 (xs : List Item) :
    check_15acfa3d6f96_18 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_15acfa3d6f96_18 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_15acfa3d6f96_18 (List.replicate 4 .no) = .clear := by decide
example : check_15acfa3d6f96_18 (List.replicate 4 .unknown) = .pending := by decide
example : check_15acfa3d6f96_18 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《三门峡市白天鹅及其栖息地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805036c30e6b
原文
第十八条　每年10月至次年3月为本市白天鹅重点保护期。在此期间，除第十七条规定外，重点保护区内还禁止下列行为：
（一）直升机超低空飞行；
（二）擅自放飞或者驾驶无人机、航模、动力伞、滑翔机、热气球等低空飞行器；
（三）放飞孔明灯、风筝、氢气球等飞行物；
（四）燃放烟花爆竹，闪烁射灯，制造高分贝噪音污染，鸣笛；
（五）游泳、遛狗、放鹰；
（六）驱赶、惊吓白天鹅；
（七）翻越护栏、随意投食；
（八）其他影响白天鹅栖息的行为。
在白天鹅重点保护期，相关部门应当对建筑施工单位加强监督管理，督促其采取有效措施，避免对白天鹅栖息造成惊扰。
分项禁止 · 「在此期间，除第十七条规定外，重点保护区内还禁止下列行为：」
-/
def check_2667b19caf67_18 := review .prohibition 8
theorem rule_2667b19caf67_18 (xs : List Item) :
    check_2667b19caf67_18 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_2667b19caf67_18 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_2667b19caf67_18 (List.replicate 8 .no) = .clear := by decide
example : check_2667b19caf67_18 (List.replicate 8 .unknown) = .pending := by decide
example : check_2667b19caf67_18 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《三门峡市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec4d1d3f5a5f
原文
第十七条　红色资源实行保护责任人制度。红色资源所有人或者使用人为保护责任人；权属不明确的，由县级人民政府指定保护责任人。
保护责任人应当履行下列责任：
（一）落实分级分类保护要求；
（二）开展日常巡查、保养、维护；
（三）采取防火、防盗、防损坏等安全措施；
（四）发现重大险情或者隐患，立即向所在地乡（镇）人民政府、街道办事处或者有关主管部门报告，并采取相应抢救保护措施；
（五）配合有关部门进行监督、检查、维修、宣传；
（六）法律、法规规定的其他责任。
分项义务 · 「保护责任人应当履行下列责任：」
-/
def check_481235dcac19_17 := review .obligation 6
theorem rule_481235dcac19_17 (xs : List Item) :
    check_481235dcac19_17 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_481235dcac19_17 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_481235dcac19_17 (List.replicate 6 .yes) = .clear := by decide
example : check_481235dcac19_17 (List.replicate 6 .unknown) = .pending := by decide
example : check_481235dcac19_17 (List.replicate 5 .no) = .wrongCount := by decide

end LocalLaw.Supplement

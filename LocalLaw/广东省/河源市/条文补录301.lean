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

/- 《河源市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930471609c7163
原文
第二条　本条例适用于本市行政区域内人才培养、开发、引进、流动、评价、激励、服务和保障等工作。
地域和事项 · 「本条例适用于本市行政区域内人才培养、开发、引进、流动、评价、激励、服务和保障等工作。」
-/
def domain_f33efc3ecf96_2 : Domain := ⟨"广东省", "河源市", "人才培养、开发、引进、流动、评价、激励、服务和保障等工作", false⟩
def check_f33efc3ecf96_2 := route domain_f33efc3ecf96_2
theorem rule_f33efc3ecf96_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f33efc3ecf96_2 p c fact other = .included ↔ territory domain_f33efc3ecf96_2 p c ∧
    fact domain_f33efc3ecf96_2.subject = .yes ∧ (domain_f33efc3ecf96_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f33efc3ecf96_2 p c fact other
example : check_f33efc3ecf96_2 "广东省" "河源市" (fun _ => .yes) .no = .included := by decide
example : check_f33efc3ecf96_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f33efc3ecf96_2 "广东省" "河源市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河源市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930471609c7163
原文
第五条　市、县（区）人才工作综合主管部门负责本行政区域内人才工作的宏观指导、政策制定、综合协调和督促检查，履行下列职责：
（一）研究部署人才工作和人才队伍建设；
（二）研究制定并指导实施重大人才政策；
（三）组织实施重大人才工程，协调推进人才发展指数提升等重点人才工作；
（四）定期评估重大人才政策的落实情况、实施绩效等，并根据评估情况及时优化调整重大人才政策；
（五）研究决定有关人才工作的其他重要事项。
发展改革、教育、科技、工业和信息化、公安、财政、人力资源社会保障、住房城乡建设、交通运输、农业农村、文化广电旅游体育、卫生健康、应急管理、国有资产监督管理等主管部门应当按照各自职责做好有关人才工作和本行业系统内人才队伍建设，制定相关领域人才政策，强化部门联动，完善人才自主培养、人才引进流动、人才评价激励、人才服务保障等机制。
分项义务 · 「市、县（区）人才工作综合主管部门负责本行政区域内人才工作的宏观指导、政策制定、综合协调和督促检查，履行下列职责：」
-/
def check_f33efc3ecf96_5 := review .obligation 5
theorem rule_f33efc3ecf96_5 (xs : List Item) :
    check_f33efc3ecf96_5 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_f33efc3ecf96_5 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_f33efc3ecf96_5 (List.replicate 5 .yes) = .clear := by decide
example : check_f33efc3ecf96_5 (List.replicate 5 .unknown) = .pending := by decide
example : check_f33efc3ecf96_5 (List.replicate 4 .no) = .wrongCount := by decide

/- 《河源市农业气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a77286d002370
原文
第二条　本条例适用于本市行政区域内从事农业气候资源保护和开发利用活动。
本条例所称农业气候资源，是指能被种植业、林业、畜牧业、渔业等农业生产利用的太阳光照、热量、降水、云水、风、大气成分等自然物质和能量。
地域和事项 · 「本条例适用于本市行政区域内从事农业气候资源保护和开发利用活动。」
-/
def domain_efb98bcf45d6_2 : Domain := ⟨"广东省", "河源市", "从事农业气候资源保护和开发利用活动", false⟩
def check_efb98bcf45d6_2 := route domain_efb98bcf45d6_2
theorem rule_efb98bcf45d6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_efb98bcf45d6_2 p c fact other = .included ↔ territory domain_efb98bcf45d6_2 p c ∧
    fact domain_efb98bcf45d6_2.subject = .yes ∧ (domain_efb98bcf45d6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_efb98bcf45d6_2 p c fact other
example : check_efb98bcf45d6_2 "广东省" "河源市" (fun _ => .yes) .no = .included := by decide
example : check_efb98bcf45d6_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_efb98bcf45d6_2 "广东省" "河源市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河源市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2105befa43574
原文
第十八条　分类收集的农村生活垃圾应当分类运输，禁止将已分类收集的农村生活垃圾混合运输。
运输农村生活垃圾的单位应当遵守下列规定：
（一）作业车辆应当符合分类收集和分类运输农村生活垃圾的要求；
（二）配备使用符合标准的运输车辆密闭化运输生活垃圾，在运输过程中不得擅自倾倒、堆放、丢弃、抛撒、遗撒、焚烧生活垃圾或者滴漏污水；
（三）及时清理作业场地，保持垃圾收集点、转运站和周边环境干净整洁；
（四）垃圾运输线路应当避开水源保护区；
（五）及时将农村生活垃圾运输到转运站或者垃圾处理设施、场所。
分项义务 · 「运输农村生活垃圾的单位应当遵守下列规定：」
-/
def check_c1ef0ed3419a_18 := review .obligation 5
theorem rule_c1ef0ed3419a_18 (xs : List Item) :
    check_c1ef0ed3419a_18 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c1ef0ed3419a_18 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c1ef0ed3419a_18 (List.replicate 5 .yes) = .clear := by decide
example : check_c1ef0ed3419a_18 (List.replicate 5 .unknown) = .pending := by decide
example : check_c1ef0ed3419a_18 (List.replicate 4 .no) = .wrongCount := by decide

/- 《河源市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cdc1eb84d5d
原文
第二条　本条例适用于本市行政区域内恐龙地质遗迹的保护、管理与利用等相关活动。
地域和事项 · 「本条例适用于本市行政区域内恐龙地质遗迹的保护、管理与利用等相关活动。」
-/
def domain_ba3344b437b2_2 : Domain := ⟨"广东省", "河源市", "恐龙地质遗迹的保护、管理与利用等相关活动", false⟩
def check_ba3344b437b2_2 := route domain_ba3344b437b2_2
theorem rule_ba3344b437b2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ba3344b437b2_2 p c fact other = .included ↔ territory domain_ba3344b437b2_2 p c ∧
    fact domain_ba3344b437b2_2.subject = .yes ∧ (domain_ba3344b437b2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ba3344b437b2_2 p c fact other
example : check_ba3344b437b2_2 "广东省" "河源市" (fun _ => .yes) .no = .included := by decide
example : check_ba3344b437b2_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ba3344b437b2_2 "广东省" "河源市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河源市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210679fd9369b
原文
第二条　本条例适用于本市行政区域内扬尘污染防治及其监督管理活动。
本条例所称扬尘污染，是指在建设工程施工、预拌混凝土生产、建（构）筑物拆除、物料装卸与运输及堆放、公共场所和道路保洁、绿化作业、矿产资源开发以及地面裸露等所产生的地表松散粉尘颗粒物在自然或者人为作用下进入到空气中所造成的大气环境污染。
地域和事项 · 「本条例适用于本市行政区域内扬尘污染防治及其监督管理活动。」
-/
def domain_e5f345f5d0d8_2 : Domain := ⟨"广东省", "河源市", "扬尘污染防治及其监督管理活动", false⟩
def check_e5f345f5d0d8_2 := route domain_e5f345f5d0d8_2
theorem rule_e5f345f5d0d8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e5f345f5d0d8_2 p c fact other = .included ↔ territory domain_e5f345f5d0d8_2 p c ∧
    fact domain_e5f345f5d0d8_2.subject = .yes ∧ (domain_e5f345f5d0d8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e5f345f5d0d8_2 p c fact other
example : check_e5f345f5d0d8_2 "广东省" "河源市" (fun _ => .yes) .no = .included := by decide
example : check_e5f345f5d0d8_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e5f345f5d0d8_2 "广东省" "河源市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河源市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210679fd9369b
原文
第十条　建设单位应当承担施工扬尘污染防治责任，履行下列职责：
（一）将扬尘污染防治费用列入工程造价，实行单列支付，并检查督促施工单位专款专用；
（二）在招标文件中要求投标人制定施工扬尘污染防治措施；
（三）在施工合同中约定施工扬尘污染防治的内容，明确施工扬尘污染防治具体责任，督促施工单位按照合同制定具体的施工扬尘污染防治管理制度和措施；
（四）委托监理单位对扬尘污染防治工作实施监理，监督监理单位按照合同落实扬尘污染防治监理责任。
分项义务 · 「建设单位应当承担施工扬尘污染防治责任，履行下列职责：」
-/
def check_e5f345f5d0d8_10 := review .obligation 4
theorem rule_e5f345f5d0d8_10 (xs : List Item) :
    check_e5f345f5d0d8_10 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_e5f345f5d0d8_10 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_e5f345f5d0d8_10 (List.replicate 4 .yes) = .clear := by decide
example : check_e5f345f5d0d8_10 (List.replicate 4 .unknown) = .pending := by decide
example : check_e5f345f5d0d8_10 (List.replicate 3 .no) = .wrongCount := by decide

/- 《河源市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2105ef73535bd
原文
第二条　本条例适用于本市行政区域内的文明行为促进工作及相关活动。
本条例所称文明行为，是指遵守宪法和法律法规，符合社会主义道德要求，体现社会文明进步的行为。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进工作及相关活动。」
-/
def domain_d4e6b0b673cf_2 : Domain := ⟨"广东省", "河源市", "的文明行为促进工作及相关活动", false⟩
def check_d4e6b0b673cf_2 := route domain_d4e6b0b673cf_2
theorem rule_d4e6b0b673cf_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d4e6b0b673cf_2 p c fact other = .included ↔ territory domain_d4e6b0b673cf_2 p c ∧
    fact domain_d4e6b0b673cf_2.subject = .yes ∧ (domain_d4e6b0b673cf_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d4e6b0b673cf_2 p c fact other
example : check_d4e6b0b673cf_2 "广东省" "河源市" (fun _ => .yes) .no = .included := by decide
example : check_d4e6b0b673cf_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d4e6b0b673cf_2 "广东省" "河源市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河源市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701845b61fce04da3
原文
第二条　本条例适用于本市行政区域内暴雨引发或者可能引发的灾害的预警、响应及其相关管理活动。
地域和事项 · 「本条例适用于本市行政区域内暴雨引发或者可能引发的灾害的预警、响应及其相关管理活动。」
-/
def domain_6d983bd94006_2 : Domain := ⟨"广东省", "河源市", "暴雨引发或者可能引发的灾害的预警、响应及其相关管理活动", false⟩
def check_6d983bd94006_2 := route domain_6d983bd94006_2
theorem rule_6d983bd94006_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6d983bd94006_2 p c fact other = .included ↔ territory domain_6d983bd94006_2 p c ∧
    fact domain_6d983bd94006_2.subject = .yes ∧ (domain_6d983bd94006_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6d983bd94006_2 p c fact other
example : check_6d983bd94006_2 "广东省" "河源市" (fun _ => .yes) .no = .included := by decide
example : check_6d983bd94006_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6d983bd94006_2 "广东省" "河源市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河源市电网建设和供电服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21057543005e7
原文
第二条　本条例适用于本市行政区域内电网的规划、建设、保护和供用电相关监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内电网的规划、建设、保护和供用电相关监督管理活动。」
-/
def domain_b7c49c099cb0_2 : Domain := ⟨"广东省", "河源市", "电网的规划、建设、保护和供用电相关监督管理活动", false⟩
def check_b7c49c099cb0_2 := route domain_b7c49c099cb0_2
theorem rule_b7c49c099cb0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b7c49c099cb0_2 p c fact other = .included ↔ territory domain_b7c49c099cb0_2 p c ∧
    fact domain_b7c49c099cb0_2.subject = .yes ∧ (domain_b7c49c099cb0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b7c49c099cb0_2 p c fact other
example : check_b7c49c099cb0_2 "广东省" "河源市" (fun _ => .yes) .no = .included := by decide
example : check_b7c49c099cb0_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b7c49c099cb0_2 "广东省" "河源市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《河源市革命旧址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f675243a0325
原文
第二十五条　革命旧址保护管理责任人应当履行下列职责：
（一）遵守革命旧址保护有关的法律法规；
（二）保持革命旧址整洁，进行日常维护；
（三）设置符合国家有关法律法规和技术规范规定的防火、防盗、防坍塌、防自然灾害、防破坏等安全设施，发现重大安全隐患或者发生重大险情时，立即采取相应的保护措施，并及时向县（区）文化行政主管部门或者乡镇人民政府、街道办事处报告；
（四）保持革命旧址建筑物、构筑物以及其他设施原状，保护革命旧址的安全；
（五）配合有关单位对革命旧址进行日常检查、抢救性保护、宣传利用和档案管理等工作；
（六）法律法规规定或者保护管理协议约定的其他保护管理职责。
分项义务 · 「革命旧址保护管理责任人应当履行下列职责：」
-/
def check_3639ae57cd04_25 := review .obligation 6
theorem rule_3639ae57cd04_25 (xs : List Item) :
    check_3639ae57cd04_25 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_3639ae57cd04_25 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_3639ae57cd04_25 (List.replicate 6 .yes) = .clear := by decide
example : check_3639ae57cd04_25 (List.replicate 6 .unknown) = .pending := by decide
example : check_3639ae57cd04_25 (List.replicate 5 .no) = .wrongCount := by decide

end LocalLaw.Supplement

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

/- 《梅州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f
原文
第十五条　市容和环境卫生责任人应当履行下列义务：
（一）保持市容整洁，无乱摆卖、乱搭建、乱张贴、乱涂画、乱吊挂、乱晾晒、乱开挖、乱堆放、乱停放等行为；
（二）保持环境卫生，无暴露垃圾、粪便、污水和引发病媒生物孳生的其他污染源；
（三）保持水域洁净，无漂浮垃圾或者水藻等漂浮生物，岸边无堆放垃圾或者其他废弃物；
（四）保持无扬尘，无焚烧烟尘污染，无恶臭污染，噪声、餐饮油烟排放达标；
（五）按照规定设置环境卫生设施，保持其整洁、完好；
（六）在市容和环境卫生行政主管部门指定的建筑垃圾收集点倾倒、投放建筑垃圾；
（七）承担法律、法规要求的维护市容和环境卫生的其他责任。
市容和环境卫生责任人对责任区内违反前款规定的行为，应当予以劝阻或者向市容和环境卫生等主管部门报告。
分项义务 · 「市容和环境卫生责任人应当履行下列义务：」
-/
def check_e4f9fb83b21e_15 := review .obligation 7
theorem rule_e4f9fb83b21e_15 (xs : List Item) :
    check_e4f9fb83b21e_15 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_e4f9fb83b21e_15 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_e4f9fb83b21e_15 (List.replicate 7 .yes) = .clear := by decide
example : check_e4f9fb83b21e_15 (List.replicate 7 .unknown) = .pending := by decide
example : check_e4f9fb83b21e_15 (List.replicate 6 .no) = .wrongCount := by decide

/- 《梅州市客家围龙屋保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d76e5f282a
原文
第二条　本条例适用于本市行政区域内客家围龙屋的保护。
本条例所称客家围龙屋，是指建筑主体前部分由堂屋与横屋构成方形，后部分由化胎与围屋构成半圆形，形态呈前方后圆，与建筑主体前的禾坪和半圆形水塘构成整体为椭圆形的以及因历史、地形、地势等原因造成半圆形水塘缺失的建筑物、构筑物。
地域和事项 · 「本条例适用于本市行政区域内客家围龙屋的保护。」
-/
def domain_45641bf89798_2 : Domain := ⟨"广东省", "梅州市", "客家围龙屋的保护", false⟩
def check_45641bf89798_2 := route domain_45641bf89798_2
theorem rule_45641bf89798_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_45641bf89798_2 p c fact other = .included ↔ territory domain_45641bf89798_2 p c ∧
    fact domain_45641bf89798_2.subject = .yes ∧ (domain_45641bf89798_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_45641bf89798_2 p c fact other
example : check_45641bf89798_2 "广东省" "梅州市" (fun _ => .yes) .no = .included := by decide
example : check_45641bf89798_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_45641bf89798_2 "广东省" "梅州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《梅州市客家围龙屋保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d76e5f282a
原文
第十九条　客家围龙屋保护规划应当包括下列内容：
（一）保护原则、保护内容、保护要求；
（二）客家围龙屋及其周边环境现状以及存在的问题；
（三）客家围龙屋的保护范围、建设控制地带及保护措施；
（四）改善基础设施、公共服务设施、居住环境的方案；
（五）客家围龙屋资源保护利用的内容；
（六）保护规划实施方案。
本条例所称保护范围是指客家围龙屋本体及周围一定范围实施重点保护的区域。建设控制地带是指客家围龙屋的保护范围外，为保护客家围龙屋的安全、环境、历史风貌对建设项目加以限制的区域。
县级人民政府文物主管部门会同自然资源、住房城乡建设主管部门，可以对列入保护名录的尚未核定公布为文物保护单位的不可移动文物的客家围龙屋和第三类客家围龙屋划定保护范围。市辖区内列入保护名录的尚未核定公布为文物保护单位的不可移动文物的客家围龙屋和第三类客家围龙屋，可以由市人民政府文物主管部门会同自然资源、住房城乡建设主管部门划定保护范围。
分项义务 · 「客家围龙屋保护规划应当包括下列内容：」
-/
def check_45641bf89798_19 := review .obligation 6
theorem rule_45641bf89798_19 (xs : List Item) :
    check_45641bf89798_19 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_45641bf89798_19 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_45641bf89798_19 (List.replicate 6 .yes) = .clear := by decide
example : check_45641bf89798_19 (List.replicate 6 .unknown) = .pending := by decide
example : check_45641bf89798_19 (List.replicate 5 .no) = .wrongCount := by decide

/- 《梅州市客家菜传承发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187f91382d41f6c
原文
第二条　本条例适用于本市行政区域内客家菜的文化传承传播、产业促进、人才培养等活动。
地域和事项 · 「本条例适用于本市行政区域内客家菜的文化传承传播、产业促进、人才培养等活动。」
-/
def domain_825d5d748cb5_2 : Domain := ⟨"广东省", "梅州市", "客家菜的文化传承传播、产业促进、人才培养等活动", false⟩
def check_825d5d748cb5_2 := route domain_825d5d748cb5_2
theorem rule_825d5d748cb5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_825d5d748cb5_2 p c fact other = .included ↔ territory domain_825d5d748cb5_2 p c ∧
    fact domain_825d5d748cb5_2.subject = .yes ∧ (domain_825d5d748cb5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_825d5d748cb5_2 p c fact other
example : check_825d5d748cb5_2 "广东省" "梅州市" (fun _ => .yes) .no = .included := by decide
example : check_825d5d748cb5_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_825d5d748cb5_2 "广东省" "梅州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《梅州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843655b7f92ab3
原文
第二条　本条例适用于本市行政区域内的文明行为促进工作以及相关活动。
本条例所称文明行为，是指遵守宪法和法律法规，符合社会主义道德要求，体现社会文明进步的行为。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进工作以及相关活动。」
-/
def domain_33f646c2e048_2 : Domain := ⟨"广东省", "梅州市", "的文明行为促进工作以及相关活动", false⟩
def check_33f646c2e048_2 := route domain_33f646c2e048_2
theorem rule_33f646c2e048_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_33f646c2e048_2 p c fact other = .included ↔ territory domain_33f646c2e048_2 p c ∧
    fact domain_33f646c2e048_2.subject = .yes ∧ (domain_33f646c2e048_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_33f646c2e048_2 p c fact other
example : check_33f646c2e048_2 "广东省" "梅州市" (fun _ => .yes) .no = .included := by decide
example : check_33f646c2e048_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_33f646c2e048_2 "广东省" "梅州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《梅州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843655b7f92ab3
原文
第四条　市、县级精神文明建设委员会负责统筹推进本行政区域内的文明行为促进工作。
市、县级精神文明建设委员会办事机构具体负责本行政区域内文明行为促进工作，履行下列职责：
（一）拟定文明行为促进工作规划、计划；
（二）建立健全精神文明建设目标责任制和考评制度；
（三）指导、协调、检查、考核和通报文明行为促进工作；
（四）督促有关单位查处不文明行为； 
（五）总结推广文明行为先进典型和经验，组织开展文明行为宣传等活动；
（六）法律法规规定的其他职责。
分项义务 · 「市、县级精神文明建设委员会办事机构具体负责本行政区域内文明行为促进工作，履行下列职责：」
-/
def check_33f646c2e048_4 := review .obligation 6
theorem rule_33f646c2e048_4 (xs : List Item) :
    check_33f646c2e048_4 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_33f646c2e048_4 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_33f646c2e048_4 (List.replicate 6 .yes) = .clear := by decide
example : check_33f646c2e048_4 (List.replicate 6 .unknown) = .pending := by decide
example : check_33f646c2e048_4 (List.replicate 5 .no) = .wrongCount := by decide

/- 《梅州市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a76676ed0004d
原文
第二条　本条例适用于本市行政区域内暴雨及其引发的洪水、山洪、地质灾害等灾害的预警、响应及其相关管理活动，对辖区内暴雨灾害频发多发的重点区域实行重点治理。
地域和事项 · 「本条例适用于本市行政区域内暴雨及其引发的洪水、山洪、地质灾害等灾害的预警、响应及其相关管理活动，对辖区内暴雨灾害频发多发的重点区域实行重点治理。」
-/
def domain_4ea2c4fcaf04_2 : Domain := ⟨"广东省", "梅州市", "暴雨及其引发的洪水、山洪、地质灾害等灾害的预警、响应及其相关管理活动，对辖区内暴雨灾害频发多发的重点区域实行重点治理", false⟩
def check_4ea2c4fcaf04_2 := route domain_4ea2c4fcaf04_2
theorem rule_4ea2c4fcaf04_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4ea2c4fcaf04_2 p c fact other = .included ↔ territory domain_4ea2c4fcaf04_2 p c ∧
    fact domain_4ea2c4fcaf04_2.subject = .yes ∧ (domain_4ea2c4fcaf04_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4ea2c4fcaf04_2 p c fact other
example : check_4ea2c4fcaf04_2 "广东省" "梅州市" (fun _ => .yes) .no = .included := by decide
example : check_4ea2c4fcaf04_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4ea2c4fcaf04_2 "广东省" "梅州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《梅州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde46ea0b659e
原文
第三条　市、县级人民政府有关部门在河道采砂监督管理工作中依法履行下列职责：
（一）水行政部门负责本行政区域内河道采砂的统一管理和监督检查工作，按照河道管理权限组织编制河道采砂规划和年度采砂计划，实施采砂许可，监督采砂人安全生产，查处违法采砂行为；
（二）公安部门负责查处河道采砂及其管理活动中违反治安管理法律法规的行为，查处运砂车辆超载、擅自超限等违法行为；
（三）自然资源部门负责查处河道采砂涉及的违反土地管理法律法规的行为；
（四）生态环境部门负责依法查处因河道采砂引起的水生态环境污染行为；
（五）交通运输部门负责依法查处损害航道通航条件的采砂行为以及运砂车辆在公路上擅自超限行驶的行为；
（六）农业农村部门负责渔业资源保护工作，查处河道采砂过程中违反渔业资源管理法律法规的行为；
（七）应急管理部门负责组织指导河道采砂生产安全事故的调查处理；
（八）其他有关部门按照各自职责履行河道采砂相关监督管理职责。
海事管理机构负责河道通航水域内采砂船舶的航行、停泊和作业的监督管理，依法查处未持有合格的船舶检验证书、船舶登记证书、船员证书或者必要的航行资料从事采砂、运砂作业等违法行为。
航道部门依法对河道采砂进行航道监督检查。
各有关部门和管理机构在履行河道采砂监督管理职责过程中发现不属于本部门或者本机构职权处理范围内的违法行为的，应当及时通报有管辖权的部门或者机构。
分项义务 · 「市、县级人民政府有关部门在河道采砂监督管理工作中依法履行下列职责：」
-/
def check_bb723ed03acb_3 := review .obligation 8
theorem rule_bb723ed03acb_3 (xs : List Item) :
    check_bb723ed03acb_3 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_bb723ed03acb_3 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_bb723ed03acb_3 (List.replicate 8 .yes) = .clear := by decide
example : check_bb723ed03acb_3 (List.replicate 8 .unknown) = .pending := by decide
example : check_bb723ed03acb_3 (List.replicate 7 .no) = .wrongCount := by decide

/- 《梅州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde46ea0b659e
原文
第二十四条　有下列行为之一的，由市、县级人民政府水行政部门依照《广东省河道采砂管理条例》第四十二条规定进行处罚：
（一）无河道采砂许可证采砂的；
（二）不按照河道采砂许可证规定采砂或者在禁采期、临时禁采区、禁止采砂作业时段采砂的；
（三）不按照经批准的河道管理范围内特定活动实施方案对吹填固基、整治疏浚河道或者航道、涉水工程进行河道采砂或者销售河砂的。
对违反本条例规定的其他行为，依照相关法律法规予以处理。
列举情形之一 · 「有下列行为之一的，由市、县级人民政府水行政部门依照《广东省河道采砂管理条例》第四十二条规定进行处罚：」
-/
def check_bb723ed03acb_24 := review .alternative 3
theorem rule_bb723ed03acb_24 (xs : List Item) :
    check_bb723ed03acb_24 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_bb723ed03acb_24 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_bb723ed03acb_24 (List.replicate 3 .no) = .clear := by decide
example : check_bb723ed03acb_24 (List.replicate 3 .unknown) = .pending := by decide
example : check_bb723ed03acb_24 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《梅州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71bc5ab0d75
原文
第二条　本条例适用于本市行政区域内海绵城市规划建设、运营维护和管理等活动。
地域和事项 · 「本条例适用于本市行政区域内海绵城市规划建设、运营维护和管理等活动。」
-/
def domain_28e0f18d3994_2 : Domain := ⟨"广东省", "梅州市", "海绵城市规划建设、运营维护和管理等活动", false⟩
def check_28e0f18d3994_2 := route domain_28e0f18d3994_2
theorem rule_28e0f18d3994_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_28e0f18d3994_2 p c fact other = .included ↔ territory domain_28e0f18d3994_2 p c ∧
    fact domain_28e0f18d3994_2.subject = .yes ∧ (domain_28e0f18d3994_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_28e0f18d3994_2 p c fact other
example : check_28e0f18d3994_2 "广东省" "梅州市" (fun _ => .yes) .no = .included := by decide
example : check_28e0f18d3994_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_28e0f18d3994_2 "广东省" "梅州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《梅州市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017692dca32414ef
原文
第二条　本市行政区域内红色资源的认定、保护、管理、传承和利用，适用本条例。
地域和事项 · 「本市行政区域内红色资源的认定、保护、管理、传承和利用，适用本条例。」
-/
def domain_dc5c40e35aa3_2 : Domain := ⟨"广东省", "梅州市", "红色资源的认定、保护、管理、传承和利用", false⟩
def check_dc5c40e35aa3_2 := route domain_dc5c40e35aa3_2
theorem rule_dc5c40e35aa3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_dc5c40e35aa3_2 p c fact other = .included ↔ territory domain_dc5c40e35aa3_2 p c ∧
    fact domain_dc5c40e35aa3_2.subject = .yes ∧ (domain_dc5c40e35aa3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_dc5c40e35aa3_2 p c fact other
example : check_dc5c40e35aa3_2 "广东省" "梅州市" (fun _ => .yes) .no = .included := by decide
example : check_dc5c40e35aa3_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_dc5c40e35aa3_2 "广东省" "梅州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《梅州市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017692dca32414ef
原文
第二十三条　列入保护名录的不可移动红色资源本体及其保护范围内不得从事下列行为：
（一）违法排放污染物；
（二）生产、存储或者经营危害红色资源安全的易燃、易爆、腐蚀性物品等；
（三）安装影响红色资源安全的设施设备；
（四）刻划、涂污、损坏红色资源；
（五）涂污、损毁或者擅自设置、移动、拆除红色资源保护单位标志；
（六）损毁红色资源保护设施或者擅自设置广告设施；
（七）开展与红色资源环境氛围不相协调的经营、娱乐等活动；
（八）其他破坏红色资源环境和危害红色资源安全的行为。
分项禁止 · 「列入保护名录的不可移动红色资源本体及其保护范围内不得从事下列行为：」
-/
def check_dc5c40e35aa3_23 := review .prohibition 8
theorem rule_dc5c40e35aa3_23 (xs : List Item) :
    check_dc5c40e35aa3_23 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_dc5c40e35aa3_23 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_dc5c40e35aa3_23 (List.replicate 8 .no) = .clear := by decide
example : check_dc5c40e35aa3_23 (List.replicate 8 .unknown) = .pending := by decide
example : check_dc5c40e35aa3_23 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《梅州市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017692dca32414ef
原文
第二十六条　红色资源保护责任人应当履行下列责任：
（一）进行保养、维护、修缮和修复；
（二）落实防火、防盗、防范自然灾害等安全措施，发现危害红色资源安全险情时，立即采取抢救措施并向有关部门报告；
（三）保持红色资源原状，不得损毁或者擅自改建、拆除红色资源所依存的建筑物、构筑物以及其他设施；
（四）配合有关部门开展日常检查、宣传教育、保护利用；
（五）法律法规规定的其他责任。
分项义务 · 「红色资源保护责任人应当履行下列责任：」
-/
def check_dc5c40e35aa3_26 := review .obligation 5
theorem rule_dc5c40e35aa3_26 (xs : List Item) :
    check_dc5c40e35aa3_26 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_dc5c40e35aa3_26 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_dc5c40e35aa3_26 (List.replicate 5 .yes) = .clear := by decide
example : check_dc5c40e35aa3_26 (List.replicate 5 .unknown) = .pending := by decide
example : check_dc5c40e35aa3_26 (List.replicate 4 .no) = .wrongCount := by decide

/- 《梅州市青少年足球发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429d200022c69
原文
第二条　本市行政区域内青少年足球的发展、促进等活动，适用本条例。
地域和事项 · 「本市行政区域内青少年足球的发展、促进等活动，适用本条例。」
-/
def domain_3a98f472df22_2 : Domain := ⟨"广东省", "梅州市", "青少年足球的发展、促进等活动", false⟩
def check_3a98f472df22_2 := route domain_3a98f472df22_2
theorem rule_3a98f472df22_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3a98f472df22_2 p c fact other = .included ↔ territory domain_3a98f472df22_2 p c ∧
    fact domain_3a98f472df22_2.subject = .yes ∧ (domain_3a98f472df22_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3a98f472df22_2 p c fact other
example : check_3a98f472df22_2 "广东省" "梅州市" (fun _ => .yes) .no = .included := by decide
example : check_3a98f472df22_2 "广东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3a98f472df22_2 "广东省" "梅州市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement

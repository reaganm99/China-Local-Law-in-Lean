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

/- 《宿州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560cc4127718c
原文
第二条　本条例适用于本市行政区域内优化营商环境工作。
地域和事项 · 「本条例适用于本市行政区域内优化营商环境工作。」
-/
def domain_6504949c0f4e_2 : Domain := ⟨"安徽省", "宿州市", "优化营商环境工作", false⟩
def check_6504949c0f4e_2 := route domain_6504949c0f4e_2
theorem rule_6504949c0f4e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_6504949c0f4e_2 p c fact other = .included ↔ territory domain_6504949c0f4e_2 p c ∧
    fact domain_6504949c0f4e_2.subject = .yes ∧ (domain_6504949c0f4e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_6504949c0f4e_2 p c fact other
example : check_6504949c0f4e_2 "安徽省" "宿州市" (fun _ => .yes) .no = .included := by decide
example : check_6504949c0f4e_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_6504949c0f4e_2 "安徽省" "宿州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宿州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019081a55e002f8e
原文
第二条　本条例适用于本市行政区域内公共场所的控制吸烟工作。
地域和事项 · 「本条例适用于本市行政区域内公共场所的控制吸烟工作。」
-/
def domain_e0afbd5dfaa8_2 : Domain := ⟨"安徽省", "宿州市", "公共场所的控制吸烟工作", false⟩
def check_e0afbd5dfaa8_2 := route domain_e0afbd5dfaa8_2
theorem rule_e0afbd5dfaa8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e0afbd5dfaa8_2 p c fact other = .included ↔ territory domain_e0afbd5dfaa8_2 p c ∧
    fact domain_e0afbd5dfaa8_2.subject = .yes ∧ (domain_e0afbd5dfaa8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e0afbd5dfaa8_2 p c fact other
example : check_e0afbd5dfaa8_2 "安徽省" "宿州市" (fun _ => .yes) .no = .included := by decide
example : check_e0afbd5dfaa8_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e0afbd5dfaa8_2 "安徽省" "宿州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宿州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019081a55e002f8e
原文
第七条　禁止吸烟场所的经营者或者管理者应当履行下列职责：
（一）在醒目位置设置禁止吸烟标识和监管电话；
（二）不放置与吸烟有关的器具；
（三）开展禁止吸烟的宣传；
（四）对禁止吸烟场所内的吸烟者进行劝阻；对不听劝阻的，及时向本条例第三条规定的监督管理部门报告。
分项义务 · 「禁止吸烟场所的经营者或者管理者应当履行下列职责：」
-/
def check_e0afbd5dfaa8_7 := review .obligation 4
theorem rule_e0afbd5dfaa8_7 (xs : List Item) :
    check_e0afbd5dfaa8_7 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_e0afbd5dfaa8_7 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_e0afbd5dfaa8_7 (List.replicate 4 .yes) = .clear := by decide
example : check_e0afbd5dfaa8_7 (List.replicate 4 .unknown) = .pending := by decide
example : check_e0afbd5dfaa8_7 (List.replicate 3 .no) = .wrongCount := by decide

/- 《宿州市农村垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0853433a41389
原文
第二十七条　农村垃圾收集、运输活动应当遵守下列规定：
（一）按时将农村垃圾运输到转运站或者垃圾处置设施、场所；经过转运站转运的，应当密闭存放，存放时间不得超过二十四个小时；
（二）及时清理作业场地，保持垃圾收集点、转运站和周边环境干净整洁；
（三）垃圾运输车辆应当采取密闭或者其他措施防止遗撒，并按照规定路线行驶，运输过程中不得滴漏、丢弃、抛撒垃圾。
分项义务 · 「农村垃圾收集、运输活动应当遵守下列规定：」
-/
def check_224267fe70b0_27 := review .obligation 3
theorem rule_224267fe70b0_27 (xs : List Item) :
    check_224267fe70b0_27 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_224267fe70b0_27 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_224267fe70b0_27 (List.replicate 3 .yes) = .clear := by decide
example : check_224267fe70b0_27 (List.replicate 3 .unknown) = .pending := by decide
example : check_224267fe70b0_27 (List.replicate 2 .no) = .wrongCount := by decide

/- 《宿州市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085353ba22d53
原文
第二条　本条例适用于本市行政区域内餐饮浪费行为的制止及其监督管理活动。
地域和事项 · 「本条例适用于本市行政区域内餐饮浪费行为的制止及其监督管理活动。」
-/
def domain_a359bb679691_2 : Domain := ⟨"安徽省", "宿州市", "餐饮浪费行为的制止及其监督管理活动", false⟩
def check_a359bb679691_2 := route domain_a359bb679691_2
theorem rule_a359bb679691_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a359bb679691_2 p c fact other = .included ↔ territory domain_a359bb679691_2 p c ∧
    fact domain_a359bb679691_2.subject = .yes ∧ (domain_a359bb679691_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a359bb679691_2 p c fact other
example : check_a359bb679691_2 "安徽省" "宿州市" (fun _ => .yes) .no = .included := by decide
example : check_a359bb679691_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a359bb679691_2 "安徽省" "宿州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宿州市夹沟香稻米保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcf6eef533b2
原文
第二条　本条例适用于本市行政区域内夹沟香稻米的种质资源保护、种植、加工、销售、知识产权保护等保护和发展工作及其监督管理等活动。
地域和事项 · 「本条例适用于本市行政区域内夹沟香稻米的种质资源保护、种植、加工、销售、知识产权保护等保护和发展工作及其监督管理等活动。」
-/
def domain_5457261f9b26_2 : Domain := ⟨"安徽省", "宿州市", "夹沟香稻米的种质资源保护、种植、加工、销售、知识产权保护等保护和发展工作及其监督管理等活动", false⟩
def check_5457261f9b26_2 := route domain_5457261f9b26_2
theorem rule_5457261f9b26_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5457261f9b26_2 p c fact other = .included ↔ territory domain_5457261f9b26_2 p c ∧
    fact domain_5457261f9b26_2.subject = .yes ∧ (domain_5457261f9b26_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5457261f9b26_2 p c fact other
example : check_5457261f9b26_2 "安徽省" "宿州市" (fun _ => .yes) .no = .included := by decide
example : check_5457261f9b26_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5457261f9b26_2 "安徽省" "宿州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宿州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534f8172d51
原文
第二条　本条例适用于本市行政区域内的文明行为促进工作。
本条例所称文明行为，是指遵守宪法和法律、法规规定，践行社会主义核心价值观，符合社会主义道德要求，继承和发扬中华优秀传统文化和传统美德，推动新时代社会文明进步的行为。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进工作。」
-/
def domain_144c768c5c3d_2 : Domain := ⟨"安徽省", "宿州市", "的文明行为促进工作", false⟩
def check_144c768c5c3d_2 := route domain_144c768c5c3d_2
theorem rule_144c768c5c3d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_144c768c5c3d_2 p c fact other = .included ↔ territory domain_144c768c5c3d_2 p c ∧
    fact domain_144c768c5c3d_2.subject = .yes ∧ (domain_144c768c5c3d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_144c768c5c3d_2 p c fact other
example : check_144c768c5c3d_2 "安徽省" "宿州市" (fun _ => .yes) .no = .included := by decide
example : check_144c768c5c3d_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_144c768c5c3d_2 "安徽省" "宿州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宿州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da18510074e7
原文
第二条　本条例适用于本市行政区域内淮海战役红色资源的保护管理、传承弘扬、监督保障等活动。
地域和事项 · 「本条例适用于本市行政区域内淮海战役红色资源的保护管理、传承弘扬、监督保障等活动。」
-/
def domain_194f2de6a466_2 : Domain := ⟨"安徽省", "宿州市", "淮海战役红色资源的保护管理、传承弘扬、监督保障等活动", false⟩
def check_194f2de6a466_2 := route domain_194f2de6a466_2
theorem rule_194f2de6a466_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_194f2de6a466_2 p c fact other = .included ↔ territory domain_194f2de6a466_2 p c ∧
    fact domain_194f2de6a466_2.subject = .yes ∧ (domain_194f2de6a466_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_194f2de6a466_2 p c fact other
example : check_194f2de6a466_2 "安徽省" "宿州市" (fun _ => .yes) .no = .included := by decide
example : check_194f2de6a466_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_194f2de6a466_2 "安徽省" "宿州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宿州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da18510074e7
原文
第十九条　淮海战役红色资源实行保护责任人制度，保护责任人按照省有关规定确定。
淮海战役红色资源保护责任人应当履行下列职责：
（一）开展保养、维护和修缮、修复；
（二）采取日常巡查、防火、防盗、防损坏等安全措施；
（三）发现重大险情或者隐患，立即向有关部门或者所在地乡镇人民政府、街道办事处报告并采取相应抢救保护措施；
（四）配合有关部门进行监督检查、维修、宣传；
（五）法律、法规规定的其他职责。
分项义务 · 「淮海战役红色资源保护责任人应当履行下列职责：」
-/
def check_194f2de6a466_19 := review .obligation 5
theorem rule_194f2de6a466_19 (xs : List Item) :
    check_194f2de6a466_19 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_194f2de6a466_19 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_194f2de6a466_19 (List.replicate 5 .yes) = .clear := by decide
example : check_194f2de6a466_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_194f2de6a466_19 (List.replicate 4 .no) = .wrongCount := by decide

/- 《宿州市砀山酥梨产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba06aca404bb6
原文
第二条　本条例适用于本市行政区域内砀山酥梨的种植管理、流通与加工、标准化建设、品牌建设与保护、产业促进与服务等活动。
地域和事项 · 「本条例适用于本市行政区域内砀山酥梨的种植管理、流通与加工、标准化建设、品牌建设与保护、产业促进与服务等活动。」
-/
def domain_e0b3d5aa808d_2 : Domain := ⟨"安徽省", "宿州市", "砀山酥梨的种植管理、流通与加工、标准化建设、品牌建设与保护、产业促进与服务等活动", false⟩
def check_e0b3d5aa808d_2 := route domain_e0b3d5aa808d_2
theorem rule_e0b3d5aa808d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e0b3d5aa808d_2 p c fact other = .included ↔ territory domain_e0b3d5aa808d_2 p c ∧
    fact domain_e0b3d5aa808d_2.subject = .yes ∧ (domain_e0b3d5aa808d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e0b3d5aa808d_2 p c fact other
example : check_e0b3d5aa808d_2 "安徽省" "宿州市" (fun _ => .yes) .no = .included := by decide
example : check_e0b3d5aa808d_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e0b3d5aa808d_2 "安徽省" "宿州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宿州市符离集烧鸡保护与发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ff2019c45430fb07c32
原文
第二条　本条例适用于本市行政区域内符离集烧鸡的传统制作工艺和文化传承、生产经营、品牌建设、产业促进与服务等活动。
本条例所称符离集烧鸡是指二千年之前起源于本市埇桥区符离镇，以淮北麻鸡或者其他优质鸡为原料，按照传统工艺制作，具有色佳味美、香气扑鼻、肉烂脱骨等独特风味的卤味食品。
地域和事项 · 「本条例适用于本市行政区域内符离集烧鸡的传统制作工艺和文化传承、生产经营、品牌建设、产业促进与服务等活动。」
-/
def domain_0f1cb2e3f6ed_2 : Domain := ⟨"安徽省", "宿州市", "符离集烧鸡的传统制作工艺和文化传承、生产经营、品牌建设、产业促进与服务等活动", false⟩
def check_0f1cb2e3f6ed_2 := route domain_0f1cb2e3f6ed_2
theorem rule_0f1cb2e3f6ed_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0f1cb2e3f6ed_2 p c fact other = .included ↔ territory domain_0f1cb2e3f6ed_2 p c ∧
    fact domain_0f1cb2e3f6ed_2.subject = .yes ∧ (domain_0f1cb2e3f6ed_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0f1cb2e3f6ed_2 p c fact other
example : check_0f1cb2e3f6ed_2 "安徽省" "宿州市" (fun _ => .yes) .no = .included := by decide
example : check_0f1cb2e3f6ed_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0f1cb2e3f6ed_2 "安徽省" "宿州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宿州市采石场修复条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f403860ae
原文
第二条　本条例适用于本市行政区域内的采石场修复活动。
本条例所称采石场修复是指通过治理恢复措施，使因开采山石资源活动破坏的土地、山体的地质环境达到安全、美观、可利用的状态。
地域和事项 · 「本条例适用于本市行政区域内的采石场修复活动。」
-/
def domain_5c8d379578ef_2 : Domain := ⟨"安徽省", "宿州市", "的采石场修复活动", false⟩
def check_5c8d379578ef_2 := route domain_5c8d379578ef_2
theorem rule_5c8d379578ef_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5c8d379578ef_2 p c fact other = .included ↔ territory domain_5c8d379578ef_2 p c ∧
    fact domain_5c8d379578ef_2.subject = .yes ∧ (domain_5c8d379578ef_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5c8d379578ef_2 p c fact other
example : check_5c8d379578ef_2 "安徽省" "宿州市" (fun _ => .yes) .no = .included := by decide
example : check_5c8d379578ef_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5c8d379578ef_2 "安徽省" "宿州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宿州市采石场修复条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f403860ae
原文
第八条　采石场修复方案应当包括下列内容：
（一）
采石场所在矿山基本情况和地质环境现状；
（二）修复措施、期限和进度计划；
（三）采石场地质环境监测方案；
（四）修复工程经费概算；
（五）矿山地质环境治理恢复和保证金缴存承诺书，承诺缴存保证金总金额不得低于修复所需费用；
（六）法律、法规、规章规定的其他内容。
分项义务 · 「采石场修复方案应当包括下列内容：」
-/
def check_5c8d379578ef_8 := review .obligation 6
theorem rule_5c8d379578ef_8 (xs : List Item) :
    check_5c8d379578ef_8 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_5c8d379578ef_8 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_5c8d379578ef_8 (List.replicate 6 .yes) = .clear := by decide
example : check_5c8d379578ef_8 (List.replicate 6 .unknown) = .pending := by decide
example : check_5c8d379578ef_8 (List.replicate 5 .no) = .wrongCount := by decide

/- 《宿州市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b57c461040b
原文
第二条　本规定适用于本市行政区域内非物质文化遗产的保护、传承、利用和发展等活动。
地域和事项 · 「本规定适用于本市行政区域内非物质文化遗产的保护、传承、利用和发展等活动。」
-/
def domain_84a1fb93c52a_2 : Domain := ⟨"安徽省", "宿州市", "非物质文化遗产的保护、传承、利用和发展等活动", false⟩
def check_84a1fb93c52a_2 := route domain_84a1fb93c52a_2
theorem rule_84a1fb93c52a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_84a1fb93c52a_2 p c fact other = .included ↔ territory domain_84a1fb93c52a_2 p c ∧
    fact domain_84a1fb93c52a_2.subject = .yes ∧ (domain_84a1fb93c52a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_84a1fb93c52a_2 p c fact other
example : check_84a1fb93c52a_2 "安徽省" "宿州市" (fun _ => .yes) .no = .included := by decide
example : check_84a1fb93c52a_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_84a1fb93c52a_2 "安徽省" "宿州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宿州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534833f2d4e
原文
第二条　本条例适用于本市行政区域内集中式饮用水水源地的确定、保护和监督管理活动。
本条例所称集中式饮用水水源地，是指提供居民生活及公共服务用水，且供水人口在一千人以上的取水工程的水源地域，包括饮用水地表水源地和饮用水地下水源地。
分散式饮用水水源地的保护，依照有关法律、法规和规章执行。
地域和事项 · 「本条例适用于本市行政区域内集中式饮用水水源地的确定、保护和监督管理活动。」
-/
def domain_3287b0b949c7_2 : Domain := ⟨"安徽省", "宿州市", "集中式饮用水水源地的确定、保护和监督管理活动", false⟩
def check_3287b0b949c7_2 := route domain_3287b0b949c7_2
theorem rule_3287b0b949c7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3287b0b949c7_2 p c fact other = .included ↔ territory domain_3287b0b949c7_2 p c ∧
    fact domain_3287b0b949c7_2.subject = .yes ∧ (domain_3287b0b949c7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3287b0b949c7_2 p c fact other
example : check_3287b0b949c7_2 "安徽省" "宿州市" (fun _ => .yes) .no = .included := by decide
example : check_3287b0b949c7_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3287b0b949c7_2 "安徽省" "宿州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《宿州市高标准农田建设和保护促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2abb06528c
原文
第二条　本条例适用于本市行政区域内高标准农田的规划、建设、保护利用和监督管理等活动。
本条例所称高标准农田，是指依据国家和省规定建设，田块平整、集中连片、设施完善、节水高效、农电配套、宜机作业、土壤肥沃、生态友好、抗灾能力强，与现代农业生产和经营方式相适应的旱涝保收、稳产高产的耕地。
地域和事项 · 「本条例适用于本市行政区域内高标准农田的规划、建设、保护利用和监督管理等活动。」
-/
def domain_0245da39adc3_2 : Domain := ⟨"安徽省", "宿州市", "高标准农田的规划、建设、保护利用和监督管理等活动", false⟩
def check_0245da39adc3_2 := route domain_0245da39adc3_2
theorem rule_0245da39adc3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0245da39adc3_2 p c fact other = .included ↔ territory domain_0245da39adc3_2 p c ∧
    fact domain_0245da39adc3_2.subject = .yes ∧ (domain_0245da39adc3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0245da39adc3_2 p c fact other
example : check_0245da39adc3_2 "安徽省" "宿州市" (fun _ => .yes) .no = .included := by decide
example : check_0245da39adc3_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0245da39adc3_2 "安徽省" "宿州市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement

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

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文
第十九条　市人民代表大会会议设立秘书处。秘书处由大会秘书长一人和大会副秘书长若干人组成，下设若干工作机构。
秘书处在大会秘书长领导下，履行下列职责：
（一）负责会议组织、服务、保障、文件起草等工作；
（二）联络协调各代表团、秘书处各工作机构的具体事宜；
（三）汇总各代表团审议有关报告、议案的审议意见等，并向主席团报告；
（四）办理主席团交付的其他事项和处理会议的其他工作。
大会副秘书长协助大会秘书长工作。
分项义务 · 「秘书处在大会秘书长领导下，履行下列职责：」
-/
def check_62d3c5eccecc_19 := review .obligation 4
theorem rule_62d3c5eccecc_19 (xs : List Item) :
    check_62d3c5eccecc_19 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_62d3c5eccecc_19 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_62d3c5eccecc_19 (List.replicate 4 .yes) = .clear := by decide
example : check_62d3c5eccecc_19 (List.replicate 4 .unknown) = .pending := by decide
example : check_62d3c5eccecc_19 (List.replicate 3 .no) = .wrongCount := by decide

/- 《丹东市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
原文
第二条　本条例适用于本市行政区域内的养老服务以及相关扶持保障、监督管理、发展促进等活动。
本条例所称的养老服务，是指在家庭成员以及其他赡养人、扶养人承担赡养、扶养义务的基础上，由政府和社会为老年人提供的生活照料、医疗保健、康复护理、文体娱乐、精神慰藉、紧急救援、安宁疗护等服务，主要包括居家社区养老服务和机构养老服务。
地域和事项 · 「本条例适用于本市行政区域内的养老服务以及相关扶持保障、监督管理、发展促进等活动。」
-/
def domain_76b65bc62918_2 : Domain := ⟨"辽宁省", "丹东市", "的养老服务以及相关扶持保障、监督管理、发展促进等活动", false⟩
def check_76b65bc62918_2 := route domain_76b65bc62918_2
theorem rule_76b65bc62918_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_76b65bc62918_2 p c fact other = .included ↔ territory domain_76b65bc62918_2 p c ∧
    fact domain_76b65bc62918_2.subject = .yes ∧ (domain_76b65bc62918_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_76b65bc62918_2 p c fact other
example : check_76b65bc62918_2 "辽宁省" "丹东市" (fun _ => .yes) .no = .included := by decide
example : check_76b65bc62918_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_76b65bc62918_2 "辽宁省" "丹东市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《丹东市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882e5b7e1181e
原文
第三十条　用户不得有下列行为：
（一）排放和取用供热设施内的热水或者蒸汽；
（二）阻碍供热单位对供热设施进行维护、管理；
（三）擅自安装放水阀、循环泵；
（四）擅自改动、迁移、拆除室内供热设施，确实影响供热质量的；
（五）擅自开启、调节、移动、拆除供热阀门及铅封、计量器具等；
（六）擅自扩大供热面积；
（七）其他影响供热设施正常运行和供热质量的行为。
用户因上述行为造成温度不达标的，由其自行承担责任，但用户已按照供热单位要求改正的除外；造成其他用户温度不达标的，应当承担相应的民事责任。
分项禁止 · 「用户不得有下列行为：」
-/
def check_428261599381_30 := review .prohibition 7
theorem rule_428261599381_30 (xs : List Item) :
    check_428261599381_30 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_428261599381_30 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_428261599381_30 (List.replicate 7 .no) = .clear := by decide
example : check_428261599381_30 (List.replicate 7 .unknown) = .pending := by decide
example : check_428261599381_30 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《丹东市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c536146d0814
原文
第二条　本市行政区域内文明行为促进工作，适用本条例。
本条例所称文明行为，是指遵守宪法和法律、法规规定，符合社会主义道德要求，体现社会主义核心价值观，维护公序良俗、引领社会风尚、推动社会文明进步的行为。
地域和事项 · 「本市行政区域内文明行为促进工作，适用本条例。」
-/
def domain_2de90f02b8fc_2 : Domain := ⟨"辽宁省", "丹东市", "文明行为促进工作", false⟩
def check_2de90f02b8fc_2 := route domain_2de90f02b8fc_2
theorem rule_2de90f02b8fc_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2de90f02b8fc_2 p c fact other = .included ↔ territory domain_2de90f02b8fc_2 p c ∧
    fact domain_2de90f02b8fc_2.subject = .yes ∧ (domain_2de90f02b8fc_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2de90f02b8fc_2 p c fact other
example : check_2de90f02b8fc_2 "辽宁省" "丹东市" (fun _ => .yes) .no = .included := by decide
example : check_2de90f02b8fc_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2de90f02b8fc_2 "辽宁省" "丹东市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《丹东市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c536146d0814
原文
第八条　在维护公共场所秩序方面，应当遵守下列文明行为规范：
（一）言行举止得体，不大声喧哗；
（二）着装整洁，不在公共场所赤膊；
（三）等候服务依次排队，有序礼让；
（四）在公共场所和公共交通工具内控制手机及其他电子设备音量；
（五）娱乐、健身时合理使用场地、设施、设备，不干扰他人；
（六）不违反规定放飞无人机、燃放孔明灯；
（七）遇到突发事件时，应当服从现场指挥，配合应急处置；
（八）其他维护公共场所秩序的文明行为规范。
分项义务 · 「在维护公共场所秩序方面，应当遵守下列文明行为规范：」
-/
def check_2de90f02b8fc_8 := review .obligation 8
theorem rule_2de90f02b8fc_8 (xs : List Item) :
    check_2de90f02b8fc_8 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_2de90f02b8fc_8 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_2de90f02b8fc_8 (List.replicate 8 .yes) = .clear := by decide
example : check_2de90f02b8fc_8 (List.replicate 8 .unknown) = .pending := by decide
example : check_2de90f02b8fc_8 (List.replicate 7 .no) = .wrongCount := by decide

/- 《丹东市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c536146d0814
原文
第十二条　在文明经营方面，应当遵守下列文明行为规范：
（一）依法经营、诚实守信、公平竞争、文明服务，履行法定和约定义务；
（二）不违反规定摆摊设点、占道经营，保持卫生整洁；
（三）不采用发出高噪声的方法招揽顾客；
（四）不随意悬挂条幅、张贴和发放广告；
（五）其他文明经营行为规范。
分项义务 · 「在文明经营方面，应当遵守下列文明行为规范：」
-/
def check_2de90f02b8fc_12 := review .obligation 5
theorem rule_2de90f02b8fc_12 (xs : List Item) :
    check_2de90f02b8fc_12 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_2de90f02b8fc_12 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_2de90f02b8fc_12 (List.replicate 5 .yes) = .clear := by decide
example : check_2de90f02b8fc_12 (List.replicate 5 .unknown) = .pending := by decide
example : check_2de90f02b8fc_12 (List.replicate 4 .no) = .wrongCount := by decide

/- 《丹东市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c536146d0814
原文
第十三条　在健康文明生活方面，应当遵守下列文明行为规范：
（一）节约水、电、气等公共资源；
（二）避免过度包装，减少塑料制品和一次性餐具使用；
（三）节约粮食，适量点餐，杜绝浪费；
（四）用餐实行分餐制、使用公筷公勺；
（五）文明节俭操办婚丧祭贺等事宜；
（六）其他文明健康、绿色环保生活行为规范。
分项义务 · 「在健康文明生活方面，应当遵守下列文明行为规范：」
-/
def check_2de90f02b8fc_13 := review .obligation 6
theorem rule_2de90f02b8fc_13 (xs : List Item) :
    check_2de90f02b8fc_13 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_2de90f02b8fc_13 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_2de90f02b8fc_13 (List.replicate 6 .yes) = .clear := by decide
example : check_2de90f02b8fc_13 (List.replicate 6 .unknown) = .pending := by decide
example : check_2de90f02b8fc_13 (List.replicate 5 .no) = .wrongCount := by decide

/- 《丹东市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c536146d0814
原文
第十四条　在文明旅游方面，应当遵守下列文明行为规范：
（一）尊重当地风俗习惯和宗教信仰；
（二）遵守边境地区管理规定和景区景点秩序，服从管理；
（三）爱护文物古迹、公共设施、花草树木，维护景区环境；
（四）其他文明旅游的行为规范。
分项义务 · 「在文明旅游方面，应当遵守下列文明行为规范：」
-/
def check_2de90f02b8fc_14 := review .obligation 4
theorem rule_2de90f02b8fc_14 (xs : List Item) :
    check_2de90f02b8fc_14 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_2de90f02b8fc_14 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_2de90f02b8fc_14 (List.replicate 4 .yes) = .clear := by decide
example : check_2de90f02b8fc_14 (List.replicate 4 .unknown) = .pending := by decide
example : check_2de90f02b8fc_14 (List.replicate 3 .no) = .wrongCount := by decide

/- 《丹东市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c536146d0814
原文
第十五条　在维护医疗秩序方面，应当遵守下列文明行为规范：
（一）遵守各项诊疗服务制度；
（二）尊重和配合医护人员工作；
（三）通过合法途径解决医疗纠纷；
（四）其他维护医疗秩序的文明行为规范。
分项义务 · 「在维护医疗秩序方面，应当遵守下列文明行为规范：」
-/
def check_2de90f02b8fc_15 := review .obligation 4
theorem rule_2de90f02b8fc_15 (xs : List Item) :
    check_2de90f02b8fc_15 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_2de90f02b8fc_15 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_2de90f02b8fc_15 (List.replicate 4 .yes) = .clear := by decide
example : check_2de90f02b8fc_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_2de90f02b8fc_15 (List.replicate 3 .no) = .wrongCount := by decide

/- 《丹东市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c536146d0814
原文
第十六条　在维护网络文明方面，应当遵守下列文明行为规范：
（一）文明互动，理性表达；
（二）尊重他人权利，拒绝网络暴力；
（三）抵制网络谣言和不良信息，不造谣、不信谣、不传谣；
（四）其他维护网络文明的行为规范。
分项义务 · 「在维护网络文明方面，应当遵守下列文明行为规范：」
-/
def check_2de90f02b8fc_16 := review .obligation 4
theorem rule_2de90f02b8fc_16 (xs : List Item) :
    check_2de90f02b8fc_16 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_2de90f02b8fc_16 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_2de90f02b8fc_16 (List.replicate 4 .yes) = .clear := by decide
example : check_2de90f02b8fc_16 (List.replicate 4 .unknown) = .pending := by decide
example : check_2de90f02b8fc_16 (List.replicate 3 .no) = .wrongCount := by decide

/- 《丹东市机动车停放条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187cb5ba6932b02
原文
第二条　本市行政区域内停车设施的规划、建设、管理和机动车停放行为的管理，适用本条例。
地域和事项 · 「本市行政区域内停车设施的规划、建设、管理和机动车停放行为的管理，适用本条例。」
-/
def domain_29cafb5215a4_2 : Domain := ⟨"辽宁省", "丹东市", "停车设施的规划、建设、管理和机动车停放行为的管理", false⟩
def check_29cafb5215a4_2 := route domain_29cafb5215a4_2
theorem rule_29cafb5215a4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_29cafb5215a4_2 p c fact other = .included ↔ territory domain_29cafb5215a4_2 p c ∧
    fact domain_29cafb5215a4_2.subject = .yes ∧ (domain_29cafb5215a4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_29cafb5215a4_2 p c fact other
example : check_29cafb5215a4_2 "辽宁省" "丹东市" (fun _ => .yes) .no = .included := by decide
example : check_29cafb5215a4_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_29cafb5215a4_2 "辽宁省" "丹东市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《丹东市机动车停放条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187cb5ba6932b02
原文
第十五条　有下列情形之一的，公安交管部门应当对道路停车泊位予以撤销：
（一）道路交通状况发生变化，道路停放机动车已经影响车辆正常通行的；
（二）服务半径二百米内的公共停车设施能够满足停放需求的；
（三）因城市基础设施建设或者其他公共项目建设需要的；
（四）其他需要撤销的情形。
道路停车泊位被撤销后，公安交管部门应当及时恢复道路通行，完善相应的交通设施。
列举情形之一 · 「有下列情形之一的，公安交管部门应当对道路停车泊位予以撤销：」
-/
def check_29cafb5215a4_15 := review .alternative 4
theorem rule_29cafb5215a4_15 (xs : List Item) :
    check_29cafb5215a4_15 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_29cafb5215a4_15 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_29cafb5215a4_15 (List.replicate 4 .no) = .clear := by decide
example : check_29cafb5215a4_15 (List.replicate 4 .unknown) = .pending := by decide
example : check_29cafb5215a4_15 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《丹东市机动车停放条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187cb5ba6932b02
原文
第十八条　停车设施经营者应当遵守下列规定：
（一）在显著位置明示停车设施名称、定价方式、收费单位、收费依据、收费标准、车位数量以及监督电话；
（二）制定车辆停放、看护等安全管理制度，并且在场所显著位置明示；
（三）按照规范配置监控、照明、消防等必要设施并且保证正常使用；
（四）按照公示的收费标准收费，并且出具专用票据；
（五）配有相应的工作人员，维护停放秩序；
（六）不得超出规定区域收取停放服务费；
（七）法律、法规的其他规定。
分项义务 · 「停车设施经营者应当遵守下列规定：」
-/
def check_29cafb5215a4_18 := review .obligation 7
theorem rule_29cafb5215a4_18 (xs : List Item) :
    check_29cafb5215a4_18 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_29cafb5215a4_18 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_29cafb5215a4_18 (List.replicate 7 .yes) = .clear := by decide
example : check_29cafb5215a4_18 (List.replicate 7 .unknown) = .pending := by decide
example : check_29cafb5215a4_18 (List.replicate 6 .no) = .wrongCount := by decide

/- 《丹东市机动车停放条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187cb5ba6932b02
原文
第二十二条　机动车驾驶人在停车设施内停放车辆，应当遵守下列规定：
（一）将车辆停放在停车泊位内；
（二）按照标识方向或者道路顺行方向停放；
（三）服从管理人员的指挥；
（四）因交通管制、现场管制、突发事件处置、应急抢险等特殊情况需要即时驶离的，应当立即驶离；
（五）法律、法规关于机动车停放管理的其他规定。
装载易燃易爆、有毒有害等危险物品车辆的停放，依照有关法律、法规的规定执行。
违反本条规定的，由停车设施经营者（管理者）予以劝阻；对不听劝阻的，可以要求立即驶离停车设施或者拒绝提供停放服务，并根据情况报告公安交管、应急管理、住建等行政主管部门依法处理。
分项义务 · 「机动车驾驶人在停车设施内停放车辆，应当遵守下列规定：」
-/
def check_29cafb5215a4_22 := review .obligation 5
theorem rule_29cafb5215a4_22 (xs : List Item) :
    check_29cafb5215a4_22 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_29cafb5215a4_22 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_29cafb5215a4_22 (List.replicate 5 .yes) = .clear := by decide
example : check_29cafb5215a4_22 (List.replicate 5 .unknown) = .pending := by decide
example : check_29cafb5215a4_22 (List.replicate 4 .no) = .wrongCount := by decide

/- 《丹东市机动车停放条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187cb5ba6932b02
原文
第二十五条　有下列情形之一的，应当免收机动车停放服务费：
（一）执行公务的军（警）、消防、救护、抢险车辆；
（二）党政机关、群团组织和法律法规授权的具有公共事务管理职能的机构，办公时间对外来办事车辆提供的停放服务；
（三）肢体残疾人驾驶或者乘坐的车辆；
（四）法律、法规规定的其他情形。
鼓励对前款规定以外的短时停放实行免费或者低价收费。
实行政府定价的收费公共停车设施的收费优惠政策由市人民政府根据具体情况予以规定。
列举情形之一 · 「有下列情形之一的，应当免收机动车停放服务费：」
-/
def check_29cafb5215a4_25 := review .alternative 4
theorem rule_29cafb5215a4_25 (xs : List Item) :
    check_29cafb5215a4_25 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_29cafb5215a4_25 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_29cafb5215a4_25 (List.replicate 4 .no) = .clear := by decide
example : check_29cafb5215a4_25 (List.replicate 4 .unknown) = .pending := by decide
example : check_29cafb5215a4_25 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《丹东市气象灾害防御与气候资源保护开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f958fb8018fa5969b836d2c
原文
第二条　本市行政区域内气象灾害防御、气候资源保护和开发利用，适用本条例。
地域和事项 · 「本市行政区域内气象灾害防御、气候资源保护和开发利用，适用本条例。」
-/
def domain_a57559c58517_2 : Domain := ⟨"辽宁省", "丹东市", "气象灾害防御、气候资源保护和开发利用", false⟩
def check_a57559c58517_2 := route domain_a57559c58517_2
theorem rule_a57559c58517_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a57559c58517_2 p c fact other = .included ↔ territory domain_a57559c58517_2 p c ∧
    fact domain_a57559c58517_2.subject = .yes ∧ (domain_a57559c58517_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a57559c58517_2 p c fact other
example : check_a57559c58517_2 "辽宁省" "丹东市" (fun _ => .yes) .no = .included := by decide
example : check_a57559c58517_2 "辽宁省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a57559c58517_2 "辽宁省" "丹东市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《丹东市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c53cf27b03c6
原文
第二十九条　在河道管理范围内禁止下列行为：
（一）修建围堤、阻水渠道、阻水道路和建（构）筑物；
（二）种植高杆农作物、芦苇、杞柳、荻柴和树木（堤防防护林除外）；
（三）设置拦河渔具；
（四）弃置矿渣、石渣、煤灰、泥土、垃圾等，向河道中倾倒渣土、排放泥浆；
（五）在堤防和护堤地建房、放牧、开渠、打井、挖窖、葬坟、晒粮、存放物料、开采地下资源、进行考古发掘以及开展集市贸易活动；
（六）炸鱼、毒鱼、电鱼；
（七）损坏堤防、护岸、闸坝等各类水工程建筑物以及防汛、水文、通讯、供电、观测等设施；
（八）其他妨碍河道运行、危害防洪安全、影响河势稳定和破坏河道水环境的行为。
分项禁止 · 「在河道管理范围内禁止下列行为：」
-/
def check_094012389146_29 := review .prohibition 8
theorem rule_094012389146_29 (xs : List Item) :
    check_094012389146_29 xs = .prohibited ↔ xs.length = 8 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 8 xs
example : check_094012389146_29 (.yes :: List.replicate 7 .unknown) = .prohibited := by decide
example : check_094012389146_29 (List.replicate 8 .no) = .clear := by decide
example : check_094012389146_29 (List.replicate 8 .unknown) = .pending := by decide
example : check_094012389146_29 (List.replicate 7 .yes) = .wrongCount := by decide

/- 《丹东市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c53cf27b03c6
原文
第三十五条　市、县人民政府有关部门在河道采砂监督管理工作中依法履行下列职责：
（一）水行政主管部门具体负责河道采砂的管理和监督工作；
（二）公安机关负责查处河道采砂及其管理活动中的治安违法和犯罪行为，查处运砂车辆超载等违法行为；
（三）自然资源主管部门负责查处河道采砂涉及的违反土地管理法律法规的行为；
（四）交通运输主管部门负责查处损害航道通航条件的采砂行为以及运砂车辆违法超限等行为；
（五）渔业主管部门负责对因河道采砂作业破坏水生生物资源和环境行为的防范、修复措施的监督管理；
（六）其他有关部门按照各自职责履行河道采砂有关监督管理职责。
海事管理机构负责河道通航水域内采砂船舶的航行、停泊和作业的监督管理，依法查处未持有合格的船舶检验证书、船舶登记证书、船员证书或者必要的航行资料从事采砂、运砂作业等违法行为。
分项义务 · 「市、县人民政府有关部门在河道采砂监督管理工作中依法履行下列职责：」
-/
def check_094012389146_35 := review .obligation 6
theorem rule_094012389146_35 (xs : List Item) :
    check_094012389146_35 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_094012389146_35 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_094012389146_35 (List.replicate 6 .yes) = .clear := by decide
example : check_094012389146_35 (List.replicate 6 .unknown) = .pending := by decide
example : check_094012389146_35 (List.replicate 5 .no) = .wrongCount := by decide

/- 《丹东市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa593879971a0
原文
第十五条　保护责任人应当履行下列职责：
（一）做好日常保护工作，保持原有风貌和历史格局；
（二）定期开展日常巡查，排查安全隐患；
（三）制定保护红色资源安全预案；
（四）发现安全隐患或者发生突发事件，立即向有关主管部门报告并采取相应抢救保护措施；
（五）红色资源的保护性修缮；
（六）配合有关部门开展监督检查、宣传教育等工作；
（七）法律、法规规定的其他责任。
分项义务 · 「保护责任人应当履行下列职责：」
-/
def check_c4f8dae6f95c_15 := review .obligation 7
theorem rule_c4f8dae6f95c_15 (xs : List Item) :
    check_c4f8dae6f95c_15 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_c4f8dae6f95c_15 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_c4f8dae6f95c_15 (List.replicate 7 .yes) = .clear := by decide
example : check_c4f8dae6f95c_15 (List.replicate 7 .unknown) = .pending := by decide
example : check_c4f8dae6f95c_15 (List.replicate 6 .no) = .wrongCount := by decide

end LocalLaw.Supplement

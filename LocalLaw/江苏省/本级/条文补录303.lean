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

/- 《江苏省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc5ae95203886
原文
第二条　本省行政区域内开展红十字会工作及监督等相关活动，适用本条例。
地域和事项 · 「本省行政区域内开展红十字会工作及监督等相关活动，适用本条例。」
-/
def domain_b65dfe32da79_2 : Domain := ⟨"江苏省", "", "开展红十字会工作及监督等相关活动", false⟩
def check_b65dfe32da79_2 := route domain_b65dfe32da79_2
theorem rule_b65dfe32da79_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b65dfe32da79_2 p c fact other = .included ↔ territory domain_b65dfe32da79_2 p c ∧
    fact domain_b65dfe32da79_2.subject = .yes ∧ (domain_b65dfe32da79_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b65dfe32da79_2 p c fact other
example : check_b65dfe32da79_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_b65dfe32da79_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b65dfe32da79_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a199ac5d7f7701
原文
第二条　本条例适用于本省行政区域内地方各级人民政府、县级以上地方人民政府统计机构（以下简称政府统计机构）和有关部门组织实施的统计活动与统计监督管理。
地域和事项 · 「本条例适用于本省行政区域内地方各级人民政府、县级以上地方人民政府统计机构（以下简称政府统计机构）和有关部门组织实施的统计活动与统计监督管理。」
-/
def domain_b2af5621c42d_2 : Domain := ⟨"江苏省", "", "地方各级人民政府、县级以上地方人民政府统计机构（以下简称政府统计机构）和有关部门组织实施的统计活动与统计监督管理", false⟩
def check_b2af5621c42d_2 := route domain_b2af5621c42d_2
theorem rule_b2af5621c42d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b2af5621c42d_2 p c fact other = .included ↔ territory domain_b2af5621c42d_2 p c ∧
    fact domain_b2af5621c42d_2.subject = .yes ∧ (domain_b2af5621c42d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b2af5621c42d_2 p c fact other
example : check_b2af5621c42d_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_b2af5621c42d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b2af5621c42d_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省统计条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a199ac5d7f7701
原文
第十七条　地方各级人民政府、政府统计机构和有关部门、单位的主要负责人及其他负责人，应当支持和保障政府统计机构、统计人员独立行使法定职权，不得有下列行为：
（一）自行修改统计资料、编造虚假统计数据；
（二）要求政府统计机构、统计人员或者其他机构、人员拒报、虚报、瞒报或者伪造、篡改统计资料；
（三）明示、暗示下级单位及其人员或者统计调查对象填报虚假统计数据；
（四）对依法履行职责或者拒绝、抵制统计违法行为的单位和个人打击报复；
（五）对揭发、检举统计违法行为的单位和个人打击报复；
（六）对本地区、本部门、本单位发生的统计数据严重失实情况和严重统计违法行为失察；
（七）其他统计造假、弄虚作假行为。
县级以上地方人民政府和有关部门不得将政府统计机构作为完成地方经济社会发展目标的责任单位。
分项禁止 · 「地方各级人民政府、政府统计机构和有关部门、单位的主要负责人及其他负责人，应当支持和保障政府统计机构、统计人员独立行使法定职权，不得有下列行为：」
-/
def check_b2af5621c42d_17 := review .prohibition 7
theorem rule_b2af5621c42d_17 (xs : List Item) :
    check_b2af5621c42d_17 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_b2af5621c42d_17 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_b2af5621c42d_17 (List.replicate 7 .no) = .clear := by decide
example : check_b2af5621c42d_17 (List.replicate 7 .unknown) = .pending := by decide
example : check_b2af5621c42d_17 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《江苏省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c288b012159
原文
第二条　本省行政区域内从事绿色建筑活动，以及实施对绿色建筑活动的监督管理，适用本条例。
本条例所称绿色建筑，是指在全寿命期内，节约资源、保护环境和减少污染，为人们提供健康、适用和高效的使用空间，最大限度地实现人与自然和谐共生的高质量民用建筑。
本条例所称绿色建筑活动，是指与绿色建筑相关的规划、设计、建设、运营、改造、拆除、评价等活动。
地域和事项 · 「本省行政区域内从事绿色建筑活动，以及实施对绿色建筑活动的监督管理，适用本条例。」
-/
def domain_8714c60de370_2 : Domain := ⟨"江苏省", "", "从事绿色建筑活动，以及实施对绿色建筑活动的监督管理", false⟩
def check_8714c60de370_2 := route domain_8714c60de370_2
theorem rule_8714c60de370_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8714c60de370_2 p c fact other = .included ↔ territory domain_8714c60de370_2 p c ∧
    fact domain_8714c60de370_2.subject = .yes ∧ (domain_8714c60de370_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8714c60de370_2 p c fact other
example : check_8714c60de370_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_8714c60de370_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8714c60de370_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c288b012159
原文
第二十六条　绿色建筑的运营应当符合下列要求：
（一）节能、节水、绿化等管理制度完备；
（二）节能、节水等设施设备运行正常；
（三）供暖、通风、空调、照明等设备的自动监控系统运行正常，记录完整；
（四）运行过程中产生的废气、污水等污染物达标排放；
（五）分类收集生活废弃物，规范设置垃圾容器。
分项义务 · 「绿色建筑的运营应当符合下列要求：」
-/
def check_8714c60de370_26 := review .obligation 5
theorem rule_8714c60de370_26 (xs : List Item) :
    check_8714c60de370_26 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_8714c60de370_26 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_8714c60de370_26 (List.replicate 5 .yes) = .clear := by decide
example : check_8714c60de370_26 (List.replicate 5 .unknown) = .pending := by decide
example : check_8714c60de370_26 (List.replicate 4 .no) = .wrongCount := by decide

/- 《江苏省耕地质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc99dd0ceb
原文
第二条　在本省行政区域内从事耕地质量建设、保护及其相关活动，适用本条例。
本条例所称耕地质量，是指由耕地地力、田间基础设施、耕地环境等构成的满足农作物安全和持续产出的能力。
地域和事项 · 「在本省行政区域内从事耕地质量建设、保护及其相关活动，适用本条例。」
-/
def domain_997d26a5c758_2 : Domain := ⟨"江苏省", "", "从事耕地质量建设、保护及其相关活动", false⟩
def check_997d26a5c758_2 := route domain_997d26a5c758_2
theorem rule_997d26a5c758_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_997d26a5c758_2 p c fact other = .included ↔ territory domain_997d26a5c758_2 p c ∧
    fact domain_997d26a5c758_2.subject = .yes ∧ (domain_997d26a5c758_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_997d26a5c758_2 p c fact other
example : check_997d26a5c758_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_997d26a5c758_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_997d26a5c758_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省职业病防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc41bd557678f
原文
第二条　本条例适用于本省行政区域内的职业病防治活动。
本条例所称职业病，是指企业、事业单位和个体经济组织等用人单位的劳动者在职业活动中，因接触粉尘、放射性物质和其他有毒、有害因素而引起的疾病。
地域和事项 · 「本条例适用于本省行政区域内的职业病防治活动。」
-/
def domain_c8722aaca1a0_2 : Domain := ⟨"江苏省", "", "的职业病防治活动", false⟩
def check_c8722aaca1a0_2 := route domain_c8722aaca1a0_2
theorem rule_c8722aaca1a0_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c8722aaca1a0_2 p c fact other = .included ↔ territory domain_c8722aaca1a0_2 p c ∧
    fact domain_c8722aaca1a0_2.subject = .yes ∧ (domain_c8722aaca1a0_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c8722aaca1a0_2 p c fact other
example : check_c8722aaca1a0_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_c8722aaca1a0_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c8722aaca1a0_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0b0ce1063
原文
第二条　本条例适用于本省行政区域内的艾滋病防治工作。
地域和事项 · 「本条例适用于本省行政区域内的艾滋病防治工作。」
-/
def domain_bad29c58b597_2 : Domain := ⟨"江苏省", "", "的艾滋病防治工作", false⟩
def check_bad29c58b597_2 := route domain_bad29c58b597_2
theorem rule_bad29c58b597_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bad29c58b597_2 p c fact other = .included ↔ territory domain_bad29c58b597_2 p c ∧
    fact domain_bad29c58b597_2.subject = .yes ∧ (domain_bad29c58b597_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bad29c58b597_2 p c fact other
example : check_bad29c58b597_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_bad29c58b597_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bad29c58b597_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c2981ec6299
原文
第二条　本条例适用于本省行政区域内的节约用水及其监督管理活动。
地域和事项 · 「本条例适用于本省行政区域内的节约用水及其监督管理活动。」
-/
def domain_9398348b5efe_2 : Domain := ⟨"江苏省", "", "的节约用水及其监督管理活动", false⟩
def check_9398348b5efe_2 := route domain_9398348b5efe_2
theorem rule_9398348b5efe_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9398348b5efe_2 p c fact other = .included ↔ territory domain_9398348b5efe_2 p c ∧
    fact domain_9398348b5efe_2.subject = .yes ∧ (domain_9398348b5efe_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9398348b5efe_2 p c fact other
example : check_9398348b5efe_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_9398348b5efe_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9398348b5efe_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccaeaee704d2c
原文
第二条　在本省行政区域内从事能源开发、加工、转换、利用、管理及其相关活动，适用本条例。
地域和事项 · 「在本省行政区域内从事能源开发、加工、转换、利用、管理及其相关活动，适用本条例。」
-/
def domain_aab5993d91c1_2 : Domain := ⟨"江苏省", "", "从事能源开发、加工、转换、利用、管理及其相关活动", false⟩
def check_aab5993d91c1_2 := route domain_aab5993d91c1_2
theorem rule_aab5993d91c1_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_aab5993d91c1_2 p c fact other = .included ↔ territory domain_aab5993d91c1_2 p c ∧
    fact domain_aab5993d91c1_2.subject = .yes ∧ (domain_aab5993d91c1_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_aab5993d91c1_2 p c fact other
example : check_aab5993d91c1_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_aab5993d91c1_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_aab5993d91c1_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省行业协会条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c7d36d3b73
原文
第二条　在本省行政区域内行业协会的设立、变更、终止、开展活动及其监督管理，适用本条例。
地域和事项 · 「在本省行政区域内行业协会的设立、变更、终止、开展活动及其监督管理，适用本条例。」
-/
def domain_13a0435d95ff_2 : Domain := ⟨"江苏省", "", "行业协会的设立、变更、终止、开展活动及其监督管理", false⟩
def check_13a0435d95ff_2 := route domain_13a0435d95ff_2
theorem rule_13a0435d95ff_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_13a0435d95ff_2 p c fact other = .included ↔ territory domain_13a0435d95ff_2 p c ∧
    fact domain_13a0435d95ff_2.subject = .yes ∧ (domain_13a0435d95ff_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_13a0435d95ff_2 p c fact other
example : check_13a0435d95ff_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_13a0435d95ff_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_13a0435d95ff_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文
第十六条　委托行使行政职权应当遵守下列规定：
（一）受委托的行政机关或者组织应当具备履行相应职权的条件；
（二）行政机关应当采用书面方式委托，明确委托依据、委托事项、权限、期限、双方权利和义务、法律责任等内容；
（三）行政机关、受委托的行政机关或者组织应当向社会公布委托的具体事项、权限等内容；
（四）受委托的行政机关或者组织应当自行完成受委托的事项，不得将受委托的事项再委托给其他行政机关、组织或者个人；
（五）委托行政机关应当加强对受委托的行政机关或者组织办理受委托事项的指导、监督。
分项义务 · 「委托行使行政职权应当遵守下列规定：」
-/
def check_9058c6e11002_16 := review .obligation 5
theorem rule_9058c6e11002_16 (xs : List Item) :
    check_9058c6e11002_16 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_9058c6e11002_16 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_9058c6e11002_16 (List.replicate 5 .yes) = .clear := by decide
example : check_9058c6e11002_16 (List.replicate 5 .unknown) = .pending := by decide
example : check_9058c6e11002_16 (List.replicate 4 .no) = .wrongCount := by decide

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文
第二十八条　有下列情形之一的，行政机关可以书面请求相关行政机关协助：
（一）独立行使行政职权不能实现行政管理目的的；
（二）因人员、设备等事实原因或者技术性考量，需要相关机关出具专业意见的；
（三）执行公务所必需的文书、资料、信息为其他行政机关所掌握，自行收集难以获得的；
（四）可以请求协助的其他情形。
行政机关请求协助的事项，属于被请求行政机关应当履行的法定职责的，不视为行政协助。
请求协助的内容，主要包括调查、提供具体信息等。
列举情形之一 · 「有下列情形之一的，行政机关可以书面请求相关行政机关协助：」
-/
def check_9058c6e11002_28 := review .alternative 4
theorem rule_9058c6e11002_28 (xs : List Item) :
    check_9058c6e11002_28 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_9058c6e11002_28 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_9058c6e11002_28 (List.replicate 4 .no) = .clear := by decide
example : check_9058c6e11002_28 (List.replicate 4 .unknown) = .pending := by decide
example : check_9058c6e11002_28 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文
第三十一条　行政机关工作人员有下列情形之一的，当事人有权申请其回避：
（一）有本条例第三十条规定的情形而不回避的；
（二）有相关事实或者证据，足以认定可能影响其公正执行职务的。
当事人申请回避的，应当向行政机关提出。回避决定作出前，被申请回避的人员不得继续参与行政程序，但法律、法规、规章另有规定的以及需要采取紧急措施的除外。
列举情形之一 · 「行政机关工作人员有下列情形之一的，当事人有权申请其回避：」
-/
def check_9058c6e11002_31 := review .alternative 2
theorem rule_9058c6e11002_31 (xs : List Item) :
    check_9058c6e11002_31 xs = .matched ↔ xs.length = 2 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 2 xs
example : check_9058c6e11002_31 (.yes :: List.replicate 1 .unknown) = .matched := by decide
example : check_9058c6e11002_31 (List.replicate 2 .no) = .clear := by decide
example : check_9058c6e11002_31 (List.replicate 2 .unknown) = .pending := by decide
example : check_9058c6e11002_31 (List.replicate 1 .yes) = .wrongCount := by decide

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文
第三十四条　公民、法人或者其他组织申请启动行政程序，应当采用书面形式。
申请书应当载明下列事项：
（一）申请人的基本情况；
（二）申请事项；
（三）申请的事实、理由；
（四）申请人签名或者盖章；
（五）申请时间。
申请人书写确有困难，或者有特殊需要以及在紧急情况下，可以口头申请，行政机关工作人员应当当场记录，经申请人阅读或者向其宣读，核对内容无误后由其签名、盖章或者以其他方式确认。
分项义务 · 「申请书应当载明下列事项：」
-/
def check_9058c6e11002_34 := review .obligation 5
theorem rule_9058c6e11002_34 (xs : List Item) :
    check_9058c6e11002_34 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_9058c6e11002_34 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_9058c6e11002_34 (List.replicate 5 .yes) = .clear := by decide
example : check_9058c6e11002_34 (List.replicate 5 .unknown) = .pending := by decide
example : check_9058c6e11002_34 (List.replicate 4 .no) = .wrongCount := by decide

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文
第五十二条　有下列情形之一的，经行政机关批准，中止行政事项处理：
（一）行政决定必须以相关行政事项的司法裁判结果或者其他行政决定为依据，而相关行政事项尚未审结或者其他行政决定尚未作出的；
（二）涉及法律适用等问题，需要有权机关作出解释或者确认的；
（三）因不可抗力或者当事人下落不明致使行政事项暂时无法调查的；
（四）其他应当中止的情形。
中止原因消除后，应当及时恢复行政事项处理。
行政机关中止、恢复行政事项处理，应当告知有关当事人。
列举情形之一 · 「有下列情形之一的，经行政机关批准，中止行政事项处理：」
-/
def check_9058c6e11002_52 := review .alternative 4
theorem rule_9058c6e11002_52 (xs : List Item) :
    check_9058c6e11002_52 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_9058c6e11002_52 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_9058c6e11002_52 (List.replicate 4 .no) = .clear := by decide
example : check_9058c6e11002_52 (List.replicate 4 .unknown) = .pending := by decide
example : check_9058c6e11002_52 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文
第六十一条　有下列情形之一的，行政行为无效：
（一）不具有法定行政主体资格的；
（二）没有法定依据的；
（三）内容违背公序良俗的；
（四）内容客观上不可能实施的；
（五）违反法定程序构成重大且明显违法的；
（六）法律、法规规定的其他无效情形。
无效的行政行为，自始不发生法律效力。
列举情形之一 · 「有下列情形之一的，行政行为无效：」
-/
def check_9058c6e11002_61 := review .alternative 6
theorem rule_9058c6e11002_61 (xs : List Item) :
    check_9058c6e11002_61 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_9058c6e11002_61 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_9058c6e11002_61 (List.replicate 6 .no) = .clear := by decide
example : check_9058c6e11002_61 (List.replicate 6 .unknown) = .pending := by decide
example : check_9058c6e11002_61 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文
第六十二条　有下列情形之一的，行政行为应当撤销或者部分撤销：
（一）主要事实不清、证据不足的；
（二）适用依据错误的；
（三）违反法定程序的；
（四）超越法定职权的；
（五）滥用职权的；
（六）明显不当的；
（七）行政行为作出后，当事人丧失法定条件的；
（八）有本条例第九十三条、第一百二十九条第一款规定情形的；
（九）法律、法规规定应当撤销或者部分撤销的其他情形。
行政行为被撤销或者部分撤销后，其撤销效力追溯至行政行为作出之日，法律、法规另有规定的除外。
列举情形之一 · 「有下列情形之一的，行政行为应当撤销或者部分撤销：」
-/
def check_9058c6e11002_62 := review .alternative 9
theorem rule_9058c6e11002_62 (xs : List Item) :
    check_9058c6e11002_62 xs = .matched ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 9 xs
example : check_9058c6e11002_62 (.yes :: List.replicate 8 .unknown) = .matched := by decide
example : check_9058c6e11002_62 (List.replicate 9 .no) = .clear := by decide
example : check_9058c6e11002_62 (List.replicate 9 .unknown) = .pending := by decide
example : check_9058c6e11002_62 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文
第六十四条　有下列情形之一的，行政决定应当予以补正或者更正：
（一）未说明理由，当事人、利害关系人对事后补充说明理由没有异议的；
（二）未载明决定作出日期的；
（三）程序上存在瑕疵或者遗漏，未侵犯公民、法人或者其他组织合法权益的；
（四）文字表述错误或者计算错误的。
补正或者更正应当以书面决定的方式作出。
列举情形之一 · 「有下列情形之一的，行政决定应当予以补正或者更正：」
-/
def check_9058c6e11002_64 := review .alternative 4
theorem rule_9058c6e11002_64 (xs : List Item) :
    check_9058c6e11002_64 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_9058c6e11002_64 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_9058c6e11002_64 (List.replicate 4 .no) = .clear := by decide
example : check_9058c6e11002_64 (List.replicate 4 .unknown) = .pending := by decide
example : check_9058c6e11002_64 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文
第六十五条　有下列情形之一的，应当确认行政行为违法：
（一）有本条例第六十二条第一款规定情形之一，但不予撤销或者不具有可撤销内容的；
（二）行政机关不履行或者拖延履行法定职责，责令履行没有意义的；
（三）应当确认违法的其他情形。
行政行为被确认违法后，行政机关应当采取补救措施；因违法行为造成当事人损失的，行政机关应当依法予以赔偿。
列举情形之一 · 「有下列情形之一的，应当确认行政行为违法：」
-/
def check_9058c6e11002_65 := review .alternative 3
theorem rule_9058c6e11002_65 (xs : List Item) :
    check_9058c6e11002_65 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_9058c6e11002_65 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_9058c6e11002_65 (List.replicate 3 .no) = .clear := by decide
example : check_9058c6e11002_65 (List.replicate 3 .unknown) = .pending := by decide
example : check_9058c6e11002_65 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文
第一百二十九条　有下列情形之一的，撤销行政奖励：
（一）弄虚作假或者隐瞒重要事实骗取行政奖励的；
（二）严重违反行政奖励规定程序的；
（三）受到行政奖励的公民、法人或者其他组织有严重违纪违法行为、影响恶劣的；
（四）法律、法规、规章规定应当予以撤销行政奖励的其他情形。
撤销行政奖励，应当予以公布。涉及国家秘密不宜公开的，可以不予公布。
列举情形之一 · 「有下列情形之一的，撤销行政奖励：」
-/
def check_9058c6e11002_129 := review .alternative 4
theorem rule_9058c6e11002_129 (xs : List Item) :
    check_9058c6e11002_129 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_9058c6e11002_129 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_9058c6e11002_129 (List.replicate 4 .no) = .clear := by decide
example : check_9058c6e11002_129 (List.replicate 4 .unknown) = .pending := by decide
example : check_9058c6e11002_129 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《江苏省软件产业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953b1bcbdc3413
原文
第二条　本省行政区域内促进软件产业发展的相关活动，适用本条例。
本条例所称软件产业，是指利用计算机、通信网络、智能设备等对信息传输、制作、提供和接收中的技术需求提供产品或者服务的活动，以及与这些活动有关联的活动的集合，包括软件开发、集成电路设计、信息技术服务等行业。
地域和事项 · 「本省行政区域内促进软件产业发展的相关活动，适用本条例。」
-/
def domain_07f71b14e6f5_2 : Domain := ⟨"江苏省", "", "促进软件产业发展的相关活动", false⟩
def check_07f71b14e6f5_2 := route domain_07f71b14e6f5_2
theorem rule_07f71b14e6f5_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_07f71b14e6f5_2 p c fact other = .included ↔ territory domain_07f71b14e6f5_2 p c ∧
    fact domain_07f71b14e6f5_2.subject = .yes ∧ (domain_07f71b14e6f5_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_07f71b14e6f5_2 p c fact other
example : check_07f71b14e6f5_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_07f71b14e6f5_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_07f71b14e6f5_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb6d4c13901
原文
第二条　本条例适用于本省行政区域内电离辐射和电磁辐射污染的防治及其监督管理活动。
本条例所称电离辐射，包括核设施，核技术利用，铀（钍）矿、伴生放射性矿开发利用，以及放射性废物等所产生的辐射；所称电磁辐射，包括信息传递中的电磁波发射以及工业、科研、医疗等活动中使用电磁辐射设施、设备所产生的非电离辐射。
地域和事项 · 「本条例适用于本省行政区域内电离辐射和电磁辐射污染的防治及其监督管理活动。」
-/
def domain_b2882868ba6d_2 : Domain := ⟨"江苏省", "", "电离辐射和电磁辐射污染的防治及其监督管理活动", false⟩
def check_b2882868ba6d_2 := route domain_b2882868ba6d_2
theorem rule_b2882868ba6d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b2882868ba6d_2 p c fact other = .included ↔ territory domain_b2882868ba6d_2 p c ∧
    fact domain_b2882868ba6d_2.subject = .yes ∧ (domain_b2882868ba6d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b2882868ba6d_2 p c fact other
example : check_b2882868ba6d_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_b2882868ba6d_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b2882868ba6d_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省通榆河水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b9cdd6514fb
原文
第三十五条　通榆河一级保护区内除法律、法规禁止的污染水环境的行为外，还禁止下列行为：
（一）新建直接或者间接向水体排放工业废水的项目；
（二）新设工业排污口、城镇污水集中处理设施排污口、农业排口；
（三）建设工业固体废物、危险废物集中贮存、利用、处置设施或者场所以及生活垃圾填埋场；
（四）使用剧毒、高毒农药；
（五）新建、扩建规模化畜禽养殖场、规模化养殖池塘；
（六）在河道内从事网箱、围网渔业养殖；
（七）在河道内设置经营性餐饮设施。
通榆河二级保护区内除法律、法规禁止的污染水环境的行为外，还禁止新建制浆、造纸、化工、制革、酿造、染料、印染、电镀、炼油、铅酸蓄电池和排放水污染物的黑色金属冶炼及压延加工、有色金属冶炼及压延加工、金属制品项目，禁止在河道内设置经营性餐饮设施。
在通榆河一级保护区内新建、改建、扩建排放生活污水、医疗污水的项目，应当将污水接入污水集中处理设施，不得直接向水体排放。排放污水应当达到国家、省有关标准和污水集中处理设施的接纳要求。
在通榆河一级保护区内改建、扩建第一款第一项规定的项目，在通榆河二级保护区内改建、扩建第二款规定的项目，不得增加水污染物排放量。
严格控制在通榆河一级、二级保护区设置水上加油、加气站点。
分项禁止 · 「通榆河一级保护区内除法律、法规禁止的污染水环境的行为外，还禁止下列行为：」
-/
def check_0da37261e464_35 := review .prohibition 7
theorem rule_0da37261e464_35 (xs : List Item) :
    check_0da37261e464_35 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_0da37261e464_35 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_0da37261e464_35 (List.replicate 7 .no) = .clear := by decide
example : check_0da37261e464_35 (List.replicate 7 .unknown) = .pending := by decide
example : check_0da37261e464_35 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文
第三十条　有下列情形之一的，不得驾驶机动车：
（一）机动车驾驶证超过有效期、被注销或者被公告停止使用；
（二）机动车驾驶证被吊销或者暂扣；
（三）机动车驾驶证记分达到十二分；
（四）机动车驾驶证被扣留；
（五）饮酒，服用国家管制的精神药品或者麻醉药品，患有妨碍安全驾驶机动车的疾病，或者过度疲劳影响安全驾驶；
（六）吸食、注射毒品；
（七）法律、行政法规规定不得驾驶机动车的其他情形。
机动车驾驶人不得驾驶与机动车驾驶证载明的准驾车型不相符合的机动车。
列举情形之一 · 「有下列情形之一的，不得驾驶机动车：」
-/
def check_ea992f929534_30 := review .alternative 7
theorem rule_ea992f929534_30 (xs : List Item) :
    check_ea992f929534_30 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_ea992f929534_30 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_ea992f929534_30 (List.replicate 7 .no) = .clear := by decide
example : check_ea992f929534_30 (List.replicate 7 .unknown) = .pending := by decide
example : check_ea992f929534_30 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文
第五十条　车辆借道通行或者变更车道，应当遵守下列规定：
（一）让所借道路内行驶的车辆、行人优先通行；
（二）不得妨碍其他车辆、行人正常通行；
（三）依次按照顺序行驶，不得频繁变更车道，不得一次连续变更两条以上机动车道；
（四）左右两侧车道的车辆向同一车道变更时，左侧车道的车辆让右侧车道的车辆先行；
（五）法律、法规关于车辆借道通行或者变更车道的其他规定。
邮政、快递专用电动三轮摩托车在城市道路通行时，应当借用非机动车道行驶；在城市道路以外的道路通行的，可以借用非机动车道行驶；没有划分机动车道、非机动车道、人行道的，应当靠右通行。邮政、快递专用电动三轮摩托车借用非机动车道通行的，应当减速慢行，最高时速不超过二十公里。
分项义务 · 「车辆借道通行或者变更车道，应当遵守下列规定：」
-/
def check_ea992f929534_50 := review .obligation 5
theorem rule_ea992f929534_50 (xs : List Item) :
    check_ea992f929534_50 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_ea992f929534_50 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_ea992f929534_50 (List.replicate 5 .yes) = .clear := by decide
example : check_ea992f929534_50 (List.replicate 5 .unknown) = .pending := by decide
example : check_ea992f929534_50 (List.replicate 4 .no) = .wrongCount := by decide

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文
第六十四条　医疗机构对道路交通事故中受伤人员应当及时抢救，不得因抢救费用未及时支付而拖延救治。肇事车辆参加机动车交通事故责任强制保险的，由保险公司在责任限额范围内支付抢救费用。
有下列情形之一的，由道路交通事故社会救助基金先行垫付道路交通事故受害人人身伤亡的抢救、丧葬等费用，道路交通事故社会救助基金管理机构有权向道路交通事故责任人追偿：
（一）抢救费用超过机动车交通事故责任强制保险责任限额；
（二）肇事机动车未参加机动车交通事故责任强制保险；
（三）机动车肇事后逃逸；
（四）省人民政府规定的其他情形。
因道路交通事故造成受害人或者受害人家庭生活困难的，可以向道路交通事故社会救助基金管理机构提出救助申请；符合相关条件的，道路交通事故社会救助基金管理机构应当按照规定予以救助。
道路交通事故社会救助基金的筹集、使用和管理，按照省人民政府有关规定执行。
列举情形之一 · 「有下列情形之一的，由道路交通事故社会救助基金先行垫付道路交通事故受害人人身伤亡的抢救、丧葬等费用，道路交通事故社会救助基金管理机构有权向道路交通事故责任人追偿：」
-/
def check_ea992f929534_64 := review .alternative 4
theorem rule_ea992f929534_64 (xs : List Item) :
    check_ea992f929534_64 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_ea992f929534_64 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_ea992f929534_64 (List.replicate 4 .no) = .clear := by decide
example : check_ea992f929534_64 (List.replicate 4 .unknown) = .pending := by decide
example : check_ea992f929534_64 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《江苏省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c3c853c10eec
原文
第二条　在本省行政区域内从事邮政业规划、建设、服务和监督管理等活动，适用本条例。
地域和事项 · 「在本省行政区域内从事邮政业规划、建设、服务和监督管理等活动，适用本条例。」
-/
def domain_9bfbcb0f3f29_2 : Domain := ⟨"江苏省", "", "从事邮政业规划、建设、服务和监督管理等活动", false⟩
def check_9bfbcb0f3f29_2 := route domain_9bfbcb0f3f29_2
theorem rule_9bfbcb0f3f29_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_9bfbcb0f3f29_2 p c fact other = .included ↔ territory domain_9bfbcb0f3f29_2 p c ∧
    fact domain_9bfbcb0f3f29_2.subject = .yes ∧ (domain_9bfbcb0f3f29_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_9bfbcb0f3f29_2 p c fact other
example : check_9bfbcb0f3f29_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_9bfbcb0f3f29_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_9bfbcb0f3f29_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bc55f8a164b
原文
第二十二条　禁止非法猎捕、杀害野生动物。
因科学研究、人工繁育、展览或者其他特殊情况，需要猎捕国家重点保护野生动物的，应当依法申领特许猎捕证、特许捕捉证。
有下列情形之一，确需猎捕省重点和三有保护野生动物的，应当向设区的市、县（市、区）野生动物保护主管部门申领狩猎证：
（一）承担科学研究或者野生动物资源调查任务；
（二）人工繁育单位必须从野外取得种源；
（三）承担科学试验、医药和其他生产任务必须从野外补充或者更换种源；
（四）自然保护区、自然博物馆、大专院校、动物园等为宣传、普及野生动物知识或者教学、展览的需要，必须补充、更换野生动物或者标本；
（五）因外事工作需要必须从野外取得野生动物或者标本；
（六）因其他特殊情况必须猎捕。
省野生动物保护主管部门应当根据本省野生动物的资源状况，确定猎捕种类、数量和年度猎捕限额，并向社会公布。
列举情形之一 · 「有下列情形之一，确需猎捕省重点和三有保护野生动物的，应当向设区的市、县（市、区）野生动物保护主管部门申领狩猎证：」
-/
def check_cb938474e9d3_22 := review .alternative 6
theorem rule_cb938474e9d3_22 (xs : List Item) :
    check_cb938474e9d3_22 xs = .matched ↔ xs.length = 6 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 6 xs
example : check_cb938474e9d3_22 (.yes :: List.replicate 5 .unknown) = .matched := by decide
example : check_cb938474e9d3_22 (List.replicate 6 .no) = .clear := by decide
example : check_cb938474e9d3_22 (List.replicate 6 .unknown) = .pending := by decide
example : check_cb938474e9d3_22 (List.replicate 5 .yes) = .wrongCount := by decide

/- 《江苏省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a1df89122be
原文
第二条　本省行政区域内的铁路建设、线路、运营等有关安全管理活动，适用本条例。
地域和事项 · 「本省行政区域内的铁路建设、线路、运营等有关安全管理活动，适用本条例。」
-/
def domain_3dd2126df802_2 : Domain := ⟨"江苏省", "", "的铁路建设、线路、运营等有关安全管理活动", false⟩
def check_3dd2126df802_2 := route domain_3dd2126df802_2
theorem rule_3dd2126df802_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3dd2126df802_2 p c fact other = .included ↔ territory domain_3dd2126df802_2 p c ∧
    fact domain_3dd2126df802_2.subject = .yes ∧ (domain_3dd2126df802_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3dd2126df802_2 p c fact other
example : check_3dd2126df802_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_3dd2126df802_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3dd2126df802_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省长江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb0edf338ad
原文
第二条　本条例适用于本省行政区域内长江干流水体以及沿江地区对长江干流水质有影响的江河湖泊、运河、渠道、水库等地表水体的污染防治。
地域和事项 · 「本条例适用于本省行政区域内长江干流水体以及沿江地区对长江干流水质有影响的江河湖泊、运河、渠道、水库等地表水体的污染防治。」
-/
def domain_d9f6219c5c9a_2 : Domain := ⟨"江苏省", "", "长江干流水体以及沿江地区对长江干流水质有影响的江河湖泊、运河、渠道、水库等地表水体的污染防治", false⟩
def check_d9f6219c5c9a_2 := route domain_d9f6219c5c9a_2
theorem rule_d9f6219c5c9a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d9f6219c5c9a_2 p c fact other = .included ↔ territory domain_d9f6219c5c9a_2 p c ∧
    fact domain_d9f6219c5c9a_2.subject = .yes ∧ (domain_d9f6219c5c9a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d9f6219c5c9a_2 p c fact other
example : check_d9f6219c5c9a_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_d9f6219c5c9a_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d9f6219c5c9a_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892517e48f1
原文
第二条　在本省行政区域内从事防震减灾活动，适用本条例。
地域和事项 · 「在本省行政区域内从事防震减灾活动，适用本条例。」
-/
def domain_63d1cbdae674_2 : Domain := ⟨"江苏省", "", "从事防震减灾活动", false⟩
def check_63d1cbdae674_2 := route domain_63d1cbdae674_2
theorem rule_63d1cbdae674_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_63d1cbdae674_2 p c fact other = .included ↔ territory domain_63d1cbdae674_2 p c ∧
    fact domain_63d1cbdae674_2.subject = .yes ∧ (domain_63d1cbdae674_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_63d1cbdae674_2 p c fact other
example : check_63d1cbdae674_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_63d1cbdae674_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_63d1cbdae674_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804af30c916634
原文
第二条　本省行政区域内的院前医疗急救服务及其保障和监督管理，适用本条例。
本条例所称院前医疗急救，是指急救站（点）按照急救中心的统一指挥调度，将患者送达医疗机构救治前，在医疗机构外开展的以现场抢救、转运途中紧急救治以及医疗监护为主的医疗活动。
地域和事项 · 「本省行政区域内的院前医疗急救服务及其保障和监督管理，适用本条例。」
-/
def domain_5104edbc44a2_2 : Domain := ⟨"江苏省", "", "的院前医疗急救服务及其保障和监督管理", false⟩
def check_5104edbc44a2_2 := route domain_5104edbc44a2_2
theorem rule_5104edbc44a2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5104edbc44a2_2 p c fact other = .included ↔ territory domain_5104edbc44a2_2 p c ∧
    fact domain_5104edbc44a2_2.subject = .yes ∧ (domain_5104edbc44a2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5104edbc44a2_2 p c fact other
example : check_5104edbc44a2_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_5104edbc44a2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5104edbc44a2_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
原文
第二条　本省行政区域内的企业、事业单位、社会组织（以下统称用人单位）和与之形成劳动关系的职工（以下统称职工方）开展集体协商及其监督保障和争议处理，适用本条例。
地域和事项 · 「本省行政区域内的企业、事业单位、社会组织（以下统称用人单位）和与之形成劳动关系的职工（以下统称职工方）开展集体协商及其监督保障和争议处理，适用本条例。」
-/
def domain_7456336c1af2_2 : Domain := ⟨"江苏省", "", "的企业、事业单位、社会组织（以下统称用人单位）和与之形成劳动关系的职工（以下统称职工方）开展集体协商及其监督保障和争议处理", false⟩
def check_7456336c1af2_2 := route domain_7456336c1af2_2
theorem rule_7456336c1af2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_7456336c1af2_2 p c fact other = .included ↔ territory domain_7456336c1af2_2 p c ∧
    fact domain_7456336c1af2_2.subject = .yes ∧ (domain_7456336c1af2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_7456336c1af2_2 p c fact other
example : check_7456336c1af2_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_7456336c1af2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_7456336c1af2_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
原文
第二十九条　集体协商代表应当履行下列职责：
（一）参加集体协商；
（二）收集、整理并如实提供与集体协商有关的情况和资料；
（三）听取、收集并如实反映本方意见，维护本方合法权益，接受询问，及时通报协商情况；
（四）参加集体协商争议的处理；
（五）监督集体合同以及其他双方协商一致事项的履行；
（六）法律、法规、规章规定的其他职责。
职工方协商代表不胜任、不履行职责的，应当按照其产生程序予以撤换。
分项义务 · 「集体协商代表应当履行下列职责：」
-/
def check_7456336c1af2_29 := review .obligation 6
theorem rule_7456336c1af2_29 (xs : List Item) :
    check_7456336c1af2_29 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_7456336c1af2_29 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_7456336c1af2_29 (List.replicate 6 .yes) = .clear := by decide
example : check_7456336c1af2_29 (List.replicate 6 .unknown) = .pending := by decide
example : check_7456336c1af2_29 (List.replicate 5 .no) = .wrongCount := by decide

/- 《江苏省集体协商条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653e0c67f43bf
原文
第三十二条　用人单位与职工方应当每年就职工年度工资水平、年度工资调整办法和年度工资总收入进行协商，签订工资专项集体合同，或者签订集体合同附件。有下列情形之一，用人单位或者职工方可以在协商中提出增长工资的要求：
（一）本单位利润增长的；
（二）本单位劳动生产率提高的；
（三）当地人民政府发布的工资指导线提高的；
（四）本地区本年度城镇居民消费价格指数明显增长的。
用人单位年度增长工资的，提供正常劳动的职工应当得到相应增长。
用人单位生产经营困难的，用人单位或者职工方可以在协商中提出减少工资的要求。
列举情形之一 · 「有下列情形之一，用人单位或者职工方可以在协商中提出增长工资的要求：」
-/
def check_7456336c1af2_32 := review .alternative 4
theorem rule_7456336c1af2_32 (xs : List Item) :
    check_7456336c1af2_32 xs = .matched ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 4 xs
example : check_7456336c1af2_32 (.yes :: List.replicate 3 .unknown) = .matched := by decide
example : check_7456336c1af2_32 (List.replicate 4 .no) = .clear := by decide
example : check_7456336c1af2_32 (List.replicate 4 .unknown) = .pending := by decide
example : check_7456336c1af2_32 (List.replicate 3 .yes) = .wrongCount := by decide

/- 《江苏省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836de547662
原文
第二条　本省行政区域内非物质文化遗产的保护和管理，适用本条例。
地域和事项 · 「本省行政区域内非物质文化遗产的保护和管理，适用本条例。」
-/
def domain_3790a84de09f_2 : Domain := ⟨"江苏省", "", "非物质文化遗产的保护和管理", false⟩
def check_3790a84de09f_2 := route domain_3790a84de09f_2
theorem rule_3790a84de09f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3790a84de09f_2 p c fact other = .included ↔ territory domain_3790a84de09f_2 p c ∧
    fact domain_3790a84de09f_2.subject = .yes ∧ (domain_3790a84de09f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3790a84de09f_2 p c fact other
example : check_3790a84de09f_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_3790a84de09f_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3790a84de09f_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836de547662
原文
第十七条　向文化主管部门申请或者推荐列入非物质文化遗产代表性项目名录应当提交下列材料：
（一）项目介绍，包括项目的名称、历史、现状、价值和传播范围；
（二）传承情况介绍，包括传承谱系、传承方式、传承人的知识或者技艺水平、传承活动的社会影响等；
（三）保护计划，包括应当达到的目标和应当采取的措施、步骤等；
（四）有助于说明项目的视听资料等材料。
分项义务 · 「向文化主管部门申请或者推荐列入非物质文化遗产代表性项目名录应当提交下列材料：」
-/
def check_3790a84de09f_17 := review .obligation 4
theorem rule_3790a84de09f_17 (xs : List Item) :
    check_3790a84de09f_17 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_3790a84de09f_17 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_3790a84de09f_17 (List.replicate 4 .yes) = .clear := by decide
example : check_3790a84de09f_17 (List.replicate 4 .unknown) = .pending := by decide
example : check_3790a84de09f_17 (List.replicate 3 .no) = .wrongCount := by decide

/- 《江苏省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836de547662
原文
第二十七条　非物质文化遗产代表性项目的代表性传承人应当符合下列条件：
（一）熟练掌握其传承的非物质文化遗产；
（二）在特定领域内具有代表性，并在一定区域内具有较大影响；
（三）积极开展传承、传播活动，培养后继人才。
不直接从事非物质文化遗产项目传承工作和活动的人员不得被认定为代表性传承人。
分项义务 · 「非物质文化遗产代表性项目的代表性传承人应当符合下列条件：」
-/
def check_3790a84de09f_27 := review .obligation 3
theorem rule_3790a84de09f_27 (xs : List Item) :
    check_3790a84de09f_27 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_3790a84de09f_27 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_3790a84de09f_27 (List.replicate 3 .yes) = .clear := by decide
example : check_3790a84de09f_27 (List.replicate 3 .unknown) = .pending := by decide
example : check_3790a84de09f_27 (List.replicate 2 .no) = .wrongCount := by decide

/- 《江苏省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c278e7f49e3
原文
第十一条　执收单位应当履行下列职责：
（一）公示执收的非税收入执收依据，包括项目、对象、标准、范围、期限、方式；
（二）严格按照规定的非税收入项目、征收范围和征收标准进行征收，及时足额上缴非税收入，并对欠缴、少缴收入实施催缴；
（三）记录、汇总、核对并按规定向同级财政部门报送非税收入收缴情况；
（四）执行非税收入管理的其他有关规定。
执收单位不得违法扩大执收范围、提高执收标准以及违法使用票据执收非税收入，不得违反规定提前征收或者减征、免征、缓征非税收入，不得截留、坐支、挪用、私分非税收入。
分项义务 · 「执收单位应当履行下列职责：」
-/
def check_77baf3d05e85_11 := review .obligation 4
theorem rule_77baf3d05e85_11 (xs : List Item) :
    check_77baf3d05e85_11 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_77baf3d05e85_11 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_77baf3d05e85_11 (List.replicate 4 .yes) = .clear := by decide
example : check_77baf3d05e85_11 (List.replicate 4 .unknown) = .pending := by decide
example : check_77baf3d05e85_11 (List.replicate 3 .no) = .wrongCount := by decide

/- 《江苏省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c278e7f49e3
原文
第二十五条　执收非税收入有下列情形之一的，应当办理退付：
（一）违法执收的；
（二）确认为误缴、误征、多征需要退付的；
（三）待结算收入符合有关规定需要退付的；
（四）因执收依据调整需要退付的；
（五）经财政部门核准的其他退付事项。
退付非税收入，应当经执收单位确认，报同级财政部门审核。
列举情形之一 · 「执收非税收入有下列情形之一的，应当办理退付：」
-/
def check_77baf3d05e85_25 := review .alternative 5
theorem rule_77baf3d05e85_25 (xs : List Item) :
    check_77baf3d05e85_25 xs = .matched ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 5 xs
example : check_77baf3d05e85_25 (.yes :: List.replicate 4 .unknown) = .matched := by decide
example : check_77baf3d05e85_25 (List.replicate 5 .no) = .clear := by decide
example : check_77baf3d05e85_25 (List.replicate 5 .unknown) = .pending := by decide
example : check_77baf3d05e85_25 (List.replicate 4 .yes) = .wrongCount := by decide

/- 《江苏省预防化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3baea9809ad
原文
第二条　本省行政区域内的预防化解矛盾纠纷工作和有关活动，适用本条例。
地域和事项 · 「本省行政区域内的预防化解矛盾纠纷工作和有关活动，适用本条例。」
-/
def domain_bfddedf5b047_2 : Domain := ⟨"江苏省", "", "的预防化解矛盾纠纷工作和有关活动", false⟩
def check_bfddedf5b047_2 := route domain_bfddedf5b047_2
theorem rule_bfddedf5b047_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bfddedf5b047_2 p c fact other = .included ↔ territory domain_bfddedf5b047_2 p c ∧
    fact domain_bfddedf5b047_2.subject = .yes ∧ (domain_bfddedf5b047_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bfddedf5b047_2 p c fact other
example : check_bfddedf5b047_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_bfddedf5b047_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bfddedf5b047_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省预防化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3baea9809ad
原文
第四条　预防化解矛盾纠纷工作应当遵循下列原则：
（一）遵守法律、法规，执行国家政策；
（二）尊重公序良俗；
（三）尊重当事人意愿；
（四）公平公正，便民高效；
（五）预防在先，注重实质性化解；
（六）鼓励优先以非诉讼方式及时就地化解。
分项义务 · 「预防化解矛盾纠纷工作应当遵循下列原则：」
-/
def check_bfddedf5b047_4 := review .obligation 6
theorem rule_bfddedf5b047_4 (xs : List Item) :
    check_bfddedf5b047_4 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_bfddedf5b047_4 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_bfddedf5b047_4 (List.replicate 6 .yes) = .clear := by decide
example : check_bfddedf5b047_4 (List.replicate 6 .unknown) = .pending := by decide
example : check_bfddedf5b047_4 (List.replicate 5 .no) = .wrongCount := by decide

/- 《江苏省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d55d8b23c1d
原文
第二条　本省行政区域内未成年人犯罪的预防，适用本条例。
地域和事项 · 「本省行政区域内未成年人犯罪的预防，适用本条例。」
-/
def domain_e484e80ff537_2 : Domain := ⟨"江苏省", "", "未成年人犯罪的预防", false⟩
def check_e484e80ff537_2 := route domain_e484e80ff537_2
theorem rule_e484e80ff537_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e484e80ff537_2 p c fact other = .included ↔ territory domain_e484e80ff537_2 p c ∧
    fact domain_e484e80ff537_2.subject = .yes ∧ (domain_e484e80ff537_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e484e80ff537_2 p c fact other
example : check_e484e80ff537_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_e484e80ff537_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e484e80ff537_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d55d8b23c1d
原文
第五条　地方各级人民政府应当履行下列职责：
（一）制定预防未成年人犯罪工作规划和年度实施计划；
（二）组织开展预防未成年人犯罪工作；
（三）为预防未成年人犯罪工作提供政策支持；
（四）为预防未成年人犯罪工作提供财政保障，将相关经费纳入本级财政预算；
（五）对预防未成年人犯罪工作进行督查考核；
（六）其他预防未成年人犯罪工作职责。
公安、教育、民政、司法行政、人力资源社会保障、文化和旅游、卫生健康、市场监督管理、网信、新闻出版、电影、广播电视、通信管理等有关部门，人民检察院、人民法院，按照各自职责做好预防未成年人犯罪工作。
居（村）民委员会在乡镇人民政府（街道办事处）指导下，做好预防未成年人犯罪有关工作。
分项义务 · 「地方各级人民政府应当履行下列职责：」
-/
def check_e484e80ff537_5 := review .obligation 6
theorem rule_e484e80ff537_5 (xs : List Item) :
    check_e484e80ff537_5 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_e484e80ff537_5 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_e484e80ff537_5 (List.replicate 6 .yes) = .clear := by decide
example : check_e484e80ff537_5 (List.replicate 6 .unknown) = .pending := by decide
example : check_e484e80ff537_5 (List.replicate 5 .no) = .wrongCount := by decide

/- 《江苏省风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3caee6c0aa6
原文
第三条　本省行政区域内风景名胜区的设立、规划、保护、利用和管理，适用本条例。
地域和事项 · 「本省行政区域内风景名胜区的设立、规划、保护、利用和管理，适用本条例。」
-/
def domain_2f536304f663_3 : Domain := ⟨"江苏省", "", "风景名胜区的设立、规划、保护、利用和管理", false⟩
def check_2f536304f663_3 := route domain_2f536304f663_3
theorem rule_2f536304f663_3 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2f536304f663_3 p c fact other = .included ↔ territory domain_2f536304f663_3 p c ∧
    fact domain_2f536304f663_3.subject = .yes ∧ (domain_2f536304f663_3.hasReferral = false ∨ other = .no) :=
  included_iff domain_2f536304f663_3 p c fact other
example : check_2f536304f663_3 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_2f536304f663_3 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2f536304f663_3 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文
第二十三条　小食杂店从事食品经营活动，应当遵守下列规定：
（一）具有与经营的食品品种、数量相适应的设备设施以及防尘、防蝇、防鼠、防虫等卫生防护设施，经营场所保持环境卫生整洁；
（二）生食与熟食经营区域分开，生鲜畜禽、水产品与其他食品经营区域分开；
（三）使用无毒、无害、清洁的食品包装材料、容器和售货工具；
（四）从事接触直接入口食品工作的从业人员每年进行健康检查，取得健康证明后方可上岗工作；
（五）不得从事食品现场制售活动，简单复热成品除外；
（六）法律、法规的其他规定。
小食杂店实行备案管理，具体管理办法由省食品安全监督管理部门制定。
分项义务 · 「小食杂店从事食品经营活动，应当遵守下列规定：」
-/
def check_62d68ff1a1b0_23 := review .obligation 6
theorem rule_62d68ff1a1b0_23 (xs : List Item) :
    check_62d68ff1a1b0_23 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_62d68ff1a1b0_23 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_62d68ff1a1b0_23 (List.replicate 6 .yes) = .clear := by decide
example : check_62d68ff1a1b0_23 (List.replicate 6 .unknown) = .pending := by decide
example : check_62d68ff1a1b0_23 (List.replicate 5 .no) = .wrongCount := by decide

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文
第四十七条　配送直接入口食品应当遵守下列规定：
（一）使用符合食品安全标准的餐具、饮具和包装材料；
（二）配送食品的容器安全、无害，并定期清洁、消毒；
（三）容器和包装严密，避免食品受到污染；
（四）符合保证食品安全所需的温度、食用时限等特殊要求；
（五）法律、法规的其他规定。
对配送的直接入口食品，入网食品经营者应当使用封签或者具备封签功能的食品包装物予以封口；未封口或者封签损坏的，配送人员有权拒绝配送，消费者有权拒绝接收。
分项义务 · 「配送直接入口食品应当遵守下列规定：」
-/
def check_62d68ff1a1b0_47 := review .obligation 5
theorem rule_62d68ff1a1b0_47 (xs : List Item) :
    check_62d68ff1a1b0_47 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_62d68ff1a1b0_47 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_62d68ff1a1b0_47 (List.replicate 5 .yes) = .clear := by decide
example : check_62d68ff1a1b0_47 (List.replicate 5 .unknown) = .pending := by decide
example : check_62d68ff1a1b0_47 (List.replicate 4 .no) = .wrongCount := by decide

/- 《江苏省食品小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7dcc354893
原文
第十条　食品小作坊实行登记管理。食品小作坊从事食品生产加工活动，应当依法取得营业执照，并向所在地县级市场监督管理部门申请食品小作坊登记证。申领登记证应当符合下列要求：
（一）具有与生产加工的食品品种、规模相适应的固定场所和设备、设施；
（二）具有合理的设备布局和工艺流程；
（三）具有食品安全管理人员和保证食品安全的管理制度。
登记证具体申领办法由设区的市、县（市）人民政府确定。
分项义务 · 「申领登记证应当符合下列要求：」
-/
def check_2a254412145f_10 := review .obligation 3
theorem rule_2a254412145f_10 (xs : List Item) :
    check_2a254412145f_10 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_2a254412145f_10 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_2a254412145f_10 (List.replicate 3 .yes) = .clear := by decide
example : check_2a254412145f_10 (List.replicate 3 .unknown) = .pending := by decide
example : check_2a254412145f_10 (List.replicate 2 .no) = .wrongCount := by decide

/- 《江苏省食品小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7dcc354893
原文
第十五条　食品小作坊应当遵守下列规定：
（一）从事接触直接入口食品工作的从业人员每年进行健康检查，持有有效健康证明；
（二）待加工食品与直接入口食品、原料与成品分开存放，防止交叉污染，避免食品接触有毒物、不洁物；
（三）贮存、运输和装卸食品的容器、工具和设备安全、无害，保持清洁，不得将食品与有毒、有害物品一同贮存、运输；
（四）生产加工场所不得存放有毒、有害物品及个人生活物品；
（五）及时清理超过保质期或者变质的食品及其原料、食品添加剂；
（六）用水符合国家规定的生活饮用水卫生标准；
（七）使用的洗涤剂、消毒剂等清洗消毒产品对人体安全、无害；
（八）遵守城市市容和环境卫生管理的相关规定；
（九）国家和省的其他规定。
分项义务 · 「食品小作坊应当遵守下列规定：」
-/
def check_2a254412145f_15 := review .obligation 9
theorem rule_2a254412145f_15 (xs : List Item) :
    check_2a254412145f_15 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_2a254412145f_15 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_2a254412145f_15 (List.replicate 9 .yes) = .clear := by decide
example : check_2a254412145f_15 (List.replicate 9 .unknown) = .pending := by decide
example : check_2a254412145f_15 (List.replicate 8 .no) = .wrongCount := by decide

/- 《江苏省食品小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7dcc354893
原文
第二十七条　食品摊贩应当遵守下列规定：
（一）从事接触直接入口食品工作的从业人员每年进行健康检查，持有有效健康证明；
（二）具备相应的制售食品的设备、设施以及防尘、防蝇、防鼠、防虫等卫生防护设施；
（三）使用的食品包装容器、工具和接触食品的售货设施无毒、无害，符合卫生要求；
（四）使用的洗涤剂、消毒剂等清洗消毒产品对人体安全、无害；
（五）用水符合国家规定的生活饮用水卫生标准；
（六）遵守城市市容和环境卫生管理的相关规定，及时清理场地，保持环境整洁、卫生。
分项义务 · 「食品摊贩应当遵守下列规定：」
-/
def check_2a254412145f_27 := review .obligation 6
theorem rule_2a254412145f_27 (xs : List Item) :
    check_2a254412145f_27 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_2a254412145f_27 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_2a254412145f_27 (List.replicate 6 .yes) = .clear := by decide
example : check_2a254412145f_27 (List.replicate 6 .unknown) = .pending := by decide
example : check_2a254412145f_27 (List.replicate 5 .no) = .wrongCount := by decide

/- 《江苏省高速公路灭火与应急救援条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a24f8ed671438
原文
第二条　本省行政区域内高速公路和高速公路服务区、收费站区以及高速公路用地范围内的灭火与应急救援工作，适用本条例。
地域和事项 · 「本省行政区域内高速公路和高速公路服务区、收费站区以及高速公路用地范围内的灭火与应急救援工作，适用本条例。」
-/
def domain_aef4f1b806b2_2 : Domain := ⟨"江苏省", "", "高速公路和高速公路服务区、收费站区以及高速公路用地范围内的灭火与应急救援工作", false⟩
def check_aef4f1b806b2_2 := route domain_aef4f1b806b2_2
theorem rule_aef4f1b806b2_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_aef4f1b806b2_2 p c fact other = .included ↔ territory domain_aef4f1b806b2_2 p c ∧
    fact domain_aef4f1b806b2_2.subject = .yes ∧ (domain_aef4f1b806b2_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_aef4f1b806b2_2 p c fact other
example : check_aef4f1b806b2_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_aef4f1b806b2_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_aef4f1b806b2_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement

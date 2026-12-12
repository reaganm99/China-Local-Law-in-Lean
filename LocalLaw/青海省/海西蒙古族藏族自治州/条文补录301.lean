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

/- 《海西蒙古族藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b38cd61fcf
原文
第三条　自治州人民代表大会及其常务委员会立法应当遵循下列原则：
（一）坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，推进全州法治建设；
（二）符合宪法的规定、原则和精神，依照法定的权限和程序，从国家整体利益出发，维护社会主义法制的统一、尊严、权威；
（三）坚持和发展全过程人民民主，尊重和保障人权，保障和促进社会公平正义，体现人民的意志，发扬社会主义民主，坚持立法公开，保障人民通过多种途径参与立法活动；
（四）从本州实际出发，突出地方特点和民族特色，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任；
（五）倡导和弘扬社会主义核心价值观，坚持法治和德治相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设；
（六）贯彻新发展理念，适应改革需要，坚持在法治下推进改革和在改革中完善法治相统一，引导、推动、规范、保障相关改革，发挥法治在国家治理体系和治理能力现代化中的重要作用。
分项义务 · 「自治州人民代表大会及其常务委员会立法应当遵循下列原则：」
-/
def check_8d757626c2e2_3 := review .obligation 6
theorem rule_8d757626c2e2_3 (xs : List Item) :
    check_8d757626c2e2_3 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_8d757626c2e2_3 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_8d757626c2e2_3 (List.replicate 6 .yes) = .clear := by decide
example : check_8d757626c2e2_3 (List.replicate 6 .unknown) = .pending := by decide
example : check_8d757626c2e2_3 (List.replicate 5 .no) = .wrongCount := by decide

/- 《海西蒙古族藏族自治州消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbed01c951555
原文
第二条　本州行政区域内的消防工作以及相关应急救援工作，适用本条例。
地域和事项 · 「本州行政区域内的消防工作以及相关应急救援工作，适用本条例。」
-/
def domain_edf68f6de4a6_2 : Domain := ⟨"青海省", "海西蒙古族藏族自治州", "的消防工作以及相关应急救援工作", false⟩
def check_edf68f6de4a6_2 := route domain_edf68f6de4a6_2
theorem rule_edf68f6de4a6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_edf68f6de4a6_2 p c fact other = .included ↔ territory domain_edf68f6de4a6_2 p c ∧
    fact domain_edf68f6de4a6_2.subject = .yes ∧ (domain_edf68f6de4a6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_edf68f6de4a6_2 p c fact other
example : check_edf68f6de4a6_2 "青海省" "海西蒙古族藏族自治州" (fun _ => .yes) .no = .included := by decide
example : check_edf68f6de4a6_2 "青海省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_edf68f6de4a6_2 "青海省" "海西蒙古族藏族自治州" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《海西蒙古族藏族自治州消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbed01c951555
原文
第四条　消防救援机构依法履行下列职责：
（一）负责所属国家综合性消防救援队伍建设、管理和指挥调度；
（二）负责政府专职消防救援队伍人员管理、力量调度、现场指挥和执勤训练，对单位专职消防队和志愿消防队进行业务指导；
（三）组织开展城乡综合性消防救援，按照有关法律规定参与森林、草原火灾扑救和抢险救援、特种灾害事故救援；
（四）承担消防监督管理职责，组织开展火灾预防、消防监督执法、消防宣传教育以及火灾事故调查处理相关工作；
（五）法律法规规定的其他工作职责。
分项义务 · 「消防救援机构依法履行下列职责：」
-/
def check_edf68f6de4a6_4 := review .obligation 5
theorem rule_edf68f6de4a6_4 (xs : List Item) :
    check_edf68f6de4a6_4 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_edf68f6de4a6_4 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_edf68f6de4a6_4 (List.replicate 5 .yes) = .clear := by decide
example : check_edf68f6de4a6_4 (List.replicate 5 .unknown) = .pending := by decide
example : check_edf68f6de4a6_4 (List.replicate 4 .no) = .wrongCount := by decide

/- 《海西蒙古族藏族自治州消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbed01c951555
原文
第二十条　使用电动车的单位和个人不得有下列行为：
（一）在人员密集场所内为电动车充电；
（二）携带电动车及其电池进入电梯轿厢、办公楼或住宅楼的内部场所；
（三）在楼梯间、公共走道等疏散通道、安全出口停放、充电；
（四）采用户外飞线为电动车充电；
（五）法律法规规定的其他违反消防安全的行为。
前款所称电动车，包括电动自行车、电动摩托车、电动三轮车、低速电动四轮车等。
分项禁止 · 「使用电动车的单位和个人不得有下列行为：」
-/
def check_edf68f6de4a6_20 := review .prohibition 5
theorem rule_edf68f6de4a6_20 (xs : List Item) :
    check_edf68f6de4a6_20 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_edf68f6de4a6_20 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_edf68f6de4a6_20 (List.replicate 5 .no) = .clear := by decide
example : check_edf68f6de4a6_20 (List.replicate 5 .unknown) = .pending := by decide
example : check_edf68f6de4a6_20 (List.replicate 4 .yes) = .wrongCount := by decide

end LocalLaw.Supplement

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

/- 《毕节市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8714448c5b64
原文
第二条　本条例适用于本市行政区域内优化营商环境的相关工作。
本条例所称营商环境，是指企业等市场主体在市场经济活动中所涉及的体制机制性因素和条件。
地域和事项 · 「本条例适用于本市行政区域内优化营商环境的相关工作。」
-/
def domain_ec73b1adfc24_2 : Domain := ⟨"贵州省", "毕节市", "优化营商环境的相关工作", false⟩
def check_ec73b1adfc24_2 := route domain_ec73b1adfc24_2
theorem rule_ec73b1adfc24_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ec73b1adfc24_2 p c fact other = .included ↔ territory domain_ec73b1adfc24_2 p c ∧
    fact domain_ec73b1adfc24_2.subject = .yes ∧ (domain_ec73b1adfc24_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ec73b1adfc24_2 p c fact other
example : check_ec73b1adfc24_2 "贵州省" "毕节市" (fun _ => .yes) .no = .included := by decide
example : check_ec73b1adfc24_2 "贵州省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ec73b1adfc24_2 "贵州省" "毕节市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《毕节市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818626704f01862ec170802045
原文
第二条　本市行政区域内的供热规划、建设、经营、使用及相关管理活动，适用本条例。
地域和事项 · 「本市行政区域内的供热规划、建设、经营、使用及相关管理活动，适用本条例。」
-/
def domain_16409ff17925_2 : Domain := ⟨"贵州省", "毕节市", "的供热规划、建设、经营、使用及相关管理活动", false⟩
def check_16409ff17925_2 := route domain_16409ff17925_2
theorem rule_16409ff17925_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_16409ff17925_2 p c fact other = .included ↔ territory domain_16409ff17925_2 p c ∧
    fact domain_16409ff17925_2.subject = .yes ∧ (domain_16409ff17925_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_16409ff17925_2 p c fact other
example : check_16409ff17925_2 "贵州省" "毕节市" (fun _ => .yes) .no = .included := by decide
example : check_16409ff17925_2 "贵州省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_16409ff17925_2 "贵州省" "毕节市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《毕节市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d39038bf92686
原文
第二条　本市行政区域内制定、修改和实施城乡规划，在规划区内进行建设活动及对建设活动实施的监督管理，适用本条例。
本条例所称的城乡规划包括城镇体系规划、城市规划、镇规划、乡规划和村寨规划。
地域和事项 · 「本市行政区域内制定、修改和实施城乡规划，在规划区内进行建设活动及对建设活动实施的监督管理，适用本条例。」
-/
def domain_2022ca70e534_2 : Domain := ⟨"贵州省", "毕节市", "制定、修改和实施城乡规划，在规划区内进行建设活动及对建设活动实施的监督管理", false⟩
def check_2022ca70e534_2 := route domain_2022ca70e534_2
theorem rule_2022ca70e534_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2022ca70e534_2 p c fact other = .included ↔ territory domain_2022ca70e534_2 p c ∧
    fact domain_2022ca70e534_2.subject = .yes ∧ (domain_2022ca70e534_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2022ca70e534_2 p c fact other
example : check_2022ca70e534_2 "贵州省" "毕节市" (fun _ => .yes) .no = .included := by decide
example : check_2022ca70e534_2 "贵州省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2022ca70e534_2 "贵州省" "毕节市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《毕节市城市公园和广场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a33285cea38e1
原文
第十四条　城市公园和广场主管部门或者管理单位负责城市公园和广场的日常管理维护工作，履行下列职责：
（一）建立并完善管理制度，同时依法制定游览规则；
（二）确保城市公园和广场整洁，并保障城市公园和广场内各项设施设备的完好；
（三）负责城市公园和广场的绿化养护，保持树木花草的繁茂；
（四）积极保护生物多样性，并采取有效措施防治外来物种的侵害；
（五）引导公众文明游览，劝阻公众的不文明行为；
（六）建立健全安全生产责任制，做好隐患的排查与治理，提升安全管理水平；
（七）制定突发事件应急预案，并定期开展演练，确保能妥善应对突发事件；
（八）法律、法规规定的其他职责。
分项义务 · 「城市公园和广场主管部门或者管理单位负责城市公园和广场的日常管理维护工作，履行下列职责：」
-/
def check_04dc8b47d38f_14 := review .obligation 8
theorem rule_04dc8b47d38f_14 (xs : List Item) :
    check_04dc8b47d38f_14 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_04dc8b47d38f_14 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_04dc8b47d38f_14 (List.replicate 8 .yes) = .clear := by decide
example : check_04dc8b47d38f_14 (List.replicate 8 .unknown) = .pending := by decide
example : check_04dc8b47d38f_14 (List.replicate 7 .no) = .wrongCount := by decide

/- 《毕节市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069fde60702cb
原文
第二条　本市行政区域内县级以上人民政府所在地城市规划区内的城市园林绿化的规划、建设、保护和管理，适用本条例。
地域和事项 · 「本市行政区域内县级以上人民政府所在地城市规划区内的城市园林绿化的规划、建设、保护和管理，适用本条例。」
-/
def domain_5ffff0f50957_2 : Domain := ⟨"贵州省", "毕节市", "县级以上人民政府所在地城市规划区内的城市园林绿化的规划、建设、保护和管理", false⟩
def check_5ffff0f50957_2 := route domain_5ffff0f50957_2
theorem rule_5ffff0f50957_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5ffff0f50957_2 p c fact other = .included ↔ territory domain_5ffff0f50957_2 p c ∧
    fact domain_5ffff0f50957_2.subject = .yes ∧ (domain_5ffff0f50957_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5ffff0f50957_2 p c fact other
example : check_5ffff0f50957_2 "贵州省" "毕节市" (fun _ => .yes) .no = .included := by decide
example : check_5ffff0f50957_2 "贵州省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5ffff0f50957_2 "贵州省" "毕节市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《毕节市多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf12d25cf03c4
原文
第二条　本市行政区域内的多元化解纠纷工作和活动，适用本条例。
本条例所称多元化解纠纷，是指通过和解、调解、公证、仲裁、行政裁决、行政复议、诉讼等多元方式，依法对纠纷进行合理衔接、协调联动的预防和化解活动。
地域和事项 · 「本市行政区域内的多元化解纠纷工作和活动，适用本条例。」
-/
def domain_8818c79ee13a_2 : Domain := ⟨"贵州省", "毕节市", "的多元化解纠纷工作和活动", false⟩
def check_8818c79ee13a_2 := route domain_8818c79ee13a_2
theorem rule_8818c79ee13a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8818c79ee13a_2 p c fact other = .included ↔ territory domain_8818c79ee13a_2 p c ∧
    fact domain_8818c79ee13a_2.subject = .yes ∧ (domain_8818c79ee13a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8818c79ee13a_2 p c fact other
example : check_8818c79ee13a_2 "贵州省" "毕节市" (fun _ => .yes) .no = .included := by decide
example : check_8818c79ee13a_2 "贵州省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8818c79ee13a_2 "贵州省" "毕节市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《毕节市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069ff634902e2
原文
第二条　本市行政区域内文明行为促进及其相关工作，适用本条例。
地域和事项 · 「本市行政区域内文明行为促进及其相关工作，适用本条例。」
-/
def domain_4000e221409e_2 : Domain := ⟨"贵州省", "毕节市", "文明行为促进及其相关工作", false⟩
def check_4000e221409e_2 := route domain_4000e221409e_2
theorem rule_4000e221409e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_4000e221409e_2 p c fact other = .included ↔ territory domain_4000e221409e_2 p c ∧
    fact domain_4000e221409e_2.subject = .yes ∧ (domain_4000e221409e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_4000e221409e_2 p c fact other
example : check_4000e221409e_2 "贵州省" "毕节市" (fun _ => .yes) .no = .included := by decide
example : check_4000e221409e_2 "贵州省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_4000e221409e_2 "贵州省" "毕节市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《毕节市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba7a708e10c74
原文
第二条　本市行政区域内海绵城市的规划与建设、管理与监督等活动，适用本条例。
本条例所称海绵城市，是指通过加强城市规划建设管理，充分发挥建筑、道路和绿地、水系等生态系统对雨水的吸纳、蓄渗和缓释作用，有效控制雨水径流，实现自然积存、自然渗透、自然净化的城市发展方式。
地域和事项 · 「本市行政区域内海绵城市的规划与建设、管理与监督等活动，适用本条例。」
-/
def domain_fa3347508eea_2 : Domain := ⟨"贵州省", "毕节市", "海绵城市的规划与建设、管理与监督等活动", false⟩
def check_fa3347508eea_2 := route domain_fa3347508eea_2
theorem rule_fa3347508eea_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fa3347508eea_2 p c fact other = .included ↔ territory domain_fa3347508eea_2 p c ∧
    fact domain_fa3347508eea_2.subject = .yes ∧ (domain_fa3347508eea_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fa3347508eea_2 p c fact other
example : check_fa3347508eea_2 "贵州省" "毕节市" (fun _ => .yes) .no = .included := by decide
example : check_fa3347508eea_2 "贵州省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fa3347508eea_2 "贵州省" "毕节市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《毕节市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193bf3d7e226dd3
原文
第二条　本市行政区域内的物业管理活动及其监督管理，适用本条例。
地域和事项 · 「本市行政区域内的物业管理活动及其监督管理，适用本条例。」
-/
def domain_b1a783e046e3_2 : Domain := ⟨"贵州省", "毕节市", "的物业管理活动及其监督管理", false⟩
def check_b1a783e046e3_2 := route domain_b1a783e046e3_2
theorem rule_b1a783e046e3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b1a783e046e3_2 p c fact other = .included ↔ territory domain_b1a783e046e3_2 p c ∧
    fact domain_b1a783e046e3_2.subject = .yes ∧ (domain_b1a783e046e3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b1a783e046e3_2 p c fact other
example : check_b1a783e046e3_2 "贵州省" "毕节市" (fun _ => .yes) .no = .included := by decide
example : check_b1a783e046e3_2 "贵州省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b1a783e046e3_2 "贵州省" "毕节市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《毕节市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193bf3d7e226dd3
原文
第四条　县级以上人民政府住房城乡建设主管部门负责本行政区域内物业管理活动的监督管理工作，履行下列职责：
（一）贯彻、执行物业管理法律、法规和相关规定；
（二）制定物业管理相关政策并组织实施；
（三）对物业服务行为进行监督管理；
（四）指导维修资金的交存、管理和使用；
（五）组织物业管理相关人员业务培训；
（六）指导街道办事处或者乡镇人民政府物业管理相关工作；
（七）法律、法规规定的其他物业管理相关职责。
发展改革部门负责制定和调整实行政府指导价管理的物业服务收费标准。
市场监督管理部门负责电梯等特种设备安全的监督检查，依法查处物业服务人违规收费等工作。
消防救援机构负责监督物业服务人对共用消防设施进行维护管理，依法查处占用消防通道、毁损消防设施等行为。
公安、工业和信息化、民政、司法行政、财政、自然资源、生态环境、卫生健康、应急管理、国防动员、城市管理、大数据等有关部门，按照各自职责负责物业管理活动的监督管理工作。
分项义务 · 「县级以上人民政府住房城乡建设主管部门负责本行政区域内物业管理活动的监督管理工作，履行下列职责：」
-/
def check_b1a783e046e3_4 := review .obligation 7
theorem rule_b1a783e046e3_4 (xs : List Item) :
    check_b1a783e046e3_4 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_b1a783e046e3_4 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_b1a783e046e3_4 (List.replicate 7 .yes) = .clear := by decide
example : check_b1a783e046e3_4 (List.replicate 7 .unknown) = .pending := by decide
example : check_b1a783e046e3_4 (List.replicate 6 .no) = .wrongCount := by decide

/- 《毕节市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193bf3d7e226dd3
原文
第五条　街道办事处或者乡镇人民政府履行下列职责：
（一）推动、指导和协助业主大会的设立、业主委员会的选举和换届；
（二）指导和监督业主大会、业主委员会、物业服务人依法履行职责；
（三）按照规定负责组建物业管理委员会并监督其运行；
（四）监督前期物业服务承接查验和物业服务人变更交接；
（五）协调处理业主反映的问题；
（六）组织协调辖区内公安派出所、司法所、居（村）民委员会和调解组织等，开展物业管理纠纷预防、排查和化解；
（七）法律、法规规定的其他物业管理相关职责。
居（村）民委员会协助街道办事处或者乡镇人民政府开展物业管理相关工作，组织人民调解员、网格长、网格员、联户长、法律顾问等就地预防、排查和化解物业管理纠纷，并引导发挥居民公约、村规民约在物业管理纠纷多元化解中的作用。
分项义务 · 「街道办事处或者乡镇人民政府履行下列职责：」
-/
def check_b1a783e046e3_5 := review .obligation 7
theorem rule_b1a783e046e3_5 (xs : List Item) :
    check_b1a783e046e3_5 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_b1a783e046e3_5 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_b1a783e046e3_5 (List.replicate 7 .yes) = .clear := by decide
example : check_b1a783e046e3_5 (List.replicate 7 .unknown) = .pending := by decide
example : check_b1a783e046e3_5 (List.replicate 6 .no) = .wrongCount := by decide

/- 《毕节市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193bf3d7e226dd3
原文
第十一条　业主、物业使用人对专有部分进行装饰装修，不得实施下列行为：
（一）损坏或者擅自改动建筑物的承重结构、主体结构；
（二）扩大承重墙上原有的门窗尺寸；
（三）将卫生间、厨房等生活污水接入雨水处理管道；
（四）将没有防水要求的房间或者阳台改为卫生间、厨房，或者将卫生间改在下层住户卧室、起居室（厅）、书房和厨房等上方；
（五）损坏房屋原有节能设施，降低节能效果；
（六）未经供水、供气、供暖管理单位的批准，擅自拆改供水、供气、供暖管道或者设施；
（七）法律、法规规定和管理规约禁止的其他行为。
分项禁止 · 「业主、物业使用人对专有部分进行装饰装修，不得实施下列行为：」
-/
def check_b1a783e046e3_11 := review .prohibition 7
theorem rule_b1a783e046e3_11 (xs : List Item) :
    check_b1a783e046e3_11 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_b1a783e046e3_11 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_b1a783e046e3_11 (List.replicate 7 .no) = .clear := by decide
example : check_b1a783e046e3_11 (List.replicate 7 .unknown) = .pending := by decide
example : check_b1a783e046e3_11 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《毕节市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193bf3d7e226dd3
原文
第十四条　物业管理区域内禁止下列行为：
（一）违法搭建建筑物、构筑物；
（二）擅自占用、挖掘道路、场地，毁坏绿化植物和绿化设施；
（三）在高层民用建筑公共门厅、疏散走道、楼梯间、安全出口停放电动自行车或者为电动自行车充电；
（四）占用、堵塞、封闭疏散通道、安全出口、消防车通道，埋压、圈占、遮挡消火栓或者占用防火间距，损坏、挪用、拆除、停用消防设施、器材；
（五）将原设计为厨房、卫生间、阳台、地下储藏室等的非居住空间单独用于出租居住；
（六）擅自安装用水、用电、用气计量装置；
（七）任意弃置垃圾、排放污水；
（八）从建筑物中抛掷物品；
（九）违反规定饲养动物；
（十）法律、法规和管理规约禁止的其他行为。
有前款所列行为之一的，物业服务人、业主委员会、物业管理委员会应当及时劝阻、制止；劝阻、制止无效的，应当及时报告有关部门，有关部门应当依法处理。
分项禁止 · 「物业管理区域内禁止下列行为：」
-/
def check_b1a783e046e3_14 := review .prohibition 10
theorem rule_b1a783e046e3_14 (xs : List Item) :
    check_b1a783e046e3_14 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_b1a783e046e3_14 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_b1a783e046e3_14 (List.replicate 10 .no) = .clear := by decide
example : check_b1a783e046e3_14 (List.replicate 10 .unknown) = .pending := by decide
example : check_b1a783e046e3_14 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《毕节市百里杜鹃风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a069fbd1c4371c
原文
第三十条　管委会履行下列监督管理职责：
（一）宣传贯彻执行与生态环境保护相关的法律、法规；
（二）保护风景名胜区自然生态系统，组织开展与自然资源保护有关的科研、科普、宣传教育等活动；
（三）制定并组织实施风景名胜区保护具体管理制度；
（四）组织指导风景名胜区内乡（镇）人民政府制定生态环境、自然资源、历史遗迹、人文景观等方面的保护管理制度；
（五）保护和培育风景名胜资源、生态环境，维护自然景观和人文景观；
（六）在风景名胜区内从事建设、经营活动的单位和个人建立健全安全生产制度，加强安全生产管理；
（七）监督建设、旅游、经营、科研等活动，维护景区游览秩序和游客合法权益；
（八）负责公共基础设施上报、监督、管理工作；
（九）与风景名胜区保护有关的其他监督管理职责。
分项义务 · 「管委会履行下列监督管理职责：」
-/
def check_8682d7e20e7c_30 := review .obligation 9
theorem rule_8682d7e20e7c_30 (xs : List Item) :
    check_8682d7e20e7c_30 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_8682d7e20e7c_30 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_8682d7e20e7c_30 (List.replicate 9 .yes) = .clear := by decide
example : check_8682d7e20e7c_30 (List.replicate 9 .unknown) = .pending := by decide
example : check_8682d7e20e7c_30 (List.replicate 8 .no) = .wrongCount := by decide

/- 《毕节市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a9284c21f5b96
原文
第二条　本市行政区域内的院前医疗急救服务、保障及其监督管理等活动，适用本条例。
本条例所称院前医疗急救，是指由急救中心和医疗机构按照统一指挥调度，在患者送达医疗机构救治前开展的以现场抢救、转运途中紧急救治以及监护为主的医疗活动。
地域和事项 · 「本市行政区域内的院前医疗急救服务、保障及其监督管理等活动，适用本条例。」
-/
def domain_e99eeb57e1a8_2 : Domain := ⟨"贵州省", "毕节市", "的院前医疗急救服务、保障及其监督管理等活动", false⟩
def check_e99eeb57e1a8_2 := route domain_e99eeb57e1a8_2
theorem rule_e99eeb57e1a8_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e99eeb57e1a8_2 p c fact other = .included ↔ territory domain_e99eeb57e1a8_2 p c ∧
    fact domain_e99eeb57e1a8_2.subject = .yes ∧ (domain_e99eeb57e1a8_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e99eeb57e1a8_2 p c fact other
example : check_e99eeb57e1a8_2 "贵州省" "毕节市" (fun _ => .yes) .no = .included := by decide
example : check_e99eeb57e1a8_2 "贵州省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e99eeb57e1a8_2 "贵州省" "毕节市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《毕节市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a0164a0287c
原文
第十条　餐厨垃圾产生者应当遵守下列规定：
（一）将餐厨垃圾与其他城市生活垃圾分开收集、单独投放；
（二）使用符合标准的餐厨垃圾全密闭专用收集容器，保持容器整洁、密闭、完好；
（三）法律、法规的其他规定。
分项义务 · 「餐厨垃圾产生者应当遵守下列规定：」
-/
def check_b7b60aeb3e06_10 := review .obligation 3
theorem rule_b7b60aeb3e06_10 (xs : List Item) :
    check_b7b60aeb3e06_10 xs = .unmet ↔ xs.length = 3 ∧ Item.no ∈ xs :=
  finding_iff .obligation 3 xs
example : check_b7b60aeb3e06_10 (.no :: List.replicate 2 .unknown) = .unmet := by decide
example : check_b7b60aeb3e06_10 (List.replicate 3 .yes) = .clear := by decide
example : check_b7b60aeb3e06_10 (List.replicate 3 .unknown) = .pending := by decide
example : check_b7b60aeb3e06_10 (List.replicate 2 .no) = .wrongCount := by decide

/- 《毕节市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a0164a0287c
原文
第十一条　餐厨垃圾收运单位应当遵守下列规定：
（一）按照环境卫生作业标准和规范以及餐厨垃圾收运协议约定的时间和频次收运餐厨垃圾；
（二）使用喷涂规定标识标志的专用运输车辆密闭化运输餐厨垃圾，保持专用运输车辆的整洁；
（三）将餐厨垃圾交由具备相应资质条件的单位进行无害化处理；
（四）收集餐厨垃圾后，及时清理作业场地；
（五）法律、法规的其他规定。
分项义务 · 「餐厨垃圾收运单位应当遵守下列规定：」
-/
def check_b7b60aeb3e06_11 := review .obligation 5
theorem rule_b7b60aeb3e06_11 (xs : List Item) :
    check_b7b60aeb3e06_11 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_b7b60aeb3e06_11 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_b7b60aeb3e06_11 (List.replicate 5 .yes) = .clear := by decide
example : check_b7b60aeb3e06_11 (List.replicate 5 .unknown) = .pending := by decide
example : check_b7b60aeb3e06_11 (List.replicate 4 .no) = .wrongCount := by decide

/- 《毕节市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a0164a0287c
原文
第十二条　餐厨垃圾处置单位应当遵守下列规定：
（一）配备餐厨垃圾处置设备，符合环境保护标准，并保证设施运行正常；
（二）按照相关规定和技术标准处置餐厨垃圾；
（三）建立完整的餐厨垃圾接收台账、处置台账和餐厨垃圾资源化产品销售台账，按规定报所在地县级人民政府环境卫生主管部门备案；
（四）严格遵守环境保护的有关规定，处置过程中产生的废水、废气、废渣等应当符合国家和地方污染物排放标准，防止二次污染；
（五）按照要求进行环境影响监测，对餐厨垃圾处置设施的性能和环境保护指标进行检测、评价；
（六）法律、法规的其他规定。
分项义务 · 「餐厨垃圾处置单位应当遵守下列规定：」
-/
def check_b7b60aeb3e06_12 := review .obligation 6
theorem rule_b7b60aeb3e06_12 (xs : List Item) :
    check_b7b60aeb3e06_12 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_b7b60aeb3e06_12 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_b7b60aeb3e06_12 (List.replicate 6 .yes) = .clear := by decide
example : check_b7b60aeb3e06_12 (List.replicate 6 .unknown) = .pending := by decide
example : check_b7b60aeb3e06_12 (List.replicate 5 .no) = .wrongCount := by decide

/- 《毕节市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fab36627f3
原文
第二条　本条例适用于本市行政区域内饮用水水源的保护和监督管理。
本条例所称饮用水水源是指用于1000人以上集中式供应生活饮用的地表水和地下水。
地域和事项 · 「本条例适用于本市行政区域内饮用水水源的保护和监督管理。」
-/
def domain_c65d18a93cf7_2 : Domain := ⟨"贵州省", "毕节市", "饮用水水源的保护和监督管理", false⟩
def check_c65d18a93cf7_2 := route domain_c65d18a93cf7_2
theorem rule_c65d18a93cf7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_c65d18a93cf7_2 p c fact other = .included ↔ territory domain_c65d18a93cf7_2 p c ∧
    fact domain_c65d18a93cf7_2.subject = .yes ∧ (domain_c65d18a93cf7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_c65d18a93cf7_2 p c fact other
example : check_c65d18a93cf7_2 "贵州省" "毕节市" (fun _ => .yes) .no = .included := by decide
example : check_c65d18a93cf7_2 "贵州省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_c65d18a93cf7_2 "贵州省" "毕节市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《毕节市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fab36627f3
原文
第三十二条　饮用水水源二级保护区内，除遵守本条例第三十一条规定外，禁止下列行为：
（一）设置排污口及新建、改建、扩建排放污染物的项目；
（二）房地产开发、建设宾馆、餐饮、娱乐设施、洗车场所以及从事水上餐饮、娱乐经营等；
（三）擅自取土、采矿、采石采砂等；
（四）建设装卸垃圾、油类和有毒物品的码头；
（五）未按照有关规定采取有效措施，从事网箱养殖、拦网养殖、投饵养殖、捕捞作业，污染饮用水水体；
（六）建设畜禽养殖场以及敞养、放养畜禽；
（七）铺设输送污水、油类或者其他有毒有害物品的管道；
（八）贮存、堆放建筑垃圾、生活垃圾及其他固体废弃物；
（九）运输有毒有害物质、油类的船舶和车辆擅自进入保护区；
（十）生产、销售、使用含磷洗涤剂；
（十一）使用燃油机动船；
（十二）修建墓地；
（十三）丢弃或者掩埋动物尸体；
（十四）在25度以上坡地开垦种植农作物；
（十五）法律、法规禁止的其他行为。
分项禁止 · 「饮用水水源二级保护区内，除遵守本条例第三十一条规定外，禁止下列行为：」
-/
def check_c65d18a93cf7_32 := review .prohibition 15
theorem rule_c65d18a93cf7_32 (xs : List Item) :
    check_c65d18a93cf7_32 xs = .prohibited ↔ xs.length = 15 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 15 xs
example : check_c65d18a93cf7_32 (.yes :: List.replicate 14 .unknown) = .prohibited := by decide
example : check_c65d18a93cf7_32 (List.replicate 15 .no) = .clear := by decide
example : check_c65d18a93cf7_32 (List.replicate 15 .unknown) = .pending := by decide
example : check_c65d18a93cf7_32 (List.replicate 14 .yes) = .wrongCount := by decide

/- 《毕节市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fab36627f3
原文
第四十一条　生态环境主管部门对饮用水水源保护履行下列职责：
（一）编制饮用水水源保护区环境保护和污染防治规划，经本级人民政府批准后组织实施；
（二）会同水行政、住房与城乡建设、发展改革、自然资源和规划、林业、卫生健康等部门组织编制饮用水水源保护区划定方案；
（三）对饮用水水源水质及污染情况进行监测，建立信息共享机制；
（四）依法处置饮用水水源水环境突发事件；
（五）法律、法规规定的其他职责。
分项义务 · 「生态环境主管部门对饮用水水源保护履行下列职责：」
-/
def check_c65d18a93cf7_41 := review .obligation 5
theorem rule_c65d18a93cf7_41 (xs : List Item) :
    check_c65d18a93cf7_41 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c65d18a93cf7_41 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c65d18a93cf7_41 (List.replicate 5 .yes) = .clear := by decide
example : check_c65d18a93cf7_41 (List.replicate 5 .unknown) = .pending := by decide
example : check_c65d18a93cf7_41 (List.replicate 4 .no) = .wrongCount := by decide

/- 《毕节市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fab36627f3
原文
第四十二条　水行政主管部门对饮用水水源保护履行下列职责：
（一）编制水资源规划，合理配置水资源；
（二）依法开展取水许可管理，优先保证饮用水取水；
（三）拟定和调整饮用水水源保护名录；
（四）对饮用水水源水量、水质进行监测，建立信息共享机制；
（五）划定并公告水土流失重点预防区和重点治理区；
（六）对涉水工程建设项目、采石采砂进行监管；
（七）负责饮用水水源地水土保持工作；
（八）负责建设备用饮用水水源和饮用水水源工程；
（九）法律、法规规定的其他职责。
分项义务 · 「水行政主管部门对饮用水水源保护履行下列职责：」
-/
def check_c65d18a93cf7_42 := review .obligation 9
theorem rule_c65d18a93cf7_42 (xs : List Item) :
    check_c65d18a93cf7_42 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_c65d18a93cf7_42 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_c65d18a93cf7_42 (List.replicate 9 .yes) = .clear := by decide
example : check_c65d18a93cf7_42 (List.replicate 9 .unknown) = .pending := by decide
example : check_c65d18a93cf7_42 (List.replicate 8 .no) = .wrongCount := by decide

/- 《毕节市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fab36627f3
原文
第四十三条　对饮用水水源保护负有监督管理职责的其他部门，依照规定履行下列职责：
（一）城乡规划部门负责控制饮用水水源保护区和准保护区内建设项目的规划管理等工作；
（二）住房与城乡建设部门负责饮用水水源保护区和准保护区内的建设项目监管，在推动小城镇建设、改善人居环境建设、农村危房改造等工作中加强饮用水水源保护；
（三）国土资源部门负责矿山资源开采过程中的生态环境监管和地质环境保护工作，严格控制饮用水水源保护区内的建设用地、采矿权设置，配合相关部门做好地下水取水、污染防治、监测等工作；
（四）农业农村部门负责制定并实施农业农村生态建设规划，负责饮用水水源保护区农业农村面源污染防治等工作；
（五）林业部门负责水源涵养林和水土保持林的植造和管护等工作；
（六）卫生健康行政部门负责在枯水期、丰水期对饮用水水质实施卫生监测，在传染病流行期应当增加生活饮用水的监督监测频次；
（七）交通运输部门负责饮用水水源集雨区域内港口、码头、岸线、船舶的管理等与环境保护相关的工作；
（八）公安机关负责饮用水水源保护区内危险化学品运输监管和放射源的安全保卫及道路运输安全监管等工作。
分项义务 · 「对饮用水水源保护负有监督管理职责的其他部门，依照规定履行下列职责：」
-/
def check_c65d18a93cf7_43 := review .obligation 8
theorem rule_c65d18a93cf7_43 (xs : List Item) :
    check_c65d18a93cf7_43 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_c65d18a93cf7_43 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_c65d18a93cf7_43 (List.replicate 8 .yes) = .clear := by decide
example : check_c65d18a93cf7_43 (List.replicate 8 .unknown) = .pending := by decide
example : check_c65d18a93cf7_43 (List.replicate 7 .no) = .wrongCount := by decide

/- 《毕节市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a069fab36627f3
原文
第四十六条　饮用水供水单位应当履行下列义务：
（一）对饮用水水质进行检测，保证供水水质安全；
（二）饮用水出现异常情况时，应当立即采取有效措施，并按照规定向卫生健康、水行政、生态环境等行政主管部门报告；
（三）编制本单位的应急预案并报所在地县级人民政府水行政、生态环境等行政主管部门备案，储备应急物资，建立应急处置机构；
（四）法律、法规规定的其他义务。
分项义务 · 「饮用水供水单位应当履行下列义务：」
-/
def check_c65d18a93cf7_46 := review .obligation 4
theorem rule_c65d18a93cf7_46 (xs : List Item) :
    check_c65d18a93cf7_46 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_c65d18a93cf7_46 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_c65d18a93cf7_46 (List.replicate 4 .yes) = .clear := by decide
example : check_c65d18a93cf7_46 (List.replicate 4 .unknown) = .pending := by decide
example : check_c65d18a93cf7_46 (List.replicate 3 .no) = .wrongCount := by decide

end LocalLaw.Supplement

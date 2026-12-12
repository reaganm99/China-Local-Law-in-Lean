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

/- 《淮北市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf726276071
原文
第二条　本条例适用于本市行政区域内优化营商环境工作。
本条例所称营商环境，是指企业等市场主体在市场经济活动中所涉及的体制机制性因素和条件。
地域和事项 · 「本条例适用于本市行政区域内优化营商环境工作。」
-/
def domain_10063d1d9c6d_2 : Domain := ⟨"安徽省", "淮北市", "优化营商环境工作", false⟩
def check_10063d1d9c6d_2 := route domain_10063d1d9c6d_2
theorem rule_10063d1d9c6d_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_10063d1d9c6d_2 p c fact other = .included ↔ territory domain_10063d1d9c6d_2 p c ∧
    fact domain_10063d1d9c6d_2.subject = .yes ∧ (domain_10063d1d9c6d_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_10063d1d9c6d_2 p c fact other
example : check_10063d1d9c6d_2 "安徽省" "淮北市" (fun _ => .yes) .no = .included := by decide
example : check_10063d1d9c6d_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_10063d1d9c6d_2 "安徽省" "淮北市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淮北市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e5da6a2688
原文
第二条　本条例适用于本市行政区域内住宅小区物业管理活动及其监督管理。
地域和事项 · 「本条例适用于本市行政区域内住宅小区物业管理活动及其监督管理。」
-/
def domain_edf1389b5a53_2 : Domain := ⟨"安徽省", "淮北市", "住宅小区物业管理活动及其监督管理", false⟩
def check_edf1389b5a53_2 := route domain_edf1389b5a53_2
theorem rule_edf1389b5a53_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_edf1389b5a53_2 p c fact other = .included ↔ territory domain_edf1389b5a53_2 p c ∧
    fact domain_edf1389b5a53_2.subject = .yes ∧ (domain_edf1389b5a53_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_edf1389b5a53_2 p c fact other
example : check_edf1389b5a53_2 "安徽省" "淮北市" (fun _ => .yes) .no = .included := by decide
example : check_edf1389b5a53_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_edf1389b5a53_2 "安徽省" "淮北市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淮北市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e5da6a2688
原文
第五条　街道办事处、镇人民政府应当履行下列职责：
（一）指导、协调业主大会的成立和业主委员会的选举、换届；
（二）指导监督业主大会和业主委员会依法履行职责；
（三）指导业主委员会开展离任审计；
（四）指导监督物业服务人依法履行义务；
（五）协调、监督物业服务人的交接；
（六）组织召集物业管理联席会议，协调解决疑难事项；
（七）法律、法规规定的其他职责。
居（村）民委员会应当协助街道办事处、镇人民政府做好相关工作。
分项义务 · 「街道办事处、镇人民政府应当履行下列职责：」
-/
def check_edf1389b5a53_5 := review .obligation 7
theorem rule_edf1389b5a53_5 (xs : List Item) :
    check_edf1389b5a53_5 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_edf1389b5a53_5 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_edf1389b5a53_5 (List.replicate 7 .yes) = .clear := by decide
example : check_edf1389b5a53_5 (List.replicate 7 .unknown) = .pending := by decide
example : check_edf1389b5a53_5 (List.replicate 6 .no) = .wrongCount := by decide

/- 《淮北市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e5da6a2688
原文
第六条　市住房和城乡建设主管部门负责本行政区域内住宅小区物业管理活动的监督管理，履行下列职责：
（一）制定和宣传物业管理相关政策；
（二）指导和监督县（区）住房和城乡建设主管部门开展相关工作；
（三）监督和管理建筑物及其附属设施维修资金（以下简称专项维修资金）；
（四）依法制定管理规约、业主大会议事规则等示范文本；
（五）法律、法规规定的其他职责。
分项义务 · 「市住房和城乡建设主管部门负责本行政区域内住宅小区物业管理活动的监督管理，履行下列职责：」
-/
def check_edf1389b5a53_6 := review .obligation 5
theorem rule_edf1389b5a53_6 (xs : List Item) :
    check_edf1389b5a53_6 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_edf1389b5a53_6 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_edf1389b5a53_6 (List.replicate 5 .yes) = .clear := by decide
example : check_edf1389b5a53_6 (List.replicate 5 .unknown) = .pending := by decide
example : check_edf1389b5a53_6 (List.replicate 4 .no) = .wrongCount := by decide

/- 《淮北市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e5da6a2688
原文
第七条　县（区）住房和城乡建设主管部门负责辖区内住宅小区物业管理活动的监督管理，履行下列职责：
（一）指导街道办事处、镇人民政府依法开展相关工作；
（二）监督、管理专项维修资金；
（三）指导、监督业主大会和业主委员会依法履行职责；
（四）指导、监督和管理物业管理招投标活动；
（五）组织开展相关工作人员培训；
（六）调处矛盾纠纷；
（七）法律、法规规定的其他职责。
分项义务 · 「县（区）住房和城乡建设主管部门负责辖区内住宅小区物业管理活动的监督管理，履行下列职责：」
-/
def check_edf1389b5a53_7 := review .obligation 7
theorem rule_edf1389b5a53_7 (xs : List Item) :
    check_edf1389b5a53_7 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_edf1389b5a53_7 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_edf1389b5a53_7 (List.replicate 7 .yes) = .clear := by decide
example : check_edf1389b5a53_7 (List.replicate 7 .unknown) = .pending := by decide
example : check_edf1389b5a53_7 (List.replicate 6 .no) = .wrongCount := by decide

/- 《淮北市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e5da6a2688
原文
第十三条　业主委员会及其成员不得有下列行为：
（一）挪用、侵占、擅自使用业主共有财产；
（二）抬高、虚增、截留建筑物及其附属设施的维修、检测等费用；
（三）索取、收受建设单位、物业服务人或者利害关系人的不正当利益；
（四）明示、暗示物业服务人减免物业费；
（五）泄露业主信息或者将业主信息用于与物业管理无关的活动；
（六）转移、隐匿、篡改、毁弃或者拖延提供物业管理有关文件、资料；
（七）擅自使用业主大会、业主委员会印章；
（八）拒不执行业主共同决定的事项；
（九）违反法律、法规规定或者侵害业主合法权益的其他行为。
业主委员会成员违反前款规定的，业主委员会应当提请业主大会终止其成员资格；业主、利害关系人有权向有关部门举报，有关部门应当依法处理。
分项禁止 · 「业主委员会及其成员不得有下列行为：」
-/
def check_edf1389b5a53_13 := review .prohibition 9
theorem rule_edf1389b5a53_13 (xs : List Item) :
    check_edf1389b5a53_13 xs = .prohibited ↔ xs.length = 9 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 9 xs
example : check_edf1389b5a53_13 (.yes :: List.replicate 8 .unknown) = .prohibited := by decide
example : check_edf1389b5a53_13 (List.replicate 9 .no) = .clear := by decide
example : check_edf1389b5a53_13 (List.replicate 9 .unknown) = .pending := by decide
example : check_edf1389b5a53_13 (List.replicate 8 .yes) = .wrongCount := by decide

/- 《淮北市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e5da6a2688
原文
第二十四条　物业服务人提供物业服务应当遵守下列规定：
（一）及时向业主、物业使用人告知安全、合理使用物业的注意事项；
（二）接受业主和业主委员会的监督，定期听取业主的意见和建议，改进和完善服务；
（三）加强对物业管理区域的巡查，及时对违法违规以及不文明行为进行劝阻，并向有关部门报告，配合做好处理工作；
（四）做好安全隐患排查和防范工作，发现安全风险隐患的，及时设置警示标志，采取措施排除隐患或者向有关专业机构报告；
（五）配合街道办事处、镇人民政府、有关部门和居（村）民委员会做好物业管理相关工作；
（六）协助有关部门提供社区服务，开展社区文化活动；
（七）法律、法规规定或者物业服务合同约定的其他义务。
分项义务 · 「物业服务人提供物业服务应当遵守下列规定：」
-/
def check_edf1389b5a53_24 := review .obligation 7
theorem rule_edf1389b5a53_24 (xs : List Item) :
    check_edf1389b5a53_24 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_edf1389b5a53_24 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_edf1389b5a53_24 (List.replicate 7 .yes) = .clear := by decide
example : check_edf1389b5a53_24 (List.replicate 7 .unknown) = .pending := by decide
example : check_edf1389b5a53_24 (List.replicate 6 .no) = .wrongCount := by decide

/- 《淮北市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e5da6a2688
原文
第三十条　物业管理区域内禁止下列行为：
（一）擅自变动房屋建筑主体、承重结构，挖掘房屋地下空间；
（二）侵占、损坏物业共用部位、共用设施设备；
（三）违反法律、法规和管理规约，以及未经有利害关系的业主同意，改变住宅用途；
（四）违法搭建建筑物、构筑物；
（五）破坏或者擅自改变房屋外观；
（六）在建筑物、构筑物上涂写、刻画或者违反规定悬挂、张贴宣传品；
（七）侵占、损毁公共绿化及其附属设施；
（八）违反规定倾倒垃圾、污水和杂物，焚烧垃圾；
（九）违反规定摆摊设点、占道经营；
（十）违反用电安全要求，在住宅内为电动自行车充电或者私拉电线和插座充电；
（十一）在建筑物内的疏散通道、楼梯间、安全出口等公共区域停放电动自行车或者为电动自行车充电；
（十二）产生超过规定标准的噪声干扰他人正常生活；
（十三）从建筑物中抛掷物品；
（十四）埋压、圈占、遮挡消火栓，占用、堵塞、封闭疏散通道、安全出口、消防车通道和登高场地；
（十五）法律、法规禁止的其他行为。
有前款所列行为的，物业服务人应当及时劝阻、制止；劝阻、制止无效的，及时向有关部门报告。
分项禁止 · 「物业管理区域内禁止下列行为：」
-/
def check_edf1389b5a53_30 := review .prohibition 15
theorem rule_edf1389b5a53_30 (xs : List Item) :
    check_edf1389b5a53_30 xs = .prohibited ↔ xs.length = 15 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 15 xs
example : check_edf1389b5a53_30 (.yes :: List.replicate 14 .unknown) = .prohibited := by decide
example : check_edf1389b5a53_30 (List.replicate 15 .no) = .clear := by decide
example : check_edf1389b5a53_30 (List.replicate 15 .unknown) = .pending := by decide
example : check_edf1389b5a53_30 (List.replicate 14 .yes) = .wrongCount := by decide

/- 《淮北市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d65be3155b
原文
第二条　本条例适用于本市行政区域内制定和实施城乡规划，在规划区内进行建设活动及其监督管理。
地域和事项 · 「本条例适用于本市行政区域内制定和实施城乡规划，在规划区内进行建设活动及其监督管理。」
-/
def domain_8f1c9dab5d9a_2 : Domain := ⟨"安徽省", "淮北市", "制定和实施城乡规划，在规划区内进行建设活动及其监督管理", false⟩
def check_8f1c9dab5d9a_2 := route domain_8f1c9dab5d9a_2
theorem rule_8f1c9dab5d9a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_8f1c9dab5d9a_2 p c fact other = .included ↔ territory domain_8f1c9dab5d9a_2 p c ∧
    fact domain_8f1c9dab5d9a_2.subject = .yes ∧ (domain_8f1c9dab5d9a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_8f1c9dab5d9a_2 p c fact other
example : check_8f1c9dab5d9a_2 "安徽省" "淮北市" (fun _ => .yes) .no = .included := by decide
example : check_8f1c9dab5d9a_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_8f1c9dab5d9a_2 "安徽省" "淮北市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淮北市城镇排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2315315200
原文
第二十三条　排水设施维护运营单位应当履行下列职责：
（一）按照有关标准和规范对排水设施进行维护，保证设施完好和正常运行；
（二）对排水设施进行日常巡查，每年汛期之前进行全面检修，确保设施安全运行；
（三）定期清淤，保持排水管道畅通；
（四）排水设施发生积水、泵站故障、管道破裂的，应当及时抢修，并在现场设置明显标识，采取安全防护措施，同时报告城镇排水主管部门；
（五）对巡查发现的雨污混接现象应当溯源排查，并报城镇排水主管部门；
（六）依法应当履行的其他职责。
分项义务 · 「排水设施维护运营单位应当履行下列职责：」
-/
def check_2a9b5e9f7e0f_23 := review .obligation 6
theorem rule_2a9b5e9f7e0f_23 (xs : List Item) :
    check_2a9b5e9f7e0f_23 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_2a9b5e9f7e0f_23 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_2a9b5e9f7e0f_23 (List.replicate 6 .yes) = .clear := by decide
example : check_2a9b5e9f7e0f_23 (List.replicate 6 .unknown) = .pending := by decide
example : check_2a9b5e9f7e0f_23 (List.replicate 5 .no) = .wrongCount := by decide

/- 《淮北市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560a8e7ca70cd
原文
第二条　本条例适用于本市行政区域内居家养老服务及其监督管理工作。
本条例所称居家养老服务，是指以家庭为基础，以村（社区）为依托，以社会保障制度为支撑，由政府基本公共服务、企业事业单位和社会组织专业化服务、基层群众性自治组织和志愿者公益服务共同组成的，为居家老年人提供的养老服务。
地域和事项 · 「本条例适用于本市行政区域内居家养老服务及其监督管理工作。」
-/
def domain_3ac151d1dd43_2 : Domain := ⟨"安徽省", "淮北市", "居家养老服务及其监督管理工作", false⟩
def check_3ac151d1dd43_2 := route domain_3ac151d1dd43_2
theorem rule_3ac151d1dd43_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3ac151d1dd43_2 p c fact other = .included ↔ territory domain_3ac151d1dd43_2 p c ∧
    fact domain_3ac151d1dd43_2.subject = .yes ∧ (domain_3ac151d1dd43_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3ac151d1dd43_2 p c fact other
example : check_3ac151d1dd43_2 "安徽省" "淮北市" (fun _ => .yes) .no = .included := by decide
example : check_3ac151d1dd43_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3ac151d1dd43_2 "安徽省" "淮北市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淮北市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a3595541a98
原文
第十一条　有下列情形之一的，不得设置户外广告：
（一）利用交通安全设施、交通标志的；
（二）影响市政公共设施、交通安全设施、交通标志、消防设施、消防安全标志使用的；
（三）利用行道树或者损毁绿地的；
（四）利用建筑物顶部设置大型户外广告的；
（五）妨碍生产或者人民生活，损害市容市貌的；
（六）在国家机关、文物保护单位、风景名胜区等的建筑控制地带，或者县级以上地方人民政府禁止设置户外广告的区域；
（七）法律、法规规定的其他情形。
公益广告的设置按照国家有关规定执行。
列举情形之一 · 「有下列情形之一的，不得设置户外广告：」
-/
def check_5ccb4ed885ae_11 := review .alternative 7
theorem rule_5ccb4ed885ae_11 (xs : List Item) :
    check_5ccb4ed885ae_11 xs = .matched ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 7 xs
example : check_5ccb4ed885ae_11 (.yes :: List.replicate 6 .unknown) = .matched := by decide
example : check_5ccb4ed885ae_11 (List.replicate 7 .no) = .clear := by decide
example : check_5ccb4ed885ae_11 (List.replicate 7 .unknown) = .pending := by decide
example : check_5ccb4ed885ae_11 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《淮北市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a085012e84107d
原文
第二条　本条例适用于本市行政区域内的文明行为促进工作。
本条例所称文明行为，是指遵守宪法和法律、法规规定，践行社会主义核心价值观，符合社会主义道德要求，维护公序良俗，引领社会风尚，推动社会文明进步的行为。
地域和事项 · 「本条例适用于本市行政区域内的文明行为促进工作。」
-/
def domain_b46706248e9c_2 : Domain := ⟨"安徽省", "淮北市", "的文明行为促进工作", false⟩
def check_b46706248e9c_2 := route domain_b46706248e9c_2
theorem rule_b46706248e9c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_b46706248e9c_2 p c fact other = .included ↔ territory domain_b46706248e9c_2 p c ∧
    fact domain_b46706248e9c_2.subject = .yes ∧ (domain_b46706248e9c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_b46706248e9c_2 p c fact other
example : check_b46706248e9c_2 "安徽省" "淮北市" (fun _ => .yes) .no = .included := by decide
example : check_b46706248e9c_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_b46706248e9c_2 "安徽省" "淮北市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淮北市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da0d44ac46fd
原文
第二条　本条例适用于本市行政区域内淮海战役红色资源的保护管理、传承弘扬、保障监督等活动。
地域和事项 · 「本条例适用于本市行政区域内淮海战役红色资源的保护管理、传承弘扬、保障监督等活动。」
-/
def domain_d47625cdd606_2 : Domain := ⟨"安徽省", "淮北市", "淮海战役红色资源的保护管理、传承弘扬、保障监督等活动", false⟩
def check_d47625cdd606_2 := route domain_d47625cdd606_2
theorem rule_d47625cdd606_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d47625cdd606_2 p c fact other = .included ↔ territory domain_d47625cdd606_2 p c ∧
    fact domain_d47625cdd606_2.subject = .yes ∧ (domain_d47625cdd606_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d47625cdd606_2 p c fact other
example : check_d47625cdd606_2 "安徽省" "淮北市" (fun _ => .yes) .no = .included := by decide
example : check_d47625cdd606_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d47625cdd606_2 "安徽省" "淮北市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淮北市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da0d44ac46fd
原文
第十九条　淮海战役红色资源实行保护责任人制度，保护责任人按照省有关规定确定。
淮海战役红色资源保护责任人应当履行下列职责：
（一）开展保养、维护和修缮、修复；
（二）采取日常巡查、防火、防盗、防损坏等安全措施；
（三）发现重大险情或者隐患，立即向有关部门或者所在地镇人民政府、街道办事处报告并采取相应抢救保护措施；
（四）配合有关部门进行监督检查、维修、宣传；
（五）法律、法规规定的其他职责。
分项义务 · 「淮海战役红色资源保护责任人应当履行下列职责：」
-/
def check_d47625cdd606_19 := review .obligation 5
theorem rule_d47625cdd606_19 (xs : List Item) :
    check_d47625cdd606_19 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_d47625cdd606_19 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_d47625cdd606_19 (List.replicate 5 .yes) = .clear := by decide
example : check_d47625cdd606_19 (List.replicate 5 .unknown) = .pending := by decide
example : check_d47625cdd606_19 (List.replicate 4 .no) = .wrongCount := by decide

/- 《淮北市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7f5618d4ad4
原文
第二条　本条例适用于本市行政区域内燃放烟花爆竹及其相关安全管理活动。
地域和事项 · 「本条例适用于本市行政区域内燃放烟花爆竹及其相关安全管理活动。」
-/
def domain_ce0cca7b8e26_2 : Domain := ⟨"安徽省", "淮北市", "燃放烟花爆竹及其相关安全管理活动", false⟩
def check_ce0cca7b8e26_2 := route domain_ce0cca7b8e26_2
theorem rule_ce0cca7b8e26_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_ce0cca7b8e26_2 p c fact other = .included ↔ territory domain_ce0cca7b8e26_2 p c ∧
    fact domain_ce0cca7b8e26_2.subject = .yes ∧ (domain_ce0cca7b8e26_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_ce0cca7b8e26_2 p c fact other
example : check_ce0cca7b8e26_2 "安徽省" "淮北市" (fun _ => .yes) .no = .included := by decide
example : check_ce0cca7b8e26_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_ce0cca7b8e26_2 "安徽省" "淮北市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淮北市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7f5618d4ad4
原文
第十二条　在允许燃放烟花爆竹的时间、区域内，燃放烟花爆竹应当遵守下列规定：
（一）不得在建筑物、构筑物内燃放或者从阳台、窗户向外抛掷烟花爆竹；
（二）不得向烟花爆竹零售点、行人、车辆、建筑物、构筑物、在建工地、树木、河道、公共绿地、窨井等投掷烟花爆竹；
（三）不得影响道路交通安全；
（四）不得采用其他危害公共安全和人身、财产安全的方式燃放。
分项义务 · 「在允许燃放烟花爆竹的时间、区域内，燃放烟花爆竹应当遵守下列规定：」
-/
def check_ce0cca7b8e26_12 := review .obligation 4
theorem rule_ce0cca7b8e26_12 (xs : List Item) :
    check_ce0cca7b8e26_12 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_ce0cca7b8e26_12 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_ce0cca7b8e26_12 (List.replicate 4 .yes) = .clear := by decide
example : check_ce0cca7b8e26_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_ce0cca7b8e26_12 (List.replicate 3 .no) = .wrongCount := by decide

/- 《淮北市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190819ac2a91edc
原文
第二条　本条例适用于本市行政区域内的爱国卫生工作以及相关监督管理活动。
本条例所称的爱国卫生工作，是指以改善城乡卫生环境，倡导文明健康绿色环保的生活方式，控制和消除健康危害因素，增强公共卫生意识，提高城乡居民健康素养水平为目的的社会性、群众性卫生活动，包括公共场所卫生治理、生产生活卫生治理、病媒生物预防控制、吸烟危害控制等工作。
地域和事项 · 「本条例适用于本市行政区域内的爱国卫生工作以及相关监督管理活动。」
-/
def domain_3c05686791a6_2 : Domain := ⟨"安徽省", "淮北市", "的爱国卫生工作以及相关监督管理活动", false⟩
def check_3c05686791a6_2 := route domain_3c05686791a6_2
theorem rule_3c05686791a6_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_3c05686791a6_2 p c fact other = .included ↔ territory domain_3c05686791a6_2 p c ∧
    fact domain_3c05686791a6_2.subject = .yes ∧ (domain_3c05686791a6_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_3c05686791a6_2 p c fact other
example : check_3c05686791a6_2 "安徽省" "淮北市" (fun _ => .yes) .no = .included := by decide
example : check_3c05686791a6_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_3c05686791a6_2 "安徽省" "淮北市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淮北市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e306af0b451c
原文
第二十条　电梯安全管理人员履行下列职责：
（一）负责电梯运行日常检查，并记录日常使用状况；
（二）负责保管和按照规定使用电梯专用钥匙；
（三）监督日常维护保养工作，现场签字确认维护保养记录；
（四）现场配合电梯检验检测工作；
（五）发现电梯存在事故隐患需要停止使用的，立即停止使用，并报告使用单位负责人；
（六）接到故障报警后立即赶赴现场，组织电梯维护保养人员实施救援；
（七）规劝、制止乘客破坏电梯设施及违反规定使用电梯的行为；
（八）法律、法规和安全技术规范规定的其他安全职责。
分项义务 · 「电梯安全管理人员履行下列职责：」
-/
def check_daae9d32e122_20 := review .obligation 8
theorem rule_daae9d32e122_20 (xs : List Item) :
    check_daae9d32e122_20 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_daae9d32e122_20 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_daae9d32e122_20 (List.replicate 8 .yes) = .clear := by decide
example : check_daae9d32e122_20 (List.replicate 8 .unknown) = .pending := by decide
example : check_daae9d32e122_20 (List.replicate 7 .no) = .wrongCount := by decide

/- 《淮北市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e306af0b451c
原文
第二十一条　有下列情形之一的，使用单位应当委托有电梯检验检测资质的机构或者原制造单位进行安全评估，根据评估意见对电梯进行相应的修理、改造、更新：
（一）故障频率高、影响正常使用或者存在严重事故隐患的；
（二）曾受水灾、火灾、雷击、地震等灾害影响的；
（三）其他需要进行安全评估的。
电梯经安全评估后，使用单位应当将评估结论张贴在电梯轿厢内或者出入口处的显著位置。
列举情形之一 · 「有下列情形之一的，使用单位应当委托有电梯检验检测资质的机构或者原制造单位进行安全评估，根据评估意见对电梯进行相应的修理、改造、更新：」
-/
def check_daae9d32e122_21 := review .alternative 3
theorem rule_daae9d32e122_21 (xs : List Item) :
    check_daae9d32e122_21 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_daae9d32e122_21 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_daae9d32e122_21 (List.replicate 3 .no) = .clear := by decide
example : check_daae9d32e122_21 (List.replicate 3 .unknown) = .pending := by decide
example : check_daae9d32e122_21 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《淮北市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e306af0b451c
原文
第二十五条　电梯乘用人应当遵守电梯安全注意事项和警示标志要求，服从有关工作人员的指挥，并不得有下列行为：
（一）乘用明示处于非正常状态下的电梯；
（二）采用非安全手段开启电梯层门；
（三）拆除、破坏电梯使用标志、安全注意事项和警示标志、报警装置、电梯部件及其附属设施；
（四）损坏、损毁电梯专用操作按钮；
（五）乘坐超过额定载重的电梯或者超过额定载重运送货物；
（六）携带危害电梯安全的危险化学品或者易燃易爆物品；
（七）其他危及电梯安全运行或者危及他人安全的行为。
电梯乘用人发现电梯运行异常的，应当立即告知电梯使用单位或者维护保养单位。
分项禁止 · 「电梯乘用人应当遵守电梯安全注意事项和警示标志要求，服从有关工作人员的指挥，并不得有下列行为：」
-/
def check_daae9d32e122_25 := review .prohibition 7
theorem rule_daae9d32e122_25 (xs : List Item) :
    check_daae9d32e122_25 xs = .prohibited ↔ xs.length = 7 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 7 xs
example : check_daae9d32e122_25 (.yes :: List.replicate 6 .unknown) = .prohibited := by decide
example : check_daae9d32e122_25 (List.replicate 7 .no) = .clear := by decide
example : check_daae9d32e122_25 (List.replicate 7 .unknown) = .pending := by decide
example : check_daae9d32e122_25 (List.replicate 6 .yes) = .wrongCount := by decide

/- 《淮北市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e306af0b451c
原文
第三十二条　从事电梯检验检测的机构应当经特种设备安全监督管理部门核准，并履行下列职责：
（一）确保其从事检验检测的人员具有国家规定的资格；
（二）检验检测、安全评估活动符合相关规定要求；
（三）在规定期限内出具检验检测报告或者安全评估报告，并对出具的报告负责；
（四）对检验检测、安全评估活动中知悉的商业秘密负有保密义务；
（五）检验检测、安全评估活动中发现电梯存在事故隐患的，应当书面告知使用单位；属于严重事故隐患的，还应当书面告知使用单位暂停使用电梯、及时采取相应措施，并向所在地特种设备安全监督管理部门报告。
分项义务 · 「从事电梯检验检测的机构应当经特种设备安全监督管理部门核准，并履行下列职责：」
-/
def check_daae9d32e122_32 := review .obligation 5
theorem rule_daae9d32e122_32 (xs : List Item) :
    check_daae9d32e122_32 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_daae9d32e122_32 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_daae9d32e122_32 (List.replicate 5 .yes) = .clear := by decide
example : check_daae9d32e122_32 (List.replicate 5 .unknown) = .pending := by decide
example : check_daae9d32e122_32 (List.replicate 4 .no) = .wrongCount := by decide

/- 《淮北市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c453d3d844ec9
原文
第二条　本条例适用于本市行政区域内科技创新促进及其相关活动。
地域和事项 · 「本条例适用于本市行政区域内科技创新促进及其相关活动。」
-/
def domain_d14acd4ec34f_2 : Domain := ⟨"安徽省", "淮北市", "科技创新促进及其相关活动", false⟩
def check_d14acd4ec34f_2 := route domain_d14acd4ec34f_2
theorem rule_d14acd4ec34f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d14acd4ec34f_2 p c fact other = .included ↔ territory domain_d14acd4ec34f_2 p c ∧
    fact domain_d14acd4ec34f_2.subject = .yes ∧ (domain_d14acd4ec34f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d14acd4ec34f_2 p c fact other
example : check_d14acd4ec34f_2 "安徽省" "淮北市" (fun _ => .yes) .no = .included := by decide
example : check_d14acd4ec34f_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d14acd4ec34f_2 "安徽省" "淮北市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《淮北市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221e6763fe
原文
第二条　本条例适用于本市行政区域内城乡绿化的规划、建设、养护和管理。
地域和事项 · 「本条例适用于本市行政区域内城乡绿化的规划、建设、养护和管理。」
-/
def domain_846c0842bf23_2 : Domain := ⟨"安徽省", "淮北市", "城乡绿化的规划、建设、养护和管理", false⟩
def check_846c0842bf23_2 := route domain_846c0842bf23_2
theorem rule_846c0842bf23_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_846c0842bf23_2 p c fact other = .included ↔ territory domain_846c0842bf23_2 p c ∧
    fact domain_846c0842bf23_2.subject = .yes ∧ (domain_846c0842bf23_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_846c0842bf23_2 p c fact other
example : check_846c0842bf23_2 "安徽省" "淮北市" (fun _ => .yes) .no = .included := by decide
example : check_846c0842bf23_2 "安徽省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_846c0842bf23_2 "安徽省" "淮北市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement

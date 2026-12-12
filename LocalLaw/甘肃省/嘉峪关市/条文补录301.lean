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

/- 《嘉峪关市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d60d9cfe2d41
原文
第二十三条　携带犬只进行户外活动时，应当遵守下列规定：
（一）戴犬牌、束犬链，并由成年人牵领；
（二）主动避让行人，特别是老年人、残疾人、孕妇和儿童；
（三）及时清除犬只排泄的粪便；
（四）乘坐出租车的，须征得驾驶员的同意；
（五）乘坐电梯的，采取有效措施防止犬只伤人。
分项义务 · 「携带犬只进行户外活动时，应当遵守下列规定：」
-/
def check_16ad97ea7912_23 := review .obligation 5
theorem rule_16ad97ea7912_23 (xs : List Item) :
    check_16ad97ea7912_23 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_16ad97ea7912_23 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_16ad97ea7912_23 (List.replicate 5 .yes) = .clear := by decide
example : check_16ad97ea7912_23 (List.replicate 5 .unknown) = .pending := by decide
example : check_16ad97ea7912_23 (List.replicate 4 .no) = .wrongCount := by decide

/- 《嘉峪关市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180b5e3da5d18d8
原文
第二条　本条例适用于本市行政区域内制止餐饮浪费及其监督管理活动。
本条例所称餐饮浪费,是指在餐饮服务和消费中，对可安全食用或者饮用的食品未能按照其功能目的利用，包括不合理利用或者不必要废弃等行为。
地域和事项 · 「本条例适用于本市行政区域内制止餐饮浪费及其监督管理活动。」
-/
def domain_67362e82c276_2 : Domain := ⟨"甘肃省", "嘉峪关市", "制止餐饮浪费及其监督管理活动", false⟩
def check_67362e82c276_2 := route domain_67362e82c276_2
theorem rule_67362e82c276_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_67362e82c276_2 p c fact other = .included ↔ territory domain_67362e82c276_2 p c ∧
    fact domain_67362e82c276_2.subject = .yes ∧ (domain_67362e82c276_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_67362e82c276_2 p c fact other
example : check_67362e82c276_2 "甘肃省" "嘉峪关市" (fun _ => .yes) .no = .included := by decide
example : check_67362e82c276_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_67362e82c276_2 "甘肃省" "嘉峪关市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《嘉峪关市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0832c143fe
原文
第二条　本条例适用于本市行政区域内的市容和环境卫生管理以及相关活动。
地域和事项 · 「本条例适用于本市行政区域内的市容和环境卫生管理以及相关活动。」
-/
def domain_67478a49b90c_2 : Domain := ⟨"甘肃省", "嘉峪关市", "的市容和环境卫生管理以及相关活动", false⟩
def check_67478a49b90c_2 := route domain_67478a49b90c_2
theorem rule_67478a49b90c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_67478a49b90c_2 p c fact other = .included ↔ territory domain_67478a49b90c_2 p c ∧
    fact domain_67478a49b90c_2.subject = .yes ∧ (domain_67478a49b90c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_67478a49b90c_2 p c fact other
example : check_67478a49b90c_2 "甘肃省" "嘉峪关市" (fun _ => .yes) .no = .included := by decide
example : check_67478a49b90c_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_67478a49b90c_2 "甘肃省" "嘉峪关市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《嘉峪关市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d0832c143fe
原文
第二十七条　夜景照明规划区域内的建（构）筑物、城市道路、广场、绿地等，应当按照规划要求建设夜景照明设施，并做到整洁美观、使用安全，达到规定的标准和要求。设置景观照明应当符合下列规定：
（一）设施美观、整洁，不影响景观效果；
（二）设施安全、环保、节能；
（三）局部景观灯饰效果与周围环境协调；
（四）不影响道路交通安全和市民正常生活。
分项义务 · 「设置景观照明应当符合下列规定：」
-/
def check_67478a49b90c_27 := review .obligation 4
theorem rule_67478a49b90c_27 (xs : List Item) :
    check_67478a49b90c_27 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_67478a49b90c_27 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_67478a49b90c_27 (List.replicate 4 .yes) = .clear := by decide
example : check_67478a49b90c_27 (List.replicate 4 .unknown) = .pending := by decide
example : check_67478a49b90c_27 (List.replicate 3 .no) = .wrongCount := by decide

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文
第五条　住房和城乡建设主管部门负责全市物业服务管理活动的监督管理工作，履行下列职责：
（一）制定本市物业服务管理相关政策和措施，并组织实施；
（二）监督管理辖区内物业服务管理活动；
（三）制定临时管理规约、管理规约、业主大会议事规则示范文本；
（四）会同价格主管部门结合实际确定并颁布普通住宅物业服务等级标准；
（五）建立健全物业服务管理纠纷行业调解机制，物业服务规范与质量考核体系，业主委员会、物业管理委员会委员培训制度；
（六）对物业招投标活动进行监督管理；
（七）对建筑物及其附属设施的维修资金（以下统称维修资金）交存、使用进行监督管理；
（八）每年对全市物业行业总体情况进行调查研究、分析问题，提出整改落实方案；
（九）实施物业服务管理方面的其他监督管理职责。
分项义务 · 「住房和城乡建设主管部门负责全市物业服务管理活动的监督管理工作，履行下列职责：」
-/
def check_7aabbf2f887c_5 := review .obligation 9
theorem rule_7aabbf2f887c_5 (xs : List Item) :
    check_7aabbf2f887c_5 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_7aabbf2f887c_5 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_7aabbf2f887c_5 (List.replicate 9 .yes) = .clear := by decide
example : check_7aabbf2f887c_5 (List.replicate 9 .unknown) = .pending := by decide
example : check_7aabbf2f887c_5 (List.replicate 8 .no) = .wrongCount := by decide

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文
第七条　街道办事处、镇人民政府负责本行政区域内物业服务管理活动的指导和监督工作，依法履行下列职责：
（一）组织成立首次业主大会会议筹备组；
（二）指导和协助业主大会的成立、业主委员会的选举和换届；
（三）指导和监督业主大会、业主委员会、物业服务人依法履行职责；
（四）对物业服务管理区域内的物业服务管理实施指导和监督；
（五）指导和监督物业承接查验、物业服务人退出交接活动；
（六）协调和监督老旧住宅小区物业服务管理，开展未进驻物业服务住宅的基础物业服务或者自助物业服务；
（七）组织居民委员会、村民委员会、物业服务人对物业服务管理区域进行定期巡查，及时劝阻、制止违法违规行为；
（八）实施物业服务管理方面的其他监督管理职责。
分项义务 · 「街道办事处、镇人民政府负责本行政区域内物业服务管理活动的指导和监督工作，依法履行下列职责：」
-/
def check_7aabbf2f887c_7 := review .obligation 8
theorem rule_7aabbf2f887c_7 (xs : List Item) :
    check_7aabbf2f887c_7 xs = .unmet ↔ xs.length = 8 ∧ Item.no ∈ xs :=
  finding_iff .obligation 8 xs
example : check_7aabbf2f887c_7 (.no :: List.replicate 7 .unknown) = .unmet := by decide
example : check_7aabbf2f887c_7 (List.replicate 8 .yes) = .clear := by decide
example : check_7aabbf2f887c_7 (List.replicate 8 .unknown) = .pending := by decide
example : check_7aabbf2f887c_7 (List.replicate 7 .no) = .wrongCount := by decide

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文
第三十条　业主委员会应当执行业主大会的决定，接受业主大会和业主的监督，并履行下列职责：
（一）召集业主大会会议，报告年度物业服务管理的实施情况、业主委员会履职情况；
（二）代表业主与业主大会选聘的物业服务人签订物业服务合同，与解聘的物业服务人进行交接；
（三）拟定共有部分、共有资金使用与管理办法；
（四）监督维修资金的使用以及组织维修资金的补交、再次筹集；
（五）及时了解业主、物业使用人的意见和建议，监督和协助物业服务人履行物业服务合同；
（六）监督管理规约的实施，对业主、物业使用人违反管理规约的行为进行制止；
（七）制作和保管会议记录、共有部分的档案、会计凭证和账簿、财务报表等有关文件；
（八）定期向业主通报工作情况；
（九）协调解决因物业使用、维护和管理产生的纠纷；
（十）在物业服务管理区域内配合行政执法机关开展执法工作；
（十一）配合、支持街道办事处、镇人民政府、居民委员会、村民委员会依法履行职责，并接受其指导和监督；
（十二）业主大会赋予的其他职责。
分项义务 · 「业主委员会应当执行业主大会的决定，接受业主大会和业主的监督，并履行下列职责：」
-/
def check_7aabbf2f887c_30 := review .obligation 12
theorem rule_7aabbf2f887c_30 (xs : List Item) :
    check_7aabbf2f887c_30 xs = .unmet ↔ xs.length = 12 ∧ Item.no ∈ xs :=
  finding_iff .obligation 12 xs
example : check_7aabbf2f887c_30 (.no :: List.replicate 11 .unknown) = .unmet := by decide
example : check_7aabbf2f887c_30 (List.replicate 12 .yes) = .clear := by decide
example : check_7aabbf2f887c_30 (List.replicate 12 .unknown) = .pending := by decide
example : check_7aabbf2f887c_30 (List.replicate 11 .no) = .wrongCount := by decide

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文
第三十二条　业主委员会委员不得实施下列行为：
（一）阻挠、妨碍业主大会行使职权或者不执行业主大会决定；
（二）虚构、篡改、隐匿、毁弃物业服务管理活动中形成的文件资料；
（三）拒绝、拖延提供物业服务管理有关的文件资料，妨碍业主委员会换届交接工作；
（四）擅自使用业主大会、业主委员会印章；
（五）违反业主大会议事规则或者未经业主大会授权与物业服务人签订、修改物业服务合同；
（六）将业主共有财产借给他人或者设定担保等挪用、侵占业主共有财产；
（七）与物业服务人有可能影响其公正履行职务的经济往来或者利益交换；
（八）泄露业主信息；
（九）拒绝或者放弃履行委员职责；
（十）其他侵害业主合法权益的行为。
业主委员会委员有前款所列行为的，业主、街道办事处、镇人民政府提议业主委员会提请业主大会罢免有关委员资格。在委员资格被罢免前，业主委员会应当停止该委员履行职责，并向业主公示。
分项禁止 · 「业主委员会委员不得实施下列行为：」
-/
def check_7aabbf2f887c_32 := review .prohibition 10
theorem rule_7aabbf2f887c_32 (xs : List Item) :
    check_7aabbf2f887c_32 xs = .prohibited ↔ xs.length = 10 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 10 xs
example : check_7aabbf2f887c_32 (.yes :: List.replicate 9 .unknown) = .prohibited := by decide
example : check_7aabbf2f887c_32 (List.replicate 10 .no) = .clear := by decide
example : check_7aabbf2f887c_32 (List.replicate 10 .unknown) = .pending := by decide
example : check_7aabbf2f887c_32 (List.replicate 9 .yes) = .wrongCount := by decide

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文
第三十八条　有下列情形之一的，可以组建物业管理委员会：
（一）不具备成立业主大会条件；
（二）具备成立业主大会条件，但是确有困难未成立；
（三）业主大会成立后，未能选举产生业主委员会。
成立业主大会但是尚未成立业主委员会的，物业管理委员会组织业主大会按照本条例第二十四条的规定履行职责，并组织执行业主大会的决定。
未成立业主大会的，物业管理委员会组织业主行使本条例第二十三条和第三十条规定的业主大会和业主委员会的职责。
列举情形之一 · 「有下列情形之一的，可以组建物业管理委员会：」
-/
def check_7aabbf2f887c_38 := review .alternative 3
theorem rule_7aabbf2f887c_38 (xs : List Item) :
    check_7aabbf2f887c_38 xs = .matched ↔ xs.length = 3 ∧ Item.yes ∈ xs :=
  finding_iff .alternative 3 xs
example : check_7aabbf2f887c_38 (.yes :: List.replicate 2 .unknown) = .matched := by decide
example : check_7aabbf2f887c_38 (List.replicate 3 .no) = .clear := by decide
example : check_7aabbf2f887c_38 (List.replicate 3 .unknown) = .pending := by decide
example : check_7aabbf2f887c_38 (List.replicate 2 .yes) = .wrongCount := by decide

/- 《嘉峪关市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b80020e73fa
原文
第三条　市人民代表大会及其常务委员会的立法应当遵循下列原则：
（一）坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，贯彻党的路线方针政策；
（二）坚持以经济建设为中心，坚持改革开放，贯彻新发展理念；
（三）坚持符合宪法的规定、原则和精神，依照法定的权限和程序，从国家整体利益出发，维护社会主义法制的统一、尊严、权威；
（四）坚持以人民为中心的发展思想，坚持和发展全过程人民民主，尊重和保障人权，保障和促进社会公平正义；坚持体现人民意志，发扬社会主义民主，坚持立法公开，保障人民通过多种途径参与立法活动；
（五）坚持倡导和弘扬社会主义核心价值观，铸牢中华民族共同体意识，推动社会主义精神文明建设；
（六）坚持有特色、可操作，适应经济社会发展和全面深化改革的要求，结合本市实际，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任；
（七）坚持在法治下推进改革和在改革中完善法治相统一，引导、推动、规范、保障相关改革，发挥法治在本行政区域治理体系和治理能力现代化中的重要作用。
分项义务 · 「市人民代表大会及其常务委员会的立法应当遵循下列原则：」
-/
def check_212ad163d4c3_3 := review .obligation 7
theorem rule_212ad163d4c3_3 (xs : List Item) :
    check_212ad163d4c3_3 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_212ad163d4c3_3 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_212ad163d4c3_3 (List.replicate 7 .yes) = .clear := by decide
example : check_212ad163d4c3_3 (List.replicate 7 .unknown) = .pending := by decide
example : check_212ad163d4c3_3 (List.replicate 6 .no) = .wrongCount := by decide

end LocalLaw.Supplement

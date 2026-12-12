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

/- 《甘孜藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965ce0a5a27f10
原文
第四条　自治州人民代表大会及其常务委员会的立法应当遵循下列原则：
（一）坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，为自治州全面建设社会主义现代化提供法治保障；
（二）坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，推动高质量发展；
（三）符合宪法的规定、原则和精神，依照法定的权限和程序，从国家整体利益出发，维护社会主义法制的统一、尊严、权威；
（四）坚持和发展全过程人民民主，尊重和保障人权，保障和促进社会公平正义；
（五）坚持问题导向，体现地方特色，依法科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任；
（六）倡导和弘扬社会主义核心价值观，坚持法治与德治相结合，铸牢中华民族共同体意识，维护民族团结和社会稳定，推动社会主义精神文明建设；
（七）坚持在法治下推进改革和在改革中完善法治相统一，引导、推动、规范、保障相关改革，发挥法治在推进治理体系和治理能力现代化中的重要作用。
分项义务 · 「自治州人民代表大会及其常务委员会的立法应当遵循下列原则：」
-/
def check_a74a7de74706_4 := review .obligation 7
theorem rule_a74a7de74706_4 (xs : List Item) :
    check_a74a7de74706_4 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_a74a7de74706_4 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_a74a7de74706_4 (List.replicate 7 .yes) = .clear := by decide
example : check_a74a7de74706_4 (List.replicate 7 .unknown) = .pending := by decide
example : check_a74a7de74706_4 (List.replicate 6 .no) = .wrongCount := by decide

/- 《甘孜藏族自治州实施《四川省河道采砂管理条例》的补充规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173503d56c04cd7
原文
第四条　自治州、县（市）人民政府有关部门在河道采砂监督管理工作中依法履行下列职责：
（一）水行政主管部门负责河道采砂的管理和监督工作，编制、报批河道采砂规划和河道采砂年度实施方案，审核采砂许可要件，查处非法采砂行为，督促从事河道采砂的单位或者个人落实污染防治和生态保护措施；
（二）生态环境主管部门负责对河道采砂项目生态环境进行监督管理，对环境违法行为依法进行查处；
（三）公安机关负责依法打击河道采砂活动中的治安违法和犯罪行为，处置阻碍执行职务的违法行为和妨害公务的犯罪行为；
（四）交通运输主管部门负责通航水域内运砂船舶的通航秩序管理及运砂船舶超载等违法行为的查处；会同公安机关交通管理部门负责运砂车辆的管理，查处运砂车辆超限违法行为；
（五）应急管理部门负责依法组织、指导河道采砂生产安全事故调查处理，监督事故查处和责任追究落实情况；
（六）农业(渔业)主管部门负责对因河道采砂作业破坏水生生物资源及其环境行为的防范、修复措施的监督管理和查处；
（七）住房和城乡建设、林业草原、市场监管等其他有关主管部门在各自职责范围内，依照相关法律法规规定履行河道采砂监督管理职责。
分项义务 · 「自治州、县（市）人民政府有关部门在河道采砂监督管理工作中依法履行下列职责：」
-/
def check_6a4b5f84a57c_4 := review .obligation 7
theorem rule_6a4b5f84a57c_4 (xs : List Item) :
    check_6a4b5f84a57c_4 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_6a4b5f84a57c_4 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_6a4b5f84a57c_4 (List.replicate 7 .yes) = .clear := by decide
example : check_6a4b5f84a57c_4 (List.replicate 7 .unknown) = .pending := by decide
example : check_6a4b5f84a57c_4 (List.replicate 6 .no) = .wrongCount := by decide

end LocalLaw.Supplement

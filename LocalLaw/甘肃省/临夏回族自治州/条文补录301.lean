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

/- 《甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6f96f135093e
原文
第五条　自治州人民代表大会及其常务委员会的立法应当遵循下列原则：
（一）坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，贯彻党的路线方针政策；
（二）坚持以经济建设为中心，坚持改革开放，贯彻新发展理念；
（三）坚持符合宪法的规定、原则和精神，依照法定的权限和程序，从国家整体利益出发，维护社会主义法制的统一、尊严、权威；
（四）坚持以人民为中心的发展思想，坚持和发展全过程人民民主，尊重和保障人权，保障和促进社会公平正义；坚持体现人民意志，发扬社会主义民主，坚持立法公开，保障人民通过多种途径参与立法活动；
（五）坚持倡导和弘扬社会主义核心价值观，铸牢中华民族共同体意识，推动社会主义精神文明建设；
（六）坚持有特色、可操作，适应经济社会发展和全面深化改革的要求，结合自治州实际，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任；
（七）坚持在法治下推进改革和在改革中完善法治相统一，引导、推动、规范、保障相关改革，发挥法治在本自治州治理体系和治理能力现代化中的重要作用。
分项义务 · 「自治州人民代表大会及其常务委员会的立法应当遵循下列原则：」
-/
def check_33bf3bc0a0e0_5 := review .obligation 7
theorem rule_33bf3bc0a0e0_5 (xs : List Item) :
    check_33bf3bc0a0e0_5 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_33bf3bc0a0e0_5 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_33bf3bc0a0e0_5 (List.replicate 7 .yes) = .clear := by decide
example : check_33bf3bc0a0e0_5 (List.replicate 7 .unknown) = .pending := by decide
example : check_33bf3bc0a0e0_5 (List.replicate 6 .no) = .wrongCount := by decide

/- 《甘肃省临夏回族自治州物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
原文
第二条　本自治州行政区域内物业的使用、维护、服务及其监督管理活动，适用本条例。
地域和事项 · 「本自治州行政区域内物业的使用、维护、服务及其监督管理活动，适用本条例。」
-/
def domain_964f80f2700f_2 : Domain := ⟨"甘肃省", "临夏回族自治州", "物业的使用、维护、服务及其监督管理活动", false⟩
def check_964f80f2700f_2 := route domain_964f80f2700f_2
theorem rule_964f80f2700f_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_964f80f2700f_2 p c fact other = .included ↔ territory domain_964f80f2700f_2 p c ∧
    fact domain_964f80f2700f_2.subject = .yes ∧ (domain_964f80f2700f_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_964f80f2700f_2 p c fact other
example : check_964f80f2700f_2 "甘肃省" "临夏回族自治州" (fun _ => .yes) .no = .included := by decide
example : check_964f80f2700f_2 "甘肃省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_964f80f2700f_2 "甘肃省" "临夏回族自治州" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《甘肃省临夏回族自治州物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
原文
第二十七条　建设单位交付前期物业应当符合下列条件：
（一）完成建设工程竣工验收；
（二）供排水、供电、燃气、供热已纳入市政管网系统，并按照要求和设计标准安装计量装置；有分户计量要求的，应当安装分户计量装置；
（三）通信网络、有线电视数据传输信息端口敷设到户；信报箱、网购小商品储存箱等按规划设计配置到位；
（四）安全监控装置按照要求安装到位，做到物业管理区域全覆盖；电梯、锅炉、消防等特种设施设备，经相关部门验收合格；
（五）按照规划设计完成物业服务用房以及停车库、车位的配建；
（六）按照规划设计完成绿化工程建设，因季节原因需延后完成的，建设单位作出的书面保证已在物业管理区域内公示；
（七）住宅公共区域内消防通道、安全出口等，按照国家相关标准标示。
分期建设的项目，建成区应当符合前款规定，并与施工区设置隔离设施。
分项义务 · 「建设单位交付前期物业应当符合下列条件：」
-/
def check_964f80f2700f_27 := review .obligation 7
theorem rule_964f80f2700f_27 (xs : List Item) :
    check_964f80f2700f_27 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_964f80f2700f_27 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_964f80f2700f_27 (List.replicate 7 .yes) = .clear := by decide
example : check_964f80f2700f_27 (List.replicate 7 .unknown) = .pending := by decide
example : check_964f80f2700f_27 (List.replicate 6 .no) = .wrongCount := by decide

/- 《甘肃省临夏回族自治州物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
原文
第三十四条　物业服务人应当依照物业服务合同约定提供相应服务，并履行下列职责：
（一）房屋共有部分的维修养护和管理；
（二）物业共用设施设备的维护养护和运行管理；
（三）物业管理区域内环境卫生、垃圾清运、化粪池清掏、公共区域的绿化养护等环境管理；
（四）物业管理区域内的秩序维护、安全防范，以及救助等事项的协助工作；
（五）做好物业管理区域内消防通道、消防扑救场地、楼道、楼梯间、单元门库、疏散通道管理；
（六）按照业主大会的决定，做好利用物业共有部分和共用设施设备的经营管理；
（七）做好室内外装饰装修管理服务和停车管理服务工作；
（八）对业主或者物业使用人的违法违规违约行为进行告知、劝阻和制止，劝阻、制止无效的，应当及时报告相关主管部门处理；
（九）做好物业、业主和日常物业管理资料的归档和管理工作，对在提供物业服务过程中获取的业主、物业使用人的个人信息予以保密；
（十）以为业主服务为宗旨，定期开展员工规范、文明培训，不断提高服务质量和水平；
（十一）做好其他物业管理服务工作。
鼓励物业服务人拓展服务范围，满足业主日益增长的多元化生活服务需求，为业主提供专有部分专项服务或者特约服务工作等便民化服务项目。
分项义务 · 「物业服务人应当依照物业服务合同约定提供相应服务，并履行下列职责：」
-/
def check_964f80f2700f_34 := review .obligation 11
theorem rule_964f80f2700f_34 (xs : List Item) :
    check_964f80f2700f_34 xs = .unmet ↔ xs.length = 11 ∧ Item.no ∈ xs :=
  finding_iff .obligation 11 xs
example : check_964f80f2700f_34 (.no :: List.replicate 10 .unknown) = .unmet := by decide
example : check_964f80f2700f_34 (List.replicate 11 .yes) = .clear := by decide
example : check_964f80f2700f_34 (List.replicate 11 .unknown) = .pending := by decide
example : check_964f80f2700f_34 (List.replicate 10 .no) = .wrongCount := by decide

end LocalLaw.Supplement

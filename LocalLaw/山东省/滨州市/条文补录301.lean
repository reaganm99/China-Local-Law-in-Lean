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

/- 《滨州市中小学生集中就餐饮食健康管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7be642e5f43
原文
第二条　本市行政区域内中小学校、校外配餐机构、校外托管机构向中小学生提供集中就餐服务的行为和相关监督管理活动，适用本条例。
本条例所称中小学校是指普通中小学校、中等职业学校、特殊教育学校、专门学校。
本条例所称校外托管机构是指公民、法人或者其他组织在校外开办的，受中小学生监护人的委托，在校外固定场所，在非教学时间段，为中小学生提供接送、看管、休息、用餐等课后托管服务的机构。
本条例所称校外配餐机构是指根据中小学校、校外托管机构的订购需求，集中加工、分送食品，但不提供就餐场所的集体用餐配送单位。
地域和事项 · 「本市行政区域内中小学校、校外配餐机构、校外托管机构向中小学生提供集中就餐服务的行为和相关监督管理活动，适用本条例。」
-/
def domain_04e56690c44c_2 : Domain := ⟨"山东省", "滨州市", "中小学校、校外配餐机构、校外托管机构向中小学生提供集中就餐服务的行为和相关监督管理活动", false⟩
def check_04e56690c44c_2 := route domain_04e56690c44c_2
theorem rule_04e56690c44c_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_04e56690c44c_2 p c fact other = .included ↔ territory domain_04e56690c44c_2 p c ∧
    fact domain_04e56690c44c_2.subject = .yes ∧ (domain_04e56690c44c_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_04e56690c44c_2 p c fact other
example : check_04e56690c44c_2 "山东省" "滨州市" (fun _ => .yes) .no = .included := by decide
example : check_04e56690c44c_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_04e56690c44c_2 "山东省" "滨州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《滨州市中小学生集中就餐饮食健康管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7be642e5f43
原文
第二十一条　发生集中用餐食品安全事故或者疑似食品安全事故时，中小学校、校外配餐机构、校外托管机构应当采取下列措施：
（一）积极协助医疗机构进行救治；
（二）停止供餐，并按照规定向所在地教育、卫生健康、市场监管等部门报告；
（三）封存导致或者可能导致食品安全事故的食品及其原料、工具、用具、设施、设备和现场，并按照相关部门要求采取控制措施；
（四）配合教育、卫生健康、市场监管等部门进行现场调查处理；
（五）配合相关部门对用餐学生进行调查，加强与家长联系，通报情况，做好沟通引导工作。
任何单位或者个人不得对食品安全事故隐瞒、谎报、缓报，不得隐匿、伪造、毁灭有关证据。
分项义务 · 「发生集中用餐食品安全事故或者疑似食品安全事故时，中小学校、校外配餐机构、校外托管机构应当采取下列措施：」
-/
def check_04e56690c44c_21 := review .obligation 5
theorem rule_04e56690c44c_21 (xs : List Item) :
    check_04e56690c44c_21 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_04e56690c44c_21 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_04e56690c44c_21 (List.replicate 5 .yes) = .clear := by decide
example : check_04e56690c44c_21 (List.replicate 5 .unknown) = .pending := by decide
example : check_04e56690c44c_21 (List.replicate 4 .no) = .wrongCount := by decide

/- 《滨州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863507c8a31eea
原文
第二条　本市行政区域内的优化营商环境工作，适用本条例。
地域和事项 · 「本市行政区域内的优化营商环境工作，适用本条例。」
-/
def domain_fa8180bf238a_2 : Domain := ⟨"山东省", "滨州市", "的优化营商环境工作", false⟩
def check_fa8180bf238a_2 := route domain_fa8180bf238a_2
theorem rule_fa8180bf238a_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_fa8180bf238a_2 p c fact other = .included ↔ territory domain_fa8180bf238a_2 p c ∧
    fact domain_fa8180bf238a_2.subject = .yes ∧ (domain_fa8180bf238a_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_fa8180bf238a_2 p c fact other
example : check_fa8180bf238a_2 "山东省" "滨州市" (fun _ => .yes) .no = .included := by decide
example : check_fa8180bf238a_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_fa8180bf238a_2 "山东省" "滨州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《滨州市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea1648a77a48
原文
第二条　在本市行政区域内从事供热规划、建设、经营、使用及相关管理活动，适用本条例。
本条例所称供热，是指供热企业依靠稳定热源，通过管网为用户提供生活用热的集中供热行为。
地域和事项 · 「在本市行政区域内从事供热规划、建设、经营、使用及相关管理活动，适用本条例。」
-/
def domain_5d7cb166ef77_2 : Domain := ⟨"山东省", "滨州市", "从事供热规划、建设、经营、使用及相关管理活动", false⟩
def check_5d7cb166ef77_2 := route domain_5d7cb166ef77_2
theorem rule_5d7cb166ef77_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_5d7cb166ef77_2 p c fact other = .included ↔ territory domain_5d7cb166ef77_2 p c ∧
    fact domain_5d7cb166ef77_2.subject = .yes ∧ (domain_5d7cb166ef77_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_5d7cb166ef77_2 p c fact other
example : check_5d7cb166ef77_2 "山东省" "滨州市" (fun _ => .yes) .no = .included := by decide
example : check_5d7cb166ef77_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_5d7cb166ef77_2 "山东省" "滨州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《滨州市保护传承吕剧文化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3587d072336e
原文
第二条　本市行政区域内吕剧文化的保护、传承、创新、发展及其监督管理活动，适用本条例。
本条例所称吕剧，是指起源于山东省博兴县等地，由山东琴书发展而来，以鲁北地区方言为表演语言，以板腔体为主要音乐形式，以四平腔、二板为主要唱腔，具有独特表演风格的传统地方戏曲。
本条例所称吕剧文化，是指以吕剧为核心，涵盖其艺术形式、历史传承、社会功能、审美价值及相关民俗活动的特色地域文化。
地域和事项 · 「本市行政区域内吕剧文化的保护、传承、创新、发展及其监督管理活动，适用本条例。」
-/
def domain_a942eebba908_2 : Domain := ⟨"山东省", "滨州市", "吕剧文化的保护、传承、创新、发展及其监督管理活动", false⟩
def check_a942eebba908_2 := route domain_a942eebba908_2
theorem rule_a942eebba908_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_a942eebba908_2 p c fact other = .included ↔ territory domain_a942eebba908_2 p c ∧
    fact domain_a942eebba908_2.subject = .yes ∧ (domain_a942eebba908_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_a942eebba908_2 p c fact other
example : check_a942eebba908_2 "山东省" "滨州市" (fun _ => .yes) .no = .included := by decide
example : check_a942eebba908_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_a942eebba908_2 "山东省" "滨州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《滨州市保护传承吕剧文化条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3587d072336e
原文
第十三条　吕剧代表性传承人应当履行下列义务：
（一）保护、保存吕剧知识、技艺和有关实物、资料；
（二）开展传承活动，培养吕剧后继人才；
（三）配合文化和旅游主管部门以及其他有关部门进行吕剧资源调查；
（四）参与有关吕剧文化保护传承的社会公益性活动。
分项义务 · 「吕剧代表性传承人应当履行下列义务：」
-/
def check_a942eebba908_13 := review .obligation 4
theorem rule_a942eebba908_13 (xs : List Item) :
    check_a942eebba908_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_a942eebba908_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_a942eebba908_13 (List.replicate 4 .yes) = .clear := by decide
example : check_a942eebba908_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_a942eebba908_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《滨州市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0755940d90
原文
第二十二条　在停车场停放车辆应当遵守下列规定：
（一）在允许停放的时段和范围停放车辆；
（二）在停车泊位标线内停放车辆；
（三）正确使用和爱护停车场设施、设备；
（四）依法应当遵守的其他规定。
分项义务 · 「在停车场停放车辆应当遵守下列规定：」
-/
def check_7656ce213235_22 := review .obligation 4
theorem rule_7656ce213235_22 (xs : List Item) :
    check_7656ce213235_22 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_7656ce213235_22 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_7656ce213235_22 (List.replicate 4 .yes) = .clear := by decide
example : check_7656ce213235_22 (List.replicate 4 .unknown) = .pending := by decide
example : check_7656ce213235_22 (List.replicate 3 .no) = .wrongCount := by decide

/- 《滨州市冬枣产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58fcbf728e7
原文
第二条　本市行政区域内冬枣产业发展促进工作，适用本条例。
地域和事项 · 「本市行政区域内冬枣产业发展促进工作，适用本条例。」
-/
def domain_e613b7ffa3e3_2 : Domain := ⟨"山东省", "滨州市", "冬枣产业发展促进工作", false⟩
def check_e613b7ffa3e3_2 := route domain_e613b7ffa3e3_2
theorem rule_e613b7ffa3e3_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e613b7ffa3e3_2 p c fact other = .included ↔ territory domain_e613b7ffa3e3_2 p c ∧
    fact domain_e613b7ffa3e3_2.subject = .yes ∧ (domain_e613b7ffa3e3_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e613b7ffa3e3_2 p c fact other
example : check_e613b7ffa3e3_2 "山东省" "滨州市" (fun _ => .yes) .no = .included := by decide
example : check_e613b7ffa3e3_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e613b7ffa3e3_2 "山东省" "滨州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《滨州市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02459c98b6b2b
原文
第二条　本条例适用于本市行政区域内的城市、镇规划区和实行城镇化管理的新型农村社区，国道、省道、铁路沿线村庄等区域的城镇容貌和环境卫生管理活动。
地域和事项 · 「本条例适用于本市行政区域内的城市、镇规划区和实行城镇化管理的新型农村社区，国道、省道、铁路沿线村庄等区域的城镇容貌和环境卫生管理活动。」
-/
def domain_2db1b8a357d7_2 : Domain := ⟨"山东省", "滨州市", "的城市、镇规划区和实行城镇化管理的新型农村社区，国道、省道、铁路沿线村庄等区域的城镇容貌和环境卫生管理活动", false⟩
def check_2db1b8a357d7_2 := route domain_2db1b8a357d7_2
theorem rule_2db1b8a357d7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_2db1b8a357d7_2 p c fact other = .included ↔ territory domain_2db1b8a357d7_2 p c ∧
    fact domain_2db1b8a357d7_2.subject = .yes ∧ (domain_2db1b8a357d7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_2db1b8a357d7_2 p c fact other
example : check_2db1b8a357d7_2 "山东省" "滨州市" (fun _ => .yes) .no = .included := by decide
example : check_2db1b8a357d7_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_2db1b8a357d7_2 "山东省" "滨州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《滨州市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a02459c98b6b2b
原文
第十三条　城镇容貌和环境卫生责任区的责任人应当履行下列责任：
（一）保持城镇容貌整洁，无乱扯乱挂、乱停乱放、乱搭乱建、乱贴乱画、乱泼乱倒、乱种植、乱养殖等行为；
（二）保持环境卫生整洁，无暴露垃圾、粪便、污水，无污迹、渣土；
（三）按照责任分工定时清扫、保洁，实现垃圾日产日清，无蚊蝇滋生；
（四）按照规定设置环境卫生设施，并保持整洁、完好；
（五）及时劝阻、制止损害城镇容貌和环境卫生的违法行为，并向有关部门报告。
分项义务 · 「城镇容貌和环境卫生责任区的责任人应当履行下列责任：」
-/
def check_2db1b8a357d7_13 := review .obligation 5
theorem rule_2db1b8a357d7_13 (xs : List Item) :
    check_2db1b8a357d7_13 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_2db1b8a357d7_13 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_2db1b8a357d7_13 (List.replicate 5 .yes) = .clear := by decide
example : check_2db1b8a357d7_13 (List.replicate 5 .unknown) = .pending := by decide
example : check_2db1b8a357d7_13 (List.replicate 4 .no) = .wrongCount := by decide

/- 《滨州市工程建设项目并联审批管理规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d5ff94239d6
原文
第二条　本市行政区域内房屋建筑和城市基础设施等工程建设项目并联审批及其相关工作，适用本规定。
地域和事项 · 「本市行政区域内房屋建筑和城市基础设施等工程建设项目并联审批及其相关工作，适用本规定。」
-/
def domain_69cd73b828e4_2 : Domain := ⟨"山东省", "滨州市", "房屋建筑和城市基础设施等工程建设项目并联审批及其相关工作", false⟩
def check_69cd73b828e4_2 := route domain_69cd73b828e4_2
theorem rule_69cd73b828e4_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_69cd73b828e4_2 p c fact other = .included ↔ territory domain_69cd73b828e4_2 p c ∧
    fact domain_69cd73b828e4_2.subject = .yes ∧ (domain_69cd73b828e4_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_69cd73b828e4_2 p c fact other
example : check_69cd73b828e4_2 "山东省" "滨州市" (fun _ => .yes) .no = .included := by decide
example : check_69cd73b828e4_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_69cd73b828e4_2 "山东省" "滨州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《滨州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245e85586b3c
原文
第二条　本条例适用于本市行政区域内扬尘污染防治及其监督管理活动。
本条例所称扬尘污染，是指在建设工程施工、建（构）筑物拆除、物料运输与堆存、公共场所和道路保洁、养护绿化、企业生产等活动以及因泥地裸露产生的粉尘颗粒物对大气环境造成的污染。
地域和事项 · 「本条例适用于本市行政区域内扬尘污染防治及其监督管理活动。」
-/
def domain_1135f33da792_2 : Domain := ⟨"山东省", "滨州市", "扬尘污染防治及其监督管理活动", false⟩
def check_1135f33da792_2 := route domain_1135f33da792_2
theorem rule_1135f33da792_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_1135f33da792_2 p c fact other = .included ↔ territory domain_1135f33da792_2 p c ∧
    fact domain_1135f33da792_2.subject = .yes ∧ (domain_1135f33da792_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_1135f33da792_2 p c fact other
example : check_1135f33da792_2 "山东省" "滨州市" (fun _ => .yes) .no = .included := by decide
example : check_1135f33da792_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_1135f33da792_2 "山东省" "滨州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《滨州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163fbe775925987
原文
第二条　本市行政区域内的文明行为促进工作，适用本条例。
地域和事项 · 「本市行政区域内的文明行为促进工作，适用本条例。」
-/
def domain_381d90849260_2 : Domain := ⟨"山东省", "滨州市", "的文明行为促进工作", false⟩
def check_381d90849260_2 := route domain_381d90849260_2
theorem rule_381d90849260_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_381d90849260_2 p c fact other = .included ↔ territory domain_381d90849260_2 p c ∧
    fact domain_381d90849260_2.subject = .yes ∧ (domain_381d90849260_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_381d90849260_2 p c fact other
example : check_381d90849260_2 "山东省" "滨州市" (fun _ => .yes) .no = .included := by decide
example : check_381d90849260_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_381d90849260_2 "山东省" "滨州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《滨州市海岸带生态保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245c74486b2c
原文
第二条　本市行政区域内海岸带的生态保护、利用与管理，适用本条例。
地域和事项 · 「本市行政区域内海岸带的生态保护、利用与管理，适用本条例。」
-/
def domain_f21cdff5701b_2 : Domain := ⟨"山东省", "滨州市", "海岸带的生态保护、利用与管理", false⟩
def check_f21cdff5701b_2 := route domain_f21cdff5701b_2
theorem rule_f21cdff5701b_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f21cdff5701b_2 p c fact other = .included ↔ territory domain_f21cdff5701b_2 p c ∧
    fact domain_f21cdff5701b_2.subject = .yes ∧ (domain_f21cdff5701b_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f21cdff5701b_2 p c fact other
example : check_f21cdff5701b_2 "山东省" "滨州市" (fun _ => .yes) .no = .included := by decide
example : check_f21cdff5701b_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f21cdff5701b_2 "山东省" "滨州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《滨州市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e0754dd6d0280
原文
第十三条　在海洋牧场海域内从事生产经营活动，应当遵守下列规定：
（一）从事海水养殖的，应当科学确定养殖种类和养殖密度，防止造成海洋环境污染；
（二）从事渔业资源捕捞的，应当遵守禁渔期、渔具准入等管理规定，保持生物种群、资源平衡；
（三）从事休闲经营活动的，应当保护渔业资源和生态环境；
（四）法律法规规定的其他要求。
禁止海洋牧场经营者向海洋牧场排放固体垃圾、生活污水、含油污水以及其他污染物。
分项义务 · 「在海洋牧场海域内从事生产经营活动，应当遵守下列规定：」
-/
def check_32e6baa2528e_13 := review .obligation 4
theorem rule_32e6baa2528e_13 (xs : List Item) :
    check_32e6baa2528e_13 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_32e6baa2528e_13 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_32e6baa2528e_13 (List.replicate 4 .yes) = .clear := by decide
example : check_32e6baa2528e_13 (List.replicate 4 .unknown) = .pending := by decide
example : check_32e6baa2528e_13 (List.replicate 3 .no) = .wrongCount := by decide

/- 《滨州市渤海老区革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d36cf706c
原文
第十八条　革命遗址遗迹保护单位保护管理责任人应当履行下列责任：
（一）进行日常保养、维护，保持遗址遗迹整洁；
（二）落实防火、防盗、防水、防虫、防坍塌等安全措施，发现重大安全隐患时，立即向有关部门报告并采取相应的保护措施；
（三）保持遗址遗迹原状，不得损毁或者擅自改建、拆除遗址所依存的建筑物、构筑物以及其他设施；
（四）配合有关部门对遗址遗迹进行日常检查和保护利用；
（五）法律、法规规定的其他保护管理责任。
分项义务 · 「革命遗址遗迹保护单位保护管理责任人应当履行下列责任：」
-/
def check_c429629f25af_18 := review .obligation 5
theorem rule_c429629f25af_18 (xs : List Item) :
    check_c429629f25af_18 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_c429629f25af_18 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_c429629f25af_18 (List.replicate 5 .yes) = .clear := by decide
example : check_c429629f25af_18 (List.replicate 5 .unknown) = .pending := by decide
example : check_c429629f25af_18 (List.replicate 4 .no) = .wrongCount := by decide

/- 《滨州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245d2fa56b34
原文
第二条　本市行政区域内生活垃圾的分类投放、收集、运输、处理以及相关监督管理活动，适用本条例。
本条例所称生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律、行政法规规定视为生活垃圾的固体废物。
地域和事项 · 「本市行政区域内生活垃圾的分类投放、收集、运输、处理以及相关监督管理活动，适用本条例。」
-/
def domain_d22a4a909097_2 : Domain := ⟨"山东省", "滨州市", "生活垃圾的分类投放、收集、运输、处理以及相关监督管理活动", false⟩
def check_d22a4a909097_2 := route domain_d22a4a909097_2
theorem rule_d22a4a909097_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_d22a4a909097_2 p c fact other = .included ↔ territory domain_d22a4a909097_2 p c ∧
    fact domain_d22a4a909097_2.subject = .yes ∧ (domain_d22a4a909097_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_d22a4a909097_2 p c fact other
example : check_d22a4a909097_2 "山东省" "滨州市" (fun _ => .yes) .no = .included := by decide
example : check_d22a4a909097_2 "山东省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_d22a4a909097_2 "山东省" "滨州市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《滨州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245d2fa56b34
原文
第十四条　生活垃圾分类处理单位应当遵守下列规定：
（一）按照国家、省相关标准规范接收、处理生活垃圾，及时处置处理过程中产生的废水、废气、废渣等；
（二）配备符合要求的生活垃圾分类处理设施、设备以及相应管理人员和操作人员，确保设施、设备正常运行；
（三）建立生活垃圾分类处理台账，记录生活垃圾的种类、数量、运输单位等，并定期向所在地市容环境卫生行政主管部门报送相关信息；
（四）不得混合处理生活垃圾，不得接收、处理不具备相关条件的收集、运输单位交付的生活垃圾；
（五）按照国家规定，安装使用监测设备，实时监测污染物的排放情况，将污染物排放数据实时向社会公开。监测设备应当与所在地生态环境主管部门的监控设备联网。
分项义务 · 「生活垃圾分类处理单位应当遵守下列规定：」
-/
def check_d22a4a909097_14 := review .obligation 5
theorem rule_d22a4a909097_14 (xs : List Item) :
    check_d22a4a909097_14 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_d22a4a909097_14 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_d22a4a909097_14 (List.replicate 5 .yes) = .clear := by decide
example : check_d22a4a909097_14 (List.replicate 5 .unknown) = .pending := by decide
example : check_d22a4a909097_14 (List.replicate 4 .no) = .wrongCount := by decide

end LocalLaw.Supplement

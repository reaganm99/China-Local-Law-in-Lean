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

/- 《新余市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299670091070
原文
第十九条　饲养犬只应当遵守下列行为规范：
（一）不得干扰他人正常生活，犬吠影响他人时，应当采取有效措施予以制止；
（二）不得放任、驱使犬只恐吓、伤害他人；
（三）不得污染公共环境、破坏公共设施；
（四）不得占用小区楼道、楼顶、地下车库等建筑物共有部分养犬；
（五）不得虐待、遗弃饲养的犬只；
（六）法律、法规的其他规定。
分项义务 · 「饲养犬只应当遵守下列行为规范：」
-/
def check_c14790ea3bc6_19 := review .obligation 6
theorem rule_c14790ea3bc6_19 (xs : List Item) :
    check_c14790ea3bc6_19 xs = .unmet ↔ xs.length = 6 ∧ Item.no ∈ xs :=
  finding_iff .obligation 6 xs
example : check_c14790ea3bc6_19 (.no :: List.replicate 5 .unknown) = .unmet := by decide
example : check_c14790ea3bc6_19 (List.replicate 6 .yes) = .clear := by decide
example : check_c14790ea3bc6_19 (List.replicate 6 .unknown) = .pending := by decide
example : check_c14790ea3bc6_19 (List.replicate 5 .no) = .wrongCount := by decide

/- 《新余市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299670091070
原文
第二十三条　重点管理区内携带犬只出户的，应当遵守下列规定：
（一）为犬只佩戴犬牌；
（二）用长度1.5米以内的约束犬链（绳）牵领或者装入犬笼；
（三）避让行人；
（四）在楼道、电梯等狭窄空间或者其他拥挤场合，为犬只佩戴嘴套并怀抱犬只或者收紧犬链（绳），或者将犬只装入犬笼；
（五）乘坐出租汽车、网约车时，应当征得驾驶员和同乘人员同意；
（六）及时清理犬只粪便；
（七）法律、法规的其他规定。
分项义务 · 「重点管理区内携带犬只出户的，应当遵守下列规定：」
-/
def check_c14790ea3bc6_23 := review .obligation 7
theorem rule_c14790ea3bc6_23 (xs : List Item) :
    check_c14790ea3bc6_23 xs = .unmet ↔ xs.length = 7 ∧ Item.no ∈ xs :=
  finding_iff .obligation 7 xs
example : check_c14790ea3bc6_23 (.no :: List.replicate 6 .unknown) = .unmet := by decide
example : check_c14790ea3bc6_23 (List.replicate 7 .yes) = .clear := by decide
example : check_c14790ea3bc6_23 (List.replicate 7 .unknown) = .pending := by decide
example : check_c14790ea3bc6_23 (List.replicate 6 .no) = .wrongCount := by decide

/- 《新余市城乡供水一体化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13b7b85a0b77
原文
第十六条　依法取得企业法人资格的供水单位应当遵守下列规定：
（一）建立健全管理维护制度，定期检查、维护供水设施，及时排除安全隐患，保证供水正常；
（二）制定供水安全应急方案；
（三）从事水质净化、水泵运行、水质检测等岗位的人员应当经健康体检和专业培训合格；
（四）供水水质、水量、水压符合国家有关标准；
（五）在供水管网入户处安装经检定合格的计量设施，按照政府核定的价格计量收取水费，提供安全、便捷、高效的水费查询和结算服务；
（六）建立规范的供水档案管理制度，保护用水单位和个人信息；
（七）公开水质检测、水价构成等信息，设立供水服务电话，向社会公布，及时答复、处理、反馈反映的问题，接受社会监督；
（八）接受水行政及发展改革、卫生健康、市场监督管理等有关部门的监督管理；
（九）法律、法规的其他相关规定。
分项义务 · 「依法取得企业法人资格的供水单位应当遵守下列规定：」
-/
def check_869dfc596e89_16 := review .obligation 9
theorem rule_869dfc596e89_16 (xs : List Item) :
    check_869dfc596e89_16 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_869dfc596e89_16 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_869dfc596e89_16 (List.replicate 9 .yes) = .clear := by decide
example : check_869dfc596e89_16 (List.replicate 9 .unknown) = .pending := by decide
example : check_869dfc596e89_16 (List.replicate 8 .no) = .wrongCount := by decide

/- 《新余市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd29ace12f72
原文
第二条　本市行政区域内的文明行为促进工作及其相关活动，适用本条例。
本条例所称文明行为，是指遵守宪法和法律、法规的规定，践行社会主义核心价值观，维护公序良俗，引领社会风尚，推动社会文明进步的行为。
地域和事项 · 「本市行政区域内的文明行为促进工作及其相关活动，适用本条例。」
-/
def domain_67b52c40a270_2 : Domain := ⟨"江西省", "新余市", "的文明行为促进工作及其相关活动", false⟩
def check_67b52c40a270_2 := route domain_67b52c40a270_2
theorem rule_67b52c40a270_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_67b52c40a270_2 p c fact other = .included ↔ territory domain_67b52c40a270_2 p c ∧
    fact domain_67b52c40a270_2.subject = .yes ∧ (domain_67b52c40a270_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_67b52c40a270_2 p c fact other
example : check_67b52c40a270_2 "江西省" "新余市" (fun _ => .yes) .no = .included := by decide
example : check_67b52c40a270_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_67b52c40a270_2 "江西省" "新余市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《新余市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c4c78be712c4
原文
第八条　市、县（区）人民政府爱国卫生运动委员会（以下简称爱卫会）在本级人民政府领导下，负责统筹协调本行政区域内爱国卫生工作，履行下列职责：
（一）宣传贯彻有关爱国卫生工作的法律、法规、规章和政策；
（二）制定本行政区域内爱国卫生工作规划、标准和措施，促进健康新余建设；
（三）组织动员全社会参加爱国卫生活动和开展全民健康教育活动；
（四）指导、检查本行政区域内各单位的爱国卫生工作，对社会卫生状况进行监督、评价；
（五）完成本级人民政府交办的其他爱国卫生工作。
市、县（区）人民政府卫生健康主管部门承担统筹协调本行政区域内爱国卫生日常工作。
分项义务 · 「市、县（区）人民政府爱国卫生运动委员会（以下简称爱卫会）在本级人民政府领导下，负责统筹协调本行政区域内爱国卫生工作，履行下列职责：」
-/
def check_433548f44201_8 := review .obligation 5
theorem rule_433548f44201_8 (xs : List Item) :
    check_433548f44201_8 xs = .unmet ↔ xs.length = 5 ∧ Item.no ∈ xs :=
  finding_iff .obligation 5 xs
example : check_433548f44201_8 (.no :: List.replicate 4 .unknown) = .unmet := by decide
example : check_433548f44201_8 (List.replicate 5 .yes) = .clear := by decide
example : check_433548f44201_8 (List.replicate 5 .unknown) = .pending := by decide
example : check_433548f44201_8 (List.replicate 4 .no) = .wrongCount := by decide

/- 《新余市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657accd0e90c89
原文
第二条　本条例适用于本市行政区域内畜禽养殖污染防治。
地域和事项 · 「本条例适用于本市行政区域内畜禽养殖污染防治。」
-/
def domain_bbfb52fcf1b7_2 : Domain := ⟨"江西省", "新余市", "畜禽养殖污染防治", false⟩
def check_bbfb52fcf1b7_2 := route domain_bbfb52fcf1b7_2
theorem rule_bbfb52fcf1b7_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_bbfb52fcf1b7_2 p c fact other = .included ↔ territory domain_bbfb52fcf1b7_2 p c ∧
    fact domain_bbfb52fcf1b7_2.subject = .yes ∧ (domain_bbfb52fcf1b7_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_bbfb52fcf1b7_2 p c fact other
example : check_bbfb52fcf1b7_2 "江西省" "新余市" (fun _ => .yes) .no = .included := by decide
example : check_bbfb52fcf1b7_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_bbfb52fcf1b7_2 "江西省" "新余市" (fun _ => .unknown) .no = .unconfirmed := by decide

/- 《新余市颐养之家条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f52be348c3fa7
原文
第二条　本市行政区域内颐养之家及其设施的建设、运营与管理，适用本条例。
地域和事项 · 「本市行政区域内颐养之家及其设施的建设、运营与管理，适用本条例。」
-/
def domain_0ea7872f2569_2 : Domain := ⟨"江西省", "新余市", "颐养之家及其设施的建设、运营与管理", false⟩
def check_0ea7872f2569_2 := route domain_0ea7872f2569_2
theorem rule_0ea7872f2569_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_0ea7872f2569_2 p c fact other = .included ↔ territory domain_0ea7872f2569_2 p c ∧
    fact domain_0ea7872f2569_2.subject = .yes ∧ (domain_0ea7872f2569_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_0ea7872f2569_2 p c fact other
example : check_0ea7872f2569_2 "江西省" "新余市" (fun _ => .yes) .no = .included := by decide
example : check_0ea7872f2569_2 "江西省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_0ea7872f2569_2 "江西省" "新余市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement

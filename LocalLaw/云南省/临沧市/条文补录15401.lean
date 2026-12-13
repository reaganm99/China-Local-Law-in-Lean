import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《临沧市古茶树保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2e6591221
原文节选
第十四条（节选）　市、县（区）人民政府应当鼓励和支持古茶树所有者、经营者在栽培型古茶树保护范围内从事下列活动：（一）按技术规范、标准对古茶树进行管护和利用；（二）种植有利于古茶树生长的植物，施用有机肥；（三）美化、净化古茶园园区环境。
连续编号分项核对·列举事项的分项归属
-/
def check_b9e8f28ef4ae_14 : Rule :=
  ⟨"市、县（区）人民政府应当鼓励和支持古茶树所有者、经营者在栽培型古茶树保护范围内从事下列活动：", .candidate, ["按技术规范、标准对古茶树进行管护和利用", "种植有利于古茶树生长的植物，施用有机肥", "美化、净化古茶园园区环境"]⟩
theorem rule_b9e8f28ef4ae_14 (e : Evidence) :
    confirmed check_b9e8f28ef4ae_14 e = true ↔ e.sameCase = true ∧ e.common check_b9e8f28ef4ae_14.head = .yes ∧
      (∃ s ∈ check_b9e8f28ef4ae_14.items, matched check_b9e8f28ef4ae_14 e s = true) ∧
      (requiresAll check_b9e8f28ef4ae_14.mode = true → ∀ s ∈ check_b9e8f28ef4ae_14.items, accounted check_b9e8f28ef4ae_14 e s = true) :=
  confirmed_iff check_b9e8f28ef4ae_14 e
set_option maxRecDepth 4096 in
example : tests check_b9e8f28ef4ae_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《临沧市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5abc07f5349c
原文节选
第十条（节选）　工程建设项目应当安排绿化用地，其绿地率应当符合下列规定：（一）城市新建居住区不低于35%，改建的居住区不低于25%，改建前超过25%的，改建时不低于原有标准；（二）学校、医院、休（疗）养院（所）、机关、团体、公共文化设施等公共管理与公共服务用地不低于35%;（三）公用设施用地不低于30%;（四）道路交通设施、物流仓储用地不低于20%;（五）城市主干道不低于30%，次干道不低于20%;（六）广场用地不低于35%;（七）其他用地绿地率不低于国家和省有关标准。
连续编号分项核对·逐项要求的履行记录
-/
def check_977cd93c1be2_10 : Rule :=
  ⟨"工程建设项目应当安排绿化用地，其绿地率应当符合下列规定：", .duty, ["城市新建居住区不低于35%，改建的居住区不低于25%，改建前超过25%的，改建时不低于原有标准", "学校、医院、休（疗）养院（所）、机关、团体、公共文化设施等公共管理与公共服务用地不低于35%", "公用设施用地不低于30%", "道路交通设施、物流仓储用地不低于20%", "城市主干道不低于30%，次干道不低于20%", "广场用地不低于35%", "其他用地绿地率不低于国家和省有关标准"]⟩
theorem rule_977cd93c1be2_10 (e : Evidence) :
    confirmed check_977cd93c1be2_10 e = true ↔ e.sameCase = true ∧ e.common check_977cd93c1be2_10.head = .yes ∧
      (∃ s ∈ check_977cd93c1be2_10.items, matched check_977cd93c1be2_10 e s = true) ∧
      (requiresAll check_977cd93c1be2_10.mode = true → ∀ s ∈ check_977cd93c1be2_10.items, accounted check_977cd93c1be2_10 e s = true) :=
  confirmed_iff check_977cd93c1be2_10 e
set_option maxRecDepth 4096 in
example : tests check_977cd93c1be2_10 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《临沧市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199c7b693e03766
原文节选
第十九条（节选）　倡导、遵守下列维护校园文明行为规范：（一）学校应当立德树人，培育优良的校风、教风、学风，强化法治宣传教育，防止校园欺凌霸凌和各类伤害事件的发生，建设平安校园；（二）教师应当遵守职业道德，关注学生身心健康，引导学生养成良好行为习惯，维护学生合法权益，不歧视、侮辱、体罚和变相体罚学生，不向学生转嫁个人负面情绪；（三）学生应当遵守学生守则，尊敬师长，助人为乐，不欺凌同学；（四）建立健全家庭、学校、社会协同育人机制，维护校园及其周边安宁，家校之间理性沟通，良性互动，弘扬尊师重教的社会风尚。
连续编号分项核对·列举事项的分项归属
-/
def check_3a5fdf284e94_19 : Rule :=
  ⟨"倡导、遵守下列维护校园文明行为规范：", .candidate, ["学校应当立德树人，培育优良的校风、教风、学风，强化法治宣传教育，防止校园欺凌霸凌和各类伤害事件的发生，建设平安校园", "教师应当遵守职业道德，关注学生身心健康，引导学生养成良好行为习惯，维护学生合法权益，不歧视、侮辱、体罚和变相体罚学生，不向学生转嫁个人负面情绪", "学生应当遵守学生守则，尊敬师长，助人为乐，不欺凌同学", "建立健全家庭、学校、社会协同育人机制，维护校园及其周边安宁，家校之间理性沟通，良性互动，弘扬尊师重教的社会风尚"]⟩
theorem rule_3a5fdf284e94_19 (e : Evidence) :
    confirmed check_3a5fdf284e94_19 e = true ↔ e.sameCase = true ∧ e.common check_3a5fdf284e94_19.head = .yes ∧
      (∃ s ∈ check_3a5fdf284e94_19.items, matched check_3a5fdf284e94_19 e s = true) ∧
      (requiresAll check_3a5fdf284e94_19.mode = true → ∀ s ∈ check_3a5fdf284e94_19.items, accounted check_3a5fdf284e94_19 e s = true) :=
  confirmed_iff check_3a5fdf284e94_19 e
set_option maxRecDepth 4096 in
example : tests check_3a5fdf284e94_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《临沧市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017664625348789a
原文节选
第十八条（节选）　在二级保护区内，除遵守本条例第十七条规定外，还禁止下列行为:（一）设置排污口；（二）新建、改建、扩建排放污染物的建设项目；（三）建设工业固体废物、危险废物集中贮存、利用、处置的设施、场所和生活垃圾填埋场；（四）建设畜禽养殖场、养殖小区；（五）使用农药，丢弃农药、农药包装物或者清洗施药器械；（六）建造坟墓；（七）法律、法规禁止的其他行为。
连续编号分项核对·列举事项的分项归属
-/
def check_4911e91e39dc_18 : Rule :=
  ⟨"在二级保护区内，除遵守本条例第十七条规定外，还禁止下列行为:", .candidate, ["设置排污口", "新建、改建、扩建排放污染物的建设项目", "建设工业固体废物、危险废物集中贮存、利用、处置的设施、场所和生活垃圾填埋场", "建设畜禽养殖场、养殖小区", "使用农药，丢弃农药、农药包装物或者清洗施药器械", "建造坟墓", "法律、法规禁止的其他行为"]⟩
theorem rule_4911e91e39dc_18 (e : Evidence) :
    confirmed check_4911e91e39dc_18 e = true ↔ e.sameCase = true ∧ e.common check_4911e91e39dc_18.head = .yes ∧
      (∃ s ∈ check_4911e91e39dc_18.items, matched check_4911e91e39dc_18 e s = true) ∧
      (requiresAll check_4911e91e39dc_18.mode = true → ∀ s ∈ check_4911e91e39dc_18.items, accounted check_4911e91e39dc_18 e s = true) :=
  confirmed_iff check_4911e91e39dc_18 e
set_option maxRecDepth 4096 in
example : tests check_4911e91e39dc_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement

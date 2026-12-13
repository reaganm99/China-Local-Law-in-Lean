import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《宁波大榭开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ba67e2a1e
原文节选
第二十三条（节选）　开发区内的高新技术企业享受国家和省、市有关鼓励高新技术产业发展的优惠待遇。
特定人享有权益或待遇的条件
-/
def check_aaf19dfc6b17_23 : Rule :=
  ⟨"本条适用范围与共同条件", "开发区内的高新技术企业", "", "国家和省、市有关鼓励高新技术产业发展的优惠待遇", .right⟩
theorem rule_aaf19dfc6b17_23 (e : Evidence) :
    review check_aaf19dfc6b17_23 e = outcome check_aaf19dfc6b17_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_aaf19dfc6b17_23.context = .yes ∧ e.party check_aaf19dfc6b17_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_aaf19dfc6b17_23.action = .yes ∧ qualification check_aaf19dfc6b17_23 e = .yes :=
  review_iff check_aaf19dfc6b17_23 e
example : tests check_aaf19dfc6b17_23 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《宁波市慈城古县城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128080cfe49f8
原文节选
第十五条（节选）　江北区人民政府对慈城古县城内单位和个人所有的历史建筑和传统建筑，在同等条件下享有优先购买权。
特定人享有权益或待遇的条件
-/
def check_8d7238f19493_15 : Rule :=
  ⟨"江北区人民政府对慈城古县城内单位和个人所有的历史建筑和传统建筑，在同等条件下", "本分句依上下文确定的适用主体", "", "优先购买权", .right⟩
theorem rule_8d7238f19493_15 (e : Evidence) :
    review check_8d7238f19493_15 e = outcome check_8d7238f19493_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_8d7238f19493_15.context = .yes ∧ e.party check_8d7238f19493_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_8d7238f19493_15.action = .yes ∧ qualification check_8d7238f19493_15 e = .yes :=
  review_iff check_8d7238f19493_15 e
example : tests check_8d7238f19493_15 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《宁波市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612860044b1f29
原文节选
第十九条（节选）　公共场所经营管理者对违反规定的吸烟行为应当予以制止，任何人均有权要求在禁止吸烟公共场所的吸烟者停止吸烟。
特定人享有权益或待遇的条件
-/
def check_6189c2d16e07_19 : Rule :=
  ⟨"公共场所经营管理者对违反规定的吸烟行为应当予以制止，任何人均", "本分句依上下文确定的适用主体", "", "要求在禁止吸烟公共场所的吸烟者停止吸烟", .right⟩
theorem rule_6189c2d16e07_19 (e : Evidence) :
    review check_6189c2d16e07_19 e = outcome check_6189c2d16e07_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_6189c2d16e07_19.context = .yes ∧ e.party check_6189c2d16e07_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6189c2d16e07_19.action = .yes ∧ qualification check_6189c2d16e07_19 e = .yes :=
  review_iff check_6189c2d16e07_19 e
example : tests check_6189c2d16e07_19 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《宁波市献血条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801731383ea5829d1
原文节选
第二十五条（节选）　其配偶、父母和子女享受第二项规定的待遇，献血量按照捐献一次折合全血八百毫升计算；
特定人享有权益或待遇的条件
-/
def check_34e2718ac47e_25 : Rule :=
  ⟨"其配偶、父母和子女", "本分句依上下文确定的适用主体", "", "第二项规定的待遇，献血量按照捐献一次折合全血八百毫升计算", .right⟩
theorem rule_34e2718ac47e_25 (e : Evidence) :
    review check_34e2718ac47e_25 e = outcome check_34e2718ac47e_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_34e2718ac47e_25.context = .yes ∧ e.party check_34e2718ac47e_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_34e2718ac47e_25.action = .yes ∧ qualification check_34e2718ac47e_25 e = .yes :=
  review_iff check_34e2718ac47e_25 e
example : tests check_34e2718ac47e_25 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《宁波市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e576f4ebe
原文节选
第三十五条（节选）　企业开发节能新技术、进口节能研发用品、购置节能专用设备，依法享受税收优惠。
特定人享有权益或待遇的条件
-/
def check_1787aa1f89ec_35 : Rule :=
  ⟨"企业开发节能新技术、进口节能研发用品、购置节能专用设备，依法", "本分句依上下文确定的适用主体", "", "税收优惠", .right⟩
theorem rule_1787aa1f89ec_35 (e : Evidence) :
    review check_1787aa1f89ec_35 e = outcome check_1787aa1f89ec_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_1787aa1f89ec_35.context = .yes ∧ e.party check_1787aa1f89ec_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_1787aa1f89ec_35.action = .yes ∧ qualification check_1787aa1f89ec_35 e = .yes :=
  review_iff check_1787aa1f89ec_35 e
example : tests check_1787aa1f89ec_35 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement

import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《湖南省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176936c33702390
原文节选
第二十三条（节选）　台湾同胞投资企业或者投资者个人及其随行家属和台湾同胞投资企业中的台湾同胞职工及其随行家属在生产、生活消费或者接受服务等方面，享受当地居民和企业同等待遇。
特定人享有权益或待遇的条件
-/
def check_48b801e6f720_23 : Rule :=
  ⟨"台湾同胞投资企业或者投资者个人及其随行家属和台湾同胞投资企业中的台湾同胞职工及其随行家属在生产、生活消费或者接受服务等方面，", "本分句依上下文确定的适用主体", "", "当地居民和企业同等待遇", .right⟩
theorem rule_48b801e6f720_23 (e : Evidence) :
    review check_48b801e6f720_23 e = outcome check_48b801e6f720_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_48b801e6f720_23.context = .yes ∧ e.party check_48b801e6f720_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_48b801e6f720_23.action = .yes ∧ qualification check_48b801e6f720_23 e = .yes :=
  review_iff check_48b801e6f720_23 e
example : tests check_48b801e6f720_23 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《湖南省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dc6854e35
原文节选
第十七条（节选）　民办学校享受同级同类公办学校基本建设的优惠政策。
特定人享有权益或待遇的条件
-/
def check_72f84cd5052d_17 : Rule :=
  ⟨"本条适用范围与共同条件", "民办学校", "", "同级同类公办学校基本建设的优惠政策", .right⟩
theorem rule_72f84cd5052d_17 (e : Evidence) :
    review check_72f84cd5052d_17 e = outcome check_72f84cd5052d_17.mode true ↔ e.sameEvent = true ∧
    e.applies check_72f84cd5052d_17.context = .yes ∧ e.party check_72f84cd5052d_17.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_72f84cd5052d_17.action = .yes ∧ qualification check_72f84cd5052d_17 e = .yes :=
  review_iff check_72f84cd5052d_17 e
example : tests check_72f84cd5052d_17 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《湖南省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dc6854e35
原文节选
第二十六条（节选）　对乱收费、乱罚款和各种摊派及其他非法增加负担的行为，民办学校有权抵制，并可以向有关部门投诉、举报，或者依法申请行政复议、向人民法院起诉。
特定人享有权益或待遇的条件
-/
def check_72f84cd5052d_26 : Rule :=
  ⟨"对乱收费、乱罚款和各种摊派及其他非法增加负担的行为", "民办学校", "", "抵制", .right⟩
theorem rule_72f84cd5052d_26 (e : Evidence) :
    review check_72f84cd5052d_26 e = outcome check_72f84cd5052d_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_72f84cd5052d_26.context = .yes ∧ e.party check_72f84cd5052d_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_72f84cd5052d_26.action = .yes ∧ qualification check_72f84cd5052d_26 e = .yes :=
  review_iff check_72f84cd5052d_26 e
example : tests check_72f84cd5052d_26 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement

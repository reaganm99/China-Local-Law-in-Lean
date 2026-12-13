import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《福州市城市公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864a98b239a
原文节选
第六条（节选）　游客享有在公园内开展有益身心健康活动的权利，履行爱护公园生态环境、财产的义务。
特定人享有权益或待遇的条件
-/
def check_db2744900f6b_6 : Rule :=
  ⟨"游客", "本分句依上下文确定的适用主体", "", "在公园内开展有益身心健康活动的权利", .right⟩
theorem rule_db2744900f6b_6 (e : Evidence) :
    review check_db2744900f6b_6 e = outcome check_db2744900f6b_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_db2744900f6b_6.context = .yes ∧ e.party check_db2744900f6b_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_db2744900f6b_6.action = .yes ∧ qualification check_db2744900f6b_6 e = .yes :=
  review_iff check_db2744900f6b_6 e
example : tests check_db2744900f6b_6 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《福州市科学技术进步若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805353646d8
原文节选
第二十一条（节选）　经认定的高新技术企业和自主创新产品按国家和省、市有关规定享受信贷、政府采购等优惠待遇；
特定人享有权益或待遇的条件
-/
def check_22c06a0b0122_21 : Rule :=
  ⟨"本条适用范围与共同条件", "经认定的高新技术企业和自主创新产品按国家和省、市有关规定", "", "信贷、政府采购等优惠待遇", .right⟩
theorem rule_22c06a0b0122_21 (e : Evidence) :
    review check_22c06a0b0122_21 e = outcome check_22c06a0b0122_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_22c06a0b0122_21.context = .yes ∧ e.party check_22c06a0b0122_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_22c06a0b0122_21.action = .yes ∧ qualification check_22c06a0b0122_21 e = .yes :=
  review_iff check_22c06a0b0122_21 e
example : tests check_22c06a0b0122_21 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement

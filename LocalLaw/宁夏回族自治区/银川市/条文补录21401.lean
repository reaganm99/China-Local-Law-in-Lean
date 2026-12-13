import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《银川市促进非公有制经济发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821f01963c5
原文节选
第十二条（节选）　非公有制经济组织享有劳动用工权，可自主依法决定用工形式、用工数量。
特定人享有权益或待遇的条件
-/
def check_00995239f6f3_12 : Rule :=
  ⟨"本条适用范围与共同条件", "非公有制经济组织", "", "劳动用工权，可自主依法决定用工形式、用工数量", .right⟩
theorem rule_00995239f6f3_12 (e : Evidence) :
    review check_00995239f6f3_12 e = outcome check_00995239f6f3_12.mode true ↔ e.sameEvent = true ∧
    e.applies check_00995239f6f3_12.context = .yes ∧ e.party check_00995239f6f3_12.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_00995239f6f3_12.action = .yes ∧ qualification check_00995239f6f3_12 e = .yes :=
  review_iff check_00995239f6f3_12 e
example : tests check_00995239f6f3_12 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《银川经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815dfd956a9
原文节选
第十三条（节选）　开发区内的企事业单位享受国家法律、法规规定的优惠政策以及自治区、银川市人民政府和开发区管委会制定的扶持和鼓励政策、措施。
特定人享有权益或待遇的条件
-/
def check_d8d1d272783e_13 : Rule :=
  ⟨"本条适用范围与共同条件", "开发区内的企事业单位", "", "国家法律、法规规定的优惠政策以及自治区、银川市人民政府和开发区管委会制定的扶持和鼓励政策、措施", .right⟩
theorem rule_d8d1d272783e_13 (e : Evidence) :
    review check_d8d1d272783e_13 e = outcome check_d8d1d272783e_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_d8d1d272783e_13.context = .yes ∧ e.party check_d8d1d272783e_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d8d1d272783e_13.action = .yes ∧ qualification check_d8d1d272783e_13 e = .yes :=
  review_iff check_d8d1d272783e_13 e
example : tests check_d8d1d272783e_13 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement

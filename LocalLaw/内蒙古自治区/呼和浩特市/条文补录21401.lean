import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《呼和浩特市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a60c56d4a
原文节选
第九条（节选）　农村贫困残疾人参加新型农村合作医疗保险的个人缴费部分和城镇享受低保的残疾人参加城镇居民基本医疗保险的个人缴费部分由旗县区人民政府从救助资金中一次性足额代缴。
特定人享有权益或待遇的条件
-/
def check_b0f34160bb11_9 : Rule :=
  ⟨"农村贫困残疾人参加新型农村合作医疗保险的个人缴费部分和城镇", "本分句依上下文确定的适用主体", "", "低保的残疾人参加城镇居民基本医疗保险的个人缴费部分由旗县区人民政府从救助资金中一次性足额代缴", .right⟩
theorem rule_b0f34160bb11_9 (e : Evidence) :
    review check_b0f34160bb11_9 e = outcome check_b0f34160bb11_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_b0f34160bb11_9.context = .yes ∧ e.party check_b0f34160bb11_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b0f34160bb11_9.action = .yes ∧ qualification check_b0f34160bb11_9 e = .yes :=
  review_iff check_b0f34160bb11_9 e
example : tests check_b0f34160bb11_9 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement

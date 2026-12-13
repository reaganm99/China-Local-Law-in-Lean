import LocalLaw.ScopedActs

/- 仅核对节选中明示的一项权利、待遇或义务。原文中的主体和前置限定共同确定对象，还要核实法定条件和例外。
待遇以实际享受为行使记录，未使用不表示无权。资格、并列事项、后续处置和执行结果依原文另核。
引用的规范不在这里展开，自动节选待复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《太原市博物馆促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689cd36a21a7d
原文节选
第七条（节选）　国有博物馆和非国有博物馆依法享有同等法律地位。
特定人享有权益或待遇的条件
-/
def check_d61fdf7a08d0_7 : Rule :=
  ⟨"国有博物馆和非国有博物馆依法", "本分句依上下文确定的适用主体", "", "同等法律地位", .right⟩
theorem rule_d61fdf7a08d0_7 (e : Evidence) :
    review check_d61fdf7a08d0_7 e = outcome check_d61fdf7a08d0_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_d61fdf7a08d0_7.context = .yes ∧ e.party check_d61fdf7a08d0_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d61fdf7a08d0_7.action = .yes ∧ qualification check_d61fdf7a08d0_7 e = .yes :=
  review_iff check_d61fdf7a08d0_7 e
example : tests check_d61fdf7a08d0_7 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《太原市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128197cd25a56
原文节选
第二十七条（节选）　再生水用户依法享受国家资源综合利用相关优惠政策。
特定人享有权益或待遇的条件
-/
def check_67c417e9b154_27 : Rule :=
  ⟨"再生水用户依法", "本分句依上下文确定的适用主体", "", "国家资源综合利用相关优惠政策", .right⟩
theorem rule_67c417e9b154_27 (e : Evidence) :
    review check_67c417e9b154_27 e = outcome check_67c417e9b154_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_67c417e9b154_27.context = .yes ∧ e.party check_67c417e9b154_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_67c417e9b154_27.action = .yes ∧ qualification check_67c417e9b154_27 e = .yes :=
  review_iff check_67c417e9b154_27 e
example : tests check_67c417e9b154_27 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《太原市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32
原文节选
第二十三条（节选）　特殊教育教师和手语翻译，享受特殊教育津贴。
特定人享有权益或待遇的条件
-/
def check_5adcd3d18e69_23 : Rule :=
  ⟨"特殊教育教师和手语翻译，", "本分句依上下文确定的适用主体", "", "特殊教育津贴", .right⟩
theorem rule_5adcd3d18e69_23 (e : Evidence) :
    review check_5adcd3d18e69_23 e = outcome check_5adcd3d18e69_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_5adcd3d18e69_23.context = .yes ∧ e.party check_5adcd3d18e69_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5adcd3d18e69_23.action = .yes ∧ qualification check_5adcd3d18e69_23 e = .yes :=
  review_iff check_5adcd3d18e69_23 e
example : tests check_5adcd3d18e69_23 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《太原市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c31d05d52
原文节选
第三十一条（节选）　献血者享有优先用血权利。
特定人享有权益或待遇的条件
-/
def check_0d1e46b165a9_31 : Rule :=
  ⟨"献血者", "本分句依上下文确定的适用主体", "", "优先用血权利", .right⟩
theorem rule_0d1e46b165a9_31 (e : Evidence) :
    review check_0d1e46b165a9_31 e = outcome check_0d1e46b165a9_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_0d1e46b165a9_31.context = .yes ∧ e.party check_0d1e46b165a9_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_0d1e46b165a9_31.action = .yes ∧ qualification check_0d1e46b165a9_31 e = .yes :=
  review_iff check_0d1e46b165a9_31 e
example : tests check_0d1e46b165a9_31 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement

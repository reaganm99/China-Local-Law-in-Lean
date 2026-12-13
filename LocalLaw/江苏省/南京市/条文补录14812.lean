import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《南京市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3c5b204a9
原文节选
第四十一条（节选）　乘客不予配合的，出租汽车驾驶员有权拒绝提供运送服务，乘客应当支付已经产生的费用。
同句分段核对权利与义务
-/
def check_ea838167428b_41 : Rule :=
  ⟨⟨"乘客不予配合的，出租汽车驾驶员", .right, "拒绝提供运送服务"⟩, ⟨"乘客", .duty, "支付已经产生的费用"⟩⟩
theorem rule_ea838167428b_41 (a b : Evidence) :
    review check_ea838167428b_41 a b =
      (interpret check_ea838167428b_41.first.mode .yes, interpret check_ea838167428b_41.second.mode .yes) ↔
      (a.applies check_ea838167428b_41.first = .yes ∧ a.occurrence check_ea838167428b_41.first = .yes) ∧
      (b.applies check_ea838167428b_41.second = .yes ∧ b.occurrence check_ea838167428b_41.second = .yes) :=
  review_iff check_ea838167428b_41 a b
example : tests check_ea838167428b_41 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《南京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc443f7023098
原文节选
第三十八条（节选）　燃气用户整改后向燃气经营者申请恢复用气的，燃气经营者应当及时确认，整改到位的应当恢复供气。
同句分段核对义务与义务
-/
def check_13a148e8e314_38 : Rule :=
  ⟨⟨"燃气用户整改后向燃气经营者申请恢复用气的，燃气经营者", .duty, "及时确认"⟩, ⟨"整改到位的", .duty, "恢复供气"⟩⟩
theorem rule_13a148e8e314_38 (a b : Evidence) :
    review check_13a148e8e314_38 a b =
      (interpret check_13a148e8e314_38.first.mode .yes, interpret check_13a148e8e314_38.second.mode .yes) ↔
      (a.applies check_13a148e8e314_38.first = .yes ∧ a.occurrence check_13a148e8e314_38.first = .yes) ∧
      (b.applies check_13a148e8e314_38.second = .yes ∧ b.occurrence check_13a148e8e314_38.second = .yes) :=
  review_iff check_13a148e8e314_38 a b
example : tests check_13a148e8e314_38 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

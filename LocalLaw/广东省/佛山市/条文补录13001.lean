import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《佛山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4e75c631db4
原文节选
第三十条（节选）　养犬人放弃饲养的犬只，应当送至犬只留检场所，犬只留检场所应当接收，并向养犬人出具接收证明。
同句分段核对义务与义务
-/
def check_f5c7de060190_30 : Rule :=
  ⟨⟨"养犬人放弃饲养的犬只，", .duty, "送至犬只留检场所"⟩, ⟨"犬只留检场所", .duty, "接收，并向养犬人出具接收证明"⟩⟩
theorem rule_f5c7de060190_30 (a b : Evidence) :
    review check_f5c7de060190_30 a b =
      (interpret check_f5c7de060190_30.first.mode .yes, interpret check_f5c7de060190_30.second.mode .yes) ↔
      (a.applies check_f5c7de060190_30.first = .yes ∧ a.occurrence check_f5c7de060190_30.first = .yes) ∧
      (b.applies check_f5c7de060190_30.second = .yes ∧ b.occurrence check_f5c7de060190_30.second = .yes) :=
  review_iff check_f5c7de060190_30 a b
example : tests check_f5c7de060190_30 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

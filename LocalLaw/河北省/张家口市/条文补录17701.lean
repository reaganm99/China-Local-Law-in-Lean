import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《张家口市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc2466ea50b6f
原文节选
第十六条（节选）　市、县级人民政府及有关行业主管部门应当推广工业及非农行业用水的节水先进技术，重点用水单位应当定期开展水平衡测试及水效对标，对超过用水定额标准的用水单位限期实施节水改造；
相邻行为分别核对义务与义务
-/
def check_cbef9b900c60_16 : Rule :=
  ⟨⟨"市、县级人民政府及有关行业主管部门", .duty, "推广工业及非农行业用水的节水先进技术"⟩, ⟨"重点用水单位", .duty, "定期开展水平衡测试及水效对标，对超过用水定额标准的用水单位限期实施节水改造"⟩⟩
theorem rule_cbef9b900c60_16 (a b : Evidence) :
    review check_cbef9b900c60_16 a b =
      (interpret check_cbef9b900c60_16.first.mode .yes, interpret check_cbef9b900c60_16.second.mode .yes) ↔
      (a.applies check_cbef9b900c60_16.first = .yes ∧ a.occurrence check_cbef9b900c60_16.first = .yes) ∧
      (b.applies check_cbef9b900c60_16.second = .yes ∧ b.occurrence check_cbef9b900c60_16.second = .yes) :=
  review_iff check_cbef9b900c60_16 a b
example : tests check_cbef9b900c60_16 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

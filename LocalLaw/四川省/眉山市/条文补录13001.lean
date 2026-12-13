import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文节选
第十九条（节选）　街道两侧及广场周边的商场、个体商铺、餐饮服务场所等应当在市容环境卫生行政主管部门指导下规范开展经营活动，经营、作业或者展示商品不得影响市容和环境卫生。
同句分段核对义务与禁止
-/
def check_97d3876da6a5_19 : Rule :=
  ⟨⟨"街道两侧及广场周边的商场、个体商铺、餐饮服务场所等", .duty, "在市容环境卫生行政主管部门指导下规范开展经营活动"⟩, ⟨"经营、作业或者展示商品", .ban, "影响市容和环境卫生"⟩⟩
theorem rule_97d3876da6a5_19 (a b : Evidence) :
    review check_97d3876da6a5_19 a b =
      (interpret check_97d3876da6a5_19.first.mode .yes, interpret check_97d3876da6a5_19.second.mode .yes) ↔
      (a.applies check_97d3876da6a5_19.first = .yes ∧ a.occurrence check_97d3876da6a5_19.first = .yes) ∧
      (b.applies check_97d3876da6a5_19.second = .yes ∧ b.occurrence check_97d3876da6a5_19.second = .yes) :=
  review_iff check_97d3876da6a5_19 a b
example : tests check_97d3876da6a5_19 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement

import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《黑龙江省公共场所和特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3d925902813
原文节选
第三十条（节选）　人民警察不得参与、变相参与娱乐场所、特种行业经营活动，不得为公共场所、特种行业违法犯罪活动提供庇护。
并列分句核对禁止与禁止
-/
def check_864f6caba34a_30 : Rule :=
  ⟨⟨"人民警察", .ban, "参与、变相参与娱乐场所、特种行业经营活动"⟩, ⟨"", .ban, "为公共场所、特种行业违法犯罪活动提供庇护"⟩⟩
theorem rule_864f6caba34a_30 (a b : Evidence) :
    review check_864f6caba34a_30 a b =
      (interpret check_864f6caba34a_30.first.mode .yes, interpret check_864f6caba34a_30.second.mode .yes) ↔
      (a.applies check_864f6caba34a_30.first = .yes ∧ a.occurrence check_864f6caba34a_30.first = .yes) ∧
      (b.applies check_864f6caba34a_30.second = .yes ∧ b.occurrence check_864f6caba34a_30.second = .yes) :=
  review_iff check_864f6caba34a_30 a b
example : tests check_864f6caba34a_30 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《黑龙江省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495
原文节选
第四十一条（节选）　燃气用户可以自愿投保燃气事故责任保险，任何单位和个人不得强制燃气用户购买。
并列分句核对可选行为与禁止
-/
def check_0a5e361c8c30_41 : Rule :=
  ⟨⟨"燃气用户", .option, "自愿投保燃气事故责任保险"⟩, ⟨"任何单位和个人", .ban, "强制燃气用户购买"⟩⟩
theorem rule_0a5e361c8c30_41 (a b : Evidence) :
    review check_0a5e361c8c30_41 a b =
      (interpret check_0a5e361c8c30_41.first.mode .yes, interpret check_0a5e361c8c30_41.second.mode .yes) ↔
      (a.applies check_0a5e361c8c30_41.first = .yes ∧ a.occurrence check_0a5e361c8c30_41.first = .yes) ∧
      (b.applies check_0a5e361c8c30_41.second = .yes ∧ b.occurrence check_0a5e361c8c30_41.second = .yes) :=
  review_iff check_0a5e361c8c30_41 a b
example : tests check_0a5e361c8c30_41 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

/- 《黑龙江省奶业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb813b041533
原文节选
第三十一条（节选）　未经批准设立奶站、奶点的单位和个人以及新建奶站不符合本条例第二十四条规定建站条件的，不得收购或者销售生牛奶，企业不得收购其销售的生牛奶。
并列分句核对禁止与禁止
-/
def check_0256bb63654b_31 : Rule :=
  ⟨⟨"未经批准设立奶站、奶点的单位和个人以及新建奶站不符合本条例第二十四条规定建站条件的，", .ban, "收购或者销售生牛奶"⟩, ⟨"企业", .ban, "收购其销售的生牛奶"⟩⟩
theorem rule_0256bb63654b_31 (a b : Evidence) :
    review check_0256bb63654b_31 a b =
      (interpret check_0256bb63654b_31.first.mode .yes, interpret check_0256bb63654b_31.second.mode .yes) ↔
      (a.applies check_0256bb63654b_31.first = .yes ∧ a.occurrence check_0256bb63654b_31.first = .yes) ∧
      (b.applies check_0256bb63654b_31.second = .yes ∧ b.occurrence check_0256bb63654b_31.second = .yes) :=
  review_iff check_0256bb63654b_31 a b
example : tests check_0256bb63654b_31 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

end LocalLaw.Supplement

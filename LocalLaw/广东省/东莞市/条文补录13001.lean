import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《东莞市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c1cc78036e
原文节选
第十二条（节选）　新建建（构）筑物或者建筑物外立面改造时需要设置户外广告设施的，建设单位应当将建（构）筑物外立面设计与广告设施位置设计相结合，建设工程设计方案中应当包含建（构）筑物户外广告设施位置。
同句分段核对义务与义务
-/
def check_4e484efeb2e1_12 : Rule :=
  ⟨⟨"新建建（构）筑物或者建筑物外立面改造时需要设置户外广告设施的，建设单位", .duty, "将建（构）筑物外立面设计与广告设施位置设计相结合"⟩, ⟨"建设工程设计方案中", .duty, "包含建（构）筑物户外广告设施位置"⟩⟩
theorem rule_4e484efeb2e1_12 (a b : Evidence) :
    review check_4e484efeb2e1_12 a b =
      (interpret check_4e484efeb2e1_12.first.mode .yes, interpret check_4e484efeb2e1_12.second.mode .yes) ↔
      (a.applies check_4e484efeb2e1_12.first = .yes ∧ a.occurrence check_4e484efeb2e1_12.first = .yes) ∧
      (b.applies check_4e484efeb2e1_12.second = .yes ∧ b.occurrence check_4e484efeb2e1_12.second = .yes) :=
  review_iff check_4e484efeb2e1_12 a b
example : tests check_4e484efeb2e1_12 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

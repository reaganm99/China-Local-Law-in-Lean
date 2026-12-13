import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《朔州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181799df6140179acff5c182001
原文节选
第三十条（节选）　犬只交易应当在人民政府设立的犬只交易市场内进行，不得流动售犬或者占道售犬。
并列分句核对义务与禁止
-/
def check_764cad82d8c7_30 : Rule :=
  ⟨⟨"犬只交易", .duty, "在人民政府设立的犬只交易市场内进行"⟩, ⟨"", .ban, "流动售犬或者占道售犬"⟩⟩
theorem rule_764cad82d8c7_30 (a b : Evidence) :
    review check_764cad82d8c7_30 a b =
      (interpret check_764cad82d8c7_30.first.mode .yes, interpret check_764cad82d8c7_30.second.mode .yes) ↔
      (a.applies check_764cad82d8c7_30.first = .yes ∧ a.occurrence check_764cad82d8c7_30.first = .yes) ∧
      (b.applies check_764cad82d8c7_30.second = .yes ∧ b.occurrence check_764cad82d8c7_30.second = .yes) :=
  review_iff check_764cad82d8c7_30 a b
example : tests check_764cad82d8c7_30 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement

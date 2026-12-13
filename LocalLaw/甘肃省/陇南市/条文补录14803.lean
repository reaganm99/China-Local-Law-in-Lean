import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《陇南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a54b6c9f3cd0
原文节选
第三十六条（节选）　业主应当按照规划许可、房屋权属证书载明的用途使用物业，不得擅自改变物业使用性质。
同句分段核对义务与禁止
-/
def check_7c74d41aef51_36 : Rule :=
  ⟨⟨"业主", .duty, "按照规划许可、房屋权属证书载明的用途使用物业"⟩, ⟨"", .ban, "擅自改变物业使用性质"⟩⟩
theorem rule_7c74d41aef51_36 (a b : Evidence) :
    review check_7c74d41aef51_36 a b =
      (interpret check_7c74d41aef51_36.first.mode .yes, interpret check_7c74d41aef51_36.second.mode .yes) ↔
      (a.applies check_7c74d41aef51_36.first = .yes ∧ a.occurrence check_7c74d41aef51_36.first = .yes) ∧
      (b.applies check_7c74d41aef51_36.second = .yes ∧ b.occurrence check_7c74d41aef51_36.second = .yes) :=
  review_iff check_7c74d41aef51_36 a b
example : tests check_7c74d41aef51_36 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement

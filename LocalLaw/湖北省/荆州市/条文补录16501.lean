import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《荆州市湘鄂西苏区革命遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01774cd714be0048
原文节选
第十六条（节选）　革命遗存应当实行原址保护，任何公民、法人和非法人组织不得损毁或者擅自迁移、拆除。
并列分句核对义务与禁止
-/
def check_cf7f1cc76ff7_16 : Rule :=
  ⟨⟨"革命遗存", .duty, "实行原址保护"⟩, ⟨"任何公民、法人和非法人组织", .ban, "损毁或者擅自迁移、拆除"⟩⟩
theorem rule_cf7f1cc76ff7_16 (a b : Evidence) :
    review check_cf7f1cc76ff7_16 a b =
      (interpret check_cf7f1cc76ff7_16.first.mode .yes, interpret check_cf7f1cc76ff7_16.second.mode .yes) ↔
      (a.applies check_cf7f1cc76ff7_16.first = .yes ∧ a.occurrence check_cf7f1cc76ff7_16.first = .yes) ∧
      (b.applies check_cf7f1cc76ff7_16.second = .yes ∧ b.occurrence check_cf7f1cc76ff7_16.second = .yes) :=
  review_iff check_cf7f1cc76ff7_16 a b
example : tests check_cf7f1cc76ff7_16 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement

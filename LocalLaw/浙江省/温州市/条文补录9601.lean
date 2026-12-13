import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《温州市楠溪江保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06a800b310a27
原文节选
第三条（节选）　楠溪江保护管理活动应当坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则，突出楠溪江山水田园风光特质，传承楠溪江历史文化风貌，促进人与自然和谐共生。
核对同一事项的多项行动记录
-/
def check_081b90d7483a_3 : Rule :=
  ⟨"楠溪江保护管理活动应当", ["坚持预防为主、系统治理、生态优先、绿色发展、公众参与、损害担责的原则", "突出楠溪江山水田园风光特质", "传承楠溪江历史文化风貌", "促进人与自然和谐共生"]⟩
theorem rule_081b90d7483a_3 (e : Evidence) :
    (review check_081b90d7483a_3 e = .supported ↔
      check_081b90d7483a_3.actions ≠ [] ∧ e.scope check_081b90d7483a_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_081b90d7483a_3.actions, e.action s = .yes) ∧
    (review check_081b90d7483a_3 e = .gap ↔
      check_081b90d7483a_3.actions ≠ [] ∧ e.scope check_081b90d7483a_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_081b90d7483a_3.actions, e.action s = .no) :=
  outcomes check_081b90d7483a_3 e
example : tests check_081b90d7483a_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《温州市永嘉昆曲保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905da99e2d5564
原文节选
第四条（节选）　永嘉昆曲保护应当践行社会主义核心价值观，坚持政府主导、社会参与、保护为主、创新融合的原则。
核对同一事项的多项行动记录
-/
def check_322ca1b35b72_4 : Rule :=
  ⟨"永嘉昆曲保护应当", ["践行社会主义核心价值观", "坚持政府主导、社会参与、保护为主、创新融合的原则"]⟩
theorem rule_322ca1b35b72_4 (e : Evidence) :
    (review check_322ca1b35b72_4 e = .supported ↔
      check_322ca1b35b72_4.actions ≠ [] ∧ e.scope check_322ca1b35b72_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_322ca1b35b72_4.actions, e.action s = .yes) ∧
    (review check_322ca1b35b72_4 e = .gap ↔
      check_322ca1b35b72_4.actions ≠ [] ∧ e.scope check_322ca1b35b72_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_322ca1b35b72_4.actions, e.action s = .no) :=
  outcomes check_322ca1b35b72_4 e
example : tests check_322ca1b35b72_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《温州市瓯柑保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b914947d34a32
原文节选
第二十条（节选）　瓯柑良种繁育基地、优质瓯柑生产基地应当设立保护标志，标明认定单位、建设主体等内容，接受社会监督。
核对同一事项的多项行动记录
-/
def check_0c1985eb45d7_20 : Rule :=
  ⟨"瓯柑良种繁育基地、优质瓯柑生产基地应当", ["设立保护标志", "标明认定单位、建设主体等内容", "接受社会监督"]⟩
theorem rule_0c1985eb45d7_20 (e : Evidence) :
    (review check_0c1985eb45d7_20 e = .supported ↔
      check_0c1985eb45d7_20.actions ≠ [] ∧ e.scope check_0c1985eb45d7_20.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0c1985eb45d7_20.actions, e.action s = .yes) ∧
    (review check_0c1985eb45d7_20 e = .gap ↔
      check_0c1985eb45d7_20.actions ≠ [] ∧ e.scope check_0c1985eb45d7_20.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0c1985eb45d7_20.actions, e.action s = .no) :=
  outcomes check_0c1985eb45d7_20 e
example : tests check_0c1985eb45d7_20 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement

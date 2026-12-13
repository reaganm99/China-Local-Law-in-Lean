import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《泰安市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c1b9318e6678
原文节选
第四条（节选）　全社会应当弘扬中华民族养老、敬老、孝老、助老的传统美德，践行社会主义核心价值观，加强养老服务的公益宣传，增强为老服务理念，树立尊重、关心、帮助老年人的社会风尚。
核对同一事项的多项行动记录
-/
def check_640fdb30557a_4 : Rule :=
  ⟨"全社会应当", ["弘扬中华民族养老、敬老、孝老、助老的传统美德", "践行社会主义核心价值观", "加强养老服务的公益宣传", "增强为老服务理念", "树立尊重、关心、帮助老年人的社会风尚"]⟩
theorem rule_640fdb30557a_4 (e : Evidence) :
    (review check_640fdb30557a_4 e = .supported ↔
      check_640fdb30557a_4.actions ≠ [] ∧ e.scope check_640fdb30557a_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_640fdb30557a_4.actions, e.action s = .yes) ∧
    (review check_640fdb30557a_4 e = .gap ↔
      check_640fdb30557a_4.actions ≠ [] ∧ e.scope check_640fdb30557a_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_640fdb30557a_4.actions, e.action s = .no) :=
  outcomes check_640fdb30557a_4 e
example : tests check_640fdb30557a_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《泰安市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d4d74c1f82
原文节选
第三条（节选）　开展志愿服务，应当坚持党的领导、政府推动、社会协同、公众参与，遵循合法、自愿、无偿、平等、诚信、友善的原则。
核对同一事项的多项行动记录
-/
def check_bac16612ad55_3 : Rule :=
  ⟨"开展志愿服务，应当", ["坚持党的领导、政府推动、社会协同、公众参与", "遵循合法、自愿、无偿、平等、诚信、友善的原则"]⟩
theorem rule_bac16612ad55_3 (e : Evidence) :
    (review check_bac16612ad55_3 e = .supported ↔
      check_bac16612ad55_3.actions ≠ [] ∧ e.scope check_bac16612ad55_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_bac16612ad55_3.actions, e.action s = .yes) ∧
    (review check_bac16612ad55_3 e = .gap ↔
      check_bac16612ad55_3.actions ≠ [] ∧ e.scope check_bac16612ad55_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_bac16612ad55_3.actions, e.action s = .no) :=
  outcomes check_bac16612ad55_3 e
example : tests check_bac16612ad55_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《泰安市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24d4d74c1f82
原文节选
第七条（节选）　工会、共产主义青年团、妇女联合会、文学艺术界联合会、社会科学界联合会、科学技术协会、残疾人联合会、归国华侨联合会、红十字会等团体应当发挥各自优势，做好相应的志愿服务工作。
核对同一事项的多项行动记录
-/
def check_bac16612ad55_7 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会、文学艺术界联合会、社会科学界联合会、科学技术协会、残疾人联合会、归国华侨联合会、红十字会等团体应当", ["发挥各自优势", "做好相应的志愿服务工作"]⟩
theorem rule_bac16612ad55_7 (e : Evidence) :
    (review check_bac16612ad55_7 e = .supported ↔
      check_bac16612ad55_7.actions ≠ [] ∧ e.scope check_bac16612ad55_7.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_bac16612ad55_7.actions, e.action s = .yes) ∧
    (review check_bac16612ad55_7 e = .gap ↔
      check_bac16612ad55_7.actions ≠ [] ∧ e.scope check_bac16612ad55_7.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_bac16612ad55_7.actions, e.action s = .no) :=
  outcomes check_bac16612ad55_7 e
example : tests check_bac16612ad55_7 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement

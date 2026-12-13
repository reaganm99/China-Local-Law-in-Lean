import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《陇南市农村留守儿童关爱保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2a216d2e2663
原文节选
第三十三条（节选）　教育部门应当协调解决民政部门临时监护期间留守儿童的就学事宜，及时落实临时就读学校。
核对同一事项的多项行动记录
-/
def check_6181c52bb955_33 : Rule :=
  ⟨"教育部门应当", ["协调解决民政部门临时监护期间留守儿童的就学事宜", "及时落实临时就读学校"]⟩
theorem rule_6181c52bb955_33 (e : Evidence) :
    (review check_6181c52bb955_33 e = .supported ↔
      check_6181c52bb955_33.actions ≠ [] ∧ e.scope check_6181c52bb955_33.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_6181c52bb955_33.actions, e.action s = .yes) ∧
    (review check_6181c52bb955_33 e = .gap ↔
      check_6181c52bb955_33.actions ≠ [] ∧ e.scope check_6181c52bb955_33.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_6181c52bb955_33.actions, e.action s = .no) :=
  outcomes check_6181c52bb955_33 e
example : tests check_6181c52bb955_33 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《陇南市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b502837df4eba
原文节选
第三条（节选）　和美乡村建设应当坚持中国共产党的领导，坚持农业农村优先发展，坚持农民主体地位，坚持人与自然和谐共生，坚持因地制宜、规划先行、循序渐进，坚持改革创新，坚持建管并重、注重长效。
核对同一事项的多项行动记录
-/
def check_a64400ca802b_3 : Rule :=
  ⟨"和美乡村建设应当", ["坚持中国共产党的领导", "坚持农业农村优先发展", "坚持农民主体地位", "坚持人与自然和谐共生", "坚持因地制宜、规划先行、循序渐进", "坚持改革创新", "坚持建管并重、注重长效"]⟩
theorem rule_a64400ca802b_3 (e : Evidence) :
    (review check_a64400ca802b_3 e = .supported ↔
      check_a64400ca802b_3.actions ≠ [] ∧ e.scope check_a64400ca802b_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a64400ca802b_3.actions, e.action s = .yes) ∧
    (review check_a64400ca802b_3 e = .gap ↔
      check_a64400ca802b_3.actions ≠ [] ∧ e.scope check_a64400ca802b_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a64400ca802b_3.actions, e.action s = .no) :=
  outcomes check_a64400ca802b_3 e
example : tests check_a64400ca802b_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《陇南市城乡环境卫生综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a065a2612b0ff2
原文节选
第十四条（节选）　门店招牌、匾额、标识、标牌、灯箱等户外设施应当设置规范，保持内容健康、图案清晰、文字规范、安全牢固、光亮适度。
核对同一事项的多项行动记录
-/
def check_f6fb202c9c35_14 : Rule :=
  ⟨"门店招牌、匾额、标识、标牌、灯箱等户外设施应当", ["设置规范", "保持内容健康、图案清晰、文字规范、安全牢固、光亮适度"]⟩
theorem rule_f6fb202c9c35_14 (e : Evidence) :
    (review check_f6fb202c9c35_14 e = .supported ↔
      check_f6fb202c9c35_14.actions ≠ [] ∧ e.scope check_f6fb202c9c35_14.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f6fb202c9c35_14.actions, e.action s = .yes) ∧
    (review check_f6fb202c9c35_14 e = .gap ↔
      check_f6fb202c9c35_14.actions ≠ [] ∧ e.scope check_f6fb202c9c35_14.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f6fb202c9c35_14.actions, e.action s = .no) :=
  outcomes check_f6fb202c9c35_14 e
example : tests check_f6fb202c9c35_14 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《陇南市武都城区南北两山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcc8a44643a89
原文节选
第八条（节选）　市、武都区人民政府应当组织在武都区的各单位、企业、社会组织和公民开展南北两山义务植树活动，加强爱绿、增绿、护绿的宣传和绿化知识的普及。
核对同一事项的多项行动记录
-/
def check_2147d27e730c_8 : Rule :=
  ⟨"市、武都区人民政府应当", ["组织在武都区的各单位、企业、社会组织和公民开展南北两山义务植树活动", "加强爱绿、增绿、护绿的宣传和绿化知识的普及"]⟩
theorem rule_2147d27e730c_8 (e : Evidence) :
    (review check_2147d27e730c_8 e = .supported ↔
      check_2147d27e730c_8.actions ≠ [] ∧ e.scope check_2147d27e730c_8.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_2147d27e730c_8.actions, e.action s = .yes) ∧
    (review check_2147d27e730c_8 e = .gap ↔
      check_2147d27e730c_8.actions ≠ [] ∧ e.scope check_2147d27e730c_8.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_2147d27e730c_8.actions, e.action s = .no) :=
  outcomes check_2147d27e730c_8 e
example : tests check_2147d27e730c_8 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement

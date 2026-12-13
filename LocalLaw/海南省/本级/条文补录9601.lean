import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《海南省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280081b941d9
原文节选
第二十六条（节选）　完工后，应当及时清理施工现场，保证车辆和行人的安全通行。
核对同一事项的多项行动记录
-/
def check_d41770e9370c_26 : Rule :=
  ⟨"完工后，应当", ["及时清理施工现场", "保证车辆和行人的安全通行"]⟩
theorem rule_d41770e9370c_26 (e : Evidence) :
    (review check_d41770e9370c_26 e = .supported ↔
      check_d41770e9370c_26.actions ≠ [] ∧ e.scope check_d41770e9370c_26.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d41770e9370c_26.actions, e.action s = .yes) ∧
    (review check_d41770e9370c_26 e = .gap ↔
      check_d41770e9370c_26.actions ≠ [] ∧ e.scope check_d41770e9370c_26.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d41770e9370c_26.actions, e.action s = .no) :=
  outcomes check_d41770e9370c_26 e
example : tests check_d41770e9370c_26 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《海南省城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613b2ca9571e
原文节选
第八条（节选）　市政设施养护、维修单位，应当严格执行技术规范，保证养护、维修质量，并接受市政设施行政主管部门的监督检查。
核对同一事项的多项行动记录
-/
def check_814bb514de71_8 : Rule :=
  ⟨"市政设施养护、维修单位，应当", ["严格执行技术规范", "保证养护、维修质量", "并接受市政设施行政主管部门的监督检查"]⟩
theorem rule_814bb514de71_8 (e : Evidence) :
    (review check_814bb514de71_8 e = .supported ↔
      check_814bb514de71_8.actions ≠ [] ∧ e.scope check_814bb514de71_8.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_814bb514de71_8.actions, e.action s = .yes) ∧
    (review check_814bb514de71_8 e = .gap ↔
      check_814bb514de71_8.actions ≠ [] ∧ e.scope check_814bb514de71_8.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_814bb514de71_8.actions, e.action s = .no) :=
  outcomes check_814bb514de71_8 e
example : tests check_814bb514de71_8 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《海南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdae514d74e52
原文节选
第二条（节选）　村民委员会工作坚持中国共产党的领导，村民委员会应当接受中国共产党在农村的基层组织的领导，坚持和发展全过程人民民主，坚持自治、法治、德治相结合。
核对同一事项的多项行动记录
-/
def check_c0a2890281fb_2 : Rule :=
  ⟨"村民委员会工作坚持中国共产党的领导，村民委员会应当", ["接受中国共产党在农村的基层组织的领导", "坚持和发展全过程人民民主", "坚持自治、法治、德治相结合"]⟩
theorem rule_c0a2890281fb_2 (e : Evidence) :
    (review check_c0a2890281fb_2 e = .supported ↔
      check_c0a2890281fb_2.actions ≠ [] ∧ e.scope check_c0a2890281fb_2.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c0a2890281fb_2.actions, e.action s = .yes) ∧
    (review check_c0a2890281fb_2 e = .gap ↔
      check_c0a2890281fb_2.actions ≠ [] ∧ e.scope check_c0a2890281fb_2.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c0a2890281fb_2.actions, e.action s = .no) :=
  outcomes check_c0a2890281fb_2 e
example : tests check_c0a2890281fb_2 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《海南省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee20c92dea
原文节选
第二十七条（节选）　各级人民政府及其有关管理部门，应当指导和支持消费者组织的工作，保障其正常履行职能和必要的经费需要。
核对同一事项的多项行动记录
-/
def check_f748abf5ed92_27 : Rule :=
  ⟨"各级人民政府及其有关管理部门，应当", ["指导和支持消费者组织的工作", "保障其正常履行职能和必要的经费需要"]⟩
theorem rule_f748abf5ed92_27 (e : Evidence) :
    (review check_f748abf5ed92_27 e = .supported ↔
      check_f748abf5ed92_27.actions ≠ [] ∧ e.scope check_f748abf5ed92_27.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f748abf5ed92_27.actions, e.action s = .yes) ∧
    (review check_f748abf5ed92_27 e = .gap ↔
      check_f748abf5ed92_27.actions ≠ [] ∧ e.scope check_f748abf5ed92_27.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f748abf5ed92_27.actions, e.action s = .no) :=
  outcomes check_f748abf5ed92_27 e
example : tests check_f748abf5ed92_27 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《海南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128009c7641fb
原文节选
第三十一条（节选）　家庭应当教育其成员学习法律、遵守法律，处理好家庭成员之间、邻里之间的关系，配合社会、学校加强对其成员的教育。
核对同一事项的多项行动记录
-/
def check_87004d71769d_31 : Rule :=
  ⟨"家庭应当", ["教育其成员学习法律、遵守法律", "处理好家庭成员之间、邻里之间的关系", "配合社会、学校加强对其成员的教育"]⟩
theorem rule_87004d71769d_31 (e : Evidence) :
    (review check_87004d71769d_31 e = .supported ↔
      check_87004d71769d_31.actions ≠ [] ∧ e.scope check_87004d71769d_31.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_87004d71769d_31.actions, e.action s = .yes) ∧
    (review check_87004d71769d_31 e = .gap ↔
      check_87004d71769d_31.actions ≠ [] ∧ e.scope check_87004d71769d_31.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_87004d71769d_31.actions, e.action s = .no) :=
  outcomes check_87004d71769d_31 e
example : tests check_87004d71769d_31 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《海南省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a2f4b4e118ea
原文节选
第四条（节选）　建设和管理自然保护区应当坚持保护优先、自然恢复为主的方针，统筹规划、依法管理、适度利用，妥善处理与当地经济建设和居民生产、生活的关系。
核对同一事项的多项行动记录
-/
def check_91fccf5c65b4_4 : Rule :=
  ⟨"建设和管理自然保护区应当", ["坚持保护优先、自然恢复为主的方针", "统筹规划、依法管理、适度利用", "妥善处理与当地经济建设和居民生产、生活的关系"]⟩
theorem rule_91fccf5c65b4_4 (e : Evidence) :
    (review check_91fccf5c65b4_4 e = .supported ↔
      check_91fccf5c65b4_4.actions ≠ [] ∧ e.scope check_91fccf5c65b4_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_91fccf5c65b4_4.actions, e.action s = .yes) ∧
    (review check_91fccf5c65b4_4 e = .gap ↔
      check_91fccf5c65b4_4.actions ≠ [] ∧ e.scope check_91fccf5c65b4_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_91fccf5c65b4_4.actions, e.action s = .no) :=
  outcomes check_91fccf5c65b4_4 e
example : tests check_91fccf5c65b4_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement

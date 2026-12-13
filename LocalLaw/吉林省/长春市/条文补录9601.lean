import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《长春净月潭风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a400ae96bd5
原文节选
第二十一条（节选）　净月区管委会应当制定净月潭风景区内水体保护制度，明确保护要求，落实保护责任。
核对同一事项的多项行动记录
-/
def check_af72032b615f_21 : Rule :=
  ⟨"净月区管委会应当", ["制定净月潭风景区内水体保护制度", "明确保护要求", "落实保护责任"]⟩
theorem rule_af72032b615f_21 (e : Evidence) :
    (review check_af72032b615f_21 e = .supported ↔
      check_af72032b615f_21.actions ≠ [] ∧ e.scope check_af72032b615f_21.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_af72032b615f_21.actions, e.action s = .yes) ∧
    (review check_af72032b615f_21 e = .gap ↔
      check_af72032b615f_21.actions ≠ [] ∧ e.scope check_af72032b615f_21.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_af72032b615f_21.actions, e.action s = .no) :=
  outcomes check_af72032b615f_21 e
example : tests check_af72032b615f_21 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第三条（节选）　养老服务应当坚持政府主导、社会参与、家庭尽责、市场运作、保障基本、普惠多样的原则，构建居家社区机构相协调、医养康养相结合的养老服务体系，发展养老事业和养老产业。
核对同一事项的多项行动记录
-/
def check_1f7058b70cb9_3 : Rule :=
  ⟨"养老服务应当", ["坚持政府主导、社会参与、家庭尽责、市场运作、保障基本、普惠多样的原则", "构建居家社区机构相协调、医养康养相结合的养老服务体系", "发展养老事业和养老产业"]⟩
theorem rule_1f7058b70cb9_3 (e : Evidence) :
    (review check_1f7058b70cb9_3 e = .supported ↔
      check_1f7058b70cb9_3.actions ≠ [] ∧ e.scope check_1f7058b70cb9_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_1f7058b70cb9_3.actions, e.action s = .yes) ∧
    (review check_1f7058b70cb9_3 e = .gap ↔
      check_1f7058b70cb9_3.actions ≠ [] ∧ e.scope check_1f7058b70cb9_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_1f7058b70cb9_3.actions, e.action s = .no) :=
  outcomes check_1f7058b70cb9_3 e
example : tests check_1f7058b70cb9_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《长春市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a53a017ac6bb4f230e42
原文节选
第四条（节选）　发展学前教育应当坚持公益性和普惠性，坚持政府主导、社会参与、公办民办并举的原则。
核对同一事项的多项行动记录
-/
def check_d9106782bc39_4 : Rule :=
  ⟨"发展学前教育应当", ["坚持公益性和普惠性", "坚持政府主导、社会参与、公办民办并举的原则"]⟩
theorem rule_d9106782bc39_4 (e : Evidence) :
    (review check_d9106782bc39_4 e = .supported ↔
      check_d9106782bc39_4.actions ≠ [] ∧ e.scope check_d9106782bc39_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d9106782bc39_4.actions, e.action s = .yes) ∧
    (review check_d9106782bc39_4 e = .gap ↔
      check_d9106782bc39_4.actions ≠ [] ∧ e.scope check_d9106782bc39_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d9106782bc39_4.actions, e.action s = .no) :=
  outcomes check_d9106782bc39_4 e
example : tests check_d9106782bc39_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《长春市辽河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a3850ec542d
原文节选
第八条（节选）　市、公主岭市生态环境、水行政、规划和自然资源、农业农村等有关部门应当加强与四平市、辽源市同级人民政府有关部门流域保护行政执法协作，定期开展联合执法，并及时通报违法行为处理情况。
核对同一事项的多项行动记录
-/
def check_a5f58f2ad871_8 : Rule :=
  ⟨"市、公主岭市生态环境、水行政、规划和自然资源、农业农村等有关部门应当", ["加强与四平市、辽源市同级人民政府有关部门流域保护行政执法协作", "定期开展联合执法", "并及时通报违法行为处理情况"]⟩
theorem rule_a5f58f2ad871_8 (e : Evidence) :
    (review check_a5f58f2ad871_8 e = .supported ↔
      check_a5f58f2ad871_8.actions ≠ [] ∧ e.scope check_a5f58f2ad871_8.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a5f58f2ad871_8.actions, e.action s = .yes) ∧
    (review check_a5f58f2ad871_8 e = .gap ↔
      check_a5f58f2ad871_8.actions ≠ [] ∧ e.scope check_a5f58f2ad871_8.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a5f58f2ad871_8.actions, e.action s = .no) :=
  outcomes check_a5f58f2ad871_8 e
example : tests check_a5f58f2ad871_8 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《长春汽车经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7f6893883
原文节选
第五条（节选）　汽开区应当加快汽车产业发展，逐步建设成为汽车及零部件的研发、生产、贸易、物流基地和汽车文化、汽车人才的培育基地。
核对同一事项的多项行动记录
-/
def check_9a4f77c01dfc_5 : Rule :=
  ⟨"汽开区应当", ["加快汽车产业发展", "逐步建设成为汽车及零部件的研发、生产、贸易、物流基地和汽车文化、汽车人才的培育基地"]⟩
theorem rule_9a4f77c01dfc_5 (e : Evidence) :
    (review check_9a4f77c01dfc_5 e = .supported ↔
      check_9a4f77c01dfc_5.actions ≠ [] ∧ e.scope check_9a4f77c01dfc_5.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_9a4f77c01dfc_5.actions, e.action s = .yes) ∧
    (review check_9a4f77c01dfc_5 e = .gap ↔
      check_9a4f77c01dfc_5.actions ≠ [] ∧ e.scope check_9a4f77c01dfc_5.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_9a4f77c01dfc_5.actions, e.action s = .no) :=
  outcomes check_9a4f77c01dfc_5 e
example : tests check_9a4f77c01dfc_5 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement

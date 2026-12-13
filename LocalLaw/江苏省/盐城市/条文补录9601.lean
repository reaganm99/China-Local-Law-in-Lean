import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第三条（节选）　养老服务应当坚持政府主导、社会参与、市场运作、统筹发展、保障基本、普惠多样的原则，构建居家社区机构相协调、医养康养相结合的养老服务体系。
核对同一事项的多项行动记录
-/
def check_b2f8fe3a0bd9_3 : Rule :=
  ⟨"养老服务应当", ["坚持政府主导、社会参与、市场运作、统筹发展、保障基本、普惠多样的原则", "构建居家社区机构相协调、医养康养相结合的养老服务体系"]⟩
theorem rule_b2f8fe3a0bd9_3 (e : Evidence) :
    (review check_b2f8fe3a0bd9_3 e = .supported ↔
      check_b2f8fe3a0bd9_3.actions ≠ [] ∧ e.scope check_b2f8fe3a0bd9_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_b2f8fe3a0bd9_3.actions, e.action s = .yes) ∧
    (review check_b2f8fe3a0bd9_3 e = .gap ↔
      check_b2f8fe3a0bd9_3.actions ≠ [] ∧ e.scope check_b2f8fe3a0bd9_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_b2f8fe3a0bd9_3.actions, e.action s = .no) :=
  outcomes check_b2f8fe3a0bd9_3 e
example : tests check_b2f8fe3a0bd9_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第十一条（节选）　全社会应当弘扬中华民族养老、孝老、敬老的传统美德，践行社会主义核心价值观，树立尊重、关心、帮助老年人的社会风尚。
核对同一事项的多项行动记录
-/
def check_b2f8fe3a0bd9_11 : Rule :=
  ⟨"全社会应当", ["弘扬中华民族养老、孝老、敬老的传统美德", "践行社会主义核心价值观", "树立尊重、关心、帮助老年人的社会风尚"]⟩
theorem rule_b2f8fe3a0bd9_11 (e : Evidence) :
    (review check_b2f8fe3a0bd9_11 e = .supported ↔
      check_b2f8fe3a0bd9_11.actions ≠ [] ∧ e.scope check_b2f8fe3a0bd9_11.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_b2f8fe3a0bd9_11.actions, e.action s = .yes) ∧
    (review check_b2f8fe3a0bd9_11 e = .gap ↔
      check_b2f8fe3a0bd9_11.actions ≠ [] ∧ e.scope check_b2f8fe3a0bd9_11.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_b2f8fe3a0bd9_11.actions, e.action s = .no) :=
  outcomes check_b2f8fe3a0bd9_11 e
example : tests check_b2f8fe3a0bd9_11 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第二十一条（节选）　提供智能服务的，应当尊重老年人的习惯和选择权，保留并完善传统服务方式。
核对同一事项的多项行动记录
-/
def check_b2f8fe3a0bd9_21 : Rule :=
  ⟨"提供智能服务的，应当", ["尊重老年人的习惯和选择权", "保留并完善传统服务方式"]⟩
theorem rule_b2f8fe3a0bd9_21 (e : Evidence) :
    (review check_b2f8fe3a0bd9_21 e = .supported ↔
      check_b2f8fe3a0bd9_21.actions ≠ [] ∧ e.scope check_b2f8fe3a0bd9_21.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_b2f8fe3a0bd9_21.actions, e.action s = .yes) ∧
    (review check_b2f8fe3a0bd9_21 e = .gap ↔
      check_b2f8fe3a0bd9_21.actions ≠ [] ∧ e.scope check_b2f8fe3a0bd9_21.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_b2f8fe3a0bd9_21.actions, e.action s = .no) :=
  outcomes check_b2f8fe3a0bd9_21 e
example : tests check_b2f8fe3a0bd9_21 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文节选
第四条（节选）　立法应当坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，推动盐城高质量发展。
核对同一事项的多项行动记录
-/
def check_3cc0e546483a_4 : Rule :=
  ⟨"立法应当", ["坚持以经济建设为中心", "坚持改革开放", "贯彻新发展理念", "推动盐城高质量发展"]⟩
theorem rule_3cc0e546483a_4 (e : Evidence) :
    (review check_3cc0e546483a_4 e = .supported ↔
      check_3cc0e546483a_4.actions ≠ [] ∧ e.scope check_3cc0e546483a_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_3cc0e546483a_4.actions, e.action s = .yes) ∧
    (review check_3cc0e546483a_4 e = .gap ↔
      check_3cc0e546483a_4.actions ≠ [] ∧ e.scope check_3cc0e546483a_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_3cc0e546483a_4.actions, e.action s = .no) :=
  outcomes check_3cc0e546483a_4 e
example : tests check_3cc0e546483a_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《盐城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb74272632c4d
原文节选
第三条（节选）　文明行为促进工作应当坚持党委领导、政府实施、各方协同、社会参与，推进社会公德、职业道德、家庭美德、个人品德建设。
核对同一事项的多项行动记录
-/
def check_cee220edd7db_3 : Rule :=
  ⟨"文明行为促进工作应当", ["坚持党委领导、政府实施、各方协同、社会参与", "推进社会公德、职业道德、家庭美德、个人品德建设"]⟩
theorem rule_cee220edd7db_3 (e : Evidence) :
    (review check_cee220edd7db_3 e = .supported ↔
      check_cee220edd7db_3.actions ≠ [] ∧ e.scope check_cee220edd7db_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_cee220edd7db_3.actions, e.action s = .yes) ∧
    (review check_cee220edd7db_3 e = .gap ↔
      check_cee220edd7db_3.actions ≠ [] ∧ e.scope check_cee220edd7db_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_cee220edd7db_3.actions, e.action s = .no) :=
  outcomes check_cee220edd7db_3 e
example : tests check_cee220edd7db_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《盐城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bb74272632c4d
原文节选
第九条（节选）　家庭应当传承勤俭持家、尊老爱幼、和睦相处、邻里互助等传统美德，培育优良家教家训家风。
核对同一事项的多项行动记录
-/
def check_cee220edd7db_9 : Rule :=
  ⟨"家庭应当", ["传承勤俭持家、尊老爱幼、和睦相处、邻里互助等传统美德", "培育优良家教家训家风"]⟩
theorem rule_cee220edd7db_9 (e : Evidence) :
    (review check_cee220edd7db_9 e = .supported ↔
      check_cee220edd7db_9.actions ≠ [] ∧ e.scope check_cee220edd7db_9.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_cee220edd7db_9.actions, e.action s = .yes) ∧
    (review check_cee220edd7db_9 e = .gap ↔
      check_cee220edd7db_9.actions ≠ [] ∧ e.scope check_cee220edd7db_9.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_cee220edd7db_9.actions, e.action s = .no) :=
  outcomes check_cee220edd7db_9 e
example : tests check_cee220edd7db_9 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《盐城市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b93c77b7bb9
原文节选
第三十五条（节选）　残疾人联合会应当加强与爱心单位、爱心人士合作，引导社会关注，建立健全高效便捷的社会化助残运作模式，营造政府、企业、个人多元主体支持的就业环境。
核对同一事项的多项行动记录
-/
def check_2b8fd40a3316_35 : Rule :=
  ⟨"残疾人联合会应当", ["加强与爱心单位、爱心人士合作", "引导社会关注", "建立健全高效便捷的社会化助残运作模式", "营造政府、企业、个人多元主体支持的就业环境"]⟩
theorem rule_2b8fd40a3316_35 (e : Evidence) :
    (review check_2b8fd40a3316_35 e = .supported ↔
      check_2b8fd40a3316_35.actions ≠ [] ∧ e.scope check_2b8fd40a3316_35.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_2b8fd40a3316_35.actions, e.action s = .yes) ∧
    (review check_2b8fd40a3316_35 e = .gap ↔
      check_2b8fd40a3316_35.actions ≠ [] ∧ e.scope check_2b8fd40a3316_35.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_2b8fd40a3316_35.actions, e.action s = .no) :=
  outcomes check_2b8fd40a3316_35 e
example : tests check_2b8fd40a3316_35 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement

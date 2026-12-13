import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《苏州市中小学生心理健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c9418fd1b3853
原文节选
第四条（节选）　政府、学校、家庭、社会应当树立科学的人才观、成才观、教育观，共同培育学生热爱生活、珍视生命、自尊自信、积极向上的心理品质。
核对同一事项的多项行动记录
-/
def check_fc0418839e1d_4 : Rule :=
  ⟨"政府、学校、家庭、社会应当", ["树立科学的人才观、成才观、教育观", "共同培育学生热爱生活、珍视生命、自尊自信、积极向上的心理品质"]⟩
theorem rule_fc0418839e1d_4 (e : Evidence) :
    (review check_fc0418839e1d_4 e = .supported ↔
      check_fc0418839e1d_4.actions ≠ [] ∧ e.scope check_fc0418839e1d_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_fc0418839e1d_4.actions, e.action s = .yes) ∧
    (review check_fc0418839e1d_4 e = .gap ↔
      check_fc0418839e1d_4.actions ≠ [] ∧ e.scope check_fc0418839e1d_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_fc0418839e1d_4.actions, e.action s = .no) :=
  outcomes check_fc0418839e1d_4 e
example : tests check_fc0418839e1d_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《苏州市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283c3c5a7bac
原文节选
第三条（节选）　地名管理应当坚持尊重当地历史和现状，保持地名相对稳定的原则。
核对同一事项的多项行动记录
-/
def check_6990b51241d3_3 : Rule :=
  ⟨"地名管理应当", ["坚持尊重当地历史和现状", "保持地名相对稳定的原则"]⟩
theorem rule_6990b51241d3_3 (e : Evidence) :
    (review check_6990b51241d3_3 e = .supported ↔
      check_6990b51241d3_3.actions ≠ [] ∧ e.scope check_6990b51241d3_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_6990b51241d3_3.actions, e.action s = .yes) ∧
    (review check_6990b51241d3_3 e = .gap ↔
      check_6990b51241d3_3.actions ≠ [] ∧ e.scope check_6990b51241d3_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_6990b51241d3_3.actions, e.action s = .no) :=
  outcomes check_6990b51241d3_3 e
example : tests check_6990b51241d3_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《苏州市大运河文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186582004a068ff
原文节选
第三条（节选）　大运河文化保护传承利用应当坚持以人民为中心，遵循保护优先、强化传承、合理利用，规划引领、统筹推进、创新发展的原则。
核对同一事项的多项行动记录
-/
def check_f080900bd144_3 : Rule :=
  ⟨"大运河文化保护传承利用应当", ["坚持以人民为中心", "遵循保护优先、强化传承、合理利用", "规划引领、统筹推进、创新发展的原则"]⟩
theorem rule_f080900bd144_3 (e : Evidence) :
    (review check_f080900bd144_3 e = .supported ↔
      check_f080900bd144_3.actions ≠ [] ∧ e.scope check_f080900bd144_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f080900bd144_3.actions, e.action s = .yes) ∧
    (review check_f080900bd144_3 e = .gap ↔
      check_f080900bd144_3.actions ≠ [] ∧ e.scope check_f080900bd144_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f080900bd144_3.actions, e.action s = .no) :=
  outcomes check_f080900bd144_3 e
example : tests check_f080900bd144_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《苏州市市民体育健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128873fb93eb0
原文节选
第十三条（节选）　农村应当发挥村民委员会、基层文化体育组织的作用，开展适合农村特点的体育健身活动。
核对同一事项的多项行动记录
-/
def check_36d476ebea05_13 : Rule :=
  ⟨"农村应当", ["发挥村民委员会、基层文化体育组织的作用", "开展适合农村特点的体育健身活动"]⟩
theorem rule_36d476ebea05_13 (e : Evidence) :
    (review check_36d476ebea05_13 e = .supported ↔
      check_36d476ebea05_13.actions ≠ [] ∧ e.scope check_36d476ebea05_13.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_36d476ebea05_13.actions, e.action s = .yes) ∧
    (review check_36d476ebea05_13 e = .gap ↔
      check_36d476ebea05_13.actions ≠ [] ∧ e.scope check_36d476ebea05_13.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_36d476ebea05_13.actions, e.action s = .no) :=
  outcomes check_36d476ebea05_13 e
example : tests check_36d476ebea05_13 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文节选
第六十一条（节选）　在公共场所为了维护公共安全所必需，安装图像采集、个人身份识别设备的，应当遵守国家有关规定，并设置显著的提示标识。
核对同一事项的多项行动记录
-/
def check_d4fabcc0b2f3_61 : Rule :=
  ⟨"在公共场所为了维护公共安全所必需，安装图像采集、个人身份识别设备的，应当", ["遵守国家有关规定", "并设置显著的提示标识"]⟩
theorem rule_d4fabcc0b2f3_61 (e : Evidence) :
    (review check_d4fabcc0b2f3_61 e = .supported ↔
      check_d4fabcc0b2f3_61.actions ≠ [] ∧ e.scope check_d4fabcc0b2f3_61.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d4fabcc0b2f3_61.actions, e.action s = .yes) ∧
    (review check_d4fabcc0b2f3_61 e = .gap ↔
      check_d4fabcc0b2f3_61.actions ≠ [] ∧ e.scope check_d4fabcc0b2f3_61.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d4fabcc0b2f3_61.actions, e.action s = .no) :=
  outcomes check_d4fabcc0b2f3_61 e
example : tests check_d4fabcc0b2f3_61 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《苏州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f000934b01590
原文节选
第三条（节选）　文明行为促进工作应当弘扬崇文睿智、开放包容、争先创优、和谐致远的苏州精神，全面推进社会公德、职业道德、家庭美德和个人品德建设，巩固文明城市创建成果，建设全国文明典范城市。
核对同一事项的多项行动记录
-/
def check_92cac1c3cecb_3 : Rule :=
  ⟨"文明行为促进工作应当", ["弘扬崇文睿智、开放包容、争先创优、和谐致远的苏州精神", "全面推进社会公德、职业道德、家庭美德和个人品德建设", "巩固文明城市创建成果", "建设全国文明典范城市"]⟩
theorem rule_92cac1c3cecb_3 (e : Evidence) :
    (review check_92cac1c3cecb_3 e = .supported ↔
      check_92cac1c3cecb_3.actions ≠ [] ∧ e.scope check_92cac1c3cecb_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_92cac1c3cecb_3.actions, e.action s = .yes) ∧
    (review check_92cac1c3cecb_3 e = .gap ↔
      check_92cac1c3cecb_3.actions ≠ [] ∧ e.scope check_92cac1c3cecb_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_92cac1c3cecb_3.actions, e.action s = .no) :=
  outcomes check_92cac1c3cecb_3 e
example : tests check_92cac1c3cecb_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第三条（节选）　本市开展科技创新工作，应当坚持面向世界科技前沿、面向经济主战场、面向国家重大需求、面向人民生命健康，坚持科技自立自强，推进产业创新集群融合发展。
核对同一事项的多项行动记录
-/
def check_89dce6e46fe9_3 : Rule :=
  ⟨"本市开展科技创新工作，应当", ["坚持面向世界科技前沿、面向经济主战场、面向国家重大需求、面向人民生命健康", "坚持科技自立自强", "推进产业创新集群融合发展"]⟩
theorem rule_89dce6e46fe9_3 (e : Evidence) :
    (review check_89dce6e46fe9_3 e = .supported ↔
      check_89dce6e46fe9_3.actions ≠ [] ∧ e.scope check_89dce6e46fe9_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_89dce6e46fe9_3.actions, e.action s = .yes) ∧
    (review check_89dce6e46fe9_3 e = .gap ↔
      check_89dce6e46fe9_3.actions ≠ [] ∧ e.scope check_89dce6e46fe9_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_89dce6e46fe9_3.actions, e.action s = .no) :=
  outcomes check_89dce6e46fe9_3 e
example : tests check_89dce6e46fe9_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement

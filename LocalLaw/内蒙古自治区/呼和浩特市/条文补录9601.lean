import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《呼和浩特市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b5823169278c
原文节选
第十八条（节选）　人大代表之家建设单位和召集人应当确保代表之家的日常运转，发挥服务代表、联系群众、学习培训的作用。
核对同一事项的多项行动记录
-/
def check_271db2382d6f_18 : Rule :=
  ⟨"人大代表之家建设单位和召集人应当", ["确保代表之家的日常运转", "发挥服务代表、联系群众、学习培训的作用"]⟩
theorem rule_271db2382d6f_18 (e : Evidence) :
    (review check_271db2382d6f_18 e = .supported ↔
      check_271db2382d6f_18.actions ≠ [] ∧ e.scope check_271db2382d6f_18.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_271db2382d6f_18.actions, e.action s = .yes) ∧
    (review check_271db2382d6f_18 e = .gap ↔
      check_271db2382d6f_18.actions ≠ [] ∧ e.scope check_271db2382d6f_18.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_271db2382d6f_18.actions, e.action s = .no) :=
  outcomes check_271db2382d6f_18 e
example : tests check_271db2382d6f_18 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《呼和浩特市博物馆发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190914495cb0448
原文节选
第四条（节选）　博物馆事业发展应当坚持以人民为中心，坚持以社会主义核心价值观为引领，弘扬中华优秀传统文化，全面提升公共服务能力，推动新时代文博事业高质量发展。
核对同一事项的多项行动记录
-/
def check_088866b86a31_4 : Rule :=
  ⟨"博物馆事业发展应当", ["坚持以人民为中心", "坚持以社会主义核心价值观为引领", "弘扬中华优秀传统文化", "全面提升公共服务能力", "推动新时代文博事业高质量发展"]⟩
theorem rule_088866b86a31_4 (e : Evidence) :
    (review check_088866b86a31_4 e = .supported ↔
      check_088866b86a31_4.actions ≠ [] ∧ e.scope check_088866b86a31_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_088866b86a31_4.actions, e.action s = .yes) ∧
    (review check_088866b86a31_4 e = .gap ↔
      check_088866b86a31_4.actions ≠ [] ∧ e.scope check_088866b86a31_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_088866b86a31_4.actions, e.action s = .no) :=
  outcomes check_088866b86a31_4 e
example : tests check_088866b86a31_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文节选
第二十七条（节选）　市、旗县区人民政府应当健全统一规范、竞争有序的人力资源市场，完善人力资源供需匹配机制，优化公共招聘服务平台，推行岗位征集、信息发布、简历投递、职业指导和智能匹配等公共招聘服务。
核对同一事项的多项行动记录
-/
def check_b867e2a67988_27 : Rule :=
  ⟨"市、旗县区人民政府应当", ["健全统一规范、竞争有序的人力资源市场", "完善人力资源供需匹配机制", "优化公共招聘服务平台", "推行岗位征集、信息发布、简历投递、职业指导和智能匹配等公共招聘服务"]⟩
theorem rule_b867e2a67988_27 (e : Evidence) :
    (review check_b867e2a67988_27 e = .supported ↔
      check_b867e2a67988_27.actions ≠ [] ∧ e.scope check_b867e2a67988_27.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_b867e2a67988_27.actions, e.action s = .yes) ∧
    (review check_b867e2a67988_27 e = .gap ↔
      check_b867e2a67988_27.actions ≠ [] ∧ e.scope check_b867e2a67988_27.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_b867e2a67988_27.actions, e.action s = .no) :=
  outcomes check_b867e2a67988_27 e
example : tests check_b867e2a67988_27 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《呼和浩特市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185424ded0a4dd1
原文节选
第三条（节选）　社会治理应当坚持以人民为中心的发展思想，加强系统治理、依法治理、综合治理、源头治理，完善治理措施，提高治理效能。
核对同一事项的多项行动记录
-/
def check_926fa9078f70_3 : Rule :=
  ⟨"社会治理应当", ["坚持以人民为中心的发展思想", "加强系统治理、依法治理、综合治理、源头治理", "完善治理措施", "提高治理效能"]⟩
theorem rule_926fa9078f70_3 (e : Evidence) :
    (review check_926fa9078f70_3 e = .supported ↔
      check_926fa9078f70_3.actions ≠ [] ∧ e.scope check_926fa9078f70_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_926fa9078f70_3.actions, e.action s = .yes) ∧
    (review check_926fa9078f70_3 e = .gap ↔
      check_926fa9078f70_3.actions ≠ [] ∧ e.scope check_926fa9078f70_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_926fa9078f70_3.actions, e.action s = .no) :=
  outcomes check_926fa9078f70_3 e
example : tests check_926fa9078f70_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《呼和浩特市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185424ded0a4dd1
原文节选
第四条（节选）　社会治理应当坚持和完善党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的社会治理体系，提高社会治理社会化、法治化、智能化、专业化水平。
核对同一事项的多项行动记录
-/
def check_926fa9078f70_4 : Rule :=
  ⟨"社会治理应当", ["坚持和完善党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的社会治理体系", "提高社会治理社会化、法治化、智能化、专业化水平"]⟩
theorem rule_926fa9078f70_4 (e : Evidence) :
    (review check_926fa9078f70_4 e = .supported ↔
      check_926fa9078f70_4.actions ≠ [] ∧ e.scope check_926fa9078f70_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_926fa9078f70_4.actions, e.action s = .yes) ∧
    (review check_926fa9078f70_4 e = .gap ↔
      check_926fa9078f70_4.actions ≠ [] ∧ e.scope check_926fa9078f70_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_926fa9078f70_4.actions, e.action s = .no) :=
  outcomes check_926fa9078f70_4 e
example : tests check_926fa9078f70_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《呼和浩特市耕地污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056be00604074
原文节选
第八条（节选）　市、旗县区人民政府及其有关部门、基层群众性自治组织和新闻媒体应当加强耕地污染防治宣传教育和科学普及，增强公众耕地污染防治意识，引导公众依法参与耕地污染防治工作。
核对同一事项的多项行动记录
-/
def check_869544b9b7d2_8 : Rule :=
  ⟨"市、旗县区人民政府及其有关部门、基层群众性自治组织和新闻媒体应当", ["加强耕地污染防治宣传教育和科学普及", "增强公众耕地污染防治意识", "引导公众依法参与耕地污染防治工作"]⟩
theorem rule_869544b9b7d2_8 (e : Evidence) :
    (review check_869544b9b7d2_8 e = .supported ↔
      check_869544b9b7d2_8.actions ≠ [] ∧ e.scope check_869544b9b7d2_8.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_869544b9b7d2_8.actions, e.action s = .yes) ∧
    (review check_869544b9b7d2_8 e = .gap ↔
      check_869544b9b7d2_8.actions ≠ [] ∧ e.scope check_869544b9b7d2_8.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_869544b9b7d2_8.actions, e.action s = .no) :=
  outcomes check_869544b9b7d2_8 e
example : tests check_869544b9b7d2_8 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《呼和浩特市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018923ab464a274b
原文节选
第三十四条（节选）　街道办事处应当加强与工会、共青团、妇联、残联、文联、工商联等群团组织、辖区企业事业单位和其他社会组织的沟通协调，组织、引导其有序参与辖区有关服务管理活动和社会治理。
核对同一事项的多项行动记录
-/
def check_f0d140b1bfe4_34 : Rule :=
  ⟨"街道办事处应当", ["加强与工会、共青团、妇联、残联、文联、工商联等群团组织、辖区企业事业单位和其他社会组织的沟通协调", "组织、引导其有序参与辖区有关服务管理活动和社会治理"]⟩
theorem rule_f0d140b1bfe4_34 (e : Evidence) :
    (review check_f0d140b1bfe4_34 e = .supported ↔
      check_f0d140b1bfe4_34.actions ≠ [] ∧ e.scope check_f0d140b1bfe4_34.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_f0d140b1bfe4_34.actions, e.action s = .yes) ∧
    (review check_f0d140b1bfe4_34 e = .gap ↔
      check_f0d140b1bfe4_34.actions ≠ [] ∧ e.scope check_f0d140b1bfe4_34.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_f0d140b1bfe4_34.actions, e.action s = .no) :=
  outcomes check_f0d140b1bfe4_34 e
example : tests check_f0d140b1bfe4_34 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《呼和浩特经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197be4a14796ab1
原文节选
第二十六条（节选）　开发区应当坚持绿色发展理念，促进绿色低碳循环发展，发展高效节能节水、先进环保和资源循环利用产业，支持企业开展清洁生产改造和节能节水降碳改造，推广应用先进节水、低碳技术与设备，提升可再生能源建筑应用比例，发展绿色低碳产业，建成生态优先绿色发展示范区。
核对同一事项的多项行动记录
-/
def check_0cf026b22bab_26 : Rule :=
  ⟨"开发区应当", ["坚持绿色发展理念", "促进绿色低碳循环发展", "发展高效节能节水、先进环保和资源循环利用产业", "支持企业开展清洁生产改造和节能节水降碳改造", "推广应用先进节水、低碳技术与设备", "提升可再生能源建筑应用比例", "发展绿色低碳产业", "建成生态优先绿色发展示范区"]⟩
theorem rule_0cf026b22bab_26 (e : Evidence) :
    (review check_0cf026b22bab_26 e = .supported ↔
      check_0cf026b22bab_26.actions ≠ [] ∧ e.scope check_0cf026b22bab_26.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0cf026b22bab_26.actions, e.action s = .yes) ∧
    (review check_0cf026b22bab_26 e = .gap ↔
      check_0cf026b22bab_26.actions ≠ [] ∧ e.scope check_0cf026b22bab_26.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0cf026b22bab_26.actions, e.action s = .no) :=
  outcomes check_0cf026b22bab_26 e
example : tests check_0cf026b22bab_26 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement

import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《贵阳市产业工人队伍服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060d399bd0189
原文节选
第二十三条（节选）　各级人民政府和社会各有关方面应当大力弘扬劳模精神、劳动精神、工匠精神，引导全社会尊重产业工人，营造劳动光荣、技能宝贵、创造伟大的社会氛围。
核对同一事项的多项行动记录
-/
def check_4877aba88b40_23 : Rule :=
  ⟨"各级人民政府和社会各有关方面应当", ["大力弘扬劳模精神、劳动精神、工匠精神", "引导全社会尊重产业工人", "营造劳动光荣、技能宝贵、创造伟大的社会氛围"]⟩
theorem rule_4877aba88b40_23 (e : Evidence) :
    (review check_4877aba88b40_23 e = .supported ↔
      check_4877aba88b40_23.actions ≠ [] ∧ e.scope check_4877aba88b40_23.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_4877aba88b40_23.actions, e.action s = .yes) ∧
    (review check_4877aba88b40_23 e = .gap ↔
      check_4877aba88b40_23.actions ≠ [] ∧ e.scope check_4877aba88b40_23.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_4877aba88b40_23.actions, e.action s = .no) :=
  outcomes check_4877aba88b40_23 e
example : tests check_4877aba88b40_23 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《贵阳市促进旅游业发展办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d20e047661
原文节选
第三条（节选）　旅游资源利用，应当坚持保护第一、合理开发，促进价值提升、实现可持续发展。
核对同一事项的多项行动记录
-/
def check_fbcf66140d21_3 : Rule :=
  ⟨"旅游资源利用，应当", ["坚持保护第一、合理开发", "促进价值提升、实现可持续发展"]⟩
theorem rule_fbcf66140d21_3 (e : Evidence) :
    (review check_fbcf66140d21_3 e = .supported ↔
      check_fbcf66140d21_3.actions ≠ [] ∧ e.scope check_fbcf66140d21_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_fbcf66140d21_3.actions, e.action s = .yes) ∧
    (review check_fbcf66140d21_3 e = .gap ↔
      check_fbcf66140d21_3.actions ≠ [] ∧ e.scope check_fbcf66140d21_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_fbcf66140d21_3.actions, e.action s = .no) :=
  outcomes check_fbcf66140d21_3 e
example : tests check_fbcf66140d21_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《贵阳市南明河保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a8dd278ae29ee
原文节选
第三条（节选）　南明河流域保护应当坚持政府主导、社会参与、生态优先、绿色发展、科学规划、系统治理的原则，正确处理流域保护和经济发展、民生保障、文化传承的关系。
核对同一事项的多项行动记录
-/
def check_2ff558437581_3 : Rule :=
  ⟨"南明河流域保护应当", ["坚持政府主导、社会参与、生态优先、绿色发展、科学规划、系统治理的原则", "正确处理流域保护和经济发展、民生保障、文化传承的关系"]⟩
theorem rule_2ff558437581_3 (e : Evidence) :
    (review check_2ff558437581_3 e = .supported ↔
      check_2ff558437581_3.actions ≠ [] ∧ e.scope check_2ff558437581_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_2ff558437581_3.actions, e.action s = .yes) ∧
    (review check_2ff558437581_3 e = .gap ↔
      check_2ff558437581_3.actions ≠ [] ∧ e.scope check_2ff558437581_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_2ff558437581_3.actions, e.action s = .no) :=
  outcomes check_2ff558437581_3 e
example : tests check_2ff558437581_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《贵阳市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065602dfa6626
原文节选
第五条（节选）　机关、企业事业单位、人民团体和新闻媒体应当加强对生活垃圾分类知识的宣传和普及，引导公众养成生活垃圾分类习惯，推动公众参与生活垃圾分类。
核对同一事项的多项行动记录
-/
def check_2e9920133357_5 : Rule :=
  ⟨"机关、企业事业单位、人民团体和新闻媒体应当", ["加强对生活垃圾分类知识的宣传和普及", "引导公众养成生活垃圾分类习惯", "推动公众参与生活垃圾分类"]⟩
theorem rule_2e9920133357_5 (e : Evidence) :
    (review check_2e9920133357_5 e = .supported ↔
      check_2e9920133357_5.actions ≠ [] ∧ e.scope check_2e9920133357_5.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_2e9920133357_5.actions, e.action s = .yes) ∧
    (review check_2e9920133357_5 e = .gap ↔
      check_2e9920133357_5.actions ≠ [] ∧ e.scope check_2e9920133357_5.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_2e9920133357_5.actions, e.action s = .no) :=
  outcomes check_2e9920133357_5 e
example : tests check_2e9920133357_5 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《贵阳市建设生态文明城市条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655e389b1d8f
原文节选
第四条（节选）　实施生态文明建设，应当坚持节约优先、保护优先、自然恢复为主的方针，遵循以人为本、民生优先、城乡统筹、合理开发、政府主导、全民参与、法治保障的原则。
核对同一事项的多项行动记录
-/
def check_870b444ca203_4 : Rule :=
  ⟨"实施生态文明建设，应当", ["坚持节约优先、保护优先、自然恢复为主的方针", "遵循以人为本、民生优先、城乡统筹、合理开发、政府主导、全民参与、法治保障的原则"]⟩
theorem rule_870b444ca203_4 (e : Evidence) :
    (review check_870b444ca203_4 e = .supported ↔
      check_870b444ca203_4.actions ≠ [] ∧ e.scope check_870b444ca203_4.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_870b444ca203_4.actions, e.action s = .yes) ∧
    (review check_870b444ca203_4 e = .gap ↔
      check_870b444ca203_4.actions ≠ [] ∧ e.scope check_870b444ca203_4.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_870b444ca203_4.actions, e.action s = .no) :=
  outcomes check_870b444ca203_4 e
example : tests check_870b444ca203_4 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《贵阳市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6c3981f0ce1
原文节选
第三十三条（节选）　街道办事处应当加强与工会、共青团、妇联、残联、文联、工商联等群团组织、辖区企事业单位和其他社会组织的沟通协调，组织、引导其有序参与辖区有关服务管理活动和社会治理。
核对同一事项的多项行动记录
-/
def check_84d00649208b_33 : Rule :=
  ⟨"街道办事处应当", ["加强与工会、共青团、妇联、残联、文联、工商联等群团组织、辖区企事业单位和其他社会组织的沟通协调", "组织、引导其有序参与辖区有关服务管理活动和社会治理"]⟩
theorem rule_84d00649208b_33 (e : Evidence) :
    (review check_84d00649208b_33 e = .supported ↔
      check_84d00649208b_33.actions ≠ [] ∧ e.scope check_84d00649208b_33.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_84d00649208b_33.actions, e.action s = .yes) ∧
    (review check_84d00649208b_33 e = .gap ↔
      check_84d00649208b_33.actions ≠ [] ∧ e.scope check_84d00649208b_33.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_84d00649208b_33.actions, e.action s = .no) :=
  outcomes check_84d00649208b_33 e
example : tests check_84d00649208b_33 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《贵阳市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6c3981f0ce1
原文节选
第三十八条（节选）　县级以上人民政府及其有关职能部门对涉及街道的重大决策、重大规划、重大项目，应当保证街道办事处的参与权，听取其意见建议。
核对同一事项的多项行动记录
-/
def check_84d00649208b_38 : Rule :=
  ⟨"县级以上人民政府及其有关职能部门对涉及街道的重大决策、重大规划、重大项目，应当", ["保证街道办事处的参与权", "听取其意见建议"]⟩
theorem rule_84d00649208b_38 (e : Evidence) :
    (review check_84d00649208b_38 e = .supported ↔
      check_84d00649208b_38.actions ≠ [] ∧ e.scope check_84d00649208b_38.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_84d00649208b_38.actions, e.action s = .yes) ∧
    (review check_84d00649208b_38 e = .gap ↔
      check_84d00649208b_38.actions ≠ [] ∧ e.scope check_84d00649208b_38.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_84d00649208b_38.actions, e.action s = .no) :=
  outcomes check_84d00649208b_38 e
example : tests check_84d00649208b_38 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement

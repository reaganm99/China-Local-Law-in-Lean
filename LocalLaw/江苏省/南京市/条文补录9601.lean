import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《南京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c85a6495499
原文节选
第三条（节选）　养老服务应当坚持政府主导、社会参与、市场运作、统筹发展、保障基本、适度普惠的原则，构建居家为基础、社区为依托、机构充分发展、医养有机结合的养老服务体系。
核对同一事项的多项行动记录
-/
def check_bec7f38206cb_3 : Rule :=
  ⟨"养老服务应当", ["坚持政府主导、社会参与、市场运作、统筹发展、保障基本、适度普惠的原则", "构建居家为基础、社区为依托、机构充分发展、医养有机结合的养老服务体系"]⟩
theorem rule_bec7f38206cb_3 (e : Evidence) :
    (review check_bec7f38206cb_3 e = .supported ↔
      check_bec7f38206cb_3.actions ≠ [] ∧ e.scope check_bec7f38206cb_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_bec7f38206cb_3.actions, e.action s = .yes) ∧
    (review check_bec7f38206cb_3 e = .gap ↔
      check_bec7f38206cb_3.actions ≠ [] ∧ e.scope check_bec7f38206cb_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_bec7f38206cb_3.actions, e.action s = .no) :=
  outcomes check_bec7f38206cb_3 e
example : tests check_bec7f38206cb_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文节选
第三条（节选）　国土空间规划工作应当践行新发展理念，坚持以人民为中心，推动国土空间开发保护利用和城市发展更高质量、更有效率、更加公平、更为安全、更可持续。
核对同一事项的多项行动记录
-/
def check_569a40208a01_3 : Rule :=
  ⟨"国土空间规划工作应当", ["践行新发展理念", "坚持以人民为中心", "推动国土空间开发保护利用和城市发展更高质量、更有效率、更加公平、更为安全、更可持续"]⟩
theorem rule_569a40208a01_3 (e : Evidence) :
    (review check_569a40208a01_3 e = .supported ↔
      check_569a40208a01_3.actions ≠ [] ∧ e.scope check_569a40208a01_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_569a40208a01_3.actions, e.action s = .yes) ∧
    (review check_569a40208a01_3 e = .gap ↔
      check_569a40208a01_3.actions ≠ [] ∧ e.scope check_569a40208a01_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_569a40208a01_3.actions, e.action s = .no) :=
  outcomes check_569a40208a01_3 e
example : tests check_569a40208a01_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《南京市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128739641318a
原文节选
第三条（节选）　地名管理应当坚持尊重当地历史和现状，保持地名相对稳定的原则。
核对同一事项的多项行动记录
-/
def check_607306b04582_3 : Rule :=
  ⟨"地名管理应当", ["坚持尊重当地历史和现状", "保持地名相对稳定的原则"]⟩
theorem rule_607306b04582_3 (e : Evidence) :
    (review check_607306b04582_3 e = .supported ↔
      check_607306b04582_3.actions ≠ [] ∧ e.scope check_607306b04582_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_607306b04582_3.actions, e.action s = .yes) ∧
    (review check_607306b04582_3 e = .gap ↔
      check_607306b04582_3.actions ≠ [] ∧ e.scope check_607306b04582_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_607306b04582_3.actions, e.action s = .no) :=
  outcomes check_607306b04582_3 e
example : tests check_607306b04582_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《南京市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc43434d21d07
原文节选
第五十一条（节选）　江北新区应当发挥国家级新区、自贸试验区、苏南国家自主创新示范区优势，强化中试验证和成果转化，构建研发载体、产业需要和创新资源的一体化产业技术创新体系，建设科技成果高效转化示范区。
核对同一事项的多项行动记录
-/
def check_3287e27298cb_51 : Rule :=
  ⟨"江北新区应当", ["发挥国家级新区、自贸试验区、苏南国家自主创新示范区优势", "强化中试验证和成果转化", "构建研发载体、产业需要和创新资源的一体化产业技术创新体系", "建设科技成果高效转化示范区"]⟩
theorem rule_3287e27298cb_51 (e : Evidence) :
    (review check_3287e27298cb_51 e = .supported ↔
      check_3287e27298cb_51.actions ≠ [] ∧ e.scope check_3287e27298cb_51.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_3287e27298cb_51.actions, e.action s = .yes) ∧
    (review check_3287e27298cb_51 e = .gap ↔
      check_3287e27298cb_51.actions ≠ [] ∧ e.scope check_3287e27298cb_51.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_3287e27298cb_51.actions, e.action s = .no) :=
  outcomes check_3287e27298cb_51 e
example : tests check_3287e27298cb_51 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement

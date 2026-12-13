import LocalLaw.ActionRows

/- 按同一义务词后列出的行动分句核对记录。外部需先确认这些分句均适用、具有共同主体和事项，
并按完整分句核准其内部的条件、目标和行为。无法确认共同适用性时留待核实。
只汇总列出行动的记录，缺项指有明确反证，不能直接据此认定违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRows
open LocalLaw.Conditional (Fact)

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第三十二条（节选）　自贸试验区应当提升集群创新能力、培育集群发展主体、推动集群绿色发展、壮大集群平台经济、增强集群集聚能力、深化集群开放合作、提升要素服务水平，增强引进外资的水平和质量，建设国家重要先进制造业高地。
核对同一事项的多项行动记录
-/
def check_d2f6b02d9abf_32 : Rule :=
  ⟨"自贸试验区应当", ["提升集群创新能力、培育集群发展主体、推动集群绿色发展、壮大集群平台经济、增强集群集聚能力、深化集群开放合作、提升要素服务水平", "增强引进外资的水平和质量", "建设国家重要先进制造业高地"]⟩
theorem rule_d2f6b02d9abf_32 (e : Evidence) :
    (review check_d2f6b02d9abf_32 e = .supported ↔
      check_d2f6b02d9abf_32.actions ≠ [] ∧ e.scope check_d2f6b02d9abf_32.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d2f6b02d9abf_32.actions, e.action s = .yes) ∧
    (review check_d2f6b02d9abf_32 e = .gap ↔
      check_d2f6b02d9abf_32.actions ≠ [] ∧ e.scope check_d2f6b02d9abf_32.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d2f6b02d9abf_32.actions, e.action s = .no) :=
  outcomes check_d2f6b02d9abf_32 e
set_option maxRecDepth 2048 in
example : tests check_d2f6b02d9abf_32 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《湖南省促进油茶产业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c7ad429016ab8
原文节选
第十条（节选）　县级以上人民政府及其有关部门应当支持油茶生产经营者开展林地流转，发展油茶适度规模经营。
核对同一事项的多项行动记录
-/
def check_0fc39a930393_10 : Rule :=
  ⟨"县级以上人民政府及其有关部门应当", ["支持油茶生产经营者开展林地流转", "发展油茶适度规模经营"]⟩
theorem rule_0fc39a930393_10 (e : Evidence) :
    (review check_0fc39a930393_10 e = .supported ↔
      check_0fc39a930393_10.actions ≠ [] ∧ e.scope check_0fc39a930393_10.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_0fc39a930393_10.actions, e.action s = .yes) ∧
    (review check_0fc39a930393_10 e = .gap ↔
      check_0fc39a930393_10.actions ≠ [] ∧ e.scope check_0fc39a930393_10.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_0fc39a930393_10.actions, e.action s = .no) :=
  outcomes check_0fc39a930393_10 e
example : tests check_0fc39a930393_10 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《湖南省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b46bc4fb52459
原文节选
第三条（节选）　人大街道工委应当坚持中国共产党的领导，坚持以人民为中心，坚持和发展全过程人民民主，坚持依法履行职责。
核对同一事项的多项行动记录
-/
def check_40e638a27259_3 : Rule :=
  ⟨"人大街道工委应当", ["坚持中国共产党的领导", "坚持以人民为中心", "坚持和发展全过程人民民主", "坚持依法履行职责"]⟩
theorem rule_40e638a27259_3 (e : Evidence) :
    (review check_40e638a27259_3 e = .supported ↔
      check_40e638a27259_3.actions ≠ [] ∧ e.scope check_40e638a27259_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_40e638a27259_3.actions, e.action s = .yes) ∧
    (review check_40e638a27259_3 e = .gap ↔
      check_40e638a27259_3.actions ≠ [] ∧ e.scope check_40e638a27259_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_40e638a27259_3.actions, e.action s = .no) :=
  outcomes check_40e638a27259_3 e
example : tests check_40e638a27259_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《湖南省实施《中华人民共和国清洁生产促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1a842ea3f28
原文节选
第十八条（节选）　勘查、采选矿产资源，应当统筹规划，制定和实施清洁生产措施，改进勘查、采选方法和工艺技术，加强采选矿产生的废水治理和尾矿管理，提高资源综合利用水平。
核对同一事项的多项行动记录
-/
def check_60933b87521f_18 : Rule :=
  ⟨"勘查、采选矿产资源，应当", ["统筹规划", "制定和实施清洁生产措施", "改进勘查、采选方法和工艺技术", "加强采选矿产生的废水治理和尾矿管理", "提高资源综合利用水平"]⟩
theorem rule_60933b87521f_18 (e : Evidence) :
    (review check_60933b87521f_18 e = .supported ↔
      check_60933b87521f_18.actions ≠ [] ∧ e.scope check_60933b87521f_18.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_60933b87521f_18.actions, e.action s = .yes) ∧
    (review check_60933b87521f_18 e = .gap ↔
      check_60933b87521f_18.actions ≠ [] ∧ e.scope check_60933b87521f_18.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_60933b87521f_18.actions, e.action s = .no) :=
  outcomes check_60933b87521f_18 e
example : tests check_60933b87521f_18 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《湖南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178246ce1723d1e
原文节选
第三条（节选）　家庭教育应当坚持立德树人、为国育才，遵循未成年人身心发展规律，尊重未成年人人格尊严，保障未成年人合法权益。
核对同一事项的多项行动记录
-/
def check_1a7c0d9fe3ff_3 : Rule :=
  ⟨"家庭教育应当", ["坚持立德树人、为国育才", "遵循未成年人身心发展规律", "尊重未成年人人格尊严", "保障未成年人合法权益"]⟩
theorem rule_1a7c0d9fe3ff_3 (e : Evidence) :
    (review check_1a7c0d9fe3ff_3 e = .supported ↔
      check_1a7c0d9fe3ff_3.actions ≠ [] ∧ e.scope check_1a7c0d9fe3ff_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_1a7c0d9fe3ff_3.actions, e.action s = .yes) ∧
    (review check_1a7c0d9fe3ff_3 e = .gap ↔
      check_1a7c0d9fe3ff_3.actions ≠ [] ∧ e.scope check_1a7c0d9fe3ff_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_1a7c0d9fe3ff_3.actions, e.action s = .no) :=
  outcomes check_1a7c0d9fe3ff_3 e
example : tests check_1a7c0d9fe3ff_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《湖南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05be7d71c5921
原文节选
第二十四条（节选）　使用生活污水处理装置、油水分离器、压载水处理系统等污染防治设施的船舶，应当加强设施维护保养，保证污染物达标排放。
核对同一事项的多项行动记录
-/
def check_dae270e2313d_24 : Rule :=
  ⟨"使用生活污水处理装置、油水分离器、压载水处理系统等污染防治设施的船舶，应当", ["加强设施维护保养", "保证污染物达标排放"]⟩
theorem rule_dae270e2313d_24 (e : Evidence) :
    (review check_dae270e2313d_24 e = .supported ↔
      check_dae270e2313d_24.actions ≠ [] ∧ e.scope check_dae270e2313d_24.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_dae270e2313d_24.actions, e.action s = .yes) ∧
    (review check_dae270e2313d_24 e = .gap ↔
      check_dae270e2313d_24.actions ≠ [] ∧ e.scope check_dae270e2313d_24.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_dae270e2313d_24.actions, e.action s = .no) :=
  outcomes check_dae270e2313d_24 e
example : tests check_dae270e2313d_24 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《湖南省社区治理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8346aab170f
原文节选
第一条（节选）　社区治理应当坚持中国共产党的领导，坚持以人民为中心，坚持以居民自治为基础，坚持自治、法治、德治相结合，坚持系统治理、依法治理、综合治理、源头治理，提高社区治理的社会化、法治化、智能化、专业化水平。
核对同一事项的多项行动记录
-/
def check_e4aae208fec7_1 : Rule :=
  ⟨"社区治理应当", ["坚持中国共产党的领导", "坚持以人民为中心", "坚持以居民自治为基础", "坚持自治、法治、德治相结合", "坚持系统治理、依法治理、综合治理、源头治理", "提高社区治理的社会化、法治化、智能化、专业化水平"]⟩
theorem rule_e4aae208fec7_1 (e : Evidence) :
    (review check_e4aae208fec7_1 e = .supported ↔
      check_e4aae208fec7_1.actions ≠ [] ∧ e.scope check_e4aae208fec7_1.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_e4aae208fec7_1.actions, e.action s = .yes) ∧
    (review check_e4aae208fec7_1 e = .gap ↔
      check_e4aae208fec7_1.actions ≠ [] ∧ e.scope check_e4aae208fec7_1.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_e4aae208fec7_1.actions, e.action s = .no) :=
  outcomes check_e4aae208fec7_1 e
example : tests check_e4aae208fec7_1 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《湖南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05c1033336969
原文节选
第二条（节选）　铁路安全管理应当坚持生命至上、安全第一、预防为主、综合治理的方针，建立健全铁路运输企业负责、铁路监督管理机构监督、政府统筹和社会参与的工作机制。
核对同一事项的多项行动记录
-/
def check_ae299a7a036a_2 : Rule :=
  ⟨"铁路安全管理应当", ["坚持生命至上、安全第一、预防为主、综合治理的方针", "建立健全铁路运输企业负责、铁路监督管理机构监督、政府统筹和社会参与的工作机制"]⟩
theorem rule_ae299a7a036a_2 (e : Evidence) :
    (review check_ae299a7a036a_2 e = .supported ↔
      check_ae299a7a036a_2.actions ≠ [] ∧ e.scope check_ae299a7a036a_2.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_ae299a7a036a_2.actions, e.action s = .yes) ∧
    (review check_ae299a7a036a_2 e = .gap ↔
      check_ae299a7a036a_2.actions ≠ [] ∧ e.scope check_ae299a7a036a_2.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_ae299a7a036a_2.actions, e.action s = .no) :=
  outcomes check_ae299a7a036a_2 e
example : tests check_ae299a7a036a_2 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《湖南省长株潭生态绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba018ff1fdcd9f3065
原文节选
第八条（节选）　在绿心应当坚持山水林田湖草沙一体化保护和系统治理，构建从山林到河湖的保护治理大格局。
核对同一事项的多项行动记录
-/
def check_a82c2c0dc2e1_8 : Rule :=
  ⟨"在绿心应当", ["坚持山水林田湖草沙一体化保护和系统治理", "构建从山林到河湖的保护治理大格局"]⟩
theorem rule_a82c2c0dc2e1_8 (e : Evidence) :
    (review check_a82c2c0dc2e1_8 e = .supported ↔
      check_a82c2c0dc2e1_8.actions ≠ [] ∧ e.scope check_a82c2c0dc2e1_8.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_a82c2c0dc2e1_8.actions, e.action s = .yes) ∧
    (review check_a82c2c0dc2e1_8 e = .gap ↔
      check_a82c2c0dc2e1_8.actions ≠ [] ∧ e.scope check_a82c2c0dc2e1_8.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_a82c2c0dc2e1_8.actions, e.action s = .no) :=
  outcomes check_a82c2c0dc2e1_8 e
example : tests check_a82c2c0dc2e1_8 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

/- 《湖南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f03550d967930
原文节选
第三条（节选）　高速公路发展应当坚持以人民为中心，统筹发展和安全，建设安全、便捷、高效、绿色、经济、包容、韧性的可持续高速公路体系。
核对同一事项的多项行动记录
-/
def check_d85874de50f2_3 : Rule :=
  ⟨"高速公路发展应当", ["坚持以人民为中心", "统筹发展和安全", "建设安全、便捷、高效、绿色、经济、包容、韧性的可持续高速公路体系"]⟩
theorem rule_d85874de50f2_3 (e : Evidence) :
    (review check_d85874de50f2_3 e = .supported ↔
      check_d85874de50f2_3.actions ≠ [] ∧ e.scope check_d85874de50f2_3.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_d85874de50f2_3.actions, e.action s = .yes) ∧
    (review check_d85874de50f2_3 e = .gap ↔
      check_d85874de50f2_3.actions ≠ [] ∧ e.scope check_d85874de50f2_3.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_d85874de50f2_3.actions, e.action s = .no) :=
  outcomes check_d85874de50f2_3 e
example : tests check_d85874de50f2_3 =
    [.outside, .pending, .unrelated, .pending, .supported, .gap, .pending, .gap,
     .gap, .pending, .pending, .gap, .gap, .empty] := by rfl

end LocalLaw.Supplement

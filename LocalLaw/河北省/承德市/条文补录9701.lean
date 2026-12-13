import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《承德市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019631fec8975f4e
原文节选
第十五条（节选）　乡村民宿发展应当坚持特色化、个性化和差异化，突出地域文化，将自然景观、生态资源、生产生活和当地的历史文化、风土人情融入民宿设计，满足游客多元化、体验式需求。
应为事项正反记录核对
-/
def check_3a90b009dca9_15 : Rule :=
  ⟨"乡村民宿发展", .duty, "坚持特色化、个性化和差异化，突出地域文化，将自然景观、生态资源、生产生活和当地的历史文化、风土人情融入民宿设计，满足游客多元化、体验式需求"⟩
theorem rule_3a90b009dca9_15 (e : Evidence) :
    (review check_3a90b009dca9_15 e = present check_3a90b009dca9_15.mode ↔ eligible check_3a90b009dca9_15 e ∧
      e.confirms check_3a90b009dca9_15.conduct = .yes ∧ e.refutes check_3a90b009dca9_15.conduct = .no) ∧
    (review check_3a90b009dca9_15 e = absent check_3a90b009dca9_15.mode ↔ eligible check_3a90b009dca9_15 e ∧
      e.confirms check_3a90b009dca9_15.conduct = .no ∧ e.refutes check_3a90b009dca9_15.conduct = .yes) ∧
    (review check_3a90b009dca9_15 e = .conflict ↔ eligible check_3a90b009dca9_15 e ∧
      e.confirms check_3a90b009dca9_15.conduct = .yes ∧ e.refutes check_3a90b009dca9_15.conduct = .yes) :=
  outcomes check_3a90b009dca9_15 e
example : tests check_3a90b009dca9_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《承德市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b72d1dd750a5
原文节选
第九条（节选）　改造供热设施应当保证建筑安全完整、美观舒适。
应为事项正反记录核对
-/
def check_8bd86154a2e1_9 : Rule :=
  ⟨"改造供热设施", .duty, "保证建筑安全完整、美观舒适"⟩
theorem rule_8bd86154a2e1_9 (e : Evidence) :
    (review check_8bd86154a2e1_9 e = present check_8bd86154a2e1_9.mode ↔ eligible check_8bd86154a2e1_9 e ∧
      e.confirms check_8bd86154a2e1_9.conduct = .yes ∧ e.refutes check_8bd86154a2e1_9.conduct = .no) ∧
    (review check_8bd86154a2e1_9 e = absent check_8bd86154a2e1_9.mode ↔ eligible check_8bd86154a2e1_9 e ∧
      e.confirms check_8bd86154a2e1_9.conduct = .no ∧ e.refutes check_8bd86154a2e1_9.conduct = .yes) ∧
    (review check_8bd86154a2e1_9 e = .conflict ↔ eligible check_8bd86154a2e1_9 e ∧
      e.confirms check_8bd86154a2e1_9.conduct = .yes ∧ e.refutes check_8bd86154a2e1_9.conduct = .yes) :=
  outcomes check_8bd86154a2e1_9 e
example : tests check_8bd86154a2e1_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《承德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0e5f5534797
原文节选
第十七条（节选）　户外广告设施应当符合城市容貌标准和技术规范。
应为事项正反记录核对
-/
def check_08bf0beaa2b4_17 : Rule :=
  ⟨"户外广告设施", .duty, "符合城市容貌标准和技术规范"⟩
theorem rule_08bf0beaa2b4_17 (e : Evidence) :
    (review check_08bf0beaa2b4_17 e = present check_08bf0beaa2b4_17.mode ↔ eligible check_08bf0beaa2b4_17 e ∧
      e.confirms check_08bf0beaa2b4_17.conduct = .yes ∧ e.refutes check_08bf0beaa2b4_17.conduct = .no) ∧
    (review check_08bf0beaa2b4_17 e = absent check_08bf0beaa2b4_17.mode ↔ eligible check_08bf0beaa2b4_17 e ∧
      e.confirms check_08bf0beaa2b4_17.conduct = .no ∧ e.refutes check_08bf0beaa2b4_17.conduct = .yes) ∧
    (review check_08bf0beaa2b4_17 e = .conflict ↔ eligible check_08bf0beaa2b4_17 e ∧
      e.confirms check_08bf0beaa2b4_17.conduct = .yes ∧ e.refutes check_08bf0beaa2b4_17.conduct = .yes) :=
  outcomes check_08bf0beaa2b4_17 e
example : tests check_08bf0beaa2b4_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《承德市城镇住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315f972b52a85
原文节选
第二十九条（节选）　业主、物业使用人应当遵守法律法规的规定以及管理规约的约定，按照规划用途安全、合理使用物业。
应为事项正反记录核对
-/
def check_cde8c0d8a177_29 : Rule :=
  ⟨"业主、物业使用人", .duty, "遵守法律法规的规定以及管理规约的约定，按照规划用途安全、合理使用物业"⟩
theorem rule_cde8c0d8a177_29 (e : Evidence) :
    (review check_cde8c0d8a177_29 e = present check_cde8c0d8a177_29.mode ↔ eligible check_cde8c0d8a177_29 e ∧
      e.confirms check_cde8c0d8a177_29.conduct = .yes ∧ e.refutes check_cde8c0d8a177_29.conduct = .no) ∧
    (review check_cde8c0d8a177_29 e = absent check_cde8c0d8a177_29.mode ↔ eligible check_cde8c0d8a177_29 e ∧
      e.confirms check_cde8c0d8a177_29.conduct = .no ∧ e.refutes check_cde8c0d8a177_29.conduct = .yes) ∧
    (review check_cde8c0d8a177_29 e = .conflict ↔ eligible check_cde8c0d8a177_29 e ∧
      e.confirms check_cde8c0d8a177_29.conduct = .yes ∧ e.refutes check_cde8c0d8a177_29.conduct = .yes) :=
  outcomes check_cde8c0d8a177_29 e
example : tests check_cde8c0d8a177_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《承德市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019034a5755f34eb
原文节选
第四条（节选）　居家养老服务应当以居住在家老年人的服务需求为导向，坚持政府主导、保障基本、社会参与、市场运作、自愿选择、就近便利的原则。
应为事项正反记录核对
-/
def check_20d0fb88607a_4 : Rule :=
  ⟨"居家养老服务", .duty, "以居住在家老年人的服务需求为导向，坚持政府主导、保障基本、社会参与、市场运作、自愿选择、就近便利的原则"⟩
theorem rule_20d0fb88607a_4 (e : Evidence) :
    (review check_20d0fb88607a_4 e = present check_20d0fb88607a_4.mode ↔ eligible check_20d0fb88607a_4 e ∧
      e.confirms check_20d0fb88607a_4.conduct = .yes ∧ e.refutes check_20d0fb88607a_4.conduct = .no) ∧
    (review check_20d0fb88607a_4 e = absent check_20d0fb88607a_4.mode ↔ eligible check_20d0fb88607a_4 e ∧
      e.confirms check_20d0fb88607a_4.conduct = .no ∧ e.refutes check_20d0fb88607a_4.conduct = .yes) ∧
    (review check_20d0fb88607a_4 e = .conflict ↔ eligible check_20d0fb88607a_4 e ∧
      e.confirms check_20d0fb88607a_4.conduct = .yes ∧ e.refutes check_20d0fb88607a_4.conduct = .yes) :=
  outcomes check_20d0fb88607a_4 e
example : tests check_20d0fb88607a_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《承德市村容村貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176991500291e3c
原文节选
第十条（节选）　村庄规划应当充分体现山区乡土特色和承德地域民族特点。
应为事项正反记录核对
-/
def check_463ffca66613_10 : Rule :=
  ⟨"村庄规划", .duty, "充分体现山区乡土特色和承德地域民族特点"⟩
theorem rule_463ffca66613_10 (e : Evidence) :
    (review check_463ffca66613_10 e = present check_463ffca66613_10.mode ↔ eligible check_463ffca66613_10 e ∧
      e.confirms check_463ffca66613_10.conduct = .yes ∧ e.refutes check_463ffca66613_10.conduct = .no) ∧
    (review check_463ffca66613_10 e = absent check_463ffca66613_10.mode ↔ eligible check_463ffca66613_10 e ∧
      e.confirms check_463ffca66613_10.conduct = .no ∧ e.refutes check_463ffca66613_10.conduct = .yes) ∧
    (review check_463ffca66613_10 e = .conflict ↔ eligible check_463ffca66613_10 e ∧
      e.confirms check_463ffca66613_10.conduct = .yes ∧ e.refutes check_463ffca66613_10.conduct = .yes) :=
  outcomes check_463ffca66613_10 e
example : tests check_463ffca66613_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《承德市林长制河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019631f4b3374641
原文节选
第二十二条（节选）　建立林长制、河湖长制智能管理机制，市、县级林长制、河湖长制工作机构应当加强和完善林长制、河湖长制信息管理系统建设，为实施林长制、河湖长制工作及相关管理提供智能化服务。
应为事项正反记录核对
-/
def check_b1d9a93b99b6_22 : Rule :=
  ⟨"建立林长制、河湖长制智能管理机制，市、县级林长制、河湖长制工作机构", .duty, "加强和完善林长制、河湖长制信息管理系统建设，为实施林长制、河湖长制工作及相关管理提供智能化服务"⟩
theorem rule_b1d9a93b99b6_22 (e : Evidence) :
    (review check_b1d9a93b99b6_22 e = present check_b1d9a93b99b6_22.mode ↔ eligible check_b1d9a93b99b6_22 e ∧
      e.confirms check_b1d9a93b99b6_22.conduct = .yes ∧ e.refutes check_b1d9a93b99b6_22.conduct = .no) ∧
    (review check_b1d9a93b99b6_22 e = absent check_b1d9a93b99b6_22.mode ↔ eligible check_b1d9a93b99b6_22 e ∧
      e.confirms check_b1d9a93b99b6_22.conduct = .no ∧ e.refutes check_b1d9a93b99b6_22.conduct = .yes) ∧
    (review check_b1d9a93b99b6_22 e = .conflict ↔ eligible check_b1d9a93b99b6_22 e ∧
      e.confirms check_b1d9a93b99b6_22.conduct = .yes ∧ e.refutes check_b1d9a93b99b6_22.conduct = .yes) :=
  outcomes check_b1d9a93b99b6_22 e
example : tests check_b1d9a93b99b6_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《承德市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51c2a0552f1
原文节选
第三条（节选）　爱国卫生工作应当以人民健康为中心，坚持政府主导、部门协作、全民参与、社会监督的原则。
应为事项正反记录核对
-/
def check_aab4eb1745e5_3 : Rule :=
  ⟨"爱国卫生工作", .duty, "以人民健康为中心，坚持政府主导、部门协作、全民参与、社会监督的原则"⟩
theorem rule_aab4eb1745e5_3 (e : Evidence) :
    (review check_aab4eb1745e5_3 e = present check_aab4eb1745e5_3.mode ↔ eligible check_aab4eb1745e5_3 e ∧
      e.confirms check_aab4eb1745e5_3.conduct = .yes ∧ e.refutes check_aab4eb1745e5_3.conduct = .no) ∧
    (review check_aab4eb1745e5_3 e = absent check_aab4eb1745e5_3.mode ↔ eligible check_aab4eb1745e5_3 e ∧
      e.confirms check_aab4eb1745e5_3.conduct = .no ∧ e.refutes check_aab4eb1745e5_3.conduct = .yes) ∧
    (review check_aab4eb1745e5_3 e = .conflict ↔ eligible check_aab4eb1745e5_3 e ∧
      e.confirms check_aab4eb1745e5_3.conduct = .yes ∧ e.refutes check_aab4eb1745e5_3.conduct = .yes) :=
  outcomes check_aab4eb1745e5_3 e
example : tests check_aab4eb1745e5_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《承德市野外用火管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c9444a18ad
原文节选
第三条（节选）　野外用火管理工作应当全面贯彻习近平生态文明思想，传承好塞罕坝精神，依法依规严格落实防火责任，坚持防火责任重于泰山，坚持预防为主、安全第一的方针。
应为事项正反记录核对
-/
def check_ca3c3155b874_3 : Rule :=
  ⟨"野外用火管理工作", .duty, "全面贯彻习近平生态文明思想，传承好塞罕坝精神，依法依规严格落实防火责任，坚持防火责任重于泰山，坚持预防为主、安全第一的方针"⟩
theorem rule_ca3c3155b874_3 (e : Evidence) :
    (review check_ca3c3155b874_3 e = present check_ca3c3155b874_3.mode ↔ eligible check_ca3c3155b874_3 e ∧
      e.confirms check_ca3c3155b874_3.conduct = .yes ∧ e.refutes check_ca3c3155b874_3.conduct = .no) ∧
    (review check_ca3c3155b874_3 e = absent check_ca3c3155b874_3.mode ↔ eligible check_ca3c3155b874_3 e ∧
      e.confirms check_ca3c3155b874_3.conduct = .no ∧ e.refutes check_ca3c3155b874_3.conduct = .yes) ∧
    (review check_ca3c3155b874_3 e = .conflict ↔ eligible check_ca3c3155b874_3 e ∧
      e.confirms check_ca3c3155b874_3.conduct = .yes ∧ e.refutes check_ca3c3155b874_3.conduct = .yes) :=
  outcomes check_ca3c3155b874_3 e
example : tests check_ca3c3155b874_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

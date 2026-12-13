import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第四条（节选）　地方立法应当坚持以经济建设为中心，坚持改革开放，完整、准确、全面贯彻新发展理念，推动高质量发展。
应为事项正反记录核对
-/
def check_d463517bf8b4_4 : Rule :=
  ⟨"地方立法", .duty, "坚持以经济建设为中心，坚持改革开放，完整、准确、全面贯彻新发展理念，推动高质量发展"⟩
theorem rule_d463517bf8b4_4 (e : Evidence) :
    (review check_d463517bf8b4_4 e = present check_d463517bf8b4_4.mode ↔ eligible check_d463517bf8b4_4 e ∧
      e.confirms check_d463517bf8b4_4.conduct = .yes ∧ e.refutes check_d463517bf8b4_4.conduct = .no) ∧
    (review check_d463517bf8b4_4 e = absent check_d463517bf8b4_4.mode ↔ eligible check_d463517bf8b4_4 e ∧
      e.confirms check_d463517bf8b4_4.conduct = .no ∧ e.refutes check_d463517bf8b4_4.conduct = .yes) ∧
    (review check_d463517bf8b4_4 e = .conflict ↔ eligible check_d463517bf8b4_4 e ∧
      e.confirms check_d463517bf8b4_4.conduct = .yes ∧ e.refutes check_d463517bf8b4_4.conduct = .yes) :=
  outcomes check_d463517bf8b4_4 e
example : tests check_d463517bf8b4_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第八条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_d463517bf8b4_8 : Rule :=
  ⟨"地方立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_d463517bf8b4_8 (e : Evidence) :
    (review check_d463517bf8b4_8 e = present check_d463517bf8b4_8.mode ↔ eligible check_d463517bf8b4_8 e ∧
      e.confirms check_d463517bf8b4_8.conduct = .yes ∧ e.refutes check_d463517bf8b4_8.conduct = .no) ∧
    (review check_d463517bf8b4_8 e = absent check_d463517bf8b4_8.mode ↔ eligible check_d463517bf8b4_8 e ∧
      e.confirms check_d463517bf8b4_8.conduct = .no ∧ e.refutes check_d463517bf8b4_8.conduct = .yes) ∧
    (review check_d463517bf8b4_8 e = .conflict ↔ eligible check_d463517bf8b4_8 e ∧
      e.confirms check_d463517bf8b4_8.conduct = .yes ∧ e.refutes check_d463517bf8b4_8.conduct = .yes) :=
  outcomes check_d463517bf8b4_8 e
example : tests check_d463517bf8b4_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南充市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d083a3c241e
原文节选
第七十一条（节选）　法规被修改的，应当公布新的文本。
应为事项正反记录核对
-/
def check_d463517bf8b4_71 : Rule :=
  ⟨"法规被修改的，", .duty, "公布新的文本"⟩
theorem rule_d463517bf8b4_71 (e : Evidence) :
    (review check_d463517bf8b4_71 e = present check_d463517bf8b4_71.mode ↔ eligible check_d463517bf8b4_71 e ∧
      e.confirms check_d463517bf8b4_71.conduct = .yes ∧ e.refutes check_d463517bf8b4_71.conduct = .no) ∧
    (review check_d463517bf8b4_71 e = absent check_d463517bf8b4_71.mode ↔ eligible check_d463517bf8b4_71 e ∧
      e.confirms check_d463517bf8b4_71.conduct = .no ∧ e.refutes check_d463517bf8b4_71.conduct = .yes) ∧
    (review check_d463517bf8b4_71 e = .conflict ↔ eligible check_d463517bf8b4_71 e ∧
      e.confirms check_d463517bf8b4_71.conduct = .yes ∧ e.refutes check_d463517bf8b4_71.conduct = .yes) :=
  outcomes check_d463517bf8b4_71 e
example : tests check_d463517bf8b4_71 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南充市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890ba2a3406123
原文节选
第十五条（节选）　自然资源和规划部门供应城市建设用地时，应当依据国土空间详细规划将雨水年径流总量控制率、年径流污染物总量削减率等海绵城市建设的控制性指标纳入规划条件，作为审批建设项目设计方案的依据。
应为事项正反记录核对
-/
def check_5e3af66f11c0_15 : Rule :=
  ⟨"自然资源和规划部门供应城市建设用地时，", .duty, "依据国土空间详细规划将雨水年径流总量控制率、年径流污染物总量削减率等海绵城市建设的控制性指标纳入规划条件，作为审批建设项目设计方案的依据"⟩
theorem rule_5e3af66f11c0_15 (e : Evidence) :
    (review check_5e3af66f11c0_15 e = present check_5e3af66f11c0_15.mode ↔ eligible check_5e3af66f11c0_15 e ∧
      e.confirms check_5e3af66f11c0_15.conduct = .yes ∧ e.refutes check_5e3af66f11c0_15.conduct = .no) ∧
    (review check_5e3af66f11c0_15 e = absent check_5e3af66f11c0_15.mode ↔ eligible check_5e3af66f11c0_15 e ∧
      e.confirms check_5e3af66f11c0_15.conduct = .no ∧ e.refutes check_5e3af66f11c0_15.conduct = .yes) ∧
    (review check_5e3af66f11c0_15 e = .conflict ↔ eligible check_5e3af66f11c0_15 e ∧
      e.confirms check_5e3af66f11c0_15.conduct = .yes ∧ e.refutes check_5e3af66f11c0_15.conduct = .yes) :=
  outcomes check_5e3af66f11c0_15 e
example : tests check_5e3af66f11c0_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南充市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890ba2a3406123
原文节选
第三十一条（节选）　自然资源和规划、住房和城乡建设、水务、交通运输、城市管理等部门，应当依法履职，在建设用地规划、土地出让、建设项目方案设计、施工图设计审查、建设项目施工、竣工验收备案、运行维护等环节，加强对海绵城市建设的监督管理。
应为事项正反记录核对
-/
def check_5e3af66f11c0_31 : Rule :=
  ⟨"自然资源和规划、住房和城乡建设、水务、交通运输、城市管理等部门，", .duty, "依法履职，在建设用地规划、土地出让、建设项目方案设计、施工图设计审查、建设项目施工、竣工验收备案、运行维护等环节，加强对海绵城市建设的监督管理"⟩
theorem rule_5e3af66f11c0_31 (e : Evidence) :
    (review check_5e3af66f11c0_31 e = present check_5e3af66f11c0_31.mode ↔ eligible check_5e3af66f11c0_31 e ∧
      e.confirms check_5e3af66f11c0_31.conduct = .yes ∧ e.refutes check_5e3af66f11c0_31.conduct = .no) ∧
    (review check_5e3af66f11c0_31 e = absent check_5e3af66f11c0_31.mode ↔ eligible check_5e3af66f11c0_31 e ∧
      e.confirms check_5e3af66f11c0_31.conduct = .no ∧ e.refutes check_5e3af66f11c0_31.conduct = .yes) ∧
    (review check_5e3af66f11c0_31 e = .conflict ↔ eligible check_5e3af66f11c0_31 e ∧
      e.confirms check_5e3af66f11c0_31.conduct = .yes ∧ e.refutes check_5e3af66f11c0_31.conduct = .yes) :=
  outcomes check_5e3af66f11c0_31 e
example : tests check_5e3af66f11c0_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南充市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190433c310b3003
原文节选
第十二条（节选）　业主代表的推选及表决办法可以在业主大会议事规则中约定。
可选事项正反记录核对
-/
def check_9f4dbcbcf9e2_12 : Rule :=
  ⟨"业主代表的推选及表决办法", .choice, "在业主大会议事规则中约定"⟩
theorem rule_9f4dbcbcf9e2_12 (e : Evidence) :
    (review check_9f4dbcbcf9e2_12 e = present check_9f4dbcbcf9e2_12.mode ↔ eligible check_9f4dbcbcf9e2_12 e ∧
      e.confirms check_9f4dbcbcf9e2_12.conduct = .yes ∧ e.refutes check_9f4dbcbcf9e2_12.conduct = .no) ∧
    (review check_9f4dbcbcf9e2_12 e = absent check_9f4dbcbcf9e2_12.mode ↔ eligible check_9f4dbcbcf9e2_12 e ∧
      e.confirms check_9f4dbcbcf9e2_12.conduct = .no ∧ e.refutes check_9f4dbcbcf9e2_12.conduct = .yes) ∧
    (review check_9f4dbcbcf9e2_12 e = .conflict ↔ eligible check_9f4dbcbcf9e2_12 e ∧
      e.confirms check_9f4dbcbcf9e2_12.conduct = .yes ∧ e.refutes check_9f4dbcbcf9e2_12.conduct = .yes) :=
  outcomes check_9f4dbcbcf9e2_12 e
example : tests check_9f4dbcbcf9e2_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南充市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190433c310b3003
原文节选
第十四条（节选）　业主委员会应当接受业主、物业使用人的咨询、投诉和监督。
应为事项正反记录核对
-/
def check_9f4dbcbcf9e2_14 : Rule :=
  ⟨"业主委员会", .duty, "接受业主、物业使用人的咨询、投诉和监督"⟩
theorem rule_9f4dbcbcf9e2_14 (e : Evidence) :
    (review check_9f4dbcbcf9e2_14 e = present check_9f4dbcbcf9e2_14.mode ↔ eligible check_9f4dbcbcf9e2_14 e ∧
      e.confirms check_9f4dbcbcf9e2_14.conduct = .yes ∧ e.refutes check_9f4dbcbcf9e2_14.conduct = .no) ∧
    (review check_9f4dbcbcf9e2_14 e = absent check_9f4dbcbcf9e2_14.mode ↔ eligible check_9f4dbcbcf9e2_14 e ∧
      e.confirms check_9f4dbcbcf9e2_14.conduct = .no ∧ e.refutes check_9f4dbcbcf9e2_14.conduct = .yes) ∧
    (review check_9f4dbcbcf9e2_14 e = .conflict ↔ eligible check_9f4dbcbcf9e2_14 e ∧
      e.confirms check_9f4dbcbcf9e2_14.conduct = .yes ∧ e.refutes check_9f4dbcbcf9e2_14.conduct = .yes) :=
  outcomes check_9f4dbcbcf9e2_14 e
example : tests check_9f4dbcbcf9e2_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南充市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3f596e3f60
原文节选
第十二条（节选）　市人民政府应当统筹推进全市红色资源数字化建设，运用现代化信息技术，为公众提供红色资源信息共享服务。
应为事项正反记录核对
-/
def check_fc50e20508c1_12 : Rule :=
  ⟨"市人民政府", .duty, "统筹推进全市红色资源数字化建设，运用现代化信息技术，为公众提供红色资源信息共享服务"⟩
theorem rule_fc50e20508c1_12 (e : Evidence) :
    (review check_fc50e20508c1_12 e = present check_fc50e20508c1_12.mode ↔ eligible check_fc50e20508c1_12 e ∧
      e.confirms check_fc50e20508c1_12.conduct = .yes ∧ e.refutes check_fc50e20508c1_12.conduct = .no) ∧
    (review check_fc50e20508c1_12 e = absent check_fc50e20508c1_12.mode ↔ eligible check_fc50e20508c1_12 e ∧
      e.confirms check_fc50e20508c1_12.conduct = .no ∧ e.refutes check_fc50e20508c1_12.conduct = .yes) ∧
    (review check_fc50e20508c1_12 e = .conflict ↔ eligible check_fc50e20508c1_12 e ∧
      e.confirms check_fc50e20508c1_12.conduct = .yes ∧ e.refutes check_fc50e20508c1_12.conduct = .yes) :=
  outcomes check_fc50e20508c1_12 e
example : tests check_fc50e20508c1_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南充市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3f596e3f60
原文节选
第二十五条（节选）　红色资源主题博物馆、纪念馆或者场所应当逐步建设智慧博物馆、网上展馆，运用信息化、智能化等展示传播方式，扩大传播受众面。
应为事项正反记录核对
-/
def check_fc50e20508c1_25 : Rule :=
  ⟨"红色资源主题博物馆、纪念馆或者场所", .duty, "逐步建设智慧博物馆、网上展馆，运用信息化、智能化等展示传播方式，扩大传播受众面"⟩
theorem rule_fc50e20508c1_25 (e : Evidence) :
    (review check_fc50e20508c1_25 e = present check_fc50e20508c1_25.mode ↔ eligible check_fc50e20508c1_25 e ∧
      e.confirms check_fc50e20508c1_25.conduct = .yes ∧ e.refutes check_fc50e20508c1_25.conduct = .no) ∧
    (review check_fc50e20508c1_25 e = absent check_fc50e20508c1_25.mode ↔ eligible check_fc50e20508c1_25 e ∧
      e.confirms check_fc50e20508c1_25.conduct = .no ∧ e.refutes check_fc50e20508c1_25.conduct = .yes) ∧
    (review check_fc50e20508c1_25 e = .conflict ↔ eligible check_fc50e20508c1_25 e ∧
      e.confirms check_fc50e20508c1_25.conduct = .yes ∧ e.refutes check_fc50e20508c1_25.conduct = .yes) :=
  outcomes check_fc50e20508c1_25 e
example : tests check_fc50e20508c1_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《玉溪市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196576f8b936581
原文节选
第四十九条（节选）　拟提请常务委员会会议审议通过的地方性法规案，法制工作委员会可以对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
可选事项正反记录核对
-/
def check_9585e9b28bbf_49 : Rule :=
  ⟨"拟提请常务委员会会议审议通过的地方性法规案，法制工作委员会", .choice, "对地方性法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_9585e9b28bbf_49 (e : Evidence) :
    (review check_9585e9b28bbf_49 e = present check_9585e9b28bbf_49.mode ↔ eligible check_9585e9b28bbf_49 e ∧
      e.confirms check_9585e9b28bbf_49.conduct = .yes ∧ e.refutes check_9585e9b28bbf_49.conduct = .no) ∧
    (review check_9585e9b28bbf_49 e = absent check_9585e9b28bbf_49.mode ↔ eligible check_9585e9b28bbf_49 e ∧
      e.confirms check_9585e9b28bbf_49.conduct = .no ∧ e.refutes check_9585e9b28bbf_49.conduct = .yes) ∧
    (review check_9585e9b28bbf_49 e = .conflict ↔ eligible check_9585e9b28bbf_49 e ∧
      e.confirms check_9585e9b28bbf_49.conduct = .yes ∧ e.refutes check_9585e9b28bbf_49.conduct = .yes) :=
  outcomes check_9585e9b28bbf_49 e
example : tests check_9585e9b28bbf_49 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《玉溪市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e82a95fdb
原文节选
第十一条（节选）　因调整绿线减少规划绿地的，应当在新规划的绿地中补足减少的部分。
应为事项正反记录核对
-/
def check_841d63c6c2e1_11 : Rule :=
  ⟨"因调整绿线减少规划绿地的，", .duty, "在新规划的绿地中补足减少的部分"⟩
theorem rule_841d63c6c2e1_11 (e : Evidence) :
    (review check_841d63c6c2e1_11 e = present check_841d63c6c2e1_11.mode ↔ eligible check_841d63c6c2e1_11 e ∧
      e.confirms check_841d63c6c2e1_11.conduct = .yes ∧ e.refutes check_841d63c6c2e1_11.conduct = .no) ∧
    (review check_841d63c6c2e1_11 e = absent check_841d63c6c2e1_11.mode ↔ eligible check_841d63c6c2e1_11 e ∧
      e.confirms check_841d63c6c2e1_11.conduct = .no ∧ e.refutes check_841d63c6c2e1_11.conduct = .yes) ∧
    (review check_841d63c6c2e1_11 e = .conflict ↔ eligible check_841d63c6c2e1_11 e ∧
      e.confirms check_841d63c6c2e1_11.conduct = .yes ∧ e.refutes check_841d63c6c2e1_11.conduct = .yes) :=
  outcomes check_841d63c6c2e1_11 e
example : tests check_841d63c6c2e1_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《玉溪市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e82a95fdb
原文节选
第二十条（节选）　公共服务设施和市政公用设施适宜进行立体绿化的，应当实施立体绿化。
应为事项正反记录核对
-/
def check_841d63c6c2e1_20 : Rule :=
  ⟨"公共服务设施和市政公用设施适宜进行立体绿化的，", .duty, "实施立体绿化"⟩
theorem rule_841d63c6c2e1_20 (e : Evidence) :
    (review check_841d63c6c2e1_20 e = present check_841d63c6c2e1_20.mode ↔ eligible check_841d63c6c2e1_20 e ∧
      e.confirms check_841d63c6c2e1_20.conduct = .yes ∧ e.refutes check_841d63c6c2e1_20.conduct = .no) ∧
    (review check_841d63c6c2e1_20 e = absent check_841d63c6c2e1_20.mode ↔ eligible check_841d63c6c2e1_20 e ∧
      e.confirms check_841d63c6c2e1_20.conduct = .no ∧ e.refutes check_841d63c6c2e1_20.conduct = .yes) ∧
    (review check_841d63c6c2e1_20 e = .conflict ↔ eligible check_841d63c6c2e1_20 e ∧
      e.confirms check_841d63c6c2e1_20.conduct = .yes ∧ e.refutes check_841d63c6c2e1_20.conduct = .yes) :=
  outcomes check_841d63c6c2e1_20 e
example : tests check_841d63c6c2e1_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《玉溪市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e82a95fdb
原文节选
第二十五条（节选）　确需调整，增设建筑物、构筑物的，应当符合城镇规划和有关设计规范要求，并征得城乡规划行政主管部门、城镇绿化行政主管部门的同意。
应为事项正反记录核对
-/
def check_841d63c6c2e1_25 : Rule :=
  ⟨"确需调整，增设建筑物、构筑物的，", .duty, "符合城镇规划和有关设计规范要求，并征得城乡规划行政主管部门、城镇绿化行政主管部门的同意"⟩
theorem rule_841d63c6c2e1_25 (e : Evidence) :
    (review check_841d63c6c2e1_25 e = present check_841d63c6c2e1_25.mode ↔ eligible check_841d63c6c2e1_25 e ∧
      e.confirms check_841d63c6c2e1_25.conduct = .yes ∧ e.refutes check_841d63c6c2e1_25.conduct = .no) ∧
    (review check_841d63c6c2e1_25 e = absent check_841d63c6c2e1_25.mode ↔ eligible check_841d63c6c2e1_25 e ∧
      e.confirms check_841d63c6c2e1_25.conduct = .no ∧ e.refutes check_841d63c6c2e1_25.conduct = .yes) ∧
    (review check_841d63c6c2e1_25 e = .conflict ↔ eligible check_841d63c6c2e1_25 e ∧
      e.confirms check_841d63c6c2e1_25.conduct = .yes ∧ e.refutes check_841d63c6c2e1_25.conduct = .yes) :=
  outcomes check_841d63c6c2e1_25 e
example : tests check_841d63c6c2e1_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《玉溪市通海县历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06ee8d5a2ee5
原文节选
第二十二条（节选）　市、县人民政府及有关部门应当加强名城文化资源的搜集、整理、研究、展示和传播，保护和传承民间风俗、民间艺术、传统技艺等，阐释相关历史故事、文化价值和精神内涵，推进历史文化和旅游深度融合发展，发挥历史文化遗产的社会教育作用。
应为事项正反记录核对
-/
def check_6b0a80e7f27c_22 : Rule :=
  ⟨"市、县人民政府及有关部门", .duty, "加强名城文化资源的搜集、整理、研究、展示和传播，保护和传承民间风俗、民间艺术、传统技艺等，阐释相关历史故事、文化价值和精神内涵，推进历史文化和旅游深度融合发展，发挥历史文化遗产的社会教育作用"⟩
theorem rule_6b0a80e7f27c_22 (e : Evidence) :
    (review check_6b0a80e7f27c_22 e = present check_6b0a80e7f27c_22.mode ↔ eligible check_6b0a80e7f27c_22 e ∧
      e.confirms check_6b0a80e7f27c_22.conduct = .yes ∧ e.refutes check_6b0a80e7f27c_22.conduct = .no) ∧
    (review check_6b0a80e7f27c_22 e = absent check_6b0a80e7f27c_22.mode ↔ eligible check_6b0a80e7f27c_22 e ∧
      e.confirms check_6b0a80e7f27c_22.conduct = .no ∧ e.refutes check_6b0a80e7f27c_22.conduct = .yes) ∧
    (review check_6b0a80e7f27c_22 e = .conflict ↔ eligible check_6b0a80e7f27c_22 e ∧
      e.confirms check_6b0a80e7f27c_22.conduct = .yes ∧ e.refutes check_6b0a80e7f27c_22.conduct = .yes) :=
  outcomes check_6b0a80e7f27c_22 e
example : tests check_6b0a80e7f27c_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

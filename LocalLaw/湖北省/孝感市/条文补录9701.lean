import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《孝感市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc
原文节选
第十三条（节选）　立法项目应当在法规立项、起草、提出法规案以及审议、提请表决等环节开展论证评估，健全论证评估体系，保证立法质量。
应为事项正反记录核对
-/
def check_94b268257578_13 : Rule :=
  ⟨"立法项目", .duty, "在法规立项、起草、提出法规案以及审议、提请表决等环节开展论证评估，健全论证评估体系，保证立法质量"⟩
theorem rule_94b268257578_13 (e : Evidence) :
    (review check_94b268257578_13 e = present check_94b268257578_13.mode ↔ eligible check_94b268257578_13 e ∧
      e.confirms check_94b268257578_13.conduct = .yes ∧ e.refutes check_94b268257578_13.conduct = .no) ∧
    (review check_94b268257578_13 e = absent check_94b268257578_13.mode ↔ eligible check_94b268257578_13 e ∧
      e.confirms check_94b268257578_13.conduct = .no ∧ e.refutes check_94b268257578_13.conduct = .yes) ∧
    (review check_94b268257578_13 e = .conflict ↔ eligible check_94b268257578_13 e ∧
      e.confirms check_94b268257578_13.conduct = .yes ∧ e.refutes check_94b268257578_13.conduct = .yes) :=
  outcomes check_94b268257578_13 e
example : tests check_94b268257578_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《孝感市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc
原文节选
第四十三条（节选）　拟提请常务委员会会议表决的法规案，法制工作委员会应当将法规草案提前报送省人民代表大会常务委员会有关工作机构征求意见。
应为事项正反记录核对
-/
def check_94b268257578_43 : Rule :=
  ⟨"拟提请常务委员会会议表决的法规案，法制工作委员会", .duty, "将法规草案提前报送省人民代表大会常务委员会有关工作机构征求意见"⟩
theorem rule_94b268257578_43 (e : Evidence) :
    (review check_94b268257578_43 e = present check_94b268257578_43.mode ↔ eligible check_94b268257578_43 e ∧
      e.confirms check_94b268257578_43.conduct = .yes ∧ e.refutes check_94b268257578_43.conduct = .no) ∧
    (review check_94b268257578_43 e = absent check_94b268257578_43.mode ↔ eligible check_94b268257578_43 e ∧
      e.confirms check_94b268257578_43.conduct = .no ∧ e.refutes check_94b268257578_43.conduct = .yes) ∧
    (review check_94b268257578_43 e = .conflict ↔ eligible check_94b268257578_43 e ∧
      e.confirms check_94b268257578_43.conduct = .yes ∧ e.refutes check_94b268257578_43.conduct = .yes) :=
  outcomes check_94b268257578_43 e
example : tests check_94b268257578_43 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《孝感市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b59f348111ecc
原文节选
第五十五条（节选）　法规被修改的，应当公布新的法规文本。
应为事项正反记录核对
-/
def check_94b268257578_55 : Rule :=
  ⟨"法规被修改的，", .duty, "公布新的法规文本"⟩
theorem rule_94b268257578_55 (e : Evidence) :
    (review check_94b268257578_55 e = present check_94b268257578_55.mode ↔ eligible check_94b268257578_55 e ∧
      e.confirms check_94b268257578_55.conduct = .yes ∧ e.refutes check_94b268257578_55.conduct = .no) ∧
    (review check_94b268257578_55 e = absent check_94b268257578_55.mode ↔ eligible check_94b268257578_55 e ∧
      e.confirms check_94b268257578_55.conduct = .no ∧ e.refutes check_94b268257578_55.conduct = .yes) ∧
    (review check_94b268257578_55 e = .conflict ↔ eligible check_94b268257578_55 e ∧
      e.confirms check_94b268257578_55.conduct = .yes ∧ e.refutes check_94b268257578_55.conduct = .yes) :=
  outcomes check_94b268257578_55 e
example : tests check_94b268257578_55 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《孝感市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181798d809101799c26d4940681
原文节选
第四条（节选）　社区居民委员会、业主委员会、物业服务企业应当在社区党组织的领导下，建立健全物业管理协调联动机制，共同做好住宅小区物业管理工作。
应为事项正反记录核对
-/
def check_da7643d3e17b_4 : Rule :=
  ⟨"社区居民委员会、业主委员会、物业服务企业", .duty, "在社区党组织的领导下，建立健全物业管理协调联动机制，共同做好住宅小区物业管理工作"⟩
theorem rule_da7643d3e17b_4 (e : Evidence) :
    (review check_da7643d3e17b_4 e = present check_da7643d3e17b_4.mode ↔ eligible check_da7643d3e17b_4 e ∧
      e.confirms check_da7643d3e17b_4.conduct = .yes ∧ e.refutes check_da7643d3e17b_4.conduct = .no) ∧
    (review check_da7643d3e17b_4 e = absent check_da7643d3e17b_4.mode ↔ eligible check_da7643d3e17b_4 e ∧
      e.confirms check_da7643d3e17b_4.conduct = .no ∧ e.refutes check_da7643d3e17b_4.conduct = .yes) ∧
    (review check_da7643d3e17b_4 e = .conflict ↔ eligible check_da7643d3e17b_4 e ∧
      e.confirms check_da7643d3e17b_4.conduct = .yes ∧ e.refutes check_da7643d3e17b_4.conduct = .yes) :=
  outcomes check_da7643d3e17b_4 e
example : tests check_da7643d3e17b_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《孝感市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0329dcb160842
原文节选
第十五条（节选）　城乡规划主管部门应当建立控制性详细规划动态维护制度，报本级人民政府批准后执行。
应为事项正反记录核对
-/
def check_1e8de67a4b4a_15 : Rule :=
  ⟨"城乡规划主管部门", .duty, "建立控制性详细规划动态维护制度，报本级人民政府批准后执行"⟩
theorem rule_1e8de67a4b4a_15 (e : Evidence) :
    (review check_1e8de67a4b4a_15 e = present check_1e8de67a4b4a_15.mode ↔ eligible check_1e8de67a4b4a_15 e ∧
      e.confirms check_1e8de67a4b4a_15.conduct = .yes ∧ e.refutes check_1e8de67a4b4a_15.conduct = .no) ∧
    (review check_1e8de67a4b4a_15 e = absent check_1e8de67a4b4a_15.mode ↔ eligible check_1e8de67a4b4a_15 e ∧
      e.confirms check_1e8de67a4b4a_15.conduct = .no ∧ e.refutes check_1e8de67a4b4a_15.conduct = .yes) ∧
    (review check_1e8de67a4b4a_15 e = .conflict ↔ eligible check_1e8de67a4b4a_15 e ∧
      e.confirms check_1e8de67a4b4a_15.conduct = .yes ∧ e.refutes check_1e8de67a4b4a_15.conduct = .yes) :=
  outcomes check_1e8de67a4b4a_15 e
example : tests check_1e8de67a4b4a_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《孝感市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bb19320145069
原文节选
第十条（节选）　自然资源和规划部门供应城市建设用地时，应当将雨水年径流总量控制率等控制指标纳入规划条件。
应为事项正反记录核对
-/
def check_f565945dc484_10 : Rule :=
  ⟨"自然资源和规划部门供应城市建设用地时，", .duty, "将雨水年径流总量控制率等控制指标纳入规划条件"⟩
theorem rule_f565945dc484_10 (e : Evidence) :
    (review check_f565945dc484_10 e = present check_f565945dc484_10.mode ↔ eligible check_f565945dc484_10 e ∧
      e.confirms check_f565945dc484_10.conduct = .yes ∧ e.refutes check_f565945dc484_10.conduct = .no) ∧
    (review check_f565945dc484_10 e = absent check_f565945dc484_10.mode ↔ eligible check_f565945dc484_10 e ∧
      e.confirms check_f565945dc484_10.conduct = .no ∧ e.refutes check_f565945dc484_10.conduct = .yes) ∧
    (review check_f565945dc484_10 e = .conflict ↔ eligible check_f565945dc484_10 e ∧
      e.confirms check_f565945dc484_10.conduct = .yes ∧ e.refutes check_f565945dc484_10.conduct = .yes) :=
  outcomes check_f565945dc484_10 e
example : tests check_f565945dc484_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《孝感麻糖米酒保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a532861662542
原文节选
第三条（节选）　孝感麻糖米酒保护和发展应当坚持政府引导、市场主导，品牌引领、传承创新，质量保障、绿色健康的原则。
应为事项正反记录核对
-/
def check_7a7881f19f3e_3 : Rule :=
  ⟨"孝感麻糖米酒保护和发展", .duty, "坚持政府引导、市场主导，品牌引领、传承创新，质量保障、绿色健康的原则"⟩
theorem rule_7a7881f19f3e_3 (e : Evidence) :
    (review check_7a7881f19f3e_3 e = present check_7a7881f19f3e_3.mode ↔ eligible check_7a7881f19f3e_3 e ∧
      e.confirms check_7a7881f19f3e_3.conduct = .yes ∧ e.refutes check_7a7881f19f3e_3.conduct = .no) ∧
    (review check_7a7881f19f3e_3 e = absent check_7a7881f19f3e_3.mode ↔ eligible check_7a7881f19f3e_3 e ∧
      e.confirms check_7a7881f19f3e_3.conduct = .no ∧ e.refutes check_7a7881f19f3e_3.conduct = .yes) ∧
    (review check_7a7881f19f3e_3 e = .conflict ↔ eligible check_7a7881f19f3e_3 e ∧
      e.confirms check_7a7881f19f3e_3.conduct = .yes ∧ e.refutes check_7a7881f19f3e_3.conduct = .yes) :=
  outcomes check_7a7881f19f3e_3 e
example : tests check_7a7881f19f3e_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第七条（节选）　立法应当和改革相衔接相促进，坚持在法治下推进改革和在改革中完善法治相统一，引导、推动、规范、保障相关改革，发挥法治在本市治理体系和治理能力现代化中的重要作用。
应为事项正反记录核对
-/
def check_5d22049e413e_7 : Rule :=
  ⟨"立法", .duty, "和改革相衔接相促进，坚持在法治下推进改革和在改革中完善法治相统一，引导、推动、规范、保障相关改革，发挥法治在本市治理体系和治理能力现代化中的重要作用"⟩
theorem rule_5d22049e413e_7 (e : Evidence) :
    (review check_5d22049e413e_7 e = present check_5d22049e413e_7.mode ↔ eligible check_5d22049e413e_7 e ∧
      e.confirms check_5d22049e413e_7.conduct = .yes ∧ e.refutes check_5d22049e413e_7.conduct = .no) ∧
    (review check_5d22049e413e_7 e = absent check_5d22049e413e_7.mode ↔ eligible check_5d22049e413e_7 e ∧
      e.confirms check_5d22049e413e_7.conduct = .no ∧ e.refutes check_5d22049e413e_7.conduct = .yes) ∧
    (review check_5d22049e413e_7 e = .conflict ↔ eligible check_5d22049e413e_7 e ∧
      e.confirms check_5d22049e413e_7.conduct = .yes ∧ e.refutes check_5d22049e413e_7.conduct = .yes) :=
  outcomes check_5d22049e413e_7 e
example : tests check_5d22049e413e_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第十五条（节选）　国家机关、社会团体、企业事业组织以及公民可以提出立法建议。
可选事项正反记录核对
-/
def check_5d22049e413e_15 : Rule :=
  ⟨"国家机关、社会团体、企业事业组织以及公民", .choice, "提出立法建议"⟩
theorem rule_5d22049e413e_15 (e : Evidence) :
    (review check_5d22049e413e_15 e = present check_5d22049e413e_15.mode ↔ eligible check_5d22049e413e_15 e ∧
      e.confirms check_5d22049e413e_15.conduct = .yes ∧ e.refutes check_5d22049e413e_15.conduct = .no) ∧
    (review check_5d22049e413e_15 e = absent check_5d22049e413e_15.mode ↔ eligible check_5d22049e413e_15 e ∧
      e.confirms check_5d22049e413e_15.conduct = .no ∧ e.refutes check_5d22049e413e_15.conduct = .yes) ∧
    (review check_5d22049e413e_15 e = .conflict ↔ eligible check_5d22049e413e_15 e ∧
      e.confirms check_5d22049e413e_15.conduct = .yes ∧ e.refutes check_5d22049e413e_15.conduct = .yes) :=
  outcomes check_5d22049e413e_15 e
example : tests check_5d22049e413e_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第四十一条（节选）　常务委员会组成人员应当对地方性法规草案准备审议意见。
应为事项正反记录核对
-/
def check_5d22049e413e_41 : Rule :=
  ⟨"常务委员会组成人员", .duty, "对地方性法规草案准备审议意见"⟩
theorem rule_5d22049e413e_41 (e : Evidence) :
    (review check_5d22049e413e_41 e = present check_5d22049e413e_41.mode ↔ eligible check_5d22049e413e_41 e ∧
      e.confirms check_5d22049e413e_41.conduct = .yes ∧ e.refutes check_5d22049e413e_41.conduct = .no) ∧
    (review check_5d22049e413e_41 e = absent check_5d22049e413e_41.mode ↔ eligible check_5d22049e413e_41 e ∧
      e.confirms check_5d22049e413e_41.conduct = .no ∧ e.refutes check_5d22049e413e_41.conduct = .yes) ∧
    (review check_5d22049e413e_41 e = .conflict ↔ eligible check_5d22049e413e_41 e ∧
      e.confirms check_5d22049e413e_41.conduct = .yes ∧ e.refutes check_5d22049e413e_41.conduct = .yes) :=
  outcomes check_5d22049e413e_41 e
example : tests check_5d22049e413e_41 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《葫芦岛市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019fa6817a8a428b
原文节选
第七十三条（节选）　地方性法规被修改的，应当公布新的法规文本。
应为事项正反记录核对
-/
def check_5d22049e413e_73 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的法规文本"⟩
theorem rule_5d22049e413e_73 (e : Evidence) :
    (review check_5d22049e413e_73 e = present check_5d22049e413e_73.mode ↔ eligible check_5d22049e413e_73 e ∧
      e.confirms check_5d22049e413e_73.conduct = .yes ∧ e.refutes check_5d22049e413e_73.conduct = .no) ∧
    (review check_5d22049e413e_73 e = absent check_5d22049e413e_73.mode ↔ eligible check_5d22049e413e_73 e ∧
      e.confirms check_5d22049e413e_73.conduct = .no ∧ e.refutes check_5d22049e413e_73.conduct = .yes) ∧
    (review check_5d22049e413e_73 e = .conflict ↔ eligible check_5d22049e413e_73 e ∧
      e.confirms check_5d22049e413e_73.conduct = .yes ∧ e.refutes check_5d22049e413e_73.conduct = .yes) :=
  outcomes check_5d22049e413e_73 e
example : tests check_5d22049e413e_73 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《葫芦岛市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3d01248
原文节选
第三十四条（节选）　在其他时段内进行装修作业的，应当采取措施减轻干扰周边居民正常生活。
应为事项正反记录核对
-/
def check_91534527b6ac_34 : Rule :=
  ⟨"在其他时段内进行装修作业的，", .duty, "采取措施减轻干扰周边居民正常生活"⟩
theorem rule_91534527b6ac_34 (e : Evidence) :
    (review check_91534527b6ac_34 e = present check_91534527b6ac_34.mode ↔ eligible check_91534527b6ac_34 e ∧
      e.confirms check_91534527b6ac_34.conduct = .yes ∧ e.refutes check_91534527b6ac_34.conduct = .no) ∧
    (review check_91534527b6ac_34 e = absent check_91534527b6ac_34.mode ↔ eligible check_91534527b6ac_34 e ∧
      e.confirms check_91534527b6ac_34.conduct = .no ∧ e.refutes check_91534527b6ac_34.conduct = .yes) ∧
    (review check_91534527b6ac_34 e = .conflict ↔ eligible check_91534527b6ac_34 e ∧
      e.confirms check_91534527b6ac_34.conduct = .yes ∧ e.refutes check_91534527b6ac_34.conduct = .yes) :=
  outcomes check_91534527b6ac_34 e
example : tests check_91534527b6ac_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《葫芦岛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101946a005bcd196c
原文节选
第三条（节选）　海绵城市建设管理应当坚持生态为本、自然循环，规划引领、统筹推进，安全为重、因地制宜，政府引导、社会参与的原则，落实源头减排、过程控制、系统治理的要求。
应为事项正反记录核对
-/
def check_a7647e004743_3 : Rule :=
  ⟨"海绵城市建设管理", .duty, "坚持生态为本、自然循环，规划引领、统筹推进，安全为重、因地制宜，政府引导、社会参与的原则，落实源头减排、过程控制、系统治理的要求"⟩
theorem rule_a7647e004743_3 (e : Evidence) :
    (review check_a7647e004743_3 e = present check_a7647e004743_3.mode ↔ eligible check_a7647e004743_3 e ∧
      e.confirms check_a7647e004743_3.conduct = .yes ∧ e.refutes check_a7647e004743_3.conduct = .no) ∧
    (review check_a7647e004743_3 e = absent check_a7647e004743_3.mode ↔ eligible check_a7647e004743_3 e ∧
      e.confirms check_a7647e004743_3.conduct = .no ∧ e.refutes check_a7647e004743_3.conduct = .yes) ∧
    (review check_a7647e004743_3 e = .conflict ↔ eligible check_a7647e004743_3 e ∧
      e.confirms check_a7647e004743_3.conduct = .yes ∧ e.refutes check_a7647e004743_3.conduct = .yes) :=
  outcomes check_a7647e004743_3 e
example : tests check_a7647e004743_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《葫芦岛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101946a005bcd196c
原文节选
第十二条（节选）　对于依法不需要办理土地供应手续的提升改造类项目，项目建设主管部门应当明确海绵城市建设主要技术指标和要求。
应为事项正反记录核对
-/
def check_a7647e004743_12 : Rule :=
  ⟨"对于依法不需要办理土地供应手续的提升改造类项目，项目建设主管部门", .duty, "明确海绵城市建设主要技术指标和要求"⟩
theorem rule_a7647e004743_12 (e : Evidence) :
    (review check_a7647e004743_12 e = present check_a7647e004743_12.mode ↔ eligible check_a7647e004743_12 e ∧
      e.confirms check_a7647e004743_12.conduct = .yes ∧ e.refutes check_a7647e004743_12.conduct = .no) ∧
    (review check_a7647e004743_12 e = absent check_a7647e004743_12.mode ↔ eligible check_a7647e004743_12 e ∧
      e.confirms check_a7647e004743_12.conduct = .no ∧ e.refutes check_a7647e004743_12.conduct = .yes) ∧
    (review check_a7647e004743_12 e = .conflict ↔ eligible check_a7647e004743_12 e ∧
      e.confirms check_a7647e004743_12.conduct = .yes ∧ e.refutes check_a7647e004743_12.conduct = .yes) :=
  outcomes check_a7647e004743_12 e
example : tests check_a7647e004743_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

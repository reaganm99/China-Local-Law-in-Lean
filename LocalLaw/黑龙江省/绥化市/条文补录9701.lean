import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第四条（节选）　地方立法应当坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，为在中国式现代化进程中推进本市高质量发展提供法治保障。
应为事项正反记录核对
-/
def check_6afa2c987780_4 : Rule :=
  ⟨"地方立法", .duty, "坚持以经济建设为中心，坚持改革开放，贯彻新发展理念，为在中国式现代化进程中推进本市高质量发展提供法治保障"⟩
theorem rule_6afa2c987780_4 (e : Evidence) :
    (review check_6afa2c987780_4 e = present check_6afa2c987780_4.mode ↔ eligible check_6afa2c987780_4 e ∧
      e.confirms check_6afa2c987780_4.conduct = .yes ∧ e.refutes check_6afa2c987780_4.conduct = .no) ∧
    (review check_6afa2c987780_4 e = absent check_6afa2c987780_4.mode ↔ eligible check_6afa2c987780_4 e ∧
      e.confirms check_6afa2c987780_4.conduct = .no ∧ e.refutes check_6afa2c987780_4.conduct = .yes) ∧
    (review check_6afa2c987780_4 e = .conflict ↔ eligible check_6afa2c987780_4 e ∧
      e.confirms check_6afa2c987780_4.conduct = .yes ∧ e.refutes check_6afa2c987780_4.conduct = .yes) :=
  outcomes check_6afa2c987780_4 e
example : tests check_6afa2c987780_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第七条（节选）　地方立法应当从本市实际需要出发，适应经济社会发展和全面深化改革的要求，突出地方特色。
应为事项正反记录核对
-/
def check_6afa2c987780_7 : Rule :=
  ⟨"地方立法", .duty, "从本市实际需要出发，适应经济社会发展和全面深化改革的要求，突出地方特色"⟩
theorem rule_6afa2c987780_7 (e : Evidence) :
    (review check_6afa2c987780_7 e = present check_6afa2c987780_7.mode ↔ eligible check_6afa2c987780_7 e ∧
      e.confirms check_6afa2c987780_7.conduct = .yes ∧ e.refutes check_6afa2c987780_7.conduct = .no) ∧
    (review check_6afa2c987780_7 e = absent check_6afa2c987780_7.mode ↔ eligible check_6afa2c987780_7 e ∧
      e.confirms check_6afa2c987780_7.conduct = .no ∧ e.refutes check_6afa2c987780_7.conduct = .yes) ∧
    (review check_6afa2c987780_7 e = .conflict ↔ eligible check_6afa2c987780_7 e ∧
      e.confirms check_6afa2c987780_7.conduct = .yes ∧ e.refutes check_6afa2c987780_7.conduct = .yes) :=
  outcomes check_6afa2c987780_7 e
example : tests check_6afa2c987780_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第八条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_6afa2c987780_8 : Rule :=
  ⟨"地方立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_6afa2c987780_8 (e : Evidence) :
    (review check_6afa2c987780_8 e = present check_6afa2c987780_8.mode ↔ eligible check_6afa2c987780_8 e ∧
      e.confirms check_6afa2c987780_8.conduct = .yes ∧ e.refutes check_6afa2c987780_8.conduct = .no) ∧
    (review check_6afa2c987780_8 e = absent check_6afa2c987780_8.mode ↔ eligible check_6afa2c987780_8 e ∧
      e.confirms check_6afa2c987780_8.conduct = .no ∧ e.refutes check_6afa2c987780_8.conduct = .yes) ∧
    (review check_6afa2c987780_8 e = .conflict ↔ eligible check_6afa2c987780_8 e ∧
      e.confirms check_6afa2c987780_8.conduct = .yes ∧ e.refutes check_6afa2c987780_8.conduct = .yes) :=
  outcomes check_6afa2c987780_8 e
example : tests check_6afa2c987780_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第七十一条（节选）　地方性法规被修改的，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_6afa2c987780_71 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的地方性法规文本"⟩
theorem rule_6afa2c987780_71 (e : Evidence) :
    (review check_6afa2c987780_71 e = present check_6afa2c987780_71.mode ↔ eligible check_6afa2c987780_71 e ∧
      e.confirms check_6afa2c987780_71.conduct = .yes ∧ e.refutes check_6afa2c987780_71.conduct = .no) ∧
    (review check_6afa2c987780_71 e = absent check_6afa2c987780_71.mode ↔ eligible check_6afa2c987780_71 e ∧
      e.confirms check_6afa2c987780_71.conduct = .no ∧ e.refutes check_6afa2c987780_71.conduct = .yes) ∧
    (review check_6afa2c987780_71 e = .conflict ↔ eligible check_6afa2c987780_71 e ∧
      e.confirms check_6afa2c987780_71.conduct = .yes ∧ e.refutes check_6afa2c987780_71.conduct = .yes) :=
  outcomes check_6afa2c987780_71 e
example : tests check_6afa2c987780_71 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《绥化市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682749d2a00163
原文节选
第十二条（节选）　城市公园建设应当推广应用绿色照明、清洁能源、雨水收集、再生水利用、园林垃圾资源化利用等环保技术和新产品。
应为事项正反记录核对
-/
def check_e1337683b5ad_12 : Rule :=
  ⟨"城市公园建设", .duty, "推广应用绿色照明、清洁能源、雨水收集、再生水利用、园林垃圾资源化利用等环保技术和新产品"⟩
theorem rule_e1337683b5ad_12 (e : Evidence) :
    (review check_e1337683b5ad_12 e = present check_e1337683b5ad_12.mode ↔ eligible check_e1337683b5ad_12 e ∧
      e.confirms check_e1337683b5ad_12.conduct = .yes ∧ e.refutes check_e1337683b5ad_12.conduct = .no) ∧
    (review check_e1337683b5ad_12 e = absent check_e1337683b5ad_12.mode ↔ eligible check_e1337683b5ad_12 e ∧
      e.confirms check_e1337683b5ad_12.conduct = .no ∧ e.refutes check_e1337683b5ad_12.conduct = .yes) ∧
    (review check_e1337683b5ad_12 e = .conflict ↔ eligible check_e1337683b5ad_12 e ∧
      e.confirms check_e1337683b5ad_12.conduct = .yes ∧ e.refutes check_e1337683b5ad_12.conduct = .yes) :=
  outcomes check_e1337683b5ad_12 e
example : tests check_e1337683b5ad_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《绥化市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bf0b058ac73a3
原文节选
第八条（节选）　停车设施规划、建设应当充分考虑城市功能、人车密度、停车需求以及道路交通承载能力、公共服务水平等因素，科学规划配置停车资源，统筹地上地下空间，集约利用土地，优化停车设施供给结构。
应为事项正反记录核对
-/
def check_ccd3b0747a7a_8 : Rule :=
  ⟨"停车设施规划、建设", .duty, "充分考虑城市功能、人车密度、停车需求以及道路交通承载能力、公共服务水平等因素，科学规划配置停车资源，统筹地上地下空间，集约利用土地，优化停车设施供给结构"⟩
theorem rule_ccd3b0747a7a_8 (e : Evidence) :
    (review check_ccd3b0747a7a_8 e = present check_ccd3b0747a7a_8.mode ↔ eligible check_ccd3b0747a7a_8 e ∧
      e.confirms check_ccd3b0747a7a_8.conduct = .yes ∧ e.refutes check_ccd3b0747a7a_8.conduct = .no) ∧
    (review check_ccd3b0747a7a_8 e = absent check_ccd3b0747a7a_8.mode ↔ eligible check_ccd3b0747a7a_8 e ∧
      e.confirms check_ccd3b0747a7a_8.conduct = .no ∧ e.refutes check_ccd3b0747a7a_8.conduct = .yes) ∧
    (review check_ccd3b0747a7a_8 e = .conflict ↔ eligible check_ccd3b0747a7a_8 e ∧
      e.confirms check_ccd3b0747a7a_8.conduct = .yes ∧ e.refutes check_ccd3b0747a7a_8.conduct = .yes) :=
  outcomes check_ccd3b0747a7a_8 e
example : tests check_ccd3b0747a7a_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《绥化市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201770536ead5080c
原文节选
第十一条（节选）　行政机关公布严重失信主体名单时，应当同时公布名单的列入原因、移出条件以及救济途径。
应为事项正反记录核对
-/
def check_da97ba154304_11 : Rule :=
  ⟨"行政机关公布严重失信主体名单时，", .duty, "同时公布名单的列入原因、移出条件以及救济途径"⟩
theorem rule_da97ba154304_11 (e : Evidence) :
    (review check_da97ba154304_11 e = present check_da97ba154304_11.mode ↔ eligible check_da97ba154304_11 e ∧
      e.confirms check_da97ba154304_11.conduct = .yes ∧ e.refutes check_da97ba154304_11.conduct = .no) ∧
    (review check_da97ba154304_11 e = absent check_da97ba154304_11.mode ↔ eligible check_da97ba154304_11 e ∧
      e.confirms check_da97ba154304_11.conduct = .no ∧ e.refutes check_da97ba154304_11.conduct = .yes) ∧
    (review check_da97ba154304_11 e = .conflict ↔ eligible check_da97ba154304_11 e ∧
      e.confirms check_da97ba154304_11.conduct = .yes ∧ e.refutes check_da97ba154304_11.conduct = .yes) :=
  outcomes check_da97ba154304_11 e
example : tests check_da97ba154304_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《绥化市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201770536ead5080c
原文节选
第十九条（节选）　各级人民政府指定的食品摊区管理部门或者机构应当在食品摊贩经营区域或者临时经营场所配备餐厨废弃物管理人员，设置餐厨废弃物专用收集容器，并保持食品摊区环境卫生整洁。
应为事项正反记录核对
-/
def check_da97ba154304_19 : Rule :=
  ⟨"各级人民政府指定的食品摊区管理部门或者机构", .duty, "在食品摊贩经营区域或者临时经营场所配备餐厨废弃物管理人员，设置餐厨废弃物专用收集容器，并保持食品摊区环境卫生整洁"⟩
theorem rule_da97ba154304_19 (e : Evidence) :
    (review check_da97ba154304_19 e = present check_da97ba154304_19.mode ↔ eligible check_da97ba154304_19 e ∧
      e.confirms check_da97ba154304_19.conduct = .yes ∧ e.refutes check_da97ba154304_19.conduct = .no) ∧
    (review check_da97ba154304_19 e = absent check_da97ba154304_19.mode ↔ eligible check_da97ba154304_19 e ∧
      e.confirms check_da97ba154304_19.conduct = .no ∧ e.refutes check_da97ba154304_19.conduct = .yes) ∧
    (review check_da97ba154304_19 e = .conflict ↔ eligible check_da97ba154304_19 e ∧
      e.confirms check_da97ba154304_19.conduct = .yes ∧ e.refutes check_da97ba154304_19.conduct = .yes) :=
  outcomes check_da97ba154304_19 e
example : tests check_da97ba154304_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

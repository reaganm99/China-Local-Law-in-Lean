import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《周口市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919b9e51075fcd
原文节选
第十七条（节选）　公园建设应当推广应用绿色照明、清洁能源、雨水收集、再生水利用、园林垃圾资源化利用等环保技术和新产品。
应为事项正反记录核对
-/
def check_e469d20e0ef2_17 : Rule :=
  ⟨"公园建设", .duty, "推广应用绿色照明、清洁能源、雨水收集、再生水利用、园林垃圾资源化利用等环保技术和新产品"⟩
theorem rule_e469d20e0ef2_17 (e : Evidence) :
    (review check_e469d20e0ef2_17 e = present check_e469d20e0ef2_17.mode ↔ eligible check_e469d20e0ef2_17 e ∧
      e.confirms check_e469d20e0ef2_17.conduct = .yes ∧ e.refutes check_e469d20e0ef2_17.conduct = .no) ∧
    (review check_e469d20e0ef2_17 e = absent check_e469d20e0ef2_17.mode ↔ eligible check_e469d20e0ef2_17 e ∧
      e.confirms check_e469d20e0ef2_17.conduct = .no ∧ e.refutes check_e469d20e0ef2_17.conduct = .yes) ∧
    (review check_e469d20e0ef2_17 e = .conflict ↔ eligible check_e469d20e0ef2_17 e ∧
      e.confirms check_e469d20e0ef2_17.conduct = .yes ∧ e.refutes check_e469d20e0ef2_17.conduct = .yes) :=
  outcomes check_e469d20e0ef2_17 e
example : tests check_e469d20e0ef2_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《周口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38f04282665
原文节选
第十九条（节选）　建设工程项目用地自取得土地使用权之日起六个月内未开工建设的，建设单位应当进行简易绿化。
应为事项正反记录核对
-/
def check_c638dae2c9b7_19 : Rule :=
  ⟨"建设工程项目用地自取得土地使用权之日起六个月内未开工建设的，建设单位", .duty, "进行简易绿化"⟩
theorem rule_c638dae2c9b7_19 (e : Evidence) :
    (review check_c638dae2c9b7_19 e = present check_c638dae2c9b7_19.mode ↔ eligible check_c638dae2c9b7_19 e ∧
      e.confirms check_c638dae2c9b7_19.conduct = .yes ∧ e.refutes check_c638dae2c9b7_19.conduct = .no) ∧
    (review check_c638dae2c9b7_19 e = absent check_c638dae2c9b7_19.mode ↔ eligible check_c638dae2c9b7_19 e ∧
      e.confirms check_c638dae2c9b7_19.conduct = .no ∧ e.refutes check_c638dae2c9b7_19.conduct = .yes) ∧
    (review check_c638dae2c9b7_19 e = .conflict ↔ eligible check_c638dae2c9b7_19 e ∧
      e.confirms check_c638dae2c9b7_19.conduct = .yes ∧ e.refutes check_c638dae2c9b7_19.conduct = .yes) :=
  outcomes check_c638dae2c9b7_19 e
example : tests check_c638dae2c9b7_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《周口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f721bad47a0
原文节选
第三条（节选）　大气污染防治应当以持续改善大气环境质量为目标，坚持精准治污、科学治污、依法治污的方针，坚持统筹规划、源头防控、分类管理、社会共治。
应为事项正反记录核对
-/
def check_d287388a737c_3 : Rule :=
  ⟨"大气污染防治", .duty, "以持续改善大气环境质量为目标，坚持精准治污、科学治污、依法治污的方针，坚持统筹规划、源头防控、分类管理、社会共治"⟩
theorem rule_d287388a737c_3 (e : Evidence) :
    (review check_d287388a737c_3 e = present check_d287388a737c_3.mode ↔ eligible check_d287388a737c_3 e ∧
      e.confirms check_d287388a737c_3.conduct = .yes ∧ e.refutes check_d287388a737c_3.conduct = .no) ∧
    (review check_d287388a737c_3 e = absent check_d287388a737c_3.mode ↔ eligible check_d287388a737c_3 e ∧
      e.confirms check_d287388a737c_3.conduct = .no ∧ e.refutes check_d287388a737c_3.conduct = .yes) ∧
    (review check_d287388a737c_3 e = .conflict ↔ eligible check_d287388a737c_3 e ∧
      e.confirms check_d287388a737c_3.conduct = .yes ∧ e.refutes check_d287388a737c_3.conduct = .yes) :=
  outcomes check_d287388a737c_3 e
example : tests check_d287388a737c_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《周口市港口和航道条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ed929cb64047c
原文节选
第十五条（节选）　新建、改建、扩建码头工程项目单位应当按照法律、法规以及国家强制性标准同步设计、建设岸电设施。
应为事项正反记录核对
-/
def check_d8893af754f2_15 : Rule :=
  ⟨"新建、改建、扩建码头工程项目单位", .duty, "按照法律、法规以及国家强制性标准同步设计、建设岸电设施"⟩
theorem rule_d8893af754f2_15 (e : Evidence) :
    (review check_d8893af754f2_15 e = present check_d8893af754f2_15.mode ↔ eligible check_d8893af754f2_15 e ∧
      e.confirms check_d8893af754f2_15.conduct = .yes ∧ e.refutes check_d8893af754f2_15.conduct = .no) ∧
    (review check_d8893af754f2_15 e = absent check_d8893af754f2_15.mode ↔ eligible check_d8893af754f2_15 e ∧
      e.confirms check_d8893af754f2_15.conduct = .no ∧ e.refutes check_d8893af754f2_15.conduct = .yes) ∧
    (review check_d8893af754f2_15 e = .conflict ↔ eligible check_d8893af754f2_15 e ∧
      e.confirms check_d8893af754f2_15.conduct = .yes ∧ e.refutes check_d8893af754f2_15.conduct = .yes) :=
  outcomes check_d8893af754f2_15 e
example : tests check_d8893af754f2_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《周口市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7656eb47cb
原文节选
第三十七条（节选）　市、贾鲁河流域县、区人民政府应当根据淮河流域防洪规划和国家、省规定的防洪标准，结合防洪工程实际状况，科学编制本行政区域贾鲁河流域防御洪水预案，并及时修订完善。
应为事项正反记录核对
-/
def check_d6b620e80e3c_37 : Rule :=
  ⟨"市、贾鲁河流域县、区人民政府", .duty, "根据淮河流域防洪规划和国家、省规定的防洪标准，结合防洪工程实际状况，科学编制本行政区域贾鲁河流域防御洪水预案，并及时修订完善"⟩
theorem rule_d6b620e80e3c_37 (e : Evidence) :
    (review check_d6b620e80e3c_37 e = present check_d6b620e80e3c_37.mode ↔ eligible check_d6b620e80e3c_37 e ∧
      e.confirms check_d6b620e80e3c_37.conduct = .yes ∧ e.refutes check_d6b620e80e3c_37.conduct = .no) ∧
    (review check_d6b620e80e3c_37 e = absent check_d6b620e80e3c_37.mode ↔ eligible check_d6b620e80e3c_37 e ∧
      e.confirms check_d6b620e80e3c_37.conduct = .no ∧ e.refutes check_d6b620e80e3c_37.conduct = .yes) ∧
    (review check_d6b620e80e3c_37 e = .conflict ↔ eligible check_d6b620e80e3c_37 e ∧
      e.confirms check_d6b620e80e3c_37.conduct = .yes ∧ e.refutes check_d6b620e80e3c_37.conduct = .yes) :=
  outcomes check_d6b620e80e3c_37 e
example : tests check_d6b620e80e3c_37 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《周口市高标准农田建设保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a771c88e722e8
原文节选
第十二条（节选）　高标准农田建设应当重点加强防洪排涝和抗旱设施配套，完善沟渠、泵站等水利工程，提升应对极端天气能力。
应为事项正反记录核对
-/
def check_04415d1bb956_12 : Rule :=
  ⟨"高标准农田建设", .duty, "重点加强防洪排涝和抗旱设施配套，完善沟渠、泵站等水利工程，提升应对极端天气能力"⟩
theorem rule_04415d1bb956_12 (e : Evidence) :
    (review check_04415d1bb956_12 e = present check_04415d1bb956_12.mode ↔ eligible check_04415d1bb956_12 e ∧
      e.confirms check_04415d1bb956_12.conduct = .yes ∧ e.refutes check_04415d1bb956_12.conduct = .no) ∧
    (review check_04415d1bb956_12 e = absent check_04415d1bb956_12.mode ↔ eligible check_04415d1bb956_12 e ∧
      e.confirms check_04415d1bb956_12.conduct = .no ∧ e.refutes check_04415d1bb956_12.conduct = .yes) ∧
    (review check_04415d1bb956_12 e = .conflict ↔ eligible check_04415d1bb956_12 e ∧
      e.confirms check_04415d1bb956_12.conduct = .yes ∧ e.refutes check_04415d1bb956_12.conduct = .yes) :=
  outcomes check_04415d1bb956_12 e
example : tests check_04415d1bb956_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

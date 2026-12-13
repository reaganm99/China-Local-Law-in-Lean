import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《抚州市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190d9357d4165f7
原文节选
第十五条（节选）　新建、改建、扩建城市道路等建设项目需要迁移、改动既有地下管线的，建设单位应当与既有地下管线权属单位协商实施方案，明确迁移、改动既有地下管线的费用承担、施工期限等事项。
应为事项正反记录核对
-/
def check_d8dcdb765c55_15 : Rule :=
  ⟨"新建、改建、扩建城市道路等建设项目需要迁移、改动既有地下管线的，建设单位", .duty, "与既有地下管线权属单位协商实施方案，明确迁移、改动既有地下管线的费用承担、施工期限等事项"⟩
theorem rule_d8dcdb765c55_15 (e : Evidence) :
    (review check_d8dcdb765c55_15 e = present check_d8dcdb765c55_15.mode ↔ eligible check_d8dcdb765c55_15 e ∧
      e.confirms check_d8dcdb765c55_15.conduct = .yes ∧ e.refutes check_d8dcdb765c55_15.conduct = .no) ∧
    (review check_d8dcdb765c55_15 e = absent check_d8dcdb765c55_15.mode ↔ eligible check_d8dcdb765c55_15 e ∧
      e.confirms check_d8dcdb765c55_15.conduct = .no ∧ e.refutes check_d8dcdb765c55_15.conduct = .yes) ∧
    (review check_d8dcdb765c55_15 e = .conflict ↔ eligible check_d8dcdb765c55_15 e ∧
      e.confirms check_d8dcdb765c55_15.conduct = .yes ∧ e.refutes check_d8dcdb765c55_15.conduct = .yes) :=
  outcomes check_d8dcdb765c55_15 e
example : tests check_d8dcdb765c55_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《抚州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d
原文节选
第四十五条（节选）　经审查研究认为不属于本市法规解释范围，或者不需要作出法规解释的，常务委员会法制工作机构应当予以答复，并报常务委员会备案。
应为事项正反记录核对
-/
def check_69034bfeb53f_45 : Rule :=
  ⟨"经审查研究认为不属于本市法规解释范围，或者不需要作出法规解释的，常务委员会法制工作机构", .duty, "予以答复，并报常务委员会备案"⟩
theorem rule_69034bfeb53f_45 (e : Evidence) :
    (review check_69034bfeb53f_45 e = present check_69034bfeb53f_45.mode ↔ eligible check_69034bfeb53f_45 e ∧
      e.confirms check_69034bfeb53f_45.conduct = .yes ∧ e.refutes check_69034bfeb53f_45.conduct = .no) ∧
    (review check_69034bfeb53f_45 e = absent check_69034bfeb53f_45.mode ↔ eligible check_69034bfeb53f_45 e ∧
      e.confirms check_69034bfeb53f_45.conduct = .no ∧ e.refutes check_69034bfeb53f_45.conduct = .yes) ∧
    (review check_69034bfeb53f_45 e = .conflict ↔ eligible check_69034bfeb53f_45 e ∧
      e.confirms check_69034bfeb53f_45.conduct = .yes ∧ e.refutes check_69034bfeb53f_45.conduct = .yes) :=
  outcomes check_69034bfeb53f_45 e
example : tests check_69034bfeb53f_45 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
原文节选
第七条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_2a8025cadf57_7 : Rule :=
  ⟨"地方立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_2a8025cadf57_7 (e : Evidence) :
    (review check_2a8025cadf57_7 e = present check_2a8025cadf57_7.mode ↔ eligible check_2a8025cadf57_7 e ∧
      e.confirms check_2a8025cadf57_7.conduct = .yes ∧ e.refutes check_2a8025cadf57_7.conduct = .no) ∧
    (review check_2a8025cadf57_7 e = absent check_2a8025cadf57_7.mode ↔ eligible check_2a8025cadf57_7 e ∧
      e.confirms check_2a8025cadf57_7.conduct = .no ∧ e.refutes check_2a8025cadf57_7.conduct = .yes) ∧
    (review check_2a8025cadf57_7 e = .conflict ↔ eligible check_2a8025cadf57_7 e ∧
      e.confirms check_2a8025cadf57_7.conduct = .yes ∧ e.refutes check_2a8025cadf57_7.conduct = .yes) :=
  outcomes check_2a8025cadf57_7 e
example : tests check_2a8025cadf57_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云浮市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bca88da370094
原文节选
第三十条（节选）　住房和城乡建设主管部门应当会同人力资源主管部门开展农村建筑工匠的职业技能培训，提高乡村建筑工匠技术水平。
应为事项正反记录核对
-/
def check_598401ebae92_30 : Rule :=
  ⟨"住房和城乡建设主管部门", .duty, "会同人力资源主管部门开展农村建筑工匠的职业技能培训，提高乡村建筑工匠技术水平"⟩
theorem rule_598401ebae92_30 (e : Evidence) :
    (review check_598401ebae92_30 e = present check_598401ebae92_30.mode ↔ eligible check_598401ebae92_30 e ∧
      e.confirms check_598401ebae92_30.conduct = .yes ∧ e.refutes check_598401ebae92_30.conduct = .no) ∧
    (review check_598401ebae92_30 e = absent check_598401ebae92_30.mode ↔ eligible check_598401ebae92_30 e ∧
      e.confirms check_598401ebae92_30.conduct = .no ∧ e.refutes check_598401ebae92_30.conduct = .yes) ∧
    (review check_598401ebae92_30 e = .conflict ↔ eligible check_598401ebae92_30 e ∧
      e.confirms check_598401ebae92_30.conduct = .yes ∧ e.refutes check_598401ebae92_30.conduct = .yes) :=
  outcomes check_598401ebae92_30 e
example : tests check_598401ebae92_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云浮市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a2107fb38f0948
原文节选
第七条（节选）　单位、家庭和个人应当践行绿色低碳生活方式，履行生活垃圾源头减量和分类投放义务，对产生的生活垃圾承担产生者责任，按照规定缴纳生活垃圾处理费。
应为事项正反记录核对
-/
def check_00da94801d25_7 : Rule :=
  ⟨"单位、家庭和个人", .duty, "践行绿色低碳生活方式，履行生活垃圾源头减量和分类投放义务，对产生的生活垃圾承担产生者责任，按照规定缴纳生活垃圾处理费"⟩
theorem rule_00da94801d25_7 (e : Evidence) :
    (review check_00da94801d25_7 e = present check_00da94801d25_7.mode ↔ eligible check_00da94801d25_7 e ∧
      e.confirms check_00da94801d25_7.conduct = .yes ∧ e.refutes check_00da94801d25_7.conduct = .no) ∧
    (review check_00da94801d25_7 e = absent check_00da94801d25_7.mode ↔ eligible check_00da94801d25_7 e ∧
      e.confirms check_00da94801d25_7.conduct = .no ∧ e.refutes check_00da94801d25_7.conduct = .yes) ∧
    (review check_00da94801d25_7 e = .conflict ↔ eligible check_00da94801d25_7 e ∧
      e.confirms check_00da94801d25_7.conduct = .yes ∧ e.refutes check_00da94801d25_7.conduct = .yes) :=
  outcomes check_00da94801d25_7 e
example : tests check_00da94801d25_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《云浮市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a2107fb38f0948
原文节选
第十三条（节选）　宾馆、饭店、餐馆以及机关、企事业单位、学校等单位应当将其产生的餐厨垃圾交由具备相应资质条件的单位收集、运输、处理。
应为事项正反记录核对
-/
def check_00da94801d25_13 : Rule :=
  ⟨"宾馆、饭店、餐馆以及机关、企事业单位、学校等单位", .duty, "将其产生的餐厨垃圾交由具备相应资质条件的单位收集、运输、处理"⟩
theorem rule_00da94801d25_13 (e : Evidence) :
    (review check_00da94801d25_13 e = present check_00da94801d25_13.mode ↔ eligible check_00da94801d25_13 e ∧
      e.confirms check_00da94801d25_13.conduct = .yes ∧ e.refutes check_00da94801d25_13.conduct = .no) ∧
    (review check_00da94801d25_13 e = absent check_00da94801d25_13.mode ↔ eligible check_00da94801d25_13 e ∧
      e.confirms check_00da94801d25_13.conduct = .no ∧ e.refutes check_00da94801d25_13.conduct = .yes) ∧
    (review check_00da94801d25_13 e = .conflict ↔ eligible check_00da94801d25_13 e ∧
      e.confirms check_00da94801d25_13.conduct = .yes ∧ e.refutes check_00da94801d25_13.conduct = .yes) :=
  outcomes check_00da94801d25_13 e
example : tests check_00da94801d25_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

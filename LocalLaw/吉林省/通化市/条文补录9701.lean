import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《通化市人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef41aaa40679e
原文节选
第五条（节选）　必要时，可以随时召开。
可选事项正反记录核对
-/
def check_9b4706e3e2e7_5 : Rule :=
  ⟨"必要时，", .choice, "随时召开"⟩
theorem rule_9b4706e3e2e7_5 (e : Evidence) :
    (review check_9b4706e3e2e7_5 e = present check_9b4706e3e2e7_5.mode ↔ eligible check_9b4706e3e2e7_5 e ∧
      e.confirms check_9b4706e3e2e7_5.conduct = .yes ∧ e.refutes check_9b4706e3e2e7_5.conduct = .no) ∧
    (review check_9b4706e3e2e7_5 e = absent check_9b4706e3e2e7_5.mode ↔ eligible check_9b4706e3e2e7_5 e ∧
      e.confirms check_9b4706e3e2e7_5.conduct = .no ∧ e.refutes check_9b4706e3e2e7_5.conduct = .yes) ∧
    (review check_9b4706e3e2e7_5 e = .conflict ↔ eligible check_9b4706e3e2e7_5 e ∧
      e.confirms check_9b4706e3e2e7_5.conduct = .yes ∧ e.refutes check_9b4706e3e2e7_5.conduct = .yes) :=
  outcomes check_9b4706e3e2e7_5 e
example : tests check_9b4706e3e2e7_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《通化市人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef41aaa40679e
原文节选
第二十七条（节选）　在专门委员会会议上答复的，主任会议认为必要时，可以将答复质询案的情况报告印发常务委员会会议。
可选事项正反记录核对
-/
def check_9b4706e3e2e7_27 : Rule :=
  ⟨"在专门委员会会议上答复的，主任会议认为必要时，", .choice, "将答复质询案的情况报告印发常务委员会会议"⟩
theorem rule_9b4706e3e2e7_27 (e : Evidence) :
    (review check_9b4706e3e2e7_27 e = present check_9b4706e3e2e7_27.mode ↔ eligible check_9b4706e3e2e7_27 e ∧
      e.confirms check_9b4706e3e2e7_27.conduct = .yes ∧ e.refutes check_9b4706e3e2e7_27.conduct = .no) ∧
    (review check_9b4706e3e2e7_27 e = absent check_9b4706e3e2e7_27.mode ↔ eligible check_9b4706e3e2e7_27 e ∧
      e.confirms check_9b4706e3e2e7_27.conduct = .no ∧ e.refutes check_9b4706e3e2e7_27.conduct = .yes) ∧
    (review check_9b4706e3e2e7_27 e = .conflict ↔ eligible check_9b4706e3e2e7_27 e ∧
      e.confirms check_9b4706e3e2e7_27.conduct = .yes ∧ e.refutes check_9b4706e3e2e7_27.conduct = .yes) :=
  outcomes check_9b4706e3e2e7_27 e
example : tests check_9b4706e3e2e7_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文节选
第二十二条（节选）　市人民代表大会会议应当运用现代信息技术，推进会议文件资料电子化，为代表履职提供便利。
应为事项正反记录核对
-/
def check_cad2e06e1f75_22 : Rule :=
  ⟨"市人民代表大会会议", .duty, "运用现代信息技术，推进会议文件资料电子化，为代表履职提供便利"⟩
theorem rule_cad2e06e1f75_22 (e : Evidence) :
    (review check_cad2e06e1f75_22 e = present check_cad2e06e1f75_22.mode ↔ eligible check_cad2e06e1f75_22 e ∧
      e.confirms check_cad2e06e1f75_22.conduct = .yes ∧ e.refutes check_cad2e06e1f75_22.conduct = .no) ∧
    (review check_cad2e06e1f75_22 e = absent check_cad2e06e1f75_22.mode ↔ eligible check_cad2e06e1f75_22 e ∧
      e.confirms check_cad2e06e1f75_22.conduct = .no ∧ e.refutes check_cad2e06e1f75_22.conduct = .yes) ∧
    (review check_cad2e06e1f75_22 e = .conflict ↔ eligible check_cad2e06e1f75_22 e ∧
      e.confirms check_cad2e06e1f75_22.conduct = .yes ∧ e.refutes check_cad2e06e1f75_22.conduct = .yes) :=
  outcomes check_cad2e06e1f75_22 e
example : tests check_cad2e06e1f75_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文节选
第四十九条（节选）　各代表团审议议案和有关报告的时候，有关部门应当派负责人员到会听取意见，回答代表提出的询问。
应为事项正反记录核对
-/
def check_cad2e06e1f75_49 : Rule :=
  ⟨"各代表团审议议案和有关报告的时候，有关部门", .duty, "派负责人员到会听取意见，回答代表提出的询问"⟩
theorem rule_cad2e06e1f75_49 (e : Evidence) :
    (review check_cad2e06e1f75_49 e = present check_cad2e06e1f75_49.mode ↔ eligible check_cad2e06e1f75_49 e ∧
      e.confirms check_cad2e06e1f75_49.conduct = .yes ∧ e.refutes check_cad2e06e1f75_49.conduct = .no) ∧
    (review check_cad2e06e1f75_49 e = absent check_cad2e06e1f75_49.mode ↔ eligible check_cad2e06e1f75_49 e ∧
      e.confirms check_cad2e06e1f75_49.conduct = .no ∧ e.refutes check_cad2e06e1f75_49.conduct = .yes) ∧
    (review check_cad2e06e1f75_49 e = .conflict ↔ eligible check_cad2e06e1f75_49 e ∧
      e.confirms check_cad2e06e1f75_49.conduct = .yes ∧ e.refutes check_cad2e06e1f75_49.conduct = .yes) :=
  outcomes check_cad2e06e1f75_49 e
example : tests check_cad2e06e1f75_49 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《通化市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d89af2f4e36f5
原文节选
第十七条（节选）　物业使用人应当履行除第一款第五项、第六项规定以外的相应义务。
应为事项正反记录核对
-/
def check_60b93c32470a_17 : Rule :=
  ⟨"物业使用人", .duty, "履行除第一款第五项、第六项规定以外的相应义务"⟩
theorem rule_60b93c32470a_17 (e : Evidence) :
    (review check_60b93c32470a_17 e = present check_60b93c32470a_17.mode ↔ eligible check_60b93c32470a_17 e ∧
      e.confirms check_60b93c32470a_17.conduct = .yes ∧ e.refutes check_60b93c32470a_17.conduct = .no) ∧
    (review check_60b93c32470a_17 e = absent check_60b93c32470a_17.mode ↔ eligible check_60b93c32470a_17 e ∧
      e.confirms check_60b93c32470a_17.conduct = .no ∧ e.refutes check_60b93c32470a_17.conduct = .yes) ∧
    (review check_60b93c32470a_17 e = .conflict ↔ eligible check_60b93c32470a_17 e ∧
      e.confirms check_60b93c32470a_17.conduct = .yes ∧ e.refutes check_60b93c32470a_17.conduct = .yes) :=
  outcomes check_60b93c32470a_17 e
example : tests check_60b93c32470a_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《通化市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0476c31a5e5c
原文节选
第二十四条（节选）　被征收房屋价值评估应当综合考虑被征收房屋的区位、用途、建筑结构、新旧程度、建筑面积以及占地面积、土地使用权等影响被征收房屋价值的因素。
应为事项正反记录核对
-/
def check_bd5c2bb2fe08_24 : Rule :=
  ⟨"被征收房屋价值评估", .duty, "综合考虑被征收房屋的区位、用途、建筑结构、新旧程度、建筑面积以及占地面积、土地使用权等影响被征收房屋价值的因素"⟩
theorem rule_bd5c2bb2fe08_24 (e : Evidence) :
    (review check_bd5c2bb2fe08_24 e = present check_bd5c2bb2fe08_24.mode ↔ eligible check_bd5c2bb2fe08_24 e ∧
      e.confirms check_bd5c2bb2fe08_24.conduct = .yes ∧ e.refutes check_bd5c2bb2fe08_24.conduct = .no) ∧
    (review check_bd5c2bb2fe08_24 e = absent check_bd5c2bb2fe08_24.mode ↔ eligible check_bd5c2bb2fe08_24 e ∧
      e.confirms check_bd5c2bb2fe08_24.conduct = .no ∧ e.refutes check_bd5c2bb2fe08_24.conduct = .yes) ∧
    (review check_bd5c2bb2fe08_24 e = .conflict ↔ eligible check_bd5c2bb2fe08_24 e ∧
      e.confirms check_bd5c2bb2fe08_24.conduct = .yes ∧ e.refutes check_bd5c2bb2fe08_24.conduct = .yes) :=
  outcomes check_bd5c2bb2fe08_24 e
example : tests check_bd5c2bb2fe08_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《通化市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0476c31a5e5c
原文节选
第四十条（节选）　停产停业损失补偿应当按照省人民政府制定的标准执行。
应为事项正反记录核对
-/
def check_bd5c2bb2fe08_40 : Rule :=
  ⟨"停产停业损失补偿", .duty, "按照省人民政府制定的标准执行"⟩
theorem rule_bd5c2bb2fe08_40 (e : Evidence) :
    (review check_bd5c2bb2fe08_40 e = present check_bd5c2bb2fe08_40.mode ↔ eligible check_bd5c2bb2fe08_40 e ∧
      e.confirms check_bd5c2bb2fe08_40.conduct = .yes ∧ e.refutes check_bd5c2bb2fe08_40.conduct = .no) ∧
    (review check_bd5c2bb2fe08_40 e = absent check_bd5c2bb2fe08_40.mode ↔ eligible check_bd5c2bb2fe08_40 e ∧
      e.confirms check_bd5c2bb2fe08_40.conduct = .no ∧ e.refutes check_bd5c2bb2fe08_40.conduct = .yes) ∧
    (review check_bd5c2bb2fe08_40 e = .conflict ↔ eligible check_bd5c2bb2fe08_40 e ∧
      e.confirms check_bd5c2bb2fe08_40.conduct = .yes ∧ e.refutes check_bd5c2bb2fe08_40.conduct = .yes) :=
  outcomes check_bd5c2bb2fe08_40 e
example : tests check_bd5c2bb2fe08_40 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文节选
第六条（节选）　地方立法应当从本市实际出发，体现地方特色，具有针对性和可执行性，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任。
应为事项正反记录核对
-/
def check_1eeca84e8c15_6 : Rule :=
  ⟨"地方立法", .duty, "从本市实际出发，体现地方特色，具有针对性和可执行性，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任"⟩
theorem rule_1eeca84e8c15_6 (e : Evidence) :
    (review check_1eeca84e8c15_6 e = present check_1eeca84e8c15_6.mode ↔ eligible check_1eeca84e8c15_6 e ∧
      e.confirms check_1eeca84e8c15_6.conduct = .yes ∧ e.refutes check_1eeca84e8c15_6.conduct = .no) ∧
    (review check_1eeca84e8c15_6 e = absent check_1eeca84e8c15_6.mode ↔ eligible check_1eeca84e8c15_6 e ∧
      e.confirms check_1eeca84e8c15_6.conduct = .no ∧ e.refutes check_1eeca84e8c15_6.conduct = .yes) ∧
    (review check_1eeca84e8c15_6 e = .conflict ↔ eligible check_1eeca84e8c15_6 e ∧
      e.confirms check_1eeca84e8c15_6.conduct = .yes ∧ e.refutes check_1eeca84e8c15_6.conduct = .yes) :=
  outcomes check_1eeca84e8c15_6 e
example : tests check_1eeca84e8c15_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《通化市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018824a1d0327734
原文节选
第十条（节选）　在已建成和规划建设的热电联产集中供热范围内，不得新建、扩建除调峰锅炉以外的永久性供热燃煤锅炉。
禁止事项正反记录核对
-/
def check_46eb281add11_10 : Rule :=
  ⟨"在已建成和规划建设的热电联产集中供热范围内，", .ban, "新建、扩建除调峰锅炉以外的永久性供热燃煤锅炉"⟩
theorem rule_46eb281add11_10 (e : Evidence) :
    (review check_46eb281add11_10 e = present check_46eb281add11_10.mode ↔ eligible check_46eb281add11_10 e ∧
      e.confirms check_46eb281add11_10.conduct = .yes ∧ e.refutes check_46eb281add11_10.conduct = .no) ∧
    (review check_46eb281add11_10 e = absent check_46eb281add11_10.mode ↔ eligible check_46eb281add11_10 e ∧
      e.confirms check_46eb281add11_10.conduct = .no ∧ e.refutes check_46eb281add11_10.conduct = .yes) ∧
    (review check_46eb281add11_10 e = .conflict ↔ eligible check_46eb281add11_10 e ∧
      e.confirms check_46eb281add11_10.conduct = .yes ∧ e.refutes check_46eb281add11_10.conduct = .yes) :=
  outcomes check_46eb281add11_10 e
example : tests check_46eb281add11_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

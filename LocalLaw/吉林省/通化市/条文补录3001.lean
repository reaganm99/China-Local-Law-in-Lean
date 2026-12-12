import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《通化市人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef41aaa40679e
原文节选
第二十八条（节选）　罢免案应当写明罢免理由。
明示记载内容核对
-/
def check_9b4706e3e2e7_28 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_9b4706e3e2e7_28 (e : Evidence) :
    review check_9b4706e3e2e7_28 e = .unmet ↔ deficient check_9b4706e3e2e7_28 e :=
  gap_iff check_9b4706e3e2e7_28 e
example : tests check_9b4706e3e2e7_28 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《通化市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ef40e90926677
原文节选
第三十三条（节选）　质询案应当写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_f389d2a4726d_33 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_f389d2a4726d_33 (e : Evidence) :
    review check_f389d2a4726d_33 e = .unmet ↔ deficient check_f389d2a4726d_33 e :=
  gap_iff check_f389d2a4726d_33 e
example : tests check_f389d2a4726d_33 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文节选
第二十三条（节选）　议案应当写明案由、案据和方案。
明示记载内容核对
-/
def check_cad2e06e1f75_23 : Rule := ⟨"议案", .record, none, "写明", "案由、案据和方案", []⟩
theorem rule_cad2e06e1f75_23 (e : Evidence) :
    review check_cad2e06e1f75_23 e = .unmet ↔ deficient check_cad2e06e1f75_23 e :=
  gap_iff check_cad2e06e1f75_23 e
example : tests check_cad2e06e1f75_23 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文节选
第四十四条（节选）　罢免案应当写明罢免理由。
明示记载内容核对
-/
def check_cad2e06e1f75_44 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_cad2e06e1f75_44 (e : Evidence) :
    review check_cad2e06e1f75_44 e = .unmet ↔ deficient check_cad2e06e1f75_44 e :=
  gap_iff check_cad2e06e1f75_44 e
example : tests check_cad2e06e1f75_44 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文节选
第四十五条（节选）　罢免案应当写明罢免理由。
明示记载内容核对
-/
def check_cad2e06e1f75_45 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_cad2e06e1f75_45 (e : Evidence) :
    review check_cad2e06e1f75_45 e = .unmet ↔ deficient check_cad2e06e1f75_45 e :=
  gap_iff check_cad2e06e1f75_45 e
example : tests check_cad2e06e1f75_45 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文节选
第五十条（节选）　质询案应当写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_cad2e06e1f75_50 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_cad2e06e1f75_50 (e : Evidence) :
    review check_cad2e06e1f75_50 e = .unmet ↔ deficient check_cad2e06e1f75_50 e :=
  gap_iff check_cad2e06e1f75_50 e
example : tests check_cad2e06e1f75_50 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《通化市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0476c31a5e5c
原文节选
第三十条（节选）　被征收房屋价值中应当包括房屋装饰装修价值、附属设施价值以及附属于该房屋的国有土地使用权的价值。
明确事项核对
-/
def check_bd5c2bb2fe08_30 : Rule := ⟨"被征收房屋价值中", .specify, none, "包括", "房屋装饰装修价值、附属设施价值以及附属于该房屋的国有土地使用权的价值", []⟩
theorem rule_bd5c2bb2fe08_30 (e : Evidence) :
    review check_bd5c2bb2fe08_30 e = .unmet ↔ deficient check_bd5c2bb2fe08_30 e :=
  gap_iff check_bd5c2bb2fe08_30 e
example : tests check_bd5c2bb2fe08_30 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《通化市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0476c31a5e5c
原文节选
第五十条（节选）　强制执行申请书应当附具补偿金额和专户存储账号、产权调换房屋和周转用房的地点和面积等材料。
附件内容核对
-/
def check_bd5c2bb2fe08_50 : Rule := ⟨"强制执行申请书", .attach, none, "附具", "补偿金额和专户存储账号、产权调换房屋和周转用房的地点和面积等材料", []⟩
theorem rule_bd5c2bb2fe08_50 (e : Evidence) :
    review check_bd5c2bb2fe08_50 e = .unmet ↔ deficient check_bd5c2bb2fe08_50 e :=
  gap_iff check_bd5c2bb2fe08_50 e
example : tests check_bd5c2bb2fe08_50 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文节选
第五十二条（节选）　向省人民代表大会常务委员会报请批准地方性法规应当提交报请批准的书面报告、地方性法规文本及其合法性说明，
文书及材料核对
-/
def check_1eeca84e8c15_52 : Rule := ⟨"向省人民代表大会常务委员会报请批准地方性法规", .submit, none, "提交", "报请批准的书面报告、地方性法规文本及其合法性说明", []⟩
theorem rule_1eeca84e8c15_52 (e : Evidence) :
    review check_1eeca84e8c15_52 e = .unmet ↔ deficient check_1eeca84e8c15_52 e :=
  gap_iff check_1eeca84e8c15_52 e
example : tests check_1eeca84e8c15_52 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement

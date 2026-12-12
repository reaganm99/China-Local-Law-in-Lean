import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《日喀则市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018904c9477a353f
原文节选
第十八条（节选）　向常务委员会提出议案，应当同时报送议案文本和说明。
文书及材料核对
-/
def check_f515d6b96ae2_18 : Rule := ⟨"向常务委员会提出议案，", .submit, some "同时", "报送", "议案文本和说明", []⟩
theorem rule_f515d6b96ae2_18 (e : Evidence) :
    review check_f515d6b96ae2_18 e = .unmet ↔ deficient check_f515d6b96ae2_18 e :=
  gap_iff check_f515d6b96ae2_18 e
example : tests check_f515d6b96ae2_18 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《日喀则市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018904c9477a353f
原文节选
第三十条（节选）　质询案应当写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_f515d6b96ae2_30 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_f515d6b96ae2_30 (e : Evidence) :
    review check_f515d6b96ae2_30 e = .unmet ↔ deficient check_f515d6b96ae2_30 e :=
  gap_iff check_f515d6b96ae2_30 e
example : tests check_f515d6b96ae2_30 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文节选
第四十六条（节选）　罢免案应当写明罢免理由。
明示记载内容核对
-/
def check_64f67de40245_46 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_64f67de40245_46 (e : Evidence) :
    review check_64f67de40245_46 e = .unmet ↔ deficient check_64f67de40245_46 e :=
  gap_iff check_64f67de40245_46 e
example : tests check_64f67de40245_46 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文节选
第四十九条（节选）　质询案应当写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_64f67de40245_49 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_64f67de40245_49 (e : Evidence) :
    review check_64f67de40245_49 e = .unmet ↔ deficient check_64f67de40245_49 e :=
  gap_iff check_64f67de40245_49 e
example : tests check_64f67de40245_49 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《日喀则市城市公园管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b202c66a34987
原文节选
第七条（节选）　城市公园名录应当包括公园名称、类别、位置、面积、四至边界、管理单位、监管单位和联系方式等内容。
明确事项核对
-/
def check_59fb2faa2dd2_7 : Rule := ⟨"城市公园名录", .specify, none, "包括", "公园名称、类别、位置、面积、四至边界、管理单位、监管单位和联系方式等内容", []⟩
theorem rule_59fb2faa2dd2_7 (e : Evidence) :
    review check_59fb2faa2dd2_7 e = .unmet ↔ deficient check_59fb2faa2dd2_7 e :=
  gap_iff check_59fb2faa2dd2_7 e
example : tests check_59fb2faa2dd2_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《日喀则市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a9348b07be
原文节选
第八条（节选）　城镇供水专项规划应当包括城镇供水地下管网系统、城镇水资源中长期供求、供水水源、节水、污水资源化和水资源保护等内容。
明确事项核对
-/
def check_ce05725505c1_8 : Rule := ⟨"城镇供水专项规划", .specify, none, "包括", "城镇供水地下管网系统、城镇水资源中长期供求、供水水源、节水、污水资源化和水资源保护等内容", []⟩
theorem rule_ce05725505c1_8 (e : Evidence) :
    review check_ce05725505c1_8 e = .unmet ↔ deficient check_ce05725505c1_8 e :=
  gap_iff check_ce05725505c1_8 e
example : tests check_ce05725505c1_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《日喀则市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a9348b07be
原文节选
第二十九条（节选）　城镇供水企业与用户应当签订供水用水合同，
签署事项核对
-/
def check_ce05725505c1_29 : Rule := ⟨"城镇供水企业与用户", .sign, none, "签订", "供水用水合同", []⟩
theorem rule_ce05725505c1_29 (e : Evidence) :
    review check_ce05725505c1_29 e = .unmet ↔ deficient check_ce05725505c1_29 e :=
  gap_iff check_ce05725505c1_29 e
example : tests check_ce05725505c1_29 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement

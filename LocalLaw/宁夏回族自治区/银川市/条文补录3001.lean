import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《银川市中小学生人身伤害事故防范与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823a62c65c6
原文节选
第十九条（节选）　经调解，当事人对事故处理达成一致意见的，应当签定事故处理协议。
签署事项核对
-/
def check_77ce52110c66_19 : Rule := ⟨"经调解，当事人对事故处理达成一致意见的，", .sign, none, "签定", "事故处理协议", []⟩
theorem rule_77ce52110c66_19 (e : Evidence) :
    review check_77ce52110c66_19 e = .unmet ↔ deficient check_77ce52110c66_19 e :=
  gap_iff check_77ce52110c66_19 e
example : tests check_77ce52110c66_19 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《银川市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fbea60f8e
原文节选
第三十八条（节选）　地方性法规应当包括法规名称、立法目的、立法依据和原则、适用范围、权利义务、法律责任、执法主体、生效时间等基本内容。
明确事项核对
-/
def check_008ac7551bd8_38 : Rule := ⟨"地方性法规", .specify, none, "包括", "法规名称、立法目的、立法依据和原则、适用范围、权利义务、法律责任、执法主体、生效时间等基本内容", []⟩
theorem rule_008ac7551bd8_38 (e : Evidence) :
    review check_008ac7551bd8_38 e = .unmet ↔ deficient check_008ac7551bd8_38 e :=
  gap_iff check_008ac7551bd8_38 e
example : tests check_008ac7551bd8_38 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文节选
第四十条（节选）　收缴加价水费，应当出具自治区统一印制的票据。
文书及材料核对
-/
def check_148f56f02fb0_40 : Rule := ⟨"收缴加价水费，", .submit, none, "出具", "自治区统一印制的票据", []⟩
theorem rule_148f56f02fb0_40 (e : Evidence) :
    review check_148f56f02fb0_40 e = .unmet ↔ deficient check_148f56f02fb0_40 e :=
  gap_iff check_148f56f02fb0_40 e
example : tests check_148f56f02fb0_40 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《银川市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f90eb2282cc9
原文节选
第三十一条（节选）　新开发区域、旧城改造等综合开发建设规划方案，应当包括环境卫生设施的内容，
明确事项核对
-/
def check_0375b653bad7_31 : Rule := ⟨"新开发区域、旧城改造等综合开发建设规划方案，", .specify, none, "包括", "环境卫生设施的内容", []⟩
theorem rule_0375b653bad7_31 (e : Evidence) :
    review check_0375b653bad7_31 e = .unmet ↔ deficient check_0375b653bad7_31 e :=
  gap_iff check_0375b653bad7_31 e
example : tests check_0375b653bad7_31 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《银川市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072170bc25be
原文节选
第二十五条（节选）　商品房销售，当事人双方应当签订书面合同。
签署事项核对
-/
def check_1b968d79ad37_25 : Rule := ⟨"商品房销售，当事人双方", .sign, none, "签订", "书面合同", []⟩
theorem rule_1b968d79ad37_25 (e : Evidence) :
    review check_1b968d79ad37_25 e = .unmet ↔ deficient check_1b968d79ad37_25 e :=
  gap_iff check_1b968d79ad37_25 e
example : tests check_1b968d79ad37_25 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《银川市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ec7c86028
原文节选
第二十三条（节选）　各级人民政府法制机构在行政执法责任监督检查及考核中，对发现的问题应当作出《行政执法督察书》，
文书及材料核对
-/
def check_2ce60144cea6_23 : Rule := ⟨"各级人民政府法制机构在行政执法责任监督检查及考核中，对发现的问题", .submit, none, "作出", "《行政执法督察书》", []⟩
theorem rule_2ce60144cea6_23 (e : Evidence) :
    review check_2ce60144cea6_23 e = .unmet ↔ deficient check_2ce60144cea6_23 e :=
  gap_iff check_2ce60144cea6_23 e
example : tests check_2ce60144cea6_23 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement

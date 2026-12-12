import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文节选
第二十二条（节选）　委托起草应当签订委托起草合同，
签署事项核对
-/
def check_f3d48d5c2350_22 : Rule := ⟨"委托起草", .sign, none, "签订", "委托起草合同", []⟩
theorem rule_f3d48d5c2350_22 (e : Evidence) :
    review check_f3d48d5c2350_22 e = .unmet ↔ deficient check_f3d48d5c2350_22 e :=
  gap_iff check_f3d48d5c2350_22 e
example : tests check_f3d48d5c2350_22 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《连云港市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61d209345a2b
原文节选
第六十三条（节选）　市人民政府规章和规范性文件报送备案应当包括备案报告、文本、说明和对照表的纸质材料，
明确事项核对
-/
def check_f3d48d5c2350_63 : Rule := ⟨"市人民政府规章和规范性文件报送备案", .specify, none, "包括", "备案报告、文本、说明和对照表的纸质材料", []⟩
theorem rule_f3d48d5c2350_63 (e : Evidence) :
    review check_f3d48d5c2350_63 e = .unmet ↔ deficient check_f3d48d5c2350_63 e :=
  gap_iff check_f3d48d5c2350_63 e
example : tests check_f3d48d5c2350_63 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《连云港市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175df9739ae11d8
原文节选
第四十四条（节选）　旅游经营者提供服务，应当出具合法票据，
文书及材料核对
-/
def check_1f5b34e1be37_44 : Rule := ⟨"旅游经营者提供服务，", .submit, none, "出具", "合法票据", []⟩
theorem rule_1f5b34e1be37_44 (e : Evidence) :
    review check_1f5b34e1be37_44 e = .unmet ↔ deficient check_1f5b34e1be37_44 e :=
  gap_iff check_1f5b34e1be37_44 e
example : tests check_1f5b34e1be37_44 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《连云港市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08511e8823851
原文节选
第十七条（节选）　河湖管理保护方案应当包括河湖管理保护的总体目标、阶段性任务、具体措施等内容。
明确事项核对
-/
def check_57a5cf561ff8_17 : Rule := ⟨"河湖管理保护方案", .specify, none, "包括", "河湖管理保护的总体目标、阶段性任务、具体措施等内容", []⟩
theorem rule_57a5cf561ff8_17 (e : Evidence) :
    review check_57a5cf561ff8_17 e = .unmet ↔ deficient check_57a5cf561ff8_17 e :=
  gap_iff check_57a5cf561ff8_17 e
example : tests check_57a5cf561ff8_17 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《连云港市滨海湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b389e6e2f
原文节选
第十三条（节选）　滨海湿地名录应当明确滨海湿地的名称、类型、保护级别、保护范围、主管部门、管理单位等内容。
明确事项核对
-/
def check_d34e704fd617_13 : Rule := ⟨"滨海湿地名录", .specify, none, "明确", "滨海湿地的名称、类型、保护级别、保护范围、主管部门、管理单位等内容", []⟩
theorem rule_d34e704fd617_13 (e : Evidence) :
    review check_d34e704fd617_13 e = .unmet ↔ deficient check_d34e704fd617_13 e :=
  gap_iff check_d34e704fd617_13 e
example : tests check_d34e704fd617_13 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement

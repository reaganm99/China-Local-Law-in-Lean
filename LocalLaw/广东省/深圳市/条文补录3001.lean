import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《深圳市义工服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e631332551
原文节选
第十六条（节选）　义工服务组织的章程应当包括义工和团体义工的登记、义工的权利和义务、义工服务组织的产生，
明确事项核对
-/
def check_859ead5dff3e_16 : Rule := ⟨"义工服务组织的章程", .specify, none, "包括", "义工和团体义工的登记、义工的权利和义务、义工服务组织的产生", []⟩
theorem rule_859ead5dff3e_16 (e : Evidence) :
    review check_859ead5dff3e_16 e = .unmet ↔ deficient check_859ead5dff3e_16 e :=
  gap_iff check_859ead5dff3e_16 e
example : tests check_859ead5dff3e_16 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《深圳市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e70a70262f
原文节选
第三条（节选）　办理建议、批评和意见，应当明确职责、精心组织、讲求实效。
明确事项核对
-/
def check_abd9cb42a643_3 : Rule := ⟨"办理建议、批评和意见，", .specify, none, "明确", "职责、精心组织、讲求实效", []⟩
theorem rule_abd9cb42a643_3 (e : Evidence) :
    review check_abd9cb42a643_3 e = .unmet ↔ deficient check_abd9cb42a643_3 e :=
  gap_iff check_abd9cb42a643_3 e
example : tests check_abd9cb42a643_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《深圳市公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37
原文节选
第四十六条（节选）　上报市政府批准时应当同时提交听证会纪要、听证会笔录和有关材料。
文书及材料核对
-/
def check_0549520b35d8_46 : Rule := ⟨"上报市政府批准时", .submit, some "同时", "提交", "听证会纪要、听证会笔录和有关材料", []⟩
theorem rule_0549520b35d8_46 (e : Evidence) :
    review check_0549520b35d8_46 e = .unmet ↔ deficient check_0549520b35d8_46 e :=
  gap_iff check_0549520b35d8_46 e
example : tests check_0549520b35d8_46 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .unmet, .pending, .pending, .outside, .pending, .unmet] := by rfl

/- 《深圳市员工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9
原文节选
第十五条（节选）　用人单位支付工资应当制作工资支付表。
文书及材料核对
-/
def check_6ddc9235b69d_15 : Rule := ⟨"用人单位支付工资", .submit, none, "制作", "工资支付表", []⟩
theorem rule_6ddc9235b69d_15 (e : Evidence) :
    review check_6ddc9235b69d_15 e = .unmet ↔ deficient check_6ddc9235b69d_15 e :=
  gap_iff check_6ddc9235b69d_15 e
example : tests check_6ddc9235b69d_15 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《深圳市职业训练条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3692e2270
原文节选
第二十二条（节选）　训练合同应当明确训练目标、内容、形式、期限、双方权利、义务以及费用承担、违约责任等内容。
明确事项核对
-/
def check_7dfff63d680e_22 : Rule := ⟨"训练合同", .specify, none, "明确", "训练目标、内容、形式、期限、双方权利、义务以及费用承担、违约责任等内容", []⟩
theorem rule_7dfff63d680e_22 (e : Evidence) :
    review check_7dfff63d680e_22 e = .unmet ↔ deficient check_7dfff63d680e_22 e :=
  gap_iff check_7dfff63d680e_22 e
example : tests check_7dfff63d680e_22 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement

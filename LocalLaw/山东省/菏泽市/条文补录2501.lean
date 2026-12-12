import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《菏泽市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc77d2465502
原文节选
第十四条（节选）　承办单位对不属于本单位职责范围的诉求，应当按照规定提供材料申请退回工单。
行动与明示依据核对
-/
def check_53de64e33115_14 : Rule := ⟨"承办单位对不属于本单位职责范围的诉求，", .reference, "按照规定", "提供材料申请退回工单"⟩
theorem rule_53de64e33115_14 (e : Evidence) :
    review check_53de64e33115_14 e = .met ↔ fulfilled check_53de64e33115_14 e :=
  met_iff check_53de64e33115_14 e
example : tests check_53de64e33115_14 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《菏泽市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f052fd1fd2a9f
原文节选
第十五条（节选）　市、县（区）人民政府及其有关部门应当依法加强对行业协会、商会收费、评比、认证的监督检查。
行动合法性核对
-/
def check_0a599f01b7f1_15 : Rule := ⟨"市、县（区）人民政府及其有关部门", .lawful, "依法", "加强对行业协会、商会收费、评比、认证的监督检查"⟩
theorem rule_0a599f01b7f1_15 (e : Evidence) :
    review check_0a599f01b7f1_15 e = .met ↔ fulfilled check_0a599f01b7f1_15 e :=
  met_iff check_0a599f01b7f1_15 e
example : tests check_0a599f01b7f1_15 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《菏泽市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352026301dc8
原文节选
第十四条（节选）　市、县（区）、乡镇人民政府及有关部门应当充分考虑乡村儿童需求，
办理程度核对
-/
def check_6fca230784dc_14 : Rule := ⟨"市、县（区）、乡镇人民政府及有关部门", .quality, "充分", "考虑乡村儿童需求"⟩
theorem rule_6fca230784dc_14 (e : Evidence) :
    review check_6fca230784dc_14 e = .met ↔ fulfilled check_6fca230784dc_14 e :=
  met_iff check_6fca230784dc_14 e
example : tests check_6fca230784dc_14 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《菏泽市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192bc8207434bee
原文节选
第十二条（节选）　编制地方立法规划和年度立法工作计划，应当认真研究代表提出的有关议案、建议，
办理程度核对
-/
def check_fa0e2ee84748_12 : Rule := ⟨"编制地方立法规划和年度立法工作计划，", .quality, "认真", "研究代表提出的有关议案、建议"⟩
theorem rule_fa0e2ee84748_12 (e : Evidence) :
    review check_fa0e2ee84748_12 e = .met ↔ fulfilled check_fa0e2ee84748_12 e :=
  met_iff check_fa0e2ee84748_12 e
example : tests check_fa0e2ee84748_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《菏泽市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246cb9ee6b6a
原文节选
第五条（节选）　镇（乡）人民政府和街道办事处应当按照职责做好土壤生态保护、农业投入品及其废弃物的监督管理等土壤污染防治相关工作。
行动与明示依据核对
-/
def check_b2a94ee0afa3_5 : Rule := ⟨"镇（乡）人民政府和街道办事处", .reference, "按照职责", "做好土壤生态保护、农业投入品及其废弃物的监督管理等土壤污染防治相关工作"⟩
theorem rule_b2a94ee0afa3_5 (e : Evidence) :
    review check_b2a94ee0afa3_5 e = .met ↔ fulfilled check_b2a94ee0afa3_5 e :=
  met_iff check_b2a94ee0afa3_5 e
example : tests check_b2a94ee0afa3_5 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《菏泽市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a5a21c591a
原文节选
第十九条（节选）　城市绿化应当优先选用乡土植物，
行动优先性核对
-/
def check_599dd72c644a_19 : Rule := ⟨"城市绿化", .priority, "优先", "选用乡土植物"⟩
theorem rule_599dd72c644a_19 (e : Evidence) :
    review check_599dd72c644a_19 e = .met ↔ fulfilled check_599dd72c644a_19 e :=
  met_iff check_599dd72c644a_19 e
example : tests check_599dd72c644a_19 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《菏泽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246b3d076b67
原文节选
第四十条（节选）　在道路、广场、公园和其他公共场所进行清扫作业，应当严格执行清扫保洁作业有关标准。
办理程度核对
-/
def check_27cc98f88101_40 : Rule := ⟨"在道路、广场、公园和其他公共场所进行清扫作业，", .quality, "严格", "执行清扫保洁作业有关标准"⟩
theorem rule_27cc98f88101_40 (e : Evidence) :
    review check_27cc98f88101_40 e = .met ↔ fulfilled check_27cc98f88101_40 e :=
  met_iff check_27cc98f88101_40 e
example : tests check_27cc98f88101_40 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《菏泽市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246bf2106b69
原文节选
第三条（节选）　水污染防治应当优先保护饮用水水源、保障饮用水安全，
行动优先性核对
-/
def check_0556c9396557_3 : Rule := ⟨"水污染防治", .priority, "优先", "保护饮用水水源、保障饮用水安全"⟩
theorem rule_0556c9396557_3 (e : Evidence) :
    review check_0556c9396557_3 e = .met ↔ fulfilled check_0556c9396557_3 e :=
  met_iff check_0556c9396557_3 e
example : tests check_0556c9396557_3 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

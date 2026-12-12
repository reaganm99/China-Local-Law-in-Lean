import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《开封古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb125815347ac
原文节选
第三十条（节选）　在开封古城保护范围内进行土地储备、工程建设，应当依法进行考古调查、勘探和发掘工作。
行动合法性核对
-/
def check_fdace2a45291_30 : Rule := ⟨"在开封古城保护范围内进行土地储备、工程建设，", .lawful, "依法", "进行考古调查、勘探和发掘工作"⟩
theorem rule_fdace2a45291_30 (e : Evidence) :
    review check_fdace2a45291_30 e = .met ↔ fulfilled check_fdace2a45291_30 e :=
  met_iff check_fdace2a45291_30 e
example : tests check_fdace2a45291_30 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《开封古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb125815347ac
原文节选
第三十三条（节选）　历史城区应当优先发展公共交通、步行和自行车交通，
行动优先性核对
-/
def check_fdace2a45291_33 : Rule := ⟨"历史城区", .priority, "优先", "发展公共交通、步行和自行车交通"⟩
theorem rule_fdace2a45291_33 (e : Evidence) :
    review check_fdace2a45291_33 e = .met ↔ fulfilled check_fdace2a45291_33 e :=
  met_iff check_fdace2a45291_33 e
example : tests check_fdace2a45291_33 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《开封市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f62351cc82e2e
原文节选
第二十四条（节选）　城市供水单位与用户应当依法签订供水用水合同，
行动合法性核对
-/
def check_d585e90fe0a9_24 : Rule := ⟨"城市供水单位与用户", .lawful, "依法", "签订供水用水合同"⟩
theorem rule_d585e90fe0a9_24 (e : Evidence) :
    review check_d585e90fe0a9_24 e = .met ↔ fulfilled check_d585e90fe0a9_24 e :=
  met_iff check_d585e90fe0a9_24 e
example : tests check_d585e90fe0a9_24 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《开封市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08086bb637365
原文节选
第七条（节选）　生态环境主管部门和其他有关部门及其工作人员，应当依法履行职责，
行动合法性核对
-/
def check_bf13622f74fc_7 : Rule := ⟨"生态环境主管部门和其他有关部门及其工作人员，", .lawful, "依法", "履行职责"⟩
theorem rule_bf13622f74fc_7 (e : Evidence) :
    review check_bf13622f74fc_7 e = .met ↔ fulfilled check_bf13622f74fc_7 e :=
  met_iff check_bf13622f74fc_7 e
example : tests check_bf13622f74fc_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《开封市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087a4e71dfe
原文节选
第十条（节选）　市、尉氏县、祥符区人民政府及其有关部门在编制涉及贾鲁河流域的相关规划时，应当严格落实国家、省有关规划和管控要求，
办理程度核对
-/
def check_f66a9407ccef_10 : Rule := ⟨"市、尉氏县、祥符区人民政府及其有关部门在编制涉及贾鲁河流域的相关规划时，", .quality, "严格", "落实国家、省有关规划和管控要求"⟩
theorem rule_f66a9407ccef_10 (e : Evidence) :
    review check_f66a9407ccef_10 e = .met ↔ fulfilled check_f66a9407ccef_10 e :=
  met_iff check_f66a9407ccef_10 e
example : tests check_f66a9407ccef_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《开封市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087a4e71dfe
原文节选
第二十一条（节选）　自然资源和规划主管部门应当依法做好贾鲁河河道管理范围的确权登记工作。
行动合法性核对
-/
def check_f66a9407ccef_21 : Rule := ⟨"自然资源和规划主管部门", .lawful, "依法", "做好贾鲁河河道管理范围的确权登记工作"⟩
theorem rule_f66a9407ccef_21 (e : Evidence) :
    review check_f66a9407ccef_21 e = .met ↔ fulfilled check_f66a9407ccef_21 e :=
  met_iff check_f66a9407ccef_21 e
example : tests check_f66a9407ccef_21 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《开封市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087a4e71dfe
原文节选
第二十四条（节选）　市、尉氏县、祥符区人民政府编制、实施国土空间规划，应当充分考虑贾鲁河航运发展需求，
办理程度核对
-/
def check_f66a9407ccef_24 : Rule := ⟨"市、尉氏县、祥符区人民政府编制、实施国土空间规划，", .quality, "充分", "考虑贾鲁河航运发展需求"⟩
theorem rule_f66a9407ccef_24 (e : Evidence) :
    review check_f66a9407ccef_24 e = .met ↔ fulfilled check_f66a9407ccef_24 e :=
  met_iff check_f66a9407ccef_24 e
example : tests check_f66a9407ccef_24 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

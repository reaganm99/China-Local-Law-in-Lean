import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《开封市城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101930943ce470366
原文节选
第十二条（节选）　在停车供需矛盾突出的区域，市、区人民政府应当根据详细规划，组织公安机关、自然资源和规划、住房城乡建设等部门因地制宜实施停车综合改造，
依明示要求办理
-/
def check_222aa06450e5_12 : Rule := ⟨"在停车供需矛盾突出的区域，市、区人民政府", .instruction, "根据详细规划", "组织公安机关、自然资源和规划、住房城乡建设等部门因地制宜实施停车综合改造"⟩
theorem rule_222aa06450e5_12 (e : Evidence) :
    review check_222aa06450e5_12 e = .missing ↔ gap check_222aa06450e5_12 e :=
  gap_iff check_222aa06450e5_12 e
example : tests check_222aa06450e5_12 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《开封市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f62351cc82e2e
原文节选
第七条（节选）　城市供水行政主管部门应当根据城市供水专项规划和用水需求，制定城市供水工程年度建设计划，
根据实际情况办理
-/
def check_d585e90fe0a9_7 : Rule := ⟨"城市供水行政主管部门", .circumstance, "根据城市供水专项规划和用水需求", "制定城市供水工程年度建设计划"⟩
theorem rule_d585e90fe0a9_7 (e : Evidence) :
    review check_d585e90fe0a9_7 e = .missing ↔ gap check_d585e90fe0a9_7 e :=
  gap_iff check_d585e90fe0a9_7 e
example : tests check_d585e90fe0a9_7 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《开封市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08086bb637365
原文节选
第十九条（节选）　城市饮用水水源准保护区所在地人民政府，应当按照城市饮用水水源保护规划，组织建设生活污水、生活垃圾集中处理设施，
依明示要求办理
-/
def check_bf13622f74fc_19 : Rule := ⟨"城市饮用水水源准保护区所在地人民政府，", .instruction, "按照城市饮用水水源保护规划", "组织建设生活污水、生活垃圾集中处理设施"⟩
theorem rule_bf13622f74fc_19 (e : Evidence) :
    review check_bf13622f74fc_19 e = .missing ↔ gap check_bf13622f74fc_19 e :=
  gap_iff check_bf13622f74fc_19 e
example : tests check_bf13622f74fc_19 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《开封市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087a4e71dfe
原文节选
第三十四条（节选）　市、尉氏县、祥符区人民政府农业农村部门和其他有关部门应当根据流域内农业生产需要，加大科技投入，
根据实际情况办理
-/
def check_f66a9407ccef_34 : Rule := ⟨"市、尉氏县、祥符区人民政府农业农村部门和其他有关部门", .circumstance, "根据流域内农业生产需要", "加大科技投入"⟩
theorem rule_f66a9407ccef_34 (e : Evidence) :
    review check_f66a9407ccef_34 e = .missing ↔ gap check_f66a9407ccef_34 e :=
  gap_iff check_f66a9407ccef_34 e
example : tests check_f66a9407ccef_34 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《开封市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087a4e71dfe
原文节选
第三十五条（节选）　尉氏县、祥符区人民政府应当根据贾鲁河水环境承载能力和水污染防治要求，依法划定畜禽规模养殖禁养区，
依明示要求办理
-/
def check_f66a9407ccef_35 : Rule := ⟨"尉氏县、祥符区人民政府", .instruction, "根据贾鲁河水环境承载能力和水污染防治要求", "依法划定畜禽规模养殖禁养区"⟩
theorem rule_f66a9407ccef_35 (e : Evidence) :
    review check_f66a9407ccef_35 e = .missing ↔ gap check_f66a9407ccef_35 e :=
  gap_iff check_f66a9407ccef_35 e
example : tests check_f66a9407ccef_35 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement

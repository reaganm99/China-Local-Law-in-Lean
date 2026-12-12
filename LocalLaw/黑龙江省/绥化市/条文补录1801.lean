import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《绥化市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0acd229f39d9
原文节选
第十一条（节选）　城市供水行政主管部门应当根据城市供水专项规划，编制城市供水工程年度建设计划，
依明示要求办理
-/
def check_d8e0969f6ada_11 : Rule := ⟨"城市供水行政主管部门", .instruction, "根据城市供水专项规划", "编制城市供水工程年度建设计划"⟩
theorem rule_d8e0969f6ada_11 (e : Evidence) :
    review check_d8e0969f6ada_11 e = .missing ↔ gap check_d8e0969f6ada_11 e :=
  gap_iff check_d8e0969f6ada_11 e
example : tests check_d8e0969f6ada_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《绥化市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0acd229f39d9
原文节选
第三十二条（节选）　对于设置在建筑物屋顶的水箱及裸露在外的二次供水设施，应当按照技术规范和异常寒冷天气正常供水的要求，采取防冻、防腐、加盖加锁等保护措施。
依明示要求办理
-/
def check_d8e0969f6ada_32 : Rule := ⟨"对于设置在建筑物屋顶的水箱及裸露在外的二次供水设施，", .instruction, "按照技术规范和异常寒冷天气正常供水的要求", "采取防冻、防腐、加盖加锁等保护措施"⟩
theorem rule_d8e0969f6ada_32 (e : Evidence) :
    review check_d8e0969f6ada_32 e = .missing ↔ gap check_d8e0969f6ada_32 e :=
  gap_iff check_d8e0969f6ada_32 e
example : tests check_d8e0969f6ada_32 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《绥化市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682749d2a00163
原文节选
第十条（节选）　承担防灾避难功能的城市公园，应当按照国家防灾避难场所设计规范要求，建设应急避难场所和防灾、防雨等设施，
依明示要求办理
-/
def check_e1337683b5ad_10 : Rule := ⟨"承担防灾避难功能的城市公园，", .instruction, "按照国家防灾避难场所设计规范要求", "建设应急避难场所和防灾、防雨等设施"⟩
theorem rule_e1337683b5ad_10 (e : Evidence) :
    review check_e1337683b5ad_10 e = .missing ↔ gap check_e1337683b5ad_10 e :=
  gap_iff check_e1337683b5ad_10 e
example : tests check_e1337683b5ad_10 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《绥化市城市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801682749d2a00163
原文节选
第十一条（节选）　城市公园应当按照国家公园设计规范相关规定，配建停车设施、生活垃圾分类收集设施和公厕等设施。
依明示要求办理
-/
def check_e1337683b5ad_11 : Rule := ⟨"城市公园", .instruction, "按照国家公园设计规范相关规定", "配建停车设施、生活垃圾分类收集设施和公厕等设施"⟩
theorem rule_e1337683b5ad_11 (e : Evidence) :
    review check_e1337683b5ad_11 e = .missing ↔ gap check_e1337683b5ad_11 e :=
  gap_iff check_e1337683b5ad_11 e
example : tests check_e1337683b5ad_11 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《绥化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736ffd072a03ff
原文节选
第二十七条（节选）　城市新区开发、旧区改造、房地产开发和公共建筑建设，应当按照城市环境卫生专项规划的要求，配套设置相应的环境卫生设施，
依明示要求办理
-/
def check_210b5451dcb0_27 : Rule := ⟨"城市新区开发、旧区改造、房地产开发和公共建筑建设，", .instruction, "按照城市环境卫生专项规划的要求", "配套设置相应的环境卫生设施"⟩
theorem rule_210b5451dcb0_27 (e : Evidence) :
    review check_210b5451dcb0_27 e = .missing ↔ gap check_210b5451dcb0_27 e :=
  gap_iff check_210b5451dcb0_27 e
example : tests check_210b5451dcb0_27 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement

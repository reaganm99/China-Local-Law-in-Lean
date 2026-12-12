import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《日喀则市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a9348b07be
原文节选
第十五条（节选）　城镇公共供水和自建设施供水的企业和单位对其管理的供水设施，应当按照国家规定，定期进行检测维修，
依明示要求办理
-/
def check_ce05725505c1_15 : Rule := ⟨"城镇公共供水和自建设施供水的企业和单位对其管理的供水设施，", .instruction, "按照国家规定", "定期进行检测维修"⟩
theorem rule_ce05725505c1_15 (e : Evidence) :
    review check_ce05725505c1_15 e = .missing ↔ gap check_ce05725505c1_15 e :=
  gap_iff check_ce05725505c1_15 e
example : tests check_ce05725505c1_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《日喀则市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a6829a810b5a
原文节选
第二十二条（节选）　市、县（区）住房和城乡建设部门应当按照排水与污水处理规划，组织建设城镇污水集中处理设施及配套管网，
依明示要求办理
-/
def check_923ae85274b8_22 : Rule := ⟨"市、县（区）住房和城乡建设部门", .instruction, "按照排水与污水处理规划", "组织建设城镇污水集中处理设施及配套管网"⟩
theorem rule_923ae85274b8_22 (e : Evidence) :
    review check_923ae85274b8_22 e = .missing ↔ gap check_923ae85274b8_22 e :=
  gap_iff check_923ae85274b8_22 e
example : tests check_923ae85274b8_22 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《日喀则市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a6829a810b5a
原文节选
第三十二条（节选）　市、县（区）人民政府应当按照国家有关规定，建立污水处理收费机制，
依明示要求办理
-/
def check_923ae85274b8_32 : Rule := ⟨"市、县（区）人民政府", .instruction, "按照国家有关规定", "建立污水处理收费机制"⟩
theorem rule_923ae85274b8_32 (e : Evidence) :
    review check_923ae85274b8_32 e = .missing ↔ gap check_923ae85274b8_32 e :=
  gap_iff check_923ae85274b8_32 e
example : tests check_923ae85274b8_32 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《日喀则市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193c8b6678a1f78
原文节选
第十六条（节选）　市、县（区）人民政府水行政主管部门应当根据河道采砂规划，制定年度河道采砂实施方案，
依明示要求办理
-/
def check_014df20eb905_16 : Rule := ⟨"市、县（区）人民政府水行政主管部门", .instruction, "根据河道采砂规划", "制定年度河道采砂实施方案"⟩
theorem rule_014df20eb905_16 (e : Evidence) :
    review check_014df20eb905_16 e = .missing ↔ gap check_014df20eb905_16 e :=
  gap_iff check_014df20eb905_16 e
example : tests check_014df20eb905_16 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《日喀则市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765b781060f2e
原文节选
第二十一条（节选）　市、县（区）人民政府应当根据生产性保护项目现状、市场情况，制定扶持政策，
根据实际情况办理
-/
def check_42c965811658_21 : Rule := ⟨"市、县（区）人民政府", .circumstance, "根据生产性保护项目现状、市场情况", "制定扶持政策"⟩
theorem rule_42c965811658_21 (e : Evidence) :
    review check_42c965811658_21 e = .missing ↔ gap check_42c965811658_21 e :=
  gap_iff check_42c965811658_21 e
example : tests check_42c965811658_21 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement

import LocalLaw.Guidance

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《白山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcc2d6ed4
原文节选
第三条（节选）　地方立法应当依据法定的权限和程序，维护社会主义法制的统一和尊严。
依明示要求办理
-/
def check_443cceb2e3e1_3 : Rule := ⟨"地方立法", .instruction, "依据法定的权限和程序", "维护社会主义法制的统一和尊严"⟩
theorem rule_443cceb2e3e1_3 (e : Evidence) :
    review check_443cceb2e3e1_3 e = .missing ↔ gap check_443cceb2e3e1_3 e :=
  gap_iff check_443cceb2e3e1_3 e
example : tests check_443cceb2e3e1_3 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《白山市城市环境卫生责任区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829ab276c88
原文节选
第二十一条（节选）　市、区人民政府应当按照城市规划的总体要求，加快建设节能环保公厕，
依明示要求办理
-/
def check_042c20f82110_21 : Rule := ⟨"市、区人民政府", .instruction, "按照城市规划的总体要求", "加快建设节能环保公厕"⟩
theorem rule_042c20f82110_21 (e : Evidence) :
    review check_042c20f82110_21 e = .missing ↔ gap check_042c20f82110_21 e :=
  gap_iff check_042c20f82110_21 e
example : tests check_042c20f82110_21 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《白山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882498f9f40461
原文节选
第二十八条（节选）　市、县（市、区）精神文明建设工作机构应当根据本区域文明行为促进工作的现状和目标，提出重点治理工作方案，
根据实际情况办理
-/
def check_bc323a212755_28 : Rule := ⟨"市、县（市、区）精神文明建设工作机构", .circumstance, "根据本区域文明行为促进工作的现状和目标", "提出重点治理工作方案"⟩
theorem rule_bc323a212755_28 (e : Evidence) :
    review check_bc323a212755_28 e = .missing ↔ gap check_bc323a212755_28 e :=
  gap_iff check_bc323a212755_28 e
example : tests check_bc323a212755_28 =
    [.met, .missing, .met, .missing, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《白山市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4594d9f42747
原文节选
第八条（节选）　市、县（市、区）人民政府应当按照国家和省有关规定，编制统一的国土空间规划，
依明示要求办理
-/
def check_5aec7c0eed10_8 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "按照国家和省有关规定", "编制统一的国土空间规划"⟩
theorem rule_5aec7c0eed10_8 (e : Evidence) :
    review check_5aec7c0eed10_8 e = .missing ↔ gap check_5aec7c0eed10_8 e :=
  gap_iff check_5aec7c0eed10_8 e
example : tests check_5aec7c0eed10_8 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

/- 《白山市生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f4594d9f42747
原文节选
第十三条（节选）　市、县（市、区）人民政府应当依据国家有关法律法规，适时推行用能权、碳排放权、排污权等交易制度。
依明示要求办理
-/
def check_5aec7c0eed10_13 : Rule := ⟨"市、县（市、区）人民政府", .instruction, "依据国家有关法律法规", "适时推行用能权、碳排放权、排污权等交易制度"⟩
theorem rule_5aec7c0eed10_13 (e : Evidence) :
    review check_5aec7c0eed10_13 e = .missing ↔ gap check_5aec7c0eed10_13 e :=
  gap_iff check_5aec7c0eed10_13 e
example : tests check_5aec7c0eed10_13 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement

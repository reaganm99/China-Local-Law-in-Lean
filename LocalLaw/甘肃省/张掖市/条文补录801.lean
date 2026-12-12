import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《张掖七彩丹霞保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a041023f5c5714
原文节选
第五条（节选）　市人民政府自然资源、生态环境、水务、气象、应急、文旅等有关部门按照各自职责，做好七彩丹霞的保护管理工作。
职责分工事项
-/
def check_b7e42252e9a9_5 : Rule := ⟨.allocated, "市人民政府自然资源、生态环境、水务、气象、应急、文旅等有关部门", "做好七彩丹霞的保护管理工作"⟩
theorem rule_b7e42252e9a9_5 (x : Record) :
    assess check_b7e42252e9a9_5 x = .missing ↔
      x.inScope check_b7e42252e9a9_5.office check_b7e42252e9a9_5.matter = .yes ∧
      allocation check_b7e42252e9a9_5 x = .yes ∧ x.performed check_b7e42252e9a9_5.office check_b7e42252e9a9_5.matter = .no :=
  missing_iff _ _
example : tests check_b7e42252e9a9_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

/- 《张掖市农田防护林建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04104f53f5740
原文节选
第四条（节选）　市、县（区）林业和草原主管部门负责本行政区域内林地上的农田防护林建设管理。
直接负责事项
-/
def check_2f7c55b5111f_4 : Rule := ⟨.direct, "市、县（区）林业和草原主管部门", "本行政区域内林地上的农田防护林建设管理"⟩
theorem rule_2f7c55b5111f_4 (x : Record) :
    assess check_2f7c55b5111f_4 x = .missing ↔
      x.inScope check_2f7c55b5111f_4.office check_2f7c55b5111f_4.matter = .yes ∧
      allocation check_2f7c55b5111f_4 x = .yes ∧ x.performed check_2f7c55b5111f_4.office check_2f7c55b5111f_4.matter = .no :=
  missing_iff _ _
example : tests check_2f7c55b5111f_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《张掖市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106e04003db
原文节选
第四条（节选）　乡（镇）人民政府负责组织实施本行政区域内和美乡村建设。
直接负责事项
-/
def check_93011bd100b7_4 : Rule := ⟨.direct, "乡（镇）人民政府", "组织实施本行政区域内和美乡村建设"⟩
theorem rule_93011bd100b7_4 (x : Record) :
    assess check_93011bd100b7_4 x = .missing ↔
      x.inScope check_93011bd100b7_4.office check_93011bd100b7_4.matter = .yes ∧
      allocation check_93011bd100b7_4 x = .yes ∧ x.performed check_93011bd100b7_4.office check_93011bd100b7_4.matter = .no :=
  missing_iff _ _
example : tests check_93011bd100b7_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《张掖市和美乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04106e04003db
原文节选
第五条（节选）　市、县（区）人民政府农业农村主管部门负责本市行政区域内和美乡村建设的协调、指导和监督检查。
直接负责事项
-/
def check_93011bd100b7_5 : Rule := ⟨.direct, "市、县（区）人民政府农业农村主管部门", "本市行政区域内和美乡村建设的协调、指导和监督检查"⟩
theorem rule_93011bd100b7_5 (x : Record) :
    assess check_93011bd100b7_5 x = .missing ↔
      x.inScope check_93011bd100b7_5.office check_93011bd100b7_5.matter = .yes ∧
      allocation check_93011bd100b7_5 x = .yes ∧ x.performed check_93011bd100b7_5.office check_93011bd100b7_5.matter = .no :=
  missing_iff _ _
example : tests check_93011bd100b7_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《张掖市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019928555cb7723b
原文节选
第四条（节选）　市、县（区）人民政府水行政主管部门负责本行政区域内地下水统一监督管理工作。
直接负责事项
-/
def check_1df3539796b1_4 : Rule := ⟨.direct, "市、县（区）人民政府水行政主管部门", "本行政区域内地下水统一监督管理工作"⟩
theorem rule_1df3539796b1_4 (x : Record) :
    assess check_1df3539796b1_4 x = .missing ↔
      x.inScope check_1df3539796b1_4.office check_1df3539796b1_4.matter = .yes ∧
      allocation check_1df3539796b1_4 x = .yes ∧ x.performed check_1df3539796b1_4.office check_1df3539796b1_4.matter = .no :=
  missing_iff _ _
example : tests check_1df3539796b1_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《张掖市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b501107af5478
原文节选
第五条（节选）　市、县（区）人民政府城市绿化行政主管部门负责本行政区域城市绿化工作。
直接负责事项
-/
def check_5a6c76bd6ca1_5 : Rule := ⟨.direct, "市、县（区）人民政府城市绿化行政主管部门", "本行政区域城市绿化工作"⟩
theorem rule_5a6c76bd6ca1_5 (x : Record) :
    assess check_5a6c76bd6ca1_5 x = .missing ↔
      x.inScope check_5a6c76bd6ca1_5.office check_5a6c76bd6ca1_5.matter = .yes ∧
      allocation check_5a6c76bd6ca1_5 x = .yes ∧ x.performed check_5a6c76bd6ca1_5.office check_5a6c76bd6ca1_5.matter = .no :=
  missing_iff _ _
example : tests check_5a6c76bd6ca1_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

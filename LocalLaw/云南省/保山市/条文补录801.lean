import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《保山市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dc15fcb435a5a
原文节选
第七条（节选）　市、县（市、区）人民政府农业农村行政主管部门负责乡村清洁工作的统筹协调、督促指导和监督检查。
直接负责事项
-/
def check_84cd01a5f514_7 : Rule := ⟨.direct, "市、县（市、区）人民政府农业农村行政主管部门", "乡村清洁工作的统筹协调、督促指导和监督检查"⟩
theorem rule_84cd01a5f514_7 (x : Record) :
    assess check_84cd01a5f514_7 x = .missing ↔
      x.inScope check_84cd01a5f514_7.office check_84cd01a5f514_7.matter = .yes ∧
      allocation check_84cd01a5f514_7 x = .yes ∧ x.performed check_84cd01a5f514_7.office check_84cd01a5f514_7.matter = .no :=
  missing_iff _ _
example : tests check_84cd01a5f514_7 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《保山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06f879892f70
原文节选
第五条（节选）　卫生健康部门负责组织推进老年健康服务体系建设和医养结合工作。
直接负责事项
-/
def check_a71f237d9f2d_5 : Rule := ⟨.direct, "卫生健康部门", "组织推进老年健康服务体系建设和医养结合工作"⟩
theorem rule_a71f237d9f2d_5 (x : Record) :
    assess check_a71f237d9f2d_5 x = .missing ↔
      x.inScope check_a71f237d9f2d_5.office check_a71f237d9f2d_5.matter = .yes ∧
      allocation check_a71f237d9f2d_5 x = .yes ∧ x.performed check_a71f237d9f2d_5.office check_a71f237d9f2d_5.matter = .no :=
  missing_iff _ _
example : tests check_a71f237d9f2d_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《保山市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cf518367a1f8e
原文节选
第五条（节选）　市、县（市、区）城市环境卫生行政主管部门负责本行政区域内城市环境卫生管理工作。
直接负责事项
-/
def check_d7c4982696b7_5 : Rule := ⟨.direct, "市、县（市、区）城市环境卫生行政主管部门", "本行政区域内城市环境卫生管理工作"⟩
theorem rule_d7c4982696b7_5 (x : Record) :
    assess check_d7c4982696b7_5 x = .missing ↔
      x.inScope check_d7c4982696b7_5.office check_d7c4982696b7_5.matter = .yes ∧
      allocation check_d7c4982696b7_5 x = .yes ∧ x.performed check_d7c4982696b7_5.office check_d7c4982696b7_5.matter = .no :=
  missing_iff _ _
example : tests check_d7c4982696b7_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《保山市昌宁田园城市保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128309f7a7429
原文节选
第六条（节选）　田园镇、漭水镇人民政府负责本行政区域内的田园城市保护工作。
直接负责事项
-/
def check_d7ca7bd1ef78_6 : Rule := ⟨.direct, "田园镇、漭水镇人民政府", "本行政区域内的田园城市保护工作"⟩
theorem rule_d7ca7bd1ef78_6 (x : Record) :
    assess check_d7ca7bd1ef78_6 x = .missing ↔
      x.inScope check_d7ca7bd1ef78_6.office check_d7ca7bd1ef78_6.matter = .yes ∧
      allocation check_d7ca7bd1ef78_6 x = .yes ∧ x.performed check_d7ca7bd1ef78_6.office check_d7ca7bd1ef78_6.matter = .no :=
  missing_iff _ _
example : tests check_d7ca7bd1ef78_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《保山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf26dd1ac7bf5
原文节选
第五条（节选）　市、县（市、区）人民政府水行政主管部门负责本行政区域内集中式饮用水水源地水资源的统一监督管理。
直接负责事项
-/
def check_98ccfe2faed2_5 : Rule := ⟨.direct, "市、县（市、区）人民政府水行政主管部门", "本行政区域内集中式饮用水水源地水资源的统一监督管理"⟩
theorem rule_98ccfe2faed2_5 (x : Record) :
    assess check_98ccfe2faed2_5 x = .missing ↔
      x.inScope check_98ccfe2faed2_5.office check_98ccfe2faed2_5.matter = .yes ∧
      allocation check_98ccfe2faed2_5 x = .yes ∧ x.performed check_98ccfe2faed2_5.office check_98ccfe2faed2_5.matter = .no :=
  missing_iff _ _
example : tests check_98ccfe2faed2_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《乌海市海勃湾生态涵养区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05735603b4a95
原文节选
第四条（节选）　市人民政府水行政主管部门负责海勃湾生态涵养区内的地下水保护和监督工作。
直接负责事项
-/
def check_c28a15f0abe8_4 : Rule := ⟨.direct, "市人民政府水行政主管部门", "海勃湾生态涵养区内的地下水保护和监督工作"⟩
theorem rule_c28a15f0abe8_4 (x : Record) :
    assess check_c28a15f0abe8_4 x = .missing ↔
      x.inScope check_c28a15f0abe8_4.office check_c28a15f0abe8_4.matter = .yes ∧
      allocation check_c28a15f0abe8_4 x = .yes ∧ x.performed check_c28a15f0abe8_4.office check_c28a15f0abe8_4.matter = .no :=
  missing_iff _ _
example : tests check_c28a15f0abe8_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《乌海市黄河河道保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197beda16321e78
原文节选
第四条（节选）　市人民政府负责全市黄河河道的统一管理；
直接负责事项
-/
def check_913cf19ad073_4 : Rule := ⟨.direct, "市人民政府", "全市黄河河道的统一管理"⟩
theorem rule_913cf19ad073_4 (x : Record) :
    assess check_913cf19ad073_4 x = .missing ↔
      x.inScope check_913cf19ad073_4.office check_913cf19ad073_4.matter = .yes ∧
      allocation check_913cf19ad073_4 x = .yes ∧ x.performed check_913cf19ad073_4.office check_913cf19ad073_4.matter = .no :=
  missing_iff _ _
example : tests check_913cf19ad073_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

/- 《乌海市黄河河道保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197beda16321e78
原文节选
第六条（节选）　市人民政府水行政主管部门负责全市黄河河道的监督管理工作。
直接负责事项
-/
def check_913cf19ad073_6 : Rule := ⟨.direct, "市人民政府水行政主管部门", "全市黄河河道的监督管理工作"⟩
theorem rule_913cf19ad073_6 (x : Record) :
    assess check_913cf19ad073_6 x = .missing ↔
      x.inScope check_913cf19ad073_6.office check_913cf19ad073_6.matter = .yes ∧
      allocation check_913cf19ad073_6 x = .yes ∧ x.performed check_913cf19ad073_6.office check_913cf19ad073_6.matter = .no :=
  missing_iff _ _
example : tests check_913cf19ad073_6 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

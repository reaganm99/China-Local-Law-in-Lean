import LocalLaw.Mandates

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《博尔塔拉蒙古自治州语言文字工作管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ea482865b6d39
原文节选
第五条（节选）　县级以上人民政府教育、卫生计生、文化和新闻出版广电、人力资源和社会保障、工商行政管理、旅游、交通运输、经济和信息化等部门在各自职责范围内负责语言文字管理相关工作。
职责分工事项
-/
def check_31e098dac39d_5 : Rule := ⟨.allocated, "县级以上人民政府教育、卫生计生、文化和新闻出版广电、人力资源和社会保障、工商行政管理、旅游、交通运输、经济和信息化等部门", "负责语言文字管理相关工作"⟩
theorem rule_31e098dac39d_5 (x : Record) :
    assess check_31e098dac39d_5 x = .missing ↔
      x.inScope check_31e098dac39d_5.office check_31e098dac39d_5.matter = .yes ∧
      allocation check_31e098dac39d_5 x = .yes ∧ x.performed check_31e098dac39d_5.office check_31e098dac39d_5.matter = .no :=
  missing_iff _ _
example : tests check_31e098dac39d_5 =
    [.performed, .missing, .outside, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

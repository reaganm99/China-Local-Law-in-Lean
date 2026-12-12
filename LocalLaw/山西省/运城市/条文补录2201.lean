import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《运城市伍姓湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f53bd85a84fef
原文节选
第十一条（节选）　具体范围由市人民政府确定并公布。
决定审批主体
-/
def check_20af533136c1_11 : Rule := ⟨"具体范围", "市人民政府", .decide, "确定并公布", false, false⟩
theorem rule_20af533136c1_11 (e : Evidence) :
    review check_20af533136c1_11 e = .missing ↔ gap check_20af533136c1_11 e :=
  gap_iff check_20af533136c1_11 e
example : tests check_20af533136c1_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《运城市农村环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a181b436841fef
原文节选
第二十二条（节选）　环境卫生保洁费由村民委员会统一管理，
办理管理主体
-/
def check_d49ce57f65e5_22 : Rule := ⟨"环境卫生保洁费", "村民委员会", .administer, "统一管理", false, false⟩
theorem rule_d49ce57f65e5_22 (e : Evidence) :
    review check_d49ce57f65e5_22 e = .missing ↔ gap check_d49ce57f65e5_22 e :=
  gap_iff check_d49ce57f65e5_22 e
example : tests check_d49ce57f65e5_22 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《运城市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f62138141099e
原文节选
第二条（节选）　城市建成区的具体区域范围，由市、县（市、区）人民政府确定并公布。
决定审批主体
-/
def check_0896c1ab7523_2 : Rule := ⟨"城市建成区的具体区域范围，", "市、县（市、区）人民政府", .decide, "确定并公布", false, false⟩
theorem rule_0896c1ab7523_2 (e : Evidence) :
    review check_0896c1ab7523_2 e = .missing ↔ gap check_0896c1ab7523_2 e :=
  gap_iff check_0896c1ab7523_2 e
example : tests check_0896c1ab7523_2 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《运城市涑水河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbf9a1fd6e10
原文节选
第二十五条（节选）　具体办法由市人民政府制定。
制定编制主体
-/
def check_9e1b5bf1216a_25 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_9e1b5bf1216a_25 (e : Evidence) :
    review check_9e1b5bf1216a_25 e = .missing ↔ gap check_9e1b5bf1216a_25 e :=
  gap_iff check_9e1b5bf1216a_25 e
example : tests check_9e1b5bf1216a_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

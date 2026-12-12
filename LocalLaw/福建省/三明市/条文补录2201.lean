import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《三明市三元区环城山体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1857c6f403375
原文节选
第二条（节选）　山体保护范围由市人民政府批准公布的山体保护规划确定。
决定审批主体
-/
def check_ff7e433215ed_2 : Rule := ⟨"山体保护范围", "市人民政府", .decide, "批准公布的山体保护规划确定", false, false⟩
theorem rule_ff7e433215ed_2 (e : Evidence) :
    review check_ff7e433215ed_2 e = .missing ↔ gap check_ff7e433215ed_2 e :=
  gap_iff check_ff7e433215ed_2 e
example : tests check_ff7e433215ed_2 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《三明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd
原文节选
第六十一条（节选）　常务委员会作出的撤销规章决定，由常务委员会发布公告予以公布。
公告发布主体
-/
def check_098a6b3f1848_61 : Rule := ⟨"常务委员会作出的撤销规章决定，", "常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_098a6b3f1848_61 (e : Evidence) :
    review check_098a6b3f1848_61 e = .missing ↔ gap check_098a6b3f1848_61 e :=
  gap_iff check_098a6b3f1848_61 e
example : tests check_098a6b3f1848_61 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《三明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd
原文节选
第六十四条（节选）　省人民代表大会常务委员会退回修改的法规，由法制委员会提出修改决定表决稿草案，
制定编制主体
-/
def check_098a6b3f1848_64 : Rule := ⟨"省人民代表大会常务委员会退回修改的法规，", "法制委员会", .prepare, "提出修改决定表决稿草案", false, false⟩
theorem rule_098a6b3f1848_64 (e : Evidence) :
    review check_098a6b3f1848_64 e = .missing ↔ gap check_098a6b3f1848_64 e :=
  gap_iff check_098a6b3f1848_64 e
example : tests check_098a6b3f1848_64 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《三明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18576fc1732fc
原文节选
第十三条（节选）　未实行物业管理的，由社区居民委员会负责；
办理管理主体
-/
def check_54cd20e80166_13 : Rule := ⟨"未实行物业管理的，", "社区居民委员会", .administer, "负责", false, false⟩
theorem rule_54cd20e80166_13 (e : Evidence) :
    review check_54cd20e80166_13 e = .missing ↔ gap check_54cd20e80166_13 e :=
  gap_iff check_54cd20e80166_13 e
example : tests check_54cd20e80166_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

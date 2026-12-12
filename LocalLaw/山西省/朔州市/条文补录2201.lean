import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《朔州市人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747ae5fda309db
原文节选
第二十六条（节选）　其他机关、组织办理代表建议、批评和意见的具体工作，由有关交办机关负责督办。
办理管理主体
-/
def check_880eefcdc7c9_26 : Rule := ⟨"其他机关、组织办理代表建议、批评和意见的具体工作，", "有关交办机关", .administer, "负责督办", false, false⟩
theorem rule_880eefcdc7c9_26 (e : Evidence) :
    review check_880eefcdc7c9_26 e = .missing ↔ gap check_880eefcdc7c9_26 e :=
  gap_iff check_880eefcdc7c9_26 e
example : tests check_880eefcdc7c9_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《朔州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1384c81ce2c04
原文节选
第七条（节选）　常务委员会会议召开的时间和日程由主任会议决定。
决定审批主体
-/
def check_75b84e53d7f9_7 : Rule := ⟨"常务委员会会议召开的时间和日程", "主任会议", .decide, "决定", false, false⟩
theorem rule_75b84e53d7f9_7 (e : Evidence) :
    review check_75b84e53d7f9_7 e = .missing ↔ gap check_75b84e53d7f9_7 e :=
  gap_iff check_75b84e53d7f9_7 e
example : tests check_75b84e53d7f9_7 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《朔州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1384c81ce2c04
原文节选
第二十五条（节选）　常务委员会听取和审议专项工作报告的年度计划，经主任会议通过，由常务委员会办公室印发常务委员会组成人员，
公告发布主体
-/
def check_75b84e53d7f9_25 : Rule := ⟨"常务委员会听取和审议专项工作报告的年度计划，经主任会议通过，", "常务委员会办公室", .publish, "印发常务委员会组成人员", false, false⟩
theorem rule_75b84e53d7f9_25 (e : Evidence) :
    review check_75b84e53d7f9_25 e = .missing ↔ gap check_75b84e53d7f9_25 e :=
  gap_iff check_75b84e53d7f9_25 e
example : tests check_75b84e53d7f9_25 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第三十一条（节选）　市人民代表大会全体会议听取关于该地方性法规案的说明后，由各代表团审议，
决定审批主体
-/
def check_6dfd6f3d15ff_31 : Rule := ⟨"市人民代表大会全体会议听取关于该地方性法规案的说明后，", "各代表团", .decide, "审议", false, false⟩
theorem rule_6dfd6f3d15ff_31 (e : Evidence) :
    review check_6dfd6f3d15ff_31 e = .missing ↔ gap check_6dfd6f3d15ff_31 e :=
  gap_iff check_6dfd6f3d15ff_31 e
example : tests check_6dfd6f3d15ff_31 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第七十七条（节选）　大会通过的法规和决议、决定以及其他表决结果，由大会主席团公布。
公告发布主体
-/
def check_6dfd6f3d15ff_77 : Rule := ⟨"大会通过的法规和决议、决定以及其他表决结果，", "大会主席团", .publish, "公布", false, false⟩
theorem rule_6dfd6f3d15ff_77 (e : Evidence) :
    review check_6dfd6f3d15ff_77 e = .missing ↔ gap check_6dfd6f3d15ff_77 e :=
  gap_iff check_6dfd6f3d15ff_77 e
example : tests check_6dfd6f3d15ff_77 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文节选
第十二条（节选）　建设单位和产权单位已不存在的，由物业所在地的街道办事处、乡（镇）人民政府统筹研究解决。
组织实施主体
-/
def check_038f39fadb8d_12 : Rule := ⟨"建设单位和产权单位已不存在的，", "物业所在地的街道办事处、乡（镇）人民政府", .organize, "统筹研究解决", false, false⟩
theorem rule_038f39fadb8d_12 (e : Evidence) :
    review check_038f39fadb8d_12 e = .missing ↔ gap check_038f39fadb8d_12 e :=
  gap_iff check_038f39fadb8d_12 e
example : tests check_038f39fadb8d_12 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《朔州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83910f6671aa
原文节选
第十八条（节选）　业主对筹备组成员有异议的，由街道办事处、乡镇人民政府协调解决。
组织实施主体
-/
def check_038f39fadb8d_18 : Rule := ⟨"业主对筹备组成员有异议的，", "街道办事处、乡镇人民政府", .organize, "协调解决", false, false⟩
theorem rule_038f39fadb8d_18 (e : Evidence) :
    review check_038f39fadb8d_18 e = .missing ↔ gap check_038f39fadb8d_18 e :=
  gap_iff check_038f39fadb8d_18 e
example : tests check_038f39fadb8d_18 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第二十条（节选）　市人民政府提出的法规项目，由市人民政府办公室牵头负责起草。
组织实施主体
-/
def check_c616770fb9e7_20 : Rule := ⟨"市人民政府提出的法规项目，", "市人民政府办公室", .organize, "牵头负责起草", false, false⟩
theorem rule_c616770fb9e7_20 (e : Evidence) :
    review check_c616770fb9e7_20 e = .missing ↔ gap check_c616770fb9e7_20 e :=
  gap_iff check_c616770fb9e7_20 e
example : tests check_c616770fb9e7_20 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《朔州市长城及古堡保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93c6b9480c55
原文节选
第五条（节选）　县级行政区域之间长城勘界存在争议的，由市人民政府确定保护责任主体；
决定审批主体
-/
def check_daef48505913_5 : Rule := ⟨"县级行政区域之间长城勘界存在争议的，", "市人民政府", .decide, "确定保护责任主体", false, false⟩
theorem rule_daef48505913_5 (e : Evidence) :
    review check_daef48505913_5 e = .missing ↔ gap check_daef48505913_5 e :=
  gap_iff check_daef48505913_5 e
example : tests check_daef48505913_5 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

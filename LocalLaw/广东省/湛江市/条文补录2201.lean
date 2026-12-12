import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第二十二条（节选）　立法规划和立法计划需要进行调整的，由市人民代表大会常务委员会法制工作机构提出调整意见，
制定编制主体
-/
def check_8f14e4ea4198_22 : Rule := ⟨"立法规划和立法计划需要进行调整的，", "市人民代表大会常务委员会法制工作机构", .prepare, "提出调整意见", false, false⟩
theorem rule_8f14e4ea4198_22 (e : Evidence) :
    review check_8f14e4ea4198_22 e = .missing ↔ gap check_8f14e4ea4198_22 e :=
  gap_iff check_8f14e4ea4198_22 e
example : tests check_8f14e4ea4198_22 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第四十三条（节选）　市人民代表大会通过的地方性法规由大会主席团发布公告予以公布。
公告发布主体
-/
def check_8f14e4ea4198_43 : Rule := ⟨"市人民代表大会通过的地方性法规", "大会主席团", .publish, "发布公告予以公布", false, false⟩
theorem rule_8f14e4ea4198_43 (e : Evidence) :
    review check_8f14e4ea4198_43 e = .missing ↔ gap check_8f14e4ea4198_43 e :=
  gap_iff check_8f14e4ea4198_43 e
example : tests check_8f14e4ea4198_43 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湛江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc1aab75e22fb
原文节选
第五条（节选）　专家委员会组成办法和工作规则，由市、县（市）人民政府制定。
制定编制主体
-/
def check_80df0ed8ef3c_5 : Rule := ⟨"专家委员会组成办法和工作规则，", "市、县（市）人民政府", .prepare, "制定", false, false⟩
theorem rule_80df0ed8ef3c_5 (e : Evidence) :
    review check_80df0ed8ef3c_5 e = .missing ↔ gap check_80df0ed8ef3c_5 e :=
  gap_iff check_80df0ed8ef3c_5 e
example : tests check_80df0ed8ef3c_5 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湛江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc1aab75e22fb
原文节选
第三十四条（节选）　其他的依法由有关部门实施。
组织实施主体
-/
def check_80df0ed8ef3c_34 : Rule := ⟨"其他的依法", "有关部门", .organize, "实施", false, false⟩
theorem rule_80df0ed8ef3c_34 (e : Evidence) :
    review check_80df0ed8ef3c_34 e = .missing ↔ gap check_80df0ed8ef3c_34 e :=
  gap_iff check_80df0ed8ef3c_34 e
example : tests check_80df0ed8ef3c_34 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湛江市城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e94847bcd2b62
原文节选
第六条（节选）　其他的依法由有关部门实施。
组织实施主体
-/
def check_da9342de2aa1_6 : Rule := ⟨"其他的依法", "有关部门", .organize, "实施", false, false⟩
theorem rule_da9342de2aa1_6 (e : Evidence) :
    review check_da9342de2aa1_6 e = .missing ↔ gap check_da9342de2aa1_6 e :=
  gap_iff check_da9342de2aa1_6 e
example : tests check_da9342de2aa1_6 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《湛江市城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e94847bcd2b62
原文节选
第十一条（节选）　跨区的由市市容环境卫生主管部门确定。
决定审批主体
-/
def check_da9342de2aa1_11 : Rule := ⟨"跨区的", "市市容环境卫生主管部门", .decide, "确定", false, false⟩
theorem rule_da9342de2aa1_11 (e : Evidence) :
    review check_da9342de2aa1_11 e = .missing ↔ gap check_da9342de2aa1_11 e :=
  gap_iff check_da9342de2aa1_11 e
example : tests check_da9342de2aa1_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

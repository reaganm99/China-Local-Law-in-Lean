import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《安阳市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed888e7a274c3
原文节选
第三十条（节选）　配套建设的中小学校、幼儿园移交前由开发建设单位负责管理维护，
办理管理主体
-/
def check_1854fdbb75aa_30 : Rule := ⟨"配套建设的中小学校、幼儿园移交前", "开发建设单位", .administer, "负责管理维护", false, false⟩
theorem rule_1854fdbb75aa_30 (e : Evidence) :
    review check_1854fdbb75aa_30 e = .missing ↔ gap check_1854fdbb75aa_30 e :=
  gap_iff check_1854fdbb75aa_30 e
example : tests check_1854fdbb75aa_30 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e04ed106d1e
原文节选
第九条（节选）　城市交通护栏、公共广场由管理单位负责；
办理管理主体
-/
def check_9c84fe52b9f0_9 : Rule := ⟨"城市交通护栏、公共广场", "管理单位", .administer, "负责", false, false⟩
theorem rule_9c84fe52b9f0_9 (e : Evidence) :
    review check_9c84fe52b9f0_9 e = .missing ↔ gap check_9c84fe52b9f0_9 e :=
  gap_iff check_9c84fe52b9f0_9 e
example : tests check_9c84fe52b9f0_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e04ed106d1e
原文节选
第二十八条（节选）　城市环境卫生设施的具体管理办法由市人民政府另行制定。
制定编制主体
-/
def check_9c84fe52b9f0_28 : Rule := ⟨"城市环境卫生设施的具体管理办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_9c84fe52b9f0_28 (e : Evidence) :
    review check_9c84fe52b9f0_28 e = .missing ↔ gap check_9c84fe52b9f0_28 e :=
  gap_iff check_9c84fe52b9f0_28 e
example : tests check_9c84fe52b9f0_28 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《安阳市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b6259626488
原文节选
第三十五条（节选）　具体豁免清单和监管制度由市人民政府制定。
制定编制主体
-/
def check_5c2b80da91fe_35 : Rule := ⟨"具体豁免清单和监管制度", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_5c2b80da91fe_35 (e : Evidence) :
    review check_5c2b80da91fe_35 e = .missing ↔ gap check_5c2b80da91fe_35 e :=
  gap_iff check_5c2b80da91fe_35 e
example : tests check_5c2b80da91fe_35 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016913d21de30ee5
原文节选
第十二条（节选）　无法完成补建的，所缺面积由园林绿化行政主管部门统筹安排易地绿化建设，
组织实施主体
-/
def check_8fc54c951ed8_12 : Rule := ⟨"无法完成补建的，所缺面积", "园林绿化行政主管部门", .organize, "统筹安排易地绿化建设", false, false⟩
theorem rule_8fc54c951ed8_12 (e : Evidence) :
    review check_8fc54c951ed8_12 e = .missing ↔ gap check_8fc54c951ed8_12 e :=
  gap_iff check_8fc54c951ed8_12 e
example : tests check_8fc54c951ed8_12 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《安阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016913d21de30ee5
原文节选
第二十三条（节选）　实行物业管理的，由物业服务企业负责；
办理管理主体
-/
def check_8fc54c951ed8_23 : Rule := ⟨"实行物业管理的，", "物业服务企业", .administer, "负责", false, false⟩
theorem rule_8fc54c951ed8_23 (e : Evidence) :
    review check_8fc54c951ed8_23 e = .missing ↔ gap check_8fc54c951ed8_23 e :=
  gap_iff check_8fc54c951ed8_23 e
example : tests check_8fc54c951ed8_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

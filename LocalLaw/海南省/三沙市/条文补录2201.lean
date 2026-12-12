import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《三沙市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403
原文节选
第十一条（节选）　立法规划和立法计划由市人大常委会主任会议（以下简称主任会议）通过后组织实施。
组织实施主体
-/
def check_31c058ae6067_11 : Rule := ⟨"立法规划和立法计划", "市人大常委会主任会议（以下简称主任会议）通过后组织", .organize, "实施", false, false⟩
theorem rule_31c058ae6067_11 (e : Evidence) :
    review check_31c058ae6067_11 e = .missing ↔ gap check_31c058ae6067_11 e :=
  gap_iff check_31c058ae6067_11 e
example : tests check_31c058ae6067_11 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《三沙市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403
原文节选
第十六条（节选）　立法规划和立法计划在执行过程中需要作部分调整的，由市人大常委会法制工作机构提出调整意见，
制定编制主体
-/
def check_31c058ae6067_16 : Rule := ⟨"立法规划和立法计划在执行过程中需要作部分调整的，", "市人大常委会法制工作机构", .prepare, "提出调整意见", false, false⟩
theorem rule_31c058ae6067_16 (e : Evidence) :
    review check_31c058ae6067_16 e = .missing ↔ gap check_31c058ae6067_16 e :=
  gap_iff check_31c058ae6067_16 e
example : tests check_31c058ae6067_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《三沙市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc75036c77403
原文节选
第三十二条（节选）　主任会议向市人大常委会提出的地方性法规案，由市人大常委会会议审议。
决定审批主体
-/
def check_31c058ae6067_32 : Rule := ⟨"主任会议向市人大常委会提出的地方性法规案，", "市人大常委会会议", .decide, "审议", false, false⟩
theorem rule_31c058ae6067_32 (e : Evidence) :
    review check_31c058ae6067_32 e = .missing ↔ gap check_31c058ae6067_32 e :=
  gap_iff check_31c058ae6067_32 e
example : tests check_31c058ae6067_32 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《三沙市西沙群岛水资源节约与保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30846457129d
原文节选
第三十三条（节选）　本规定具体应用问题由三沙市人民政府负责解释。
办理管理主体
-/
def check_625b6affa2c4_33 : Rule := ⟨"本规定具体应用问题", "三沙市人民政府", .administer, "负责解释", false, false⟩
theorem rule_625b6affa2c4_33 (e : Evidence) :
    review check_625b6affa2c4_33 e = .missing ↔ gap check_625b6affa2c4_33 e :=
  gap_iff check_625b6affa2c4_33 e
example : tests check_625b6affa2c4_33 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《三沙市西沙群岛海龟保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d42c206ea272a
原文节选
第十四条（节选）　具体的安置和补偿方案由市人民政府制定。
制定编制主体
-/
def check_3158c292a873_14 : Rule := ⟨"具体的安置和补偿方案", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_3158c292a873_14 (e : Evidence) :
    review check_3158c292a873_14 e = .missing ↔ gap check_3158c292a873_14 e :=
  gap_iff check_3158c292a873_14 e
example : tests check_3158c292a873_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《三沙市西沙群岛生活垃圾分类管理办法》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c82f5a331e53
原文节选
第二十三条（节选）　对生活垃圾分类管理工作做出突出贡献的单位和个人，由市人民政府给予奖励。
办理管理主体
-/
def check_1ce80707bce2_23 : Rule := ⟨"对生活垃圾分类管理工作做出突出贡献的单位和个人，", "市人民政府", .administer, "给予奖励", false, false⟩
theorem rule_1ce80707bce2_23 (e : Evidence) :
    review check_1ce80707bce2_23 e = .missing ↔ gap check_1ce80707bce2_23 e :=
  gap_iff check_1ce80707bce2_23 e
example : tests check_1ce80707bce2_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

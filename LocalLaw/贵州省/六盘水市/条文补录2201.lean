import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《六盘水市乌蒙大草原景区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c29f6f6c3f96
原文节选
第十九条（节选）　进入景区的门票由风景名胜区管理机构负责出售。
办理管理主体
-/
def check_68ce973a0821_19 : Rule := ⟨"进入景区的门票", "风景名胜区管理机构", .administer, "负责出售", false, false⟩
theorem rule_68ce973a0821_19 (e : Evidence) :
    review check_68ce973a0821_19 e = .missing ↔ gap check_68ce973a0821_19 e :=
  gap_iff check_68ce973a0821_19 e
example : tests check_68ce973a0821_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
原文节选
第六条（节选）　涉及本行政区域特别重大事项、市人民代表大会职权范围内事项，需要制定地方性法规的，由市人民代表大会制定。
制定编制主体
-/
def check_d653614b330a_6 : Rule := ⟨"涉及本行政区域特别重大事项、市人民代表大会职权范围内事项，需要制定地方性法规的，", "市人民代表大会", .prepare, "制定", false, false⟩
theorem rule_d653614b330a_6 (e : Evidence) :
    review check_d653614b330a_6 e = .missing ↔ gap check_d653614b330a_6 e :=
  gap_iff check_d653614b330a_6 e
example : tests check_d653614b330a_6 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
原文节选
第八条（节选）　年度立法计划通过后，需要进行部分调整的，由法制工作机构提出调整意见，
制定编制主体
-/
def check_d653614b330a_8 : Rule := ⟨"年度立法计划通过后，需要进行部分调整的，", "法制工作机构", .prepare, "提出调整意见", false, false⟩
theorem rule_d653614b330a_8 (e : Evidence) :
    review check_d653614b330a_8 e = .missing ↔ gap check_d653614b330a_8 e :=
  gap_iff check_d653614b330a_8 e
example : tests check_d653614b330a_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
原文节选
第九条（节选）　列入年度立法计划的法规案，由提案单位组织法规草案的调研、论证和起草工作。
组织实施主体
-/
def check_d653614b330a_9 : Rule := ⟨"列入年度立法计划的法规案，", "提案单位", .organize, "组织法规草案的调研、论证和起草工作", false, false⟩
theorem rule_d653614b330a_9 (e : Evidence) :
    review check_d653614b330a_9 e = .missing ↔ gap check_d653614b330a_9 e :=
  gap_iff check_d653614b330a_9 e
example : tests check_d653614b330a_9 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《六盘水市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b234a8b10c5
原文节选
第十七条（节选）　列入市人民代表大会会议议程的法规案，大会全体会议听取关于该法规案的说明后，由各代表团审议。
决定审批主体
-/
def check_d653614b330a_17 : Rule := ⟨"列入市人民代表大会会议议程的法规案，大会全体会议听取关于该法规案的说明后，", "各代表团", .decide, "审议", false, false⟩
theorem rule_d653614b330a_17 (e : Evidence) :
    review check_d653614b330a_17 e = .missing ↔ gap check_d653614b330a_17 e :=
  gap_iff check_d653614b330a_17 e
example : tests check_d653614b330a_17 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《六盘水市城市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066147eac6d72
原文节选
第十八条（节选）　跨行政区域的受损城市山体无法确定责任人的，由市人民政府负责对受损城市山体进行修复治理。
办理管理主体
-/
def check_32e302150251_18 : Rule := ⟨"跨行政区域的受损城市山体无法确定责任人的，", "市人民政府", .administer, "负责对受损城市山体进行修复治理", false, false⟩
theorem rule_32e302150251_18 (e : Evidence) :
    review check_32e302150251_18 e = .missing ↔ gap check_32e302150251_18 e :=
  gap_iff check_32e302150251_18 e
example : tests check_32e302150251_18 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《六盘水市水城河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06610b31823e5
原文节选
第三十三条（节选）　水城河滨河绿地的护堤护岸林木、两岸景观花草树木及公共服务管理设施由城市管理行政主管部门组织营造、更新和管理。
组织实施主体
-/
def check_39885dfe01e3_33 : Rule := ⟨"水城河滨河绿地的护堤护岸林木、两岸景观花草树木及公共服务管理设施", "城市管理行政主管部门", .organize, "组织营造、更新和管理", false, false⟩
theorem rule_39885dfe01e3_33 (e : Evidence) :
    review check_39885dfe01e3_33 e = .missing ↔ gap check_39885dfe01e3_33 e :=
  gap_iff check_39885dfe01e3_33 e
example : tests check_39885dfe01e3_33 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第十七条（节选）　立法规划和立法计划由市人民代表大会有关的专门委员会、常务委员会有关的工作机构、市人民政府司法行政部门在各自职责范围内组织实施。
组织实施主体
-/
def check_ef6133525b40_17 : Rule := ⟨"立法规划和立法计划", "市人民代表大会有关的专门委员会、常务委员会有关的工作机构、市人民政府司法行政部门在各自职责范围内组织", .organize, "实施", false, false⟩
theorem rule_ef6133525b40_17 (e : Evidence) :
    review check_ef6133525b40_17 e = .missing ↔ gap check_ef6133525b40_17 e :=
  gap_iff check_ef6133525b40_17 e
example : tests check_ef6133525b40_17 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第十八条（节选）　立法规划和立法计划需要调整的，由常务委员会法制工作机构提出调整意见，
制定编制主体
-/
def check_ef6133525b40_18 : Rule := ⟨"立法规划和立法计划需要调整的，", "常务委员会法制工作机构", .prepare, "提出调整意见", false, false⟩
theorem rule_ef6133525b40_18 (e : Evidence) :
    review check_ef6133525b40_18 e = .missing ↔ gap check_ef6133525b40_18 e :=
  gap_iff check_ef6133525b40_18 e
example : tests check_ef6133525b40_18 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第六十二条（节选）　市人民代表大会及其常务委员会制定的地方性法规需要进行解释的，由常务委员会负责解释。
办理管理主体
-/
def check_ef6133525b40_62 : Rule := ⟨"市人民代表大会及其常务委员会制定的地方性法规需要进行解释的，", "常务委员会", .administer, "负责解释", false, false⟩
theorem rule_ef6133525b40_62 (e : Evidence) :
    review check_ef6133525b40_62 e = .missing ↔ gap check_ef6133525b40_62 e :=
  gap_iff check_ef6133525b40_62 e
example : tests check_ef6133525b40_62 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第六十九条（节选）　市人民代表大会及其常务委员会制定的地方性法规对同一事项的新的一般规定与旧的特别规定不一致，不能确定如何适用时，由市人民代表大会常务委员会裁决。
决定审批主体
-/
def check_ef6133525b40_69 : Rule := ⟨"市人民代表大会及其常务委员会制定的地方性法规对同一事项的新的一般规定与旧的特别规定不一致，不能确定如何适用时，", "市人民代表大会常务委员会", .decide, "裁决", false, false⟩
theorem rule_ef6133525b40_69 (e : Evidence) :
    review check_ef6133525b40_69 e = .missing ↔ gap check_ef6133525b40_69 e :=
  gap_iff check_ef6133525b40_69 e
example : tests check_ef6133525b40_69 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文节选
第九条（节选）　对在市容和环境卫生工作中成绩显著的单位和个人，由人民政府给予奖励。
办理管理主体
-/
def check_7b314c82ae9d_9 : Rule := ⟨"对在市容和环境卫生工作中成绩显著的单位和个人，", "人民政府", .administer, "给予奖励", false, false⟩
theorem rule_7b314c82ae9d_9 (e : Evidence) :
    review check_7b314c82ae9d_9 e = .missing ↔ gap check_7b314c82ae9d_9 e :=
  gap_iff check_7b314c82ae9d_9 e
example : tests check_7b314c82ae9d_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《茂名市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba59f5a6ef3
原文节选
第二十一条（节选）　城市生活垃圾由城市管理和综合执法部门组织收集、运输、处理。
组织实施主体
-/
def check_c7d9b1925f80_21 : Rule := ⟨"城市生活垃圾", "城市管理和综合执法部门", .organize, "组织收集、运输、处理", false, false⟩
theorem rule_c7d9b1925f80_21 (e : Evidence) :
    review check_c7d9b1925f80_21 e = .missing ↔ gap check_c7d9b1925f80_21 e :=
  gap_iff check_c7d9b1925f80_21 e
example : tests check_c7d9b1925f80_21 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《茂名市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba59f5a6ef3
原文节选
第三十一条（节选）　具体实施细则由市城市管理和综合执法部门另行制定。
制定编制主体
-/
def check_c7d9b1925f80_31 : Rule := ⟨"具体实施细则", "市城市管理和综合执法部门", .prepare, "制定", false, true⟩
theorem rule_c7d9b1925f80_31 (e : Evidence) :
    review check_c7d9b1925f80_31 e = .missing ↔ gap check_c7d9b1925f80_31 e :=
  gap_iff check_c7d9b1925f80_31 e
example : tests check_c7d9b1925f80_31 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

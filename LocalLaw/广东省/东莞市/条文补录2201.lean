import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第二十条（节选）　立法规划和年度立法计划需要进行调整的，由市人民代表大会常务委员会法制工作机构提出调整意见，
制定编制主体
-/
def check_77da23ff9927_20 : Rule := ⟨"立法规划和年度立法计划需要进行调整的，", "市人民代表大会常务委员会法制工作机构", .prepare, "提出调整意见", false, false⟩
theorem rule_77da23ff9927_20 (e : Evidence) :
    review check_77da23ff9927_20 e = .missing ↔ gap check_77da23ff9927_20 e :=
  gap_iff check_77da23ff9927_20 e
example : tests check_77da23ff9927_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《东莞市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2103e0c4c32eb
原文节选
第十二条（节选）　其他由属地村民委员会、居民委员会负责；
办理管理主体
-/
def check_fa0e74f8f417_12 : Rule := ⟨"其他", "属地村民委员会、居民委员会", .administer, "负责", false, false⟩
theorem rule_fa0e74f8f417_12 (e : Evidence) :
    review check_fa0e74f8f417_12 e = .missing ↔ gap check_fa0e74f8f417_12 e :=
  gap_iff check_fa0e74f8f417_12 e
example : tests check_fa0e74f8f417_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《东莞市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106b4b0d36ef
原文节选
第二十六条（节选）　具体办法由市城市管理综合执法部门制定。
制定编制主体
-/
def check_cc5fd54fd3b5_26 : Rule := ⟨"具体办法", "市城市管理综合执法部门", .prepare, "制定", false, false⟩
theorem rule_cc5fd54fd3b5_26 (e : Evidence) :
    review check_cc5fd54fd3b5_26 e = .missing ↔ gap check_cc5fd54fd3b5_26 e :=
  gap_iff check_cc5fd54fd3b5_26 e
example : tests check_cc5fd54fd3b5_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《东莞市户外广告设施和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a36c1cc78036e
原文节选
第七条（节选）　自公路两侧边沟外缘起算，国道五十米、省道三十米、县道二十米、乡道十米范围内地面广告标牌设施位置的规划由市交通运输部门负责编制，
办理管理主体
-/
def check_4e484efeb2e1_7 : Rule := ⟨"自公路两侧边沟外缘起算，国道五十米、省道三十米、县道二十米、乡道十米范围内地面广告标牌设施位置的规划", "市交通运输部门", .administer, "负责编制", false, false⟩
theorem rule_4e484efeb2e1_7 (e : Evidence) :
    review check_4e484efeb2e1_7 e = .missing ↔ gap check_4e484efeb2e1_7 e :=
  gap_iff check_4e484efeb2e1_7 e
example : tests check_4e484efeb2e1_7 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《东莞市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a4eaf7254520
原文节选
第十条（节选）　区域气候可行性论证和区域雷电风险评估由市人民政府负责组织实施。
办理管理主体
-/
def check_5b537ffb3585_10 : Rule := ⟨"区域气候可行性论证和区域雷电风险评估", "市人民政府", .administer, "负责组织实施", false, false⟩
theorem rule_5b537ffb3585_10 (e : Evidence) :
    review check_5b537ffb3585_10 e = .missing ↔ gap check_5b537ffb3585_10 e :=
  gap_iff check_5b537ffb3585_10 e
example : tests check_5b537ffb3585_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《东莞市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930468675d0ed3
原文节选
第二十四条（节选）　具体办法由市人民政府另行制定。
制定编制主体
-/
def check_3dc571c50201_24 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_3dc571c50201_24 (e : Evidence) :
    review check_3dc571c50201_24 e = .missing ↔ gap check_3dc571c50201_24 e :=
  gap_iff check_3dc571c50201_24 e
example : tests check_3dc571c50201_24 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

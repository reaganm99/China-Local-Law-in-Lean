import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《随州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817365e57ce
原文节选
第四十二条（节选）　法制工作委员会研究拟订法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_fa2edce6597d_42 : Rule := ⟨"法制工作委员会研究拟订法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_fa2edce6597d_42 (e : Evidence) :
    review check_fa2edce6597d_42 e = .missing ↔ gap check_fa2edce6597d_42 e :=
  gap_iff check_fa2edce6597d_42 e
example : tests check_fa2edce6597d_42 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《随州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bd69571228
原文节选
第二十三条（节选）　具体分类保护办法由市人民政府制定。
制定编制主体
-/
def check_9c8f83b0b965_23 : Rule := ⟨"具体分类保护办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_9c8f83b0b965_23 (e : Evidence) :
    review check_9c8f83b0b965_23 e = .missing ↔ gap check_9c8f83b0b965_23 e :=
  gap_iff check_9c8f83b0b965_23 e
example : tests check_9c8f83b0b965_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《随州市古银杏树保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882894540c1eab
原文节选
第二十八条（节选）　树龄不满一百年的银杏树为古银杏树后续资源，由市、县（市、区）人民政府另行制定保护办法。
制定编制主体
-/
def check_c530c4d65959_28 : Rule := ⟨"树龄不满一百年的银杏树为古银杏树后续资源，", "市、县（市、区）人民政府", .prepare, "制定保护办法", false, true⟩
theorem rule_c530c4d65959_28 (e : Evidence) :
    review check_c530c4d65959_28 e = .missing ↔ gap check_c530c4d65959_28 e :=
  gap_iff check_c530c4d65959_28 e
example : tests check_c530c4d65959_28 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《随州市城乡饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032af29bf2887
原文节选
第八条（节选）　市中心城区和跨县（市、区）饮用水水源保护区的划定，由市人民政府提出方案，
制定编制主体
-/
def check_2700e951775a_8 : Rule := ⟨"市中心城区和跨县（市、区）饮用水水源保护区的划定，", "市人民政府", .prepare, "提出方案", false, false⟩
theorem rule_2700e951775a_8 (e : Evidence) :
    review check_2700e951775a_8 e = .missing ↔ gap check_2700e951775a_8 e :=
  gap_iff check_2700e951775a_8 e
example : tests check_2700e951775a_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《随州市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941bf3add07128
原文节选
第二条（节选）　具体范围由市人民政府组织划定并向社会公布。
组织实施主体
-/
def check_df40b98d88bb_2 : Rule := ⟨"具体范围", "市人民政府", .organize, "组织划定并向社会公布", false, false⟩
theorem rule_df40b98d88bb_2 (e : Evidence) :
    review check_df40b98d88bb_2 e = .missing ↔ gap check_df40b98d88bb_2 e :=
  gap_iff check_df40b98d88bb_2 e
example : tests check_df40b98d88bb_2 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《随州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f69b5048c3
原文节选
第十七条（节选）　犬只管理的具体办法由市人民政府另行制定。
制定编制主体
-/
def check_33408a3b4faf_17 : Rule := ⟨"犬只管理的具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_33408a3b4faf_17 (e : Evidence) :
    review check_33408a3b4faf_17 e = .missing ↔ gap check_33408a3b4faf_17 e :=
  gap_iff check_33408a3b4faf_17 e
example : tests check_33408a3b4faf_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

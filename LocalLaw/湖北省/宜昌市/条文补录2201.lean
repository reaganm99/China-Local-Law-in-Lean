import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《宜昌市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd30433e38
原文节选
第四十五条（节选）　常务委员会工作机构研究拟订法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_661ebb005e7d_45 : Rule := ⟨"常务委员会工作机构研究拟订法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_661ebb005e7d_45 (e : Evidence) :
    review check_661ebb005e7d_45 e = .missing ↔ gap check_661ebb005e7d_45 e :=
  gap_iff check_661ebb005e7d_45 e
example : tests check_661ebb005e7d_45 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宜昌市城区重点绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814f1835596
原文节选
第十九条（节选）　不属于城市管理综合执法范围的，由市、区人民政府其他法定主管部门依法实施。
组织实施主体
-/
def check_b0a44e93ee50_19 : Rule := ⟨"不属于城市管理综合执法范围的，", "市、区人民政府其他法定主管部门", .organize, "实施", true, false⟩
theorem rule_b0a44e93ee50_19 (e : Evidence) :
    review check_b0a44e93ee50_19 e = .missing ↔ gap check_b0a44e93ee50_19 e :=
  gap_iff check_b0a44e93ee50_19 e
example : tests check_b0a44e93ee50_19 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《宜昌市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93e217e10e76
原文节选
第二十条（节选）　运行维护责任人不明确的，由县级以上人民政府确定运行维护责任人。
决定审批主体
-/
def check_1c53010df2f2_20 : Rule := ⟨"运行维护责任人不明确的，", "县级以上人民政府", .decide, "确定运行维护责任人", false, false⟩
theorem rule_1c53010df2f2_20 (e : Evidence) :
    review check_1c53010df2f2_20 e = .missing ↔ gap check_1c53010df2f2_20 e :=
  gap_iff check_1c53010df2f2_20 e
example : tests check_1c53010df2f2_20 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

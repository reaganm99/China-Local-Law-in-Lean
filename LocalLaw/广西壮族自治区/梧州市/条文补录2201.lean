import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《梧州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187fa700e2d0d7b
原文节选
第十一条（节选）　永久保护绿地管理办法，由市人民政府制定。
制定编制主体
-/
def check_2f3a3e84ee96_11 : Rule := ⟨"永久保护绿地管理办法，", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_2f3a3e84ee96_11 (e : Evidence) :
    review check_2f3a3e84ee96_11 e = .missing ↔ gap check_2f3a3e84ee96_11 e :=
  gap_iff check_2f3a3e84ee96_11 e
example : tests check_2f3a3e84ee96_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《梧州市六堡茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017dfb105db0051f
原文节选
第十条（节选）　六堡茶文化核心保护区的保护规划在国土空间规划的指导和约束下由苍梧县人民政府组织编制，
组织实施主体
-/
def check_679791455ea8_10 : Rule := ⟨"六堡茶文化核心保护区的保护规划在国土空间规划的指导和约束下", "苍梧县人民政府", .organize, "组织编制", false, false⟩
theorem rule_679791455ea8_10 (e : Evidence) :
    review check_679791455ea8_10 e = .missing ↔ gap check_679791455ea8_10 e :=
  gap_iff check_679791455ea8_10 e
example : tests check_679791455ea8_10 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《梧州市六堡茶文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1225017dfb105db0051f
原文节选
第十六条（节选）　六堡茶文化保护名录及其管理办法由市人民政府公布。
公告发布主体
-/
def check_679791455ea8_16 : Rule := ⟨"六堡茶文化保护名录及其管理办法", "市人民政府", .publish, "公布", false, false⟩
theorem rule_679791455ea8_16 (e : Evidence) :
    review check_679791455ea8_16 e = .missing ↔ gap check_679791455ea8_16 e :=
  gap_iff check_679791455ea8_16 e
example : tests check_679791455ea8_16 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《梧州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35
原文节选
第十二条（节选）　列入常务委员会年度立法计划的法规草案一般由市人民政府有关部门负责起草；
办理管理主体
-/
def check_611093d40eb6_12 : Rule := ⟨"列入常务委员会年度立法计划的法规草案一般", "市人民政府有关部门", .administer, "负责起草", false, false⟩
theorem rule_611093d40eb6_12 (e : Evidence) :
    review check_611093d40eb6_12 e = .missing ↔ gap check_611093d40eb6_12 e :=
  gap_iff check_611093d40eb6_12 e
example : tests check_611093d40eb6_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《梧州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35
原文节选
第二十四条（节选）　列入市人民代表大会会议议程的法规案，由有关的专门委员会审议，
决定审批主体
-/
def check_611093d40eb6_24 : Rule := ⟨"列入市人民代表大会会议议程的法规案，", "有关的专门委员会", .decide, "审议", false, false⟩
theorem rule_611093d40eb6_24 (e : Evidence) :
    review check_611093d40eb6_24 e = .missing ↔ gap check_611093d40eb6_24 e :=
  gap_iff check_611093d40eb6_24 e
example : tests check_611093d40eb6_24 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《梧州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35
原文节选
第四十四条（节选）　继续审议的，由法制委员会根据常务委员会会议审议意见进行修改，
决定审批主体
-/
def check_611093d40eb6_44 : Rule := ⟨"继续审议的，", "法制委员会根据常务委员会会议", .decide, "审议意见进行修改", false, false⟩
theorem rule_611093d40eb6_44 (e : Evidence) :
    review check_611093d40eb6_44 e = .missing ↔ gap check_611093d40eb6_44 e :=
  gap_iff check_611093d40eb6_44 e
example : tests check_611093d40eb6_44 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《梧州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35
原文节选
第五十一条（节选）　公布法规、报送法规备案材料的具体工作由常务委员会法制工作机构负责。
办理管理主体
-/
def check_611093d40eb6_51 : Rule := ⟨"公布法规、报送法规备案材料的具体工作", "常务委员会法制工作机构", .administer, "负责", false, false⟩
theorem rule_611093d40eb6_51 (e : Evidence) :
    review check_611093d40eb6_51 e = .missing ↔ gap check_611093d40eb6_51 e :=
  gap_iff check_611093d40eb6_51 e
example : tests check_611093d40eb6_51 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《梧州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efe42632f5f35
原文节选
第五十九条（节选）　报送常务委员会备案的市人民政府规章，由常务委员会法制工作机构负责接收、登记、分送以及审查、处理、综合协调等工作，
办理管理主体
-/
def check_611093d40eb6_59 : Rule := ⟨"报送常务委员会备案的市人民政府规章，", "常务委员会法制工作机构", .administer, "负责接收、登记、分送以及审查、处理、综合协调等工作", false, false⟩
theorem rule_611093d40eb6_59 (e : Evidence) :
    review check_611093d40eb6_59 e = .missing ↔ gap check_611093d40eb6_59 e :=
  gap_iff check_611093d40eb6_59 e
example : tests check_611093d40eb6_59 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

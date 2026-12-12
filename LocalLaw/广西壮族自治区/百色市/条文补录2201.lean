import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《百色市万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863a4209e941b5
原文节选
第二十条（节选）　具体管理办法由隆林各族自治县、西林县人民政府制定。
制定编制主体
-/
def check_ab2bef1e2114_20 : Rule := ⟨"具体管理办法", "隆林各族自治县、西林县人民政府", .prepare, "制定", false, false⟩
theorem rule_ab2bef1e2114_20 (e : Evidence) :
    review check_ab2bef1e2114_20 e = .missing ↔ gap check_ab2bef1e2114_20 e :=
  gap_iff check_ab2bef1e2114_20 e
example : tests check_ab2bef1e2114_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《百色市右江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69091de434df
原文节选
第二条（节选）　具体范围由市人民政府确定，
决定审批主体
-/
def check_61ffad8d2e7d_2 : Rule := ⟨"具体范围", "市人民政府", .decide, "确定", false, false⟩
theorem rule_61ffad8d2e7d_2 (e : Evidence) :
    review check_61ffad8d2e7d_2 e = .missing ↔ gap check_61ffad8d2e7d_2 e :=
  gap_iff check_61ffad8d2e7d_2 e
example : tests check_61ffad8d2e7d_2 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《百色市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018552d5dbc3525a
原文节选
第十九条（节选）　永久保护绿地管理办法，由市人民政府制定。
制定编制主体
-/
def check_b254d3e25eaa_19 : Rule := ⟨"永久保护绿地管理办法，", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_b254d3e25eaa_19 (e : Evidence) :
    review check_b254d3e25eaa_19 e = .missing ↔ gap check_b254d3e25eaa_19 e :=
  gap_iff check_b254d3e25eaa_19 e
example : tests check_b254d3e25eaa_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《百色市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b690039a3343c
原文节选
第八条（节选）　责任区跨行政区域的，由共同的上一级人民政府市容环境卫生行政主管部门确定。
决定审批主体
-/
def check_5e148edcf900_8 : Rule := ⟨"责任区跨行政区域的，", "共同的上一级人民政府市容环境卫生行政主管部门", .decide, "确定", false, false⟩
theorem rule_5e148edcf900_8 (e : Evidence) :
    review check_5e148edcf900_8 e = .missing ↔ gap check_5e148edcf900_8 e :=
  gap_iff check_5e148edcf900_8 e
example : tests check_5e148edcf900_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文节选
第十九条（节选）　列入年度立法计划项目的法规草案一般由市人民政府及其有关部门负责起草；
办理管理主体
-/
def check_a34a827487c2_19 : Rule := ⟨"列入年度立法计划项目的法规草案一般", "市人民政府及其有关部门", .administer, "负责起草", false, false⟩
theorem rule_a34a827487c2_19 (e : Evidence) :
    review check_a34a827487c2_19 e = .missing ↔ gap check_a34a827487c2_19 e :=
  gap_iff check_a34a827487c2_19 e
example : tests check_a34a827487c2_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文节选
第五十五条（节选）　法制委员会根据会议审议意见进行修改，提出审议结果的报告和法规草案表决稿，由主任会议决定提请常务委员会全体会议表决。
决定审批主体
-/
def check_a34a827487c2_55 : Rule := ⟨"法制委员会根据会议审议意见进行修改，提出审议结果的报告和法规草案表决稿，", "主任会议", .decide, "决定提请常务委员会全体会议表决", false, false⟩
theorem rule_a34a827487c2_55 (e : Evidence) :
    review check_a34a827487c2_55 e = .missing ↔ gap check_a34a827487c2_55 e :=
  gap_iff check_a34a827487c2_55 e
example : tests check_a34a827487c2_55 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《百色市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32bba1631779
原文节选
第十一条（节选）　传习补助标准和发放管理办法由市、县（市、区）人民政府确定。
决定审批主体
-/
def check_7c6bd195432b_11 : Rule := ⟨"传习补助标准和发放管理办法", "市、县（市、区）人民政府", .decide, "确定", false, false⟩
theorem rule_7c6bd195432b_11 (e : Evidence) :
    review check_7c6bd195432b_11 e = .missing ↔ gap check_7c6bd195432b_11 e :=
  gap_iff check_7c6bd195432b_11 e
example : tests check_7c6bd195432b_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

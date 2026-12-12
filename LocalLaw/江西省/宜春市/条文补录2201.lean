import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《宜春市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced671aa37586
原文节选
第九条（节选）　未实行物业管理的住宅区、背街小巷以及其他区域，由乡镇人民政府、街道办事处负责；
办理管理主体
-/
def check_55eb2ab81a46_9 : Rule := ⟨"未实行物业管理的住宅区、背街小巷以及其他区域，", "乡镇人民政府、街道办事处", .administer, "负责", false, false⟩
theorem rule_55eb2ab81a46_9 (e : Evidence) :
    review check_55eb2ab81a46_9 e = .missing ↔ gap check_55eb2ab81a46_9 e :=
  gap_iff check_55eb2ab81a46_9 e
example : tests check_55eb2ab81a46_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宜春市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a347789fa42a1
原文节选
第五条（节选）　市、县（市、区）人民政府爱国卫生运动委员会（以下简称爱卫会）负责统筹协调本行政区域内的爱国卫生工作，日常工作由本级人民政府卫生健康主管部门承担。
办理管理主体
-/
def check_1657d9fc1d42_5 : Rule := ⟨"市、县（市、区）人民政府爱国卫生运动委员会（以下简称爱卫会）负责统筹协调本行政区域内的爱国卫生工作，日常工作", "本级人民政府卫生健康主管部门", .administer, "承担", false, false⟩
theorem rule_1657d9fc1d42_5 (e : Evidence) :
    review check_1657d9fc1d42_5 e = .missing ↔ gap check_1657d9fc1d42_5 e :=
  gap_iff check_1657d9fc1d42_5 e
example : tests check_1657d9fc1d42_5 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宜春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce868e9143ff9
原文节选
第三条（节选）　本市实施生活垃圾分类管理的具体区域，由市人民政府确定，
决定审批主体
-/
def check_7f6cc3eec192_3 : Rule := ⟨"本市实施生活垃圾分类管理的具体区域，", "市人民政府", .decide, "确定", false, false⟩
theorem rule_7f6cc3eec192_3 (e : Evidence) :
    review check_7f6cc3eec192_3 e = .missing ↔ gap check_7f6cc3eec192_3 e :=
  gap_iff check_7f6cc3eec192_3 e
example : tests check_7f6cc3eec192_3 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宜春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce868e9143ff9
原文节选
第二十四条（节选）　跨行政区域的，由共同的上一级城市管理主管部门确定，
决定审批主体
-/
def check_7f6cc3eec192_24 : Rule := ⟨"跨行政区域的，", "共同的上一级城市管理主管部门", .decide, "确定", false, false⟩
theorem rule_7f6cc3eec192_24 (e : Evidence) :
    review check_7f6cc3eec192_24 e = .missing ↔ gap check_7f6cc3eec192_24 e :=
  gap_iff check_7f6cc3eec192_24 e
example : tests check_7f6cc3eec192_24 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《景德镇市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f404f37066644
原文节选
第四十条（节选）　管廊安全保护区范围的外边线距本体结构外边线不小于三米，管廊安全控制区外边线距本体结构外边线不小于十五米，具体范围由县级以上人民政府住房和城乡建设主管部门拟定，
制定编制主体
-/
def check_cb9c55c4cc90_40 : Rule := ⟨"管廊安全保护区范围的外边线距本体结构外边线不小于三米，管廊安全控制区外边线距本体结构外边线不小于十五米，具体范围", "县级以上人民政府住房和城乡建设主管部门", .prepare, "拟定", false, false⟩
theorem rule_cb9c55c4cc90_40 (e : Evidence) :
    review check_cb9c55c4cc90_40 e = .missing ↔ gap check_cb9c55c4cc90_40 e :=
  gap_iff check_cb9c55c4cc90_40 e
example : tests check_cb9c55c4cc90_40 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文节选
第三十一条（节选）　跨行政区域的，由共同的上一级人民政府市容和环境卫生主管部门确定，
决定审批主体
-/
def check_b059d200837b_31 : Rule := ⟨"跨行政区域的，", "共同的上一级人民政府市容和环境卫生主管部门", .decide, "确定", false, false⟩
theorem rule_b059d200837b_31 (e : Evidence) :
    review check_b059d200837b_31 e = .missing ↔ gap check_b059d200837b_31 e :=
  gap_iff check_b059d200837b_31 e
example : tests check_b059d200837b_31 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文节选
第五十七条（节选）　城市建成区范围由县级以上人民政府依法确定。
决定审批主体
-/
def check_b059d200837b_57 : Rule := ⟨"城市建成区范围", "县级以上人民政府", .decide, "确定", true, false⟩
theorem rule_b059d200837b_57 (e : Evidence) :
    review check_b059d200837b_57 e = .missing ↔ gap check_b059d200837b_57 e :=
  gap_iff check_b059d200837b_57 e
example : tests check_b059d200837b_57 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

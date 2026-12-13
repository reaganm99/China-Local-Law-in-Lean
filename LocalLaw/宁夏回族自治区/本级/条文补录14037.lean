import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第十八条（节选）　县级行政区域内多个乡镇合并编制国土空间总体规划的，由县级人民政府组织编制，
组织实施主体
-/
def check_2621b1950e60_18 : Rule := ⟨"县级行政区域内多个乡镇合并编制国土空间总体规划的，", "县级人民政府", .organize, "组织编制", false, false⟩
theorem rule_2621b1950e60_18 (e : Evidence) :
    review check_2621b1950e60_18 e = .missing ↔ gap check_2621b1950e60_18 e :=
  gap_iff check_2621b1950e60_18 e
example : tests check_2621b1950e60_18 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宁夏回族自治区地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a023c80dc5f7a
原文节选
第三十六条（节选）　经县级以上人民政府批准动用储备粮产生的价差亏损，由本级财政承担；
办理管理主体
-/
def check_1fdda9137c3d_36 : Rule := ⟨"经县级以上人民政府批准动用储备粮产生的价差亏损，", "本级财政", .administer, "承担", false, false⟩
theorem rule_1fdda9137c3d_36 (e : Evidence) :
    review check_1fdda9137c3d_36 e = .missing ↔ gap check_1fdda9137c3d_36 e :=
  gap_iff check_1fdda9137c3d_36 e
example : tests check_1fdda9137c3d_36 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《宁夏回族自治区行政复议条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fbb5131069f
原文节选
第二十八条（节选）　两个以上申请人就同一行政行为分别向两个以上有管辖权的行政复议机关申请行政复议的，由先收到行政复议申请的行政复议机关处理；
办理管理主体
-/
def check_df8f935d28cb_28 : Rule := ⟨"两个以上申请人就同一行政行为分别向两个以上有管辖权的行政复议机关申请行政复议的，", "先收到行政复议申请的行政复议机关", .administer, "处理", false, false⟩
theorem rule_df8f935d28cb_28 (e : Evidence) :
    review check_df8f935d28cb_28 e = .missing ↔ gap check_df8f935d28cb_28 e :=
  gap_iff check_df8f935d28cb_28 e
example : tests check_df8f935d28cb_28 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

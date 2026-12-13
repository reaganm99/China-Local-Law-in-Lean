import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《广西壮族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842c28e0730014
原文节选
第二十九条（节选）　在审议中有重大问题需要进一步研究的，主任会议可以决定暂不交付表决，
可选决策程序
-/
def check_20a0ab9dc7a3_29 : Rule := ⟨"在审议中有重大问题需要进一步研究的，主任会议", none, none, .decision, "决定", "暂不交付表决"⟩
theorem rule_20a0ab9dc7a3_29 (e : Evidence) (c : Claim) :
    review check_20a0ab9dc7a3_29 e c = .supported ↔ supported check_20a0ab9dc7a3_29 e c :=
  supported_iff check_20a0ab9dc7a3_29 e c
example : tests check_20a0ab9dc7a3_29 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广西壮族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7
原文节选
第二十九条（节选）　职工（代表）大会根据需要可以设立专门委员会或者专门小组，
可选组织及规划
-/
def check_b25e711425e5_29 : Rule := ⟨"职工（代表）大会根据需要", none, none, .organization, "设立", "专门委员会或者专门小组"⟩
theorem rule_b25e711425e5_29 (e : Evidence) (c : Claim) :
    review check_b25e711425e5_29 e c = .supported ↔ supported check_b25e711425e5_29 e c :=
  supported_iff check_b25e711425e5_29 e c
example : tests check_b25e711425e5_29 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广西壮族自治区投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b5c18bce71751
原文节选
第十八条（节选）　重大投资项目环境影响评价、安全评估、水土保持评估等评估（评价），可以实行统一受理、统一组织联合评估（评价）和多评合一。
可选办理方式
-/
def check_589507efeda6_18 : Rule := ⟨"重大投资项目环境影响评价、安全评估、水土保持评估等评估（评价），", none, none, .method, "实行", "统一受理、统一组织联合评估（评价）和多评合一"⟩
theorem rule_589507efeda6_18 (e : Evidence) (c : Claim) :
    review check_589507efeda6_18 e c = .supported ↔ supported check_589507efeda6_18 e c :=
  supported_iff check_589507efeda6_18 e c
example : tests check_589507efeda6_18 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

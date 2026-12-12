import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《安阳市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a6b6259626488
原文节选
第三十一条（节选）　用于完善区域公共服务设施的，经县级以上人民政府批准后可以通过划拨或者协议出让的方式办理用地手续。
可选办理方式
-/
def check_5c2b80da91fe_31 : Rule := ⟨"用于完善区域公共服务设施的，经县级以上人民政府批准后", some "经县级以上人民政府批准后", none, .method, "通过", "划拨或者协议出让的方式办理用地手续"⟩
theorem rule_5c2b80da91fe_31 (e : Evidence) (c : Claim) :
    review check_5c2b80da91fe_31 e c = .supported ↔ supported check_5c2b80da91fe_31 e c :=
  supported_iff check_5c2b80da91fe_31 e c
example : tests check_5c2b80da91fe_31 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安阳市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270cd669bb
原文节选
第三十六条（节选）　对城市管理领域的重大案件或者专项行动，市、县（市、区）人民政府可以组织城管执法部门和相关行政管理部门联合执法。
可选组织及规划
-/
def check_075d1a84ec31_36 : Rule := ⟨"对城市管理领域的重大案件或者专项行动，市、县（市、区）人民政府", none, none, .organization, "组织", "城管执法部门和相关行政管理部门联合执法"⟩
theorem rule_075d1a84ec31_36 (e : Evidence) (c : Claim) :
    review check_075d1a84ec31_36 e c = .supported ↔ supported check_075d1a84ec31_36 e c :=
  supported_iff check_075d1a84ec31_36 e c
example : tests check_075d1a84ec31_36 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

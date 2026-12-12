import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《宣城市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d170251112
原文节选
第十二条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_abeffa6fad7c_12 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_abeffa6fad7c_12 (e : Evidence) (c : Claim) :
    review check_abeffa6fad7c_12 e c = .supported ↔ supported check_abeffa6fad7c_12 e c :=
  supported_iff check_abeffa6fad7c_12 e c
example : tests check_abeffa6fad7c_12 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宣城市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151
原文节选
第五十二条（节选）　在老旧小区和电梯更新改造中，业主大会可以采取在管理规约和业主大会议事规则中约定委托表决、异议表决等方式使用物业专项维修资金。
可选办理方式
-/
def check_dab41733de86_52 : Rule := ⟨"在老旧小区和电梯更新改造中，业主大会", none, none, .method, "采取", "在管理规约和业主大会议事规则中约定委托表决、异议表决等方式使用物业专项维修资金"⟩
theorem rule_dab41733de86_52 (e : Evidence) (c : Claim) :
    review check_dab41733de86_52 e c = .supported ↔ supported check_dab41733de86_52 e c :=
  supported_iff check_dab41733de86_52 e c
example : tests check_dab41733de86_52 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宣城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f620219c12d2
原文节选
第四十五条（节选）　市人民政府可以根据本条例规定，制定具体实施办法。
可选组织及规划
-/
def check_ee2f43aacf4d_45 : Rule := ⟨"市人民政府", none, some "根据本条例规定", .organization, "制定", "具体实施办法"⟩
theorem rule_ee2f43aacf4d_45 (e : Evidence) (c : Claim) :
    review check_ee2f43aacf4d_45 e c = .supported ↔ supported check_ee2f43aacf4d_45 e c :=
  supported_iff check_ee2f43aacf4d_45 e c
example : tests check_ee2f43aacf4d_45 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

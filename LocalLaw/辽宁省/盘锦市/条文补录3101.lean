import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《盘锦市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb629e0e245e
原文节选
第十五条（节选）　排污单位承担大气污染治理的主体责任，可以委托具有相应资质的第三方，
可选委托、授权及邀请
-/
def check_cd7a6bbd4b11_15 : Rule := ⟨"排污单位承担大气污染治理的主体责任，", none, none, .entrust, "委托", "具有相应资质的第三方"⟩
theorem rule_cd7a6bbd4b11_15 (e : Evidence) (c : Claim) :
    review check_cd7a6bbd4b11_15 e c = .supported ↔ supported check_cd7a6bbd4b11_15 e c :=
  supported_iff check_cd7a6bbd4b11_15 e c
example : tests check_cd7a6bbd4b11_15 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《盘锦市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9d4923f0efa
原文节选
第十五条（节选）　承担文明行为促进工作职责的有关部门，可以聘请文明行为劝导员、监督员，
可选委托、授权及邀请
-/
def check_94ed7415319b_15 : Rule := ⟨"承担文明行为促进工作职责的有关部门，", none, none, .entrust, "聘请", "文明行为劝导员、监督员"⟩
theorem rule_94ed7415319b_15 (e : Evidence) (c : Claim) :
    review check_94ed7415319b_15 e c = .supported ↔ supported check_94ed7415319b_15 e c :=
  supported_iff check_94ed7415319b_15 e c
example : tests check_94ed7415319b_15 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《盘锦市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179c63487f70a37
原文节选
第二十六条（节选）　鼓励开展水权交易，计划用水户采取节水措施，节约的水量可以按照国家有关规定进行有偿转让。
可选办理方式
-/
def check_53638b5fc022_26 : Rule := ⟨"鼓励开展水权交易，计划用水户采取节水措施，节约的水量", none, some "按照国家有关规定", .method, "进行", "有偿转让"⟩
theorem rule_53638b5fc022_26 (e : Evidence) (c : Claim) :
    review check_53638b5fc022_26 e c = .supported ↔ supported check_53638b5fc022_26 e c :=
  supported_iff check_53638b5fc022_26 e c
example : tests check_53638b5fc022_26 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

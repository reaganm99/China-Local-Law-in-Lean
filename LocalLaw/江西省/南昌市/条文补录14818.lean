import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第二十四条（节选）　对企业设立申请，有关行政管理部门可以以书面形式一次性告知其条件和法律责任，
可选办理方式
-/
def check_f9422a839238_24 : Rule := ⟨"对企业设立申请，有关行政管理部门", none, none, .method, "以书面形式", "一次性告知其条件和法律责任"⟩
theorem rule_f9422a839238_24 (e : Evidence) (c : Claim) :
    review check_f9422a839238_24 e c = .supported ↔ supported check_f9422a839238_24 e c :=
  supported_iff check_f9422a839238_24 e c
example : tests check_f9422a839238_24 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

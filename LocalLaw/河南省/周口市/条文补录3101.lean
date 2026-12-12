import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《河南周口国家农业高新技术产业示范区发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d16a6afa22796
原文节选
第三十九条（节选）　农高区内的集体经济组织受农户书面委托，可以组织本集体经济组织农户与经营主体协商，
可选组织及规划
-/
def check_35dabc10bc83_39 : Rule := ⟨"农高区内的集体经济组织受农户书面委托，", none, none, .organization, "组织", "本集体经济组织农户与经营主体协商"⟩
theorem rule_35dabc10bc83_39 (e : Evidence) (c : Claim) :
    review check_35dabc10bc83_39 e c = .supported ↔ supported check_35dabc10bc83_39 e c :=
  supported_iff check_35dabc10bc83_39 e c
example : tests check_35dabc10bc83_39 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

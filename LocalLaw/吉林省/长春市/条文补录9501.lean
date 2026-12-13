import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《长春市城市公共汽电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f05fcd425f10
原文节选
第二十条（节选）　取得线路经营许可的经营企业，应当按照线路运营协议要求提供连续服务，不得擅自变更运营线路、停靠站点、运营时间或者中断运营服务。
对应履行行为与禁止行为
-/
def check_73c706626289_20 : Rule :=
  ⟨"取得线路经营许可的经营企业，", "按照线路运营协议要求提供连续服务", "擅自变更运营线路、停靠站点、运营时间或者中断运营服务"⟩
theorem rule_73c706626289_20 (e : Evidence) :
    (review check_73c706626289_20 e = .bothMet ↔
      e.scope check_73c706626289_20.context = .yes ∧ e.linked = .yes ∧
      e.performed check_73c706626289_20.required = .yes ∧ e.occurred check_73c706626289_20.forbidden = .no) ∧
    (review check_73c706626289_20 e = .bothFailed ↔
      e.scope check_73c706626289_20.context = .yes ∧ e.linked = .yes ∧
      e.performed check_73c706626289_20.required = .no ∧ e.occurred check_73c706626289_20.forbidden = .yes) :=
  outcomes check_73c706626289_20 e
example : tests check_73c706626289_20 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《长春市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5ecc33630
原文节选
第十五条（节选）　生产、销售用能产品和使用用能设备的单位和个人，必须在国家规定的期限内，停止生产、销售国家明令淘汰的用能产品，停止使用国家明令淘汰的用能设备，并不得将淘汰的设备转让使用。
对应履行行为与禁止行为
-/
def check_a3affde58831_15 : Rule :=
  ⟨"生产、销售用能产品和使用用能设备的单位和个人，", "在国家规定的期限内，停止生产、销售国家明令淘汰的用能产品，停止使用国家明令淘汰的用能设备", "将淘汰的设备转让使用"⟩
theorem rule_a3affde58831_15 (e : Evidence) :
    (review check_a3affde58831_15 e = .bothMet ↔
      e.scope check_a3affde58831_15.context = .yes ∧ e.linked = .yes ∧
      e.performed check_a3affde58831_15.required = .yes ∧ e.occurred check_a3affde58831_15.forbidden = .no) ∧
    (review check_a3affde58831_15 e = .bothFailed ↔
      e.scope check_a3affde58831_15.context = .yes ∧ e.linked = .yes ∧
      e.performed check_a3affde58831_15.required = .no ∧ e.occurred check_a3affde58831_15.forbidden = .yes) :=
  outcomes check_a3affde58831_15 e
example : tests check_a3affde58831_15 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement

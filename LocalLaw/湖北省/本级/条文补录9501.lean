import LocalLaw.MixedConduct

/- 先核对同一主体、同一事项、前置条件与例外是否适用。履行与禁止行为分别举证，
禁止行为未查明不能据以判定未发生，已履行也不能抵消同一事项上的禁令冲突。
各段内部行为及其时间、触发条件和例外由外部核实，只核对节选内容。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MixedConduct
open LocalLaw.Conditional (Fact)

/- 《湖北省专利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282eb55d721f
原文节选
第十三条（节选）　被授予专利权的单位应当按照约定或者有关规定，对发明人或者设计人给予奖励和报酬，不得取消或者以不合理的条件限制发明人、设计人依法获得奖励和报酬的权利。
对应履行行为与禁止行为
-/
def check_5516b293877e_13 : Rule :=
  ⟨"被授予专利权的单位", "按照约定或者有关规定，对发明人或者设计人给予奖励和报酬", "取消或者以不合理的条件限制发明人、设计人依法获得奖励和报酬的权利"⟩
theorem rule_5516b293877e_13 (e : Evidence) :
    (review check_5516b293877e_13 e = .bothMet ↔
      e.scope check_5516b293877e_13.context = .yes ∧ e.linked = .yes ∧
      e.performed check_5516b293877e_13.required = .yes ∧ e.occurred check_5516b293877e_13.forbidden = .no) ∧
    (review check_5516b293877e_13 e = .bothFailed ↔
      e.scope check_5516b293877e_13.context = .yes ∧ e.linked = .yes ∧
      e.performed check_5516b293877e_13.required = .no ∧ e.occurred check_5516b293877e_13.forbidden = .yes) :=
  outcomes check_5516b293877e_13 e
example : tests check_5516b293877e_13 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d58764dcd
原文节选
第十一条（节选）　父母或者其他监护人应当妥善保护未成年人财产，除有利于未成年人的利益外，不得处分其财产。
对应履行行为与禁止行为
-/
def check_e363feb4d1f9_11 : Rule :=
  ⟨"父母或者其他监护人", "妥善保护未成年人财产，除有利于未成年人的利益外", "处分其财产"⟩
theorem rule_e363feb4d1f9_11 (e : Evidence) :
    (review check_e363feb4d1f9_11 e = .bothMet ↔
      e.scope check_e363feb4d1f9_11.context = .yes ∧ e.linked = .yes ∧
      e.performed check_e363feb4d1f9_11.required = .yes ∧ e.occurred check_e363feb4d1f9_11.forbidden = .no) ∧
    (review check_e363feb4d1f9_11 e = .bothFailed ↔
      e.scope check_e363feb4d1f9_11.context = .yes ∧ e.linked = .yes ∧
      e.performed check_e363feb4d1f9_11.required = .no ∧ e.occurred check_e363feb4d1f9_11.forbidden = .yes) :=
  outcomes check_e363feb4d1f9_11 e
example : tests check_e363feb4d1f9_11 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《湖北省民用机场净空安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810f80a5161
原文节选
第十七条（节选）　信鸽协会应当做好协会会员、俱乐部等的管理工作，监督其严格遵守有关规定，在饲养、放飞信鸽和组织竞赛等活动时，不得影响民用机场净空安全。
对应履行行为与禁止行为
-/
def check_d4fdb04e05a8_17 : Rule :=
  ⟨"信鸽协会", "做好协会会员、俱乐部等的管理工作，监督其严格遵守有关规定，在饲养、放飞信鸽和组织竞赛等活动时", "影响民用机场净空安全"⟩
theorem rule_d4fdb04e05a8_17 (e : Evidence) :
    (review check_d4fdb04e05a8_17 e = .bothMet ↔
      e.scope check_d4fdb04e05a8_17.context = .yes ∧ e.linked = .yes ∧
      e.performed check_d4fdb04e05a8_17.required = .yes ∧ e.occurred check_d4fdb04e05a8_17.forbidden = .no) ∧
    (review check_d4fdb04e05a8_17 e = .bothFailed ↔
      e.scope check_d4fdb04e05a8_17.context = .yes ∧ e.linked = .yes ∧
      e.performed check_d4fdb04e05a8_17.required = .no ∧ e.occurred check_d4fdb04e05a8_17.forbidden = .yes) :=
  outcomes check_d4fdb04e05a8_17 e
example : tests check_d4fdb04e05a8_17 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

/- 《湖北省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc29d57ea7
原文节选
第十八条（节选）　船舶垃圾、生活污水、含油污水、残油、废油等船舶水污染物，应当按照国家和本省有关规定分类收集、储存，并交付港口、码头、水上服务区或者其他船舶水污染物接收单位依法处理，不得向水体排放。
对应履行行为与禁止行为
-/
def check_5dcb054b2bcb_18 : Rule :=
  ⟨"船舶垃圾、生活污水、含油污水、残油、废油等船舶水污染物，", "按照国家和本省有关规定分类收集、储存，并交付港口、码头、水上服务区或者其他船舶水污染物接收单位依法处理", "向水体排放"⟩
theorem rule_5dcb054b2bcb_18 (e : Evidence) :
    (review check_5dcb054b2bcb_18 e = .bothMet ↔
      e.scope check_5dcb054b2bcb_18.context = .yes ∧ e.linked = .yes ∧
      e.performed check_5dcb054b2bcb_18.required = .yes ∧ e.occurred check_5dcb054b2bcb_18.forbidden = .no) ∧
    (review check_5dcb054b2bcb_18 e = .bothFailed ↔
      e.scope check_5dcb054b2bcb_18.context = .yes ∧ e.linked = .yes ∧
      e.performed check_5dcb054b2bcb_18.required = .no ∧ e.occurred check_5dcb054b2bcb_18.forbidden = .yes) :=
  outcomes check_5dcb054b2bcb_18 e
example : tests check_5dcb054b2bcb_18 =
    [.outside, .pending, .unrelated, .pending, .banConflict, .bothMet, .banPending,
     .bothFailed, .dutyMissing, .dutyMissingBanPending, .conflictDutyPending,
     .dutyPending, .pending] := by rfl

end LocalLaw.Supplement

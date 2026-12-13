import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《巴音郭楞蒙古自治州物业管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6927feba0169284468b30008
原文节选
第二十九条（节选）　住宅共用部位、共用设施设备维修和更新、改造，需要使用住宅专项维修资金的，按照下列规定分摊：（一）用于小区共用设施设备维修和更新、改造的，由小区业主按照其拥有物业的建筑面积比例承担，并从小区业主缴存的住宅专项维修资金中列支；（二）用于整幢楼本体共用部位、共用设施设备维修和更新、改造的，由整幢楼业主按照其拥有物业的建筑面积比例承担，并从该幢业主缴存的住宅专项维修资金中列支；（三）用于本单元内共用部位、共用设施设备维修和更新、改造的，由本单元业主按照其拥有物业的建筑面积比例承担，并从该单元业主缴存的住宅专项维修资金中列支。
按项核对办理规定
-/
def check_7544b42e8e33_29 : Rule :=
  ⟨"住宅共用部位、共用设施设备维修和更新、改造，需要使用住宅专项维修资金的，按照下列规定分摊：", .standard, ["用于小区共用设施设备维修和更新、改造的，由小区业主按照其拥有物业的建筑面积比例承担，并从小区业主缴存的住宅专项维修资金中列支", "用于整幢楼本体共用部位、共用设施设备维修和更新、改造的，由整幢楼业主按照其拥有物业的建筑面积比例承担，并从该幢业主缴存的住宅专项维修资金中列支", "用于本单元内共用部位、共用设施设备维修和更新、改造的，由本单元业主按照其拥有物业的建筑面积比例承担，并从该单元业主缴存的住宅专项维修资金中列支"]⟩
theorem rule_7544b42e8e33_29 (i : Nat) (e : Evidence) :
    review check_7544b42e8e33_29 i e = positive check_7544b42e8e33_29.mode ↔
    e.scope check_7544b42e8e33_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7544b42e8e33_29 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7544b42e8e33_29 i e
example : tests check_7544b42e8e33_29 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《常德市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181831d241801833ef715ee50ce
原文节选
第十五条（节选）　单位和个人应当按照下列规定分类投放生活垃圾:（一）可回收物投放至可回收物集中收集点、回收容器或者交售可回收物回收网点；（二）有害垃圾投放至有害垃圾集中收集点或者交给有资质的回收单位；（三）厨余垃圾投放至厨余垃圾集中收集点或者收集容器，不得将厨余垃圾与一次性餐饮用品、酒水饮料容器、塑料袋等杂物混合；（四）其他垃圾投放至其他垃圾收集容器。
按项核对办理要求
-/
def check_b9067eec8956_15 : Rule :=
  ⟨"单位和个人应当按照下列规定分类投放生活垃圾:", .duty, ["可回收物投放至可回收物集中收集点、回收容器或者交售可回收物回收网点", "有害垃圾投放至有害垃圾集中收集点或者交给有资质的回收单位", "厨余垃圾投放至厨余垃圾集中收集点或者收集容器，不得将厨余垃圾与一次性餐饮用品、酒水饮料容器、塑料袋等杂物混合", "其他垃圾投放至其他垃圾收集容器"]⟩
theorem rule_b9067eec8956_15 (i : Nat) (e : Evidence) :
    review check_b9067eec8956_15 i e = positive check_b9067eec8956_15.mode ↔
    e.scope check_b9067eec8956_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b9067eec8956_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b9067eec8956_15 i e
example : tests check_b9067eec8956_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement

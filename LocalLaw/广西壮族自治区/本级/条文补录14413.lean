import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《海峡两岸（广西玉林）农业合作试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e25104213e
原文节选
第十二条（节选）　鼓励在下列领域进行重点合作:（一）亚热带特色农产品引进、繁育、生产、加工、储运和市场营销;（二）亚热带农业技术研究、培训、交流;（三）农业标准化示范基地建设;（四）农业技术人员交流、农业技术引进和高新农产品培育。
按项核对政策支持
-/
def check_f121466f2ac8_12 : Rule :=
  ⟨"鼓励在下列领域进行重点合作:", .support, ["亚热带特色农产品引进、繁育、生产、加工、储运和市场营销", "亚热带农业技术研究、培训、交流", "农业标准化示范基地建设", "农业技术人员交流、农业技术引进和高新农产品培育"]⟩
theorem rule_f121466f2ac8_12 (i : Nat) (e : Evidence) :
    review check_f121466f2ac8_12 i e = positive check_f121466f2ac8_12.mode ↔
    e.scope check_f121466f2ac8_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f121466f2ac8_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f121466f2ac8_12 i e
example : tests check_f121466f2ac8_12 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement

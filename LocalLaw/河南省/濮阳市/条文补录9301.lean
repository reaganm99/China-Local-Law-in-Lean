import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文节选
第十八条（节选）　符合第九条规定的下列事项由市人民代表大会制定地方性法规：（一）本市特别重大事项；（二）市人民代表大会及其常务委员会立法程序；（三）法律规定由市人民代表大会制定地方性法规的其他事项。
按项核对地方立法事项
-/
def check_8197d3d17f94_18 : Rule :=
  ⟨"符合第九条规定的下列事项由市人民代表大会制定地方性法规：", .legislation, ["本市特别重大事项", "市人民代表大会及其常务委员会立法程序", "法律规定由市人民代表大会制定地方性法规的其他事项"]⟩
theorem rule_8197d3d17f94_18 (i : Nat) (e : Evidence) :
    review check_8197d3d17f94_18 i e = positive check_8197d3d17f94_18.mode ↔
    e.scope check_8197d3d17f94_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8197d3d17f94_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_8197d3d17f94_18 i e
example : tests check_8197d3d17f94_18 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《濮阳市基层网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919ba3ae05312a
原文节选
第十一条（节选）　网格化服务管理人员应当接受乡镇人民政府、街道办事处的管理，按照下列规定履行职责：（一）网格长负责统筹协调所属网格的基层网格化服务管理工作；（二）网格指导员负责指导、督促、协调、参与所属网格的基层网格化服务管理工作；（三）专职网格员负责所属网格的具体服务管理工作，开展日常排查走访，发现、报送、办理或者协助办理纳入事项清单的事项；（四）兼职网格员协助网格长、专职网格员开展工作。
按项核对办理要求
-/
def check_049aef27d1f1_11 : Rule :=
  ⟨"网格化服务管理人员应当接受乡镇人民政府、街道办事处的管理，按照下列规定履行职责：", .duty, ["网格长负责统筹协调所属网格的基层网格化服务管理工作", "网格指导员负责指导、督促、协调、参与所属网格的基层网格化服务管理工作", "专职网格员负责所属网格的具体服务管理工作，开展日常排查走访，发现、报送、办理或者协助办理纳入事项清单的事项", "兼职网格员协助网格长、专职网格员开展工作"]⟩
theorem rule_049aef27d1f1_11 (i : Nat) (e : Evidence) :
    review check_049aef27d1f1_11 i e = positive check_049aef27d1f1_11.mode ↔
    e.scope check_049aef27d1f1_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_049aef27d1f1_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_049aef27d1f1_11 i e
example : tests check_049aef27d1f1_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement

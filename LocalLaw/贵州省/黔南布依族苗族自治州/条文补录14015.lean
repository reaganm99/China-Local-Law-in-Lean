import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《黔南布依族苗族自治州幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c0ea12215f55
原文节选
第三十三条（节选）　自治州、县（市）人民政府有关部门及其工作人员有下列情形之一的，对负有责任的领导人员和直接责任人依法给予处理：（一）违反本条例第十二条擅自变更幼儿园布局专项规划的；（二）违反本条例第十八条第二款未按照规定在新建居民住宅区规划设计幼儿园的，给予办理用地和规划手续、办理施工许可手续的;（三）其他玩忽职守、滥用职权、徇私舞弊的行为。
按项核对择一事由
-/
def check_25a9e8f2d5c8_33 : Rule :=
  ⟨"自治州、县（市）人民政府有关部门及其工作人员有下列情形之一的，对负有责任的领导人员和直接责任人依法给予处理：", .trigger, ["违反本条例第十二条擅自变更幼儿园布局专项规划的", "违反本条例第十八条第二款未按照规定在新建居民住宅区规划设计幼儿园的，给予办理用地和规划手续、办理施工许可手续的", "其他玩忽职守、滥用职权、徇私舞弊的行为"]⟩
theorem rule_25a9e8f2d5c8_33 (i : Nat) (e : Evidence) :
    review check_25a9e8f2d5c8_33 i e = positive check_25a9e8f2d5c8_33.mode ↔
    e.scope check_25a9e8f2d5c8_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_25a9e8f2d5c8_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_25a9e8f2d5c8_33 i e
example : tests check_25a9e8f2d5c8_33 =
    [.badIndex, .badIndex, .reasonMatch, .reasonMatch, .notMatched, .notMatched, .reasonMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《临沂市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf9dbed830b4
原文节选
第三十九条（节选）　承办单位应当采取下列措施，主动发现问题、解决问题：（一）建立健全热线数据分析制度，定期分析诉求办理情况，改进工作薄弱环节；（二）预判季节性、周期性问题，制定工作预案，做好应对准备；（三）研究新业态、新领域问题，加强服务指导和监督管理；（四）积极对接企业和群众需求，专题研究集中反映、反复提出的诉求，开展源头治理。
按项核对办理要求
-/
def check_40881c0ebe39_39 : Rule :=
  ⟨"承办单位应当采取下列措施，主动发现问题、解决问题：", .duty, ["建立健全热线数据分析制度，定期分析诉求办理情况，改进工作薄弱环节", "预判季节性、周期性问题，制定工作预案，做好应对准备", "研究新业态、新领域问题，加强服务指导和监督管理", "积极对接企业和群众需求，专题研究集中反映、反复提出的诉求，开展源头治理"]⟩
theorem rule_40881c0ebe39_39 (i : Nat) (e : Evidence) :
    review check_40881c0ebe39_39 i e = positive check_40881c0ebe39_39.mode ↔
    e.scope check_40881c0ebe39_39.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_40881c0ebe39_39 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_40881c0ebe39_39 i e
example : tests check_40881c0ebe39_39 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《临沂市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a4af6642688
原文节选
第二十二条（节选）　市、县（区）人民政府应当按照下列规定为老年人提供基本公共服务：（一）为六十五周岁以上老年人每年进行一次免费体格检查和健康指导；（二）推进落实八十周岁以上老年人高龄津贴制度；（三）对符合条件的经济困难老年人给予适当生活补贴和护理补贴；（四）对分散供养的特困老年人每月给予一定数额的生活补贴和护理补贴；（五）对符合条件的高龄、失能、残疾等老年人家庭适老化改造给予补助；（六）为符合条件的经济困难、高龄、失能、计划生育特殊家庭等特殊老年人提供适当的免费居家养老服务，优先安排入住公办养老机构；（七）国家、省和市规定的其他基本公共服务。
按项核对办理要求
-/
def check_dfa819ccc36d_22 : Rule :=
  ⟨"市、县（区）人民政府应当按照下列规定为老年人提供基本公共服务：", .duty, ["为六十五周岁以上老年人每年进行一次免费体格检查和健康指导", "推进落实八十周岁以上老年人高龄津贴制度", "对符合条件的经济困难老年人给予适当生活补贴和护理补贴", "对分散供养的特困老年人每月给予一定数额的生活补贴和护理补贴", "对符合条件的高龄、失能、残疾等老年人家庭适老化改造给予补助", "为符合条件的经济困难、高龄、失能、计划生育特殊家庭等特殊老年人提供适当的免费居家养老服务，优先安排入住公办养老机构", "国家、省和市规定的其他基本公共服务"]⟩
theorem rule_dfa819ccc36d_22 (i : Nat) (e : Evidence) :
    review check_dfa819ccc36d_22 i e = positive check_dfa819ccc36d_22.mode ↔
    e.scope check_dfa819ccc36d_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_dfa819ccc36d_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_dfa819ccc36d_22 i e
example : tests check_dfa819ccc36d_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《临沂市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58898987ed9
原文节选
第二十六条（节选）　住宅电梯保修期满后的修理、改造、更新所需资金，可以通过下列方式筹集：（一）已交存住宅专项维修资金的，按照住宅专项维修资金使用管理的有关规定列支；（二）未交存住宅专项维修资金或者住宅专项维修资金余额不足的，由所有权人承担。
按项核对可选方式
-/
def check_43edd8188fe4_26 : Rule :=
  ⟨"住宅电梯保修期满后的修理、改造、更新所需资金，可以通过下列方式筹集：", .option, ["已交存住宅专项维修资金的，按照住宅专项维修资金使用管理的有关规定列支", "未交存住宅专项维修资金或者住宅专项维修资金余额不足的，由所有权人承担"]⟩
theorem rule_43edd8188fe4_26 (i : Nat) (e : Evidence) :
    review check_43edd8188fe4_26 i e = positive check_43edd8188fe4_26.mode ↔
    e.scope check_43edd8188fe4_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_43edd8188fe4_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_43edd8188fe4_26 i e
example : tests check_43edd8188fe4_26 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement

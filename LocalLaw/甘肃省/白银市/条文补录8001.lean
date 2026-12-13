import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《白银市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101726db9c91a7055
原文节选
第四十三条（节选）　对违反本条例规定的其他行为，法律法规已有处罚规定的，依照其规定。
另有规定援引核对
-/
def check_8915c30b0427_43 : Rule :=
  ⟨"对违反本条例规定的其他行为，", "法律法规已有处罚规定", "的，依照其规定", .law, [.regulation], true⟩
theorem rule_8915c30b0427_43 (e : Evidence) :
    review check_8915c30b0427_43 e = branch check_8915c30b0427_43 ↔ matched check_8915c30b0427_43 e :=
  branch_iff check_8915c30b0427_43 e
example : tests check_8915c30b0427_43 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《白银市民情直通平台诉求办理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193dc87da6e6098
原文节选
第二条（节选）　法律、法规对平台诉求办理已有规定的，依照其规定执行。
另有规定援引核对
-/
def check_6a8630801f77_2 : Rule :=
  ⟨"", "法律、法规对平台诉求办理已有规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_6a8630801f77_2 (e : Evidence) :
    review check_6a8630801f77_2 e = branch check_6a8630801f77_2 ↔ matched check_6a8630801f77_2 e :=
  branch_iff check_6a8630801f77_2 e
example : tests check_6a8630801f77_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《白银市祖厉河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04262b67d0d76
原文节选
第二条（节选）　祖厉河流域水环境保护有关活动适用本条例，法律、行政法规已有规定的，依照其规定执行。
另有规定援引核对
-/
def check_0dfddc58cb18_2 : Rule :=
  ⟨"祖厉河流域水环境保护有关活动适用本条例，", "法律、行政法规已有规定", "的，依照其规定执行", .law, [.administrative], true⟩
theorem rule_0dfddc58cb18_2 (e : Evidence) :
    review check_0dfddc58cb18_2 e = branch check_0dfddc58cb18_2 ↔ matched check_0dfddc58cb18_2 e :=
  branch_iff check_0dfddc58cb18_2 e
example : tests check_0dfddc58cb18_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement

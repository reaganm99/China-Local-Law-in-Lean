import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《昆明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655f57d60486f
原文节选
第五条（节选）　法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定援引核对
-/
def check_ad2f08168a05_5 : Rule :=
  ⟨"", "法律对设区的市制定地方性法规的事项另有规定", "的，从其规定", .law, [], true⟩
theorem rule_ad2f08168a05_5 (e : Evidence) :
    review check_ad2f08168a05_5 e = branch check_ad2f08168a05_5 ↔ matched check_ad2f08168a05_5 e :=
  branch_iff check_ad2f08168a05_5 e
example : tests check_ad2f08168a05_5 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《昆明市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e058f62be131e
原文节选
第五十二条（节选）　违反本条例规定的行为，法律、法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_314241a8136c_52 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处理规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_314241a8136c_52 (e : Evidence) :
    review check_314241a8136c_52 e = branch check_314241a8136c_52 ↔ matched check_314241a8136c_52 e :=
  branch_iff check_314241a8136c_52 e
example : tests check_314241a8136c_52 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《昆明市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180923ce0875ee0
原文节选
第五十五条（节选）　法律、法规另有规定的从其规定。
另有规定援引核对
-/
def check_d9b6de488bcc_55 : Rule :=
  ⟨"", "法律、法规另有规定", "的从其规定", .law, [.regulation], true⟩
theorem rule_d9b6de488bcc_55 (e : Evidence) :
    review check_d9b6de488bcc_55 e = branch check_d9b6de488bcc_55 ↔ matched check_d9b6de488bcc_55 e :=
  branch_iff check_d9b6de488bcc_55 e
example : tests check_d9b6de488bcc_55 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement

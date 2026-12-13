import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《鹤壁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f444e52bc5aa4
原文节选
第四条（节选）　市人民代表大会及其常务委员会可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规，法律对设区的市制定地方性法规的事项另有规定的，从其规定。
另有规定援引核对
-/
def check_5839faa4836e_4 : Rule :=
  ⟨"市人民代表大会及其常务委员会可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规，", "法律对设区的市制定地方性法规的事项另有规定", "的，从其规定", .law, [], true⟩
theorem rule_5839faa4836e_4 (e : Evidence) :
    review check_5839faa4836e_4 e = branch check_5839faa4836e_4 ↔ matched check_5839faa4836e_4 e :=
  branch_iff check_5839faa4836e_4 e
example : tests check_5839faa4836e_4 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《鹤壁市民营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1a59fc5007fc
原文节选
第二十七条（节选）　本市行政区域内民营企业以外的其他民营市场主体的权益保护工作，参照本条例执行，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_ca5b4197d59e_27 : Rule :=
  ⟨"本市行政区域内民营企业以外的其他民营市场主体的权益保护工作，参照本条例执行，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_ca5b4197d59e_27 (e : Evidence) :
    review check_ca5b4197d59e_27 e = branch check_ca5b4197d59e_27 ↔ matched check_ca5b4197d59e_27 e :=
  branch_iff check_ca5b4197d59e_27 e
example : tests check_ca5b4197d59e_27 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement

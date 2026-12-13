import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第三十八条（节选）　列入会议议程的法规案审议,按照《昌吉回族自治州立法条例》的有关规定执行。
按明文援引核对办理
-/
def check_6c7a4130b23d_38 : Rule :=
  ⟨"列入会议议程的法规案审议,", "按照", "《昌吉回族自治州立法条例》的有关规定", "执行", .direct⟩
theorem rule_6c7a4130b23d_38 (e : Evidence) :
    review check_6c7a4130b23d_38 e = success check_6c7a4130b23d_38.mode ↔
    e.scope check_6c7a4130b23d_38.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_6c7a4130b23d_38.authority = .yes ∧ e.version check_6c7a4130b23d_38.authority = .yes ∧
    route check_6c7a4130b23d_38 e = .yes ∧ e.performed check_6c7a4130b23d_38.act = .yes ∧
    e.conformity check_6c7a4130b23d_38.authority check_6c7a4130b23d_38.act = .yes :=
  success_iff check_6c7a4130b23d_38 e
example : tests check_6c7a4130b23d_38 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《昌吉回族自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188321ae1018842f2c4042544
原文节选
第四十八条（节选）　国民经济和社会发展五年规划纲要草案和中长期规划纲要草案的审查、批准程序，参照本章有关规定执行。
按参照援引核对办理
-/
def check_6c7a4130b23d_48 : Rule :=
  ⟨"国民经济和社会发展五年规划纲要草案和中长期规划纲要草案的审查、批准程序，", "参照", "本章有关规定", "执行", .analogous⟩
theorem rule_6c7a4130b23d_48 (e : Evidence) :
    review check_6c7a4130b23d_48 e = success check_6c7a4130b23d_48.mode ↔
    e.scope check_6c7a4130b23d_48.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_6c7a4130b23d_48.authority = .yes ∧ e.version check_6c7a4130b23d_48.authority = .yes ∧
    route check_6c7a4130b23d_48 e = .yes ∧ e.performed check_6c7a4130b23d_48.act = .yes ∧
    e.conformity check_6c7a4130b23d_48.authority check_6c7a4130b23d_48.act = .yes :=
  success_iff check_6c7a4130b23d_48 e
example : tests check_6c7a4130b23d_48 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement

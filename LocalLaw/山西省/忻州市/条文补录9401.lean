import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《忻州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5b7500d62c8
原文节选
第四十八条（节选）　有关机关向常务委员会提出人事任免案，拟任命人员应当根据有关规定在全体会议上作拟任职发言或者提交书面发言材料。
按明文援引核对办理
-/
def check_8c9aadab148a_48 : Rule :=
  ⟨"有关机关向常务委员会提出人事任免案，拟任命人员应当", "根据", "有关规定", "在全体会议上作拟任职发言或者提交书面发言材料", .direct⟩
theorem rule_8c9aadab148a_48 (e : Evidence) :
    review check_8c9aadab148a_48 e = success check_8c9aadab148a_48.mode ↔
    e.scope check_8c9aadab148a_48.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_8c9aadab148a_48.authority = .yes ∧ e.version check_8c9aadab148a_48.authority = .yes ∧
    route check_8c9aadab148a_48 e = .yes ∧ e.performed check_8c9aadab148a_48.act = .yes ∧
    e.conformity check_8c9aadab148a_48.authority check_8c9aadab148a_48.act = .yes :=
  success_iff check_8c9aadab148a_48 e
example : tests check_8c9aadab148a_48 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第三十八条（节选）　国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，参照本章有关规定执行。
按参照援引核对办理
-/
def check_7984eee300de_38 : Rule :=
  ⟨"国民经济和社会发展五年规划纲要和中长期规划纲要的审查、批准和调整，", "参照", "本章有关规定", "执行", .analogous⟩
theorem rule_7984eee300de_38 (e : Evidence) :
    review check_7984eee300de_38 e = success check_7984eee300de_38.mode ↔
    e.scope check_7984eee300de_38.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7984eee300de_38.authority = .yes ∧ e.version check_7984eee300de_38.authority = .yes ∧
    route check_7984eee300de_38 e = .yes ∧ e.performed check_7984eee300de_38.act = .yes ∧
    e.conformity check_7984eee300de_38.authority check_7984eee300de_38.act = .yes :=
  success_iff check_7984eee300de_38 e
example : tests check_7984eee300de_38 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《忻州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9
原文节选
第四十四条（节选）　前款规定的法规案在审议时有重大问题需要进一步研究的，按照本条例第四十二条的规定办理。
按明文援引核对办理
-/
def check_d7404f1a78c8_44 : Rule :=
  ⟨"前款规定的法规案在审议时有重大问题需要进一步研究的，", "按照", "本条例第四十二条的规定", "办理", .direct⟩
theorem rule_d7404f1a78c8_44 (e : Evidence) :
    review check_d7404f1a78c8_44 e = success check_d7404f1a78c8_44.mode ↔
    e.scope check_d7404f1a78c8_44.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_d7404f1a78c8_44.authority = .yes ∧ e.version check_d7404f1a78c8_44.authority = .yes ∧
    route check_d7404f1a78c8_44 e = .yes ∧ e.performed check_d7404f1a78c8_44.act = .yes ∧
    e.conformity check_d7404f1a78c8_44.authority check_d7404f1a78c8_44.act = .yes :=
  success_iff check_d7404f1a78c8_44 e
example : tests check_d7404f1a78c8_44 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement

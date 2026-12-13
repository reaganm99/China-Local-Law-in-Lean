import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0096fd437b00
原文节选
第十六条（节选）　对预定征集的应征公民进行政治考核应当严格按照国家有关规定，出具考核意见，形成考核结论，有关部门和政治考核工作相关人员对考核意见和考核结论负责。
按明文援引核对办理
-/
def check_e77a4d17dba5_16 : Rule :=
  ⟨"对预定征集的应征公民进行政治考核应当严格", "按照", "国家有关规定", "出具考核意见，形成考核结论，有关部门和政治考核工作相关人员对考核意见和考核结论负责", .direct⟩
theorem rule_e77a4d17dba5_16 (e : Evidence) :
    review check_e77a4d17dba5_16 e = success check_e77a4d17dba5_16.mode ↔
    e.scope check_e77a4d17dba5_16.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e77a4d17dba5_16.authority = .yes ∧ e.version check_e77a4d17dba5_16.authority = .yes ∧
    route check_e77a4d17dba5_16 e = .yes ∧ e.performed check_e77a4d17dba5_16.act = .yes ∧
    e.conformity check_e77a4d17dba5_16.authority check_e77a4d17dba5_16.act = .yes :=
  success_iff check_e77a4d17dba5_16 e
example : tests check_e77a4d17dba5_16 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement

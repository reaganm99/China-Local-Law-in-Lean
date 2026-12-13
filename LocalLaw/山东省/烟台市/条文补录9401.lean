import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《烟台市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6f6e0fdd0d81
原文节选
第二十六条（节选）　本条例所称建设项目，限于应当按照本条例规定落实海绵城市建设相关标准和技术规范的新建、改建、扩建项目。
按明文援引核对办理
-/
def check_dc5d019adc77_26 : Rule :=
  ⟨"本条例所称建设项目，限于应当", "按照", "本条例规定", "落实海绵城市建设相关标准和技术规范的新建、改建、扩建项目", .direct⟩
theorem rule_dc5d019adc77_26 (e : Evidence) :
    review check_dc5d019adc77_26 e = success check_dc5d019adc77_26.mode ↔
    e.scope check_dc5d019adc77_26.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_dc5d019adc77_26.authority = .yes ∧ e.version check_dc5d019adc77_26.authority = .yes ∧
    route check_dc5d019adc77_26 e = .yes ∧ e.performed check_dc5d019adc77_26.act = .yes ∧
    e.conformity check_dc5d019adc77_26.authority check_dc5d019adc77_26.act = .yes :=
  success_iff check_dc5d019adc77_26 e
example : tests check_dc5d019adc77_26 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement

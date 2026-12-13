import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《蚌埠市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681bc14eb80258
原文节选
第十四条（节选）　代表性传承人的认定，应当参照本条例关于非物质文化遗产代表性项目评审程序的相关规定执行。
按参照援引核对办理
-/
def check_c1217b4f2188_14 : Rule :=
  ⟨"代表性传承人的认定，应当", "参照", "本条例关于非物质文化遗产代表性项目评审程序的相关规定", "执行", .analogous⟩
theorem rule_c1217b4f2188_14 (e : Evidence) :
    review check_c1217b4f2188_14 e = success check_c1217b4f2188_14.mode ↔
    e.scope check_c1217b4f2188_14.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_c1217b4f2188_14.authority = .yes ∧ e.version check_c1217b4f2188_14.authority = .yes ∧
    route check_c1217b4f2188_14 e = .yes ∧ e.performed check_c1217b4f2188_14.act = .yes ∧
    e.conformity check_c1217b4f2188_14.authority check_c1217b4f2188_14.act = .yes :=
  success_iff check_c1217b4f2188_14 e
example : tests check_c1217b4f2188_14 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement

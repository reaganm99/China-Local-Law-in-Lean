import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《南昌高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d
原文节选
第十七条（节选）　以高新技术成果作价出资占企业注册资本的比例，可以由出资各方协商约定，但以国家资产出资的，应当按照国家有关国有资产管理的规定办理。
按明文援引核对办理
-/
def check_047e107cf487_17 : Rule :=
  ⟨"以高新技术成果作价出资占企业注册资本的比例，可以由出资各方协商约定，但以国家资产出资的，应当", "按照", "国家有关国有资产管理的规定", "办理", .direct⟩
theorem rule_047e107cf487_17 (e : Evidence) :
    review check_047e107cf487_17 e = success check_047e107cf487_17.mode ↔
    e.scope check_047e107cf487_17.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_047e107cf487_17.authority = .yes ∧ e.version check_047e107cf487_17.authority = .yes ∧
    route check_047e107cf487_17 e = .yes ∧ e.performed check_047e107cf487_17.act = .yes ∧
    e.conformity check_047e107cf487_17.authority check_047e107cf487_17.act = .yes :=
  success_iff check_047e107cf487_17 e
example : tests check_047e107cf487_17 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement

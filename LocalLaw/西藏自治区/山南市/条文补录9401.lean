import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《山南市城乡绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9cff9d00f88
原文节选
第十九条（节选）　采伐林木的单位或者个人应当在采伐的当年或者次年，按照有关规定完成迹地更新任务。
按明文援引核对办理
-/
def check_97f37fe3d4c7_19 : Rule :=
  ⟨"采伐林木的单位或者个人应当在采伐的当年或者次年，", "按照", "有关规定", "完成迹地更新任务", .direct⟩
theorem rule_97f37fe3d4c7_19 (e : Evidence) :
    review check_97f37fe3d4c7_19 e = success check_97f37fe3d4c7_19.mode ↔
    e.scope check_97f37fe3d4c7_19.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_97f37fe3d4c7_19.authority = .yes ∧ e.version check_97f37fe3d4c7_19.authority = .yes ∧
    route check_97f37fe3d4c7_19 e = .yes ∧ e.performed check_97f37fe3d4c7_19.act = .yes ∧
    e.conformity check_97f37fe3d4c7_19.authority check_97f37fe3d4c7_19.act = .yes :=
  success_iff check_97f37fe3d4c7_19 e
example : tests check_97f37fe3d4c7_19 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《山南市砂石料开采管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fc21fed36cd
原文节选
第二十一条（节选）　砂石料采矿权人行使权利时，法律、法规规定应当经过批准或者履行其他手续的，依照有关法律、法规的规定办理。
按明文援引核对办理
-/
def check_ad216f7c397d_21 : Rule :=
  ⟨"砂石料采矿权人行使权利时，法律、法规规定应当经过批准或者履行其他手续的，", "依照", "有关法律、法规的规定", "办理", .direct⟩
theorem rule_ad216f7c397d_21 (e : Evidence) :
    review check_ad216f7c397d_21 e = success check_ad216f7c397d_21.mode ↔
    e.scope check_ad216f7c397d_21.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_ad216f7c397d_21.authority = .yes ∧ e.version check_ad216f7c397d_21.authority = .yes ∧
    route check_ad216f7c397d_21 e = .yes ∧ e.performed check_ad216f7c397d_21.act = .yes ∧
    e.conformity check_ad216f7c397d_21.authority check_ad216f7c397d_21.act = .yes :=
  success_iff check_ad216f7c397d_21 e
example : tests check_ad216f7c397d_21 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement

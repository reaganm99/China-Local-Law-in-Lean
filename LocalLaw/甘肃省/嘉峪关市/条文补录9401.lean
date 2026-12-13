import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《嘉峪关市物业服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190918f222706d6
原文节选
第五十五条（节选）　利用物业共有部位、共用设施设备进行经营性活动的，应当在征得相关业主、业主大会、物业服务人的同意后，按照规定办理有关手续。
按明文援引核对办理
-/
def check_7aabbf2f887c_55 : Rule :=
  ⟨"利用物业共有部位、共用设施设备进行经营性活动的，应当在征得相关业主、业主大会、物业服务人的同意后，", "按照", "规定", "办理有关手续", .direct⟩
theorem rule_7aabbf2f887c_55 (e : Evidence) :
    review check_7aabbf2f887c_55 e = success check_7aabbf2f887c_55.mode ↔
    e.scope check_7aabbf2f887c_55.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_7aabbf2f887c_55.authority = .yes ∧ e.version check_7aabbf2f887c_55.authority = .yes ∧
    route check_7aabbf2f887c_55 e = .yes ∧ e.performed check_7aabbf2f887c_55.act = .yes ∧
    e.conformity check_7aabbf2f887c_55.authority check_7aabbf2f887c_55.act = .yes :=
  success_iff check_7aabbf2f887c_55 e
example : tests check_7aabbf2f887c_55 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement

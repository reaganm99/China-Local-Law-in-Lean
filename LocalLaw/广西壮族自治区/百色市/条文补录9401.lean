import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《百色市右江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b69091de434df
原文节选
第二十条（节选）　原有的畜禽养殖场、养殖小区、养殖专业户应当严格依照国家、自治区有关规定做好养殖污染防治和畜禽养殖废弃物资源化利用和无害化处理。
按明文援引核对办理
-/
def check_61ffad8d2e7d_20 : Rule :=
  ⟨"原有的畜禽养殖场、养殖小区、养殖专业户应当严格", "依照", "国家、自治区有关规定", "做好养殖污染防治和畜禽养殖废弃物资源化利用和无害化处理", .direct⟩
theorem rule_61ffad8d2e7d_20 (e : Evidence) :
    review check_61ffad8d2e7d_20 e = success check_61ffad8d2e7d_20.mode ↔
    e.scope check_61ffad8d2e7d_20.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_61ffad8d2e7d_20.authority = .yes ∧ e.version check_61ffad8d2e7d_20.authority = .yes ∧
    route check_61ffad8d2e7d_20 e = .yes ∧ e.performed check_61ffad8d2e7d_20.act = .yes ∧
    e.conformity check_61ffad8d2e7d_20.authority check_61ffad8d2e7d_20.act = .yes :=
  success_iff check_61ffad8d2e7d_20 e
example : tests check_61ffad8d2e7d_20 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《百色市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814814db923c57
原文节选
第七条（节选）　从事可能产生扬尘污染活动的单位和个人以及裸露土地的管理人或者使用人，应当树立污染源头管控意识，按照扬尘污染防治有关法律法规以及本条例规定，采取措施防止产生扬尘污染。
按明文援引核对办理
-/
def check_dda2eaa1bdba_7 : Rule :=
  ⟨"从事可能产生扬尘污染活动的单位和个人以及裸露土地的管理人或者使用人，应当树立污染源头管控意识，", "按照", "扬尘污染防治有关法律法规以及本条例规定", "采取措施防止产生扬尘污染", .direct⟩
theorem rule_dda2eaa1bdba_7 (e : Evidence) :
    review check_dda2eaa1bdba_7 e = success check_dda2eaa1bdba_7.mode ↔
    e.scope check_dda2eaa1bdba_7.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_dda2eaa1bdba_7.authority = .yes ∧ e.version check_dda2eaa1bdba_7.authority = .yes ∧
    route check_dda2eaa1bdba_7 e = .yes ∧ e.performed check_dda2eaa1bdba_7.act = .yes ∧
    e.conformity check_dda2eaa1bdba_7.authority check_dda2eaa1bdba_7.act = .yes :=
  success_iff check_dda2eaa1bdba_7 e
example : tests check_dda2eaa1bdba_7 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement

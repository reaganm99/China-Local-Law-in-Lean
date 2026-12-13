import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《河池市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c016e7d902db
原文节选
第四十四条（节选）　沙石、粉煤灰、种植土和其他散装物料运输车辆的管理参照本条例第十八条的第二、三、四项和第三十九条的第一、四项有关规定执行。
按参照援引核对办理
-/
def check_409349986b61_44 : Rule :=
  ⟨"沙石、粉煤灰、种植土和其他散装物料运输车辆的管理", "参照", "本条例第十八条的第二、三、四项和第三十九条的第一、四项有关规定", "执行", .analogous⟩
theorem rule_409349986b61_44 (e : Evidence) :
    review check_409349986b61_44 e = success check_409349986b61_44.mode ↔
    e.scope check_409349986b61_44.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_409349986b61_44.authority = .yes ∧ e.version check_409349986b61_44.authority = .yes ∧
    route check_409349986b61_44 e = .yes ∧ e.performed check_409349986b61_44.act = .yes ∧
    e.conformity check_409349986b61_44.authority check_409349986b61_44.act = .yes :=
  success_iff check_409349986b61_44 e
example : tests check_409349986b61_44 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《河池市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe3772c55c08
原文节选
第十六条（节选）　民族自治县成立纪念日、传统节日放假期间可以参照前款规定在本自治县行政区域内执行。
按参照援引核对办理
-/
def check_73ed7a73f7ae_16 : Rule :=
  ⟨"民族自治县成立纪念日、传统节日放假期间可以", "参照", "前款规定", "在本自治县行政区域内执行", .analogous⟩
theorem rule_73ed7a73f7ae_16 (e : Evidence) :
    review check_73ed7a73f7ae_16 e = success check_73ed7a73f7ae_16.mode ↔
    e.scope check_73ed7a73f7ae_16.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_73ed7a73f7ae_16.authority = .yes ∧ e.version check_73ed7a73f7ae_16.authority = .yes ∧
    route check_73ed7a73f7ae_16 e = .yes ∧ e.performed check_73ed7a73f7ae_16.act = .yes ∧
    e.conformity check_73ed7a73f7ae_16.authority check_73ed7a73f7ae_16.act = .yes :=
  success_iff check_73ed7a73f7ae_16 e
example : tests check_73ed7a73f7ae_16 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement

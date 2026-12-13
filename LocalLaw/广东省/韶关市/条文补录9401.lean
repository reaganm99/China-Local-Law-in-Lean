import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《韶关市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017692d816bc2265
原文节选
第三十九条（节选）　有农村宅基地管理职责的街道办事处参照本条例关于镇、民族乡人民政府职责的规定执行。
按参照援引核对办理
-/
def check_3b9c2e28eaf3_39 : Rule :=
  ⟨"有农村宅基地管理职责的街道办事处", "参照", "本条例关于镇、民族乡人民政府职责的规定", "执行", .analogous⟩
theorem rule_3b9c2e28eaf3_39 (e : Evidence) :
    review check_3b9c2e28eaf3_39 e = success check_3b9c2e28eaf3_39.mode ↔
    e.scope check_3b9c2e28eaf3_39.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_3b9c2e28eaf3_39.authority = .yes ∧ e.version check_3b9c2e28eaf3_39.authority = .yes ∧
    route check_3b9c2e28eaf3_39 e = .yes ∧ e.performed check_3b9c2e28eaf3_39.act = .yes ∧
    e.conformity check_3b9c2e28eaf3_39.authority check_3b9c2e28eaf3_39.act = .yes :=
  success_iff check_3b9c2e28eaf3_39 e
example : tests check_3b9c2e28eaf3_39 =
    [.analogyMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .wrongAdaptation, .pending, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement

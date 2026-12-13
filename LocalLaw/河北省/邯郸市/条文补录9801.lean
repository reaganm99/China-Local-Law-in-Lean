import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《邯郸市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca42d3f97403
原文节选
第二十四条（节选）　利用国家机关、企业事业单位、老旧小区的空闲地或者建筑物、构筑物新建改建养老、托育、停车、电动车充电设施等配套服务设施的，由项目实施主体与物业权利人协商签订改造管理使用协议，明确各方权利义务。
办理事项与权限核对
-/
def check_6e7ba13f4f1d_24 : Rule :=
  ⟨"利用国家机关、企业事业单位、老旧小区的空闲地或者建筑物、构筑物新建改建养老、托育、停车、电动车充电设施等配套服务设施的，", "项目实施主体与物业权利人", none, "协商签订改造管理使用协议，明确各方权利义务", false⟩
theorem rule_6e7ba13f4f1d_24 (e : Evidence) :
    review check_6e7ba13f4f1d_24 e = seen check_6e7ba13f4f1d_24 ↔
    e.scope check_6e7ba13f4f1d_24.context = .yes ∧ e.linked = .yes ∧
    e.actor check_6e7ba13f4f1d_24.principal = .yes ∧ e.competent check_6e7ba13f4f1d_24.principal check_6e7ba13f4f1d_24.act = .yes ∧
    partnerStatus check_6e7ba13f4f1d_24 e = .yes ∧ e.recorded check_6e7ba13f4f1d_24.act = .yes :=
  seen_iff check_6e7ba13f4f1d_24 e
example : tests check_6e7ba13f4f1d_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《邯郸市基本农田保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287cba7f3839
原文节选
第十六条（节选）　所开垦的耕地，由土地管理部门会同农业行政主管部门组织验收。
会同办理事项与权限核对
-/
def check_057d1334abd3_16 : Rule :=
  ⟨"所开垦的耕地，", "土地管理部门", some "农业行政主管部门", "组织验收", false⟩
theorem rule_057d1334abd3_16 (e : Evidence) :
    review check_057d1334abd3_16 e = seen check_057d1334abd3_16 ↔
    e.scope check_057d1334abd3_16.context = .yes ∧ e.linked = .yes ∧
    e.actor check_057d1334abd3_16.principal = .yes ∧ e.competent check_057d1334abd3_16.principal check_057d1334abd3_16.act = .yes ∧
    partnerStatus check_057d1334abd3_16 e = .yes ∧ e.recorded check_057d1334abd3_16.act = .yes :=
  seen_iff check_057d1334abd3_16 e
example : tests check_057d1334abd3_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .partnerMissing, .pending, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.ReferencedActs

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文节选
第十五条（节选）　业主大会定期会议应当按照业主大会议事规则的规定由业主委员会组织召开，每年至少召开一次。
按明文援引核对办理
-/
def check_5a700e25ed78_15 : Rule :=
  ⟨"业主大会定期会议应当", "按照", "业主大会议事规则的规定", "由业主委员会组织召开，每年至少召开一次", .direct⟩
theorem rule_5a700e25ed78_15 (e : Evidence) :
    review check_5a700e25ed78_15 e = success check_5a700e25ed78_15.mode ↔
    e.scope check_5a700e25ed78_15.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_5a700e25ed78_15.authority = .yes ∧ e.version check_5a700e25ed78_15.authority = .yes ∧
    route check_5a700e25ed78_15 e = .yes ∧ e.performed check_5a700e25ed78_15.act = .yes ∧
    e.conformity check_5a700e25ed78_15.authority check_5a700e25ed78_15.act = .yes :=
  success_iff check_5a700e25ed78_15 e
example : tests check_5a700e25ed78_15 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文节选
第四十三条（节选）　利用物业共用部位、共用设施设备进行经营的，应当在征得相关业主、业主大会、物业服务企业的同意后，按照规定办理有关手续。
按明文援引核对办理
-/
def check_5a700e25ed78_43 : Rule :=
  ⟨"利用物业共用部位、共用设施设备进行经营的，应当在征得相关业主、业主大会、物业服务企业的同意后，", "按照", "规定", "办理有关手续", .direct⟩
theorem rule_5a700e25ed78_43 (e : Evidence) :
    review check_5a700e25ed78_43 e = success check_5a700e25ed78_43.mode ↔
    e.scope check_5a700e25ed78_43.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_5a700e25ed78_43.authority = .yes ∧ e.version check_5a700e25ed78_43.authority = .yes ∧
    route check_5a700e25ed78_43 e = .yes ∧ e.performed check_5a700e25ed78_43.act = .yes ∧
    e.conformity check_5a700e25ed78_43.authority check_5a700e25ed78_43.act = .yes :=
  success_iff check_5a700e25ed78_43 e
example : tests check_5a700e25ed78_43 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement

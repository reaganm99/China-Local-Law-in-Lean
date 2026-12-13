import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《宣城市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176cc5b163244ef
原文节选
第二十九条（节选）　鼓励在传统村落内开展下列经营活动：（一）发展传统农产品、美食、手工艺、特色种植、休闲观光、创意农业等；（二）利用传统建筑开设博物馆、纪念馆、非物质文化遗产传习和展示场所以及传统作坊、传统商铺、中医中药馆、名家工作室、农家乐、民宿等；（三）利用各类资源开展教育培训、文旅研学、农事体验、健康养生等；（四）其他符合传统村落实际的经营活动。
连续编号分项核对·列举事项的分项归属
-/
def check_e9ff96859dd0_29 : Rule :=
  ⟨"鼓励在传统村落内开展下列经营活动：", .candidate, ["发展传统农产品、美食、手工艺、特色种植、休闲观光、创意农业等", "利用传统建筑开设博物馆、纪念馆、非物质文化遗产传习和展示场所以及传统作坊、传统商铺、中医中药馆、名家工作室、农家乐、民宿等", "利用各类资源开展教育培训、文旅研学、农事体验、健康养生等", "其他符合传统村落实际的经营活动"]⟩
theorem rule_e9ff96859dd0_29 (e : Evidence) :
    confirmed check_e9ff96859dd0_29 e = true ↔ e.sameCase = true ∧ e.common check_e9ff96859dd0_29.head = .yes ∧
      (∃ s ∈ check_e9ff96859dd0_29.items, matched check_e9ff96859dd0_29 e s = true) ∧
      (requiresAll check_e9ff96859dd0_29.mode = true → ∀ s ∈ check_e9ff96859dd0_29.items, accounted check_e9ff96859dd0_29 e s = true) :=
  confirmed_iff check_e9ff96859dd0_29 e
set_option maxRecDepth 4096 in
example : tests check_e9ff96859dd0_29 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宣城市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151
原文节选
第二十七条（节选）　物业管理联席会议主要协调解决下列事项：（一）业主委员会未依法履行职责；（二）业主委员会未依法换届；（三）物业服务企业未依法退出和办理交接手续；（四）物业服务过程中发生的重大矛盾纠纷；（五）其他需要协调解决的相关事项。
连续编号分项核对·列举事项的分项归属
-/
def check_dab41733de86_27 : Rule :=
  ⟨"物业管理联席会议主要协调解决下列事项：", .candidate, ["业主委员会未依法履行职责", "业主委员会未依法换届", "物业服务企业未依法退出和办理交接手续", "物业服务过程中发生的重大矛盾纠纷", "其他需要协调解决的相关事项"]⟩
theorem rule_dab41733de86_27 (e : Evidence) :
    confirmed check_dab41733de86_27 e = true ↔ e.sameCase = true ∧ e.common check_dab41733de86_27.head = .yes ∧
      (∃ s ∈ check_dab41733de86_27.items, matched check_dab41733de86_27 e s = true) ∧
      (requiresAll check_dab41733de86_27.mode = true → ∀ s ∈ check_dab41733de86_27.items, accounted check_dab41733de86_27 e s = true) :=
  confirmed_iff check_dab41733de86_27 e
set_option maxRecDepth 4096 in
example : tests check_dab41733de86_27 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement

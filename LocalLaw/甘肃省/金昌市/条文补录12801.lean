import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《金昌市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d36ddf54623
原文节选
第十五条（节选）　生活垃圾分类投放管理责任人应当履行下列职责：（一）建立生活垃圾分类投放日常管理制度，公示分类标准、投放指南、投放地点等。（二）开展生活垃圾分类宣传和分类投放指导、监督。（三）按照要求合理配置、清洁维护生活垃圾收集容器。（四）对不符合分类投放要求及翻拣生活垃圾污染环境等行为予以劝阻、制止；对不听劝阻的，向所在地城市市容和环境卫生主管部门报告。（五）法律、法规规定的其他职责。
职责清单中适用项目的记录
-/
def check_640436e9e365_15 : Rule :=
  ⟨"生活垃圾分类投放管理责任人应当履行下列职责：", .role, ["建立生活垃圾分类投放日常管理制度，公示分类标准、投放指南、投放地点等", "开展生活垃圾分类宣传和分类投放指导、监督", "按照要求合理配置、清洁维护生活垃圾收集容器", "对不符合分类投放要求及翻拣生活垃圾污染环境等行为予以劝阻、制止；对不听劝阻的，向所在地城市市容和环境卫生主管部门报告", "法律、法规规定的其他职责"]⟩
theorem rule_640436e9e365_15 (e : Evidence) :
    confirmed check_640436e9e365_15 e = true ↔ e.sameCase = true ∧ e.common check_640436e9e365_15.head = .yes ∧
      (∃ s ∈ check_640436e9e365_15.items, matched check_640436e9e365_15 e s = true) ∧
      (requiresAll check_640436e9e365_15.mode = true → ∀ s ∈ check_640436e9e365_15.items, accounted check_640436e9e365_15 e s = true) :=
  confirmed_iff check_640436e9e365_15 e
set_option maxRecDepth 4096 in
example : tests check_640436e9e365_15 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《金昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d34ce3566b8
原文节选
第十五条（节选）　在文明旅游方面，自觉践行下列行为：（一）遵守旅游管理规范，尊重当地风俗习惯、文化传统和宗教信仰；（二）服从景区景点的引导和管理，不从事危及他人以及自身人身财产安全的活动；（三）爱护旅游资源、公共设施、生态环境；（四）爱护英雄烈士纪念场所和爱国主义教育基地的设施，自觉维护庄重、肃穆的氛围；（五）其他文明旅游行为。
列举事项的分项归属
-/
def check_50a9c0b106b1_15 : Rule :=
  ⟨"在文明旅游方面，自觉践行下列行为：", .candidate, ["遵守旅游管理规范，尊重当地风俗习惯、文化传统和宗教信仰", "服从景区景点的引导和管理，不从事危及他人以及自身人身财产安全的活动", "爱护旅游资源、公共设施、生态环境", "爱护英雄烈士纪念场所和爱国主义教育基地的设施，自觉维护庄重、肃穆的氛围", "其他文明旅游行为"]⟩
theorem rule_50a9c0b106b1_15 (e : Evidence) :
    confirmed check_50a9c0b106b1_15 e = true ↔ e.sameCase = true ∧ e.common check_50a9c0b106b1_15.head = .yes ∧
      (∃ s ∈ check_50a9c0b106b1_15.items, matched check_50a9c0b106b1_15 e s = true) ∧
      (requiresAll check_50a9c0b106b1_15.mode = true → ∀ s ∈ check_50a9c0b106b1_15.items, accounted check_50a9c0b106b1_15 e s = true) :=
  confirmed_iff check_50a9c0b106b1_15 e
set_option maxRecDepth 4096 in
example : tests check_50a9c0b106b1_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement

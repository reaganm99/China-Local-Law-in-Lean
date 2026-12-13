import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《苏州园林保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98f7d0a6e
原文节选
第八条（节选）　园林主管部门职责：（一）考察、论证苏州园林及遗址，报苏州市人民政府批准公布；（二）拟定苏州园林及遗址的修复计划和保护管理措施；（三）参与划定苏州园林的保护范围、建设控制地带以及苏州园林遗址的保护区域；（四）对苏州园林保护范围、建设控制地带内的建设项目及其设计方案参加审查；（五）开展保护苏州园林的科学研究，培养管理人才；（六）依法对违反本条例的行为进行查处。
职责清单中适用项目的记录
-/
def check_86ca08137400_8 : Rule :=
  ⟨"园林主管部门职责：", .role, ["考察、论证苏州园林及遗址，报苏州市人民政府批准公布", "拟定苏州园林及遗址的修复计划和保护管理措施", "参与划定苏州园林的保护范围、建设控制地带以及苏州园林遗址的保护区域", "对苏州园林保护范围、建设控制地带内的建设项目及其设计方案参加审查", "开展保护苏州园林的科学研究，培养管理人才", "依法对违反本条例的行为进行查处"]⟩
theorem rule_86ca08137400_8 (e : Evidence) :
    confirmed check_86ca08137400_8 e = true ↔ e.sameCase = true ∧ e.common check_86ca08137400_8.head = .yes ∧
      (∃ s ∈ check_86ca08137400_8.items, matched check_86ca08137400_8 e s = true) ∧
      (requiresAll check_86ca08137400_8.mode = true → ∀ s ∈ check_86ca08137400_8.items, accounted check_86ca08137400_8 e s = true) :=
  confirmed_iff check_86ca08137400_8 e
set_option maxRecDepth 4096 in
example : tests check_86ca08137400_8 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《苏州园林保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98f7d0a6e
原文节选
第九条（节选）　城市规划行政主管部门职责：（一）负责划定苏州园林的保护范围、建设控制地带以及苏州园林遗址的保护区域，报同级人民政府审批；（二）会同园林主管部门审批苏州园林保护范围、建设控制地带内的建设项目及其设计方案；（三）依法查处苏州园林保护范围、建设控制地带内的违法建设。
职责清单中适用项目的记录
-/
def check_86ca08137400_9 : Rule :=
  ⟨"城市规划行政主管部门职责：", .role, ["负责划定苏州园林的保护范围、建设控制地带以及苏州园林遗址的保护区域，报同级人民政府审批", "会同园林主管部门审批苏州园林保护范围、建设控制地带内的建设项目及其设计方案", "依法查处苏州园林保护范围、建设控制地带内的违法建设"]⟩
theorem rule_86ca08137400_9 (e : Evidence) :
    confirmed check_86ca08137400_9 e = true ↔ e.sameCase = true ∧ e.common check_86ca08137400_9.head = .yes ∧
      (∃ s ∈ check_86ca08137400_9.items, matched check_86ca08137400_9 e s = true) ∧
      (requiresAll check_86ca08137400_9.mode = true → ∀ s ∈ check_86ca08137400_9.items, accounted check_86ca08137400_9 e s = true) :=
  confirmed_iff check_86ca08137400_9 e
set_option maxRecDepth 4096 in
example : tests check_86ca08137400_9 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《苏州市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a251b1fac225b
原文节选
第十三条（节选）　教育督导机构在实施教育督导时，具有下列职权：（一）要求被督导单位按照督导事项自查自评；（二）要求被督导单位按照督导事项报告情况，提供有关文件、资料；（三）就督导事项涉及的问题，要求被督导单位解释、说明，或者向有关单位和个人进行调查；（四）发现被督导单位有危及师生安全、侵犯师生合法权益、扰乱正常教育教学秩序等紧急情况，应当立即予以制止，并通知有关部门依法处理；（五）对被督导单位及有关人员违反教育法律、法规的行为，向有关部门提出处理建议；（六）根据督导结果，对被督导单位及其有关负责人的考核、奖惩提出建议；（七）就教育督导事项向本级人民政府及其有关部门或者下一级人民政府反映情况、提出建议。
列举事项的分项归属
-/
def check_841d0bc83b42_13 : Rule :=
  ⟨"教育督导机构在实施教育督导时，具有下列职权：", .candidate, ["要求被督导单位按照督导事项自查自评", "要求被督导单位按照督导事项报告情况，提供有关文件、资料", "就督导事项涉及的问题，要求被督导单位解释、说明，或者向有关单位和个人进行调查", "发现被督导单位有危及师生安全、侵犯师生合法权益、扰乱正常教育教学秩序等紧急情况，应当立即予以制止，并通知有关部门依法处理", "对被督导单位及有关人员违反教育法律、法规的行为，向有关部门提出处理建议", "根据督导结果，对被督导单位及其有关负责人的考核、奖惩提出建议", "就教育督导事项向本级人民政府及其有关部门或者下一级人民政府反映情况、提出建议"]⟩
theorem rule_841d0bc83b42_13 (e : Evidence) :
    confirmed check_841d0bc83b42_13 e = true ↔ e.sameCase = true ∧ e.common check_841d0bc83b42_13.head = .yes ∧
      (∃ s ∈ check_841d0bc83b42_13.items, matched check_841d0bc83b42_13 e s = true) ∧
      (requiresAll check_841d0bc83b42_13.mode = true → ∀ s ∈ check_841d0bc83b42_13.items, accounted check_841d0bc83b42_13 e s = true) :=
  confirmed_iff check_841d0bc83b42_13 e
set_option maxRecDepth 4096 in
example : tests check_841d0bc83b42_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《苏州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f000934b01590
原文节选
第二十四条（节选）　在公共环境卫生方面，重点治理下列不文明行为：（一）随意倾倒生活垃圾，不按照规定进行垃圾分类；（二）随地吐痰、便溺，乱扔烟头、果皮、饮料瓶等废弃物；（三）虐待、遗弃宠物，携带宠物外出时不按照规定使用牵引带等安全措施，不即时清理粪便；（四）在禁止吸烟场所或者排队等候队伍中吸烟；（五）在禁止区域摆摊设点、露天烧烤；（六）在树木、地面、建筑物、构筑物或者其他设施上乱刻乱写乱画、乱贴小广告。
列举事项的分项归属
-/
def check_92cac1c3cecb_24 : Rule :=
  ⟨"在公共环境卫生方面，重点治理下列不文明行为：", .candidate, ["随意倾倒生活垃圾，不按照规定进行垃圾分类", "随地吐痰、便溺，乱扔烟头、果皮、饮料瓶等废弃物", "虐待、遗弃宠物，携带宠物外出时不按照规定使用牵引带等安全措施，不即时清理粪便", "在禁止吸烟场所或者排队等候队伍中吸烟", "在禁止区域摆摊设点、露天烧烤", "在树木、地面、建筑物、构筑物或者其他设施上乱刻乱写乱画、乱贴小广告"]⟩
theorem rule_92cac1c3cecb_24 (e : Evidence) :
    confirmed check_92cac1c3cecb_24 e = true ↔ e.sameCase = true ∧ e.common check_92cac1c3cecb_24.head = .yes ∧
      (∃ s ∈ check_92cac1c3cecb_24.items, matched check_92cac1c3cecb_24 e s = true) ∧
      (requiresAll check_92cac1c3cecb_24.mode = true → ∀ s ∈ check_92cac1c3cecb_24.items, accounted check_92cac1c3cecb_24 e s = true) :=
  confirmed_iff check_92cac1c3cecb_24 e
set_option maxRecDepth 4096 in
example : tests check_92cac1c3cecb_24 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement

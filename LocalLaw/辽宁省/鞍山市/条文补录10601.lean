import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文节选
第十九条（节选）　已经提请常务委员会会议审议的，在列入常委会会议议程前，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧需要延期审议或者搁置审议的，由有关专门委员会向主任会议提出意见，说明原因，报请主任会议决定。
明示前提的承办核对
-/
def check_f9df89fcc933_19 : Rule :=
  ⟨"已经提请常务委员会会议审议的，在列入常委会会议议程前，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧需要延期审议或者搁置审议的", .ifCase, "有关专门委员会向主任会议提出意见，说明原因，报请主任会议决定"⟩
theorem rule_f9df89fcc933_19 (e : Evidence) :
    review check_f9df89fcc933_19 e = .recorded ↔ e.scope check_f9df89fcc933_19.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_f9df89fcc933_19 e = .yes ∧ e.office check_f9df89fcc933_19.handling = .yes ∧
      e.action check_f9df89fcc933_19.handling = .yes :=
  recorded_iff check_f9df89fcc933_19 e
example : tests check_f9df89fcc933_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文节选
第四十三条（节选）　常务委员会会议第一次审议地方性法规案，在第一次全体会议上听取提案人的说明，由分组会议对说明和法规草案进行审议。
明列事项的承办核对
-/
def check_f9df89fcc933_43 : Rule :=
  ⟨"常务委员会会议第一次审议地方性法规案，在第一次全体会议上听取提案人的说明", .matter, "分组会议对说明和法规草案进行审议"⟩
theorem rule_f9df89fcc933_43 (e : Evidence) :
    review check_f9df89fcc933_43 e = .recorded ↔ e.scope check_f9df89fcc933_43.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_f9df89fcc933_43 e = .yes ∧ e.office check_f9df89fcc933_43.handling = .yes ∧
      e.action check_f9df89fcc933_43.handling = .yes :=
  recorded_iff check_f9df89fcc933_43 e
example : tests check_f9df89fcc933_43 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《鞍山市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa61f03b2a
原文节选
第七条（节选）　私有房屋所有人下落不明且无合法代理人或权属不清的房屋，由房产行政主管部门指定的房产管理单位代管。
明列事项的承办核对
-/
def check_0b7d940cc60a_7 : Rule :=
  ⟨"私有房屋所有人下落不明且无合法代理人或权属不清的房屋", .matter, "房产行政主管部门指定的房产管理单位代管"⟩
theorem rule_0b7d940cc60a_7 (e : Evidence) :
    review check_0b7d940cc60a_7 e = .recorded ↔ e.scope check_0b7d940cc60a_7.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_0b7d940cc60a_7 e = .yes ∧ e.office check_0b7d940cc60a_7.handling = .yes ∧
      e.action check_0b7d940cc60a_7.handling = .yes :=
  recorded_iff check_0b7d940cc60a_7 e
example : tests check_0b7d940cc60a_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《鞍山市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c55214eb0488
原文节选
第十三条（节选）　符合市级以上（不含市级）工业遗产认定标准的，由所在地工业和信息化主管部门依申请推荐申报。
明示前提的承办核对
-/
def check_217b2e9e0490_13 : Rule :=
  ⟨"符合市级以上（不含市级）工业遗产认定标准的", .ifCase, "所在地工业和信息化主管部门依申请推荐申报"⟩
theorem rule_217b2e9e0490_13 (e : Evidence) :
    review check_217b2e9e0490_13 e = .recorded ↔ e.scope check_217b2e9e0490_13.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_217b2e9e0490_13 e = .yes ∧ e.office check_217b2e9e0490_13.handling = .yes ∧
      e.action check_217b2e9e0490_13.handling = .yes :=
  recorded_iff check_217b2e9e0490_13 e
example : tests check_217b2e9e0490_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《鞍山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172980eed381208
原文节选
第三十四条（节选）　对在志愿服务事业发展中做出突出贡献的志愿者、志愿服务组织，由市、县（市）区人民政府或者有关部门按照法律、法规和国家有关规定予以表彰、奖励。
明列事项的承办核对
-/
def check_984b0df7da74_34 : Rule :=
  ⟨"对在志愿服务事业发展中做出突出贡献的志愿者、志愿服务组织", .matter, "市、县（市）区人民政府或者有关部门按照法律、法规和国家有关规定予以表彰、奖励"⟩
theorem rule_984b0df7da74_34 (e : Evidence) :
    review check_984b0df7da74_34 e = .recorded ↔ e.scope check_984b0df7da74_34.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_984b0df7da74_34 e = .yes ∧ e.office check_984b0df7da74_34.handling = .yes ∧
      e.action check_984b0df7da74_34.handling = .yes :=
  recorded_iff check_984b0df7da74_34 e
example : tests check_984b0df7da74_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement

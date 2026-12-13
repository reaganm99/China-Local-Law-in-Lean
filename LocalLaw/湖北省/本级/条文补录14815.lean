import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《湖北省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891409d47ea
原文节选
第十五条（节选）　讨论、决定重大事项前，人大常委会应当组织人大常委会组成人员、人大代表开展视察、专题调研，或者由有关专门委员会、人大常委会工作机构组织专题调研，广泛听取各方面意见。
前置时点下的义务记录
-/
def check_0944aa481ec4_15 : Rule :=
  ⟨"讨论、决定重大事项前", "人大常委会", "组织人大常委会组成人员、人大代表开展视察、专题调研，或者由有关专门委员会、人大常委会工作机构组织专题调研，广泛听取各方面意见", .before, .duty⟩
theorem rule_0944aa481ec4_15 (e : Evidence) :
    review check_0944aa481ec4_15 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_0944aa481ec4_15.condition = .yes ∧
      e.sameSubject check_0944aa481ec4_15.subject = .yes ∧ stageFact check_0944aa481ec4_15 e = .yes ∧
      e.occurrence check_0944aa481ec4_15.action = .yes :=
  positive_iff check_0944aa481ec4_15 e
example : tests check_0944aa481ec4_15 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .dutyRecorded, .otherStage, .otherStage] := by rfl

/- 《湖北省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da5c257e67
原文节选
第十一条（节选）　已在二十五度以上陡坡地种植农作物的，省人民政府应当采取措施鼓励其退出种植，实施生态修复，还林还草。
触发事实下的义务记录
-/
def check_278d154d3bcf_11 : Rule :=
  ⟨"已在二十五度以上陡坡地种植农作物的", "省人民政府", "采取措施鼓励其退出种植，实施生态修复，还林还草", .condition, .duty⟩
theorem rule_278d154d3bcf_11 (e : Evidence) :
    review check_278d154d3bcf_11 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_278d154d3bcf_11.condition = .yes ∧
      e.sameSubject check_278d154d3bcf_11.subject = .yes ∧ stageFact check_278d154d3bcf_11 e = .yes ∧
      e.occurrence check_278d154d3bcf_11.action = .yes :=
  positive_iff check_278d154d3bcf_11 e
example : tests check_278d154d3bcf_11 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement

import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《福建省历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827ae4d6a72
原文节选
第十六条（节选）　对涉台、涉侨文物相对集中，能充分体现海峡两岸及海内外紧密历史文化联系的，台湾事务、侨务主管部门应当积极参与申报省历史文化名城、名镇、名村和历史文化街区工作，省人民政府住房和城乡建设主管部门优先组织认定。
触发事实下的义务记录
-/
def check_87beb5c038b7_16 : Rule :=
  ⟨"对涉台、涉侨文物相对集中，能充分体现海峡两岸及海内外紧密历史文化联系的", "台湾事务、侨务主管部门", "积极参与申报省历史文化名城、名镇、名村和历史文化街区工作，省人民政府住房和城乡建设主管部门优先组织认定", .condition, .duty⟩
theorem rule_87beb5c038b7_16 (e : Evidence) :
    review check_87beb5c038b7_16 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_87beb5c038b7_16.condition = .yes ∧
      e.sameSubject check_87beb5c038b7_16.subject = .yes ∧ stageFact check_87beb5c038b7_16 e = .yes ∧
      e.occurrence check_87beb5c038b7_16.action = .yes :=
  positive_iff check_87beb5c038b7_16 e
example : tests check_87beb5c038b7_16 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《福建省治理公路货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a214e42310d94
原文节选
第二十一条（节选）　属于载运不可解体物品的，在接受调查处理后，需要继续行驶公路的，应当依法申请超限运输许可。
触发事实下的义务记录
-/
def check_a068e8f87dec_21 : Rule :=
  ⟨"属于载运不可解体物品的，在接受调查处理后，需要继续行驶公路的", "", "依法申请超限运输许可", .condition, .duty⟩
theorem rule_a068e8f87dec_21 (e : Evidence) :
    review check_a068e8f87dec_21 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_a068e8f87dec_21.condition = .yes ∧
      e.sameSubject check_a068e8f87dec_21.subject = .yes ∧ stageFact check_a068e8f87dec_21 e = .yes ∧
      e.occurrence check_a068e8f87dec_21.action = .yes :=
  positive_iff check_a068e8f87dec_21 e
example : tests check_a068e8f87dec_21 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement

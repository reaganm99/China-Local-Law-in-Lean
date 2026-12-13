import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文节选
第三十二条（节选）　住房租赁企业对租赁住房进行装修装饰的，应当征得所有权人同意，并遵守室内装修装饰相关规定和标准，保障租赁住房安全。
触发事实下的义务记录
-/
def check_22d355d9b812_32 : Rule :=
  ⟨"住房租赁企业对租赁住房进行装修装饰的", "", "征得所有权人同意，并遵守室内装修装饰相关规定和标准，保障租赁住房安全", .condition, .duty⟩
theorem rule_22d355d9b812_32 (e : Evidence) :
    review check_22d355d9b812_32 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_22d355d9b812_32.condition = .yes ∧
      e.sameSubject check_22d355d9b812_32.subject = .yes ∧ stageFact check_22d355d9b812_32 e = .yes ∧
      e.occurrence check_22d355d9b812_32.action = .yes :=
  positive_iff check_22d355d9b812_32 e
example : tests check_22d355d9b812_32 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第六十六条（节选）　制定机关瞒报、迟报、漏报规范性文件，未按照有关规定开展定期清理或者集中清理的，备案审查工作机构应当要求其限期改正。
触发事实下的义务记录
-/
def check_40a96db71e92_66 : Rule :=
  ⟨"制定机关瞒报、迟报、漏报规范性文件，未按照有关规定开展定期清理或者集中清理的", "备案审查工作机构", "要求其限期改正", .condition, .duty⟩
theorem rule_40a96db71e92_66 (e : Evidence) :
    review check_40a96db71e92_66 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_40a96db71e92_66.condition = .yes ∧
      e.sameSubject check_40a96db71e92_66.subject = .yes ∧ stageFact check_40a96db71e92_66 e = .yes ∧
      e.occurrence check_40a96db71e92_66.action = .yes :=
  positive_iff check_40a96db71e92_66 e
example : tests check_40a96db71e92_66 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《北京市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192795ec52c0fbb
原文节选
第四十三条（节选）　制定机关瞒报、迟报、漏报规范性文件的，未按照有关规定开展定期清理或者集中清理的，备案审查工作机构应当要求其限期改正。
触发事实下的义务记录
-/
def check_7b82e8237dfb_43 : Rule :=
  ⟨"制定机关瞒报、迟报、漏报规范性文件的，未按照有关规定开展定期清理或者集中清理的", "备案审查工作机构", "要求其限期改正", .condition, .duty⟩
theorem rule_7b82e8237dfb_43 (e : Evidence) :
    review check_7b82e8237dfb_43 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_7b82e8237dfb_43.condition = .yes ∧
      e.sameSubject check_7b82e8237dfb_43.subject = .yes ∧ stageFact check_7b82e8237dfb_43 e = .yes ∧
      e.occurrence check_7b82e8237dfb_43.action = .yes :=
  positive_iff check_7b82e8237dfb_43 e
example : tests check_7b82e8237dfb_43 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement

import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《黔南布依族苗族自治州幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c0ea12215f55
原文节选
第二十五条（节选）　配建的居民住宅区幼儿园竣工验收合格后，建设单位应当将幼儿园校舍、场地等相关资料移交县（市）教育行政部门，并协助办理不动产登记手续。
后续时点下的义务记录
-/
def check_25a9e8f2d5c8_25 : Rule :=
  ⟨"配建的居民住宅区幼儿园竣工验收合格后", "建设单位", "将幼儿园校舍、场地等相关资料移交县（市）教育行政部门，并协助办理不动产登记手续", .after, .duty⟩
theorem rule_25a9e8f2d5c8_25 (e : Evidence) :
    review check_25a9e8f2d5c8_25 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_25a9e8f2d5c8_25.condition = .yes ∧
      e.sameSubject check_25a9e8f2d5c8_25.subject = .yes ∧ stageFact check_25a9e8f2d5c8_25 e = .yes ∧
      e.occurrence check_25a9e8f2d5c8_25.action = .yes :=
  positive_iff check_25a9e8f2d5c8_25 e
example : tests check_25a9e8f2d5c8_25 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .otherStage, .otherStage, .dutyRecorded] := by rfl

/- 《黔南布依族苗族自治州涟江流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0663a3c3516ac
原文节选
第十七条（节选）　涟江流域河道保护范围内的自然村寨确有必要迁出的，涟江流域内县级人民政府应当按照国家或者省的相关规定予以安置。
触发事实下的义务记录
-/
def check_045539edf29e_17 : Rule :=
  ⟨"涟江流域河道保护范围内的自然村寨确有必要迁出的", "涟江流域内县级人民政府", "按照国家或者省的相关规定予以安置", .condition, .duty⟩
theorem rule_045539edf29e_17 (e : Evidence) :
    review check_045539edf29e_17 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_045539edf29e_17.condition = .yes ∧
      e.sameSubject check_045539edf29e_17.subject = .yes ∧ stageFact check_045539edf29e_17 e = .yes ∧
      e.occurrence check_045539edf29e_17.action = .yes :=
  positive_iff check_045539edf29e_17 e
example : tests check_045539edf29e_17 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement

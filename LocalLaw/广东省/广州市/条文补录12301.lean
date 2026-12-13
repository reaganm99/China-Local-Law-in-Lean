import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《广州市人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a548169c
原文节选
第十九条（节选）　人才求职时，提供的居民身份证、学历证书、专业技术职称证书等必须真实、有效。
办理场合下的义务记录
-/
def check_ae28ce52073e_19 : Rule :=
  ⟨"人才求职时", "提供的居民身份证、学历证书、专业技术职称证书等", "真实、有效", .during, .duty⟩
theorem rule_ae28ce52073e_19 (e : Evidence) :
    review check_ae28ce52073e_19 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_ae28ce52073e_19.condition = .yes ∧
      e.sameSubject check_ae28ce52073e_19.subject = .yes ∧ stageFact check_ae28ce52073e_19 e = .yes ∧
      e.occurrence check_ae28ce52073e_19.action = .yes :=
  positive_iff check_ae28ce52073e_19 e
example : tests check_ae28ce52073e_19 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .otherStage, .dutyRecorded, .otherStage] := by rfl

/- 《广州市城镇房地产登记办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b962cec14ddc
原文节选
第三十四条（节选）　经登记的房地产权利终止后，原权利人未申请注销登记的，自然资源行政主管部门在司法机关或者行政机关提供发生法律效力的文件时，应当依据有关文件办理注销登记，将注销事项记载于房地产登记簿，并书面通知当事人，原房地产权证书公告作废。
办理场合下的义务记录
-/
def check_05334fdfe300_34 : Rule :=
  ⟨"经登记的房地产权利终止后，原权利人未申请注销登记的，自然资源行政主管部门在司法机关或者行政机关提供发生法律效力的文件时", "", "依据有关文件办理注销登记，将注销事项记载于房地产登记簿，并书面通知当事人，原房地产权证书公告作废", .during, .duty⟩
theorem rule_05334fdfe300_34 (e : Evidence) :
    review check_05334fdfe300_34 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_05334fdfe300_34.condition = .yes ∧
      e.sameSubject check_05334fdfe300_34.subject = .yes ∧ stageFact check_05334fdfe300_34 e = .yes ∧
      e.occurrence check_05334fdfe300_34.action = .yes :=
  positive_iff check_05334fdfe300_34 e
example : tests check_05334fdfe300_34 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .otherStage, .dutyRecorded, .otherStage] := by rfl

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文节选
第五十五条（节选）　符合《中华人民共和国行政强制法》规定的代履行情形的，绿化行政主管部门可以依法实施代履行，或者委托没有利害关系的第三人代履行，相关费用由当事人承担。
触发事实下的可选路径记录
-/
def check_68e198947cb1_55 : Rule :=
  ⟨"符合《中华人民共和国行政强制法》规定的代履行情形的", "绿化行政主管部门", "依法实施代履行，或者委托没有利害关系的第三人代履行，相关费用由当事人承担", .condition, .option⟩
theorem rule_68e198947cb1_55 (e : Evidence) :
    review check_68e198947cb1_55 e = .selected ↔ e.scope = .yes ∧ e.facts check_68e198947cb1_55.condition = .yes ∧
      e.sameSubject check_68e198947cb1_55.subject = .yes ∧ stageFact check_68e198947cb1_55 e = .yes ∧
      e.occurrence check_68e198947cb1_55.action = .yes :=
  positive_iff check_68e198947cb1_55 e
example : tests check_68e198947cb1_55 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

/- 《广州市违法建设查处条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019444cefbfa7820
原文节选
第二十一条（节选）　需要依法强制拆除的，应当报区以上人民政府批准。
触发事实下的义务记录
-/
def check_a4f4e0273283_21 : Rule :=
  ⟨"需要依法强制拆除的", "", "报区以上人民政府批准", .condition, .duty⟩
theorem rule_a4f4e0273283_21 (e : Evidence) :
    review check_a4f4e0273283_21 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_a4f4e0273283_21.condition = .yes ∧
      e.sameSubject check_a4f4e0273283_21.subject = .yes ∧ stageFact check_a4f4e0273283_21 e = .yes ∧
      e.occurrence check_a4f4e0273283_21.action = .yes :=
  positive_iff check_a4f4e0273283_21 e
example : tests check_a4f4e0273283_21 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement

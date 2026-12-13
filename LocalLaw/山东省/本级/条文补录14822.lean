import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《山东省关于执行《国务院关于职工探亲待遇的规定》实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f48ae434a7
原文节选
第五条（节选）　符合探望配偶条件的职工，因工作需要当年不能探望配偶时，其不实行探亲制度的配偶可以到职工工作地点探望，职工所在单位应按规定报销其一次往返路费。
办理场合下的可选路径记录
-/
def check_fab5dfd5c1aa_5 : Rule :=
  ⟨"符合探望配偶条件的职工，因工作需要当年不能探望配偶时", "其不实行探亲制度的配偶", "到职工工作地点探望，职工所在单位应按规定报销其一次往返路费", .during, .option⟩
theorem rule_fab5dfd5c1aa_5 (e : Evidence) :
    review check_fab5dfd5c1aa_5 e = .selected ↔ e.scope = .yes ∧ e.facts check_fab5dfd5c1aa_5.condition = .yes ∧
      e.sameSubject check_fab5dfd5c1aa_5.subject = .yes ∧ stageFact check_fab5dfd5c1aa_5 e = .yes ∧
      e.occurrence check_fab5dfd5c1aa_5.action = .yes :=
  positive_iff check_fab5dfd5c1aa_5 e
example : tests check_fab5dfd5c1aa_5 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .pending, .otherStage, .selected, .otherStage] := by rfl

/- 《山东省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848957607a2
原文节选
第十八条（节选）　经国务院批准占用基本农田的，当地人民政府应当按照国务院的批准文件修改土地利用总体规划，并依照基本农田补充划入方案，补充划入数量和质量相当的基本农田。
触发事实下的义务记录
-/
def check_8b9c7bb76098_18 : Rule :=
  ⟨"经国务院批准占用基本农田的", "当地人民政府", "按照国务院的批准文件修改土地利用总体规划，并依照基本农田补充划入方案，补充划入数量和质量相当的基本农田", .condition, .duty⟩
theorem rule_8b9c7bb76098_18 (e : Evidence) :
    review check_8b9c7bb76098_18 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_8b9c7bb76098_18.condition = .yes ∧
      e.sameSubject check_8b9c7bb76098_18.subject = .yes ∧ stageFact check_8b9c7bb76098_18 e = .yes ∧
      e.occurrence check_8b9c7bb76098_18.action = .yes :=
  positive_iff check_8b9c7bb76098_18 e
example : tests check_8b9c7bb76098_18 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《山东省通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd2524353f1
原文节选
第三十四条（节选）　因不可抗力致使树木倾倒或者倾斜、危及架空通信线路安全的，电信业务经营者可以先行修剪或者砍伐，并及时通知树木所有人或者管理人，同时按照规定报告自然资源、园林等有关部门。
触发事实下的可选路径记录
-/
def check_4df7a8190f50_34 : Rule :=
  ⟨"因不可抗力致使树木倾倒或者倾斜、危及架空通信线路安全的", "电信业务经营者", "先行修剪或者砍伐，并及时通知树木所有人或者管理人，同时按照规定报告自然资源、园林等有关部门", .condition, .option⟩
theorem rule_4df7a8190f50_34 (e : Evidence) :
    review check_4df7a8190f50_34 e = .selected ↔ e.scope = .yes ∧ e.facts check_4df7a8190f50_34.condition = .yes ∧
      e.sameSubject check_4df7a8190f50_34.subject = .yes ∧ stageFact check_4df7a8190f50_34 e = .yes ∧
      e.occurrence check_4df7a8190f50_34.action = .yes :=
  positive_iff check_4df7a8190f50_34 e
example : tests check_4df7a8190f50_34 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

end LocalLaw.Supplement

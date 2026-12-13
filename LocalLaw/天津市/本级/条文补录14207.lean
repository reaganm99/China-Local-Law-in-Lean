import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第三十九条（节选）　因企业兼并、破产等原因致使集体建设用地使用权及建筑物、构筑物所有权发生转移的，申请人应当持相关协议、有关部门的批准文件等必要材料，申请不动产转移登记。
触发事实下的义务记录
-/
def check_33d26e8efb13_39 : Rule :=
  ⟨"因企业兼并、破产等原因致使集体建设用地使用权及建筑物、构筑物所有权发生转移的", "申请人", "持相关协议、有关部门的批准文件等必要材料，申请不动产转移登记", .condition, .duty⟩
theorem rule_33d26e8efb13_39 (e : Evidence) :
    review check_33d26e8efb13_39 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_33d26e8efb13_39.condition = .yes ∧
      e.sameSubject check_33d26e8efb13_39.subject = .yes ∧ stageFact check_33d26e8efb13_39 e = .yes ∧
      e.occurrence check_33d26e8efb13_39.action = .yes :=
  positive_iff check_33d26e8efb13_39 e
example : tests check_33d26e8efb13_39 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第四十一条（节选）　申请宅基地使用权及房屋所有权不动产首次登记的，应当根据情况提交有批准权的人民政府批准用地的文件或者证明材料、房屋现状资料等必要材料。
触发事实下的义务记录
-/
def check_33d26e8efb13_41 : Rule :=
  ⟨"申请宅基地使用权及房屋所有权不动产首次登记的", "", "根据情况提交有批准权的人民政府批准用地的文件或者证明材料、房屋现状资料等必要材料", .condition, .duty⟩
theorem rule_33d26e8efb13_41 (e : Evidence) :
    review check_33d26e8efb13_41 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_33d26e8efb13_41.condition = .yes ∧
      e.sameSubject check_33d26e8efb13_41.subject = .yes ∧ stageFact check_33d26e8efb13_41 e = .yes ∧
      e.occurrence check_33d26e8efb13_41.action = .yes :=
  positive_iff check_33d26e8efb13_41 e
example : tests check_33d26e8efb13_41 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第五十六条（节选）　集体建设用地使用权及建筑物、构筑物所有权、国有建设用地使用权及房屋所有权、土地承包经营权以及宅基地使用权上已经设定地役权或者抵押权的，不动产权利人申请变更登记的，应当同时办理地役权或者抵押权的变更登记。
触发事实下的义务记录
-/
def check_33d26e8efb13_56 : Rule :=
  ⟨"集体建设用地使用权及建筑物、构筑物所有权、国有建设用地使用权及房屋所有权、土地承包经营权以及宅基地使用权上已经设定地役权或者抵押权的，不动产权利人申请变更登记的", "", "同时办理地役权或者抵押权的变更登记", .condition, .duty⟩
theorem rule_33d26e8efb13_56 (e : Evidence) :
    review check_33d26e8efb13_56 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_33d26e8efb13_56.condition = .yes ∧
      e.sameSubject check_33d26e8efb13_56.subject = .yes ∧ stageFact check_33d26e8efb13_56 e = .yes ∧
      e.occurrence check_33d26e8efb13_56.action = .yes :=
  positive_iff check_33d26e8efb13_56 e
example : tests check_33d26e8efb13_56 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement

import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《鞍山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdbf513ecd
原文节选
第三十八条（节选）　所有权人或者使用权人对合法建筑物（不含村民住宅）进行翻建、改建、扩建或者外立面装饰和装修改造的，应当持土地使用权证、房屋产权证和其他相关材料向城乡规划主管部门提出申请，并依法办理建设工程规划许可证或者乡村建设规划许可证。
触发事实下的义务记录
-/
def check_57c46b0142f8_38 : Rule :=
  ⟨"所有权人或者使用权人对合法建筑物（不含村民住宅）进行翻建、改建、扩建或者外立面装饰和装修改造的", "", "持土地使用权证、房屋产权证和其他相关材料向城乡规划主管部门提出申请，并依法办理建设工程规划许可证或者乡村建设规划许可证", .condition, .duty⟩
theorem rule_57c46b0142f8_38 (e : Evidence) :
    review check_57c46b0142f8_38 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_57c46b0142f8_38.condition = .yes ∧
      e.sameSubject check_57c46b0142f8_38.subject = .yes ∧ stageFact check_57c46b0142f8_38 e = .yes ∧
      e.occurrence check_57c46b0142f8_38.action = .yes :=
  positive_iff check_57c46b0142f8_38 e
example : tests check_57c46b0142f8_38 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《鞍山市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900a50b5f40f43
原文节选
第三十一条（节选）　因工程建设确需改建、拆除、迁移供热设施的，施工单位应当与供热单位协商确定方案后方可实施。
触发事实下的义务记录
-/
def check_320040013689_31 : Rule :=
  ⟨"因工程建设确需改建、拆除、迁移供热设施的", "施工单位", "与供热单位协商确定方案后方可实施", .condition, .duty⟩
theorem rule_320040013689_31 (e : Evidence) :
    review check_320040013689_31 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_320040013689_31.condition = .yes ∧
      e.sameSubject check_320040013689_31.subject = .yes ∧ stageFact check_320040013689_31 e = .yes ∧
      e.occurrence check_320040013689_31.action = .yes :=
  positive_iff check_320040013689_31 e
example : tests check_320040013689_31 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《鞍山市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c55214eb0488
原文节选
第十二条（节选）　遗产项目涉及多个所有权人的，应当协商一致后联合提出申请。
触发事实下的义务记录
-/
def check_217b2e9e0490_12 : Rule :=
  ⟨"遗产项目涉及多个所有权人的", "", "协商一致后联合提出申请", .condition, .duty⟩
theorem rule_217b2e9e0490_12 (e : Evidence) :
    review check_217b2e9e0490_12 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_217b2e9e0490_12.condition = .yes ∧
      e.sameSubject check_217b2e9e0490_12.subject = .yes ∧ stageFact check_217b2e9e0490_12 e = .yes ∧
      e.occurrence check_217b2e9e0490_12.action = .yes :=
  positive_iff check_217b2e9e0490_12 e
example : tests check_217b2e9e0490_12 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement

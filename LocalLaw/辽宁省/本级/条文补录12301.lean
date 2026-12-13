import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文节选
第六十条（节选）　对情节轻微，未造成损失或者不良影响，积极配合调查，并能够主动纠正错误的，可以从轻或者免予处理。
触发事实下的可选路径记录
-/
def check_40647c718fb4_60 : Rule :=
  ⟨"对情节轻微，未造成损失或者不良影响，积极配合调查，并能够主动纠正错误的", "", "从轻或者免予处理", .condition, .option⟩
theorem rule_40647c718fb4_60 (e : Evidence) :
    review check_40647c718fb4_60 e = .selected ↔ e.scope = .yes ∧ e.facts check_40647c718fb4_60.condition = .yes ∧
      e.sameSubject check_40647c718fb4_60.subject = .yes ∧ stageFact check_40647c718fb4_60 e = .yes ∧
      e.occurrence check_40647c718fb4_60.action = .yes :=
  positive_iff check_40647c718fb4_60 e
example : tests check_40647c718fb4_60 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

/- 《辽宁省城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b16b6fe7375
原文节选
第三十四条（节选）　因工程建设确需改建、拆除、迁移供热设施的，施工单位应当与供热单位协商确定方案后方可实施。
触发事实下的义务记录
-/
def check_0020b69fd860_34 : Rule :=
  ⟨"因工程建设确需改建、拆除、迁移供热设施的", "施工单位", "与供热单位协商确定方案后方可实施", .condition, .duty⟩
theorem rule_0020b69fd860_34 (e : Evidence) :
    review check_0020b69fd860_34 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_0020b69fd860_34.condition = .yes ∧
      e.sameSubject check_0020b69fd860_34.subject = .yes ∧ stageFact check_0020b69fd860_34 e = .yes ∧
      e.occurrence check_0020b69fd860_34.action = .yes :=
  positive_iff check_0020b69fd860_34 e
example : tests check_0020b69fd860_34 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《辽宁省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b29a2f3411ca8
原文节选
第二十五条（节选）　在水利工程保护范围内建设桥梁、码头，铺设管道、电缆的，建设单位应当取得水利工程管理单位或者所有权人同意，采取必要保护措施，保证水利工程的运行和安全，并在工程建设中接受水行政主管部门的监督检查。
触发事实下的义务记录
-/
def check_9e757a629462_25 : Rule :=
  ⟨"在水利工程保护范围内建设桥梁、码头，铺设管道、电缆的", "建设单位", "取得水利工程管理单位或者所有权人同意，采取必要保护措施，保证水利工程的运行和安全，并在工程建设中接受水行政主管部门的监督检查", .condition, .duty⟩
theorem rule_9e757a629462_25 (e : Evidence) :
    review check_9e757a629462_25 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_9e757a629462_25.condition = .yes ∧
      e.sameSubject check_9e757a629462_25.subject = .yes ∧ stageFact check_9e757a629462_25 e = .yes ∧
      e.occurrence check_9e757a629462_25.action = .yes :=
  positive_iff check_9e757a629462_25 e
example : tests check_9e757a629462_25 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文节选
第十三条（节选）　建设单位在申请办理不动产所有权初始登记时，应当注明物业服务用房并申请登记。
办理场合下的义务记录
-/
def check_c717c743a0b1_13 : Rule :=
  ⟨"建设单位在申请办理不动产所有权初始登记时", "", "注明物业服务用房并申请登记", .during, .duty⟩
theorem rule_c717c743a0b1_13 (e : Evidence) :
    review check_c717c743a0b1_13 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_c717c743a0b1_13.condition = .yes ∧
      e.sameSubject check_c717c743a0b1_13.subject = .yes ∧ stageFact check_c717c743a0b1_13 e = .yes ∧
      e.occurrence check_c717c743a0b1_13.action = .yes :=
  positive_iff check_c717c743a0b1_13 e
example : tests check_c717c743a0b1_13 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .otherStage, .dutyRecorded, .otherStage] := by rfl

/- 《辽宁省邮政条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b144c0764cb
原文节选
第二十二条（节选）　邮政企业、快递企业的从业人员投递或者派送除信件外的邮件、快件时，收件人或者代收人应当先验视、后签收。
办理场合下的义务记录
-/
def check_d654b16c1caf_22 : Rule :=
  ⟨"邮政企业、快递企业的从业人员投递或者派送除信件外的邮件、快件时", "收件人或者代收人", "先验视、后签收", .during, .duty⟩
theorem rule_d654b16c1caf_22 (e : Evidence) :
    review check_d654b16c1caf_22 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_d654b16c1caf_22.condition = .yes ∧
      e.sameSubject check_d654b16c1caf_22.subject = .yes ∧ stageFact check_d654b16c1caf_22 e = .yes ∧
      e.occurrence check_d654b16c1caf_22.action = .yes :=
  positive_iff check_d654b16c1caf_22 e
example : tests check_d654b16c1caf_22 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .otherStage, .dutyRecorded, .otherStage] := by rfl

end LocalLaw.Supplement

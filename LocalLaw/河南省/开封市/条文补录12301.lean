import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《开封市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f4455d5d87694
原文节选
第三十三条（节选）　破产管理人、清算组持人民法院出具的破产或者强制清算受理裁定书、指定管理人（清算组）决定书和查询人身份证件，查询破产企业注册登记材料、社会保险费用缴纳情况、公积金、银行开户信息和存款状况，以及不动产、车辆、知识产权、股权、股票、期货、债券等信息，接管并处置企业财产的，相关部门、金融机构应当予以配合。
触发事实下的义务记录
-/
def check_d65569935e14_33 : Rule :=
  ⟨"破产管理人、清算组持人民法院出具的破产或者强制清算受理裁定书、指定管理人（清算组）决定书和查询人身份证件，查询破产企业注册登记材料、社会保险费用缴纳情况、公积金、银行开户信息和存款状况，以及不动产、车辆、知识产权、股权、股票、期货、债券等信息，接管并处置企业财产的", "相关部门、金融机构", "予以配合", .condition, .duty⟩
theorem rule_d65569935e14_33 (e : Evidence) :
    review check_d65569935e14_33 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_d65569935e14_33.condition = .yes ∧
      e.sameSubject check_d65569935e14_33.subject = .yes ∧ stageFact check_d65569935e14_33 e = .yes ∧
      e.occurrence check_d65569935e14_33.action = .yes :=
  positive_iff check_d65569935e14_33 e
example : tests check_d65569935e14_33 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement

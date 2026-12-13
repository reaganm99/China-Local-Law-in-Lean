import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《长春市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef46e32d22e46
原文节选
第十四条（节选）　在供应住宅项目配套建设的养老服务设施用地时，规划和自然资源部门应当在规划设计条件、土地出让合同或者划拨决定书中明确配套建设养老服务设施的建设要求和所有权归属等内容。
办理场合下的义务记录
-/
def check_1f7058b70cb9_14 : Rule :=
  ⟨"在供应住宅项目配套建设的养老服务设施用地时", "规划和自然资源部门", "在规划设计条件、土地出让合同或者划拨决定书中明确配套建设养老服务设施的建设要求和所有权归属等内容", .during, .duty⟩
theorem rule_1f7058b70cb9_14 (e : Evidence) :
    review check_1f7058b70cb9_14 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_1f7058b70cb9_14.condition = .yes ∧
      e.sameSubject check_1f7058b70cb9_14.subject = .yes ∧ stageFact check_1f7058b70cb9_14 e = .yes ∧
      e.occurrence check_1f7058b70cb9_14.action = .yes :=
  positive_iff check_1f7058b70cb9_14 e
example : tests check_1f7058b70cb9_14 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .otherStage, .dutyRecorded, .otherStage] := by rfl

/- 《长春市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f059244a01d5
原文节选
第三十一条（节选）　房屋所有权人以营利为目的，将以划拨方式取得使用权的国有土地上建成的房屋出租的，应当将租金中所含土地收益上缴国家。
触发事实下的义务记录
-/
def check_264a0976f5e9_31 : Rule :=
  ⟨"房屋所有权人以营利为目的，将以划拨方式取得使用权的国有土地上建成的房屋出租的", "", "将租金中所含土地收益上缴国家", .condition, .duty⟩
theorem rule_264a0976f5e9_31 (e : Evidence) :
    review check_264a0976f5e9_31 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_264a0976f5e9_31.condition = .yes ∧
      e.sameSubject check_264a0976f5e9_31.subject = .yes ∧ stageFact check_264a0976f5e9_31 e = .yes ∧
      e.occurrence check_264a0976f5e9_31.action = .yes :=
  positive_iff check_264a0976f5e9_31 e
example : tests check_264a0976f5e9_31 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文节选
第二十条（节选）　预购商品房在抵押期间竣工的，抵押人在办理房屋所有权转移登记时，登记机构应当在房屋登记簿上载明预购商品房抵押已转为现房抵押，向抵押人颁发《房屋所有权证》，并为抵押权人换发《房屋他项权证》。
办理场合下的义务记录
-/
def check_d00e61dcbfa1_20 : Rule :=
  ⟨"预购商品房在抵押期间竣工的，抵押人在办理房屋所有权转移登记时", "登记机构", "在房屋登记簿上载明预购商品房抵押已转为现房抵押，向抵押人颁发《房屋所有权证》，并为抵押权人换发《房屋他项权证》", .during, .duty⟩
theorem rule_d00e61dcbfa1_20 (e : Evidence) :
    review check_d00e61dcbfa1_20 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_d00e61dcbfa1_20.condition = .yes ∧
      e.sameSubject check_d00e61dcbfa1_20.subject = .yes ∧ stageFact check_d00e61dcbfa1_20 e = .yes ∧
      e.occurrence check_d00e61dcbfa1_20.action = .yes :=
  positive_iff check_d00e61dcbfa1_20 e
example : tests check_d00e61dcbfa1_20 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .pending, .otherStage, .dutyRecorded, .otherStage] := by rfl

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文节选
第三十条（节选）　依据人民法院或者仲裁委员会生效的法律文书取得房屋所有权，人民法院协助执行通知书要求房屋登记机构予以登记，房屋权利已记载于房屋登记簿的，房屋登记机构应当予以办理，并在房屋登记簿上记载依据生效的法律文书予以登记的事实。
触发事实下的义务记录
-/
def check_d00e61dcbfa1_30 : Rule :=
  ⟨"依据人民法院或者仲裁委员会生效的法律文书取得房屋所有权，人民法院协助执行通知书要求房屋登记机构予以登记，房屋权利已记载于房屋登记簿的", "房屋登记机构", "予以办理，并在房屋登记簿上记载依据生效的法律文书予以登记的事实", .condition, .duty⟩
theorem rule_d00e61dcbfa1_30 (e : Evidence) :
    review check_d00e61dcbfa1_30 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_d00e61dcbfa1_30.condition = .yes ∧
      e.sameSubject check_d00e61dcbfa1_30.subject = .yes ∧ stageFact check_d00e61dcbfa1_30 e = .yes ∧
      e.occurrence check_d00e61dcbfa1_30.action = .yes :=
  positive_iff check_d00e61dcbfa1_30 e
example : tests check_d00e61dcbfa1_30 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文节选
第三十五条（节选）　经登记的房屋所有权消灭后，原权利人未申请注销登记的，登记机构可以依据人民法院、仲裁委员会的生效法律文书或者人民政府的生效征收决定办理注销登记，将注销依据、事项记载于房屋登记簿，原房屋所有权证书收回或者公告作废。
触发事实下的可选路径记录
-/
def check_d00e61dcbfa1_35 : Rule :=
  ⟨"经登记的房屋所有权消灭后，原权利人未申请注销登记的", "登记机构", "依据人民法院、仲裁委员会的生效法律文书或者人民政府的生效征收决定办理注销登记，将注销依据、事项记载于房屋登记簿，原房屋所有权证书收回或者公告作废", .condition, .option⟩
theorem rule_d00e61dcbfa1_35 (e : Evidence) :
    review check_d00e61dcbfa1_35 e = .selected ↔ e.scope = .yes ∧ e.facts check_d00e61dcbfa1_35.condition = .yes ∧
      e.sameSubject check_d00e61dcbfa1_35.subject = .yes ∧ stageFact check_d00e61dcbfa1_35 e = .yes ∧
      e.occurrence check_d00e61dcbfa1_35.action = .yes :=
  positive_iff check_d00e61dcbfa1_35 e
example : tests check_d00e61dcbfa1_35 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

/- 《长春市房屋登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
原文节选
第七十三条（节选）　登记机构受理村民、农村集体经济组织房屋所有权初始登记申请的，应当将申请登记事项在房屋所在地农村集体经济组织内进行公告，公告期限为三十日。
触发事实下的义务记录
-/
def check_d00e61dcbfa1_73 : Rule :=
  ⟨"登记机构受理村民、农村集体经济组织房屋所有权初始登记申请的", "", "将申请登记事项在房屋所在地农村集体经济组织内进行公告，公告期限为三十日", .condition, .duty⟩
theorem rule_d00e61dcbfa1_73 (e : Evidence) :
    review check_d00e61dcbfa1_73 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_d00e61dcbfa1_73.condition = .yes ∧
      e.sameSubject check_d00e61dcbfa1_73.subject = .yes ∧ stageFact check_d00e61dcbfa1_73 e = .yes ∧
      e.occurrence check_d00e61dcbfa1_73.action = .yes :=
  positive_iff check_d00e61dcbfa1_73 e
example : tests check_d00e61dcbfa1_73 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement

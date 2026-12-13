import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《常德市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176f95fb1990382
原文节选
第三十三条（节选）　农村村民未经批准或者采取欺骗手段骗取批准，非法占用土地建设住房的，由县级以上人民政府农业农村部门或者受其委托的乡镇人民政府责令退还非法占用的土地，限期拆除在该土地上新建的房屋，恢复土地原状。
责令事项及前提核对
-/
def check_b4cd5f3e43f3_33 : Rule :=
  ⟨"农村村民未经批准或者采取欺骗手段骗取批准，非法占用土地建设住房的", "由县级以上人民政府农业农村部门或者受其委托的乡镇人民政府责令退还非法占用的土地，限期拆除在该土地上新建的房屋，恢复土地原状", .rectify⟩
theorem rule_b4cd5f3e43f3_33 (e : Evidence) :
    inspectCase check_b4cd5f3e43f3_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b4cd5f3e43f3_33.situation = .yes ∧ e.responseScope check_b4cd5f3e43f3_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b4cd5f3e43f3_33.branch e = .yes ∧
    e.record check_b4cd5f3e43f3_33.branch check_b4cd5f3e43f3_33.response = .yes :=
  documented_iff check_b4cd5f3e43f3_33 e
example : tests check_b4cd5f3e43f3_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《常德市平安建设网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b4b0841324814
原文节选
第九条（节选）　在平安建设网格化服务管理工作中，利用工作便利为自己或者他人谋取不正当利益，或者侵犯单位、个人合法权益的，依照相关法律法规的规定追究责任。
处理依据转引核对
-/
def check_7474dc42e152_9 : Rule :=
  ⟨"在平安建设网格化服务管理工作中，利用工作便利为自己或者他人谋取不正当利益，或者侵犯单位、个人合法权益的", "依照相关法律法规的规定追究责任", .refer⟩
theorem rule_7474dc42e152_9 (e : Evidence) :
    inspectCase check_7474dc42e152_9 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_7474dc42e152_9.situation = .yes ∧ e.responseScope check_7474dc42e152_9.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_7474dc42e152_9.branch e = .yes ∧
    e.record check_7474dc42e152_9.branch check_7474dc42e152_9.response = .yes :=
  documented_iff check_7474dc42e152_9 e
example : tests check_7474dc42e152_9 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement

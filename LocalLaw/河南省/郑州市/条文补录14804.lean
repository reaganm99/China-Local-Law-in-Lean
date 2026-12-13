import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《郑州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ad53fe490abc
原文节选
第三十三条（节选）　建设单位未经批准，擅自扩大建设规模、增加建设内容，造成项目总投资超概算的，由市投资主管部门责令其筹措符合规定的资金予以归垫，并可处以超出额百分之五以下的罚款，由建设单位以自有资金支付，同时建议有关部门对主管人员和直接责任人员给予行政处分。
责令事项及前提核对
-/
def check_e6eb2030c465_33 : Rule :=
  ⟨"建设单位未经批准，擅自扩大建设规模、增加建设内容，造成项目总投资超概算的", "由市投资主管部门责令其筹措符合规定的资金予以归垫，并可处以超出额百分之五以下的罚款，由建设单位以自有资金支付，同时建议有关部门对主管人员和直接责任人员给予行政处分", .rectify⟩
theorem rule_e6eb2030c465_33 (e : Evidence) :
    inspectCase check_e6eb2030c465_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_e6eb2030c465_33.situation = .yes ∧ e.responseScope check_e6eb2030c465_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_e6eb2030c465_33.branch e = .yes ∧
    e.record check_e6eb2030c465_33.branch check_e6eb2030c465_33.response = .yes :=
  documented_iff check_e6eb2030c465_33 e
example : tests check_e6eb2030c465_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement

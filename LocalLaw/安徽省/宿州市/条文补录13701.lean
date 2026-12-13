import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《宿州市采石场修复条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f403860ae
原文节选
第二十条（节选）　（二）违反本条例第十条第三款规定，原采矿权人逾期不履行修复义务的，由原颁发采矿许可证的国土资源行政主管部门处十万元以上五十万元以下罚款。
处罚条件及认定核对
-/
def check_5c8d379578ef_20 : Rule :=
  ⟨"（二）违反本条例第十条第三款规定，原采矿权人逾期不履行修复义务的", "由原颁发采矿许可证的国土资源行政主管部门处十万元以上五十万元以下罚款", .impose⟩
theorem rule_5c8d379578ef_20 (e : Evidence) :
    inspectCase check_5c8d379578ef_20 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5c8d379578ef_20.situation = .yes ∧ e.responseScope check_5c8d379578ef_20.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5c8d379578ef_20.branch e = .yes ∧
    e.record check_5c8d379578ef_20.branch check_5c8d379578ef_20.response = .yes :=
  documented_iff check_5c8d379578ef_20 e
example : tests check_5c8d379578ef_20 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宿州市非物质文化遗产保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b57c461040b
原文节选
第十六条（节选）　市、县（区）人民政府文化和旅游部门等有关部门的工作人员、代表性项目保护单位、代表性传承人违反法律、法规规定的，依法承担法律责任。
追责前提及认定核对
-/
def check_84a1fb93c52a_16 : Rule :=
  ⟨"市、县（区）人民政府文化和旅游部门等有关部门的工作人员、代表性项目保护单位、代表性传承人违反法律、法规规定的", "依法承担法律责任", .liability⟩
theorem rule_84a1fb93c52a_16 (e : Evidence) :
    inspectCase check_84a1fb93c52a_16 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_84a1fb93c52a_16.situation = .yes ∧ e.responseScope check_84a1fb93c52a_16.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_84a1fb93c52a_16.branch e = .yes ∧
    e.record check_84a1fb93c52a_16.branch check_84a1fb93c52a_16.response = .yes :=
  documented_iff check_84a1fb93c52a_16 e
example : tests check_84a1fb93c52a_16 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宿州市高标准农田建设和保护促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2abb06528c
原文节选
第十七条（节选）　对违反本条例规定的行为，有关法律、法规已作出处罚、处理规定的，依照其规定执行。
处理依据转引核对
-/
def check_0245da39adc3_17 : Rule :=
  ⟨"对违反本条例规定的行为，有关法律、法规已作出处罚、处理规定的", "依照其规定执行", .refer⟩
theorem rule_0245da39adc3_17 (e : Evidence) :
    inspectCase check_0245da39adc3_17 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0245da39adc3_17.situation = .yes ∧ e.responseScope check_0245da39adc3_17.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0245da39adc3_17.branch e = .yes ∧
    e.record check_0245da39adc3_17.branch check_0245da39adc3_17.response = .yes :=
  documented_iff check_0245da39adc3_17 e
example : tests check_0245da39adc3_17 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement

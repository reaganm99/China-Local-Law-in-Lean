import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第七十五条（节选）　违反本条例规定，环境影响评价文件未经批准或者备案，擅自开工建设的，由生态环境主管部门依照环境影响评价有关法律予以处罚。
处罚条件及认定核对
-/
def check_9a0d228dba15_75 : Rule :=
  ⟨"违反本条例规定，环境影响评价文件未经批准或者备案，擅自开工建设的", "由生态环境主管部门依照环境影响评价有关法律予以处罚", .impose⟩
theorem rule_9a0d228dba15_75 (e : Evidence) :
    inspectCase check_9a0d228dba15_75 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9a0d228dba15_75.situation = .yes ∧ e.responseScope check_9a0d228dba15_75.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9a0d228dba15_75.branch e = .yes ∧
    e.record check_9a0d228dba15_75.branch check_9a0d228dba15_75.response = .yes :=
  documented_iff check_9a0d228dba15_75 e
example : tests check_9a0d228dba15_75 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第七十六条（节选）　违反本条例规定，建设项目的大气污染防治设施未建成或者未经验收合格，主体工程投入生产或者使用的，由生态环境主管部门依照建设项目环境保护有关法律、行政法规予以处罚。
处罚条件及认定核对
-/
def check_9a0d228dba15_76 : Rule :=
  ⟨"违反本条例规定，建设项目的大气污染防治设施未建成或者未经验收合格，主体工程投入生产或者使用的", "由生态环境主管部门依照建设项目环境保护有关法律、行政法规予以处罚", .impose⟩
theorem rule_9a0d228dba15_76 (e : Evidence) :
    inspectCase check_9a0d228dba15_76 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9a0d228dba15_76.situation = .yes ∧ e.responseScope check_9a0d228dba15_76.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9a0d228dba15_76.branch e = .yes ∧
    e.record check_9a0d228dba15_76.branch check_9a0d228dba15_76.response = .yes :=
  documented_iff check_9a0d228dba15_76 e
example : tests check_9a0d228dba15_76 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第八十二条（节选）　（二）销售不符合国家和本市规定标准的燃煤及其制品的，由市场监管行政主管部门责令改正，没收原材料、产品和违法所得，并处货值金额一倍以上三倍以下罚款。
责令事项及前提核对
-/
def check_9a0d228dba15_82 : Rule :=
  ⟨"（二）销售不符合国家和本市规定标准的燃煤及其制品的", "由市场监管行政主管部门责令改正，没收原材料、产品和违法所得，并处货值金额一倍以上三倍以下罚款", .rectify⟩
theorem rule_9a0d228dba15_82 (e : Evidence) :
    inspectCase check_9a0d228dba15_82 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9a0d228dba15_82.situation = .yes ∧ e.responseScope check_9a0d228dba15_82.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9a0d228dba15_82.branch e = .yes ∧
    e.record check_9a0d228dba15_82.branch check_9a0d228dba15_82.response = .yes :=
  documented_iff check_9a0d228dba15_82 e
example : tests check_9a0d228dba15_82 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement

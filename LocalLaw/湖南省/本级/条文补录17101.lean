import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《湖南省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58684d940fc0
原文节选
第二十五条（节选）　县级以上人民政府公安机关交通管理部门、机动车安全技术检验机构在受理货运车辆变更登记或者安全技术检验申请时，发现货运车辆存在超限超载信息且未接受处理的，应当按照规定告知申请人及时接受处理。
明列前提下的处理依据转引核对
-/
def check_58d2dc9e7847_25 : Rule :=
  ⟨"县级以上人民政府公安机关交通管理部门、机动车安全技术检验机构在受理货运车辆变更登记或者安全技术检验申请时，发现货运车辆存在超限超载信息且未接受处理的", "应当按照规定告知申请人及时接受处理", .refer⟩
theorem rule_58d2dc9e7847_25 (e : Evidence) :
    inspectCase check_58d2dc9e7847_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_58d2dc9e7847_25.situation = .yes ∧ e.responseScope check_58d2dc9e7847_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_58d2dc9e7847_25.branch e = .yes ∧
    e.record check_58d2dc9e7847_25.branch check_58d2dc9e7847_25.response = .yes :=
  documented_iff check_58d2dc9e7847_25 e
example : tests check_58d2dc9e7847_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《湖南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b197d5ea308b
原文节选
第四十二条（节选）　依照本条例规定应当给予行政处罚而不给予行政处罚的，上级人民政府地质矿产主管部门有权责令改正或者直接给予行政处罚。
明列前提下的责令事项及前提核对
-/
def check_f909db27834b_42 : Rule :=
  ⟨"依照本条例规定应当给予行政处罚而不给予行政处罚的", "上级人民政府地质矿产主管部门有权责令改正或者直接给予行政处罚", .rectify⟩
theorem rule_f909db27834b_42 (e : Evidence) :
    inspectCase check_f909db27834b_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f909db27834b_42.situation = .yes ∧ e.responseScope check_f909db27834b_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f909db27834b_42.branch e = .yes ∧
    e.record check_f909db27834b_42.branch check_f909db27834b_42.response = .yes :=
  documented_iff check_f909db27834b_42 e
example : tests check_f909db27834b_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

end LocalLaw.Supplement

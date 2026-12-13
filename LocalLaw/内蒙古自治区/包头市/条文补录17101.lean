import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《包头市南海子湿地自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dcf3c176fc
原文节选
第二十一条（节选）　违反本条例规定，造成湿地保护区重大污染或者破坏事故的，对相关责任人依法追究刑事责任。
明列前提下的追责前提及认定核对
-/
def check_f60b14a063bb_21 : Rule :=
  ⟨"违反本条例规定，造成湿地保护区重大污染或者破坏事故的", "对相关责任人依法追究刑事责任", .liability⟩
theorem rule_f60b14a063bb_21 (e : Evidence) :
    inspectCase check_f60b14a063bb_21 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_f60b14a063bb_21.situation = .yes ∧ e.responseScope check_f60b14a063bb_21.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_f60b14a063bb_21.branch e = .yes ∧
    e.record check_f60b14a063bb_21.branch check_f60b14a063bb_21.response = .yes :=
  documented_iff check_f60b14a063bb_21 e
example : tests check_f60b14a063bb_21 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《包头市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917dc863061f
原文节选
第七十二条（节选）　依照本条例规定应当给予行政处罚，而有关城乡规划主管部门或者城市管理部门不给予行政处罚的，上级城乡规划主管部门有权责令有关城乡规划主管部门作出行政处罚决定，或者建议有关人民政府责令其给予行政处罚。
明列前提下的处罚条件及认定核对
-/
def check_4bcc27febdad_72 : Rule :=
  ⟨"依照本条例规定应当给予行政处罚，而有关城乡规划主管部门或者城市管理部门不给予行政处罚的", "上级城乡规划主管部门有权责令有关城乡规划主管部门作出行政处罚决定，或者建议有关人民政府责令其给予行政处罚", .impose⟩
theorem rule_4bcc27febdad_72 (e : Evidence) :
    inspectCase check_4bcc27febdad_72 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4bcc27febdad_72.situation = .yes ∧ e.responseScope check_4bcc27febdad_72.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4bcc27febdad_72.branch e = .yes ∧
    e.record check_4bcc27febdad_72.branch check_4bcc27febdad_72.response = .yes :=
  documented_iff check_4bcc27febdad_72 e
example : tests check_4bcc27febdad_72 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement

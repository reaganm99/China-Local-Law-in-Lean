import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《盘锦市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb629e0e245e
原文节选
第四十七条（节选）　违反本条例规定，由市城市管理行政执法部门实施的行政处罚，在盘山县范围内由县人民政府依法确定的行政执法部门实施。
处罚条件及认定核对
-/
def check_cd7a6bbd4b11_47 : Rule :=
  ⟨"违反本条例规定", "由市城市管理行政执法部门实施的行政处罚，在盘山县范围内由县人民政府依法确定的行政执法部门实施", .impose⟩
theorem rule_cd7a6bbd4b11_47 (e : Evidence) :
    inspectCase check_cd7a6bbd4b11_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cd7a6bbd4b11_47.situation = .yes ∧ e.responseScope check_cd7a6bbd4b11_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cd7a6bbd4b11_47.branch e = .yes ∧
    e.record check_cd7a6bbd4b11_47.branch check_cd7a6bbd4b11_47.response = .yes :=
  documented_iff check_cd7a6bbd4b11_47 e
example : tests check_cd7a6bbd4b11_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《盘锦市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179c63487f70a37
原文节选
第三十六条（节选）　节约用水主管部门、城市节约用水管理部门和其他有关部门的工作人员在节约用水工作中滥用职权、玩忽职守、徇私舞弊，构成犯罪的，依照刑法的有关规定追究刑事责任；尚不够刑事处罚的，依法给予行政处分。
处理依据转引核对
-/
def check_53638b5fc022_36 : Rule :=
  ⟨"节约用水主管部门、城市节约用水管理部门和其他有关部门的工作人员在节约用水工作中滥用职权、玩忽职守、徇私舞弊，构成犯罪的", "依照刑法的有关规定追究刑事责任", .refer⟩
theorem rule_53638b5fc022_36 (e : Evidence) :
    inspectCase check_53638b5fc022_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_53638b5fc022_36.situation = .yes ∧ e.responseScope check_53638b5fc022_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_53638b5fc022_36.branch e = .yes ∧
    e.record check_53638b5fc022_36.branch check_53638b5fc022_36.response = .yes :=
  documented_iff check_53638b5fc022_36 e
example : tests check_53638b5fc022_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement

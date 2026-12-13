import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《宁德市城市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164350c1766752a
原文节选
第三十三条（节选）　违反本条例第十七条规定，擅自将投入使用的停车场改作他用或者停止使用的，由城市管理行政执法或者城乡规划主管部门依法予以处罚；
明示条件分句·处罚条件及认定核对
-/
def check_9fa9361329b2_33 : Rule :=
  ⟨"违反本条例第十七条规定，擅自将投入使用的停车场改作他用或者停止使用的", "由城市管理行政执法或者城乡规划主管部门依法予以处罚", .impose⟩
theorem rule_9fa9361329b2_33 (e : Evidence) :
    inspectCase check_9fa9361329b2_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9fa9361329b2_33.situation = .yes ∧ e.responseScope check_9fa9361329b2_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9fa9361329b2_33.branch e = .yes ∧
    e.record check_9fa9361329b2_33.branch check_9fa9361329b2_33.response = .yes :=
  documented_iff check_9fa9361329b2_33 e
example : tests check_9fa9361329b2_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《宁德市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f35df80c141d
原文节选
第二十五条（节选）　违反本条例第十六条第二款规定，驾驶不符合强制性国家标准的电动自行车上道路行驶的，由公安机关交通管理部门对驾驶人处二百元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_1663955cf742_25 : Rule :=
  ⟨"违反本条例第十六条第二款规定，驾驶不符合强制性国家标准的电动自行车上道路行驶的", "由公安机关交通管理部门对驾驶人处二百元罚款", .impose⟩
theorem rule_1663955cf742_25 (e : Evidence) :
    inspectCase check_1663955cf742_25 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1663955cf742_25.situation = .yes ∧ e.responseScope check_1663955cf742_25.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1663955cf742_25.branch e = .yes ∧
    e.record check_1663955cf742_25.branch check_1663955cf742_25.response = .yes :=
  documented_iff check_1663955cf742_25 e
example : tests check_1663955cf742_25 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《西宁市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ab07ea0f6f61
原文节选
第四十二条（节选）　违反本条例第二十七条规定，未经批准擅自移植园林树木的，由园林绿化行政主管部门责令赔偿损失，并按照每株五百元以上两千元以下处以罚款；未经批准擅自砍伐园林树木的，由园林绿化行政主管部门责令赔偿损失，并按照每株一千元以上五千元以下处以罚款。
责令事项及前提核对
-/
def check_1afd785b7837_42 : Rule :=
  ⟨"违反本条例第二十七条规定，未经批准擅自移植园林树木的", "由园林绿化行政主管部门责令赔偿损失，并按照每株五百元以上两千元以下处以罚款", .rectify⟩
theorem rule_1afd785b7837_42 (e : Evidence) :
    inspectCase check_1afd785b7837_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_1afd785b7837_42.situation = .yes ∧ e.responseScope check_1afd785b7837_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_1afd785b7837_42.branch e = .yes ∧
    e.record check_1afd785b7837_42.branch check_1afd785b7837_42.response = .yes :=
  documented_iff check_1afd785b7837_42 e
example : tests check_1afd785b7837_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《西宁市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe940a3fbf
原文节选
第二十三条（节选）　城建系统各专业管理部门不按规定移交城建档案的，由建设行政主管部门建议有关主管部门对直接负责的主管人员和其他直接责任人员依法给予行政处分。
处分对象及认定核对
-/
def check_a064dd8dea17_23 : Rule :=
  ⟨"城建系统各专业管理部门不按规定移交城建档案的", "由建设行政主管部门建议有关主管部门对直接负责的主管人员和其他直接责任人员依法给予行政处分", .discipline⟩
theorem rule_a064dd8dea17_23 (e : Evidence) :
    inspectCase check_a064dd8dea17_23 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a064dd8dea17_23.situation = .yes ∧ e.responseScope check_a064dd8dea17_23.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a064dd8dea17_23.branch e = .yes ∧
    e.record check_a064dd8dea17_23.branch check_a064dd8dea17_23.response = .yes :=
  documented_iff check_a064dd8dea17_23 e
example : tests check_a064dd8dea17_23 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西宁市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0b48ae41c71
原文节选
第十六条（节选）　违反本条例规定，在禁止吸烟场所吸烟且不听场所经营者、管理者劝阻的，由本条例第五条规定的有关主管部门按照职责范围责令终止吸烟行为，处以五十元罚款；拒不终止的，处以二百元罚款。
处罚条件及认定核对
-/
def check_6468c4915423_16 : Rule :=
  ⟨"违反本条例规定，在禁止吸烟场所吸烟且不听场所经营者、管理者劝阻的", "由本条例第五条规定的有关主管部门按照职责范围责令终止吸烟行为，处以五十元罚款", .impose⟩
theorem rule_6468c4915423_16 (e : Evidence) :
    inspectCase check_6468c4915423_16 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6468c4915423_16.situation = .yes ∧ e.responseScope check_6468c4915423_16.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6468c4915423_16.branch e = .yes ∧
    e.record check_6468c4915423_16.branch check_6468c4915423_16.response = .yes :=
  documented_iff check_6468c4915423_16 e
example : tests check_6468c4915423_16 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《西宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f404ed9176fe
原文节选
第三十五条（节选）　民政部门工作人员玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的，由主管机关给予处分；构成犯罪的，依法追究刑事责任。
处分对象及认定核对
-/
def check_907ec1880fad_35 : Rule :=
  ⟨"民政部门工作人员玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的", "由主管机关给予处分", .discipline⟩
theorem rule_907ec1880fad_35 (e : Evidence) :
    inspectCase check_907ec1880fad_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_907ec1880fad_35.situation = .yes ∧ e.responseScope check_907ec1880fad_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_907ec1880fad_35.branch e = .yes ∧
    e.record check_907ec1880fad_35.branch check_907ec1880fad_35.response = .yes :=
  documented_iff check_907ec1880fad_35 e
example : tests check_907ec1880fad_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement

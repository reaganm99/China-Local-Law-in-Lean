import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《三亚市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30774dfc1255
原文节选
第三十四条（节选）　本办法规定的由有关部门处理的行政违法行为，根据国务院相对集中行政处罚权的规定已经确定集中由综合行政执法部门处理的，从其规定。
处理依据转引核对
-/
def check_b054d8ec9ad5_34 : Rule :=
  ⟨"本办法规定的由有关部门处理的行政违法行为，根据国务院相对集中行政处罚权的规定已经确定集中由综合行政执法部门处理的", "从其规定", .refer⟩
theorem rule_b054d8ec9ad5_34 (e : Evidence) :
    inspectCase check_b054d8ec9ad5_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b054d8ec9ad5_34.situation = .yes ∧ e.responseScope check_b054d8ec9ad5_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b054d8ec9ad5_34.branch e = .yes ∧
    e.record check_b054d8ec9ad5_34.branch check_b054d8ec9ad5_34.response = .yes :=
  documented_iff check_b054d8ec9ad5_34 e
example : tests check_b054d8ec9ad5_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《三亚市扬尘污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f30774dfc1255
原文节选
第三十六条（节选）　违反本办法其他规定，有关法律、法规规定处罚的，从其规定。
处理依据转引核对
-/
def check_b054d8ec9ad5_36 : Rule :=
  ⟨"违反本办法其他规定，有关法律、法规规定处罚的", "从其规定", .refer⟩
theorem rule_b054d8ec9ad5_36 (e : Evidence) :
    inspectCase check_b054d8ec9ad5_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b054d8ec9ad5_36.situation = .yes ∧ e.responseScope check_b054d8ec9ad5_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b054d8ec9ad5_36.branch e = .yes ∧
    e.record check_b054d8ec9ad5_36.branch check_b054d8ec9ad5_36.response = .yes :=
  documented_iff check_b054d8ec9ad5_36 e
example : tests check_b054d8ec9ad5_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《三亚市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eeed0c8aa43e2
原文节选
第三十四条（节选）　电梯维护保养单位违反本规定第二十二条第六项、第八项和第九项规定，未按照规定更换电梯零部件或者安全保护装置，设置技术障碍影响电梯正常使用，向未依法取得相应许可的单位转包、分包或者变相转包、分包业务的，责令停止违法行为，处一万元以上十万元以下罚款；有违法所得的，没收违法所得。
责令事项及前提核对
-/
def check_c81e1785719e_34 : Rule :=
  ⟨"电梯维护保养单位违反本规定第二十二条第六项、第八项和第九项规定，未按照规定更换电梯零部件或者安全保护装置，设置技术障碍影响电梯正常使用，向未依法取得相应许可的单位转包、分包或者变相转包、分包业务的", "责令停止违法行为，处一万元以上十万元以下罚款", .rectify⟩
theorem rule_c81e1785719e_34 (e : Evidence) :
    inspectCase check_c81e1785719e_34 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c81e1785719e_34.situation = .yes ∧ e.responseScope check_c81e1785719e_34.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c81e1785719e_34.branch e = .yes ∧
    e.record check_c81e1785719e_34.branch check_c81e1785719e_34.response = .yes :=
  documented_iff check_c81e1785719e_34 e
example : tests check_c81e1785719e_34 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《三亚市白鹭公园保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c97b34d11
原文节选
第二十七条（节选）　违反本规定，本规定未设定处罚，相关法律、法规已有处罚规定的，依照其规定处罚。
处理依据转引核对
-/
def check_0ceddbb4cf84_27 : Rule :=
  ⟨"违反本规定，本规定未设定处罚，相关法律、法规已有处罚规定的", "依照其规定处罚", .refer⟩
theorem rule_0ceddbb4cf84_27 (e : Evidence) :
    inspectCase check_0ceddbb4cf84_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0ceddbb4cf84_27.situation = .yes ∧ e.responseScope check_0ceddbb4cf84_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0ceddbb4cf84_27.branch e = .yes ∧
    e.record check_0ceddbb4cf84_27.branch check_0ceddbb4cf84_27.response = .yes :=
  documented_iff check_0ceddbb4cf84_27 e
example : tests check_0ceddbb4cf84_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《三亚市白鹭公园保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c97b34d11
原文节选
第二十八条（节选）　本规定规定由市园林行政管理部门处理的行政违法行为，根据国务院相对集中行政处罚权的规定已经确定集中由市综合行政执法部门处理的，从其规定。
处理依据转引核对
-/
def check_0ceddbb4cf84_28 : Rule :=
  ⟨"本规定规定由市园林行政管理部门处理的行政违法行为，根据国务院相对集中行政处罚权的规定已经确定集中由市综合行政执法部门处理的", "从其规定", .refer⟩
theorem rule_0ceddbb4cf84_28 (e : Evidence) :
    inspectCase check_0ceddbb4cf84_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_0ceddbb4cf84_28.situation = .yes ∧ e.responseScope check_0ceddbb4cf84_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_0ceddbb4cf84_28.branch e = .yes ∧
    e.record check_0ceddbb4cf84_28.branch check_0ceddbb4cf84_28.response = .yes :=
  documented_iff check_0ceddbb4cf84_28 e
example : tests check_0ceddbb4cf84_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《三亚市餐饮业油烟污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31c794e116be
原文节选
第二十七条（节选）　餐饮业经营者超过餐饮业油烟排放标准或者通过逃避监管的方式排放油烟，受到罚款处罚，被责令改正，拒不改正的，依法作出处罚决定的行政机关可以自责令改正之日的次日起，按照原处罚数额按日连续处罚。
责令事项及前提核对
-/
def check_314e030b4cd6_27 : Rule :=
  ⟨"餐饮业经营者超过餐饮业油烟排放标准或者通过逃避监管的方式排放油烟，受到罚款处罚，被责令改正，拒不改正的", "依法作出处罚决定的行政机关可以自责令改正之日的次日起，按照原处罚数额按日连续处罚", .rectify⟩
theorem rule_314e030b4cd6_27 (e : Evidence) :
    inspectCase check_314e030b4cd6_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_314e030b4cd6_27.situation = .yes ∧ e.responseScope check_314e030b4cd6_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_314e030b4cd6_27.branch e = .yes ∧
    e.record check_314e030b4cd6_27.branch check_314e030b4cd6_27.response = .yes :=
  documented_iff check_314e030b4cd6_27 e
example : tests check_314e030b4cd6_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《三亚市餐饮业油烟污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31c794e116be
原文节选
第二十八条（节选）　本办法规定的由有关部门处理的行政违法行为，根据国务院相对集中行政处罚权的规定已经确定集中由综合行政执法部门处理的，从其规定。
处理依据转引核对
-/
def check_314e030b4cd6_28 : Rule :=
  ⟨"本办法规定的由有关部门处理的行政违法行为，根据国务院相对集中行政处罚权的规定已经确定集中由综合行政执法部门处理的", "从其规定", .refer⟩
theorem rule_314e030b4cd6_28 (e : Evidence) :
    inspectCase check_314e030b4cd6_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_314e030b4cd6_28.situation = .yes ∧ e.responseScope check_314e030b4cd6_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_314e030b4cd6_28.branch e = .yes ∧
    e.record check_314e030b4cd6_28.branch check_314e030b4cd6_28.response = .yes :=
  documented_iff check_314e030b4cd6_28 e
example : tests check_314e030b4cd6_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《三亚市餐饮业油烟污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31c794e116be
原文节选
第三十条（节选）　违反本办法其他规定，有关法律、法规规定处罚的，从其规定。
处理依据转引核对
-/
def check_314e030b4cd6_30 : Rule :=
  ⟨"违反本办法其他规定，有关法律、法规规定处罚的", "从其规定", .refer⟩
theorem rule_314e030b4cd6_30 (e : Evidence) :
    inspectCase check_314e030b4cd6_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_314e030b4cd6_30.situation = .yes ∧ e.responseScope check_314e030b4cd6_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_314e030b4cd6_30.branch e = .yes ∧
    e.record check_314e030b4cd6_30.branch check_314e030b4cd6_30.response = .yes :=
  documented_iff check_314e030b4cd6_30 e
example : tests check_314e030b4cd6_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement

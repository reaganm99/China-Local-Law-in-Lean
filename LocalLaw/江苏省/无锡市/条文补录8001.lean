import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《无锡市产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ad879418f
原文节选
第十一条（节选）　除国家另有规定的外，样品应当及时退还。
另有规定例外核对
-/
def check_c211ec5f449d_11 : Rule :=
  ⟨"除", "国家另有规定", "的外，样品应当及时退还", .state, [], false⟩
theorem rule_c211ec5f449d_11 (e : Evidence) :
    review check_c211ec5f449d_11 e = branch check_c211ec5f449d_11 ↔ matched check_c211ec5f449d_11 e :=
  branch_iff check_c211ec5f449d_11 e
example : tests check_c211ec5f449d_11 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《无锡市产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ad879418f
原文节选
第三十条（节选）　法律、行政法规对行使行政处罚权的机关另有规定的，从其规定。
另有规定援引核对
-/
def check_c211ec5f449d_30 : Rule :=
  ⟨"", "法律、行政法规对行使行政处罚权的机关另有规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_c211ec5f449d_30 (e : Evidence) :
    review check_c211ec5f449d_30 e = branch check_c211ec5f449d_30 ↔ matched check_c211ec5f449d_30 e :=
  branch_iff check_c211ec5f449d_30 e
example : tests check_c211ec5f449d_30 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《无锡市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdc7180dcb
原文节选
第四十六条（节选）　违反本条例，法律、法规已有处罚规定的，从其规定。
另有规定援引核对
-/
def check_6678eb062d16_46 : Rule :=
  ⟨"违反本条例，", "法律、法规已有处罚规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_6678eb062d16_46 (e : Evidence) :
    review check_6678eb062d16_46 e = branch check_6678eb062d16_46 ↔ matched check_6678eb062d16_46 e :=
  branch_iff check_6678eb062d16_46 e
example : tests check_6678eb062d16_46 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第十三条（节选）　除法律、行政法规另有规定外，涉企经营许可事项不得作为企业登记的前置条件，有关部门不得以企业登记的经营范围为由，限制其办理涉企经营许可事项或者其他政务服务事项。
另有规定例外核对
-/
def check_fdb5285a6d90_13 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，涉企经营许可事项不得作为企业登记的前置条件，有关部门不得以企业登记的经营范围为由，限制其办理涉企经营许可事项或者其他政务服务事项", .law, [.administrative], false⟩
theorem rule_fdb5285a6d90_13 (e : Evidence) :
    review check_fdb5285a6d90_13 e = branch check_fdb5285a6d90_13 ↔ matched check_fdb5285a6d90_13 e :=
  branch_iff check_fdb5285a6d90_13 e
example : tests check_fdb5285a6d90_13 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第四十五条（节选）　已经实施区域评估的，评估结果应当向社会公开，不再对市场主体提出单独评估要求，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_fdb5285a6d90_45 : Rule :=
  ⟨"已经实施区域评估的，评估结果应当向社会公开，不再对市场主体提出单独评估要求，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_fdb5285a6d90_45 (e : Evidence) :
    review check_fdb5285a6d90_45 e = branch check_fdb5285a6d90_45 ↔ matched check_fdb5285a6d90_45 e :=
  branch_iff check_fdb5285a6d90_45 e
example : tests check_fdb5285a6d90_45 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文节选
第五条（节选）　法律对制定地方性法规的事项另有规定的，从其规定。
另有规定援引核对
-/
def check_277a9dd402aa_5 : Rule :=
  ⟨"", "法律对制定地方性法规的事项另有规定", "的，从其规定", .law, [], true⟩
theorem rule_277a9dd402aa_5 (e : Evidence) :
    review check_277a9dd402aa_5 e = branch check_277a9dd402aa_5 ↔ matched check_277a9dd402aa_5 e :=
  branch_iff check_277a9dd402aa_5 e
example : tests check_277a9dd402aa_5 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《无锡市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329641ca1389
原文节选
第三十三条（节选）　违反本条例规定，有关法律、法规已有处罚规定的，从其规定。
另有规定援引核对
-/
def check_de93a6ce8d7a_33 : Rule :=
  ⟨"违反本条例规定，", "有关法律、法规已有处罚规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_de93a6ce8d7a_33 (e : Evidence) :
    review check_de93a6ce8d7a_33 e = branch check_de93a6ce8d7a_33 ↔ matched check_de93a6ce8d7a_33 e :=
  branch_iff check_de93a6ce8d7a_33 e
example : tests check_de93a6ce8d7a_33 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《无锡市车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657c982c164a7
原文节选
第三十九条（节选）　法律、行政法规另有规定的，依照其规定。
另有规定援引核对
-/
def check_1449a441bb63_39 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的，依照其规定", .law, [.administrative], true⟩
theorem rule_1449a441bb63_39 (e : Evidence) :
    review check_1449a441bb63_39 e = branch check_1449a441bb63_39 ↔ matched check_1449a441bb63_39 e :=
  branch_iff check_1449a441bb63_39 e
example : tests check_1449a441bb63_39 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement

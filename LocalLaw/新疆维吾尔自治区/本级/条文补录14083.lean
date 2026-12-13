import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《新疆维吾尔自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637ed56a102b5
原文节选
第八条（节选）　司法行政部门负责未成年犯、未成年社区矫正对象的教育管理、矫治和安置帮教工作。
指定主体实际经办的核对
-/
def check_6ebf0ceac28a_8 : Rule :=
  ⟨"司法行政部门", "司法行政部门", "负责未成年犯、未成年社区矫正对象的教育管理、矫治和安置帮教工作", .routine⟩
theorem rule_6ebf0ceac28a_8 (e : Evidence) :
    completed check_6ebf0ceac28a_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_6ebf0ceac28a_8.scope = .yes ∧
    e.identity check_6ebf0ceac28a_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_6ebf0ceac28a_8.office check_6ebf0ceac28a_8.task = .yes ∧
    e.recorded check_6ebf0ceac28a_8.office check_6ebf0ceac28a_8.task = .yes ∧ routeCheck check_6ebf0ceac28a_8.route e = .yes :=
  completed_iff check_6ebf0ceac28a_8 e
example : tests check_6ebf0ceac28a_8 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d
原文节选
第四条（节选）　食品小作坊、小餐饮店、小食杂店和食品摊贩混业经营的，由自治区市场监督管理部门按照最高食品安全风险等级，结合经营食品品种主次确定经营类型。
指定主体实际经办的核对
-/
def check_60dd0b435128_4 : Rule :=
  ⟨"食品小作坊、小餐饮店、小食杂店和食品摊贩混业经营的，由", "自治区市场监督管理部门", "按照最高食品安全风险等级，结合经营食品品种主次确定经营类型", .routine⟩
theorem rule_60dd0b435128_4 (e : Evidence) :
    completed check_60dd0b435128_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_60dd0b435128_4.scope = .yes ∧
    e.identity check_60dd0b435128_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_60dd0b435128_4.office check_60dd0b435128_4.task = .yes ∧
    e.recorded check_60dd0b435128_4.office check_60dd0b435128_4.task = .yes ∧ routeCheck check_60dd0b435128_4.route e = .yes :=
  completed_iff check_60dd0b435128_4 e
example : tests check_60dd0b435128_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d
原文节选
第二十九条（节选）　县（市、区）人民政府和乡（镇）人民政府、街道办事处按照方便群众生活、合理布局的原则，划定食品摊贩经营场所、区域或者指定经营地点，确定经营时段供食品摊贩从事经营，并向社会公布。
指定主体实际经办的核对
-/
def check_60dd0b435128_29 : Rule :=
  ⟨"县（市、区）人民政府和乡（镇）人民政府、街道办事处", "县（市、区）人民政府和乡（镇）人民政府、街道办事处", "按照方便群众生活、合理布局的原则，划定食品摊贩经营场所、区域或者指定经营地点，确定经营时段供食品摊贩从事经营，并向社会公布", .routine⟩
theorem rule_60dd0b435128_29 (e : Evidence) :
    completed check_60dd0b435128_29 e = true ↔ e.sameMatter = true ∧ e.conditions check_60dd0b435128_29.scope = .yes ∧
    e.identity check_60dd0b435128_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_60dd0b435128_29.office check_60dd0b435128_29.task = .yes ∧
    e.recorded check_60dd0b435128_29.office check_60dd0b435128_29.task = .yes ∧ routeCheck check_60dd0b435128_29.route e = .yes :=
  completed_iff check_60dd0b435128_29 e
example : tests check_60dd0b435128_29 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d
原文节选
第五十二条（节选）　中小学生托餐（小饭桌）场所、社区老年人日间照料餐厅等餐饮服务业的监督管理参照本条例执行，由自治区市场监督管理部门制定具体措施。
指定主体实际经办的核对
-/
def check_60dd0b435128_52 : Rule :=
  ⟨"中小学生托餐（小饭桌）场所、社区老年人日间照料餐厅等餐饮服务业的监督管理参照本条例执行，由", "自治区市场监督管理部门", "制定具体措施", .routine⟩
theorem rule_60dd0b435128_52 (e : Evidence) :
    completed check_60dd0b435128_52 e = true ↔ e.sameMatter = true ∧ e.conditions check_60dd0b435128_52.scope = .yes ∧
    e.identity check_60dd0b435128_52.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_60dd0b435128_52.office check_60dd0b435128_52.task = .yes ∧
    e.recorded check_60dd0b435128_52.office check_60dd0b435128_52.task = .yes ∧ routeCheck check_60dd0b435128_52.route e = .yes :=
  completed_iff check_60dd0b435128_52 e
example : tests check_60dd0b435128_52 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第五条（节选）　自治区人民政府交通运输主管部门主管全区高速公路工作，自治区公路事业发展机构（以下称高速公路管理机构）负责对高速公路养护、运营、服务等工作的监督管理，自治区交通运输综合行政执法机构负责高速公路行政执法工作。
指定主体实际经办的核对
-/
def check_da3c012ad40b_5 : Rule :=
  ⟨"自治区人民政府交通运输主管部门", "自治区人民政府交通运输主管部门", "主管全区高速公路工作，自治区公路事业发展机构（以下称高速公路管理机构）负责对高速公路养护、运营、服务等工作的监督管理，自治区交通运输综合行政执法机构负责高速公路行政执法工作", .routine⟩
theorem rule_da3c012ad40b_5 (e : Evidence) :
    completed check_da3c012ad40b_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_da3c012ad40b_5.scope = .yes ∧
    e.identity check_da3c012ad40b_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_da3c012ad40b_5.office check_da3c012ad40b_5.task = .yes ∧
    e.recorded check_da3c012ad40b_5.office check_da3c012ad40b_5.task = .yes ∧ routeCheck check_da3c012ad40b_5.route e = .yes :=
  completed_iff check_da3c012ad40b_5 e
example : tests check_da3c012ad40b_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第七条（节选）　高速公路经营者依法享有高速公路收费权、广告经营权和服务设施经营权，所得收益主要用于高速公路债务偿还、养护管理、运营服务等相关工作。
指定主体实际经办的核对
-/
def check_da3c012ad40b_7 : Rule :=
  ⟨"高速公路经营者", "高速公路经营者", "依法享有高速公路收费权、广告经营权和服务设施经营权，所得收益主要用于高速公路债务偿还、养护管理、运营服务等相关工作", .routine⟩
theorem rule_da3c012ad40b_7 (e : Evidence) :
    completed check_da3c012ad40b_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_da3c012ad40b_7.scope = .yes ∧
    e.identity check_da3c012ad40b_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_da3c012ad40b_7.office check_da3c012ad40b_7.task = .yes ∧
    e.recorded check_da3c012ad40b_7.office check_da3c012ad40b_7.task = .yes ∧ routeCheck check_da3c012ad40b_7.route e = .yes :=
  completed_iff check_da3c012ad40b_7 e
example : tests check_da3c012ad40b_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第八条（节选）　自治区人民政府交通运输主管部门会同有关部门，建立健全高速公路建设、养护、运营、使用、管理和服务等领域的信用管理机制，按照国家和自治区有关规定实施守信激励、失信惩戒和信用修复。
指定主体共同办理的核对
-/
def check_da3c012ad40b_8 : Rule :=
  ⟨"自治区人民政府交通运输主管部门", "自治区人民政府交通运输主管部门", "会同有关部门，建立健全高速公路建设、养护、运营、使用、管理和服务等领域的信用管理机制，按照国家和自治区有关规定实施守信激励、失信惩戒和信用修复", .coordination⟩
theorem rule_da3c012ad40b_8 (e : Evidence) :
    completed check_da3c012ad40b_8 e = true ↔ e.sameMatter = true ∧ e.conditions check_da3c012ad40b_8.scope = .yes ∧
    e.identity check_da3c012ad40b_8.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_da3c012ad40b_8.office check_da3c012ad40b_8.task = .yes ∧
    e.recorded check_da3c012ad40b_8.office check_da3c012ad40b_8.task = .yes ∧ routeCheck check_da3c012ad40b_8.route e = .yes :=
  completed_iff check_da3c012ad40b_8 e
example : tests check_da3c012ad40b_8 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第十二条（节选）　鼓励国内外经济组织依法投资高速公路项目。
指定主体实际经办的核对
-/
def check_da3c012ad40b_12 : Rule :=
  ⟨"鼓励国内外经济组织", "鼓励国内外经济组织", "依法投资高速公路项目", .routine⟩
theorem rule_da3c012ad40b_12 (e : Evidence) :
    completed check_da3c012ad40b_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_da3c012ad40b_12.scope = .yes ∧
    e.identity check_da3c012ad40b_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_da3c012ad40b_12.office check_da3c012ad40b_12.task = .yes ∧
    e.recorded check_da3c012ad40b_12.office check_da3c012ad40b_12.task = .yes ∧ routeCheck check_da3c012ad40b_12.route e = .yes :=
  completed_iff check_da3c012ad40b_12 e
example : tests check_da3c012ad40b_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第二十四条（节选）　收费高速公路联网方案、收费流程、车辆通行费统一结算和管理、清分结算服务费用分担等规范，由自治区人民政府交通运输主管部门组织制定并监督实施。
指定主体实际经办的核对
-/
def check_da3c012ad40b_24 : Rule :=
  ⟨"收费高速公路联网方案、收费流程、车辆通行费统一结算和管理、清分结算服务费用分担等规范，由", "自治区人民政府交通运输主管部门", "组织制定并监督实施", .routine⟩
theorem rule_da3c012ad40b_24 (e : Evidence) :
    completed check_da3c012ad40b_24 e = true ↔ e.sameMatter = true ∧ e.conditions check_da3c012ad40b_24.scope = .yes ∧
    e.identity check_da3c012ad40b_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_da3c012ad40b_24.office check_da3c012ad40b_24.task = .yes ∧
    e.recorded check_da3c012ad40b_24.office check_da3c012ad40b_24.task = .yes ∧ routeCheck check_da3c012ad40b_24.route e = .yes :=
  completed_iff check_da3c012ad40b_24 e
example : tests check_da3c012ad40b_24 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第四十六条（节选）　具体办法由自治区人民政府交通运输主管部门会同有关部门制定。
指定主体共同办理的核对
-/
def check_da3c012ad40b_46 : Rule :=
  ⟨"具体办法由", "自治区人民政府交通运输主管部门", "会同有关部门制定", .coordination⟩
theorem rule_da3c012ad40b_46 (e : Evidence) :
    completed check_da3c012ad40b_46 e = true ↔ e.sameMatter = true ∧ e.conditions check_da3c012ad40b_46.scope = .yes ∧
    e.identity check_da3c012ad40b_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_da3c012ad40b_46.office check_da3c012ad40b_46.task = .yes ∧
    e.recorded check_da3c012ad40b_46.office check_da3c012ad40b_46.task = .yes ∧ routeCheck check_da3c012ad40b_46.route e = .yes :=
  completed_iff check_da3c012ad40b_46 e
example : tests check_da3c012ad40b_46 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第四十九条（节选）　自治区交通运输综合行政执法机构与周边省（自治区）相应机构建立超限超载运输治理跨区域协作机制，推动设置联合执法站点，统一执法标准，实施联合执法。
指定主体实际经办的核对
-/
def check_da3c012ad40b_49 : Rule :=
  ⟨"自治区交通运输综合行政执法机构与周边省（自治区）相应机构", "自治区交通运输综合行政执法机构与周边省（自治区）相应机构", "建立超限超载运输治理跨区域协作机制，推动设置联合执法站点，统一执法标准，实施联合执法", .routine⟩
theorem rule_da3c012ad40b_49 (e : Evidence) :
    completed check_da3c012ad40b_49 e = true ↔ e.sameMatter = true ∧ e.conditions check_da3c012ad40b_49.scope = .yes ∧
    e.identity check_da3c012ad40b_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_da3c012ad40b_49.office check_da3c012ad40b_49.task = .yes ∧
    e.recorded check_da3c012ad40b_49.office check_da3c012ad40b_49.task = .yes ∧ routeCheck check_da3c012ad40b_49.route e = .yes :=
  completed_iff check_da3c012ad40b_49 e
example : tests check_da3c012ad40b_49 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

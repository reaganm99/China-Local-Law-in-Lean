import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《宁夏回族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d
原文节选
第五条（节选）　自治区人民政府交通运输主管部门主管全区道路运输管理工作。
指定主体实际经办的核对
-/
def check_3e211e1dfab8_5 : Rule :=
  ⟨"自治区人民政府交通运输主管部门", "自治区人民政府交通运输主管部门", "主管全区道路运输管理工作", .routine⟩
theorem rule_3e211e1dfab8_5 (e : Evidence) :
    completed check_3e211e1dfab8_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_3e211e1dfab8_5.scope = .yes ∧
    e.identity check_3e211e1dfab8_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_3e211e1dfab8_5.office check_3e211e1dfab8_5.task = .yes ∧
    e.recorded check_3e211e1dfab8_5.office check_3e211e1dfab8_5.task = .yes ∧ routeCheck check_3e211e1dfab8_5.route e = .yes :=
  completed_iff check_3e211e1dfab8_5 e
example : tests check_3e211e1dfab8_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa
原文节选
第三十三条（节选）　提供邮政普遍服务的营业场所和邮件处理场所建设用地，由所在地人民政府纳入土地利用总体规划，按照城市基础设施和公益事业用地依法划拨，经当地人民政府批准，免征城市基础设施配套费。
指定主体实际经办的核对
-/
def check_4014c059d9c5_33 : Rule :=
  ⟨"提供邮政普遍服务的营业场所和邮件处理场所建设用地，由", "所在地人民政府", "纳入土地利用总体规划，按照城市基础设施和公益事业用地依法划拨，经当地人民政府批准，免征城市基础设施配套费", .routine⟩
theorem rule_4014c059d9c5_33 (e : Evidence) :
    completed check_4014c059d9c5_33 e = true ↔ e.sameMatter = true ∧ e.conditions check_4014c059d9c5_33.scope = .yes ∧
    e.identity check_4014c059d9c5_33.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4014c059d9c5_33.office check_4014c059d9c5_33.task = .yes ∧
    e.recorded check_4014c059d9c5_33.office check_4014c059d9c5_33.task = .yes ∧ routeCheck check_4014c059d9c5_33.route e = .yes :=
  completed_iff check_4014c059d9c5_33 e
example : tests check_4014c059d9c5_33 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6f51870dd3
原文节选
第二十六条（节选）　沙化耕地的具体范围由自治区人民政府组织林业草原、自然资源、农业农村、生态环境等有关部门确定。
指定主体实际经办的核对
-/
def check_e821804081ee_26 : Rule :=
  ⟨"沙化耕地的具体范围由", "自治区人民政府", "组织林业草原、自然资源、农业农村、生态环境等有关部门确定", .routine⟩
theorem rule_e821804081ee_26 (e : Evidence) :
    completed check_e821804081ee_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_e821804081ee_26.scope = .yes ∧
    e.identity check_e821804081ee_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e821804081ee_26.office check_e821804081ee_26.task = .yes ∧
    e.recorded check_e821804081ee_26.office check_e821804081ee_26.task = .yes ∧ routeCheck check_e821804081ee_26.route e = .yes :=
  completed_iff check_e821804081ee_26 e
example : tests check_e821804081ee_26 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284442b003b3
原文节选
第七条（节选）　地震工作主管部门负责专用地震监测台网和强震动监测数据的归集、使用管理。
指定主体实际经办的核对
-/
def check_32d46db29ecb_7 : Rule :=
  ⟨"地震工作主管部门", "地震工作主管部门", "负责专用地震监测台网和强震动监测数据的归集、使用管理", .routine⟩
theorem rule_32d46db29ecb_7 (e : Evidence) :
    completed check_32d46db29ecb_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_32d46db29ecb_7.scope = .yes ∧
    e.identity check_32d46db29ecb_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_32d46db29ecb_7.office check_32d46db29ecb_7.task = .yes ∧
    e.recorded check_32d46db29ecb_7.office check_32d46db29ecb_7.task = .yes ∧ routeCheck check_32d46db29ecb_7.route e = .yes :=
  completed_iff check_32d46db29ecb_7 e
example : tests check_32d46db29ecb_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284442b003b3
原文节选
第二十五条（节选）　自治区鼓励组织开展地震活动断层探测和制定地震小区划图。
指定主体实际经办的核对
-/
def check_32d46db29ecb_25 : Rule :=
  ⟨"自治区鼓励组织", "自治区鼓励组织", "开展地震活动断层探测和制定地震小区划图", .routine⟩
theorem rule_32d46db29ecb_25 (e : Evidence) :
    completed check_32d46db29ecb_25 e = true ↔ e.sameMatter = true ∧ e.conditions check_32d46db29ecb_25.scope = .yes ∧
    e.identity check_32d46db29ecb_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_32d46db29ecb_25.office check_32d46db29ecb_25.task = .yes ∧
    e.recorded check_32d46db29ecb_25.office check_32d46db29ecb_25.task = .yes ∧ routeCheck check_32d46db29ecb_25.route e = .yes :=
  completed_iff check_32d46db29ecb_25 e
example : tests check_32d46db29ecb_25 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016795aabe611cb2
原文节选
第五条（节选）　自治区人民代表大会财政经济委员会对自治区本级预算草案初步方案及上一年预算执行情况、自治区本级预算调整初步方案和自治区本级决算草案进行初步审查，提出初步审查意见。
指定主体实际经办的核对
-/
def check_8df3b1e7bbc7_5 : Rule :=
  ⟨"自治区人民代表大会财政经济委员会", "自治区人民代表大会财政经济委员会", "对自治区本级预算草案初步方案及上一年预算执行情况、自治区本级预算调整初步方案和自治区本级决算草案进行初步审查，提出初步审查意见", .routine⟩
theorem rule_8df3b1e7bbc7_5 (e : Evidence) :
    completed check_8df3b1e7bbc7_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_8df3b1e7bbc7_5.scope = .yes ∧
    e.identity check_8df3b1e7bbc7_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8df3b1e7bbc7_5.office check_8df3b1e7bbc7_5.task = .yes ∧
    e.recorded check_8df3b1e7bbc7_5.office check_8df3b1e7bbc7_5.task = .yes ∧ routeCheck check_8df3b1e7bbc7_5.route e = .yes :=
  completed_iff check_8df3b1e7bbc7_5 e
example : tests check_8df3b1e7bbc7_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016795aabe611cb2
原文节选
第十二条（节选）　县级以上各级人民政府预算由本级人民代表大会审查和批准。
指定主体实际经办的核对
-/
def check_8df3b1e7bbc7_12 : Rule :=
  ⟨"县级以上各级人民政府预算由", "本级人民代表大会", "审查和批准", .routine⟩
theorem rule_8df3b1e7bbc7_12 (e : Evidence) :
    completed check_8df3b1e7bbc7_12 e = true ↔ e.sameMatter = true ∧ e.conditions check_8df3b1e7bbc7_12.scope = .yes ∧
    e.identity check_8df3b1e7bbc7_12.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8df3b1e7bbc7_12.office check_8df3b1e7bbc7_12.task = .yes ∧
    e.recorded check_8df3b1e7bbc7_12.office check_8df3b1e7bbc7_12.task = .yes ∧ routeCheck check_8df3b1e7bbc7_12.route e = .yes :=
  completed_iff check_8df3b1e7bbc7_12 e
example : tests check_8df3b1e7bbc7_12 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区预防接种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5db1406a9
原文节选
第二十五条（节选）　预防接种异常反应具体补偿办法由自治区人民政府制定。
指定主体实际经办的核对
-/
def check_e7c441122edf_25 : Rule :=
  ⟨"预防接种异常反应具体补偿办法由", "自治区人民政府", "制定", .routine⟩
theorem rule_e7c441122edf_25 (e : Evidence) :
    completed check_e7c441122edf_25 e = true ↔ e.sameMatter = true ∧ e.conditions check_e7c441122edf_25.scope = .yes ∧
    e.identity check_e7c441122edf_25.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e7c441122edf_25.office check_e7c441122edf_25.task = .yes ∧
    e.recorded check_e7c441122edf_25.office check_e7c441122edf_25.task = .yes ∧ routeCheck check_e7c441122edf_25.route e = .yes :=
  completed_iff check_e7c441122edf_25 e
example : tests check_e7c441122edf_25 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《宁夏回族自治区食品生产加工小作坊小经营店和食品小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5f0f910912
原文节选
第九条（节选）　具体登记和备案管理办法由自治区人民政府制定。
指定主体实际经办的核对
-/
def check_a1ca83c44c25_9 : Rule :=
  ⟨"具体登记和备案管理办法由", "自治区人民政府", "制定", .routine⟩
theorem rule_a1ca83c44c25_9 (e : Evidence) :
    completed check_a1ca83c44c25_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_a1ca83c44c25_9.scope = .yes ∧
    e.identity check_a1ca83c44c25_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a1ca83c44c25_9.office check_a1ca83c44c25_9.task = .yes ∧
    e.recorded check_a1ca83c44c25_9.office check_a1ca83c44c25_9.task = .yes ∧ routeCheck check_a1ca83c44c25_9.route e = .yes :=
  completed_iff check_a1ca83c44c25_9 e
example : tests check_a1ca83c44c25_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

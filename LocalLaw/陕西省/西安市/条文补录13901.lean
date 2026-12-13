import LocalLaw.NamedOffices

/- 明示经办主体及事项的局部核对。共同条件和例外须先确认。列明多个机关时按原文整体核实分工。
批准、决定和协同办理分支还须分别核对实际结果或参与。其余事项依完整原文核对办理记录。
本组不推定专属职权、替代授权或办理结果的法律效力。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.NamedOffices

/- 《西安市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863a953300f65
原文节选
第五条（节选）　区县文物行政部门对本辖区内的不可移动文物保护实施监督管理。
指定主体实际经办的核对
-/
def check_01dfc3440344_5 : Rule :=
  ⟨"区县文物行政部门", "区县文物行政部门", "对本辖区内的不可移动文物保护实施监督管理", .routine⟩
theorem rule_01dfc3440344_5 (e : Evidence) :
    completed check_01dfc3440344_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_01dfc3440344_5.scope = .yes ∧
    e.identity check_01dfc3440344_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_01dfc3440344_5.office check_01dfc3440344_5.task = .yes ∧
    e.recorded check_01dfc3440344_5.office check_01dfc3440344_5.task = .yes ∧ routeCheck check_01dfc3440344_5.route e = .yes :=
  completed_iff check_01dfc3440344_5 e
example : tests check_01dfc3440344_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西安市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf3943a55
原文节选
第五条（节选）　学校依法负有对学生进行安全教育、管理和保护的责任。
指定主体实际经办的核对
-/
def check_143a44566586_5 : Rule :=
  ⟨"学校", "学校", "依法负有对学生进行安全教育、管理和保护的责任", .routine⟩
theorem rule_143a44566586_5 (e : Evidence) :
    completed check_143a44566586_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_143a44566586_5.scope = .yes ∧
    e.identity check_143a44566586_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_143a44566586_5.office check_143a44566586_5.task = .yes ∧
    e.recorded check_143a44566586_5.office check_143a44566586_5.task = .yes ∧ routeCheck check_143a44566586_5.route e = .yes :=
  completed_iff check_143a44566586_5 e
example : tests check_143a44566586_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西安市中等职业技术教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f1cf4092a00
原文节选
第九条（节选）　市、区县人民政府对在中等职业教育中做出显著成绩和重大贡献的单位、团体、个人，给予表彰奖励。
指定主体实际经办的核对
-/
def check_ab9b3469abc2_9 : Rule :=
  ⟨"市、区县人民政府", "市、区县人民政府", "对在中等职业教育中做出显著成绩和重大贡献的单位、团体、个人，给予表彰奖励", .routine⟩
theorem rule_ab9b3469abc2_9 (e : Evidence) :
    completed check_ab9b3469abc2_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_ab9b3469abc2_9.scope = .yes ∧
    e.identity check_ab9b3469abc2_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ab9b3469abc2_9.office check_ab9b3469abc2_9.task = .yes ∧
    e.recorded check_ab9b3469abc2_9.office check_ab9b3469abc2_9.task = .yes ∧ routeCheck check_ab9b3469abc2_9.route e = .yes :=
  completed_iff check_ab9b3469abc2_9 e
example : tests check_ab9b3469abc2_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文节选
第六条（节选）　开发区管理委员会根据市城市管理部门的委托，负责本开发区范围内公园的监督管理工作。
指定主体实际经办的核对
-/
def check_429505fb179b_6 : Rule :=
  ⟨"开发区管理委员会", "开发区管理委员会", "根据市城市管理部门的委托，负责本开发区范围内公园的监督管理工作", .routine⟩
theorem rule_429505fb179b_6 (e : Evidence) :
    completed check_429505fb179b_6 e = true ↔ e.sameMatter = true ∧ e.conditions check_429505fb179b_6.scope = .yes ∧
    e.identity check_429505fb179b_6.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_429505fb179b_6.office check_429505fb179b_6.task = .yes ∧
    e.recorded check_429505fb179b_6.office check_429505fb179b_6.task = .yes ∧ routeCheck check_429505fb179b_6.route e = .yes :=
  completed_iff check_429505fb179b_6 e
example : tests check_429505fb179b_6 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第七十五条（节选）　开发区管理委员会依照市人民政府授权，比照区县人民政府职责，负责开发区范围内的养老服务及其监督管理工作。
指定主体实际经办的核对
-/
def check_9d9c457ca49c_75 : Rule :=
  ⟨"开发区管理委员会", "开发区管理委员会", "依照市人民政府授权，比照区县人民政府职责，负责开发区范围内的养老服务及其监督管理工作", .routine⟩
theorem rule_9d9c457ca49c_75 (e : Evidence) :
    completed check_9d9c457ca49c_75 e = true ↔ e.sameMatter = true ∧ e.conditions check_9d9c457ca49c_75.scope = .yes ∧
    e.identity check_9d9c457ca49c_75.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9d9c457ca49c_75.office check_9d9c457ca49c_75.task = .yes ∧
    e.recorded check_9d9c457ca49c_75.office check_9d9c457ca49c_75.task = .yes ∧ routeCheck check_9d9c457ca49c_75.route e = .yes :=
  completed_iff check_9d9c457ca49c_75 e
example : tests check_9d9c457ca49c_75 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西安市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283
原文节选
第四十六条（节选）　营运站具体管理办法由市人民政府制定。
指定主体实际经办的核对
-/
def check_64a2967834fa_46 : Rule :=
  ⟨"营运站具体管理办法由", "市人民政府", "制定", .routine⟩
theorem rule_64a2967834fa_46 (e : Evidence) :
    completed check_64a2967834fa_46 e = true ↔ e.sameMatter = true ∧ e.conditions check_64a2967834fa_46.scope = .yes ∧
    e.identity check_64a2967834fa_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_64a2967834fa_46.office check_64a2967834fa_46.task = .yes ∧
    e.recorded check_64a2967834fa_46.office check_64a2967834fa_46.task = .yes ∧ routeCheck check_64a2967834fa_46.route e = .yes :=
  completed_iff check_64a2967834fa_46 e
example : tests check_64a2967834fa_46 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西安市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860bb8e4aa3e61
原文节选
第三十六条（节选）　开发区管理委员会依照市人民政府授权，比照区县人民政府职责，负责开发区范围内反餐饮浪费工作。
指定主体实际经办的核对
-/
def check_c8d13dc5f9ba_36 : Rule :=
  ⟨"开发区管理委员会", "开发区管理委员会", "依照市人民政府授权，比照区县人民政府职责，负责开发区范围内反餐饮浪费工作", .routine⟩
theorem rule_c8d13dc5f9ba_36 (e : Evidence) :
    completed check_c8d13dc5f9ba_36 e = true ↔ e.sameMatter = true ∧ e.conditions check_c8d13dc5f9ba_36.scope = .yes ∧
    e.identity check_c8d13dc5f9ba_36.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_c8d13dc5f9ba_36.office check_c8d13dc5f9ba_36.task = .yes ∧
    e.recorded check_c8d13dc5f9ba_36.office check_c8d13dc5f9ba_36.task = .yes ∧ routeCheck check_c8d13dc5f9ba_36.route e = .yes :=
  completed_iff check_c8d13dc5f9ba_36 e
example : tests check_c8d13dc5f9ba_36 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西安市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b017fda6c76b22263
原文节选
第七条（节选）　市、区、县档案行政管理部门对城乡建设档案业务工作进行监督指导。
指定主体实际经办的核对
-/
def check_9c186aef0df5_7 : Rule :=
  ⟨"市、区、县档案行政管理部门", "市、区、县档案行政管理部门", "对城乡建设档案业务工作进行监督指导", .routine⟩
theorem rule_9c186aef0df5_7 (e : Evidence) :
    completed check_9c186aef0df5_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_9c186aef0df5_7.scope = .yes ∧
    e.identity check_9c186aef0df5_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9c186aef0df5_7.office check_9c186aef0df5_7.task = .yes ∧
    e.recorded check_9c186aef0df5_7.office check_9c186aef0df5_7.task = .yes ∧ routeCheck check_9c186aef0df5_7.route e = .yes :=
  completed_iff check_9c186aef0df5_7 e
example : tests check_9c186aef0df5_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西安市城乡建设档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b017fda6c76b22263
原文节选
第二十六条（节选）　停建、缓建工程的档案材料暂由建设单位保管。
指定主体实际经办的核对
-/
def check_9c186aef0df5_26 : Rule :=
  ⟨"停建、缓建工程的档案材料暂由", "建设单位", "保管", .routine⟩
theorem rule_9c186aef0df5_26 (e : Evidence) :
    completed check_9c186aef0df5_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_9c186aef0df5_26.scope = .yes ∧
    e.identity check_9c186aef0df5_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9c186aef0df5_26.office check_9c186aef0df5_26.task = .yes ∧
    e.recorded check_9c186aef0df5_26.office check_9c186aef0df5_26.task = .yes ∧ routeCheck check_9c186aef0df5_26.route e = .yes :=
  completed_iff check_9c186aef0df5_26 e
example : tests check_9c186aef0df5_26 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西安市城市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79d566f8545c
原文节选
第三十九条（节选）　开发区管理委员会依照市人民政府授权，比照区县人民政府职责，负责辖区内综合管廊的建设管理。
指定主体实际经办的核对
-/
def check_917b78c19c03_39 : Rule :=
  ⟨"开发区管理委员会", "开发区管理委员会", "依照市人民政府授权，比照区县人民政府职责，负责辖区内综合管廊的建设管理", .routine⟩
theorem rule_917b78c19c03_39 (e : Evidence) :
    completed check_917b78c19c03_39 e = true ↔ e.sameMatter = true ∧ e.conditions check_917b78c19c03_39.scope = .yes ∧
    e.identity check_917b78c19c03_39.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_917b78c19c03_39.office check_917b78c19c03_39.task = .yes ∧
    e.recorded check_917b78c19c03_39.office check_917b78c19c03_39.task = .yes ∧ routeCheck check_917b78c19c03_39.route e = .yes :=
  completed_iff check_917b78c19c03_39 e
example : tests check_917b78c19c03_39 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西安市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863d5025e1041
原文节选
第四条（节选）　城管执法实行市人民政府统一领导、分级负责的体制。
指定主体实际经办的核对
-/
def check_48651fa8bb4e_4 : Rule :=
  ⟨"城管执法实行市人民政府", "城管执法实行市人民政府", "统一领导、分级负责的体制", .routine⟩
theorem rule_48651fa8bb4e_4 (e : Evidence) :
    completed check_48651fa8bb4e_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_48651fa8bb4e_4.scope = .yes ∧
    e.identity check_48651fa8bb4e_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_48651fa8bb4e_4.office check_48651fa8bb4e_4.task = .yes ∧
    e.recorded check_48651fa8bb4e_4.office check_48651fa8bb4e_4.task = .yes ∧ routeCheck check_48651fa8bb4e_4.route e = .yes :=
  completed_iff check_48651fa8bb4e_4 e
example : tests check_48651fa8bb4e_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西安市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f795154214554
原文节选
第四十八条（节选）　城市轨道交通建设、经营单位依法承担城市轨道交通建设、运营安全责任，设置专门安全生产管理机构，确保安全生产和运营。
指定主体实际经办的核对
-/
def check_8b2372de0ece_48 : Rule :=
  ⟨"城市轨道交通建设、经营单位", "城市轨道交通建设、经营单位", "依法承担城市轨道交通建设、运营安全责任，设置专门安全生产管理机构，确保安全生产和运营", .routine⟩
theorem rule_8b2372de0ece_48 (e : Evidence) :
    completed check_8b2372de0ece_48 e = true ↔ e.sameMatter = true ∧ e.conditions check_8b2372de0ece_48.scope = .yes ∧
    e.identity check_8b2372de0ece_48.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8b2372de0ece_48.office check_8b2372de0ece_48.task = .yes ∧
    e.recorded check_8b2372de0ece_48.office check_8b2372de0ece_48.task = .yes ∧ routeCheck check_8b2372de0ece_48.route e = .yes :=
  completed_iff check_8b2372de0ece_48 e
example : tests check_8b2372de0ece_48 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西安市外商投资企业和私人投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ae6e21a1
原文节选
第十三条（节选）　企业工会监督企业对劳动管理、劳动保护、社会保障、女职工特殊利益保护等法律、法规的遵守和执行。
指定主体实际经办的核对
-/
def check_8c883f548e4a_13 : Rule :=
  ⟨"企业工会", "企业工会", "监督企业对劳动管理、劳动保护、社会保障、女职工特殊利益保护等法律、法规的遵守和执行", .routine⟩
theorem rule_8c883f548e4a_13 (e : Evidence) :
    completed check_8c883f548e4a_13 e = true ↔ e.sameMatter = true ∧ e.conditions check_8c883f548e4a_13.scope = .yes ∧
    e.identity check_8c883f548e4a_13.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_8c883f548e4a_13.office check_8c883f548e4a_13.task = .yes ∧
    e.recorded check_8c883f548e4a_13.office check_8c883f548e4a_13.task = .yes ∧ routeCheck check_8c883f548e4a_13.route e = .yes :=
  completed_iff check_8c883f548e4a_13 e
example : tests check_8c883f548e4a_13 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文节选
第五条（节选）　生态环境主管部门对本辖区的大气污染防治实施统一监督管理。
指定主体实际经办的核对
-/
def check_cb6296618fdc_5 : Rule :=
  ⟨"生态环境主管部门", "生态环境主管部门", "对本辖区的大气污染防治实施统一监督管理", .routine⟩
theorem rule_cb6296618fdc_5 (e : Evidence) :
    completed check_cb6296618fdc_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_cb6296618fdc_5.scope = .yes ∧
    e.identity check_cb6296618fdc_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_cb6296618fdc_5.office check_cb6296618fdc_5.task = .yes ∧
    e.recorded check_cb6296618fdc_5.office check_cb6296618fdc_5.task = .yes ∧ routeCheck check_cb6296618fdc_5.route e = .yes :=
  completed_iff check_cb6296618fdc_5 e
example : tests check_cb6296618fdc_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西安市工业节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb92018359fee54f40f6
原文节选
第二十九条（节选）　工业信息行政部门会同有关部门综合运用价格、财税、金融等政策，以及用能权、碳排放权等市场化交易机制，推动工业企业节能技术改造，实现高质量发展。
指定主体共同办理的核对
-/
def check_a705fd01a9b7_29 : Rule :=
  ⟨"工业信息行政部门", "工业信息行政部门", "会同有关部门综合运用价格、财税、金融等政策，以及用能权、碳排放权等市场化交易机制，推动工业企业节能技术改造，实现高质量发展", .coordination⟩
theorem rule_a705fd01a9b7_29 (e : Evidence) :
    completed check_a705fd01a9b7_29 e = true ↔ e.sameMatter = true ∧ e.conditions check_a705fd01a9b7_29.scope = .yes ∧
    e.identity check_a705fd01a9b7_29.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a705fd01a9b7_29.office check_a705fd01a9b7_29.task = .yes ∧
    e.recorded check_a705fd01a9b7_29.office check_a705fd01a9b7_29.task = .yes ∧ routeCheck check_a705fd01a9b7_29.route e = .yes :=
  completed_iff check_a705fd01a9b7_29 e
example : tests check_a705fd01a9b7_29 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《西安市工业节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb92018359fee54f40f6
原文节选
第四十九条（节选）　开发区管理委员会依照市人民政府授权，比照区县人民政府职责，负责开发区范围内的工业节能监督管理工作。
指定主体实际经办的核对
-/
def check_a705fd01a9b7_49 : Rule :=
  ⟨"开发区管理委员会", "开发区管理委员会", "依照市人民政府授权，比照区县人民政府职责，负责开发区范围内的工业节能监督管理工作", .routine⟩
theorem rule_a705fd01a9b7_49 (e : Evidence) :
    completed check_a705fd01a9b7_49 e = true ↔ e.sameMatter = true ∧ e.conditions check_a705fd01a9b7_49.scope = .yes ∧
    e.identity check_a705fd01a9b7_49.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_a705fd01a9b7_49.office check_a705fd01a9b7_49.task = .yes ∧
    e.recorded check_a705fd01a9b7_49.office check_a705fd01a9b7_49.task = .yes ∧ routeCheck check_a705fd01a9b7_49.route e = .yes :=
  completed_iff check_a705fd01a9b7_49 e
example : tests check_a705fd01a9b7_49 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文节选
第五十一条（节选）　住房建设行政主管部门对建筑装饰装修企业资质情况和市场行为实施动态监管，相关信息记入信用信息共享平台。
指定主体实际经办的核对
-/
def check_f4013dba9c85_51 : Rule :=
  ⟨"住房建设行政主管部门", "住房建设行政主管部门", "对建筑装饰装修企业资质情况和市场行为实施动态监管，相关信息记入信用信息共享平台", .routine⟩
theorem rule_f4013dba9c85_51 (e : Evidence) :
    completed check_f4013dba9c85_51 e = true ↔ e.sameMatter = true ∧ e.conditions check_f4013dba9c85_51.scope = .yes ∧
    e.identity check_f4013dba9c85_51.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f4013dba9c85_51.office check_f4013dba9c85_51.task = .yes ∧
    e.recorded check_f4013dba9c85_51.office check_f4013dba9c85_51.task = .yes ∧ routeCheck check_f4013dba9c85_51.route e = .yes :=
  completed_iff check_f4013dba9c85_51 e
example : tests check_f4013dba9c85_51 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西安市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a046780380e
原文节选
第六十三条（节选）　开发区管理委员会依照市人民政府授权，比照区县人民政府职责，负责开发区范围内装饰装修活动的监督管理工作。
指定主体实际经办的核对
-/
def check_f4013dba9c85_63 : Rule :=
  ⟨"开发区管理委员会", "开发区管理委员会", "依照市人民政府授权，比照区县人民政府职责，负责开发区范围内装饰装修活动的监督管理工作", .routine⟩
theorem rule_f4013dba9c85_63 (e : Evidence) :
    completed check_f4013dba9c85_63 e = true ↔ e.sameMatter = true ∧ e.conditions check_f4013dba9c85_63.scope = .yes ∧
    e.identity check_f4013dba9c85_63.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_f4013dba9c85_63.office check_f4013dba9c85_63.task = .yes ∧
    e.recorded check_f4013dba9c85_63.office check_f4013dba9c85_63.task = .yes ∧ routeCheck check_f4013dba9c85_63.route e = .yes :=
  completed_iff check_f4013dba9c85_63 e
example : tests check_f4013dba9c85_63 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西安市开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fda6f0e4c2395
原文节选
第四条（节选）　西安市人民政府设立西安高新技术产业开发区管理委员会和西安经济技术开发区管理委员会。
指定主体实际经办的核对
-/
def check_55d766e71e23_4 : Rule :=
  ⟨"西安市人民政府", "西安市人民政府", "设立西安高新技术产业开发区管理委员会和西安经济技术开发区管理委员会", .routine⟩
theorem rule_55d766e71e23_4 (e : Evidence) :
    completed check_55d766e71e23_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_55d766e71e23_4.scope = .yes ∧
    e.identity check_55d766e71e23_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_55d766e71e23_4.office check_55d766e71e23_4.task = .yes ∧
    e.recorded check_55d766e71e23_4.office check_55d766e71e23_4.task = .yes ∧ routeCheck check_55d766e71e23_4.route e = .yes :=
  completed_iff check_55d766e71e23_4 e
example : tests check_55d766e71e23_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西安市开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fda6f0e4c2395
原文节选
第二十四条（节选）　开发区管理委员会设立专项资金，支持、促进科技产业的发展。
指定主体实际经办的核对
-/
def check_55d766e71e23_24 : Rule :=
  ⟨"开发区管理委员会", "开发区管理委员会", "设立专项资金，支持、促进科技产业的发展", .routine⟩
theorem rule_55d766e71e23_24 (e : Evidence) :
    completed check_55d766e71e23_24 e = true ↔ e.sameMatter = true ∧ e.conditions check_55d766e71e23_24.scope = .yes ∧
    e.identity check_55d766e71e23_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_55d766e71e23_24.office check_55d766e71e23_24.task = .yes ∧
    e.recorded check_55d766e71e23_24.office check_55d766e71e23_24.task = .yes ∧ routeCheck check_55d766e71e23_24.route e = .yes :=
  completed_iff check_55d766e71e23_24 e
example : tests check_55d766e71e23_24 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西安市散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79a12cc1041b
原文节选
第四条（节选）　县建设行政管理部门在市建设行政管理部门的监督指导下，负责辖区内散装水泥管理工作。
指定主体实际经办的核对
-/
def check_dda4074896c1_4 : Rule :=
  ⟨"县建设行政管理部门", "县建设行政管理部门", "在市建设行政管理部门的监督指导下，负责辖区内散装水泥管理工作", .routine⟩
theorem rule_dda4074896c1_4 (e : Evidence) :
    completed check_dda4074896c1_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_dda4074896c1_4.scope = .yes ∧
    e.identity check_dda4074896c1_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_dda4074896c1_4.office check_dda4074896c1_4.task = .yes ∧
    e.recorded check_dda4074896c1_4.office check_dda4074896c1_4.task = .yes ∧ routeCheck check_dda4074896c1_4.route e = .yes :=
  completed_iff check_dda4074896c1_4 e
example : tests check_dda4074896c1_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第七条（节选）　鼓励和支持旅游行业组织制定行业经营规范和服务标准，加强行业自律，引导会员诚信经营、公平竞争，维护会员合法权益。
指定主体实际经办的核对
-/
def check_14146639e4df_7 : Rule :=
  ⟨"鼓励和支持旅游行业组织", "鼓励和支持旅游行业组织", "制定行业经营规范和服务标准，加强行业自律，引导会员诚信经营、公平竞争，维护会员合法权益", .routine⟩
theorem rule_14146639e4df_7 (e : Evidence) :
    completed check_14146639e4df_7 e = true ↔ e.sameMatter = true ∧ e.conditions check_14146639e4df_7.scope = .yes ∧
    e.identity check_14146639e4df_7.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_14146639e4df_7.office check_14146639e4df_7.task = .yes ∧
    e.recorded check_14146639e4df_7.office check_14146639e4df_7.task = .yes ∧ routeCheck check_14146639e4df_7.route e = .yes :=
  completed_iff check_14146639e4df_7 e
example : tests check_14146639e4df_7 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文节选
第四十条（节选）　实行市场调节价的，由停车场经营单位依照价格相关法律、法规，根据市场情况自行确定收费标准。
指定主体实际经办的核对
-/
def check_e298ba20766e_40 : Rule :=
  ⟨"实行市场调节价的，由", "停车场经营单位", "依照价格相关法律、法规，根据市场情况自行确定收费标准", .routine⟩
theorem rule_e298ba20766e_40 (e : Evidence) :
    completed check_e298ba20766e_40 e = true ↔ e.sameMatter = true ∧ e.conditions check_e298ba20766e_40.scope = .yes ∧
    e.identity check_e298ba20766e_40.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e298ba20766e_40.office check_e298ba20766e_40.task = .yes ∧
    e.recorded check_e298ba20766e_40.office check_e298ba20766e_40.task = .yes ∧ routeCheck check_e298ba20766e_40.route e = .yes :=
  completed_iff check_e298ba20766e_40 e
example : tests check_e298ba20766e_40 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文节选
第六十七条（节选）　开发区管理委员会依照市人民政府授权，比照区县人民政府职责，负责辖区内机动车停车具体管理工作。
指定主体实际经办的核对
-/
def check_e298ba20766e_67 : Rule :=
  ⟨"开发区管理委员会", "开发区管理委员会", "依照市人民政府授权，比照区县人民政府职责，负责辖区内机动车停车具体管理工作", .routine⟩
theorem rule_e298ba20766e_67 (e : Evidence) :
    completed check_e298ba20766e_67 e = true ↔ e.sameMatter = true ∧ e.conditions check_e298ba20766e_67.scope = .yes ∧
    e.identity check_e298ba20766e_67.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e298ba20766e_67.office check_e298ba20766e_67.task = .yes ∧
    e.recorded check_e298ba20766e_67.office check_e298ba20766e_67.task = .yes ∧ routeCheck check_e298ba20766e_67.route e = .yes :=
  completed_iff check_e298ba20766e_67 e
example : tests check_e298ba20766e_67 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
原文节选
第六十一条（节选）　开发区管理委员会依照市人民政府授权，比照区县人民政府职责，负责开发区范围内的机动车和非道路移动机械排气污染防治及其监督管理工作。
指定主体实际经办的核对
-/
def check_ae33cec9d551_61 : Rule :=
  ⟨"开发区管理委员会", "开发区管理委员会", "依照市人民政府授权，比照区县人民政府职责，负责开发区范围内的机动车和非道路移动机械排气污染防治及其监督管理工作", .routine⟩
theorem rule_ae33cec9d551_61 (e : Evidence) :
    completed check_ae33cec9d551_61 e = true ↔ e.sameMatter = true ∧ e.conditions check_ae33cec9d551_61.scope = .yes ∧
    e.identity check_ae33cec9d551_61.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_ae33cec9d551_61.office check_ae33cec9d551_61.task = .yes ∧
    e.recorded check_ae33cec9d551_61.office check_ae33cec9d551_61.task = .yes ∧ routeCheck check_ae33cec9d551_61.route e = .yes :=
  completed_iff check_ae33cec9d551_61 e
example : tests check_ae33cec9d551_61 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西安市村镇建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a
原文节选
第五条（节选）　村民委员会在镇人民政府或者街道办事处的指导下，做好本村规划建设管理工作。
指定主体实际经办的核对
-/
def check_d93acc19c5bc_5 : Rule :=
  ⟨"村民委员会", "村民委员会", "在镇人民政府或者街道办事处的指导下，做好本村规划建设管理工作", .routine⟩
theorem rule_d93acc19c5bc_5 (e : Evidence) :
    completed check_d93acc19c5bc_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_d93acc19c5bc_5.scope = .yes ∧
    e.identity check_d93acc19c5bc_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d93acc19c5bc_5.office check_d93acc19c5bc_5.task = .yes ∧
    e.recorded check_d93acc19c5bc_5.office check_d93acc19c5bc_5.task = .yes ∧ routeCheck check_d93acc19c5bc_5.route e = .yes :=
  completed_iff check_d93acc19c5bc_5 e
example : tests check_d93acc19c5bc_5 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西安市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f793025803d8c
原文节选
第九条（节选）　市、区、县人民政府组织气象主管机构和有关部门编制本行政区域内气象灾害防御规划，并采取有效措施，提高防御气象灾害的能力。
指定主体实际经办的核对
-/
def check_d54a50f9525d_9 : Rule :=
  ⟨"市、区、县人民政府", "市、区、县人民政府", "组织气象主管机构和有关部门编制本行政区域内气象灾害防御规划，并采取有效措施，提高防御气象灾害的能力", .routine⟩
theorem rule_d54a50f9525d_9 (e : Evidence) :
    completed check_d54a50f9525d_9 e = true ↔ e.sameMatter = true ∧ e.conditions check_d54a50f9525d_9.scope = .yes ∧
    e.identity check_d54a50f9525d_9.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d54a50f9525d_9.office check_d54a50f9525d_9.task = .yes ∧
    e.recorded check_d54a50f9525d_9.office check_d54a50f9525d_9.task = .yes ∧ routeCheck check_d54a50f9525d_9.route e = .yes :=
  completed_iff check_d54a50f9525d_9 e
example : tests check_d54a50f9525d_9 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第七十二条（节选）　开发区管理委员会依照市人民政府授权，比照区县人民政府职责，负责开发区范围内的水污染防治工作。
指定主体实际经办的核对
-/
def check_13c7196527c7_72 : Rule :=
  ⟨"开发区管理委员会", "开发区管理委员会", "依照市人民政府授权，比照区县人民政府职责，负责开发区范围内的水污染防治工作", .routine⟩
theorem rule_13c7196527c7_72 (e : Evidence) :
    completed check_13c7196527c7_72 e = true ↔ e.sameMatter = true ∧ e.conditions check_13c7196527c7_72.scope = .yes ∧
    e.identity check_13c7196527c7_72.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_13c7196527c7_72.office check_13c7196527c7_72.task = .yes ∧
    e.recorded check_13c7196527c7_72.office check_13c7196527c7_72.task = .yes ∧ routeCheck check_13c7196527c7_72.route e = .yes :=
  completed_iff check_13c7196527c7_72 e
example : tests check_13c7196527c7_72 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西安市流动人口计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6fa847231a
原文节选
第五条（节选）　流动人口计划生育工作由其户籍所在地和现居住地人民政府共同管理，以现居住地管理为主。
指定主体共同办理的核对
-/
def check_4c967de3368c_5 : Rule :=
  ⟨"流动人口计划生育工作由", "其户籍所在地和现居住地人民政府", "共同管理，以现居住地管理为主", .coordination⟩
theorem rule_4c967de3368c_5 (e : Evidence) :
    completed check_4c967de3368c_5 e = true ↔ e.sameMatter = true ∧ e.conditions check_4c967de3368c_5.scope = .yes ∧
    e.identity check_4c967de3368c_5.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4c967de3368c_5.office check_4c967de3368c_5.task = .yes ∧
    e.recorded check_4c967de3368c_5.office check_4c967de3368c_5.task = .yes ∧ routeCheck check_4c967de3368c_5.route e = .yes :=
  completed_iff check_4c967de3368c_5 e
example : tests check_4c967de3368c_5 =
    [true, false, false, false, false, false, false, true, true, false] := by rfl

/- 《西安市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193531bc8da7a5d
原文节选
第五十九条（节选）　未列入名录的湿地由区县人民政府根据实际情况，参照本条例有关规定实施保护。
指定主体实际经办的核对
-/
def check_216763adea20_59 : Rule :=
  ⟨"未列入名录的湿地由", "区县人民政府", "根据实际情况，参照本条例有关规定实施保护", .routine⟩
theorem rule_216763adea20_59 (e : Evidence) :
    completed check_216763adea20_59 e = true ↔ e.sameMatter = true ∧ e.conditions check_216763adea20_59.scope = .yes ∧
    e.identity check_216763adea20_59.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_216763adea20_59.office check_216763adea20_59.task = .yes ∧
    e.recorded check_216763adea20_59.office check_216763adea20_59.task = .yes ∧ routeCheck check_216763adea20_59.route e = .yes :=
  completed_iff check_216763adea20_59 e
example : tests check_216763adea20_59 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
原文节选
第四十六条（节选）　（四）交通运输主管部门负责燃气运输企业、驾驶人员、装卸管理人员、押运人员的资质认定和运输工具的安全监督管理。
指定主体实际经办的核对
-/
def check_4e370f67cd8c_46 : Rule :=
  ⟨"（四）交通运输主管部门", "（四）交通运输主管部门", "负责燃气运输企业、驾驶人员、装卸管理人员、押运人员的资质认定和运输工具的安全监督管理", .routine⟩
theorem rule_4e370f67cd8c_46 (e : Evidence) :
    completed check_4e370f67cd8c_46 e = true ↔ e.sameMatter = true ∧ e.conditions check_4e370f67cd8c_46.scope = .yes ∧
    e.identity check_4e370f67cd8c_46.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4e370f67cd8c_46.office check_4e370f67cd8c_46.task = .yes ∧
    e.recorded check_4e370f67cd8c_46.office check_4e370f67cd8c_46.task = .yes ∧ routeCheck check_4e370f67cd8c_46.route e = .yes :=
  completed_iff check_4e370f67cd8c_46 e
example : tests check_4e370f67cd8c_46 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西安市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194e49b188531a3
原文节选
第二十六条（节选）　开发区管理委员会依照市人民政府授权，负责开发区职责范围内的献血相关工作。
指定主体实际经办的核对
-/
def check_9bda1af5ee4e_26 : Rule :=
  ⟨"开发区管理委员会", "开发区管理委员会", "依照市人民政府授权，负责开发区职责范围内的献血相关工作", .routine⟩
theorem rule_9bda1af5ee4e_26 (e : Evidence) :
    completed check_9bda1af5ee4e_26 e = true ↔ e.sameMatter = true ∧ e.conditions check_9bda1af5ee4e_26.scope = .yes ∧
    e.identity check_9bda1af5ee4e_26.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_9bda1af5ee4e_26.office check_9bda1af5ee4e_26.task = .yes ∧
    e.recorded check_9bda1af5ee4e_26.office check_9bda1af5ee4e_26.task = .yes ∧ routeCheck check_9bda1af5ee4e_26.route e = .yes :=
  completed_iff check_9bda1af5ee4e_26 e
example : tests check_9bda1af5ee4e_26 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文节选
第八十条（节选）　开发区管理委员会依照市人民政府授权，比照区县人民政府职责，负责开发区范围内的生活垃圾分类管理工作。
指定主体实际经办的核对
-/
def check_bd90f033091b_80 : Rule :=
  ⟨"开发区管理委员会", "开发区管理委员会", "依照市人民政府授权，比照区县人民政府职责，负责开发区范围内的生活垃圾分类管理工作", .routine⟩
theorem rule_bd90f033091b_80 (e : Evidence) :
    completed check_bd90f033091b_80 e = true ↔ e.sameMatter = true ∧ e.conditions check_bd90f033091b_80.scope = .yes ∧
    e.identity check_bd90f033091b_80.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_bd90f033091b_80.office check_bd90f033091b_80.task = .yes ∧
    e.recorded check_bd90f033091b_80.office check_bd90f033091b_80.task = .yes ∧ routeCheck check_bd90f033091b_80.route e = .yes :=
  completed_iff check_bd90f033091b_80 e
example : tests check_bd90f033091b_80 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西安市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
原文节选
第十五条（节选）　市科学技术主管部门设立自然科学基金项目，资助自然科学和与自然科学相交叉的学科领域的基础研究和应用研究，探索基础研究长周期评价，增强原始创新能力和关键核心技术供给能力。
指定主体实际经办的核对
-/
def check_545fe7bb1520_15 : Rule :=
  ⟨"市科学技术主管部门", "市科学技术主管部门", "设立自然科学基金项目，资助自然科学和与自然科学相交叉的学科领域的基础研究和应用研究，探索基础研究长周期评价，增强原始创新能力和关键核心技术供给能力", .routine⟩
theorem rule_545fe7bb1520_15 (e : Evidence) :
    completed check_545fe7bb1520_15 e = true ↔ e.sameMatter = true ∧ e.conditions check_545fe7bb1520_15.scope = .yes ∧
    e.identity check_545fe7bb1520_15.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_545fe7bb1520_15.office check_545fe7bb1520_15.task = .yes ∧
    e.recorded check_545fe7bb1520_15.office check_545fe7bb1520_15.task = .yes ∧ routeCheck check_545fe7bb1520_15.route e = .yes :=
  completed_iff check_545fe7bb1520_15 e
example : tests check_545fe7bb1520_15 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第九十七条（节选）　高新技术产业开发区管理委员会依照市人民政府授权，比照相关区县人民政府职责，负责管理范围内的秦岭生态环境保护工作。
指定主体实际经办的核对
-/
def check_d3c2dd0ec7f5_97 : Rule :=
  ⟨"高新技术产业开发区管理委员会", "高新技术产业开发区管理委员会", "依照市人民政府授权，比照相关区县人民政府职责，负责管理范围内的秦岭生态环境保护工作", .routine⟩
theorem rule_d3c2dd0ec7f5_97 (e : Evidence) :
    completed check_d3c2dd0ec7f5_97 e = true ↔ e.sameMatter = true ∧ e.conditions check_d3c2dd0ec7f5_97.scope = .yes ∧
    e.identity check_d3c2dd0ec7f5_97.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_d3c2dd0ec7f5_97.office check_d3c2dd0ec7f5_97.task = .yes ∧
    e.recorded check_d3c2dd0ec7f5_97.office check_d3c2dd0ec7f5_97.task = .yes ∧ routeCheck check_d3c2dd0ec7f5_97.route e = .yes :=
  completed_iff check_d3c2dd0ec7f5_97 e
example : tests check_d3c2dd0ec7f5_97 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西安市经纪人条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f7997aea755e9
原文节选
第十九条（节选）　工商行政管理部门和有关行政管理部门对经纪人及其经纪活动有扶持、指导、管理、监督的职责，保证有关经纪法律、法规的实施。
指定主体实际经办的核对
-/
def check_4aaf1f404228_19 : Rule :=
  ⟨"工商行政管理部门和有关行政管理部门", "工商行政管理部门和有关行政管理部门", "对经纪人及其经纪活动有扶持、指导、管理、监督的职责，保证有关经纪法律、法规的实施", .routine⟩
theorem rule_4aaf1f404228_19 (e : Evidence) :
    completed check_4aaf1f404228_19 e = true ↔ e.sameMatter = true ∧ e.conditions check_4aaf1f404228_19.scope = .yes ∧
    e.identity check_4aaf1f404228_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_4aaf1f404228_19.office check_4aaf1f404228_19.task = .yes ∧
    e.recorded check_4aaf1f404228_19.office check_4aaf1f404228_19.task = .yes ∧ routeCheck check_4aaf1f404228_19.route e = .yes :=
  completed_iff check_4aaf1f404228_19 e
example : tests check_4aaf1f404228_19 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西安市股份合作制企业条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fdf1c9c
原文节选
第四条（节选）　股份合作制企业依法取得法人资格，股东以所持股份对企业承担有限责任，企业以其全部资产对企业的债务承担责任。
指定主体实际经办的核对
-/
def check_76c98eb6d021_4 : Rule :=
  ⟨"股份合作制企业", "股份合作制企业", "依法取得法人资格，股东以所持股份对企业承担有限责任，企业以其全部资产对企业的债务承担责任", .routine⟩
theorem rule_76c98eb6d021_4 (e : Evidence) :
    completed check_76c98eb6d021_4 e = true ↔ e.sameMatter = true ∧ e.conditions check_76c98eb6d021_4.scope = .yes ∧
    e.identity check_76c98eb6d021_4.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_76c98eb6d021_4.office check_76c98eb6d021_4.task = .yes ∧
    e.recorded check_76c98eb6d021_4.office check_76c98eb6d021_4.task = .yes ∧ routeCheck check_76c98eb6d021_4.route e = .yes :=
  completed_iff check_76c98eb6d021_4 e
example : tests check_76c98eb6d021_4 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西安市股份合作制企业条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fdf1c9c
原文节选
第二十条（节选）　集体股股权代表由村民会议或者职工（代表）大会选举产生。
指定主体实际经办的核对
-/
def check_76c98eb6d021_20 : Rule :=
  ⟨"集体股股权代表由", "村民会议或者职工（代表）大会", "选举产生", .routine⟩
theorem rule_76c98eb6d021_20 (e : Evidence) :
    completed check_76c98eb6d021_20 e = true ↔ e.sameMatter = true ∧ e.conditions check_76c98eb6d021_20.scope = .yes ∧
    e.identity check_76c98eb6d021_20.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_76c98eb6d021_20.office check_76c98eb6d021_20.task = .yes ∧
    e.recorded check_76c98eb6d021_20.office check_76c98eb6d021_20.task = .yes ∧ routeCheck check_76c98eb6d021_20.route e = .yes :=
  completed_iff check_76c98eb6d021_20 e
example : tests check_76c98eb6d021_20 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

/- 《西安市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79b95a3e53c9
原文节选
第二十四条（节选）　市人大常委会听取和审议市政府的预算调整方案及其报告、市人大财经委员会关于预算调整方案的审查报告，作出关于预算调整方案的决议。
指定主体实际经办的核对
-/
def check_e4794d8d1fb3_24 : Rule :=
  ⟨"市人大常委会", "市人大常委会", "听取和审议市政府的预算调整方案及其报告、市人大财经委员会关于预算调整方案的审查报告，作出关于预算调整方案的决议", .routine⟩
theorem rule_e4794d8d1fb3_24 (e : Evidence) :
    completed check_e4794d8d1fb3_24 e = true ↔ e.sameMatter = true ∧ e.conditions check_e4794d8d1fb3_24.scope = .yes ∧
    e.identity check_e4794d8d1fb3_24.office = .yes ∧ e.jurisdiction = .yes ∧
    e.isResponsible check_e4794d8d1fb3_24.office check_e4794d8d1fb3_24.task = .yes ∧
    e.recorded check_e4794d8d1fb3_24.office check_e4794d8d1fb3_24.task = .yes ∧ routeCheck check_e4794d8d1fb3_24.route e = .yes :=
  completed_iff check_e4794d8d1fb3_24 e
example : tests check_e4794d8d1fb3_24 =
    [true, false, false, false, false, false, false, true, true, true] := by rfl

end LocalLaw.Supplement

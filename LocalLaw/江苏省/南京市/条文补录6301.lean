import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《南京市中小学幼儿园用地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0009efe6781
原文节选
第六条（节选）　规划、教育、国土资源、住房和城乡建设、财政、城市管理等有关行政主管部门应当按照各自职责，互相配合，
明示办理依据核对
-/
def check_2b08650ee011_6 : Rule :=
  ⟨"规划、教育、国土资源、住房和城乡建设、财政、城市管理等有关行政主管部门应当", false, "按照各自职责", "互相配合", .division, false⟩
theorem rule_2b08650ee011_6 (e : Evidence) :
    review check_2b08650ee011_6 e = .met ↔ observed check_2b08650ee011_6 e :=
  met_iff check_2b08650ee011_6 e
example : tests check_2b08650ee011_6 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《南京市中山陵园风景区保护和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284c32870aff
原文节选
第十四条（节选）　利用风景名胜资源而受益的单位和个人，应当按规定向风景区管理机构交纳风景名胜资源有偿使用费，
明示办理依据核对
-/
def check_df2e58e35d50_14 : Rule :=
  ⟨"利用风景名胜资源而受益的单位和个人，应当", false, "按规定", "向风景区管理机构交纳风景名胜资源有偿使用费", .rules, false⟩
theorem rule_df2e58e35d50_14 (e : Evidence) :
    review check_df2e58e35d50_14 e = .met ↔ observed check_df2e58e35d50_14 e :=
  met_iff check_df2e58e35d50_14 e
example : tests check_df2e58e35d50_14 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第八条（节选）　相关开发区管理委员会和风景区、火车站等窗口地区的管理机构，应当按照各自职责负责辖区范围内日常城市管理工作，
明示办理依据核对
-/
def check_d8a6dd6de064_8 : Rule :=
  ⟨"相关开发区管理委员会和风景区、火车站等窗口地区的管理机构，应当", false, "按照各自职责", "负责辖区范围内日常城市管理工作", .division, false⟩
theorem rule_d8a6dd6de064_8 (e : Evidence) :
    review check_d8a6dd6de064_8 e = .met ↔ observed check_d8a6dd6de064_8 e :=
  met_iff check_d8a6dd6de064_8 e
example : tests check_d8a6dd6de064_8 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《南京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0803b50c419e6
原文节选
第三十七条（节选）　既有港口、码头应当按照规定逐步完成岸基供电设施改造。
明示办理依据核对
-/
def check_7be9f2a3a457_37 : Rule :=
  ⟨"既有港口、码头应当", false, "按照规定", "逐步完成岸基供电设施改造", .rules, false⟩
theorem rule_7be9f2a3a457_37 (e : Evidence) :
    review check_7be9f2a3a457_37 e = .met ↔ observed check_7be9f2a3a457_37 e :=
  met_iff check_7be9f2a3a457_37 e
example : tests check_7be9f2a3a457_37 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《南京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174a0b5719b002c
原文节选
第八条（节选）　户外广告牌、电子广告屏、公交候车亭、地铁站台、公共交通工具以及建设工地围挡，应当按照有关规定刊播、展示文明行为促进公益广告。
明示办理依据核对
-/
def check_df0d94c62513_8 : Rule :=
  ⟨"户外广告牌、电子广告屏、公交候车亭、地铁站台、公共交通工具以及建设工地围挡，应当", false, "按照有关规定", "刊播、展示文明行为促进公益广告", .rules, false⟩
theorem rule_df0d94c62513_8 (e : Evidence) :
    review check_df0d94c62513_8 e = .met ↔ observed check_df0d94c62513_8 e :=
  met_iff check_df0d94c62513_8 e
example : tests check_df0d94c62513_8 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文节选
第四十七条（节选）　市、区人民政府和江北新区管理机构应当按照规定项目和标准，
明示办理依据核对
-/
def check_b6dd69a2af10_47 : Rule :=
  ⟨"市、区人民政府和江北新区管理机构应当", false, "按照规定", "项目和标准", .rules, false⟩
theorem rule_b6dd69a2af10_47 (e : Evidence) :
    review check_b6dd69a2af10_47 e = .met ↔ observed check_b6dd69a2af10_47 e :=
  met_iff check_b6dd69a2af10_47 e
example : tests check_b6dd69a2af10_47 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《南京市流动人口服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a2df870238f
原文节选
第三十一条（节选）　市场监管、地方金融监管等行政主管部门应当按照规定为居住证持有人自主创业提供帮助和支持。
明示办理依据核对
-/
def check_7554387f4172_31 : Rule :=
  ⟨"市场监管、地方金融监管等行政主管部门应当", false, "按照规定", "为居住证持有人自主创业提供帮助和支持", .rules, false⟩
theorem rule_7554387f4172_31 (e : Evidence) :
    review check_7554387f4172_31 e = .met ↔ observed check_7554387f4172_31 e :=
  met_iff check_7554387f4172_31 e
example : tests check_7554387f4172_31 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《南京市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5d46020369c
原文节选
第十五条（节选）　对保障性住房和其他政府财政资金支持的建设项目，住房保障和房产、发展和改革、城乡建设等行政主管部门应当按照职责分工，会同市场监管行政主管部门组织专家对电梯的安全性能、故障率，
明示办理依据核对
-/
def check_f55a0c3ff2b0_15 : Rule :=
  ⟨"对保障性住房和其他政府财政资金支持的建设项目，住房保障和房产、发展和改革、城乡建设等行政主管部门应当", false, "按照职责分工", "会同市场监管行政主管部门组织专家对电梯的安全性能、故障率", .division, false⟩
theorem rule_f55a0c3ff2b0_15 (e : Evidence) :
    review check_f55a0c3ff2b0_15 e = .met ↔ observed check_f55a0c3ff2b0_15 e :=
  met_iff check_f55a0c3ff2b0_15 e
example : tests check_f55a0c3ff2b0_15 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《南京市鼓励和保护台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df0b4a1de0
原文节选
第四十条（节选）　台湾同胞投资者的子女可以按照规定在本市入托入学。
可选办理依据核对
-/
def check_d2c817345546_40 : Rule :=
  ⟨"台湾同胞投资者的子女可以", true, "按照规定", "在本市入托入学", .rules, false⟩
theorem rule_d2c817345546_40 (e : Evidence) :
    review check_d2c817345546_40 e = .met ↔ observed check_d2c817345546_40 e :=
  met_iff check_d2c817345546_40 e
example : tests check_d2c817345546_40 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

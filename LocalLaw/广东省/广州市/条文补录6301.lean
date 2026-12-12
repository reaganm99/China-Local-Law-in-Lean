import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文节选
第五十条（节选）　知识城的单位和个人承担国家、省、市和知识城的科技重大专项，可以按照规定在科技重大专项经费中列支间接费用，
可选办理依据核对
-/
def check_49c462488d24_50 : Rule :=
  ⟨"知识城的单位和个人承担国家、省、市和知识城的科技重大专项，可以", true, "按照规定", "在科技重大专项经费中列支间接费用", .rules, false⟩
theorem rule_49c462488d24_50 (e : Evidence) :
    review check_49c462488d24_50 e = .met ↔ observed check_49c462488d24_50 e :=
  met_iff check_49c462488d24_50 e
example : tests check_49c462488d24_50 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市数据条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de326f21619f
原文节选
第二十四条（节选）　发展改革、数据、工业和信息化、财政、商务、地方金融管理等有关部门应当依照各自职责制定数据产业扶持政策和激励性措施，
明示办理依据核对
-/
def check_97846c2bffa8_24 : Rule :=
  ⟨"发展改革、数据、工业和信息化、财政、商务、地方金融管理等有关部门应当", false, "依照各自职责", "制定数据产业扶持政策和激励性措施", .division, false⟩
theorem rule_97846c2bffa8_24 (e : Evidence) :
    review check_97846c2bffa8_24 e = .met ↔ observed check_97846c2bffa8_24 e :=
  met_iff check_97846c2bffa8_24 e
example : tests check_97846c2bffa8_24 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《广州市智能网联汽车创新发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194de2edeb60a92
原文节选
第二十七条（节选）　智能网联汽车上道路行驶的，应当按照规定悬挂或者放置机动车号牌，
明示办理依据核对
-/
def check_892ede9c75cb_27 : Rule :=
  ⟨"智能网联汽车上道路行驶的，应当", false, "按照规定", "悬挂或者放置机动车号牌", .rules, false⟩
theorem rule_892ede9c75cb_27 (e : Evidence) :
    review check_892ede9c75cb_27 e = .met ↔ observed check_892ede9c75cb_27 e :=
  met_iff check_892ede9c75cb_27 e
example : tests check_892ede9c75cb_27 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市物业小区电动汽车充电设施建设管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d0971010781
原文节选
第十条（节选）　工业和信息化主管部门、住房城乡建设部门、消防救援机构和供电企业等有关单位应当按照职责分工在规定期限内予以处理和回复。
明示办理依据核对
-/
def check_1fe36ad3fe2d_10 : Rule :=
  ⟨"工业和信息化主管部门、住房城乡建设部门、消防救援机构和供电企业等有关单位应当", false, "按照职责分工", "在规定期限内予以处理和回复", .division, false⟩
theorem rule_1fe36ad3fe2d_10 (e : Evidence) :
    review check_1fe36ad3fe2d_10 e = .met ↔ observed check_1fe36ad3fe2d_10 e :=
  met_iff check_1fe36ad3fe2d_10 e
example : tests check_1fe36ad3fe2d_10 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《广州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b976cfa47bab
原文节选
第十九条（节选）　电器电子产品生产者应当按照有关规定自行或者委托销售者、维修机构、售后服务机构、废弃电器电子产品回收经营者回收废弃电器电子产品。
明示办理依据核对
-/
def check_b0306e9adc9d_19 : Rule :=
  ⟨"电器电子产品生产者应当", false, "按照有关规定", "自行或者委托销售者、维修机构、售后服务机构、废弃电器电子产品回收经营者回收废弃电器电子产品", .rules, false⟩
theorem rule_b0306e9adc9d_19 (e : Evidence) :
    review check_b0306e9adc9d_19 e = .met ↔ observed check_b0306e9adc9d_19 e :=
  met_iff check_b0306e9adc9d_19 e
example : tests check_b0306e9adc9d_19 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《广州市餐饮场所污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ebc83dd7251
原文节选
第十四条（节选）　新建、改建、扩建具有餐饮服务功能的建设项目，应当按照规定预留污染防治设施安装及监测采样位置，
明示办理依据核对
-/
def check_daa0d0b27457_14 : Rule :=
  ⟨"新建、改建、扩建具有餐饮服务功能的建设项目，应当", false, "按照规定", "预留污染防治设施安装及监测采样位置", .rules, false⟩
theorem rule_daa0d0b27457_14 (e : Evidence) :
    review check_daa0d0b27457_14 e = .met ↔ observed check_daa0d0b27457_14 e :=
  met_iff check_daa0d0b27457_14 e
example : tests check_daa0d0b27457_14 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

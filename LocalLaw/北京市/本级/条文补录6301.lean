import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《北京国际科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d71e96fbb09bb
原文节选
第七十二条（节选）　外籍创新人才可以按照规定担任本市重大科研项目主持人或者首席科学家。
可选办理依据核对
-/
def check_a06ed38236a5_72 : Rule :=
  ⟨"外籍创新人才可以", true, "按照规定", "担任本市重大科研项目主持人或者首席科学家", .rules, false⟩
theorem rule_a06ed38236a5_72 (e : Evidence) :
    review check_a06ed38236a5_72 e = .met ↔ observed check_a06ed38236a5_72 e :=
  met_iff check_a06ed38236a5_72 e
example : tests check_a06ed38236a5_72 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文节选
第四十四条（节选）　在收费公路上行驶的车辆，应当按照规定交纳车辆通行费。
明示办理依据核对
-/
def check_45c91a7b44e6_44 : Rule :=
  ⟨"在收费公路上行驶的车辆，应当", false, "按照规定", "交纳车辆通行费", .rules, false⟩
theorem rule_45c91a7b44e6_44 (e : Evidence) :
    review check_45c91a7b44e6_44 e = .met ↔ observed check_45c91a7b44e6_44 e :=
  met_iff check_45c91a7b44e6_44 e
example : tests check_45c91a7b44e6_44 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128747d013265
原文节选
第十六条（节选）　经营者必须按照规定提取折旧费。
明示办理依据核对
-/
def check_e89f1cef2b5d_16 : Rule :=
  ⟨"经营者必须", false, "按照规定", "提取折旧费", .rules, false⟩
theorem rule_e89f1cef2b5d_16 (e : Evidence) :
    review check_e89f1cef2b5d_16 e = .met ↔ observed check_e89f1cef2b5d_16 e :=
  met_iff check_e89f1cef2b5d_16 e
example : tests check_e89f1cef2b5d_16 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128747d013265
原文节选
第二十九条（节选）　乡联社、村合作社应当按照规定填报统计报表，
明示办理依据核对
-/
def check_e89f1cef2b5d_29 : Rule :=
  ⟨"乡联社、村合作社应当", false, "按照规定", "填报统计报表", .rules, false⟩
theorem rule_e89f1cef2b5d_29 (e : Evidence) :
    review check_e89f1cef2b5d_29 e = .met ↔ observed check_e89f1cef2b5d_29 e :=
  met_iff check_e89f1cef2b5d_29 e
example : tests check_e89f1cef2b5d_29 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第四十四条（节选）　建设工程竣工验收合格后，建设单位应当按照有关规定将齐全、准确的建设工程竣工档案移交城市建设档案机构，
明示办理依据核对
-/
def check_6265f046b122_44 : Rule :=
  ⟨"建设工程竣工验收合格后，建设单位应当", false, "按照有关规定", "将齐全、准确的建设工程竣工档案移交城市建设档案机构", .rules, false⟩
theorem rule_6265f046b122_44 (e : Evidence) :
    review check_6265f046b122_44 e = .met ↔ observed check_6265f046b122_44 e :=
  met_iff check_6265f046b122_44 e
example : tests check_6265f046b122_44 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市城市基础设施特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280470ef4610
原文节选
第三十五条（节选）　特许经营期限内，有关行政主管部门应当按照各自职责对特许经营项目进行检查、评估、审计，
明示办理依据核对
-/
def check_fa34ceb6e8d4_35 : Rule :=
  ⟨"特许经营期限内，有关行政主管部门应当", false, "按照各自职责", "对特许经营项目进行检查、评估、审计", .division, false⟩
theorem rule_fa34ceb6e8d4_35 (e : Evidence) :
    review check_fa34ceb6e8d4_35 e = .met ↔ observed check_fa34ceb6e8d4_35 e :=
  met_iff check_fa34ceb6e8d4_35 e
example : tests check_fa34ceb6e8d4_35 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《北京市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017a9ec0b3e21caf
原文节选
第三十一条（节选）　宗教团体和寺观教堂开展培养宗教教职人员、学习时间在三个月以上的宗教教育培训，应当按照规定报市或者区宗教事务部门审批。
明示办理依据核对
-/
def check_30bb351ee42a_31 : Rule :=
  ⟨"宗教团体和寺观教堂开展培养宗教教职人员、学习时间在三个月以上的宗教教育培训，应当", false, "按照规定", "报市或者区宗教事务部门审批", .rules, false⟩
theorem rule_30bb351ee42a_31 (e : Evidence) :
    review check_30bb351ee42a_31 e = .met ↔ observed check_30bb351ee42a_31 e :=
  met_iff check_30bb351ee42a_31 e
example : tests check_30bb351ee42a_31 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc0fb2b22
原文节选
第十四条（节选）　自行实施义务教育的，应当按照规定将招生情况、办学条件、师资和经费保障、课程设置和教学计划等，
明示办理依据核对
-/
def check_92bcc0147d61_14 : Rule :=
  ⟨"自行实施义务教育的，应当", false, "按照规定", "将招生情况、办学条件、师资和经费保障、课程设置和教学计划等", .rules, false⟩
theorem rule_92bcc0147d61_14 (e : Evidence) :
    review check_92bcc0147d61_14 e = .met ↔ observed check_92bcc0147d61_14 e :=
  met_iff check_92bcc0147d61_14 e
example : tests check_92bcc0147d61_14 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国反恐怖主义法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a15cf42c84b89
原文节选
第二十条（节选）　加油站应当按照规定落实散装汽油实名登记管理制度，
明示办理依据核对
-/
def check_51829f9577e9_20 : Rule :=
  ⟨"加油站应当", false, "按照规定", "落实散装汽油实名登记管理制度", .rules, false⟩
theorem rule_51829f9577e9_20 (e : Evidence) :
    review check_51829f9577e9_20 e = .met ↔ observed check_51829f9577e9_20 e :=
  met_iff check_51829f9577e9_20 e
example : tests check_51829f9577e9_20 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eedf0294f061e
原文节选
第十七条（节选）　市或者区人民政府应当按照管理权限对河道、湖泊和水库、闸坝等防洪工程设施划定管理范围和保护范围。
明示办理依据核对
-/
def check_48a8b1488034_17 : Rule :=
  ⟨"市或者区人民政府应当", false, "按照管理权限", "对河道、湖泊和水库、闸坝等防洪工程设施划定管理范围和保护范围", .power, false⟩
theorem rule_48a8b1488034_17 (e : Evidence) :
    review check_48a8b1488034_17 e = .met ↔ observed check_48a8b1488034_17 e :=
  met_iff check_48a8b1488034_17 e
example : tests check_48a8b1488034_17 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .pending, .pending, .met, .pending] := by rfl

/- 《北京市建筑绿色发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c90d0b6f81758
原文节选
第二十七条（节选）　连续两年用能超过标准约束值百分之八十的，建筑所有权人应当按照规定实施节能绿色化改造。
明示办理依据核对
-/
def check_869b4067cc8c_27 : Rule :=
  ⟨"连续两年用能超过标准约束值百分之八十的，建筑所有权人应当", false, "按照规定", "实施节能绿色化改造", .rules, false⟩
theorem rule_869b4067cc8c_27 (e : Evidence) :
    review check_869b4067cc8c_27 e = .met ↔ observed check_869b4067cc8c_27 e :=
  met_iff check_869b4067cc8c_27 e
example : tests check_869b4067cc8c_27 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第二十八条（节选）　设计文件应当按规定经审查后方可使用，
明示办理依据核对
-/
def check_635dcb8af2d1_28 : Rule :=
  ⟨"设计文件应当", false, "按规定", "经审查后方可使用", .rules, false⟩
theorem rule_635dcb8af2d1_28 (e : Evidence) :
    review check_635dcb8af2d1_28 e = .met ↔ observed check_635dcb8af2d1_28 e :=
  met_iff check_635dcb8af2d1_28 e
example : tests check_635dcb8af2d1_28 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市房屋建筑使用安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedafd2ca3c19
原文节选
第三十九条（节选）　市规划和自然资源、住房城乡建设、农业农村、市场监管等部门应当按照有关规定强化农村房屋建筑用地、规划、建设和使用全过程安全管理和指导工作。
明示办理依据核对
-/
def check_0358d2cfdd3e_39 : Rule :=
  ⟨"市规划和自然资源、住房城乡建设、农业农村、市场监管等部门应当", false, "按照有关规定", "强化农村房屋建筑用地、规划、建设和使用全过程安全管理和指导工作", .rules, false⟩
theorem rule_0358d2cfdd3e_39 (e : Evidence) :
    review check_0358d2cfdd3e_39 e = .met ↔ observed check_0358d2cfdd3e_39 e :=
  met_iff check_0358d2cfdd3e_39 e
example : tests check_0358d2cfdd3e_39 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《北京市测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128106f9750ce
原文节选
第四十三条（节选）　公开展示、悬挂、刊登、播映标有国界线和行政区域界线的各类地图和示意图，应当按照规定的标准样图编制。
明示办理依据核对
-/
def check_c48ba73bd3a9_43 : Rule :=
  ⟨"公开展示、悬挂、刊登、播映标有国界线和行政区域界线的各类地图和示意图，应当", false, "按照规定的标准", "样图编制", .standard, false⟩
theorem rule_c48ba73bd3a9_43 (e : Evidence) :
    review check_c48ba73bd3a9_43 e = .met ↔ observed check_c48ba73bd3a9_43 e :=
  met_iff check_c48ba73bd3a9_43 e
example : tests check_c48ba73bd3a9_43 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending, .met] := by rfl

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第四十六条（节选）　发生突发公共卫生事件期间，公职人员任免机关、单位，监察机关应当按照管理权限加强对承担应急工作职责公职人员的监督管理，
明示办理依据核对
-/
def check_d0d3c410d074_46 : Rule :=
  ⟨"发生突发公共卫生事件期间，公职人员任免机关、单位，监察机关应当", false, "按照管理权限", "加强对承担应急工作职责公职人员的监督管理", .power, false⟩
theorem rule_d0d3c410d074_46 (e : Evidence) :
    review check_d0d3c410d074_46 e = .met ↔ observed check_d0d3c410d074_46 e :=
  met_iff check_d0d3c410d074_46 e
example : tests check_d0d3c410d074_46 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .pending, .pending, .met, .pending] := by rfl

end LocalLaw.Supplement

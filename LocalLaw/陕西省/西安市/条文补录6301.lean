import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第十四条（节选）　根据经济社会发展、国家政策调整、上位法变动以及代表议案和建议等，立法规划和立法计划可以按照程序进行调整。
可选办理依据核对
-/
def check_3c64ec771c33_14 : Rule :=
  ⟨"根据经济社会发展、国家政策调整、上位法变动以及代表议案和建议等，立法规划和立法计划可以", true, "按照程序", "进行调整", .process, false⟩
theorem rule_3c64ec771c33_14 (e : Evidence) :
    review check_3c64ec771c33_14 e = .met ↔ observed check_3c64ec771c33_14 e :=
  met_iff check_3c64ec771c33_14 e
example : tests check_3c64ec771c33_14 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

/- 《西安市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191970647f51a03
原文节选
第十六条（节选）　新建、改建、扩建的城市供水工程项目，应当按照有关规定在开工七日前办理建设工程质量监督手续。
明示办理依据核对
-/
def check_ae05c865e4a8_16 : Rule :=
  ⟨"新建、改建、扩建的城市供水工程项目，应当", false, "按照有关规定", "在开工七日前办理建设工程质量监督手续", .rules, false⟩
theorem rule_ae05c865e4a8_16 (e : Evidence) :
    review check_ae05c865e4a8_16 e = .met ↔ observed check_ae05c865e4a8_16 e :=
  met_iff check_ae05c865e4a8_16 e
example : tests check_ae05c865e4a8_16 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa4805861a87
原文节选
第二十九条（节选）　城乡或行政辖区接壤地段的市容环境卫生管理，由市、区县城市管理部门按照属地原则确定责任单位，责任单位必须按规定搞好市容环境卫生。
明示办理依据核对
-/
def check_1ea097c8c981_29 : Rule :=
  ⟨"城乡或行政辖区接壤地段的市容环境卫生管理，由市、区县城市管理部门按照属地原则确定责任单位，责任单位必须", false, "按规定", "搞好市容环境卫生", .rules, false⟩
theorem rule_1ea097c8c981_29 (e : Evidence) :
    review check_1ea097c8c981_29 e = .met ↔ observed check_1ea097c8c981_29 e :=
  met_iff check_1ea097c8c981_29 e
example : tests check_1ea097c8c981_29 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市城市房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f794a88c443da
原文节选
第二十九条（节选）　以营利为目的，房屋所有权人将以划拨方式取得使用权的国有土地上的房屋出租的，在办理房屋租赁登记手续时，应当按照规定缴纳土地收益金。
明示办理依据核对
-/
def check_43c3ff0b4ddb_29 : Rule :=
  ⟨"以营利为目的，房屋所有权人将以划拨方式取得使用权的国有土地上的房屋出租的，在办理房屋租赁登记手续时，应当", false, "按照规定", "缴纳土地收益金", .rules, false⟩
theorem rule_43c3ff0b4ddb_29 (e : Evidence) :
    review check_43c3ff0b4ddb_29 e = .met ↔ observed check_43c3ff0b4ddb_29 e :=
  met_iff check_43c3ff0b4ddb_29 e
example : tests check_43c3ff0b4ddb_29 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市城市污水处理和再生水利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa4812471997
原文节选
第二十三条（节选）　污水处理所形成的污泥，应当按照规定处置。
明示办理依据核对
-/
def check_c71cad8116bb_23 : Rule :=
  ⟨"污水处理所形成的污泥，应当", false, "按照规定", "处置", .rules, false⟩
theorem rule_c71cad8116bb_23 (e : Evidence) :
    review check_c71cad8116bb_23 e = .met ↔ observed check_c71cad8116bb_23 e :=
  met_iff check_c71cad8116bb_23 e
example : tests check_c71cad8116bb_23 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文节选
第五十六条（节选）　停车人应当按照规定缴纳停车费用，
明示办理依据核对
-/
def check_e298ba20766e_56 : Rule :=
  ⟨"停车人应当", false, "按照规定", "缴纳停车费用", .rules, false⟩
theorem rule_e298ba20766e_56 (e : Evidence) :
    review check_e298ba20766e_56 e = .met ↔ observed check_e298ba20766e_56 e :=
  met_iff check_e298ba20766e_56 e
example : tests check_e298ba20766e_56 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市村镇建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a
原文节选
第二十六条（节选）　在村镇国有土地上进行基础设施、公共设施、企业生产经营性设施建设的，建设单位应当按照程序办理规划审批和用地审批手续，
明示办理依据核对
-/
def check_d93acc19c5bc_26 : Rule :=
  ⟨"在村镇国有土地上进行基础设施、公共设施、企业生产经营性设施建设的，建设单位应当", false, "按照程序", "办理规划审批和用地审批手续", .process, false⟩
theorem rule_d93acc19c5bc_26 (e : Evidence) :
    review check_d93acc19c5bc_26 e = .met ↔ observed check_d93acc19c5bc_26 e :=
  met_iff check_d93acc19c5bc_26 e
example : tests check_d93acc19c5bc_26 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第六十六条（节选）　秦岭范围内调度水资源、建设水库等水工程，应当按照规定留足生态基流，
明示办理依据核对
-/
def check_d3c2dd0ec7f5_66 : Rule :=
  ⟨"秦岭范围内调度水资源、建设水库等水工程，应当", false, "按照规定", "留足生态基流", .rules, false⟩
theorem rule_d3c2dd0ec7f5_66 (e : Evidence) :
    review check_d3c2dd0ec7f5_66 e = .met ↔ observed check_d3c2dd0ec7f5_66 e :=
  met_iff check_d3c2dd0ec7f5_66 e
example : tests check_d3c2dd0ec7f5_66 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79affda20685
原文节选
第十三条（节选）　依法设立的统计事务所，可以按照规定接受委托进行统计调查、咨询服务和统计资料真实性的鉴定。
可选办理依据核对
-/
def check_96b0e35bfeda_13 : Rule :=
  ⟨"依法设立的统计事务所，可以", true, "按照规定", "接受委托进行统计调查、咨询服务和统计资料真实性的鉴定", .rules, false⟩
theorem rule_96b0e35bfeda_13 (e : Evidence) :
    review check_96b0e35bfeda_13 e = .met ↔ observed check_96b0e35bfeda_13 e :=
  met_iff check_96b0e35bfeda_13 e
example : tests check_96b0e35bfeda_13 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

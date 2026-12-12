import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《南昌市中心城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8
原文节选
第十三条（节选）　市、县（区）人民政府组织土地供应，应当优先保障单建或者配建农贸市场建设用地，不得擅自改变已确定的农贸市场土地用途。
同案履行及禁止核对
-/
def check_738bdd90df0a_13 : Rule :=
  ⟨"市、县（区）人民政府组织土地供应，应当", "优先保障单建或者配建农贸市场建设用地", "不得", "擅自改变已确定的农贸市场土地用途", .mustNot⟩
theorem rule_738bdd90df0a_13 (e : Evidence) :
    review check_738bdd90df0a_13 e = .met ↔ complete check_738bdd90df0a_13 e :=
  met_iff check_738bdd90df0a_13 e
example : tests check_738bdd90df0a_13 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《南昌市中心城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f43a1ea4300c8
原文节选
第二十八条（节选）　农贸市场开办者应当对临时销售自产食用农产品的销售者进行身份登记，并对自产食用农产品进行抽样检验或者快速检测。
同案两步履行核对
-/
def check_738bdd90df0a_28 : Rule :=
  ⟨"农贸市场开办者应当", "对临时销售自产食用农产品的销售者进行身份登记", "并", "对自产食用农产品进行抽样检验或者快速检测", .must⟩
theorem rule_738bdd90df0a_28 (e : Evidence) :
    review check_738bdd90df0a_28 e = .met ↔ complete check_738bdd90df0a_28 e :=
  met_iff check_738bdd90df0a_28 e
example : tests check_738bdd90df0a_28 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《南昌市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128155b025615
原文节选
第九条（节选）　管理中心应当与管委会确定的受委托办理住房公积金金融业务的银行（以下简称受委托银行）签订委托合同，并在受委托银行设立住房公积金专户。
同案两步履行核对
-/
def check_f9e05c0efb2a_9 : Rule :=
  ⟨"管理中心应当", "与管委会确定的受委托办理住房公积金金融业务的银行（以下简称受委托银行）签订委托合同", "并", "在受委托银行设立住房公积金专户", .must⟩
theorem rule_f9e05c0efb2a_9 (e : Evidence) :
    review check_f9e05c0efb2a_9 e = .met ↔ complete check_f9e05c0efb2a_9 e :=
  met_iff check_f9e05c0efb2a_9 e
example : tests check_f9e05c0efb2a_9 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《南昌市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019ddd6c78ee32ef
原文节选
第十七条（节选）　地下管线工程应当履行基本建设程序，依法办理施工图设计文件审查、施工许可、工程质量安全监督、竣工测量、规划核实、验收和档案移交等手续。
并列行动分别核对
-/
def check_34d68d0bc6cb_17 : Rule :=
  ⟨"地下管线工程应当", "履行基本建设程序", "", "依法办理施工图设计文件审查、施工许可、工程质量安全监督、竣工测量、规划核实、验收和档案移交等手续", .must⟩
theorem rule_34d68d0bc6cb_17 (e : Evidence) :
    review check_34d68d0bc6cb_17 e = .met ↔ complete check_34d68d0bc6cb_17 e :=
  met_iff check_34d68d0bc6cb_17 e
example : tests check_34d68d0bc6cb_17 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《南昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744deaa3e00ce1
原文节选
第四条（节选）　市人民政府对城市市容和环境卫生工作，应当加强领导，建立责任制。
并列行动分别核对
-/
def check_839286ba6fc9_4 : Rule :=
  ⟨"市人民政府对城市市容和环境卫生工作，应当", "加强领导", "", "建立责任制", .must⟩
theorem rule_839286ba6fc9_4 (e : Evidence) :
    review check_839286ba6fc9_4 e = .met ↔ complete check_839286ba6fc9_4 e :=
  met_iff check_839286ba6fc9_4 e
example : tests check_839286ba6fc9_4 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《南昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744deaa3e00ce1
原文节选
第二十一条（节选）　道路、公共广场应当按照市容环境卫生主管部门的规定清扫，并全天保洁。
同案两步履行核对
-/
def check_839286ba6fc9_21 : Rule :=
  ⟨"道路、公共广场应当", "按照市容环境卫生主管部门的规定清扫", "并", "全天保洁", .must⟩
theorem rule_839286ba6fc9_21 (e : Evidence) :
    review check_839286ba6fc9_21 e = .met ↔ complete check_839286ba6fc9_21 e :=
  met_iff check_839286ba6fc9_21 e
example : tests check_839286ba6fc9_21 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《南昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744deaa3e00ce1
原文节选
第二十五条（节选）　生活垃圾、建筑垃圾、工程渣土和其他散装物料应当密闭、覆盖运输，不得沿途泄漏、遗撒。
同案履行及禁止核对
-/
def check_839286ba6fc9_25 : Rule :=
  ⟨"生活垃圾、建筑垃圾、工程渣土和其他散装物料应当", "密闭、覆盖运输", "不得", "沿途泄漏、遗撒", .mustNot⟩
theorem rule_839286ba6fc9_25 (e : Evidence) :
    review check_839286ba6fc9_25 e = .met ↔ complete check_839286ba6fc9_25 e :=
  met_iff check_839286ba6fc9_25 e
example : tests check_839286ba6fc9_25 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文节选
第三十一条（节选）　施工现场出入口道路应当硬化，并保持平整坚固。
同案两步履行核对
-/
def check_9618c25b6bd6_31 : Rule :=
  ⟨"施工现场出入口道路应当", "硬化", "并", "保持平整坚固", .must⟩
theorem rule_9618c25b6bd6_31 (e : Evidence) :
    review check_9618c25b6bd6_31 e = .met ↔ complete check_9618c25b6bd6_31 e :=
  met_iff check_9618c25b6bd6_31 e
example : tests check_9618c25b6bd6_31 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《南昌市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b8e932a2
原文节选
第十四条（节选）　住宅小区内道路的规划、建设应当与城市道路的规划、建设衔接配套，并符合城市道路发展规划要求。
同案两步履行核对
-/
def check_40c423ded152_14 : Rule :=
  ⟨"住宅小区内道路的规划、建设应当", "与城市道路的规划、建设衔接配套", "并", "符合城市道路发展规划要求", .must⟩
theorem rule_40c423ded152_14 (e : Evidence) :
    review check_40c423ded152_14 e = .met ↔ complete check_40c423ded152_14 e :=
  met_iff check_40c423ded152_14 e
example : tests check_40c423ded152_14 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《南昌市散装水泥应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817e6a85886
原文节选
第五条（节选）　新建、改建或者扩建水泥生产企业（包括水泥粉磨站，下同），应当按照散装水泥发放能力不低于总生产能力百分之七十的标准进行设计和同步建设，并依法进行环境影响评价。
同案两步履行核对
-/
def check_1f655f44a267_5 : Rule :=
  ⟨"新建、改建或者扩建水泥生产企业（包括水泥粉磨站，下同），应当", "按照散装水泥发放能力不低于总生产能力百分之七十的标准进行设计和同步建设", "并", "依法进行环境影响评价", .must⟩
theorem rule_1f655f44a267_5 (e : Evidence) :
    review check_1f655f44a267_5 e = .met ↔ complete check_1f655f44a267_5 e :=
  met_iff check_1f655f44a267_5 e
example : tests check_1f655f44a267_5 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《南昌市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174533a5d9f11ea
原文节选
第二十二条（节选）　企事业单位自筹的科学技术资金，应当集中用于科学技术开发或者配套用于国家、省、市有关部门下达的科学技术计划项目，并实行单独核算。
同案两步履行核对
-/
def check_6314b74d9d4b_22 : Rule :=
  ⟨"企事业单位自筹的科学技术资金，应当", "集中用于科学技术开发或者配套用于国家、省、市有关部门下达的科学技术计划项目", "并", "实行单独核算", .must⟩
theorem rule_6314b74d9d4b_22 (e : Evidence) :
    review check_6314b74d9d4b_22 e = .met ↔ complete check_6314b74d9d4b_22 e :=
  met_iff check_6314b74d9d4b_22 e
example : tests check_6314b74d9d4b_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《南昌市粉煤灰综合利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b2a2729ad
原文节选
第九条（节选）　不具备或者不完全具备粉煤灰综合利用条件的粉煤灰排放单位，应当支持其他单位、个人利用粉煤灰，并为用灰单位、个人取用粉煤灰提供方便。
同案两步履行核对
-/
def check_9c8449e245f8_9 : Rule :=
  ⟨"不具备或者不完全具备粉煤灰综合利用条件的粉煤灰排放单位，应当", "支持其他单位、个人利用粉煤灰", "并", "为用灰单位、个人取用粉煤灰提供方便", .must⟩
theorem rule_9c8449e245f8_9 (e : Evidence) :
    review check_9c8449e245f8_9 e = .met ↔ complete check_9c8449e245f8_9 e :=
  met_iff check_9c8449e245f8_9 e
example : tests check_9c8449e245f8_9 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

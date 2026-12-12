import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《太原市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b02e35c14
原文节选
第七条（节选）　中小学校、幼儿园布局专项规划应当报本级人民政府批准，并向社会公布后实施。
并列公开核对
-/
def check_664e89766914_7 : Rule := ⟨"中小学校、幼儿园布局专项规划", "报本级人民政府批准", .audience "向社会", "公布后实施"⟩
theorem rule_664e89766914_7 (e : Evidence) :
    review check_664e89766914_7 e = .met ↔ fulfilled check_664e89766914_7 e :=
  met_iff check_664e89766914_7 e
example : tests check_664e89766914_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《太原市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b02e35c14
原文节选
第九条（节选）　市、县（市）教育行政部门应当会同本级规划行政部门、国土行政部门，每二年组织对中小学校、幼儿园布局专项规划实施情况进行评估，并提出评估报告。
并列行为核对
-/
def check_664e89766914_9 : Rule := ⟨"市、县（市）教育行政部门", "会同本级规划行政部门、国土行政部门，每二年组织对中小学校、幼儿园布局专项规划实施情况进行评估", .none, "提出评估报告"⟩
theorem rule_664e89766914_9 (e : Evidence) :
    review check_664e89766914_9 e = .met ↔ fulfilled check_664e89766914_9 e :=
  met_iff check_664e89766914_9 e
example : tests check_664e89766914_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《太原市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a4057d72d3137
原文节选
第五十二条（节选）　对可能危及消费者人身安全的体育经营项目，应当由经营者向消费者作出明确警示和真实说明，配备相适应的专业技术人员，并采取相应的防范措施防止危险的发生。
并列行为核对
-/
def check_c7284fbcbe79_52 : Rule := ⟨"对可能危及消费者人身安全的体育经营项目，", "由经营者向消费者作出明确警示和真实说明，配备相适应的专业技术人员", .none, "采取相应的防范措施防止危险的发生"⟩
theorem rule_c7284fbcbe79_52 (e : Evidence) :
    review check_c7284fbcbe79_52 e = .met ↔ fulfilled check_c7284fbcbe79_52 e :=
  met_iff check_c7284fbcbe79_52 e
example : tests check_c7284fbcbe79_52 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《太原市促进文化产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aba535bc0
原文节选
第二十条（节选）　市、县（市、区）人民政府应当按照城市总体规划，在新城建设、旧城改造和古城发掘中，优先考虑文化产业发展用地，并完善配套服务设施。
并列行为核对
-/
def check_d51a232df57c_20 : Rule := ⟨"市、县（市、区）人民政府", "按照城市总体规划，在新城建设、旧城改造和古城发掘中，优先考虑文化产业发展用地", .none, "完善配套服务设施"⟩
theorem rule_d51a232df57c_20 (e : Evidence) :
    review check_d51a232df57c_20 e = .met ↔ fulfilled check_d51a232df57c_20 e :=
  met_iff check_d51a232df57c_20 e
example : tests check_d51a232df57c_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《太原市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877a0773592
原文节选
第十一条（节选）　公园应当设置防灾避难场所，并按照国家规定配套建设相应设施。
并列行为核对
-/
def check_22daefde6d10_11 : Rule := ⟨"公园", "设置防灾避难场所", .none, "按照国家规定配套建设相应设施"⟩
theorem rule_22daefde6d10_11 (e : Evidence) :
    review check_22daefde6d10_11 e = .met ↔ fulfilled check_22daefde6d10_11 e :=
  met_iff check_22daefde6d10_11 e
example : tests check_22daefde6d10_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《太原市养老机构条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd5375e07
原文节选
第十八条（节选）　设立养老机构，应当符合法律、法规规定条件和养老服务设施布局专项规划,并依法办理许可和登记手续。
并列依据核对
-/
def check_b05487710c02_18 : Rule := ⟨"设立养老机构，", "符合法律、法规规定条件和养老服务设施布局专项规划,", .legalBasis "依法", "办理许可和登记手续"⟩
theorem rule_b05487710c02_18 (e : Evidence) :
    review check_b05487710c02_18 e = .met ↔ fulfilled check_b05487710c02_18 e :=
  met_iff check_b05487710c02_18 e
example : tests check_b05487710c02_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《太原市养老机构条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cd5375e07
原文节选
第五十四条（节选）　养老机构接受捐赠款物的使用和管理，应当依照有关公益事业捐赠的法律、法规执行，并接受有关部门和社会、捐赠人的监督。
并列行为核对
-/
def check_b05487710c02_54 : Rule := ⟨"养老机构接受捐赠款物的使用和管理，", "依照有关公益事业捐赠的法律、法规执行", .none, "接受有关部门和社会、捐赠人的监督"⟩
theorem rule_b05487710c02_54 (e : Evidence) :
    review check_b05487710c02_54 e = .met ↔ fulfilled check_b05487710c02_54 e :=
  met_iff check_b05487710c02_54 e
example : tests check_b05487710c02_54 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文节选
第四十一条（节选）　申请人应当书面承诺该经营场所符合有关规定要求，在方位示意图中标明经营区域和面积等经营场所信息，并对承诺的真实性、合法性、完整性负责，
并列行为核对
-/
def check_76cfd516c917_41 : Rule := ⟨"申请人", "书面承诺该经营场所符合有关规定要求，在方位示意图中标明经营区域和面积等经营场所信息", .none, "对承诺的真实性、合法性、完整性负责"⟩
theorem rule_76cfd516c917_41 (e : Evidence) :
    review check_76cfd516c917_41 e = .met ↔ fulfilled check_76cfd516c917_41 e :=
  met_iff check_76cfd516c917_41 e
example : tests check_76cfd516c917_41 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《太原市农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128170abc57a6
原文节选
第二十七条（节选）　市、县（市、区）人民政府的扶持资金应当用于支持农民专业合作社开展信息交流、成员培训、农产品质量标准与认证、农业生产基础设施建设、市场营销和农业技术创新与推广等服务，并对扶持资金的使用情况加强监督。
并列行为核对
-/
def check_e843eefbe43f_27 : Rule := ⟨"市、县（市、区）人民政府的扶持资金", "用于支持农民专业合作社开展信息交流、成员培训、农产品质量标准与认证、农业生产基础设施建设、市场营销和农业技术创新与推广等服务", .none, "对扶持资金的使用情况加强监督"⟩
theorem rule_e843eefbe43f_27 (e : Evidence) :
    review check_e843eefbe43f_27 e = .met ↔ fulfilled check_e843eefbe43f_27 e :=
  met_iff check_e843eefbe43f_27 e
example : tests check_e843eefbe43f_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《太原市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c796d5da2
原文节选
第二十一条（节选）　规划部门在编制城乡控制性详细规划时，应当依据保护技术规范合理避让古树名木，并在古树名木周围划出一定的建设控制地带，
并列行为核对
-/
def check_0b4e1c458090_21 : Rule := ⟨"规划部门在编制城乡控制性详细规划时，", "依据保护技术规范合理避让古树名木", .none, "在古树名木周围划出一定的建设控制地带"⟩
theorem rule_0b4e1c458090_21 (e : Evidence) :
    review check_0b4e1c458090_21 e = .met ↔ fulfilled check_0b4e1c458090_21 e :=
  met_iff check_0b4e1c458090_21 e
example : tests check_0b4e1c458090_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《太原市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56baafcb2cfc
原文节选
第九条（节选）　城市供水水源应当优先利用地表水源，严格控制使用并保护地下水源。
并列行为核对
-/
def check_ab59f7882512_9 : Rule := ⟨"城市供水水源", "优先利用地表水源，严格控制使用", .none, "保护地下水源"⟩
theorem rule_ab59f7882512_9 (e : Evidence) :
    review check_ab59f7882512_9 e = .met ↔ fulfilled check_ab59f7882512_9 e :=
  met_iff check_ab59f7882512_9 e
example : tests check_ab59f7882512_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《太原市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c83075dae
原文节选
第二十五条（节选）　在城市桥梁上架设市政管线、电力线、电信线等，应当先由城市桥梁原设计单位提出技术安全意见，并报城市桥梁行政主管部门同意。
并列行为核对
-/
def check_51625aff058f_25 : Rule := ⟨"在城市桥梁上架设市政管线、电力线、电信线等，", "先由城市桥梁原设计单位提出技术安全意见", .none, "报城市桥梁行政主管部门同意"⟩
theorem rule_51625aff058f_25 (e : Evidence) :
    review check_51625aff058f_25 e = .met ↔ fulfilled check_51625aff058f_25 e :=
  met_iff check_51625aff058f_25 e
example : tests check_51625aff058f_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《太原市城市规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870c3202edb
原文节选
第四十三条（节选）　在城市规划区内进行建设的单位和个人，应当接受规划执法人员的监督检查，并将建设工程规划许可证内容向社会公示。
并列行为核对
-/
def check_177735afc76c_43 : Rule := ⟨"在城市规划区内进行建设的单位和个人，", "接受规划执法人员的监督检查", .none, "将建设工程规划许可证内容向社会公示"⟩
theorem rule_177735afc76c_43 (e : Evidence) :
    review check_177735afc76c_43 e = .met ↔ fulfilled check_177735afc76c_43 e :=
  met_iff check_177735afc76c_43 e
example : tests check_177735afc76c_43 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《太原市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128713cad2f54
原文节选
第十四条（节选）　城市道路的建设、养护、维修、挖掘施工现场应当设置明显施工标志，并采取安全施工措施。
并列行为核对
-/
def check_4875b17260ec_14 : Rule := ⟨"城市道路的建设、养护、维修、挖掘施工现场", "设置明显施工标志", .none, "采取安全施工措施"⟩
theorem rule_4875b17260ec_14 (e : Evidence) :
    review check_4875b17260ec_14 e = .met ↔ fulfilled check_4875b17260ec_14 e :=
  met_iff check_4875b17260ec_14 e
example : tests check_4875b17260ec_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《太原市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1809ca2f41538
原文节选
第二十条（节选）　储油储气库、加油加气站及使用油罐车、气罐车的单位应当安装油气回收设施并保持正常运行，
并列行为核对
-/
def check_a835eea91058_20 : Rule := ⟨"储油储气库、加油加气站及使用油罐车、气罐车的单位", "安装油气回收设施", .none, "保持正常运行"⟩
theorem rule_a835eea91058_20 (e : Evidence) :
    review check_a835eea91058_20 e = .met ↔ fulfilled check_a835eea91058_20 e :=
  met_iff check_a835eea91058_20 e
example : tests check_a835eea91058_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《太原市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181883217dd01888964f60f7dd4
原文节选
第三十四条（节选）　学校开展体育教学和体育活动，应当符合课程标准、体育运动规律和有关项目规则，并对学生进行相应的安全教育，
并列行为核对
-/
def check_be0e44880a10_34 : Rule := ⟨"学校开展体育教学和体育活动，", "符合课程标准、体育运动规律和有关项目规则", .none, "对学生进行相应的安全教育"⟩
theorem rule_be0e44880a10_34 (e : Evidence) :
    review check_be0e44880a10_34 e = .met ↔ fulfilled check_be0e44880a10_34 e :=
  met_iff check_be0e44880a10_34 e
example : tests check_be0e44880a10_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《太原市客运出租汽车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc74e2ed80530
原文节选
第七条（节选）　市、县（市）交通运输行政主管部门应当根据经济社会发展和城乡交通状况确定客运出租汽车运力投放，并按照总量调控、适度发展的原则制定投放计划，
并列行为核对
-/
def check_3d90e3285a65_7 : Rule := ⟨"市、县（市）交通运输行政主管部门", "根据经济社会发展和城乡交通状况确定客运出租汽车运力投放", .none, "按照总量调控、适度发展的原则制定投放计划"⟩
theorem rule_3d90e3285a65_7 (e : Evidence) :
    review check_3d90e3285a65_7 e = .met ↔ fulfilled check_3d90e3285a65_7 e :=
  met_iff check_3d90e3285a65_7 e
example : tests check_3d90e3285a65_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《太原市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612879251c3686
原文节选
第四十八条（节选）　凡从事经营性市容和环境卫生服务业的单位和个人，应当经市、县（市）市容环境卫生主管部门审查同意，并按照规定办理有关手续。
并列行为核对
-/
def check_978e1ca95937_48 : Rule := ⟨"凡从事经营性市容和环境卫生服务业的单位和个人，", "经市、县（市）市容环境卫生主管部门审查同意", .none, "按照规定办理有关手续"⟩
theorem rule_978e1ca95937_48 (e : Evidence) :
    review check_978e1ca95937_48 e = .met ↔ fulfilled check_978e1ca95937_48 e :=
  met_iff check_978e1ca95937_48 e
example : tests check_978e1ca95937_48 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《太原市拥军优属规定》
https://flk.npc.gov.cn/detail?id=ff8081819223a41001922740f2ed0b04
原文节选
第二十五条（节选）　接收单位对因战、因公伤残的退役军人，应当安排力所能及的工作，并保证享受与所在单位因公致残人员同等的工资、福利和医疗待遇，
并列行为核对
-/
def check_7eeae4dcf4f9_25 : Rule := ⟨"接收单位对因战、因公伤残的退役军人，", "安排力所能及的工作", .none, "保证享受与所在单位因公致残人员同等的工资、福利和医疗待遇"⟩
theorem rule_7eeae4dcf4f9_25 (e : Evidence) :
    review check_7eeae4dcf4f9_25 e = .met ↔ fulfilled check_7eeae4dcf4f9_25 e :=
  met_iff check_7eeae4dcf4f9_25 e
example : tests check_7eeae4dcf4f9_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《太原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b57490095
原文节选
第二十八条（节选）　道路广场、公园绿地、商业经营场所、文化娱乐活动场所、体育活动场所、医院、住宅小区等公共场所应当按照规定的标准配套建设公共厕所并保持开放。
并列行为核对
-/
def check_d817394c7037_28 : Rule := ⟨"道路广场、公园绿地、商业经营场所、文化娱乐活动场所、体育活动场所、医院、住宅小区等公共场所", "按照规定的标准配套建设公共厕所", .none, "保持开放"⟩
theorem rule_d817394c7037_28 (e : Evidence) :
    review check_d817394c7037_28 e = .met ↔ fulfilled check_d817394c7037_28 e :=
  met_iff check_d817394c7037_28 e
example : tests check_d817394c7037_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《太原市晋祠保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2777e30d0eae
原文节选
第十三条（节选）　在晋祠保护区内拍摄电影、电视，应当经市文物行政管理部门同意，并在管理人员的监督下进行。
并列行为核对
-/
def check_b1be7eda5f05_13 : Rule := ⟨"在晋祠保护区内拍摄电影、电视，", "经市文物行政管理部门同意", .none, "在管理人员的监督下进行"⟩
theorem rule_b1be7eda5f05_13 (e : Evidence) :
    review check_b1be7eda5f05_13 e = .met ↔ fulfilled check_b1be7eda5f05_13 e :=
  met_iff check_b1be7eda5f05_13 e
example : tests check_b1be7eda5f05_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《太原市晋祠泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1809ff3281610
原文节选
第十七条（节选）　在二级保护区、三级保护区内开山采石，应当报具有审批权限的部门批准，并向所在县（市、区）水行政主管部门备案。
并列行为核对
-/
def check_5289593fbb88_17 : Rule := ⟨"在二级保护区、三级保护区内开山采石，", "报具有审批权限的部门批准", .none, "向所在县（市、区）水行政主管部门备案"⟩
theorem rule_5289593fbb88_17 (e : Evidence) :
    review check_5289593fbb88_17 e = .met ↔ fulfilled check_5289593fbb88_17 e :=
  met_iff check_5289593fbb88_17 e
example : tests check_5289593fbb88_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《太原市晋阳湖生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dc758b63f0405
原文节选
第十四条（节选）　晋阳湖水质标准，应当达到国家地表水环境质量四类标准，并逐步达到三类及以上水质标准。
并列行为核对
-/
def check_d7d3b02e592c_14 : Rule := ⟨"晋阳湖水质标准，", "达到国家地表水环境质量四类标准", .none, "逐步达到三类及以上水质标准"⟩
theorem rule_d7d3b02e592c_14 (e : Evidence) :
    review check_d7d3b02e592c_14 e = .met ↔ fulfilled check_d7d3b02e592c_14 e :=
  met_iff check_d7d3b02e592c_14 e
example : tests check_d7d3b02e592c_14 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《太原市森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c89235bc
原文节选
第十一条（节选）　进入森林防火区进行勘察和施工等活动，应当依法向有关部门办理审批手续，并采取相应的防火措施。
并列行为核对
-/
def check_79e935a19015_11 : Rule := ⟨"进入森林防火区进行勘察和施工等活动，", "依法向有关部门办理审批手续", .none, "采取相应的防火措施"⟩
theorem rule_79e935a19015_11 (e : Evidence) :
    review check_79e935a19015_11 e = .met ↔ fulfilled check_79e935a19015_11 e :=
  met_iff check_79e935a19015_11 e
example : tests check_79e935a19015_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《太原市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32
原文节选
第七条（节选）　残疾人事业专项资金应当专款专用，并接受财政、审计等部门的监督检查。
并列行为核对
-/
def check_5adcd3d18e69_7 : Rule := ⟨"残疾人事业专项资金", "专款专用", .none, "接受财政、审计等部门的监督检查"⟩
theorem rule_5adcd3d18e69_7 (e : Evidence) :
    review check_5adcd3d18e69_7 e = .met ↔ fulfilled check_5adcd3d18e69_7 e :=
  met_iff check_5adcd3d18e69_7 e
example : tests check_5adcd3d18e69_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《太原市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c31d05d52
原文节选
第十六条（节选）　公民参加献血，其所在单位应当予以支持，并提供便利条件。
并列行为核对
-/
def check_0d1e46b165a9_16 : Rule := ⟨"公民参加献血，其所在单位", "予以支持", .none, "提供便利条件"⟩
theorem rule_0d1e46b165a9_16 (e : Evidence) :
    review check_0d1e46b165a9_16 e = .met ↔ fulfilled check_0d1e46b165a9_16 e :=
  met_iff check_0d1e46b165a9_16 e
example : tests check_0d1e46b165a9_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《太原市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cb6d5a4222e7b
原文节选
第三十三条（节选）　电梯检验、检测机构及其工作人员应当依法从事电梯检验、检测活动，并在出具检验、检测报告后二十四小时内，
并列行为核对
-/
def check_efcbc5125ba5_33 : Rule := ⟨"电梯检验、检测机构及其工作人员", "依法从事电梯检验、检测活动", .none, "在出具检验、检测报告后二十四小时内"⟩
theorem rule_efcbc5125ba5_33 (e : Evidence) :
    review check_efcbc5125ba5_33 e = .met ↔ fulfilled check_efcbc5125ba5_33 e :=
  met_iff check_efcbc5125ba5_33 e
example : tests check_efcbc5125ba5_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《太原市科学技术经费投入和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871f3143000
原文节选
第三十四条（节选）　企事业单位建立的技术开发基金应当专户储存，专款专用，并接受科技行政部门和有关部门的监督。
并列行为核对
-/
def check_7aa0757f96b2_34 : Rule := ⟨"企事业单位建立的技术开发基金", "专户储存，专款专用", .none, "接受科技行政部门和有关部门的监督"⟩
theorem rule_7aa0757f96b2_34 (e : Evidence) :
    review check_7aa0757f96b2_34 e = .met ↔ fulfilled check_7aa0757f96b2_34 e :=
  met_iff check_7aa0757f96b2_34 e
example : tests check_7aa0757f96b2_34 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《太原市科技资源开放共享条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281981015a5b
原文节选
第十五条（节选）　科技主管部门应当组织有关专家，在共享服务时间、服务质量、功能开放、人才培养等方面定期对加入科技基础条件平台的科技资源拥有者进行评估，并将评估结果向社会公布。
并列行为核对
-/
def check_1e83094b3ac4_15 : Rule := ⟨"科技主管部门", "组织有关专家，在共享服务时间、服务质量、功能开放、人才培养等方面定期对加入科技基础条件平台的科技资源拥有者进行评估", .none, "将评估结果向社会公布"⟩
theorem rule_1e83094b3ac4_15 (e : Evidence) :
    review check_1e83094b3ac4_15 e = .met ↔ fulfilled check_1e83094b3ac4_15 e :=
  met_iff check_1e83094b3ac4_15 e
example : tests check_1e83094b3ac4_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第十九条（节选）　市人民政府向市人民代表大会及其常务委员会提出的法规草案，在提请审议前，应当协调做好相关职能部门、执法主体的职责划分工作，并将有关情况向市人民代表大会常务委员会作出说明。
并列行为核对
-/
def check_ed9f88aacf0d_19 : Rule := ⟨"市人民政府向市人民代表大会及其常务委员会提出的法规草案，在提请审议前，", "协调做好相关职能部门、执法主体的职责划分工作", .none, "将有关情况向市人民代表大会常务委员会作出说明"⟩
theorem rule_ed9f88aacf0d_19 (e : Evidence) :
    review check_ed9f88aacf0d_19 e = .met ↔ fulfilled check_ed9f88aacf0d_19 e :=
  met_iff check_ed9f88aacf0d_19 e
example : tests check_ed9f88aacf0d_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第四十三条（节选）　市人民代表大会常务委员会应当在法规表决前，将法规草案送省人民代表大会常务委员会组成人员征求意见，并反馈采纳情况。
并列行为核对
-/
def check_ed9f88aacf0d_43 : Rule := ⟨"市人民代表大会常务委员会", "在法规表决前，将法规草案送省人民代表大会常务委员会组成人员征求意见", .none, "反馈采纳情况"⟩
theorem rule_ed9f88aacf0d_43 (e : Evidence) :
    review check_ed9f88aacf0d_43 e = .met ↔ fulfilled check_ed9f88aacf0d_43 e :=
  met_iff check_ed9f88aacf0d_43 e
example : tests check_ed9f88aacf0d_43 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第六十六条（节选）　提出法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_ed9f88aacf0d_66 : Rule := ⟨"提出法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_ed9f88aacf0d_66 (e : Evidence) :
    review check_ed9f88aacf0d_66 e = .met ↔ fulfilled check_ed9f88aacf0d_66 e :=
  met_iff check_ed9f88aacf0d_66 e
example : tests check_ed9f88aacf0d_66 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《太原市老年人权益保障办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e815501695b22d53b3853
原文节选
第二十六条（节选）　市、县(市、区)人民政府应当重视发展老年教育事业，根据实际情况开办多种形式的老年学校，并鼓励和指导社会力量办好各类老年学校。
并列行为核对
-/
def check_8a3ff8ccc4bd_26 : Rule := ⟨"市、县(市、区)人民政府", "重视发展老年教育事业，根据实际情况开办多种形式的老年学校", .none, "鼓励和指导社会力量办好各类老年学校"⟩
theorem rule_8a3ff8ccc4bd_26 (e : Evidence) :
    review check_8a3ff8ccc4bd_26 e = .met ↔ fulfilled check_8a3ff8ccc4bd_26 e :=
  met_iff check_8a3ff8ccc4bd_26 e
example : tests check_8a3ff8ccc4bd_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

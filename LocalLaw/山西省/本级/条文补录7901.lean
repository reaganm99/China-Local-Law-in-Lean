import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《山西省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e0fd3504
原文节选
第四条（节选）　居民会议是居民自治的组织形式，具有以下职权:（一）听取和批准居民委员会的工作报告;（二）制定居民公约和作出决议;（三）补选和撤换居民委员会成员;（四）讨论和决定有关兴办公共事务和公益事业以及资金筹集办法;（五）监督居民委员会兴办的便民利民服务事业;（六）审议居民委员会的财务收支情况;（七）讨论和决定涉及本居住地区居民利益的有关其他事项。
逐项权利行使核对
-/
def check_01a905e14c02_4 : Rule :=
  ⟨"居民会议是居民自治的组织形式，具有以下职权:", .right, "听取和批准居民委员会的工作报告", "制定居民公约和作出决议", ["补选和撤换居民委员会成员",
   "讨论和决定有关兴办公共事务和公益事业以及资金筹集办法",
   "监督居民委员会兴办的便民利民服务事业",
   "审议居民委员会的财务收支情况",
   "讨论和决定涉及本居住地区居民利益的有关其他事项"]⟩
theorem rule_01a905e14c02_4 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_01a905e14c02_4 s xs = hit check_01a905e14c02_4.mode ↔
      s = .yes ∧ xs.length = count check_01a905e14c02_4 ∧ witness check_01a905e14c02_4.mode ∈ xs :=
  hit_iff check_01a905e14c02_4 s xs
example : tests check_01a905e14c02_4 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .exercised, .notExercised, .exercised, .exercised, .exercised, .pending, .exercised, .notExercised] := by rfl

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第四十一条（节选）　驾驶非机动车应当遵守下列规定:（一）在非机动车道内不得逆向行驶;（二）在与行人混行的道路上或者行经人行横道时避让行人;（三）不得在车行道内滞留;（四）自行车、电动自行车、人力三轮车在人行道、人行横道上，不得骑行。
逐项履行和适用性核对
-/
def check_4729a5747ba5_41 : Rule :=
  ⟨"驾驶非机动车应当遵守下列规定:", .joint, "在非机动车道内不得逆向行驶", "在与行人混行的道路上或者行经人行横道时避让行人", ["不得在车行道内滞留",
   "自行车、电动自行车、人力三轮车在人行道、人行横道上，不得骑行"]⟩
theorem rule_4729a5747ba5_41 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_4729a5747ba5_41 s xs = hit check_4729a5747ba5_41.mode ↔
      s = .yes ∧ xs.length = count check_4729a5747ba5_41 ∧ witness check_4729a5747ba5_41.mode ∈ xs :=
  hit_iff check_4729a5747ba5_41 s xs
example : tests check_4729a5747ba5_41 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《山西省工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128076f2e4941
原文节选
第十六条（节选）　禁止下列招标人或者招标代理机构与投标人串通投标行为:（一）在开标前开启投标文件，并将投标文件内容告知其他投标人，或者协助投标人撤换、更改投标文件;（二）向投标人泄露标底;（三）与投标人商定，投标时压低或者抬高标价;（四）预先内定中标人;（五）其他串通投标行为。
逐项禁止与行为发生核对
-/
def check_18b91f7b3923_16 : Rule :=
  ⟨"禁止下列招标人或者招标代理机构与投标人串通投标行为:", .ban, "在开标前开启投标文件，并将投标文件内容告知其他投标人，或者协助投标人撤换、更改投标文件", "向投标人泄露标底", ["与投标人商定，投标时压低或者抬高标价",
   "预先内定中标人",
   "其他串通投标行为"]⟩
theorem rule_18b91f7b3923_16 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_18b91f7b3923_16 s xs = hit check_18b91f7b3923_16.mode ↔
      s = .yes ∧ xs.length = count check_18b91f7b3923_16 ∧ witness check_18b91f7b3923_16.mode ∈ xs :=
  hit_iff check_18b91f7b3923_16 s xs
example : tests check_18b91f7b3923_16 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .prohibited, .clear, .prohibited, .prohibited, .prohibited, .pending, .prohibited, .clear] := by rfl

/- 《山西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f89169091b6a
原文节选
第十八条（节选）　有下列情形之一的，应当签订志愿服务书面协议:（一）志愿服务可能造成一定人身危险的；（二）开展涉外志愿服务活动的；（三）志愿服务期限在一个月以上的；（四）为大型活动提供志愿服务的；（五）组织志愿者在本省行政区域外开展志愿服务活动的；（六）任何一方要求签订书面协议的。
择一事由和适用性核对
-/
def check_ff656b7e3f30_18 : Rule :=
  ⟨"有下列情形之一的，应当签订志愿服务书面协议:", .trigger, "志愿服务可能造成一定人身危险的", "开展涉外志愿服务活动的", ["志愿服务期限在一个月以上的",
   "为大型活动提供志愿服务的",
   "组织志愿者在本省行政区域外开展志愿服务活动的",
   "任何一方要求签订书面协议的"]⟩
theorem rule_ff656b7e3f30_18 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_ff656b7e3f30_18 s xs = hit check_ff656b7e3f30_18.mode ↔
      s = .yes ∧ xs.length = count check_ff656b7e3f30_18 ∧ witness check_ff656b7e3f30_18.mode ∈ xs :=
  hit_iff check_ff656b7e3f30_18 s xs
example : tests check_ff656b7e3f30_18 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《山西省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128621a08212d
原文节选
第十一条（节选）　设立技术贸易机构，应当具备下列条件:（一）有自己的名称和场所;（二）有明确的技术经营方向和范围;（三）有与业务范围相适应的专业技术人员和管理人员;（四）有与业务范围相适应并能独立支配的财产和资金;（五）有关法律、法规规定的其他条件。
逐项履行和适用性核对
-/
def check_6dd7ebcc7278_11 : Rule :=
  ⟨"设立技术贸易机构，应当具备下列条件:", .joint, "有自己的名称和场所", "有明确的技术经营方向和范围", ["有与业务范围相适应的专业技术人员和管理人员",
   "有与业务范围相适应并能独立支配的财产和资金",
   "有关法律、法规规定的其他条件"]⟩
theorem rule_6dd7ebcc7278_11 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_6dd7ebcc7278_11 s xs = hit check_6dd7ebcc7278_11.mode ↔
      s = .yes ∧ xs.length = count check_6dd7ebcc7278_11 ∧ witness check_6dd7ebcc7278_11.mode ∈ xs :=
  hit_iff check_6dd7ebcc7278_11 s xs
example : tests check_6dd7ebcc7278_11 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《山西省清真食品监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa3da63b03
原文节选
第十条（节选）　生产经营清真食品的企业，除具备法律、法规规定的食品生产经营条件外，还应当具备下列条件:（一）企业负责人中有具有清真饮食习惯的少数民族公民;（二）屠宰禽畜的，屠宰人员是具有清真饮食习惯的少数民族公民，并且有县级以上人民政府民族事务行政主管部门委托的有关社会团体出具的证明;（三）在原料采购、主要制作、仓库保管、食品押运等岗位上，配备具有清真饮食习惯的少数民族公民;（四）有专用的清真食品运输车辆、计量器具、检验工具、储藏器具和销售场地;（五）从事清真食品生产的，有专用的生产场区。
逐项履行和适用性核对
-/
def check_81b35950058a_10 : Rule :=
  ⟨"生产经营清真食品的企业，除具备法律、法规规定的食品生产经营条件外，还应当具备下列条件:", .joint, "企业负责人中有具有清真饮食习惯的少数民族公民", "屠宰禽畜的，屠宰人员是具有清真饮食习惯的少数民族公民，并且有县级以上人民政府民族事务行政主管部门委托的有关社会团体出具的证明", ["在原料采购、主要制作、仓库保管、食品押运等岗位上，配备具有清真饮食习惯的少数民族公民",
   "有专用的清真食品运输车辆、计量器具、检验工具、储藏器具和销售场地",
   "从事清真食品生产的，有专用的生产场区"]⟩
theorem rule_81b35950058a_10 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_81b35950058a_10 s xs = hit check_81b35950058a_10.mode ↔
      s = .yes ∧ xs.length = count check_81b35950058a_10 ∧ witness check_81b35950058a_10.mode ∈ xs :=
  hit_iff check_81b35950058a_10 s xs
example : tests check_81b35950058a_10 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement

import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《南京市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dac31419a5
原文节选
第十五条（节选）　有下列情形之一的，可以申请提取本人住房公积金：（一）购买、建造、翻建、大修自住住房的；（二）离休、退休的；（三）部分或者完全丧失劳动能力，并与单位终止劳动关系的；（四）出境定居的；（五）偿还购房贷款本息的；（六）房租超出家庭工资收入的规定比例的；（七）与单位终止劳动关系，且户口迁出本市或者户口不在本市的；（八）国务院《住房公积金管理条例》等法律法规规定的其他情形。
择一事由和适用性核对
-/
def check_3bb4f3e4859a_15 : Rule :=
  ⟨"有下列情形之一的，可以申请提取本人住房公积金：", .trigger, "购买、建造、翻建、大修自住住房的", "离休、退休的", ["部分或者完全丧失劳动能力，并与单位终止劳动关系的",
   "出境定居的",
   "偿还购房贷款本息的",
   "房租超出家庭工资收入的规定比例的",
   "与单位终止劳动关系，且户口迁出本市或者户口不在本市的",
   "国务院《住房公积金管理条例》等法律法规规定的其他情形"]⟩
theorem rule_3bb4f3e4859a_15 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_3bb4f3e4859a_15 s xs = hit check_3bb4f3e4859a_15.mode ↔
      s = .yes ∧ xs.length = count check_3bb4f3e4859a_15 ∧ witness check_3bb4f3e4859a_15.mode ∈ xs :=
  hit_iff check_3bb4f3e4859a_15 s xs
example : tests check_3bb4f3e4859a_15 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《南京市国家公祭保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df8f63fb42c7
原文节选
第二十三条（节选）　举行悼念活动或者参观国家公祭设施时，应当真诚缅怀逝者，遵守下列规定：（一）保持安静肃穆，不得嬉闹喧哗；（二）爱护历史文物，不得亵渎、损毁国家公祭设施；（三）衣着端庄得体，不得身着、佩戴与国家公祭设施环境、氛围不符的服饰、图标；（四）服从组织引导，不得扰乱公共秩序；（五）国家公祭设施的其他管理规定。
逐项履行和适用性核对
-/
def check_b818cb4a569f_23 : Rule :=
  ⟨"举行悼念活动或者参观国家公祭设施时，应当真诚缅怀逝者，遵守下列规定：", .joint, "保持安静肃穆，不得嬉闹喧哗", "爱护历史文物，不得亵渎、损毁国家公祭设施", ["衣着端庄得体，不得身着、佩戴与国家公祭设施环境、氛围不符的服饰、图标",
   "服从组织引导，不得扰乱公共秩序",
   "国家公祭设施的其他管理规定"]⟩
theorem rule_b818cb4a569f_23 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_b818cb4a569f_23 s xs = hit check_b818cb4a569f_23.mode ↔
      s = .yes ∧ xs.length = count check_b818cb4a569f_23 ∧ witness check_b818cb4a569f_23.mode ∈ xs :=
  hit_iff check_b818cb4a569f_23 s xs
example : tests check_b818cb4a569f_23 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《南京市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe8fc93626e
原文节选
第三十一条（节选）　有下列情形之一的，可以申请大修剪、移植树木:（一）城市公共基础建设需要的；（二）严重影响相邻建筑物采光、通风、通行的；（三）对人身安全或者其他设施构成威胁的；（四）其他符合法定条件的情形。
择一事由和适用性核对
-/
def check_6b6011b9f5ed_31 : Rule :=
  ⟨"有下列情形之一的，可以申请大修剪、移植树木:", .trigger, "城市公共基础建设需要的", "严重影响相邻建筑物采光、通风、通行的", ["对人身安全或者其他设施构成威胁的",
   "其他符合法定条件的情形"]⟩
theorem rule_6b6011b9f5ed_31 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_6b6011b9f5ed_31 s xs = hit check_6b6011b9f5ed_31.mode ↔
      s = .yes ∧ xs.length = count check_6b6011b9f5ed_31 ∧ witness check_6b6011b9f5ed_31.mode ∈ xs :=
  hit_iff check_6b6011b9f5ed_31 s xs
example : tests check_6b6011b9f5ed_31 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《南京市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc443f7023098
原文节选
第十四条（节选）　燃气经营者应当具备本条例和有关法律、法规、国家标准或者行业标准规定的安全生产条件，并遵守下列规定：（一）建立并落实企业安全生产管理制度，按照国家规定的标准和程序提取并使用企业安全生产费用；（二）建立并落实用户服务制度，与燃气用户建立供气用气合同关系，明确双方权利义务，实行用户档案管理和实名制销售；（三）供应的燃气质量符合国家标准，并向社会公布其组分、热值、压力等指标；（四）燃气价格和服务项目的收费应当符合发展和改革行政主管部门的有关规定，并公示其收费标准；（五）按照规定向燃气主管部门报送上一年度企业年度报告以及统计报表；（六）设置并向社会公布二十四小时服务电话，为燃气用户咨询、投诉、报修和其他服务提供便利；（七）加强对燃气使用安全的服务指导和技术保障。
逐项履行和适用性核对
-/
def check_13a148e8e314_14 : Rule :=
  ⟨"燃气经营者应当具备本条例和有关法律、法规、国家标准或者行业标准规定的安全生产条件，并遵守下列规定：", .joint, "建立并落实企业安全生产管理制度，按照国家规定的标准和程序提取并使用企业安全生产费用", "建立并落实用户服务制度，与燃气用户建立供气用气合同关系，明确双方权利义务，实行用户档案管理和实名制销售", ["供应的燃气质量符合国家标准，并向社会公布其组分、热值、压力等指标",
   "燃气价格和服务项目的收费应当符合发展和改革行政主管部门的有关规定，并公示其收费标准",
   "按照规定向燃气主管部门报送上一年度企业年度报告以及统计报表",
   "设置并向社会公布二十四小时服务电话，为燃气用户咨询、投诉、报修和其他服务提供便利",
   "加强对燃气使用安全的服务指导和技术保障"]⟩
theorem rule_13a148e8e314_14 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_13a148e8e314_14 s xs = hit check_13a148e8e314_14.mode ↔
      s = .yes ∧ xs.length = count check_13a148e8e314_14 ∧ witness check_13a148e8e314_14.mode ∈ xs :=
  hit_iff check_13a148e8e314_14 s xs
example : tests check_13a148e8e314_14 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《南京市鼓励和保护台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df0b4a1de0
原文节选
第十二条（节选）　有下列情况之一的，合营各方应当在合营合同中约定经营期限:（一）饭店、公寓、写字楼、娱乐、饮食、出租汽车、彩扩洗像、维修、咨询等服务性行业的；（二）土地开发及经营房地产的；（三）资源勘查开发的；（四）国家规定限制投资项目的；（五）国家其他法律、法规规定需要约定经营期限的。
择一事由和适用性核对
-/
def check_d2c817345546_12 : Rule :=
  ⟨"有下列情况之一的，合营各方应当在合营合同中约定经营期限:", .trigger, "饭店、公寓、写字楼、娱乐、饮食、出租汽车、彩扩洗像、维修、咨询等服务性行业的", "土地开发及经营房地产的", ["资源勘查开发的",
   "国家规定限制投资项目的",
   "国家其他法律、法规规定需要约定经营期限的"]⟩
theorem rule_d2c817345546_12 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_d2c817345546_12 s xs = hit check_d2c817345546_12.mode ↔
      s = .yes ∧ xs.length = count check_d2c817345546_12 ∧ witness check_d2c817345546_12.mode ∈ xs :=
  hit_iff check_d2c817345546_12 s xs
example : tests check_d2c817345546_12 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

end LocalLaw.Supplement

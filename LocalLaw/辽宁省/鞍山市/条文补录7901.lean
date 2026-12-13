import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文节选
第六十条（节选）　地方性法规有以下情况之一的，由常务委员会解释：（一）地方性法规的规定需要进一步明确具体含义的；（二）地方性法规制定后出现新的情况需要明确适用法规依据的。
择一事由和适用性核对
-/
def check_f9df89fcc933_60 : Rule :=
  ⟨"地方性法规有以下情况之一的，由常务委员会解释：", .trigger, "地方性法规的规定需要进一步明确具体含义的", "地方性法规制定后出现新的情况需要明确适用法规依据的", []⟩
theorem rule_f9df89fcc933_60 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_f9df89fcc933_60 s xs = hit check_f9df89fcc933_60.mode ↔
      s = .yes ∧ xs.length = count check_f9df89fcc933_60 ∧ witness check_f9df89fcc933_60.mode ∈ xs :=
  hit_iff check_f9df89fcc933_60 s xs
example : tests check_f9df89fcc933_60 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《鞍山市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cad0fa12b0
原文节选
第二十五条（节选）　职工有下列情形之一，并提供合法、有效证明的，可以提取和使用职工住房公积金账户内的存储余额：（一）购买、建造、翻建、大修自住住房的；（二）偿还个人住房贷款本息的；（三）离休、退休的；（四）完全丧失劳动能力，并与单位终止劳动关系的；（五）出国定居或者去港、澳、台定居的；（六）非本市常住户口与单位解除劳动关系后在本市未就业的；（七）房租超出家庭工资收入的规定比例的；（八）调往外省、市工作并同单位解除劳动关系的；（九）死亡的职工，具有合法继承人或者受遗赠人的；（十）与单位终止劳动关系，住房公积金转入市管理中心指定的账户集中封存满2年仍未重新就业的。
择一事由和适用性核对
-/
def check_ed219cc9e0fa_25 : Rule :=
  ⟨"职工有下列情形之一，并提供合法、有效证明的，可以提取和使用职工住房公积金账户内的存储余额：", .trigger, "购买、建造、翻建、大修自住住房的", "偿还个人住房贷款本息的", ["离休、退休的",
   "完全丧失劳动能力，并与单位终止劳动关系的",
   "出国定居或者去港、澳、台定居的",
   "非本市常住户口与单位解除劳动关系后在本市未就业的",
   "房租超出家庭工资收入的规定比例的",
   "调往外省、市工作并同单位解除劳动关系的",
   "死亡的职工，具有合法继承人或者受遗赠人的",
   "与单位终止劳动关系，住房公积金转入市管理中心指定的账户集中封存满2年仍未重新就业的"]⟩
theorem rule_ed219cc9e0fa_25 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_ed219cc9e0fa_25 s xs = hit check_ed219cc9e0fa_25.mode ↔
      s = .yes ∧ xs.length = count check_ed219cc9e0fa_25 ∧ witness check_ed219cc9e0fa_25.mode ∈ xs :=
  hit_iff check_ed219cc9e0fa_25 s xs
example : tests check_ed219cc9e0fa_25 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .triggered, .notTriggered, .triggered, .triggered, .triggered, .pending, .triggered, .notTriggered] := by rfl

/- 《鞍山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8c64af41285
原文节选
第二十三条（节选）　在市区内行驶的各种车辆应遵守下列规定：（一）轮胎沾有污物时，要冲洗处理干净，不带泥行驶，污染路面；（二）不沿途抛弃废弃物；（三）运载散体、流体和垃圾的车辆，必须有封闭苫盖设施；（四）畜力车进入市区内必须佩带粪兜和清扫工具。
逐项履行和适用性核对
-/
def check_04c0d6be4552_23 : Rule :=
  ⟨"在市区内行驶的各种车辆应遵守下列规定：", .joint, "轮胎沾有污物时，要冲洗处理干净，不带泥行驶，污染路面", "不沿途抛弃废弃物", ["运载散体、流体和垃圾的车辆，必须有封闭苫盖设施",
   "畜力车进入市区内必须佩带粪兜和清扫工具"]⟩
theorem rule_04c0d6be4552_23 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_04c0d6be4552_23 s xs = hit check_04c0d6be4552_23.mode ↔
      s = .yes ∧ xs.length = count check_04c0d6be4552_23 ∧ witness check_04c0d6be4552_23.mode ∈ xs :=
  hit_iff check_04c0d6be4552_23 s xs
example : tests check_04c0d6be4552_23 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《鞍山市城市道路挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019baafd172609c2
原文节选
第十八条（节选）　道路挖掘施工现场应当遵守下列规定：（一）在显著位置设置施工告示牌，告示牌载明项目名称、施工单位、施工范围、监理单位、施工现场负责人和电话、监督举报电话等信息，明确开工时间和恢复时间，并张贴市政设施建设类施工许可证复印件；（二）设置规范的安全封闭围挡设施，挖掘单位应当与修复单位做好封闭围挡设施的衔接，在修复单位进场施工后方可拆除。
逐项履行和适用性核对
-/
def check_b94fc1686d07_18 : Rule :=
  ⟨"道路挖掘施工现场应当遵守下列规定：", .joint, "在显著位置设置施工告示牌，告示牌载明项目名称、施工单位、施工范围、监理单位、施工现场负责人和电话、监督举报电话等信息，明确开工时间和恢复时间，并张贴市政设施建设类施工许可证复印件", "设置规范的安全封闭围挡设施，挖掘单位应当与修复单位做好封闭围挡设施的衔接，在修复单位进场施工后方可拆除", []⟩
theorem rule_b94fc1686d07_18 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_b94fc1686d07_18 s xs = hit check_b94fc1686d07_18.mode ↔
      s = .yes ∧ xs.length = count check_b94fc1686d07_18 ∧ witness check_b94fc1686d07_18.mode ∈ xs :=
  hit_iff check_b94fc1686d07_18 s xs
example : tests check_b94fc1686d07_18 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

/- 《鞍山市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0
原文节选
第二十九条（节选）　瓶装燃气经营者应当遵守下列规定：（一）建立健全用户服务信息系统，实行用户档案管理，推行实名制销售，并向用户发放供气使用凭证，定期向所在地燃气主管部门报送用户管理等信息；（二）不得用非法制造、非法改装以及报废的气瓶和超期限未检验或者检验不合格、不符合安全技术规范、无气瓶信息标志或者信息标志模糊不清的气瓶充装燃气，不得擅自为非自有气瓶充装燃气；（三）不得用移动式压力容器直接向气瓶充装燃气或者用气瓶相互倒灌燃气；（四）不得向未签订供用气合同的燃气用户提供瓶装燃气；（五）不得向餐饮用户提供气液两用瓶装燃气；（六）存放气瓶的场所与公共建筑和居民住宅建筑的距离应当符合国家和省规定的安全要求；（七）建立充装前后的检查、记录制度，并按照特种设备相关管理规定办理气瓶使用登记、定期检验。
逐项履行和适用性核对
-/
def check_8474f0cee302_29 : Rule :=
  ⟨"瓶装燃气经营者应当遵守下列规定：", .joint, "建立健全用户服务信息系统，实行用户档案管理，推行实名制销售，并向用户发放供气使用凭证，定期向所在地燃气主管部门报送用户管理等信息", "不得用非法制造、非法改装以及报废的气瓶和超期限未检验或者检验不合格、不符合安全技术规范、无气瓶信息标志或者信息标志模糊不清的气瓶充装燃气，不得擅自为非自有气瓶充装燃气", ["不得用移动式压力容器直接向气瓶充装燃气或者用气瓶相互倒灌燃气",
   "不得向未签订供用气合同的燃气用户提供瓶装燃气",
   "不得向餐饮用户提供气液两用瓶装燃气",
   "存放气瓶的场所与公共建筑和居民住宅建筑的距离应当符合国家和省规定的安全要求",
   "建立充装前后的检查、记录制度，并按照特种设备相关管理规定办理气瓶使用登记、定期检验"]⟩
theorem rule_8474f0cee302_29 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_8474f0cee302_29 s xs = hit check_8474f0cee302_29.mode ↔
      s = .yes ∧ xs.length = count check_8474f0cee302_29 ∧ witness check_8474f0cee302_29.mode ∈ xs :=
  hit_iff check_8474f0cee302_29 s xs
example : tests check_8474f0cee302_29 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement

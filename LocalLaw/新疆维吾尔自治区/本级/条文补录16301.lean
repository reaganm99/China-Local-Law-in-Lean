import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《新疆维吾尔自治区专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f4b13302
原文节选
第十条（节选）　专业技术人员接受继续教育应当履行下列义务：（一）遵守有关继续教育的法律、法规；（二）按照所在单位的安排，完成培训任务；
按引导语核对前两项义务
-/
def check_57e0f1838940_10 : Rule :=
  ⟨"专业技术人员接受继续教育应当履行下列义务", .must, "遵守有关继续教育的法律、法规", "按照所在单位的安排，完成培训任务"⟩
theorem rule_57e0f1838940_10 (e : Evidence) (i : Position) :
    review check_57e0f1838940_10 e i = .fulfilled ↔
    e.applies check_57e0f1838940_10 i (words check_57e0f1838940_10 i) = .yes ∧
    e.fact check_57e0f1838940_10 i (words check_57e0f1838940_10 i) = .yes :=
  positive_iff check_57e0f1838940_10 e i
example : tests check_57e0f1838940_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a635e3b7038
原文节选
第五十四条（节选）　县级以上人民政府中医药主管部门以及其他有关部门的工作人员违反本条例规定，有下列行为之一的，由本级人民政府或者上级人民政府有关部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任：（一）擅自合并、撤销政府举办的中医医疗机构或者改变其中医医疗性质的；（二）挪用中医药事业发展经费的；
按引导语核对前两项的归属
-/
def check_731d4972a73f_54 : Rule :=
  ⟨"县级以上人民政府中医药主管部门以及其他有关部门的工作人员违反本条例规定，有下列行为之一的，由本级人民政府或者上级人民政府有关部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任", .member, "擅自合并、撤销政府举办的中医医疗机构或者改变其中医医疗性质的", "挪用中医药事业发展经费的"⟩
theorem rule_731d4972a73f_54 (e : Evidence) (i : Position) :
    review check_731d4972a73f_54 e i = .listed ↔
    e.applies check_731d4972a73f_54 i (words check_731d4972a73f_54 i) = .yes ∧
    e.fact check_731d4972a73f_54 i (words check_731d4972a73f_54 i) = .yes :=
  positive_iff check_731d4972a73f_54 e i
example : tests check_731d4972a73f_54 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区人民调解条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301861131299668b2
原文节选
第二十四条（节选）　人民调解委员会受理发生在平等民事主体之间，涉及当事人有权处分的人身、财产权益的各种纠纷，包括但不限于以下纠纷类型：（一）婚姻家庭、邻里、房屋宅基地、民间借贷、合同、生产经营、损害赔偿、山林土地草场和征地拆迁等常见多发的纠纷；（二）医疗、道路交通、劳动争议、物业管理、用水、垃圾处置、消费、旅游、环保、金融、保险、互联网和知识产权等领域的纠纷；
按引导语核对前两项的归属
-/
def check_9d83558788e6_24 : Rule :=
  ⟨"人民调解委员会受理发生在平等民事主体之间，涉及当事人有权处分的人身、财产权益的各种纠纷，包括但不限于以下纠纷类型", .member, "婚姻家庭、邻里、房屋宅基地、民间借贷、合同、生产经营、损害赔偿、山林土地草场和征地拆迁等常见多发的纠纷", "医疗、道路交通、劳动争议、物业管理、用水、垃圾处置、消费、旅游、环保、金融、保险、互联网和知识产权等领域的纠纷"⟩
theorem rule_9d83558788e6_24 (e : Evidence) (i : Position) :
    review check_9d83558788e6_24 e i = .listed ↔
    e.applies check_9d83558788e6_24 i (words check_9d83558788e6_24 i) = .yes ∧
    e.fact check_9d83558788e6_24 i (words check_9d83558788e6_24 i) = .yes :=
  positive_iff check_9d83558788e6_24 e i
example : tests check_9d83558788e6_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d716a504b2d9d
原文节选
第三十八条（节选）　违反本条例规定，有下列行为之一的，由体育社会团体按照其章程规定给予处罚；直接责任人为国家工作人员的，由县级以上人民政府体育行政部门给予行政处分；构成犯罪的，依法追究刑事责任：（一）在体育竞赛中弄虚作假、营私舞弊、行贿受贿，违反比赛纪律和竞赛规则的；（二）违反运动员注册管理和人员交流规定的。
按引导语核对前两项的归属
-/
def check_bd907d978046_38 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，由体育社会团体按照其章程规定给予处罚；直接责任人为国家工作人员的，由县级以上人民政府体育行政部门给予行政处分；构成犯罪的，依法追究刑事责任", .member, "在体育竞赛中弄虚作假、营私舞弊、行贿受贿，违反比赛纪律和竞赛规则的", "违反运动员注册管理和人员交流规定的"⟩
theorem rule_bd907d978046_38 (e : Evidence) (i : Position) :
    review check_bd907d978046_38 e i = .listed ↔
    e.applies check_bd907d978046_38 i (words check_bd907d978046_38 i) = .yes ∧
    e.fact check_bd907d978046_38 i (words check_bd907d978046_38 i) = .yes :=
  positive_iff check_bd907d978046_38 e i
example : tests check_bd907d978046_38 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区信息化促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7ad411eb62ab
原文节选
第四十条（节选）　禁止利用信息网络实施下列行为：（一）危害国家安全、损害国家利益和社会公共利益；（二）破坏民族团结、煽动民族分裂、危害社会稳定；
按引导语核对前两项禁止事项
-/
def check_1ac8ba9c4060_40 : Rule :=
  ⟨"禁止利用信息网络实施下列行为", .ban, "危害国家安全、损害国家利益和社会公共利益", "破坏民族团结、煽动民族分裂、危害社会稳定"⟩
theorem rule_1ac8ba9c4060_40 (e : Evidence) (i : Position) :
    review check_1ac8ba9c4060_40 e i = .prohibited ↔
    e.applies check_1ac8ba9c4060_40 i (words check_1ac8ba9c4060_40 i) = .yes ∧
    e.fact check_1ac8ba9c4060_40 i (words check_1ac8ba9c4060_40 i) = .yes :=
  positive_iff check_1ac8ba9c4060_40 e i
example : tests check_1ac8ba9c4060_40 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《新疆维吾尔自治区信访条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353e482af1251
原文节选
第八条（节选）　信访人享有下列权利：（一）要求提供与信访事项有关的咨询服务；（二）对与信访事项有直接利害关系的信访工作人员提出回避请求；
按引导语核对前两项的归属
-/
def check_8e0f9d24a332_8 : Rule :=
  ⟨"信访人享有下列权利", .member, "要求提供与信访事项有关的咨询服务", "对与信访事项有直接利害关系的信访工作人员提出回避请求"⟩
theorem rule_8e0f9d24a332_8 (e : Evidence) (i : Position) :
    review check_8e0f9d24a332_8 e i = .listed ↔
    e.applies check_8e0f9d24a332_8 i (words check_8e0f9d24a332_8 i) = .yes ∧
    e.fact check_8e0f9d24a332_8 i (words check_8e0f9d24a332_8 i) = .yes :=
  positive_iff check_8e0f9d24a332_8 e i
example : tests check_8e0f9d24a332_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区信访条例》
https://flk.npc.gov.cn/detail?id=ff8081818345d258018353e482af1251
原文节选
第十一条（节选）　各级机关、单位工作人员在办理信访事项时，应当遵守下列规定：（一）按照信访事项办理程序，公正及时处理信访事项；（二）遵守保密制度，不得将检举、控告材料转给被检举、控告的人员或者单位，也不得向被检举、控告的人员、单位或者无关人员透露有关情况；
按引导语核对前两项的归属
-/
def check_8e0f9d24a332_11 : Rule :=
  ⟨"各级机关、单位工作人员在办理信访事项时，应当遵守下列规定", .member, "按照信访事项办理程序，公正及时处理信访事项", "遵守保密制度，不得将检举、控告材料转给被检举、控告的人员或者单位，也不得向被检举、控告的人员、单位或者无关人员透露有关情况"⟩
theorem rule_8e0f9d24a332_11 (e : Evidence) (i : Position) :
    review check_8e0f9d24a332_11 e i = .listed ↔
    e.applies check_8e0f9d24a332_11 i (words check_8e0f9d24a332_11 i) = .yes ∧
    e.fact check_8e0f9d24a332_11 i (words check_8e0f9d24a332_11 i) = .yes :=
  positive_iff check_8e0f9d24a332_11 e i
example : tests check_8e0f9d24a332_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区公路建设工程质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115977c82e31
原文节选
第四十四条（节选）　施工单位违反本条例第二十一条、第二十四条、第二十五条规定的，由县级以上人民政府交通运输主管部门责令改正，并按照下列规定予以处罚：（一）未对桥梁、隧道和高边坡等建设条件复杂、技术难度大和具有较大危险性的公路建设工程进行风险评估的，处五万元以上二十万元以下罚款；（二）未对进入施工现场的建筑材料、设备设施及建筑构配件按照规定进行质量检验的，处十万元以上二十万元以下罚款；
按引导语核对前两项的归属
-/
def check_296239ff5565_44 : Rule :=
  ⟨"施工单位违反本条例第二十一条、第二十四条、第二十五条规定的，由县级以上人民政府交通运输主管部门责令改正，并按照下列规定予以处罚", .member, "未对桥梁、隧道和高边坡等建设条件复杂、技术难度大和具有较大危险性的公路建设工程进行风险评估的，处五万元以上二十万元以下罚款", "未对进入施工现场的建筑材料、设备设施及建筑构配件按照规定进行质量检验的，处十万元以上二十万元以下罚款"⟩
theorem rule_296239ff5565_44 (e : Evidence) (i : Position) :
    review check_296239ff5565_44 e i = .listed ↔
    e.applies check_296239ff5565_44 i (words check_296239ff5565_44 i) = .yes ∧
    e.fact check_296239ff5565_44 i (words check_296239ff5565_44 i) = .yes :=
  positive_iff check_296239ff5565_44 e i
example : tests check_296239ff5565_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39d7d516d9
原文节选
第三十一条（节选）　农业机械安全监督管理机构及其工作人员违反本条例有下列情形之一的，由所在单位或者上级主管部门给予行政处分；造成损失的，应予赔偿：（一）违反规定收费、罚款的；（二）违反规定滥发证、照的；
按引导语核对前两项的归属
-/
def check_b1ab13f06661_31 : Rule :=
  ⟨"农业机械安全监督管理机构及其工作人员违反本条例有下列情形之一的，由所在单位或者上级主管部门给予行政处分；造成损失的，应予赔偿", .member, "违反规定收费、罚款的", "违反规定滥发证、照的"⟩
theorem rule_b1ab13f06661_31 (e : Evidence) (i : Position) :
    review check_b1ab13f06661_31 e i = .listed ↔
    e.applies check_b1ab13f06661_31 i (words check_b1ab13f06661_31 i) = .yes ∧
    e.fact check_b1ab13f06661_31 i (words check_b1ab13f06661_31 i) = .yes :=
  positive_iff check_b1ab13f06661_31 e i
example : tests check_b1ab13f06661_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区卡拉麦里山有蹄类野生动物自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd14c91ed1f05
原文节选
第六条（节选）　卡山自然保护区管理机构主要职责是：（一）贯彻执行有关的法律、法规和方针、政策；（二）编制和实施卡山自然保护区相关规划；
按引导语核对前两项义务
-/
def check_0741402ce39f_6 : Rule :=
  ⟨"卡山自然保护区管理机构主要职责是", .must, "贯彻执行有关的法律、法规和方针、政策", "编制和实施卡山自然保护区相关规划"⟩
theorem rule_0741402ce39f_6 (e : Evidence) (i : Position) :
    review check_0741402ce39f_6 e i = .fulfilled ↔
    e.applies check_0741402ce39f_6 i (words check_0741402ce39f_6 i) = .yes ∧
    e.fact check_0741402ce39f_6 i (words check_0741402ce39f_6 i) = .yes :=
  positive_iff check_0741402ce39f_6 e i
example : tests check_0741402ce39f_6 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区卡拉麦里山有蹄类野生动物自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd14c91ed1f05
原文节选
第二十四条（节选）　卡山自然保护区一般控制区内仅允许开展下列人为活动：（一）核心保护区允许开展的活动；（二）符合国土空间规划且无法避让的重要基础设施的建设、运行和维护；
按引导语核对前两项的归属
-/
def check_0741402ce39f_24 : Rule :=
  ⟨"卡山自然保护区一般控制区内仅允许开展下列人为活动", .member, "核心保护区允许开展的活动", "符合国土空间规划且无法避让的重要基础设施的建设、运行和维护"⟩
theorem rule_0741402ce39f_24 (e : Evidence) (i : Position) :
    review check_0741402ce39f_24 e i = .listed ↔
    e.applies check_0741402ce39f_24 i (words check_0741402ce39f_24 i) = .yes ∧
    e.fact check_0741402ce39f_24 i (words check_0741402ce39f_24 i) = .yes :=
  positive_iff check_0741402ce39f_24 e i
example : tests check_0741402ce39f_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区厂务公开条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d71dcacd16281
原文节选
第十六条（节选）　企事业单位有下列行为之一的，由县级以上厂务公开领导机构通报批评，并责令其限期改正；拒不改正的，由县级以上人民政府有关部门和相关单位取消其单位、法定代表人或者主要负责人本年度评先评优资格和荣誉称号；情节严重的，按有关规定对法定代表人或者主要负责人和直接责任人予以处理：（一）不建立和实行厂务公开制度的；（二）不按本条例规定内容公开或者搞虚假公开的；
按引导语核对前两项的归属
-/
def check_fcf4b47e77f3_16 : Rule :=
  ⟨"企事业单位有下列行为之一的，由县级以上厂务公开领导机构通报批评，并责令其限期改正；拒不改正的，由县级以上人民政府有关部门和相关单位取消其单位、法定代表人或者主要负责人本年度评先评优资格和荣誉称号；情节严重的，按有关规定对法定代表人或者主要负责人和直接责任人予以处理", .member, "不建立和实行厂务公开制度的", "不按本条例规定内容公开或者搞虚假公开的"⟩
theorem rule_fcf4b47e77f3_16 (e : Evidence) (i : Position) :
    review check_fcf4b47e77f3_16 e i = .listed ↔
    e.applies check_fcf4b47e77f3_16 i (words check_fcf4b47e77f3_16 i) = .yes ∧
    e.fact check_fcf4b47e77f3_16 i (words check_fcf4b47e77f3_16 i) = .yes :=
  positive_iff check_fcf4b47e77f3_16 e i
example : tests check_fcf4b47e77f3_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第十二条（节选）　法人或者其他组织申请登记从事司法鉴定业务的，应当具备下列条件：（一）有名称、住所和符合规定数额的资金；（二）有明确的司法鉴定业务范围；
按引导语核对前两项义务
-/
def check_4a59f2d6ac94_12 : Rule :=
  ⟨"法人或者其他组织申请登记从事司法鉴定业务的，应当具备下列条件", .must, "有名称、住所和符合规定数额的资金", "有明确的司法鉴定业务范围"⟩
theorem rule_4a59f2d6ac94_12 (e : Evidence) (i : Position) :
    review check_4a59f2d6ac94_12 e i = .fulfilled ↔
    e.applies check_4a59f2d6ac94_12 i (words check_4a59f2d6ac94_12 i) = .yes ∧
    e.fact check_4a59f2d6ac94_12 i (words check_4a59f2d6ac94_12 i) = .yes :=
  positive_iff check_4a59f2d6ac94_12 e i
example : tests check_4a59f2d6ac94_12 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第十三条（节选）　法人或者其他组织申请登记从事司法鉴定业务，应当提交下列申请材料，并对申请材料的真实性、完整性和可靠性负责：（一）申请表；（二）证明申请者身份的相关文件；
按引导语核对前两项的归属
-/
def check_4a59f2d6ac94_13 : Rule :=
  ⟨"法人或者其他组织申请登记从事司法鉴定业务，应当提交下列申请材料，并对申请材料的真实性、完整性和可靠性负责", .member, "申请表", "证明申请者身份的相关文件"⟩
theorem rule_4a59f2d6ac94_13 (e : Evidence) (i : Position) :
    review check_4a59f2d6ac94_13 e i = .listed ↔
    e.applies check_4a59f2d6ac94_13 i (words check_4a59f2d6ac94_13 i) = .yes ∧
    e.fact check_4a59f2d6ac94_13 i (words check_4a59f2d6ac94_13 i) = .yes :=
  positive_iff check_4a59f2d6ac94_13 e i
example : tests check_4a59f2d6ac94_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第五十九条（节选）　违反本条例规定，司法鉴定机构有下列情形之一的，由自治区人民政府司法行政部门或者州、市（地）人民政府（行政公署）司法行政部门依法责令改正，给予警告；可以并处一万元以上三万元以下罚款；有违法所得的，没收违法所得，情节严重的，给予停止执业三个月以上六个月以下的处罚：（一）未按规定保管鉴定材料，导致鉴定材料损毁、丢失并造成其他严重后果；（二）无正当理由未在规定的时限内完成鉴定；
按引导语核对前两项的归属
-/
def check_4a59f2d6ac94_59 : Rule :=
  ⟨"违反本条例规定，司法鉴定机构有下列情形之一的，由自治区人民政府司法行政部门或者州、市（地）人民政府（行政公署）司法行政部门依法责令改正，给予警告；可以并处一万元以上三万元以下罚款；有违法所得的，没收违法所得，情节严重的，给予停止执业三个月以上六个月以下的处罚", .member, "未按规定保管鉴定材料，导致鉴定材料损毁、丢失并造成其他严重后果", "无正当理由未在规定的时限内完成鉴定"⟩
theorem rule_4a59f2d6ac94_59 (e : Evidence) (i : Position) :
    review check_4a59f2d6ac94_59 e i = .listed ↔
    e.applies check_4a59f2d6ac94_59 i (words check_4a59f2d6ac94_59 i) = .yes ∧
    e.fact check_4a59f2d6ac94_59 i (words check_4a59f2d6ac94_59 i) = .yes :=
  positive_iff check_4a59f2d6ac94_59 e i
example : tests check_4a59f2d6ac94_59 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第六十条（节选）　违反本条例规定，司法鉴定机构有下列情形之一的，由自治区人民政府司法行政部门或者州、市（地）人民政府（行政公署）司法行政部门责令改正，给予警告；可以并处三万元以上十万元以下罚款；有违法所得的，没收违法所得：（一）超出登记的司法鉴定业务范围开展司法鉴定活动；（二）未经依法登记擅自设立分支机构或者在登记执业场所外私自设立受理、代办点；
按引导语核对前两项的归属
-/
def check_4a59f2d6ac94_60 : Rule :=
  ⟨"违反本条例规定，司法鉴定机构有下列情形之一的，由自治区人民政府司法行政部门或者州、市（地）人民政府（行政公署）司法行政部门责令改正，给予警告；可以并处三万元以上十万元以下罚款；有违法所得的，没收违法所得", .member, "超出登记的司法鉴定业务范围开展司法鉴定活动", "未经依法登记擅自设立分支机构或者在登记执业场所外私自设立受理、代办点"⟩
theorem rule_4a59f2d6ac94_60 (e : Evidence) (i : Position) :
    review check_4a59f2d6ac94_60 e i = .listed ↔
    e.applies check_4a59f2d6ac94_60 i (words check_4a59f2d6ac94_60 i) = .yes ∧
    e.fact check_4a59f2d6ac94_60 i (words check_4a59f2d6ac94_60 i) = .yes :=
  positive_iff check_4a59f2d6ac94_60 e i
example : tests check_4a59f2d6ac94_60 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第六十一条（节选）　司法鉴定人有下列情形之一的，由自治区人民政府司法行政部门或者州、市（地）人民政府（行政公署）司法行政部门责令改正，给予警告；可以并处二千元以上一万元以下罚款；情节严重的，给予停止执业三个月以上六个月以下的处罚：（一）未按规定保管送鉴的鉴定材料；（二）支付回扣、介绍费，进行虚假宣传等不正当竞争手段招揽业务；
按引导语核对前两项的归属
-/
def check_4a59f2d6ac94_61 : Rule :=
  ⟨"司法鉴定人有下列情形之一的，由自治区人民政府司法行政部门或者州、市（地）人民政府（行政公署）司法行政部门责令改正，给予警告；可以并处二千元以上一万元以下罚款；情节严重的，给予停止执业三个月以上六个月以下的处罚", .member, "未按规定保管送鉴的鉴定材料", "支付回扣、介绍费，进行虚假宣传等不正当竞争手段招揽业务"⟩
theorem rule_4a59f2d6ac94_61 (e : Evidence) (i : Position) :
    review check_4a59f2d6ac94_61 e i = .listed ↔
    e.applies check_4a59f2d6ac94_61 i (words check_4a59f2d6ac94_61 i) = .yes ∧
    e.fact check_4a59f2d6ac94_61 i (words check_4a59f2d6ac94_61 i) = .yes :=
  positive_iff check_4a59f2d6ac94_61 e i
example : tests check_4a59f2d6ac94_61 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第六十三条（节选）　司法鉴定机构或者司法鉴定人有下列情形之一的，由自治区人民政府司法行政部门依法给予停止从事司法鉴定业务三个月以上一年以下的处罚；情节严重的，依法撤销登记：（一）因严重不负责任给当事人合法权益造成重大损失；（二）提供虚假证明文件或者采取其他欺诈手段，骗取登记；
按引导语核对前两项的归属
-/
def check_4a59f2d6ac94_63 : Rule :=
  ⟨"司法鉴定机构或者司法鉴定人有下列情形之一的，由自治区人民政府司法行政部门依法给予停止从事司法鉴定业务三个月以上一年以下的处罚；情节严重的，依法撤销登记", .member, "因严重不负责任给当事人合法权益造成重大损失", "提供虚假证明文件或者采取其他欺诈手段，骗取登记"⟩
theorem rule_4a59f2d6ac94_63 (e : Evidence) (i : Position) :
    review check_4a59f2d6ac94_63 e i = .listed ↔
    e.applies check_4a59f2d6ac94_63 i (words check_4a59f2d6ac94_63 i) = .yes ∧
    e.fact check_4a59f2d6ac94_63 i (words check_4a59f2d6ac94_63 i) = .yes :=
  positive_iff check_4a59f2d6ac94_63 e i
example : tests check_4a59f2d6ac94_63 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d5617161c0
原文节选
第三十条（节选）　商品交易市场禁止销售下列商品：（一）不符合保障人体健康、人身和财产安全要求的商品；（二）假冒伪劣商品、国家明令淘汰商品，过期、失效、变质商品；
按引导语核对前两项禁止事项
-/
def check_d1a373923578_30 : Rule :=
  ⟨"商品交易市场禁止销售下列商品", .ban, "不符合保障人体健康、人身和财产安全要求的商品", "假冒伪劣商品、国家明令淘汰商品，过期、失效、变质商品"⟩
theorem rule_d1a373923578_30 (e : Evidence) (i : Position) :
    review check_d1a373923578_30 e i = .prohibited ↔
    e.applies check_d1a373923578_30 i (words check_d1a373923578_30 i) = .yes ∧
    e.fact check_d1a373923578_30 i (words check_d1a373923578_30 i) = .yes :=
  positive_iff check_d1a373923578_30 e i
example : tests check_d1a373923578_30 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《新疆维吾尔自治区商品交易市场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d70d5617161c0
原文节选
第四十三条（节选）　商品交易市场经营者违反本条例规定，有下列行为之一的，由工商行政管理部门予以处罚：（一）违反本条例第二十四条规定，随意摆摊设点的，责令限期改正，逾期不改正的，处以50元以上1000元以下罚款；（二）违反本条例第二十五条规定，不亮照经营的，给予警告，拒不改正的，处以50元以上1000元以下的罚款；
按引导语核对前两项的归属
-/
def check_d1a373923578_43 : Rule :=
  ⟨"商品交易市场经营者违反本条例规定，有下列行为之一的，由工商行政管理部门予以处罚", .member, "违反本条例第二十四条规定，随意摆摊设点的，责令限期改正，逾期不改正的，处以50元以上1000元以下罚款", "违反本条例第二十五条规定，不亮照经营的，给予警告，拒不改正的，处以50元以上1000元以下的罚款"⟩
theorem rule_d1a373923578_43 (e : Evidence) (i : Position) :
    review check_d1a373923578_43 e i = .listed ↔
    e.applies check_d1a373923578_43 i (words check_d1a373923578_43 i) = .yes ∧
    e.fact check_d1a373923578_43 i (words check_d1a373923578_43 i) = .yes :=
  positive_iff check_d1a373923578_43 e i
example : tests check_d1a373923578_43 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区喀什古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a62b1ab67c1
原文节选
第五条（节选）　喀什市人民政府依法履行喀什古城保护管理职责，也可以通过编制保护管理行政职权清单，委托喀什古城保护管理机构统一行使保护管理职责，主要负责：（一）宣传、贯彻有关法律、法规；（二）实施喀什古城保护规划；
按引导语核对前两项的归属
-/
def check_57cd084872b5_5 : Rule :=
  ⟨"喀什市人民政府依法履行喀什古城保护管理职责，也可以通过编制保护管理行政职权清单，委托喀什古城保护管理机构统一行使保护管理职责，主要负责", .member, "宣传、贯彻有关法律、法规", "实施喀什古城保护规划"⟩
theorem rule_57cd084872b5_5 (e : Evidence) (i : Position) :
    review check_57cd084872b5_5 e i = .listed ↔
    e.applies check_57cd084872b5_5 i (words check_57cd084872b5_5 i) = .yes ∧
    e.fact check_57cd084872b5_5 i (words check_57cd084872b5_5 i) = .yes :=
  positive_iff check_57cd084872b5_5 e i
example : tests check_57cd084872b5_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区喀什古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a62b1ab67c1
原文节选
第十三条（节选）　喀什古城保护范围内禁止下列行为：（一）拆除、损毁历史建筑；（二）改变传统院落、传统民居的建筑结构；
按引导语核对前两项禁止事项
-/
def check_57cd084872b5_13 : Rule :=
  ⟨"喀什古城保护范围内禁止下列行为", .ban, "拆除、损毁历史建筑", "改变传统院落、传统民居的建筑结构"⟩
theorem rule_57cd084872b5_13 (e : Evidence) (i : Position) :
    review check_57cd084872b5_13 e i = .prohibited ↔
    e.applies check_57cd084872b5_13 i (words check_57cd084872b5_13 i) = .yes ∧
    e.fact check_57cd084872b5_13 i (words check_57cd084872b5_13 i) = .yes :=
  positive_iff check_57cd084872b5_13 e i
example : tests check_57cd084872b5_13 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《新疆维吾尔自治区喀什古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a62b1ab67c1
原文节选
第十四条（节选）　喀什古城保护范围内从事下列活动，应当经喀什市人民政府有关部门批准，不得擅自进行：（一）复建、改建、修缮建筑物、构筑物；（二）拆除历史建筑以外的建筑物、构筑物；
按引导语核对前两项的归属
-/
def check_57cd084872b5_14 : Rule :=
  ⟨"喀什古城保护范围内从事下列活动，应当经喀什市人民政府有关部门批准，不得擅自进行", .member, "复建、改建、修缮建筑物、构筑物", "拆除历史建筑以外的建筑物、构筑物"⟩
theorem rule_57cd084872b5_14 (e : Evidence) (i : Position) :
    review check_57cd084872b5_14 e i = .listed ↔
    e.applies check_57cd084872b5_14 i (words check_57cd084872b5_14 i) = .yes ∧
    e.fact check_57cd084872b5_14 i (words check_57cd084872b5_14 i) = .yes :=
  positive_iff check_57cd084872b5_14 e i
example : tests check_57cd084872b5_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc644af3711c4
原文节选
第三十二条（节选）　违反本条例规定，有下列行为之一的，由有关部门或者监察机关依法对直接负责的主管人员和其他直接责任人员给予处分；构成犯罪的，依法追究刑事责任：（一）未按照要求编制、批准、公布、修改、报备地质灾害防治规划的；（二）未及时划定、公告地质灾害危险区，并设置警示标志的；
按引导语核对前两项的归属
-/
def check_0f91cdb3f4e2_32 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，由有关部门或者监察机关依法对直接负责的主管人员和其他直接责任人员给予处分；构成犯罪的，依法追究刑事责任", .member, "未按照要求编制、批准、公布、修改、报备地质灾害防治规划的", "未及时划定、公告地质灾害危险区，并设置警示标志的"⟩
theorem rule_0f91cdb3f4e2_32 (e : Evidence) (i : Position) :
    review check_0f91cdb3f4e2_32 e i = .listed ↔
    e.applies check_0f91cdb3f4e2_32 i (words check_0f91cdb3f4e2_32 i) = .yes ∧
    e.fact check_0f91cdb3f4e2_32 i (words check_0f91cdb3f4e2_32 i) = .yes :=
  positive_iff check_0f91cdb3f4e2_32 e i
example : tests check_0f91cdb3f4e2_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第三十八条（节选）　有下列情形之一的，权利人应当在法律文件生效或者法律事实发生后向登记机构申请办理变更登记；变更事项涉及他人权利的，变更登记申请应当在法律文件生效或者法律事实发生之日起30日内提出：（一）权利人姓名或者名称发生变化的；（二）房屋坐落的街道名称、门牌号或者房屋名称发生变化的；
按引导语核对前两项的归属
-/
def check_9305dbd0e8f0_38 : Rule :=
  ⟨"有下列情形之一的，权利人应当在法律文件生效或者法律事实发生后向登记机构申请办理变更登记；变更事项涉及他人权利的，变更登记申请应当在法律文件生效或者法律事实发生之日起30日内提出", .member, "权利人姓名或者名称发生变化的", "房屋坐落的街道名称、门牌号或者房屋名称发生变化的"⟩
theorem rule_9305dbd0e8f0_38 (e : Evidence) (i : Position) :
    review check_9305dbd0e8f0_38 e i = .listed ↔
    e.applies check_9305dbd0e8f0_38 i (words check_9305dbd0e8f0_38 i) = .yes ∧
    e.fact check_9305dbd0e8f0_38 i (words check_9305dbd0e8f0_38 i) = .yes :=
  positive_iff check_9305dbd0e8f0_38 e i
example : tests check_9305dbd0e8f0_38 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区塔里木河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39dead2b76
原文节选
第四十三条（节选）　违反本条例规定，有下列情形之一的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：（一）聚众阻碍水量调度的；（二）妨碍、阻挠监督检查人员或者取用水工程管理人员依法执行公务的；
按引导语核对前两项的归属
-/
def check_8786994bacf9_43 : Rule :=
  ⟨"违反本条例规定，有下列情形之一的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任", .member, "聚众阻碍水量调度的", "妨碍、阻挠监督检查人员或者取用水工程管理人员依法执行公务的"⟩
theorem rule_8786994bacf9_43 (e : Evidence) (i : Position) :
    review check_8786994bacf9_43 e i = .listed ↔
    e.applies check_8786994bacf9_43 i (words check_8786994bacf9_43 i) = .yes ∧
    e.fact check_8786994bacf9_43 i (words check_8786994bacf9_43 i) = .yes :=
  positive_iff check_8786994bacf9_43 e i
example : tests check_8786994bacf9_43 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第五十三条（节选）　应急响应措施包括：（一）责令有关企业停产、限产或者错峰生产；（二）限制部分机动车行驶；
按引导语核对前两项的归属
-/
def check_651d17aa03ad_53 : Rule :=
  ⟨"应急响应措施包括", .member, "责令有关企业停产、限产或者错峰生产", "限制部分机动车行驶"⟩
theorem rule_651d17aa03ad_53 (e : Evidence) (i : Position) :
    review check_651d17aa03ad_53 e i = .listed ↔
    e.applies check_651d17aa03ad_53 i (words check_651d17aa03ad_53 i) = .yes ∧
    e.fact check_651d17aa03ad_53 i (words check_651d17aa03ad_53 i) = .yes :=
  positive_iff check_651d17aa03ad_53 e i
example : tests check_651d17aa03ad_53 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区天山自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511e6c5862bb0
原文节选
第十八条（节选）　在天山自然遗产地内，禁止实施下列行为：（一）开山、采石、开矿、砍伐、狩猎、开荒、修坟立碑等破坏景观、植被和地形地貌，改变、影响山川水系等自然状态；（二）破坏自然遗产资源的完整性、真实性，或者影响野生动物迁徙、栖息进行工程建设、旅游开发、生产经营；
按引导语核对前两项禁止事项
-/
def check_9ad033b7f82c_18 : Rule :=
  ⟨"在天山自然遗产地内，禁止实施下列行为", .ban, "开山、采石、开矿、砍伐、狩猎、开荒、修坟立碑等破坏景观、植被和地形地貌，改变、影响山川水系等自然状态", "破坏自然遗产资源的完整性、真实性，或者影响野生动物迁徙、栖息进行工程建设、旅游开发、生产经营"⟩
theorem rule_9ad033b7f82c_18 (e : Evidence) (i : Position) :
    review check_9ad033b7f82c_18 e i = .prohibited ↔
    e.applies check_9ad033b7f82c_18 i (words check_9ad033b7f82c_18 i) = .yes ∧
    e.fact check_9ad033b7f82c_18 i (words check_9ad033b7f82c_18 i) = .yes :=
  positive_iff check_9ad033b7f82c_18 e i
example : tests check_9ad033b7f82c_18 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《新疆维吾尔自治区天山自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511e6c5862bb0
原文节选
第二十八条（节选）　违反本条例规定，有下列行为之一的，由天山自然遗产管理机构责令停止违法行为、恢复原状或者限期拆除，可以并处一万元以上五万元以下罚款；对难以恢复原状的严重破坏行为，处十万元以上一百万元以下罚款：（一）开山、采石、开矿等破坏景观、植被和地形地貌，改变、影响山川水系等自然状态的；（二）破坏自然遗产资源的完整性、真实性，或者影响野生动物迁徙、栖息进行工程建设、游览开发、生产经营的；
按引导语核对前两项的归属
-/
def check_9ad033b7f82c_28 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，由天山自然遗产管理机构责令停止违法行为、恢复原状或者限期拆除，可以并处一万元以上五万元以下罚款；对难以恢复原状的严重破坏行为，处十万元以上一百万元以下罚款", .member, "开山、采石、开矿等破坏景观、植被和地形地貌，改变、影响山川水系等自然状态的", "破坏自然遗产资源的完整性、真实性，或者影响野生动物迁徙、栖息进行工程建设、游览开发、生产经营的"⟩
theorem rule_9ad033b7f82c_28 (e : Evidence) (i : Position) :
    review check_9ad033b7f82c_28 e i = .listed ↔
    e.applies check_9ad033b7f82c_28 i (words check_9ad033b7f82c_28 i) = .yes ∧
    e.fact check_9ad033b7f82c_28 i (words check_9ad033b7f82c_28 i) = .yes :=
  positive_iff check_9ad033b7f82c_28 e i
example : tests check_9ad033b7f82c_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区奶业条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d7c2259196300
原文节选
第十四条（节选）　从事奶畜养殖，禁止实施下列行为：（一）违反法律、法规和国家技术规范的强制性规定使用饲料、饲料添加剂和兽药的；（二）添加对奶畜、人体具有直接或者潜在危害物质的；
按引导语核对前两项禁止事项
-/
def check_501be4bbe817_14 : Rule :=
  ⟨"从事奶畜养殖，禁止实施下列行为", .ban, "违反法律、法规和国家技术规范的强制性规定使用饲料、饲料添加剂和兽药的", "添加对奶畜、人体具有直接或者潜在危害物质的"⟩
theorem rule_501be4bbe817_14 (e : Evidence) (i : Position) :
    review check_501be4bbe817_14 e i = .prohibited ↔
    e.applies check_501be4bbe817_14 i (words check_501be4bbe817_14 i) = .yes ∧
    e.fact check_501be4bbe817_14 i (words check_501be4bbe817_14 i) = .yes :=
  positive_iff check_501be4bbe817_14 e i
example : tests check_501be4bbe817_14 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第四十三条（节选）　举行大型宗教活动，应当符合下列条件：（一）活动内容符合法律、法规和规章的规定，符合本宗教教义教规；（二）具备组织大型宗教活动的能力和必要的条件；
按引导语核对前两项义务
-/
def check_bffa01816302_43 : Rule :=
  ⟨"举行大型宗教活动，应当符合下列条件", .must, "活动内容符合法律、法规和规章的规定，符合本宗教教义教规", "具备组织大型宗教活动的能力和必要的条件"⟩
theorem rule_bffa01816302_43 (e : Evidence) (i : Position) :
    review check_bffa01816302_43 e i = .fulfilled ↔
    e.applies check_bffa01816302_43 i (words check_bffa01816302_43 i) = .yes ∧
    e.fact check_bffa01816302_43 i (words check_bffa01816302_43 i) = .yes :=
  positive_iff check_bffa01816302_43 e i
example : tests check_bffa01816302_43 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce8a39ebb63f1
原文节选
第四十九条（节选）　涉及宗教内容的出版物，应当符合国家出版管理的规定，并不得含有下列内容：（一）破坏国家统一、社会稳定、经济发展、科技进步的；（二）煽动民族仇恨、民族歧视、破坏民族团结的；
按引导语核对前两项的归属
-/
def check_bffa01816302_49 : Rule :=
  ⟨"涉及宗教内容的出版物，应当符合国家出版管理的规定，并不得含有下列内容", .member, "破坏国家统一、社会稳定、经济发展、科技进步的", "煽动民族仇恨、民族歧视、破坏民族团结的"⟩
theorem rule_bffa01816302_49 (e : Evidence) (i : Position) :
    review check_bffa01816302_49 e i = .listed ↔
    e.applies check_bffa01816302_49 i (words check_bffa01816302_49 i) = .yes ∧
    e.fact check_bffa01816302_49 i (words check_bffa01816302_49 i) = .yes :=
  positive_iff check_bffa01816302_49 e i
example : tests check_bffa01816302_49 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813ca9990181605a87a72660
原文节选
第七条（节选）　县级以上人民政府通过政府采购、研究开发资助、发布产业技术指导目录、示范推广等方式，对下列科技成果转化项目予以支持：（一）能够显著提高产业技术水平、经济效益的；（二）能够显著提升维护国家安全能力和公共安全水平的；
按引导语核对前两项的归属
-/
def check_949a73e321a1_7 : Rule :=
  ⟨"县级以上人民政府通过政府采购、研究开发资助、发布产业技术指导目录、示范推广等方式，对下列科技成果转化项目予以支持", .member, "能够显著提高产业技术水平、经济效益的", "能够显著提升维护国家安全能力和公共安全水平的"⟩
theorem rule_949a73e321a1_7 (e : Evidence) (i : Position) :
    review check_949a73e321a1_7 e i = .listed ↔
    e.applies check_949a73e321a1_7 i (words check_949a73e321a1_7 i) = .yes ∧
    e.fact check_949a73e321a1_7 i (words check_949a73e321a1_7 i) = .yes :=
  positive_iff check_949a73e321a1_7 e i
example : tests check_949a73e321a1_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39eccc32e4
原文节选
第三十一条（节选）　违反本办法第二十一条规定，未经批准在公路上增设或者改造平交道口的，由公路管理机构依法责令恢复原状，并按照下列规定予以处罚：（一）在高速公路上增设或者改造平面交叉道口的，处一万元以上五万元以下罚款；（二）在一级公路上增设或者改造平面交叉道口的，处五千元以上四万元以下罚款；
按引导语核对前两项的归属
-/
def check_abedd4760fa5_31 : Rule :=
  ⟨"违反本办法第二十一条规定，未经批准在公路上增设或者改造平交道口的，由公路管理机构依法责令恢复原状，并按照下列规定予以处罚", .member, "在高速公路上增设或者改造平面交叉道口的，处一万元以上五万元以下罚款", "在一级公路上增设或者改造平面交叉道口的，处五千元以上四万元以下罚款"⟩
theorem rule_abedd4760fa5_31 (e : Evidence) (i : Position) :
    review check_abedd4760fa5_31 e i = .listed ↔
    e.applies check_abedd4760fa5_31 i (words check_abedd4760fa5_31 i) = .yes ∧
    e.fact check_abedd4760fa5_31 i (words check_abedd4760fa5_31 i) = .yes :=
  positive_iff check_abedd4760fa5_31 e i
example : tests check_abedd4760fa5_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39f5c616f9
原文节选
第八条（节选）　自治区、州（地、市）农业技术推广机构负责本行政区域内的农业技术推广工作，其主要任务是：（一）编制农业技术推广工作计划，并组织实施；（二）指导农业技术推广工作，负责农业技术推广成果的评比、奖励；
按引导语核对前两项义务
-/
def check_66632dc0095a_8 : Rule :=
  ⟨"自治区、州（地、市）农业技术推广机构负责本行政区域内的农业技术推广工作，其主要任务是", .must, "编制农业技术推广工作计划，并组织实施", "指导农业技术推广工作，负责农业技术推广成果的评比、奖励"⟩
theorem rule_66632dc0095a_8 (e : Evidence) (i : Position) :
    review check_66632dc0095a_8 e i = .fulfilled ↔
    e.applies check_66632dc0095a_8 i (words check_66632dc0095a_8 i) = .yes ∧
    e.fact check_66632dc0095a_8 i (words check_66632dc0095a_8 i) = .yes :=
  positive_iff check_66632dc0095a_8 e i
example : tests check_66632dc0095a_8 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39ea0f16e3
原文节选
第十六条（节选）　在农产品生产过程中禁止实施下列行为：（一）使用国家禁止使用的农业投入品；（二）超范围、超标准使用国家限制使用的农业投入品；
按引导语核对前两项禁止事项
-/
def check_45f2a7fda67e_16 : Rule :=
  ⟨"在农产品生产过程中禁止实施下列行为", .ban, "使用国家禁止使用的农业投入品", "超范围、超标准使用国家限制使用的农业投入品"⟩
theorem rule_45f2a7fda67e_16 (e : Evidence) (i : Position) :
    review check_45f2a7fda67e_16 e i = .prohibited ↔
    e.applies check_45f2a7fda67e_16 i (words check_45f2a7fda67e_16 i) = .yes ∧
    e.fact check_45f2a7fda67e_16 i (words check_45f2a7fda67e_16 i) = .yes :=
  positive_iff check_45f2a7fda67e_16 e i
example : tests check_45f2a7fda67e_16 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39ea0f16e3
原文节选
第三十三条（节选）　负有农产品质量安全管理职责的行政机关有下列行为之一的，由有关主管部门对主要负责人、直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）不履行监督检查职责，或者发现违法行为不予查处的；（二）不依法实施农产品质量安全检测，或者出具不实、虚假检测报告的；
按引导语核对前两项的归属
-/
def check_45f2a7fda67e_33 : Rule :=
  ⟨"负有农产品质量安全管理职责的行政机关有下列行为之一的，由有关主管部门对主要负责人、直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "不履行监督检查职责，或者发现违法行为不予查处的", "不依法实施农产品质量安全检测，或者出具不实、虚假检测报告的"⟩
theorem rule_45f2a7fda67e_33 (e : Evidence) (i : Position) :
    review check_45f2a7fda67e_33 e i = .listed ↔
    e.applies check_45f2a7fda67e_33 i (words check_45f2a7fda67e_33 i) = .yes ∧
    e.fact check_45f2a7fda67e_33 i (words check_45f2a7fda67e_33 i) = .yes :=
  positive_iff check_45f2a7fda67e_33 e i
example : tests check_45f2a7fda67e_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39ea0f16e3
原文节选
第三十五条（节选）　主要包括：（一）粮油作物，是指小麦、玉米、稻谷、大豆、薯类、杂粮（含绿豆、赤豆、蚕豆、豌豆、荞麦、大麦、元麦、燕麦、高粱、小米、米仁）、花生、芝麻、菜籽、棉籽、葵花籽、胡麻籽等。（二）瓜、果、蔬菜，是指自然生长和人工培植的瓜、果、蔬菜，包括农业生产者利用自己种植、采摘的产品进行连续简单加工的瓜、果干品和腌渍品等，以瓜、果、蔬菜为原料的蜜饯除外。
按引导语核对前两项的归属
-/
def check_45f2a7fda67e_35 : Rule :=
  ⟨"主要包括", .member, "粮油作物，是指小麦、玉米、稻谷、大豆、薯类、杂粮（含绿豆、赤豆、蚕豆、豌豆、荞麦、大麦、元麦、燕麦、高粱、小米、米仁）、花生、芝麻、菜籽、棉籽、葵花籽、胡麻籽等", "瓜、果、蔬菜，是指自然生长和人工培植的瓜、果、蔬菜，包括农业生产者利用自己种植、采摘的产品进行连续简单加工的瓜、果干品和腌渍品等，以瓜、果、蔬菜为原料的蜜饯除外"⟩
theorem rule_45f2a7fda67e_35 (e : Evidence) (i : Position) :
    review check_45f2a7fda67e_35 e i = .listed ↔
    e.applies check_45f2a7fda67e_35 i (words check_45f2a7fda67e_35 i) = .yes ∧
    e.fact check_45f2a7fda67e_35 i (words check_45f2a7fda67e_35 i) = .yes :=
  positive_iff check_45f2a7fda67e_35 e i
example : tests check_45f2a7fda67e_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401838d95ac5727ee
原文节选
第五十三条（节选）　未经批准或者采取欺骗手段骗取批准，非法占用土地，依照《土地管理法》《实施条例》给予罚款处罚的，按照下列标准执行：（一）占用永久基本农田的，处每平方米五百元以上一千元以下罚款；（二）占用永久基本农田以外的耕地的，处每平方米三百元以上五百元以下罚款；
按引导语核对前两项的归属
-/
def check_07312b78c923_53 : Rule :=
  ⟨"未经批准或者采取欺骗手段骗取批准，非法占用土地，依照《土地管理法》《实施条例》给予罚款处罚的，按照下列标准执行", .member, "占用永久基本农田的，处每平方米五百元以上一千元以下罚款", "占用永久基本农田以外的耕地的，处每平方米三百元以上五百元以下罚款"⟩
theorem rule_07312b78c923_53 (e : Evidence) (i : Position) :
    review check_07312b78c923_53 e i = .listed ↔
    e.applies check_07312b78c923_53 i (words check_07312b78c923_53 i) = .yes ∧
    e.fact check_07312b78c923_53 i (words check_07312b78c923_53 i) = .yes :=
  positive_iff check_07312b78c923_53 e i
example : tests check_07312b78c923_53 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第四十五条（节选）　有下列情形之一的，城乡规划行政主管部门不得核发临时建设规划许可证：（一）城市、镇没有控制性详细规划的；（二）影响控制性详细规划或者近期建设规划的实施以及交通、市容、安全的；
按引导语核对前两项禁止事项
-/
def check_751548831eca_45 : Rule :=
  ⟨"有下列情形之一的，城乡规划行政主管部门不得核发临时建设规划许可证", .ban, "城市、镇没有控制性详细规划的", "影响控制性详细规划或者近期建设规划的实施以及交通、市容、安全的"⟩
theorem rule_751548831eca_45 (e : Evidence) (i : Position) :
    review check_751548831eca_45 e i = .prohibited ↔
    e.applies check_751548831eca_45 i (words check_751548831eca_45 i) = .yes ∧
    e.fact check_751548831eca_45 i (words check_751548831eca_45 i) = .yes :=
  positive_iff check_751548831eca_45 e i
example : tests check_751548831eca_45 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511cd90802b59
原文节选
第十四条（节选）　居民委员会的任务：（一）宣传宪法、法律、法规和国家政策，维护居民的合法权益，教育居民依法履行应尽的义务，爱护公共财产；（二）组织执行居民会议的决定、决议和居民公约；
按引导语核对前两项的归属
-/
def check_e7cb6bfaa6d1_14 : Rule :=
  ⟨"居民委员会的任务", .member, "宣传宪法、法律、法规和国家政策，维护居民的合法权益，教育居民依法履行应尽的义务，爱护公共财产", "组织执行居民会议的决定、决议和居民公约"⟩
theorem rule_e7cb6bfaa6d1_14 (e : Evidence) (i : Position) :
    review check_e7cb6bfaa6d1_14 e i = .listed ↔
    e.applies check_e7cb6bfaa6d1_14 i (words check_e7cb6bfaa6d1_14 i) = .yes ∧
    e.fact check_e7cb6bfaa6d1_14 i (words check_e7cb6bfaa6d1_14 i) = .yes :=
  positive_iff check_e7cb6bfaa6d1_14 e i
example : tests check_e7cb6bfaa6d1_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d712751092d4a
原文节选
第二十二条（节选）　企业、事业单位违反劳动法律、法规规定，有下列侵犯职工劳动权益情形之一的，工会组织应当代表职工与企业、事业单位交涉，要求企业、事业单位采取措施予以改正；企业、事业单位应当研究处理，并向工会作出答复；企业、事业单位逾期不答复又不改正的，工会有权提请劳动行政部门或者劳动安全卫生监察部门依法处理：（一）不按规定与职工订立集体合同、劳动合同，非法变更、解除合同或违反合同约定侵害职工合法利益，或者合同内容严重违反法律、法规规定的；（二）非法向职工收取或从职工工资中扣取保证金、风险抵押金、培训费和强迫职工入股的；
按引导语核对前两项的归属
-/
def check_f78c1d920c4d_22 : Rule :=
  ⟨"企业、事业单位违反劳动法律、法规规定，有下列侵犯职工劳动权益情形之一的，工会组织应当代表职工与企业、事业单位交涉，要求企业、事业单位采取措施予以改正；企业、事业单位应当研究处理，并向工会作出答复；企业、事业单位逾期不答复又不改正的，工会有权提请劳动行政部门或者劳动安全卫生监察部门依法处理", .member, "不按规定与职工订立集体合同、劳动合同，非法变更、解除合同或违反合同约定侵害职工合法利益，或者合同内容严重违反法律、法规规定的", "非法向职工收取或从职工工资中扣取保证金、风险抵押金、培训费和强迫职工入股的"⟩
theorem rule_f78c1d920c4d_22 (e : Evidence) (i : Position) :
    review check_f78c1d920c4d_22 e i = .listed ↔
    e.applies check_f78c1d920c4d_22 i (words check_f78c1d920c4d_22 i) = .yes ∧
    e.fact check_f78c1d920c4d_22 i (words check_f78c1d920c4d_22 i) = .yes :=
  positive_iff check_f78c1d920c4d_22 e i
example : tests check_f78c1d920c4d_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d712751092d4a
原文节选
第三十三条（节选）　违反《工会法》和本办法，有下列情形之一的，由有关工会提请县级以上人民政府或者有关部门责令改正；拒不改正，情节严重的，提请有关部门依法处理：（一）不依法组建工会，或者阻挠职工依法参加和组建工会，以及阻挠上级工会帮助、指导职工组建工会的；（二）非法撤销、合并工会组织及其办事机构的；
按引导语核对前两项的归属
-/
def check_f78c1d920c4d_33 : Rule :=
  ⟨"违反《工会法》和本办法，有下列情形之一的，由有关工会提请县级以上人民政府或者有关部门责令改正；拒不改正，情节严重的，提请有关部门依法处理", .member, "不依法组建工会，或者阻挠职工依法参加和组建工会，以及阻挠上级工会帮助、指导职工组建工会的", "非法撤销、合并工会组织及其办事机构的"⟩
theorem rule_f78c1d920c4d_33 (e : Evidence) (i : Position) :
    review check_f78c1d920c4d_33 e i = .listed ↔
    e.applies check_f78c1d920c4d_33 i (words check_f78c1d920c4d_33 i) = .yes ∧
    e.fact check_f78c1d920c4d_33 i (words check_f78c1d920c4d_33 i) = .yes :=
  positive_iff check_f78c1d920c4d_33 e i
example : tests check_f78c1d920c4d_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128877f093ee1
原文节选
第六条（节选）　村民委员会履行下列职责：（一）宣传宪法、法律、法规和国家的政策，教育和推动村民履行法律规定的义务；（二）编制并组织实施本村经济和社会发展规划、年度计划；
按引导语核对前两项义务
-/
def check_e86281f5d44d_6 : Rule :=
  ⟨"村民委员会履行下列职责", .must, "宣传宪法、法律、法规和国家的政策，教育和推动村民履行法律规定的义务", "编制并组织实施本村经济和社会发展规划、年度计划"⟩
theorem rule_e86281f5d44d_6 (e : Evidence) (i : Position) :
    review check_e86281f5d44d_6 e i = .fulfilled ↔
    e.applies check_e86281f5d44d_6 i (words check_e86281f5d44d_6 i) = .yes ∧
    e.fact check_e86281f5d44d_6 i (words check_e86281f5d44d_6 i) = .yes :=
  positive_iff check_e86281f5d44d_6 e i
example : tests check_e86281f5d44d_6 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a0d7c40d2
原文节选
第三十一条（节选）　违反本办法规定，在崩塌、滑坡危险区和泥石流易发区从事取土、挖砂、采石等可能造成水土流失的活动的，由县级以上人民政府水行政主管部门责令停止违法行为，没收违法所得，并按下列规定予以罚款：（一）对个人，五十立方米以下的处一千元的罚款，五十立方米以上一百立方米以下的处一千元以上五千元以下的罚款，一百立方米以上的处五千元以上一万元以下的罚款；（二）对单位，五十立方米以下的处二万元的罚款，五十立方米以上一百立方米以下的处二万元以上十万元以下的罚款，一百立方米以上的处十万元以上二十万元以下的罚款。
按引导语核对前两项的归属
-/
def check_8e3612cdba1d_31 : Rule :=
  ⟨"违反本办法规定，在崩塌、滑坡危险区和泥石流易发区从事取土、挖砂、采石等可能造成水土流失的活动的，由县级以上人民政府水行政主管部门责令停止违法行为，没收违法所得，并按下列规定予以罚款", .member, "对个人，五十立方米以下的处一千元的罚款，五十立方米以上一百立方米以下的处一千元以上五千元以下的罚款，一百立方米以上的处五千元以上一万元以下的罚款", "对单位，五十立方米以下的处二万元的罚款，五十立方米以上一百立方米以下的处二万元以上十万元以下的罚款，一百立方米以上的处十万元以上二十万元以下的罚款"⟩
theorem rule_8e3612cdba1d_31 (e : Evidence) (i : Position) :
    review check_8e3612cdba1d_31 e i = .listed ↔
    e.applies check_8e3612cdba1d_31 i (words check_8e3612cdba1d_31 i) = .yes ∧
    e.fact check_8e3612cdba1d_31 i (words check_8e3612cdba1d_31 i) = .yes :=
  positive_iff check_8e3612cdba1d_31 e i
example : tests check_8e3612cdba1d_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288a0d7c40d2
原文节选
第三十三条（节选）　违反本办法规定，将未经验收或者验收不合格的水土保持设施的生产建设项目投产使用的，由县级以上人民政府水行政主管部门责令停止生产或者使用，直至验收合格，并按下列规定予以罚款：（一）水土保持设施验收不合格的处五万元以上三十万元以下的罚款；（二）水土保持设施未经验收的处三十万元以上五十万元以下的罚款。
按引导语核对前两项的归属
-/
def check_8e3612cdba1d_33 : Rule :=
  ⟨"违反本办法规定，将未经验收或者验收不合格的水土保持设施的生产建设项目投产使用的，由县级以上人民政府水行政主管部门责令停止生产或者使用，直至验收合格，并按下列规定予以罚款", .member, "水土保持设施验收不合格的处五万元以上三十万元以下的罚款", "水土保持设施未经验收的处三十万元以上五十万元以下的罚款"⟩
theorem rule_8e3612cdba1d_33 (e : Evidence) (i : Position) :
    review check_8e3612cdba1d_33 e i = .listed ↔
    e.applies check_8e3612cdba1d_33 i (words check_8e3612cdba1d_33 i) = .yes ∧
    e.fact check_8e3612cdba1d_33 i (words check_8e3612cdba1d_33 i) = .yes :=
  positive_iff check_8e3612cdba1d_33 e i
example : tests check_8e3612cdba1d_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d861e5c937f5b
原文节选
第十六条（节选）　审定通过的农作物品种、林木良种、草品种和认定通过的林木良种存在下列情形之一的，经原品种审定委员会审核确认后，撤销审定、认定，由原公告部门发布公告，停止推广、销售：（一）在使用过程中出现不可克服的严重缺陷；（二）种性严重退化或者失去生产利用价值；
按引导语核对前两项的归属
-/
def check_4d2536d2ddb1_16 : Rule :=
  ⟨"审定通过的农作物品种、林木良种、草品种和认定通过的林木良种存在下列情形之一的，经原品种审定委员会审核确认后，撤销审定、认定，由原公告部门发布公告，停止推广、销售", .member, "在使用过程中出现不可克服的严重缺陷", "种性严重退化或者失去生产利用价值"⟩
theorem rule_4d2536d2ddb1_16 (e : Evidence) (i : Position) :
    review check_4d2536d2ddb1_16 e i = .listed ↔
    e.applies check_4d2536d2ddb1_16 i (words check_4d2536d2ddb1_16 i) = .yes ∧
    e.fact check_4d2536d2ddb1_16 i (words check_4d2536d2ddb1_16 i) = .yes :=
  positive_iff check_4d2536d2ddb1_16 e i
example : tests check_4d2536d2ddb1_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d861e5c937f5b
原文节选
第四十条（节选）　县级以上人民政府农业农村、林业草原主管部门应当提供下列指导、服务：（一）引导种子生产经营者开展标准化生产和规模经营；（二）为种子生产经营者、使用者提供信息、咨询、技术和纠纷调解等服务；
按引导语核对前两项的归属
-/
def check_4d2536d2ddb1_40 : Rule :=
  ⟨"县级以上人民政府农业农村、林业草原主管部门应当提供下列指导、服务", .member, "引导种子生产经营者开展标准化生产和规模经营", "为种子生产经营者、使用者提供信息、咨询、技术和纠纷调解等服务"⟩
theorem rule_4d2536d2ddb1_40 (e : Evidence) (i : Position) :
    review check_4d2536d2ddb1_40 e i = .listed ↔
    e.applies check_4d2536d2ddb1_40 i (words check_4d2536d2ddb1_40 i) = .yes ∧
    e.fact check_4d2536d2ddb1_40 i (words check_4d2536d2ddb1_40 i) = .yes :=
  positive_iff check_4d2536d2ddb1_40 e i
example : tests check_4d2536d2ddb1_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第七十四条（节选）　非机动车驾驶人有下列行为之一的，处警告或者50元罚款：（一）醉酒驾驶的；（二）自行车、三轮车擅自加装动力装置的；
按引导语核对前两项的归属
-/
def check_bed1f4886268_74 : Rule :=
  ⟨"非机动车驾驶人有下列行为之一的，处警告或者50元罚款", .member, "醉酒驾驶的", "自行车、三轮车擅自加装动力装置的"⟩
theorem rule_bed1f4886268_74 (e : Evidence) (i : Position) :
    review check_bed1f4886268_74 e i = .listed ↔
    e.applies check_bed1f4886268_74 i (words check_bed1f4886268_74 i) = .yes ∧
    e.fact check_bed1f4886268_74 i (words check_bed1f4886268_74 i) = .yes :=
  positive_iff check_bed1f4886268_74 e i
example : tests check_bed1f4886268_74 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第七十七条（节选）　机动车驾驶人有下列行为之一的，处50元罚款：（一）在没有划分中心线、机动车、非机动车分道线的道路上，不按规定行驶的；（二）违反牵引车辆规定的；
按引导语核对前两项的归属
-/
def check_bed1f4886268_77 : Rule :=
  ⟨"机动车驾驶人有下列行为之一的，处50元罚款", .member, "在没有划分中心线、机动车、非机动车分道线的道路上，不按规定行驶的", "违反牵引车辆规定的"⟩
theorem rule_bed1f4886268_77 (e : Evidence) (i : Position) :
    review check_bed1f4886268_77 e i = .listed ↔
    e.applies check_bed1f4886268_77 i (words check_bed1f4886268_77 i) = .yes ∧
    e.fact check_bed1f4886268_77 i (words check_bed1f4886268_77 i) = .yes :=
  positive_iff check_bed1f4886268_77 e i
example : tests check_bed1f4886268_77 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第七十八条（节选）　驾驶机动车有下列行为之一的，处100元罚款：（一）连续驾驶机动车超过4小时未停车休息或者停车休息时间少于20分钟的；（二）违反本办法第三十七条规定的；
按引导语核对前两项的归属
-/
def check_bed1f4886268_78 : Rule :=
  ⟨"驾驶机动车有下列行为之一的，处100元罚款", .member, "连续驾驶机动车超过4小时未停车休息或者停车休息时间少于20分钟的", "违反本办法第三十七条规定的"⟩
theorem rule_bed1f4886268_78 (e : Evidence) (i : Position) :
    review check_bed1f4886268_78 e i = .listed ↔
    e.applies check_bed1f4886268_78 i (words check_bed1f4886268_78 i) = .yes ∧
    e.fact check_bed1f4886268_78 i (words check_bed1f4886268_78 i) = .yes :=
  positive_iff check_bed1f4886268_78 e i
example : tests check_bed1f4886268_78 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第七十九条（节选）　驾驶机动车有下列行为之一的，处200元罚款：（一）驾驶安全设备不全或者机件失灵的机动车的；（二）擅自改变机动车已登记的结构、构造或者特征的；
按引导语核对前两项的归属
-/
def check_bed1f4886268_79 : Rule :=
  ⟨"驾驶机动车有下列行为之一的，处200元罚款", .member, "驾驶安全设备不全或者机件失灵的机动车的", "擅自改变机动车已登记的结构、构造或者特征的"⟩
theorem rule_bed1f4886268_79 (e : Evidence) (i : Position) :
    review check_bed1f4886268_79 e i = .listed ↔
    e.applies check_bed1f4886268_79 i (words check_bed1f4886268_79 i) = .yes ∧
    e.fact check_bed1f4886268_79 i (words check_bed1f4886268_79 i) = .yes :=
  positive_iff check_bed1f4886268_79 e i
example : tests check_bed1f4886268_79 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第九十条（节选）　公安机关交通管理部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员给予行政处分；构成犯罪的，依法追究刑事责任：（一）违反规定条件、程序作出审批决定或者发放牌证、许可证的；（二）违法扣留车辆、机动车行驶证、驾驶证、车辆号牌的；
按引导语核对前两项的归属
-/
def check_bed1f4886268_90 : Rule :=
  ⟨"公安机关交通管理部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员给予行政处分；构成犯罪的，依法追究刑事责任", .member, "违反规定条件、程序作出审批决定或者发放牌证、许可证的", "违法扣留车辆、机动车行驶证、驾驶证、车辆号牌的"⟩
theorem rule_bed1f4886268_90 (e : Evidence) (i : Position) :
    review check_bed1f4886268_90 e i = .listed ↔
    e.applies check_bed1f4886268_90 i (words check_bed1f4886268_90 i) = .yes ∧
    e.fact check_bed1f4886268_90 i (words check_bed1f4886268_90 i) = .yes :=
  positive_iff check_bed1f4886268_90 e i
example : tests check_bed1f4886268_90 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39e77b16e1
原文节选
第十条（节选）　下列建筑工程必须依法通过招标发包方式择优选定承包单位：（一）勘察及设计招标1、城市重要地段和沿街的主要建筑、纪念性建筑和大型雕塑；2、规定限额以上的公共建筑和住宅工程；3、大中型基础设施、公用事业等关系社会公共利益、公众安全的工程。（二）施工、监理以及与工程建设有关的重要设备、材料等附属设备采购招标1、使用国有资金投资或者国家融资的规定限额以上的建筑工程；2、其他渠道投资用于大中型基础设施、公用事业等关系社会公共利益、公众安全的工程。
按引导语核对前两项的归属
-/
def check_3ed6fe051900_10 : Rule :=
  ⟨"下列建筑工程必须依法通过招标发包方式择优选定承包单位", .member, "勘察及设计招标1、城市重要地段和沿街的主要建筑、纪念性建筑和大型雕塑；2、规定限额以上的公共建筑和住宅工程；3、大中型基础设施、公用事业等关系社会公共利益、公众安全的工程", "施工、监理以及与工程建设有关的重要设备、材料等附属设备采购招标1、使用国有资金投资或者国家融资的规定限额以上的建筑工程；2、其他渠道投资用于大中型基础设施、公用事业等关系社会公共利益、公众安全的工程"⟩
theorem rule_3ed6fe051900_10 (e : Evidence) (i : Position) :
    review check_3ed6fe051900_10 e i = .listed ↔
    e.applies check_3ed6fe051900_10 i (words check_3ed6fe051900_10 i) = .yes ∧
    e.fact check_3ed6fe051900_10 i (words check_3ed6fe051900_10 i) = .yes :=
  positive_iff check_3ed6fe051900_10 e i
example : tests check_3ed6fe051900_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637e68e440227
原文节选
第五十七条（节选）　数据处理者开展数据处理活动应当符合法律、法规的规定，建立数据安全常态化运行管理机制，履行以下数据安全保护义务：（一）建立健全全流程数据安全管理制度；（二）实行管理岗位责任制，配备安全管理人员和专业技术人员；
按引导语核对前两项义务
-/
def check_2f1dadf24251_57 : Rule :=
  ⟨"数据处理者开展数据处理活动应当符合法律、法规的规定，建立数据安全常态化运行管理机制，履行以下数据安全保护义务", .must, "建立健全全流程数据安全管理制度", "实行管理岗位责任制，配备安全管理人员和专业技术人员"⟩
theorem rule_2f1dadf24251_57 (e : Evidence) (i : Position) :
    review check_2f1dadf24251_57 e i = .fulfilled ↔
    e.applies check_2f1dadf24251_57 i (words check_2f1dadf24251_57 i) = .yes ∧
    e.fact check_2f1dadf24251_57 i (words check_2f1dadf24251_57 i) = .yes :=
  positive_iff check_2f1dadf24251_57 e i
example : tests check_2f1dadf24251_57 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01816057aa863b0a
原文节选
第十条（节选）　未成年人的父母或者其他监护人应当采取下列措施，防止未成年人受到交通事故的伤害：（一）教育未成年人遵守交通法规，增强交通安全意识；（二）携带未成年人乘坐家庭乘用车的，应当按照规定配备并正确使用符合国家标准的儿童安全座椅；不得安排未满十二周岁的未成年人乘坐摩托车后座、轻便摩托车；
按引导语核对前两项的归属
-/
def check_5206f77c34a1_10 : Rule :=
  ⟨"未成年人的父母或者其他监护人应当采取下列措施，防止未成年人受到交通事故的伤害", .member, "教育未成年人遵守交通法规，增强交通安全意识", "携带未成年人乘坐家庭乘用车的，应当按照规定配备并正确使用符合国家标准的儿童安全座椅；不得安排未满十二周岁的未成年人乘坐摩托车后座、轻便摩托车"⟩
theorem rule_5206f77c34a1_10 (e : Evidence) (i : Position) :
    review check_5206f77c34a1_10 e i = .listed ↔
    e.applies check_5206f77c34a1_10 i (words check_5206f77c34a1_10 i) = .yes ∧
    e.fact check_5206f77c34a1_10 i (words check_5206f77c34a1_10 i) = .yes :=
  positive_iff check_5206f77c34a1_10 e i
example : tests check_5206f77c34a1_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f1017511473d1929f0
原文节选
第四十条（节选）　村民委员会成员有下列情形之一的，其职务自行终止：（一）死亡或者宣告失踪的；（二）被判处刑罚的；
按引导语核对前两项的归属
-/
def check_dbf913d3f972_40 : Rule :=
  ⟨"村民委员会成员有下列情形之一的，其职务自行终止", .member, "死亡或者宣告失踪的", "被判处刑罚的"⟩
theorem rule_dbf913d3f972_40 (e : Evidence) (i : Position) :
    review check_dbf913d3f972_40 e i = .listed ↔
    e.applies check_dbf913d3f972_40 i (words check_dbf913d3f972_40 i) = .yes ∧
    e.fact check_dbf913d3f972_40 i (words check_dbf913d3f972_40 i) = .yes :=
  positive_iff check_dbf913d3f972_40 e i
example : tests check_dbf913d3f972_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d29b8e87b6dab
原文节选
第三十八条（节选）　县级以上人民政府及其有关部门应当采取有效措施，推动标准创新：（一）建立标准研制与科技创新、产业发展融合机制，鼓励企业构建技术、专利、标准联动创新体系；（二）对拟突破关键核心技术瓶颈、预期取得标志性成果的标准化项目，在科技专项和重点研发任务专项时予以优先支持；
按引导语核对前两项的归属
-/
def check_6faa9a96f8e2_38 : Rule :=
  ⟨"县级以上人民政府及其有关部门应当采取有效措施，推动标准创新", .member, "建立标准研制与科技创新、产业发展融合机制，鼓励企业构建技术、专利、标准联动创新体系", "对拟突破关键核心技术瓶颈、预期取得标志性成果的标准化项目，在科技专项和重点研发任务专项时予以优先支持"⟩
theorem rule_6faa9a96f8e2_38 (e : Evidence) (i : Position) :
    review check_6faa9a96f8e2_38 e i = .listed ↔
    e.applies check_6faa9a96f8e2_38 i (words check_6faa9a96f8e2_38 i) = .yes ∧
    e.fact check_6faa9a96f8e2_38 i (words check_6faa9a96f8e2_38 i) = .yes :=
  positive_iff check_6faa9a96f8e2_38 e i
example : tests check_6faa9a96f8e2_38 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178345fe2774b42
原文节选
第六十条（节选）　国家机关、国有企业、事业单位、基层群众性自治组织有下列行为之一的，由其上级主管部门或者监察机关责令限期改正；社会团体、行业协会和其他组织在民族团结进步创建中有下列行为之一的，由民族事务部门会同具有管理权限的部门责令限期改正；逾期不改正的，予以通报批评，撤销其表彰奖励，并追究单位主要负责人、直接负责的主管人员和其他直接责任人员的相应责任：（一）未履行本条例规定职责；（二）未按照规定开展民族团结进步创建工作，造成恶劣影响；
按引导语核对前两项的归属
-/
def check_4959a571f2ad_60 : Rule :=
  ⟨"国家机关、国有企业、事业单位、基层群众性自治组织有下列行为之一的，由其上级主管部门或者监察机关责令限期改正；社会团体、行业协会和其他组织在民族团结进步创建中有下列行为之一的，由民族事务部门会同具有管理权限的部门责令限期改正；逾期不改正的，予以通报批评，撤销其表彰奖励，并追究单位主要负责人、直接负责的主管人员和其他直接责任人员的相应责任", .member, "未履行本条例规定职责", "未按照规定开展民族团结进步创建工作，造成恶劣影响"⟩
theorem rule_4959a571f2ad_60 (e : Evidence) (i : Position) :
    review check_4959a571f2ad_60 e i = .listed ↔
    e.applies check_4959a571f2ad_60 i (words check_4959a571f2ad_60 i) = .yes ∧
    e.fact check_4959a571f2ad_60 i (words check_4959a571f2ad_60 i) = .yes :=
  positive_iff check_4959a571f2ad_60 e i
example : tests check_4959a571f2ad_60 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178345fe2774b42
原文节选
第六十一条（节选）　任何组织和个人有下列行为之一的，由其所在单位、有关部门给予批评教育，责令改正；属于公职人员的，依法给予处分；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：（一）发表和散布有损民族团结的言论；（二）制作、传播有损民族团结的信息；
按引导语核对前两项的归属
-/
def check_4959a571f2ad_61 : Rule :=
  ⟨"任何组织和个人有下列行为之一的，由其所在单位、有关部门给予批评教育，责令改正；属于公职人员的，依法给予处分；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任", .member, "发表和散布有损民族团结的言论", "制作、传播有损民族团结的信息"⟩
theorem rule_4959a571f2ad_61 (e : Evidence) (i : Position) :
    review check_4959a571f2ad_61 e i = .listed ↔
    e.applies check_4959a571f2ad_61 i (words check_4959a571f2ad_61 i) = .yes ∧
    e.fact check_4959a571f2ad_61 i (words check_4959a571f2ad_61 i) = .yes :=
  positive_iff check_4959a571f2ad_61 e i
example : tests check_4959a571f2ad_61 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c56dc94270eed
原文节选
第三十八条（节选）　有下列情形之一的，由县级以上气象主管机构责令改正，给予警告，可以并处五万元以下罚款；构成违反治安管理行为的，由公安机关依法给予处罚：（一）违反本条例第二十七条第二款规定，向社会发布混淆气象灾害预警信号的近似信号的；（二）违反本条例第二十八条第三款规定，传播虚假和其他误导公众的气象灾害预警信息的。
按引导语核对前两项的归属
-/
def check_be94c747ad50_38 : Rule :=
  ⟨"有下列情形之一的，由县级以上气象主管机构责令改正，给予警告，可以并处五万元以下罚款；构成违反治安管理行为的，由公安机关依法给予处罚", .member, "违反本条例第二十七条第二款规定，向社会发布混淆气象灾害预警信号的近似信号的", "违反本条例第二十八条第三款规定，传播虚假和其他误导公众的气象灾害预警信息的"⟩
theorem rule_be94c747ad50_38 (e : Evidence) (i : Position) :
    review check_be94c747ad50_38 e i = .listed ↔
    e.applies check_be94c747ad50_38 i (words check_be94c747ad50_38 i) = .yes ∧
    e.fact check_be94c747ad50_38 i (words check_be94c747ad50_38 i) = .yes :=
  positive_iff check_be94c747ad50_38 e i
example : tests check_be94c747ad50_38 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f33319ac5356
原文节选
第二十一条（节选）　为保护河道安全，禁止从事下列活动：（一）非法占用护堤地；（二）修建围堤、阻水渠道、阻水道路，设置拦河渔具、弃置阻碍行洪的固体废弃物、种植阻碍行洪的林木或作物（护堤护岸林木除外）；
按引导语核对前两项禁止事项
-/
def check_4345d7e6c99b_21 : Rule :=
  ⟨"为保护河道安全，禁止从事下列活动", .ban, "非法占用护堤地", "修建围堤、阻水渠道、阻水道路，设置拦河渔具、弃置阻碍行洪的固体废弃物、种植阻碍行洪的林木或作物（护堤护岸林木除外）"⟩
theorem rule_4345d7e6c99b_21 (e : Evidence) (i : Position) :
    review check_4345d7e6c99b_21 e i = .prohibited ↔
    e.applies check_4345d7e6c99b_21 i (words check_4345d7e6c99b_21 i) = .yes ∧
    e.fact check_4345d7e6c99b_21 i (words check_4345d7e6c99b_21 i) = .yes :=
  positive_iff check_4345d7e6c99b_21 e i
example : tests check_4345d7e6c99b_21 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第十二条（节选）　住房和城乡建设部门应当履行下列消防工作职责：（一）贯彻执行建设工程领域消防法律法规和国家工程建设消防技术标准；（二）按照国家有关规定对特殊建设工程进行消防设计审查和消防验收，对备案的其他建设工程进行抽查；
按引导语核对前两项义务
-/
def check_a2e0db76f97d_12 : Rule :=
  ⟨"住房和城乡建设部门应当履行下列消防工作职责", .must, "贯彻执行建设工程领域消防法律法规和国家工程建设消防技术标准", "按照国家有关规定对特殊建设工程进行消防设计审查和消防验收，对备案的其他建设工程进行抽查"⟩
theorem rule_a2e0db76f97d_12 (e : Evidence) (i : Position) :
    review check_a2e0db76f97d_12 e i = .fulfilled ↔
    e.applies check_a2e0db76f97d_12 i (words check_a2e0db76f97d_12 i) = .yes ∧
    e.fact check_a2e0db76f97d_12 i (words check_a2e0db76f97d_12 i) = .yes :=
  positive_iff check_a2e0db76f97d_12 e i
example : tests check_a2e0db76f97d_12 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f333275341ee
原文节选
第八十一条（节选）　本条例下列用语的含义：（一）人员密集场所，是指公众聚集场所，医院的门诊楼、病房楼，学校的教学楼、图书馆、食堂和集体宿舍，养老院，福利院，托儿所，幼儿园，公共图书馆的阅览室，公共展览馆、博物馆的展示厅，劳动密集型企业的生产加工车间和员工集体宿舍，旅游、宗教活动场所等。（二）公众聚集场所，是指宾馆、饭店、商场、集贸市场、客运车站候车室、客运码头候船厅、民用机场航站楼、体育场馆、会堂以及公共娱乐场所等。
按引导语核对前两项的归属
-/
def check_a2e0db76f97d_81 : Rule :=
  ⟨"本条例下列用语的含义", .member, "人员密集场所，是指公众聚集场所，医院的门诊楼、病房楼，学校的教学楼、图书馆、食堂和集体宿舍，养老院，福利院，托儿所，幼儿园，公共图书馆的阅览室，公共展览馆、博物馆的展示厅，劳动密集型企业的生产加工车间和员工集体宿舍，旅游、宗教活动场所等", "公众聚集场所，是指宾馆、饭店、商场、集贸市场、客运车站候车室、客运码头候船厅、民用机场航站楼、体育场馆、会堂以及公共娱乐场所等"⟩
theorem rule_a2e0db76f97d_81 (e : Evidence) (i : Position) :
    review check_a2e0db76f97d_81 e i = .listed ↔
    e.applies check_a2e0db76f97d_81 i (words check_a2e0db76f97d_81 i) = .yes ∧
    e.fact check_a2e0db76f97d_81 i (words check_a2e0db76f97d_81 i) = .yes :=
  positive_iff check_a2e0db76f97d_81 e i
example : tests check_a2e0db76f97d_81 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d8638b2fd001e
原文节选
第十六条（节选）　公共场所的下列项目应当符合国家规定的有关标准和要求：（一）室内空气质量；（二）采光照明、噪声；
按引导语核对前两项的归属
-/
def check_a50b22545b23_16 : Rule :=
  ⟨"公共场所的下列项目应当符合国家规定的有关标准和要求", .member, "室内空气质量", "采光照明、噪声"⟩
theorem rule_a50b22545b23_16 (e : Evidence) (i : Position) :
    review check_a50b22545b23_16 e i = .listed ↔
    e.applies check_a50b22545b23_16 i (words check_a50b22545b23_16 i) = .yes ∧
    e.fact check_a50b22545b23_16 i (words check_a50b22545b23_16 i) = .yes :=
  positive_iff check_a50b22545b23_16 e i
example : tests check_a50b22545b23_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d8638b2fd001e
原文节选
第二十九条（节选）　禁止吸烟（含电子烟）场所的经营者或者管理者应当履行下列控烟职责：（一）做好控制吸烟宣传教育工作；（二）在禁止吸烟场所设置明显的禁止吸烟标志；
按引导语核对前两项的归属
-/
def check_a50b22545b23_29 : Rule :=
  ⟨"禁止吸烟（含电子烟）场所的经营者或者管理者应当履行下列控烟职责", .member, "做好控制吸烟宣传教育工作", "在禁止吸烟场所设置明显的禁止吸烟标志"⟩
theorem rule_a50b22545b23_29 (e : Evidence) (i : Position) :
    review check_a50b22545b23_29 e i = .listed ↔
    e.applies check_a50b22545b23_29 i (words check_a50b22545b23_29 i) = .yes ∧
    e.fact check_a50b22545b23_29 i (words check_a50b22545b23_29 i) = .yes :=
  positive_iff check_a50b22545b23_29 e i
example : tests check_a50b22545b23_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第二十五条（节选）　专有部分面积和业主人数按照下列方法认定：（一）专有部分面积按照不动产登记簿记载的面积计算；尚未登记的，按照测绘机构的实测面积计算；尚未实测的，按照房屋买卖合同记载的面积计算。（二）业主人数按照专有部分的数量计算，一个专有部分按照一人计算；建设单位尚未出售和虽已出售但尚未交付的部分，以及同一买受人拥有一个以上专有部分的，按照一人计算。
按引导语核对前两项的归属
-/
def check_4ff48313a194_25 : Rule :=
  ⟨"专有部分面积和业主人数按照下列方法认定", .member, "专有部分面积按照不动产登记簿记载的面积计算；尚未登记的，按照测绘机构的实测面积计算；尚未实测的，按照房屋买卖合同记载的面积计算", "业主人数按照专有部分的数量计算，一个专有部分按照一人计算；建设单位尚未出售和虽已出售但尚未交付的部分，以及同一买受人拥有一个以上专有部分的，按照一人计算"⟩
theorem rule_4ff48313a194_25 (e : Evidence) (i : Position) :
    review check_4ff48313a194_25 e i = .listed ↔
    e.applies check_4ff48313a194_25 i (words check_4ff48313a194_25 i) = .yes ∧
    e.fact check_4ff48313a194_25 i (words check_4ff48313a194_25 i) = .yes :=
  positive_iff check_4ff48313a194_25 e i
example : tests check_4ff48313a194_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第四十五条（节选）　建设单位交付前期物业应当符合下列条件：（一）取得建设工程竣工规划认可，建设工程竣工验收合格；（二）供水、排水纳入市政公共管网系统，用电纳入市政供电网络，安装符合设计标准且检验合格的计量装置；
按引导语核对前两项义务
-/
def check_4ff48313a194_45 : Rule :=
  ⟨"建设单位交付前期物业应当符合下列条件", .must, "取得建设工程竣工规划认可，建设工程竣工验收合格", "供水、排水纳入市政公共管网系统，用电纳入市政供电网络，安装符合设计标准且检验合格的计量装置"⟩
theorem rule_4ff48313a194_45 (e : Evidence) (i : Position) :
    review check_4ff48313a194_45 e i = .fulfilled ↔
    e.applies check_4ff48313a194_45 i (words check_4ff48313a194_45 i) = .yes ∧
    e.fact check_4ff48313a194_45 i (words check_4ff48313a194_45 i) = .yes :=
  positive_iff check_4ff48313a194_45 e i
example : tests check_4ff48313a194_45 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9b9c84232eb
原文节选
第六十五条（节选）　各级人民政府及其环境保护主管部门和其他有关部门违反本条例规定，有下列情形之一的，依照法定管理权限，对直接负责的主管人员和其他直接责任人员依法给予记过、记大过或者降级处分；造成严重后果的，给予撤职或者开除处分；构成犯罪的，依法追究刑事责任：（一）未按照规定编制环境保护规划的；（二）未按照规定编制、公开突发环境事件应急预案或者未按照规定处理本行政区域的突发环境事件的；
按引导语核对前两项的归属
-/
def check_b58c4cce1097_65 : Rule :=
  ⟨"各级人民政府及其环境保护主管部门和其他有关部门违反本条例规定，有下列情形之一的，依照法定管理权限，对直接负责的主管人员和其他直接责任人员依法给予记过、记大过或者降级处分；造成严重后果的，给予撤职或者开除处分；构成犯罪的，依法追究刑事责任", .member, "未按照规定编制环境保护规划的", "未按照规定编制、公开突发环境事件应急预案或者未按照规定处理本行政区域的突发环境事件的"⟩
theorem rule_b58c4cce1097_65 (e : Evidence) (i : Position) :
    review check_b58c4cce1097_65 e i = .listed ↔
    e.applies check_b58c4cce1097_65 i (words check_b58c4cce1097_65 i) = .yes ∧
    e.fact check_b58c4cce1097_65 i (words check_b58c4cce1097_65 i) = .yes :=
  positive_iff check_b58c4cce1097_65 e i
example : tests check_b58c4cce1097_65 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a6016b041f5a
原文节选
第四条（节选）　矛盾纠纷多元化解工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，坚持以人民为中心的发展思想，坚持和发展新时代“枫桥经验”，坚持和完善党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的社会治理体系，并遵循下列原则：（一）不违背法律、法规、规章和国家政策，尊重公序良俗；（二）尊重当事人意愿；
按引导语核对前两项义务
-/
def check_ddd6bba47abd_4 : Rule :=
  ⟨"矛盾纠纷多元化解工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，坚持以人民为中心的发展思想，坚持和发展新时代“枫桥经验”，坚持和完善党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的社会治理体系，并遵循下列原则", .must, "不违背法律、法规、规章和国家政策，尊重公序良俗", "尊重当事人意愿"⟩
theorem rule_ddd6bba47abd_4 (e : Evidence) (i : Position) :
    review check_ddd6bba47abd_4 e i = .fulfilled ↔
    e.applies check_ddd6bba47abd_4 i (words check_ddd6bba47abd_4 i) = .yes ∧
    e.fact check_ddd6bba47abd_4 i (words check_ddd6bba47abd_4 i) = .yes :=
  positive_iff check_ddd6bba47abd_4 e i
example : tests check_ddd6bba47abd_4 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a6016b041f5a
原文节选
第五十条（节选）　承担矛盾纠纷化解职能的单位和组织有下列情形之一的，由有关部门责令限期改正；逾期未改正的，对负有责任的领导人员和其他直接责任人员，依法给予处分：（一）未按照规定建立矛盾纠纷多元化解工作机制的；（二）未按照规定履行职责，导致发生影响社会稳定案（事）件的；
按引导语核对前两项的归属
-/
def check_ddd6bba47abd_50 : Rule :=
  ⟨"承担矛盾纠纷化解职能的单位和组织有下列情形之一的，由有关部门责令限期改正；逾期未改正的，对负有责任的领导人员和其他直接责任人员，依法给予处分", .member, "未按照规定建立矛盾纠纷多元化解工作机制的", "未按照规定履行职责，导致发生影响社会稳定案（事）件的"⟩
theorem rule_ddd6bba47abd_50 (e : Evidence) (i : Position) :
    review check_ddd6bba47abd_50 e i = .listed ↔
    e.applies check_ddd6bba47abd_50 i (words check_ddd6bba47abd_50 i) = .yes ∧
    e.fact check_ddd6bba47abd_50 i (words check_ddd6bba47abd_50 i) = .yes :=
  positive_iff check_ddd6bba47abd_50 e i
example : tests check_ddd6bba47abd_50 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a63dffa67dd
原文节选
第二十八条（节选）　任何组织和个人不得实施下列危害社会信用信息安全的行为：（一）违规查询信用信息；（二）超出与信用主体约定范围记录、采集、归集、存储、公示、共享、应用信用信息；
按引导语核对前两项禁止事项
-/
def check_e1a22fb29741_28 : Rule :=
  ⟨"任何组织和个人不得实施下列危害社会信用信息安全的行为", .ban, "违规查询信用信息", "超出与信用主体约定范围记录、采集、归集、存储、公示、共享、应用信用信息"⟩
theorem rule_e1a22fb29741_28 (e : Evidence) (i : Position) :
    review check_e1a22fb29741_28 e i = .prohibited ↔
    e.applies check_e1a22fb29741_28 i (words check_e1a22fb29741_28 i) = .yes ∧
    e.fact check_e1a22fb29741_28 i (words check_e1a22fb29741_28 i) = .yes :=
  positive_iff check_e1a22fb29741_28 e i
example : tests check_e1a22fb29741_28 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《新疆维吾尔自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a63dffa67dd
原文节选
第三十五条（节选）　无失信记录，且有下列守信记录之一的信用主体可以列为守信激励对象：（一）受到县级以上国家机关以及法律、法规授权的具有管理公共事务职能的组织表彰、奖励，或者授予荣誉称号的；（二）参与抢险救灾、见义勇为、社会公益、志愿服务、慈善捐助等，表现突出的；
按引导语核对前两项的归属
-/
def check_e1a22fb29741_35 : Rule :=
  ⟨"无失信记录，且有下列守信记录之一的信用主体可以列为守信激励对象", .member, "受到县级以上国家机关以及法律、法规授权的具有管理公共事务职能的组织表彰、奖励，或者授予荣誉称号的", "参与抢险救灾、见义勇为、社会公益、志愿服务、慈善捐助等，表现突出的"⟩
theorem rule_e1a22fb29741_35 (e : Evidence) (i : Position) :
    review check_e1a22fb29741_35 e i = .listed ↔
    e.applies check_e1a22fb29741_35 i (words check_e1a22fb29741_35 i) = .yes ∧
    e.fact check_e1a22fb29741_35 i (words check_e1a22fb29741_35 i) = .yes :=
  positive_iff check_e1a22fb29741_35 e i
example : tests check_e1a22fb29741_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a63dffa67dd
原文节选
第三十七条（节选）　公共信用信息提供组织在记录信用主体违反法定义务、不履行约定义务、不践行承诺的信息时，应当依据下列文书：（一）生效的司法文书、仲裁文书；（二）生效的行政处罚、行政裁决等行政行为决定文书；
按引导语核对前两项的归属
-/
def check_e1a22fb29741_37 : Rule :=
  ⟨"公共信用信息提供组织在记录信用主体违反法定义务、不履行约定义务、不践行承诺的信息时，应当依据下列文书", .member, "生效的司法文书、仲裁文书", "生效的行政处罚、行政裁决等行政行为决定文书"⟩
theorem rule_e1a22fb29741_37 (e : Evidence) (i : Position) :
    review check_e1a22fb29741_37 e i = .listed ↔
    e.applies check_e1a22fb29741_37 i (words check_e1a22fb29741_37 i) = .yes ∧
    e.fact check_e1a22fb29741_37 i (words check_e1a22fb29741_37 i) = .yes :=
  positive_iff check_e1a22fb29741_37 e i
example : tests check_e1a22fb29741_37 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a63dffa67dd
原文节选
第四十八条（节选）　发展和改革部门以及其他公共信用信息提供组织有下列行为之一的，由有关主管部门责令限期改正；逾期不改正的，对负有领导责任的人员和直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按照规定履行归集、公开、共享、查询公共信用信息职责，或者在公共信用信息目录外违法违规记录、公开共享公共信用信息的；（二）未按照规定建立信息安全管理和保密制度，履行信息安全管理职责，危害社会信用信息安全的；
按引导语核对前两项的归属
-/
def check_e1a22fb29741_48 : Rule :=
  ⟨"发展和改革部门以及其他公共信用信息提供组织有下列行为之一的，由有关主管部门责令限期改正；逾期不改正的，对负有领导责任的人员和直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "未按照规定履行归集、公开、共享、查询公共信用信息职责，或者在公共信用信息目录外违法违规记录、公开共享公共信用信息的", "未按照规定建立信息安全管理和保密制度，履行信息安全管理职责，危害社会信用信息安全的"⟩
theorem rule_e1a22fb29741_48 (e : Evidence) (i : Position) :
    review check_e1a22fb29741_48 e i = .listed ↔
    e.applies check_e1a22fb29741_48 i (words check_e1a22fb29741_48 i) = .yes ∧
    e.fact check_e1a22fb29741_48 i (words check_e1a22fb29741_48 i) = .yes :=
  positive_iff check_e1a22fb29741_48 e i
example : tests check_e1a22fb29741_48 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f0a63dffa67dd
原文节选
第四十九条（节选）　信用服务机构、行业协会商会以及其他企业事业单位和组织、自然人等非公共信用信息提供主体有下列行为之一的，由县级以上人民政府发展和改革部门或者有关主管部门按照管理权限责令改正，没收违法所得，对单位处五万元以上十万元以下罚款，情节严重的，处十万元以上二十万元以下罚款；对个人处一万元以上三万元以下罚款，情节严重的，处三万元以上五万元以下罚款；损害信用主体合法权益的，依法承担民事责任；构成犯罪的，依法追究刑事责任：（一）违法采集、归集、获取或者买卖信用信息；（二）泄露、篡改、虚构信用信息；
按引导语核对前两项的归属
-/
def check_e1a22fb29741_49 : Rule :=
  ⟨"信用服务机构、行业协会商会以及其他企业事业单位和组织、自然人等非公共信用信息提供主体有下列行为之一的，由县级以上人民政府发展和改革部门或者有关主管部门按照管理权限责令改正，没收违法所得，对单位处五万元以上十万元以下罚款，情节严重的，处十万元以上二十万元以下罚款；对个人处一万元以上三万元以下罚款，情节严重的，处三万元以上五万元以下罚款；损害信用主体合法权益的，依法承担民事责任；构成犯罪的，依法追究刑事责任", .member, "违法采集、归集、获取或者买卖信用信息", "泄露、篡改、虚构信用信息"⟩
theorem rule_e1a22fb29741_49 (e : Evidence) (i : Position) :
    review check_e1a22fb29741_49 e i = .listed ↔
    e.applies check_e1a22fb29741_49 i (words check_e1a22fb29741_49 i) = .yes ∧
    e.fact check_e1a22fb29741_49 i (words check_e1a22fb29741_49 i) = .yes :=
  positive_iff check_e1a22fb29741_49 e i
example : tests check_e1a22fb29741_49 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39db3f16da
原文节选
第二十一条（节选）　职工代表的义务：（一）认真学习国家有关法律、法规、政策，不断提高综合素质和参与民主管理的能力。（二）密切联系职工群众，代表和维护职工的合法权益，如实反映职工群众的意见和要求，认真执行职工代表大会的决议、决定，做好职工代表大会交办的各项工作。
按引导语核对前两项的归属
-/
def check_f5bd4de48afe_21 : Rule :=
  ⟨"职工代表的义务", .member, "认真学习国家有关法律、法规、政策，不断提高综合素质和参与民主管理的能力", "密切联系职工群众，代表和维护职工的合法权益，如实反映职工群众的意见和要求，认真执行职工代表大会的决议、决定，做好职工代表大会交办的各项工作"⟩
theorem rule_f5bd4de48afe_21 (e : Evidence) (i : Position) :
    review check_f5bd4de48afe_21 e i = .listed ↔
    e.applies check_f5bd4de48afe_21 i (words check_f5bd4de48afe_21 i) = .yes ∧
    e.fact check_f5bd4de48afe_21 i (words check_f5bd4de48afe_21 i) = .yes :=
  positive_iff check_f5bd4de48afe_21 e i
example : tests check_f5bd4de48afe_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7b39db3f16da
原文节选
第三十五条（节选）　企业事业单位、社会组织有下列行为之一的，由有关主管部门责令限期改正；逾期不改正的，对直接负责的主管人员和其他直接责任人员依照有关法律法规给予处罚：（一）不按规定建立职工代表大会制度的；（二）不按规定召开职工代表大会会议的；
按引导语核对前两项的归属
-/
def check_f5bd4de48afe_35 : Rule :=
  ⟨"企业事业单位、社会组织有下列行为之一的，由有关主管部门责令限期改正；逾期不改正的，对直接负责的主管人员和其他直接责任人员依照有关法律法规给予处罚", .member, "不按规定建立职工代表大会制度的", "不按规定召开职工代表大会会议的"⟩
theorem rule_f5bd4de48afe_35 (e : Evidence) (i : Position) :
    review check_f5bd4de48afe_35 e i = .listed ↔
    e.applies check_f5bd4de48afe_35 i (words check_f5bd4de48afe_35 i) = .yes ∧
    e.fact check_f5bd4de48afe_35 i (words check_f5bd4de48afe_35 i) = .yes :=
  positive_iff check_f5bd4de48afe_35 e i
example : tests check_f5bd4de48afe_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c56b750f63ba9
原文节选
第十六条（节选）　对行政执法重要制度落实情况的监督主要包括下列内容：（一）行政执法公示制度、行政执法全过程记录制度和重大行政执法决定法制审核制度的执行情况；（二）行政裁量权基准制定和执行工作情况；
按引导语核对前两项的归属
-/
def check_a1852eeacfb2_16 : Rule :=
  ⟨"对行政执法重要制度落实情况的监督主要包括下列内容", .member, "行政执法公示制度、行政执法全过程记录制度和重大行政执法决定法制审核制度的执行情况", "行政裁量权基准制定和执行工作情况"⟩
theorem rule_a1852eeacfb2_16 (e : Evidence) (i : Position) :
    review check_a1852eeacfb2_16 e i = .listed ↔
    e.applies check_a1852eeacfb2_16 i (words check_a1852eeacfb2_16 i) = .yes ∧
    e.fact check_a1852eeacfb2_16 i (words check_a1852eeacfb2_16 i) = .yes :=
  positive_iff check_a1852eeacfb2_16 e i
example : tests check_a1852eeacfb2_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c7466f3a93e85
原文节选
第二十一条（节选）　勤务辅警协助开展下列工作：（一）接受、处理群众求助，依法化解矛盾纠纷；（二）预防、制止违法犯罪活动;
按引导语核对前两项的归属
-/
def check_9287342dd5f6_21 : Rule :=
  ⟨"勤务辅警协助开展下列工作", .member, "接受、处理群众求助，依法化解矛盾纠纷", "预防、制止违法犯罪活动"⟩
theorem rule_9287342dd5f6_21 (e : Evidence) (i : Position) :
    review check_9287342dd5f6_21 e i = .listed ↔
    e.applies check_9287342dd5f6_21 i (words check_9287342dd5f6_21 i) = .yes ∧
    e.fact check_9287342dd5f6_21 i (words check_9287342dd5f6_21 i) = .yes :=
  positive_iff check_9287342dd5f6_21 e i
example : tests check_9287342dd5f6_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018611493f346a6f
原文节选
第十九条（节选）　出入边境管理区的人员应当持以下有效证件通行，并接受边境管理机构的检查和管理：（一）户籍在本边境管理区的中国公民应当持本人有效身份证件；（二）户籍不在本边境管理区的中国公民应当持本人有效身份证件和边境管理区通行证；
按引导语核对前两项的归属
-/
def check_a83d2f297a4a_19 : Rule :=
  ⟨"出入边境管理区的人员应当持以下有效证件通行，并接受边境管理机构的检查和管理", .member, "户籍在本边境管理区的中国公民应当持本人有效身份证件", "户籍不在本边境管理区的中国公民应当持本人有效身份证件和边境管理区通行证"⟩
theorem rule_a83d2f297a4a_19 (e : Evidence) (i : Position) :
    review check_a83d2f297a4a_19 e i = .listed ↔
    e.applies check_a83d2f297a4a_19 i (words check_a83d2f297a4a_19 i) = .yes ∧
    e.fact check_a83d2f297a4a_19 i (words check_a83d2f297a4a_19 i) = .yes :=
  positive_iff check_a83d2f297a4a_19 e i
example : tests check_a83d2f297a4a_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018611493f346a6f
原文节选
第三十四条（节选）　违反本条例规定，个人有下列行为之一的，给予警告，可以并处五百元以上一千元以下罚款；情节严重的，处一千元以上五千元以下罚款：（一）无有效证件进入边境管理区；（二）为无有效证件人员出入边境管理区提供便利条件；
按引导语核对前两项的归属
-/
def check_a83d2f297a4a_34 : Rule :=
  ⟨"违反本条例规定，个人有下列行为之一的，给予警告，可以并处五百元以上一千元以下罚款；情节严重的，处一千元以上五千元以下罚款", .member, "无有效证件进入边境管理区", "为无有效证件人员出入边境管理区提供便利条件"⟩
theorem rule_a83d2f297a4a_34 (e : Evidence) (i : Position) :
    review check_a83d2f297a4a_34 e i = .listed ↔
    e.applies check_a83d2f297a4a_34 i (words check_a83d2f297a4a_34 i) = .yes ∧
    e.fact check_a83d2f297a4a_34 i (words check_a83d2f297a4a_34 i) = .yes :=
  positive_iff check_a83d2f297a4a_34 e i
example : tests check_a83d2f297a4a_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区防范和惩治网络传播虚假信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282664f268ed
原文节选
第十三条（节选）　信息网络服务提供者及信息网络使用者不得利用网络编造、制作、复制、发布和传播含有下列内容的虚假、有害信息：（一）危害国家安全、荣誉和利益的；（二）煽动颠覆国家政权、推翻社会主义制度的；
按引导语核对前两项禁止事项
-/
def check_9f36dea8153e_13 : Rule :=
  ⟨"信息网络服务提供者及信息网络使用者不得利用网络编造、制作、复制、发布和传播含有下列内容的虚假、有害信息", .ban, "危害国家安全、荣誉和利益的", "煽动颠覆国家政权、推翻社会主义制度的"⟩
theorem rule_9f36dea8153e_13 (e : Evidence) (i : Position) :
    review check_9f36dea8153e_13 e i = .prohibited ↔
    e.applies check_9f36dea8153e_13 i (words check_9f36dea8153e_13 i) = .yes ∧
    e.fact check_9f36dea8153e_13 i (words check_9f36dea8153e_13 i) = .yes :=
  positive_iff check_9f36dea8153e_13 e i
example : tests check_9f36dea8153e_13 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《新疆维吾尔自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019637ed56a102b5
原文节选
第三十四条（节选）　未成年人有下列情形之一的，经公安机关、人民检察院、人民法院提请专门教育指导委员会评估同意，教育行政部门会同公安机关可以决定将其送入专门学校（班级）接受专门教育：（一）实施严重危害社会的行为，情节恶劣或者造成严重后果；（二）多次实施严重危害社会的行为；
按引导语核对前两项的归属
-/
def check_6ebf0ceac28a_34 : Rule :=
  ⟨"未成年人有下列情形之一的，经公安机关、人民检察院、人民法院提请专门教育指导委员会评估同意，教育行政部门会同公安机关可以决定将其送入专门学校（班级）接受专门教育", .member, "实施严重危害社会的行为，情节恶劣或者造成严重后果", "多次实施严重危害社会的行为"⟩
theorem rule_6ebf0ceac28a_34 (e : Evidence) (i : Position) :
    review check_6ebf0ceac28a_34 e i = .listed ↔
    e.applies check_6ebf0ceac28a_34 i (words check_6ebf0ceac28a_34 i) = .yes ∧
    e.fact check_6ebf0ceac28a_34 i (words check_6ebf0ceac28a_34 i) = .yes :=
  positive_iff check_6ebf0ceac28a_34 e i
example : tests check_6ebf0ceac28a_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d
原文节选
第二十六条（节选）　禁止食品小作坊生产加工下列食品：（一）专供婴幼儿、老年人、病人、孕产妇等特殊人群的食品；（二）声称具有特定保健功能的食品；
按引导语核对前两项禁止事项
-/
def check_60dd0b435128_26 : Rule :=
  ⟨"禁止食品小作坊生产加工下列食品", .ban, "专供婴幼儿、老年人、病人、孕产妇等特殊人群的食品", "声称具有特定保健功能的食品"⟩
theorem rule_60dd0b435128_26 (e : Evidence) (i : Position) :
    review check_60dd0b435128_26 e i = .prohibited ↔
    e.applies check_60dd0b435128_26 i (words check_60dd0b435128_26 i) = .yes ∧
    e.fact check_60dd0b435128_26 i (words check_60dd0b435128_26 i) = .yes :=
  positive_iff check_60dd0b435128_26 e i
example : tests check_60dd0b435128_26 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d
原文节选
第二十七条（节选）　禁止小餐饮店加工制作下列食品：（一）裱花蛋糕、生食水（海）产品、乳制品（发酵乳、熟鲜乳、奶酪除外）等风险较高食品；（二）法律、法规禁止加工经营的其他食品。
按引导语核对前两项禁止事项
-/
def check_60dd0b435128_27 : Rule :=
  ⟨"禁止小餐饮店加工制作下列食品", .ban, "裱花蛋糕、生食水（海）产品、乳制品（发酵乳、熟鲜乳、奶酪除外）等风险较高食品", "法律、法规禁止加工经营的其他食品"⟩
theorem rule_60dd0b435128_27 (e : Evidence) (i : Position) :
    review check_60dd0b435128_27 e i = .prohibited ↔
    e.applies check_60dd0b435128_27 i (words check_60dd0b435128_27 i) = .yes ∧
    e.fact check_60dd0b435128_27 i (words check_60dd0b435128_27 i) = .yes :=
  positive_iff check_60dd0b435128_27 e i
example : tests check_60dd0b435128_27 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d
原文节选
第三十一条（节选）　食品摊贩从事食品经营活动，应当遵守下列规定：（一）在规定的地点和时段经营；（二）有符合卫生要求的食品销售、加工和废弃物收集设施；
按引导语核对前两项义务
-/
def check_60dd0b435128_31 : Rule :=
  ⟨"食品摊贩从事食品经营活动，应当遵守下列规定", .must, "在规定的地点和时段经营", "有符合卫生要求的食品销售、加工和废弃物收集设施"⟩
theorem rule_60dd0b435128_31 (e : Evidence) (i : Position) :
    review check_60dd0b435128_31 e i = .fulfilled ↔
    e.applies check_60dd0b435128_31 i (words check_60dd0b435128_31 i) = .yes ∧
    e.fact check_60dd0b435128_31 i (words check_60dd0b435128_31 i) = .yes :=
  positive_iff check_60dd0b435128_31 e i
example : tests check_60dd0b435128_31 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d
原文节选
第三十二条（节选）　禁止食品摊贩经营下列食品：（一）专供婴幼儿和其他特定人群的食品和保健食品；（二）生食水（海）产品、乳制品（发酵乳、生熟鲜乳、奶酪除外）等风险较高食品；
按引导语核对前两项禁止事项
-/
def check_60dd0b435128_32 : Rule :=
  ⟨"禁止食品摊贩经营下列食品", .ban, "专供婴幼儿和其他特定人群的食品和保健食品", "生食水（海）产品、乳制品（发酵乳、生熟鲜乳、奶酪除外）等风险较高食品"⟩
theorem rule_60dd0b435128_32 (e : Evidence) (i : Position) :
    review check_60dd0b435128_32 e i = .prohibited ↔
    e.applies check_60dd0b435128_32 i (words check_60dd0b435128_32 i) = .yes ∧
    e.fact check_60dd0b435128_32 i (words check_60dd0b435128_32 i) = .yes :=
  positive_iff check_60dd0b435128_32 e i
example : tests check_60dd0b435128_32 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d
原文节选
第五十条（节选）　违反本条例规定，县级以上人民政府市场监督管理等有关部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员给予警告、记过或者记大过处分；情节较重的，给予降级或者撤职处分；情节严重的，给予开除处分；造成严重后果的，其主要负责人还应当引咎辞职：（一）明知申请人不符合条件准予登记、备案，或者对符合条件的申请人不予登记、备案的；（二）疏于监管或者不履行食品安全监督管理职责，导致发生食品安全事故的；
按引导语核对前两项的归属
-/
def check_60dd0b435128_50 : Rule :=
  ⟨"违反本条例规定，县级以上人民政府市场监督管理等有关部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员给予警告、记过或者记大过处分；情节较重的，给予降级或者撤职处分；情节严重的，给予开除处分；造成严重后果的，其主要负责人还应当引咎辞职", .member, "明知申请人不符合条件准予登记、备案，或者对符合条件的申请人不予登记、备案的", "疏于监管或者不履行食品安全监督管理职责，导致发生食品安全事故的"⟩
theorem rule_60dd0b435128_50 (e : Evidence) (i : Position) :
    review check_60dd0b435128_50 e i = .listed ↔
    e.applies check_60dd0b435128_50 i (words check_60dd0b435128_50 i) = .yes ∧
    e.fact check_60dd0b435128_50 i (words check_60dd0b435128_50 i) = .yes :=
  positive_iff check_60dd0b435128_50 e i
example : tests check_60dd0b435128_50 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《新疆维吾尔自治区高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd1375c0d1e5e
原文节选
第五十五条（节选）　驾驶车辆通行高速公路隧道，应当按照交通标志、标线和限定速度行驶，不得有下列行为：（一）违法超限超载；（二）强行超车、随意变道；
按引导语核对前两项的归属
-/
def check_da3c012ad40b_55 : Rule :=
  ⟨"驾驶车辆通行高速公路隧道，应当按照交通标志、标线和限定速度行驶，不得有下列行为", .member, "违法超限超载", "强行超车、随意变道"⟩
theorem rule_da3c012ad40b_55 (e : Evidence) (i : Position) :
    review check_da3c012ad40b_55 e i = .listed ↔
    e.applies check_da3c012ad40b_55 i (words check_da3c012ad40b_55 i) = .yes ∧
    e.fact check_da3c012ad40b_55 i (words check_da3c012ad40b_55 i) = .yes :=
  positive_iff check_da3c012ad40b_55 e i
example : tests check_da3c012ad40b_55 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement

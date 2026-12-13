import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第二十四条（节选）　支持下列贸易新业态的发展：（一）支持符合国家法律法规和重金属精矿等相关标准要求的矿产品入区，支持开展矿石混配业务；（二）支持承接钻石进出口及高端饰品加工贸易，拓展宝玉石检测评估、矿源追溯等交易服务功能；
按引导语核对前两项的归属
-/
def check_d2f6b02d9abf_24 : Rule :=
  ⟨"支持下列贸易新业态的发展", .member, "支持符合国家法律法规和重金属精矿等相关标准要求的矿产品入区，支持开展矿石混配业务", "支持承接钻石进出口及高端饰品加工贸易，拓展宝玉石检测评估、矿源追溯等交易服务功能"⟩
theorem rule_d2f6b02d9abf_24 (e : Evidence) (i : Position) :
    review check_d2f6b02d9abf_24 e i = .listed ↔
    e.applies check_d2f6b02d9abf_24 i (words check_d2f6b02d9abf_24 i) = .yes ∧
    e.fact check_d2f6b02d9abf_24 i (words check_d2f6b02d9abf_24 i) = .yes :=
  positive_iff check_d2f6b02d9abf_24 e i
example : tests check_d2f6b02d9abf_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省东江湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c3021b0b27de
原文节选
第七条（节选）　一级保护区的范围：（一）小东江水库大坝至东江水库大坝之间的水域。（二）东江水库大坝至兜率岩岛之间，南部以兜率岩岛山脊线南端与对岸磨刀石的连线为界，北部以兜率岩岛山脊线北端与东江木材厂集材场１号码头之间的连线为界的水域。
按引导语核对前两项的归属
-/
def check_1194d1dd4b28_7 : Rule :=
  ⟨"一级保护区的范围", .member, "小东江水库大坝至东江水库大坝之间的水域", "东江水库大坝至兜率岩岛之间，南部以兜率岩岛山脊线南端与对岸磨刀石的连线为界，北部以兜率岩岛山脊线北端与东江木材厂集材场１号码头之间的连线为界的水域"⟩
theorem rule_1194d1dd4b28_7 (e : Evidence) (i : Position) :
    review check_1194d1dd4b28_7 e i = .listed ↔
    e.applies check_1194d1dd4b28_7 i (words check_1194d1dd4b28_7 i) = .yes ∧
    e.fact check_1194d1dd4b28_7 i (words check_1194d1dd4b28_7 i) = .yes :=
  positive_iff check_1194d1dd4b28_7 e i
example : tests check_1194d1dd4b28_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省东江湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c3021b0b27de
原文节选
第十三条（节选）　在一级保护区内，除必须遵守本条例第十条、第十一条、第十二条规定外，还必须遵守下列规定：（一）禁止新建、扩建、改建与供水设施和保护水源无关的建设项目；已建成的排放污染物的建设项目，由县级以上人民政府责令拆除或者关闭。（二）禁止露营、野炊和水上体育活动。
按引导语核对前两项的归属
-/
def check_1194d1dd4b28_13 : Rule :=
  ⟨"在一级保护区内，除必须遵守本条例第十条、第十一条、第十二条规定外，还必须遵守下列规定", .member, "禁止新建、扩建、改建与供水设施和保护水源无关的建设项目；已建成的排放污染物的建设项目，由县级以上人民政府责令拆除或者关闭", "禁止露营、野炊和水上体育活动"⟩
theorem rule_1194d1dd4b28_13 (e : Evidence) (i : Position) :
    review check_1194d1dd4b28_13 e i = .listed ↔
    e.applies check_1194d1dd4b28_13 i (words check_1194d1dd4b28_13 i) = .yes ∧
    e.fact check_1194d1dd4b28_13 i (words check_1194d1dd4b28_13 i) = .yes :=
  positive_iff check_1194d1dd4b28_13 e i
example : tests check_1194d1dd4b28_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省东江湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c3021b0b27de
原文节选
第十五条（节选）　在保护区内已建成的严重污染东江湖水资源的建设工程和设施，按照下列规定处理：（一）未经有关行政管理部门依法批准的，予以关闭、拆除。（二）经有关行政管理部门依法批准的，应当限期治理；经限期治理后仍达不到排放标准的，予以关闭、拆除。
按引导语核对前两项的归属
-/
def check_1194d1dd4b28_15 : Rule :=
  ⟨"在保护区内已建成的严重污染东江湖水资源的建设工程和设施，按照下列规定处理", .member, "未经有关行政管理部门依法批准的，予以关闭、拆除", "经有关行政管理部门依法批准的，应当限期治理；经限期治理后仍达不到排放标准的，予以关闭、拆除"⟩
theorem rule_1194d1dd4b28_15 (e : Evidence) (i : Position) :
    review check_1194d1dd4b28_15 e i = .listed ↔
    e.applies check_1194d1dd4b28_15 i (words check_1194d1dd4b28_15 i) = .yes ∧
    e.fact check_1194d1dd4b28_15 i (words check_1194d1dd4b28_15 i) = .yes :=
  positive_iff check_1194d1dd4b28_15 e i
example : tests check_1194d1dd4b28_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省乡村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f923e610b
原文节选
第十四条（节选）　乡村公路建设、养护资金的来源：（一）中央补助的专项资金和财政转移支付资金；（二）县级以上地方人民政府安排的财政性资金；
按引导语核对前两项的归属
-/
def check_d40ee9839b61_14 : Rule :=
  ⟨"乡村公路建设、养护资金的来源", .member, "中央补助的专项资金和财政转移支付资金", "县级以上地方人民政府安排的财政性资金"⟩
theorem rule_d40ee9839b61_14 (e : Evidence) (i : Position) :
    review check_d40ee9839b61_14 e i = .listed ↔
    e.applies check_d40ee9839b61_14 i (words check_d40ee9839b61_14 i) = .yes ∧
    e.fact check_d40ee9839b61_14 i (words check_d40ee9839b61_14 i) = .yes :=
  positive_iff check_d40ee9839b61_14 e i
example : tests check_d40ee9839b61_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省交通建设工程质量与安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b19500293062
原文节选
第十条（节选）　施工单位应当对下列危险性较大的交通建设工程编制专项施工方案，并附安全验算或者安全性评价结果：（一）不良地质条件下有潜在危险性的土方、石方开挖；（二）滑坡和高边坡处理；
按引导语核对前两项的归属
-/
def check_402b560b7c07_10 : Rule :=
  ⟨"施工单位应当对下列危险性较大的交通建设工程编制专项施工方案，并附安全验算或者安全性评价结果", .member, "不良地质条件下有潜在危险性的土方、石方开挖", "滑坡和高边坡处理"⟩
theorem rule_402b560b7c07_10 (e : Evidence) (i : Position) :
    review check_402b560b7c07_10 e i = .listed ↔
    e.applies check_402b560b7c07_10 i (words check_402b560b7c07_10 i) = .yes ∧
    e.fact check_402b560b7c07_10 i (words check_402b560b7c07_10 i) = .yes :=
  positive_iff check_402b560b7c07_10 e i
example : tests check_402b560b7c07_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189068fe8a7447b
原文节选
第十五条（节选）　办理单位应当针对代表建议、批评和意见的内容，客观、具体、明确地答复代表：（一）所提事项已经解决或者部分解决的，应当将解决情况答复代表；（二）所提事项已经列入工作计划的，应当将工作计划和解决时限答复代表；
按引导语核对前两项的归属
-/
def check_78973d791531_15 : Rule :=
  ⟨"办理单位应当针对代表建议、批评和意见的内容，客观、具体、明确地答复代表", .member, "所提事项已经解决或者部分解决的，应当将解决情况答复代表", "所提事项已经列入工作计划的，应当将工作计划和解决时限答复代表"⟩
theorem rule_78973d791531_15 (e : Evidence) (i : Position) :
    review check_78973d791531_15 e i = .listed ↔
    e.applies check_78973d791531_15 i (words check_78973d791531_15 i) = .yes ∧
    e.fact check_78973d791531_15 i (words check_78973d791531_15 i) = .yes :=
  positive_iff check_78973d791531_15 e i
example : tests check_78973d791531_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省价格监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbe3797c45c8
原文节选
第二十一条（节选）　除转产歇业和依法降价处理鲜活商品、积压商品、季节性商品等情况外，经营者不得有下列以排挤竞争对手或者独占市场为目的，扰乱正常的生产经营秩序，损害公共利益或者其他经营者利益的低价倾销行为：（一）以低于自身生产经营成本的价格销售商品或者提供服务；（二）采取回扣、补贴、赠送等手段使商品或者服务实际价格低于自身生产经营成本。
按引导语核对前两项的归属
-/
def check_44b241a4025d_21 : Rule :=
  ⟨"除转产歇业和依法降价处理鲜活商品、积压商品、季节性商品等情况外，经营者不得有下列以排挤竞争对手或者独占市场为目的，扰乱正常的生产经营秩序，损害公共利益或者其他经营者利益的低价倾销行为", .member, "以低于自身生产经营成本的价格销售商品或者提供服务", "采取回扣、补贴、赠送等手段使商品或者服务实际价格低于自身生产经营成本"⟩
theorem rule_44b241a4025d_21 (e : Evidence) (i : Position) :
    review check_44b241a4025d_21 e i = .listed ↔
    e.applies check_44b241a4025d_21 i (words check_44b241a4025d_21 i) = .yes ∧
    e.fact check_44b241a4025d_21 i (words check_44b241a4025d_21 i) = .yes :=
  positive_iff check_44b241a4025d_21 e i
example : tests check_44b241a4025d_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省传统村落保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb47019999d5e2a279d4
原文节选
第十四条（节选）　在传统村落保护范围内禁止进行下列活动：（一）开山、采石、开矿等破坏传统格局和历史风貌的活动；（二）擅自占用传统村落保护规划确定保留的园林绿地、河湖水系、道路等；
按引导语核对前两项禁止事项
-/
def check_a313fc5eb6e1_14 : Rule :=
  ⟨"在传统村落保护范围内禁止进行下列活动", .ban, "开山、采石、开矿等破坏传统格局和历史风貌的活动", "擅自占用传统村落保护规划确定保留的园林绿地、河湖水系、道路等"⟩
theorem rule_a313fc5eb6e1_14 (e : Evidence) (i : Position) :
    review check_a313fc5eb6e1_14 e i = .prohibited ↔
    e.applies check_a313fc5eb6e1_14 i (words check_a313fc5eb6e1_14 i) = .yes ∧
    e.fact check_a313fc5eb6e1_14 i (words check_a313fc5eb6e1_14 i) = .yes :=
  positive_iff check_a313fc5eb6e1_14 e i
example : tests check_a313fc5eb6e1_14 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《湖南省先进制造业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d018638d213442f2b
原文节选
第二十四条（节选）　县级以上人民政府、部门及其工作人员在先进制造业促进工作中因先行先试，未达到预期效果，但符合以下情形的，可以予以免责：（一）决策和实施程序符合法律、法规以及国家和省的政策规定；（二）个人和单位未牟取不正当利益；
按引导语核对前两项的归属
-/
def check_c4e9f33397ec_24 : Rule :=
  ⟨"县级以上人民政府、部门及其工作人员在先进制造业促进工作中因先行先试，未达到预期效果，但符合以下情形的，可以予以免责", .member, "决策和实施程序符合法律、法规以及国家和省的政策规定", "个人和单位未牟取不正当利益"⟩
theorem rule_c4e9f33397ec_24 (e : Evidence) (i : Position) :
    review check_c4e9f33397ec_24 e i = .listed ↔
    e.applies check_c4e9f33397ec_24 i (words check_c4e9f33397ec_24 i) = .yes ∧
    e.fact check_c4e9f33397ec_24 i (words check_c4e9f33397ec_24 i) = .yes :=
  positive_iff check_c4e9f33397ec_24 e i
example : tests check_c4e9f33397ec_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省县级以下人民代表大会代表直接选举细则》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc30fc8fa00a2
原文节选
第二十四条（节选）　对下列人员的选民登记作如下规定：（一）户口在不设区的市、市辖区的县属机关、团体和企业事业单位的职工，在本县的一个选区登记；（二）户口迁入、迁出，其手续在选举期间尚未办理完毕且在现居住地居住期限不满一年的，由原户口所在地的选区登记；在现居住地居住期满一年以上但没有转入户口的，凭原选区选民资格证明或者居住证、房屋产权证、住房租赁合同等有效证明之一，可以在现居住地的选区登记，由现居住地的选举委员会函告其户口所在地的选举委员会；
按引导语核对前两项的归属
-/
def check_27397d0c188a_24 : Rule :=
  ⟨"对下列人员的选民登记作如下规定", .member, "户口在不设区的市、市辖区的县属机关、团体和企业事业单位的职工，在本县的一个选区登记", "户口迁入、迁出，其手续在选举期间尚未办理完毕且在现居住地居住期限不满一年的，由原户口所在地的选区登记；在现居住地居住期满一年以上但没有转入户口的，凭原选区选民资格证明或者居住证、房屋产权证、住房租赁合同等有效证明之一，可以在现居住地的选区登记，由现居住地的选举委员会函告其户口所在地的选举委员会"⟩
theorem rule_27397d0c188a_24 (e : Evidence) (i : Position) :
    review check_27397d0c188a_24 e i = .listed ↔
    e.applies check_27397d0c188a_24 i (words check_27397d0c188a_24 i) = .yes ∧
    e.fact check_27397d0c188a_24 i (words check_27397d0c188a_24 i) = .yes :=
  positive_iff check_27397d0c188a_24 e i
example : tests check_27397d0c188a_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bef426d67c3
原文节选
第十一条（节选）　在噪声敏感建筑物集中区域，禁止在夜间进行产生噪声的建筑施工作业，但抢修、抢险施工作业，因生产工艺要求或者其他特殊需要必须连续施工作业的除外；因特殊需要必须连续施工作业的，应当取得相关主管部门出具的证明，并在施工现场显著位置公示或者以其他方式公告附近居民：（一）房屋建筑和市政工程等领域的证明，由县级以上人民政府住房和城乡建设主管部门出具；（二）水利建设等领域的证明，由县级以上人民政府水行政主管部门出具；
按引导语核对前两项的归属
-/
def check_6363cb16537e_11 : Rule :=
  ⟨"在噪声敏感建筑物集中区域，禁止在夜间进行产生噪声的建筑施工作业，但抢修、抢险施工作业，因生产工艺要求或者其他特殊需要必须连续施工作业的除外；因特殊需要必须连续施工作业的，应当取得相关主管部门出具的证明，并在施工现场显著位置公示或者以其他方式公告附近居民", .member, "房屋建筑和市政工程等领域的证明，由县级以上人民政府住房和城乡建设主管部门出具", "水利建设等领域的证明，由县级以上人民政府水行政主管部门出具"⟩
theorem rule_6363cb16537e_11 (e : Evidence) (i : Position) :
    review check_6363cb16537e_11 e i = .listed ↔
    e.applies check_6363cb16537e_11 i (words check_6363cb16537e_11 i) = .yes ∧
    e.fact check_6363cb16537e_11 i (words check_6363cb16537e_11 i) = .yes :=
  positive_iff check_6363cb16537e_11 e i
example : tests check_6363cb16537e_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省大中型水库移民条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baaea56020eeb
原文节选
第五十一条（节选）　违反本条例规定，有下列行为之一的，由县级以上人民政府移民管理部门会同同级人民政府其他有关部门依据职责，责令限期改正，给予警告；违反治安管理规定的，依照治安管理处罚法的规定处理：（一）拖延搬迁或者拒绝搬迁的；（二）按规定标准已获得补偿、补助费，搬迁后擅自返迁的；
按引导语核对前两项的归属
-/
def check_154248f7cd84_51 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，由县级以上人民政府移民管理部门会同同级人民政府其他有关部门依据职责，责令限期改正，给予警告；违反治安管理规定的，依照治安管理处罚法的规定处理", .member, "拖延搬迁或者拒绝搬迁的", "按规定标准已获得补偿、补助费，搬迁后擅自返迁的"⟩
theorem rule_154248f7cd84_51 (e : Evidence) (i : Position) :
    review check_154248f7cd84_51 e i = .listed ↔
    e.applies check_154248f7cd84_51 i (words check_154248f7cd84_51 i) = .yes ∧
    e.fact check_154248f7cd84_51 i (words check_154248f7cd84_51 i) = .yes :=
  positive_iff check_154248f7cd84_51 e i
example : tests check_154248f7cd84_51 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省学校学生人身伤害事故预防和处理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165adff50071160
原文节选
第四十三条（节选）　学校有下列情形之一的，由教育主管部门或者其他有关部门对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未建立健全安全管理制度，未落实安全管理和学生人身伤害事故预防措施的；（二）对学生人身伤害事故发生负有责任的；
按引导语核对前两项的归属
-/
def check_9d2f422ff47c_43 : Rule :=
  ⟨"学校有下列情形之一的，由教育主管部门或者其他有关部门对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "未建立健全安全管理制度，未落实安全管理和学生人身伤害事故预防措施的", "对学生人身伤害事故发生负有责任的"⟩
theorem rule_9d2f422ff47c_43 (e : Evidence) (i : Position) :
    review check_9d2f422ff47c_43 e i = .listed ↔
    e.applies check_9d2f422ff47c_43 i (words check_9d2f422ff47c_43 i) = .yes ∧
    e.fact check_9d2f422ff47c_43 i (words check_9d2f422ff47c_43 i) = .yes :=
  positive_iff check_9d2f422ff47c_43 e i
example : tests check_9d2f422ff47c_43 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省实施《中华人民共和国中医药法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766a51c0cb7234
原文节选
第十四条（节选）　省人民政府及其有关部门应当采取下列措施促进中药材种植养殖发展：（一）推动中药材重点产区建设，建立武陵山脉、雪峰山脉、南岭山脉、罗霄山脉和环洞庭湖等中药材种植养殖产业带；（二）整理湖南道地和特色药材目录；
按引导语核对前两项义务
-/
def check_74c4c22163d5_14 : Rule :=
  ⟨"省人民政府及其有关部门应当采取下列措施促进中药材种植养殖发展", .must, "推动中药材重点产区建设，建立武陵山脉、雪峰山脉、南岭山脉、罗霄山脉和环洞庭湖等中药材种植养殖产业带", "整理湖南道地和特色药材目录"⟩
theorem rule_74c4c22163d5_14 (e : Evidence) (i : Position) :
    review check_74c4c22163d5_14 e i = .fulfilled ↔
    e.applies check_74c4c22163d5_14 i (words check_74c4c22163d5_14 i) = .yes ∧
    e.fact check_74c4c22163d5_14 i (words check_74c4c22163d5_14 i) = .yes :=
  positive_iff check_74c4c22163d5_14 e i
example : tests check_74c4c22163d5_14 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《湖南省实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19ff0513ec8
原文节选
第十九条（节选）　进行下列作业，必须事先经公路管理机构同意；影响交通安全的，应当依据法律、行政法规的规定征得有关公安机关的同意：（一）占用、挖掘公路；（二）利用公路及公路附属设施进行牵拉等施工作业；
按引导语核对前两项的归属
-/
def check_34628f8b2e6d_19 : Rule :=
  ⟨"进行下列作业，必须事先经公路管理机构同意；影响交通安全的，应当依据法律、行政法规的规定征得有关公安机关的同意", .member, "占用、挖掘公路", "利用公路及公路附属设施进行牵拉等施工作业"⟩
theorem rule_34628f8b2e6d_19 (e : Evidence) (i : Position) :
    review check_34628f8b2e6d_19 e i = .listed ↔
    e.applies check_34628f8b2e6d_19 i (words check_34628f8b2e6d_19 i) = .yes ∧
    e.fact check_34628f8b2e6d_19 i (words check_34628f8b2e6d_19 i) = .yes :=
  positive_iff check_34628f8b2e6d_19 e i
example : tests check_34628f8b2e6d_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176936c33702390
原文节选
第七条（节选）　台湾同胞以下列方式再投资的，不受人民币出资比例限制，依照国家规定需要审批的，依照规定进行审批:（一）以企业资本公积金、盈余公积金、未分配利润等转增企业资本出资；（二）以从已投资的企业先行回收投资、清算、股权转让、减资等所得再投资；
按引导语核对前两项的归属
-/
def check_48b801e6f720_7 : Rule :=
  ⟨"台湾同胞以下列方式再投资的，不受人民币出资比例限制，依照国家规定需要审批的，依照规定进行审批", .member, "以企业资本公积金、盈余公积金、未分配利润等转增企业资本出资", "以从已投资的企业先行回收投资、清算、股权转让、减资等所得再投资"⟩
theorem rule_48b801e6f720_7 (e : Evidence) (i : Position) :
    review check_48b801e6f720_7 e i = .listed ↔
    e.applies check_48b801e6f720_7 i (words check_48b801e6f720_7 i) = .yes ∧
    e.fact check_48b801e6f720_7 i (words check_48b801e6f720_7 i) = .yes :=
  positive_iff check_48b801e6f720_7 e i
example : tests check_48b801e6f720_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f26b5f7017f29a5b8ea241e
原文节选
第十四条（节选）　非农业建设经依法批准占用耕地的，必须按照规定开垦、整理与所占耕地数量和质量相当的耕地：（一）在国土空间规划确定的城市建设用地范围内依法批准占用耕地的，由设区的市（自治州）、县（市）人民政府负责；（二）在国土空间规划确定的村庄和集镇建设用地范围内依法批准占用耕地的，由县级人民政府、农村集体经济组织负责；
按引导语核对前两项的归属
-/
def check_291b9d3cfd4d_14 : Rule :=
  ⟨"非农业建设经依法批准占用耕地的，必须按照规定开垦、整理与所占耕地数量和质量相当的耕地", .member, "在国土空间规划确定的城市建设用地范围内依法批准占用耕地的，由设区的市（自治州）、县（市）人民政府负责", "在国土空间规划确定的村庄和集镇建设用地范围内依法批准占用耕地的，由县级人民政府、农村集体经济组织负责"⟩
theorem rule_291b9d3cfd4d_14 (e : Evidence) (i : Position) :
    review check_291b9d3cfd4d_14 e i = .listed ↔
    e.applies check_291b9d3cfd4d_14 i (words check_291b9d3cfd4d_14 i) = .yes ∧
    e.fact check_291b9d3cfd4d_14 i (words check_291b9d3cfd4d_14 i) = .yes :=
  positive_iff check_291b9d3cfd4d_14 e i
example : tests check_291b9d3cfd4d_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815a75f566a
原文节选
第二十五条（节选）　建设用地规划条件应当依据经依法批准的控制性详细规划、镇规划、乡规划确定，并具有下列内容：（一）用地位置、面积、界限；（二）用地性质和容积率、建筑高度、建筑密度、绿地率等土地开发强度指标；
按引导语核对前两项的归属
-/
def check_b1c5fb2e22f5_25 : Rule :=
  ⟨"建设用地规划条件应当依据经依法批准的控制性详细规划、镇规划、乡规划确定，并具有下列内容", .member, "用地位置、面积、界限", "用地性质和容积率、建筑高度、建筑密度、绿地率等土地开发强度指标"⟩
theorem rule_b1c5fb2e22f5_25 (e : Evidence) (i : Position) :
    review check_b1c5fb2e22f5_25 e i = .listed ↔
    e.applies check_b1c5fb2e22f5_25 i (words check_b1c5fb2e22f5_25 i) = .yes ∧
    e.fact check_b1c5fb2e22f5_25 i (words check_b1c5fb2e22f5_25 i) = .yes :=
  positive_iff check_b1c5fb2e22f5_25 e i
example : tests check_b1c5fb2e22f5_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938941341746
原文节选
第四条（节选）　居民委员会的任务：（一）宣传宪法、法律、法规和国家的政策，维护居民的合法权益，教育居民履行依法应尽的义务。（二）组织居民开展多种形式的社会主义精神文明建设活动，教育居民爱祖国、爱人民、爱劳动、爱科学、爱社会主义，做有理想、有道德、有文化、有纪律的公民。
按引导语核对前两项的归属
-/
def check_6751b24836d2_4 : Rule :=
  ⟨"居民委员会的任务", .member, "宣传宪法、法律、法规和国家的政策，维护居民的合法权益，教育居民履行依法应尽的义务", "组织居民开展多种形式的社会主义精神文明建设活动，教育居民爱祖国、爱人民、爱劳动、爱科学、爱社会主义，做有理想、有道德、有文化、有纪律的公民"⟩
theorem rule_6751b24836d2_4 (e : Evidence) (i : Position) :
    review check_6751b24836d2_4 e i = .listed ↔
    e.applies check_6751b24836d2_4 i (words check_6751b24836d2_4 i) = .yes ∧
    e.fact check_6751b24836d2_4 i (words check_6751b24836d2_4 i) = .yes :=
  positive_iff check_6751b24836d2_4 e i
example : tests check_6751b24836d2_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08c03017bc2e5e4f700c3
原文节选
第四十条（节选）　违反本办法规定，有关部门、单位及其工作人员有下列行为之一的，由有关人民政府或者主管部门按照管理权限责令限期改正，并给予通报批评；对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：(一)不按照规定履行促进就业工作职责的；(二)不按照规定及时落实促进就业优惠政策的；
按引导语核对前两项的归属
-/
def check_af64e3cfc67c_40 : Rule :=
  ⟨"违反本办法规定，有关部门、单位及其工作人员有下列行为之一的，由有关人民政府或者主管部门按照管理权限责令限期改正，并给予通报批评；对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任", .member, "不按照规定履行促进就业工作职责的", "不按照规定及时落实促进就业优惠政策的"⟩
theorem rule_af64e3cfc67c_40 (e : Evidence) (i : Position) :
    review check_af64e3cfc67c_40 e i = .listed ↔
    e.applies check_af64e3cfc67c_40 i (words check_af64e3cfc67c_40 i) = .yes ∧
    e.fact check_af64e3cfc67c_40 i (words check_af64e3cfc67c_40 i) = .yes :=
  positive_iff check_af64e3cfc67c_40 e i
example : tests check_af64e3cfc67c_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c84e78f6d66b9
原文节选
第四十条（节选）　国家机关、残疾人联合会及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）对侵害残疾人合法权益的申诉、控告、检举不受理，或者受理后不及时处理，造成严重后果的；（二）贪污、挪用、截留、私分残疾人就业保障金或者其他专项用于残疾人事业经费的；
按引导语核对前两项的归属
-/
def check_8ff6bb81b949_40 : Rule :=
  ⟨"国家机关、残疾人联合会及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "对侵害残疾人合法权益的申诉、控告、检举不受理，或者受理后不及时处理，造成严重后果的", "贪污、挪用、截留、私分残疾人就业保障金或者其他专项用于残疾人事业经费的"⟩
theorem rule_8ff6bb81b949_40 (e : Evidence) (i : Position) :
    review check_8ff6bb81b949_40 e i = .listed ↔
    e.applies check_8ff6bb81b949_40 i (words check_8ff6bb81b949_40 i) = .yes ∧
    e.fact check_8ff6bb81b949_40 i (words check_8ff6bb81b949_40 i) = .yes :=
  positive_iff check_8ff6bb81b949_40 e i
example : tests check_8ff6bb81b949_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961dbba8df62ba
原文节选
第三十一条（节选）　办理《母婴保健技术服务执业许可证》按照下列权限审批：（一）施行终止妊娠或者结扎手术的，由县级人民政府卫生健康行政部门审批；（二）开展婚前医学检查的，由县级人民政府卫生健康行政部门审批；
按引导语核对前两项的归属
-/
def check_d836c11ece02_31 : Rule :=
  ⟨"办理《母婴保健技术服务执业许可证》按照下列权限审批", .member, "施行终止妊娠或者结扎手术的，由县级人民政府卫生健康行政部门审批", "开展婚前医学检查的，由县级人民政府卫生健康行政部门审批"⟩
theorem rule_d836c11ece02_31 (e : Evidence) (i : Position) :
    review check_d836c11ece02_31 e i = .listed ↔
    e.applies check_d836c11ece02_31 i (words check_d836c11ece02_31 i) = .yes ∧
    e.fact check_d836c11ece02_31 i (words check_d836c11ece02_31 i) = .yes :=
  positive_iff check_d836c11ece02_31 e i
example : tests check_d836c11ece02_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961dbba8df62ba
原文节选
第三十二条（节选）　办理《母婴保健技术考核合格证书》按照下列权限审批：（一）施行终止妊娠或者结扎手术的，由县级人民政府卫生健康行政部门审批；（二）从事婚前医学检查的，由县级人民政府卫生健康行政部门审批；
按引导语核对前两项的归属
-/
def check_d836c11ece02_32 : Rule :=
  ⟨"办理《母婴保健技术考核合格证书》按照下列权限审批", .member, "施行终止妊娠或者结扎手术的，由县级人民政府卫生健康行政部门审批", "从事婚前医学检查的，由县级人民政府卫生健康行政部门审批"⟩
theorem rule_d836c11ece02_32 (e : Evidence) (i : Position) :
    review check_d836c11ece02_32 e i = .listed ↔
    e.applies check_d836c11ece02_32 i (words check_d836c11ece02_32 i) = .yes ∧
    e.fact check_d836c11ece02_32 i (words check_d836c11ece02_32 i) = .yes :=
  positive_iff check_d836c11ece02_32 e i
example : tests check_d836c11ece02_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文节选
第十一条（节选）　消防救援机构应当履行下列消防工作职责：（一）贯彻执行消防法律、法规、规章和技术规范、技术标准；（二）开展消防宣传教育，组织、指导消防安全培训；
按引导语核对前两项义务
-/
def check_043552042f00_11 : Rule :=
  ⟨"消防救援机构应当履行下列消防工作职责", .must, "贯彻执行消防法律、法规、规章和技术规范、技术标准", "开展消防宣传教育，组织、指导消防安全培训"⟩
theorem rule_043552042f00_11 (e : Evidence) (i : Position) :
    review check_043552042f00_11 e i = .fulfilled ↔
    e.applies check_043552042f00_11 i (words check_043552042f00_11 i) = .yes ∧
    e.fact check_043552042f00_11 i (words check_043552042f00_11 i) = .yes :=
  positive_iff check_043552042f00_11 e i
example : tests check_043552042f00_11 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文节选
第四十二条（节选）　下列人员在上岗前应当经过培训，具备其岗位所需的消防安全专业知识：（一）消防安全管理人员、专职消防队组成人员、保安人员、消防安全课教员；（二）消防工程的设计、施工、监理、维修以及施工图审查人员；
按引导语核对前两项的归属
-/
def check_043552042f00_42 : Rule :=
  ⟨"下列人员在上岗前应当经过培训，具备其岗位所需的消防安全专业知识", .member, "消防安全管理人员、专职消防队组成人员、保安人员、消防安全课教员", "消防工程的设计、施工、监理、维修以及施工图审查人员"⟩
theorem rule_043552042f00_42 (e : Evidence) (i : Position) :
    review check_043552042f00_42 e i = .listed ↔
    e.applies check_043552042f00_42 i (words check_043552042f00_42 i) = .yes ∧
    e.fact check_043552042f00_42 i (words check_043552042f00_42 i) = .yes :=
  positive_iff check_043552042f00_42 e i
example : tests check_043552042f00_42 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省实施《中华人民共和国清洁生产促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1a842ea3f28
原文节选
第二十五条（节选）　有下列情形之一的企业，实行强制性清洁生产审核：(一)污染物排放超过国家和地方规定的排放标准,或者虽未超过国家或者地方规定的排放标准，但重点污染物排放总量超过县级以上人民政府核定的排放总量控制指标的;(二)超过单位产品能源消耗限额标准构成高耗能的;
按引导语核对前两项的归属
-/
def check_60933b87521f_25 : Rule :=
  ⟨"有下列情形之一的企业，实行强制性清洁生产审核", .member, "污染物排放超过国家和地方规定的排放标准,或者虽未超过国家或者地方规定的排放标准，但重点污染物排放总量超过县级以上人民政府核定的排放总量控制指标的", "超过单位产品能源消耗限额标准构成高耗能的"⟩
theorem rule_60933b87521f_25 (e : Evidence) (i : Position) :
    review check_60933b87521f_25 e i = .listed ↔
    e.applies check_60933b87521f_25 i (words check_60933b87521f_25 i) = .yes ∧
    e.fact check_60933b87521f_25 i (words check_60933b87521f_25 i) = .yes :=
  positive_iff check_60933b87521f_25 e i
example : tests check_60933b87521f_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文节选
第五十条（节选）　驾驶机动车有下列情形之一的，处一百元罚款：（一）驾驶摩托车手离车把或者在车把上悬挂物品的；（二）更改、毁损行驶记录仪记录资料的；
按引导语核对前两项的归属
-/
def check_bd2f37a387fe_50 : Rule :=
  ⟨"驾驶机动车有下列情形之一的，处一百元罚款", .member, "驾驶摩托车手离车把或者在车把上悬挂物品的", "更改、毁损行驶记录仪记录资料的"⟩
theorem rule_bd2f37a387fe_50 (e : Evidence) (i : Position) :
    review check_bd2f37a387fe_50 e i = .listed ↔
    e.applies check_bd2f37a387fe_50 i (words check_bd2f37a387fe_50 i) = .yes ∧
    e.fact check_bd2f37a387fe_50 i (words check_bd2f37a387fe_50 i) = .yes :=
  positive_iff check_bd2f37a387fe_50 e i
example : tests check_bd2f37a387fe_50 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省崀山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693742bcd23df
原文节选
第十七条（节选）　在崀山风景名胜区内，除禁止第十六条规定的行为外，还禁止下列行为：（一）改变或者毁损自然景观和古建筑、古墓葬、古碑林、古遗迹等人文景观以及公共设施；（二）开山、采石、采砂、垦荒、烧山、修坟立碑；
按引导语核对前两项的归属
-/
def check_a7a7aa1d3ac1_17 : Rule :=
  ⟨"在崀山风景名胜区内，除禁止第十六条规定的行为外，还禁止下列行为", .member, "改变或者毁损自然景观和古建筑、古墓葬、古碑林、古遗迹等人文景观以及公共设施", "开山、采石、采砂、垦荒、烧山、修坟立碑"⟩
theorem rule_a7a7aa1d3ac1_17 (e : Evidence) (i : Position) :
    review check_a7a7aa1d3ac1_17 e i = .listed ↔
    e.applies check_a7a7aa1d3ac1_17 i (words check_a7a7aa1d3ac1_17 i) = .yes ∧
    e.fact check_a7a7aa1d3ac1_17 i (words check_a7a7aa1d3ac1_17 i) = .yes :=
  positive_iff check_a7a7aa1d3ac1_17 e i
example : tests check_a7a7aa1d3ac1_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128816b993aa7
原文节选
第二十七条（节选）　勘察文件和设计文件编制的依据是：(一)经过审批机关批准的项目建议书、可行性研究报告；(二)经过规划管理部门批准的项目选址意见书、规划设计条件和调查红线图；
按引导语核对前两项的归属
-/
def check_3a45e4edce13_27 : Rule :=
  ⟨"勘察文件和设计文件编制的依据是", .member, "经过审批机关批准的项目建议书、可行性研究报告", "经过规划管理部门批准的项目选址意见书、规划设计条件和调查红线图"⟩
theorem rule_3a45e4edce13_27 (e : Evidence) (i : Position) :
    review check_3a45e4edce13_27 e i = .listed ↔
    e.applies check_3a45e4edce13_27 i (words check_3a45e4edce13_27 i) = .yes ∧
    e.fact check_3a45e4edce13_27 i (words check_3a45e4edce13_27 i) = .yes :=
  positive_iff check_3a45e4edce13_27 e i
example : tests check_3a45e4edce13_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省建设工程监理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189069c100353b1
原文节选
第十四条（节选）　下列建设工程项目的施工准备阶段、施工阶段、保修阶段应当实行监理：（一）国家和本省重点建设工程项目；（二）大中型公用事业建设项目；
按引导语核对前两项的归属
-/
def check_abcd02e455d4_14 : Rule :=
  ⟨"下列建设工程项目的施工准备阶段、施工阶段、保修阶段应当实行监理", .member, "国家和本省重点建设工程项目", "大中型公用事业建设项目"⟩
theorem rule_abcd02e455d4_14 (e : Evidence) (i : Position) :
    review check_abcd02e455d4_14 e i = .listed ↔
    e.applies check_abcd02e455d4_14 i (words check_abcd02e455d4_14 i) = .yes ∧
    e.fact check_abcd02e455d4_14 i (words check_abcd02e455d4_14 i) = .yes :=
  positive_iff check_abcd02e455d4_14 e i
example : tests check_abcd02e455d4_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307b3f7403
原文节选
第十七条（节选）　工程监理单位必须配备与建设工程项目相适应的专业监理人员，按照法律法规以及有关技术标准、设计文件和建设工程承包合同，对工程质量和安全生产实施监理，承担监理责任：（一）审查施工单位建设工程质量和安全生产的保证措施；（二）查验施工单位的安全生产许可证、管理人员的安全生产考核合格证以及特种作业人员的特种作业证；
按引导语核对前两项的归属
-/
def check_c7d028f60503_17 : Rule :=
  ⟨"工程监理单位必须配备与建设工程项目相适应的专业监理人员，按照法律法规以及有关技术标准、设计文件和建设工程承包合同，对工程质量和安全生产实施监理，承担监理责任", .member, "审查施工单位建设工程质量和安全生产的保证措施", "查验施工单位的安全生产许可证、管理人员的安全生产考核合格证以及特种作业人员的特种作业证"⟩
theorem rule_c7d028f60503_17 (e : Evidence) (i : Position) :
    review check_c7d028f60503_17 e i = .listed ↔
    e.applies check_c7d028f60503_17 i (words check_c7d028f60503_17 i) = .yes ∧
    e.fact check_c7d028f60503_17 i (words check_c7d028f60503_17 i) = .yes :=
  positive_iff check_c7d028f60503_17 e i
example : tests check_c7d028f60503_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785804836476f3
原文节选
第二十八条（节选）　县级以上人民政府水行政、交通运输等主管部门及其行政执法人员履行河道采砂相关监督管理职责时，有权采取下列措施：（一）进入采砂生产、运输、存放场所进行调查、取证；（二）要求采（运）砂单位和个人如实提供与河道采（运）砂有关的文件、证照、资料；
按引导语核对前两项的归属
-/
def check_21f949f58c39_28 : Rule :=
  ⟨"县级以上人民政府水行政、交通运输等主管部门及其行政执法人员履行河道采砂相关监督管理职责时，有权采取下列措施", .member, "进入采砂生产、运输、存放场所进行调查、取证", "要求采（运）砂单位和个人如实提供与河道采（运）砂有关的文件、证照、资料"⟩
theorem rule_21f949f58c39_28 (e : Evidence) (i : Position) :
    review check_21f949f58c39_28 e i = .listed ↔
    e.applies check_21f949f58c39_28 i (words check_21f949f58c39_28 i) = .yes ∧
    e.fact check_21f949f58c39_28 i (words check_21f949f58c39_28 i) = .yes :=
  positive_iff check_21f949f58c39_28 e i
example : tests check_21f949f58c39_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081817b52b1b0017b58684d940fc0
原文节选
第三十一条（节选）　违反本条例第十七条第一款规定，货运车辆超限运输的，由县级以上人民政府交通运输主管部门按照下列规定处理：（一）车货总质量未超过最高限值百分之十的，给予批评教育，可以不给予罚款；（二）车货总质量超过最高限值百分之十以上百分之五十以下的，对超过车货总质量最高限值部分，处每吨三百元罚款；
按引导语核对前两项的归属
-/
def check_58d2dc9e7847_31 : Rule :=
  ⟨"违反本条例第十七条第一款规定，货运车辆超限运输的，由县级以上人民政府交通运输主管部门按照下列规定处理", .member, "车货总质量未超过最高限值百分之十的，给予批评教育，可以不给予罚款", "车货总质量超过最高限值百分之十以上百分之五十以下的，对超过车货总质量最高限值部分，处每吨三百元罚款"⟩
theorem rule_58d2dc9e7847_31 (e : Evidence) (i : Position) :
    review check_58d2dc9e7847_31 e i = .listed ↔
    e.applies check_58d2dc9e7847_31 i (words check_58d2dc9e7847_31 i) = .yes ∧
    e.fact check_58d2dc9e7847_31 i (words check_58d2dc9e7847_31 i) = .yes :=
  positive_iff check_58d2dc9e7847_31 e i
example : tests check_58d2dc9e7847_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省洞庭湖区水利管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069fe5fd44f1
原文节选
第十九条（节选）　在堤防管理范围内，禁止下列行为：（一）在大堤、间堤和渍堤上植树、种作物、铲草皮；（二）履带式车辆上堤行驶；
按引导语核对前两项禁止事项
-/
def check_ef5783cf724e_19 : Rule :=
  ⟨"在堤防管理范围内，禁止下列行为", .ban, "在大堤、间堤和渍堤上植树、种作物、铲草皮", "履带式车辆上堤行驶"⟩
theorem rule_ef5783cf724e_19 (e : Evidence) (i : Position) :
    review check_ef5783cf724e_19 e i = .prohibited ↔
    e.applies check_ef5783cf724e_19 i (words check_ef5783cf724e_19 i) = .yes ∧
    e.fact check_ef5783cf724e_19 i (words check_ef5783cf724e_19 i) = .yes :=
  positive_iff check_ef5783cf724e_19 e i
example : tests check_ef5783cf724e_19 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《湖南省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcafead855f2c
原文节选
第十二条（节选）　基础测绘成果按照以下规定定期更新：（一）测绘基准和测绘系统复测周期为五年至十年；（二）遥感影像、国家基本比例尺地图和数字化产品、基础地理信息数据库和地理信息公共服务平台、标准地图实行年度更新；
按引导语核对前两项的归属
-/
def check_9f50402cc913_12 : Rule :=
  ⟨"基础测绘成果按照以下规定定期更新", .member, "测绘基准和测绘系统复测周期为五年至十年", "遥感影像、国家基本比例尺地图和数字化产品、基础地理信息数据库和地理信息公共服务平台、标准地图实行年度更新"⟩
theorem rule_9f50402cc913_12 (e : Evidence) (i : Position) :
    review check_9f50402cc913_12 e i = .listed ↔
    e.applies check_9f50402cc913_12 i (words check_9f50402cc913_12 i) = .yes ∧
    e.fact check_9f50402cc913_12 i (words check_9f50402cc913_12 i) = .yes :=
  positive_iff check_9f50402cc913_12 e i
example : tests check_9f50402cc913_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第十九条（节选）　经营者制作的格式合同、通知、声明、店堂告示等格式条款，应当符合法律、法规的规定，不得含有下列内容：（一）让消费者承担应当由经营者承担的义务；（二）免除经营者依法应当承担的责任；
按引导语核对前两项的归属
-/
def check_9719d3949c56_19 : Rule :=
  ⟨"经营者制作的格式合同、通知、声明、店堂告示等格式条款，应当符合法律、法规的规定，不得含有下列内容", .member, "让消费者承担应当由经营者承担的义务", "免除经营者依法应当承担的责任"⟩
theorem rule_9719d3949c56_19 (e : Evidence) (i : Position) :
    review check_9719d3949c56_19 e i = .listed ↔
    e.applies check_9719d3949c56_19 i (words check_9719d3949c56_19 i) = .yes ∧
    e.fact check_9719d3949c56_19 i (words check_9719d3949c56_19 i) = .yes :=
  positive_iff check_9719d3949c56_19 e i
example : tests check_9719d3949c56_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b17d0631ac
原文节选
第四十条（节选）　从事非学历教育培训的机构，应当如实告知受教育者及其监护人关于培养目标、课程设置、师资状况、教学地址、收费项目和标准等情况，不得有下列侵害受教育者合法权益的行为：（一）以虚假广告、虚假招生简章、保证升学或者就业等欺诈手段诱导受教育者；（二）擅自提高收费标准或者增加收费项目；
按引导语核对前两项的归属
-/
def check_9719d3949c56_40 : Rule :=
  ⟨"从事非学历教育培训的机构，应当如实告知受教育者及其监护人关于培养目标、课程设置、师资状况、教学地址、收费项目和标准等情况，不得有下列侵害受教育者合法权益的行为", .member, "以虚假广告、虚假招生简章、保证升学或者就业等欺诈手段诱导受教育者", "擅自提高收费标准或者增加收费项目"⟩
theorem rule_9719d3949c56_40 (e : Evidence) (i : Position) :
    review check_9719d3949c56_40 e i = .listed ↔
    e.applies check_9719d3949c56_40 i (words check_9719d3949c56_40 i) = .yes ∧
    e.fact check_9719d3949c56_40 i (words check_9719d3949c56_40 i) = .yes :=
  positive_iff check_9719d3949c56_40 e i
example : tests check_9719d3949c56_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省涉案物价格鉴证管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc9ff5f15
原文节选
第二十五条（节选）　价格鉴证机构和人员有下列情形之一的，由价格主管部门给予警告，责令改正；有违法所得的，没收违法所得；对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）从事价格评估社会中介服务的；（二）价格鉴证人员同时在两个或者两个以上价格鉴证机构执业或者以个人名义接受涉案物价格鉴证业务的；
按引导语核对前两项的归属
-/
def check_1e5077812212_25 : Rule :=
  ⟨"价格鉴证机构和人员有下列情形之一的，由价格主管部门给予警告，责令改正；有违法所得的，没收违法所得；对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任", .member, "从事价格评估社会中介服务的", "价格鉴证人员同时在两个或者两个以上价格鉴证机构执业或者以个人名义接受涉案物价格鉴证业务的"⟩
theorem rule_1e5077812212_25 (e : Evidence) (i : Position) :
    review check_1e5077812212_25 e i = .listed ↔
    e.applies check_1e5077812212_25 i (words check_1e5077812212_25 i) = .yes ∧
    e.fact check_1e5077812212_25 i (words check_1e5077812212_25 i) = .yes :=
  positive_iff check_1e5077812212_25 e i
example : tests check_1e5077812212_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477feb0b3711
原文节选
第六条（节选）　渔政监督管理的主要任务：（一）宣传渔业法律、法规，监督检查渔业法律、法规的实施。（二）登记检验渔业船舶，核发渔船牌照、渔船驾驶执照和捕捞许可证，调查处理渔业船舶之间的交通事故。
按引导语核对前两项义务
-/
def check_120c656d809b_6 : Rule :=
  ⟨"渔政监督管理的主要任务", .must, "宣传渔业法律、法规，监督检查渔业法律、法规的实施", "登记检验渔业船舶，核发渔船牌照、渔船驾驶执照和捕捞许可证，调查处理渔业船舶之间的交通事故"⟩
theorem rule_120c656d809b_6 (e : Evidence) (i : Position) :
    review check_120c656d809b_6 e i = .fulfilled ↔
    e.applies check_120c656d809b_6 i (words check_120c656d809b_6 i) = .yes ∧
    e.fact check_120c656d809b_6 i (words check_120c656d809b_6 i) = .yes :=
  positive_iff check_120c656d809b_6 e i
example : tests check_120c656d809b_6 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《湖南省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c525be6071
原文节选
第七十二条（节选）　本条例下列用语的含义是：（一）业主，是指房屋的所有权人；（二）物业使用人，是指物业的承租人和实际使用物业的其他人；
按引导语核对前两项的归属
-/
def check_f6cb45b649f8_72 : Rule :=
  ⟨"本条例下列用语的含义是", .member, "业主，是指房屋的所有权人", "物业使用人，是指物业的承租人和实际使用物业的其他人"⟩
theorem rule_f6cb45b649f8_72 (e : Evidence) (i : Position) :
    review check_f6cb45b649f8_72 e i = .listed ↔
    e.applies check_f6cb45b649f8_72 i (words check_f6cb45b649f8_72 i) = .yes ∧
    e.fact check_f6cb45b649f8_72 i (words check_f6cb45b649f8_72 i) = .yes :=
  positive_iff check_f6cb45b649f8_72 e i
example : tests check_f6cb45b649f8_72 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288df6304452
原文节选
第三十四条（节选）　窃电时间能够查明的，窃电量按照下列方法确定：（一）在供电企业的供电设施或者其他用户的用电设施上私自接线或者绕越供电企业用电计量装置用电的，所窃电量按私接用电设备额定容量（千伏安视同千瓦）乘以实际窃用时间计算确定。（二）以其他方式窃电的，所窃电量按计费电能表额定电流值（对装有限流器的，按限流器整定电流值）所指的容量（千伏安视同千瓦）乘以实际窃用时间计算确定。
按引导语核对前两项的归属
-/
def check_bde946273f03_34 : Rule :=
  ⟨"窃电时间能够查明的，窃电量按照下列方法确定", .member, "在供电企业的供电设施或者其他用户的用电设施上私自接线或者绕越供电企业用电计量装置用电的，所窃电量按私接用电设备额定容量（千伏安视同千瓦）乘以实际窃用时间计算确定", "以其他方式窃电的，所窃电量按计费电能表额定电流值（对装有限流器的，按限流器整定电流值）所指的容量（千伏安视同千瓦）乘以实际窃用时间计算确定"⟩
theorem rule_bde946273f03_34 (e : Evidence) (i : Position) :
    review check_bde946273f03_34 e i = .listed ↔
    e.applies check_bde946273f03_34 i (words check_bde946273f03_34 i) = .yes ∧
    e.fact check_bde946273f03_34 i (words check_bde946273f03_34 i) = .yes :=
  positive_iff check_bde946273f03_34 e i
example : tests check_bde946273f03_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c15201816524c9f322f1
原文节选
第二十三条（节选）　对违反法定义务或者约定义务的信用主体，经审查后，由国家机关在法定权限范围内就相关联的事项采取下列监管措施：（一）在实施行政许可等工作中，列为重点审查对象；（二）在财政性资金和项目支持中，根据实际情况给予相应限制;
按引导语核对前两项的归属
-/
def check_891491d45673_23 : Rule :=
  ⟨"对违反法定义务或者约定义务的信用主体，经审查后，由国家机关在法定权限范围内就相关联的事项采取下列监管措施", .member, "在实施行政许可等工作中，列为重点审查对象", "在财政性资金和项目支持中，根据实际情况给予相应限制"⟩
theorem rule_891491d45673_23 (e : Evidence) (i : Position) :
    review check_891491d45673_23 e i = .listed ↔
    e.applies check_891491d45673_23 i (words check_891491d45673_23 i) = .yes ∧
    e.fact check_891491d45673_23 i (words check_891491d45673_23 i) = .yes :=
  positive_iff check_891491d45673_23 e i
example : tests check_891491d45673_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017689132ef80918
原文节选
第三十一条（节选）　对下列不履行本条例规定职责的单位，社会治安综合治理主管部门给予通报批评，可以建议有关主管部门或者行政监察机关对其社会治安综合治理责任人给予行政处分：（一）忽视社会治安综合治理工作，导致本单位治安秩序混乱，严重影响正常生产、工作、生活秩序的；（二）对单位内部不安定因素或者矛盾化解、调处不力、造成严重后果的；
按引导语核对前两项的归属
-/
def check_786122e6c2d3_31 : Rule :=
  ⟨"对下列不履行本条例规定职责的单位，社会治安综合治理主管部门给予通报批评，可以建议有关主管部门或者行政监察机关对其社会治安综合治理责任人给予行政处分", .member, "忽视社会治安综合治理工作，导致本单位治安秩序混乱，严重影响正常生产、工作、生活秩序的", "对单位内部不安定因素或者矛盾化解、调处不力、造成严重后果的"⟩
theorem rule_786122e6c2d3_31 (e : Evidence) (i : Position) :
    review check_786122e6c2d3_31 e i = .listed ↔
    e.applies check_786122e6c2d3_31 i (words check_786122e6c2d3_31 i) = .yes ∧
    e.fact check_786122e6c2d3_31 i (words check_786122e6c2d3_31 i) = .yes :=
  positive_iff check_786122e6c2d3_31 e i
example : tests check_786122e6c2d3_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181f6c410895ca3
原文节选
第十八条（节选）　以社会科学普及为名,从事下列活动的,依法给予处罚:(一)散布谣言;(二)组织、教唆、胁迫、诱骗、煽动他人从事邪教、会道门、迷信活动;
按引导语核对前两项的归属
-/
def check_2944a0f4e6bb_18 : Rule :=
  ⟨"以社会科学普及为名,从事下列活动的,依法给予处罚", .member, "散布谣言", "组织、教唆、胁迫、诱骗、煽动他人从事邪教、会道门、迷信活动"⟩
theorem rule_2944a0f4e6bb_18 (e : Evidence) (i : Position) :
    review check_2944a0f4e6bb_18 e i = .listed ↔
    e.applies check_2944a0f4e6bb_18 i (words check_2944a0f4e6bb_18 i) = .yes ∧
    e.fact check_2944a0f4e6bb_18 i (words check_2944a0f4e6bb_18 i) = .yes :=
  positive_iff check_2944a0f4e6bb_18 e i
example : tests check_2944a0f4e6bb_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省社区治理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8346aab170f
原文节选
第八条（节选）　县级以上人民政府及其有关部门应当提供下列服务：（一）依法制定社区公共服务目录，延伸办理与居民生产生活密切相关的公共服务事项。（二）加强对困境未成年人、失能老年人、特困人员、低保对象、残疾人、就业困难人员等群体的关爱照护。
按引导语核对前两项义务
-/
def check_e4aae208fec7_8 : Rule :=
  ⟨"县级以上人民政府及其有关部门应当提供下列服务", .must, "依法制定社区公共服务目录，延伸办理与居民生产生活密切相关的公共服务事项", "加强对困境未成年人、失能老年人、特困人员、低保对象、残疾人、就业困难人员等群体的关爱照护"⟩
theorem rule_e4aae208fec7_8 (e : Evidence) (i : Position) :
    review check_e4aae208fec7_8 e i = .fulfilled ↔
    e.applies check_e4aae208fec7_8 i (words check_e4aae208fec7_8 i) = .yes ∧
    e.fact check_e4aae208fec7_8 i (words check_e4aae208fec7_8 i) = .yes :=
  positive_iff check_e4aae208fec7_8 e i
example : tests check_e4aae208fec7_8 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《湖南省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e7b324ee0
原文节选
第二十条（节选）　科协经费来源：（一）人民政府的拨款；（二）会员缴纳的会费；
按引导语核对前两项的归属
-/
def check_fd3023166bb4_20 : Rule :=
  ⟨"科协经费来源", .member, "人民政府的拨款", "会员缴纳的会费"⟩
theorem rule_fd3023166bb4_20 (e : Evidence) (i : Position) :
    review check_fd3023166bb4_20 e i = .listed ↔
    e.applies check_fd3023166bb4_20 i (words check_fd3023166bb4_20 i) = .yes ∧
    e.fact check_fd3023166bb4_20 i (words check_fd3023166bb4_20 i) = .yes :=
  positive_iff check_fd3023166bb4_20 e i
example : tests check_fd3023166bb4_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省秸秆综合利用若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0571e86607c76
原文节选
第二条（节选）　秸秆综合利用主要是指对水稻、油菜、玉米、棉花等农作物的秸秆按照下列方式予以利用：（一）肥料化，将秸秆还田以及用于有机肥生产和应用；（二）饲料化，利用秸秆作为饲料或者作为原料生产优质饲料；
按引导语核对前两项的归属
-/
def check_021985285fb8_2 : Rule :=
  ⟨"秸秆综合利用主要是指对水稻、油菜、玉米、棉花等农作物的秸秆按照下列方式予以利用", .member, "肥料化，将秸秆还田以及用于有机肥生产和应用", "饲料化，利用秸秆作为饲料或者作为原料生产优质饲料"⟩
theorem rule_021985285fb8_2 (e : Evidence) (i : Position) :
    review check_021985285fb8_2 e i = .listed ↔
    e.applies check_021985285fb8_2 i (words check_021985285fb8_2 i) = .yes ∧
    e.fact check_021985285fb8_2 i (words check_021985285fb8_2 i) = .yes :=
  positive_iff check_021985285fb8_2 e i
example : tests check_021985285fb8_2 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817192657b0
原文节选
第十七条（节选）　职工代表的义务：（一）学习、宣传有关法律、法规、政策，熟悉、了解本单位情况，提高参与民主管理的能力；（二）如实反映职工的意见和要求，维护职工的合法权益，执行职工代表大会依法作出的决议、决定，做好职工代表大会交办的各项工作；
按引导语核对前两项的归属
-/
def check_ea90f1dccf19_17 : Rule :=
  ⟨"职工代表的义务", .member, "学习、宣传有关法律、法规、政策，熟悉、了解本单位情况，提高参与民主管理的能力", "如实反映职工的意见和要求，维护职工的合法权益，执行职工代表大会依法作出的决议、决定，做好职工代表大会交办的各项工作"⟩
theorem rule_ea90f1dccf19_17 (e : Evidence) (i : Position) :
    review check_ea90f1dccf19_17 e i = .listed ↔
    e.applies check_ea90f1dccf19_17 i (words check_ea90f1dccf19_17 i) = .yes ∧
    e.fact check_ea90f1dccf19_17 i (words check_ea90f1dccf19_17 i) = .yes :=
  positive_iff check_ea90f1dccf19_17 e i
example : tests check_ea90f1dccf19_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128898014405d
原文节选
第四十条（节选）　任何单位和个人不得有下列行为：（一）擅自迁移、毁损邮筒（箱）、邮政报刊亭、信报箱等邮政设施；（二）在邮政出入通道设摊、堆物，妨害用邮或者影响运邮车辆通行；
按引导语核对前两项禁止事项
-/
def check_02f218506635_40 : Rule :=
  ⟨"任何单位和个人不得有下列行为", .ban, "擅自迁移、毁损邮筒（箱）、邮政报刊亭、信报箱等邮政设施", "在邮政出入通道设摊、堆物，妨害用邮或者影响运邮车辆通行"⟩
theorem rule_02f218506635_40 (e : Evidence) (i : Position) :
    review check_02f218506635_40 e i = .prohibited ↔
    e.applies check_02f218506635_40 i (words check_02f218506635_40 i) = .yes ∧
    e.fact check_02f218506635_40 i (words check_02f218506635_40 i) = .yes :=
  positive_iff check_02f218506635_40 e i
example : tests check_02f218506635_40 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《湖南省长株潭国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669ec7e72713f
原文节选
第二十九条（节选）　自创区进行的创新活动，未能实现预期目标，但同时符合以下情形的，对当事人不作负面评价，免予追究相关责任：（一）创新方案的制定和实施不违反法律、法规规定；（二）相关人员履行了勤勉尽责义务；
按引导语核对前两项的归属
-/
def check_92f6502760a3_29 : Rule :=
  ⟨"自创区进行的创新活动，未能实现预期目标，但同时符合以下情形的，对当事人不作负面评价，免予追究相关责任", .member, "创新方案的制定和实施不违反法律、法规规定", "相关人员履行了勤勉尽责义务"⟩
theorem rule_92f6502760a3_29 (e : Evidence) (i : Position) :
    review check_92f6502760a3_29 e i = .listed ↔
    e.applies check_92f6502760a3_29 i (words check_92f6502760a3_29 i) = .yes ∧
    e.fact check_92f6502760a3_29 i (words check_92f6502760a3_29 i) = .yes :=
  positive_iff check_92f6502760a3_29 e i
example : tests check_92f6502760a3_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401829185952c16cf
原文节选
第十六条（节选）　除预算法第四十八条规定内容外，对预算草案及其报告、预算执行情况的报告重点审查下列内容：（一）贯彻落实党中央重大方针政策、决策部署情况；（二）法律法规有关财政支持和保障规定的落实情况；
按引导语核对前两项的归属
-/
def check_7f6c61f49d03_16 : Rule :=
  ⟨"除预算法第四十八条规定内容外，对预算草案及其报告、预算执行情况的报告重点审查下列内容", .member, "贯彻落实党中央重大方针政策、决策部署情况", "法律法规有关财政支持和保障规定的落实情况"⟩
theorem rule_7f6c61f49d03_16 (e : Evidence) (i : Position) :
    review check_7f6c61f49d03_16 e i = .listed ↔
    e.applies check_7f6c61f49d03_16 i (words check_7f6c61f49d03_16 i) = .yes ∧
    e.fact check_7f6c61f49d03_16 i (words check_7f6c61f49d03_16 i) = .yes :=
  positive_iff check_7f6c61f49d03_16 e i
example : tests check_7f6c61f49d03_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401829185952c16cf
原文节选
第二十八条（节选）　除预算法第七十九条规定内容外，决算草案审查重点包括以下内容：（一）决算编制符合有关法律、法规规定的情况；（二）收支决算总量与预算比较的变动情况；
按引导语核对前两项的归属
-/
def check_7f6c61f49d03_28 : Rule :=
  ⟨"除预算法第七十九条规定内容外，决算草案审查重点包括以下内容", .member, "决算编制符合有关法律、法规规定的情况", "收支决算总量与预算比较的变动情况"⟩
theorem rule_7f6c61f49d03_28 (e : Evidence) (i : Position) :
    review check_7f6c61f49d03_28 e i = .listed ↔
    e.applies check_7f6c61f49d03_28 i (words check_7f6c61f49d03_28 i) = .yes ∧
    e.fact check_7f6c61f49d03_28 i (words check_7f6c61f49d03_28 i) = .yes :=
  positive_iff check_7f6c61f49d03_28 e i
example : tests check_7f6c61f49d03_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省预防中小学生溺水若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902a7ece8776c8
原文节选
第三条（节选）　中小学校应当履行以下预防中小学生溺水职责：（一）有针对性地对中小学生进行预防溺水知识教育，培养学生预防溺水的安全意识，创造条件开展游泳技能和自救技能培训，提高学生辨别危险水域、熟习水性的能力和自救能力；（二）出现中小学生未按时到校、学校提早或者延迟放学等特殊情形时，及时与中小学生父母或者其他监护人联系，在溺水风险较高的时段及时提醒中小学生父母或者其他监护人，共同做好预防溺水工作；
按引导语核对前两项义务
-/
def check_e4035c4df3bb_3 : Rule :=
  ⟨"中小学校应当履行以下预防中小学生溺水职责", .must, "有针对性地对中小学生进行预防溺水知识教育，培养学生预防溺水的安全意识，创造条件开展游泳技能和自救技能培训，提高学生辨别危险水域、熟习水性的能力和自救能力", "出现中小学生未按时到校、学校提早或者延迟放学等特殊情形时，及时与中小学生父母或者其他监护人联系，在溺水风险较高的时段及时提醒中小学生父母或者其他监护人，共同做好预防溺水工作"⟩
theorem rule_e4035c4df3bb_3 (e : Evidence) (i : Position) :
    review check_e4035c4df3bb_3 e i = .fulfilled ↔
    e.applies check_e4035c4df3bb_3 i (words check_e4035c4df3bb_3 i) = .yes ∧
    e.fact check_e4035c4df3bb_3 i (words check_e4035c4df3bb_3 i) = .yes :=
  positive_iff check_e4035c4df3bb_3 e i
example : tests check_e4035c4df3bb_3 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《湖南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f03550d967930
原文节选
第三十一条（节选）　高速公路经营者应当依法收费，不得有下列行为：（一）擅自扩大车辆通行费收费范围或者提高收费标准。（二）在车辆通行费外加收或者代收其他费用。
按引导语核对前两项的归属
-/
def check_d85874de50f2_31 : Rule :=
  ⟨"高速公路经营者应当依法收费，不得有下列行为", .member, "擅自扩大车辆通行费收费范围或者提高收费标准", "在车辆通行费外加收或者代收其他费用"⟩
theorem rule_d85874de50f2_31 (e : Evidence) (i : Position) :
    review check_d85874de50f2_31 e i = .listed ↔
    e.applies check_d85874de50f2_31 i (words check_d85874de50f2_31 i) = .yes ∧
    e.fact check_d85874de50f2_31 i (words check_d85874de50f2_31 i) = .yes :=
  positive_iff check_d85874de50f2_31 e i
example : tests check_d85874de50f2_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f03550d967930
原文节选
第四十三条（节选）　禁止下列损坏、污染高速公路，影响高速公路畅通以及危及高速公路安全的行为：（一）在高速公路及其用地范围内，摆摊设点、种植作物、放养牲畜、焚烧、燃放、堆放物品、倾倒垃圾、设置障碍、挖沟引水、排放废水。（二）在高速公路大中型桥梁周围两百米、隧道上方和洞口外一百米范围内，以及在高速公路用地外缘起向外一百米范围内挖砂、采石、采矿、倾倒废弃物。
按引导语核对前两项禁止事项
-/
def check_d85874de50f2_43 : Rule :=
  ⟨"禁止下列损坏、污染高速公路，影响高速公路畅通以及危及高速公路安全的行为", .ban, "在高速公路及其用地范围内，摆摊设点、种植作物、放养牲畜、焚烧、燃放、堆放物品、倾倒垃圾、设置障碍、挖沟引水、排放废水", "在高速公路大中型桥梁周围两百米、隧道上方和洞口外一百米范围内，以及在高速公路用地外缘起向外一百米范围内挖砂、采石、采矿、倾倒废弃物"⟩
theorem rule_d85874de50f2_43 (e : Evidence) (i : Position) :
    review check_d85874de50f2_43 e i = .prohibited ↔
    e.applies check_d85874de50f2_43 i (words check_d85874de50f2_43 i) = .yes ∧
    e.fact check_d85874de50f2_43 i (words check_d85874de50f2_43 i) = .yes :=
  positive_iff check_d85874de50f2_43 e i
example : tests check_d85874de50f2_43 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement

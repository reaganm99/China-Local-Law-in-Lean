import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第十三条（节选）　立法规划、立法计划中的立法建议项目来源包括：（一）省人民代表大会代表提出的议案、建议；（二）有权提出地方性法规案的机关提出的项目；
列举前两项归类核对
-/
def check_e847b4816944_13 : Rule :=
  ⟨"立法规划、立法计划中的立法建议项目来源包括", .member, "省人民代表大会代表提出的议案、建议", "有权提出地方性法规案的机关提出的项目"⟩
theorem rule_e847b4816944_13 (e : Evidence) (i : Position) :
    review check_e847b4816944_13 e i = .listed ↔
    e.applies check_e847b4816944_13 i (words check_e847b4816944_13 i) = .yes ∧
    e.fact check_e847b4816944_13 i (words check_e847b4816944_13 i) = .yes :=
  positive_iff check_e847b4816944_13 e i
example : tests check_e847b4816944_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01893f3eb5cf7e2b
原文节选
第三十一条（节选）　秘书长的主要职责：（一）负责省人民代表大会会议、常务委员会会议和主任会议的筹备组织工作；（二）负责处理常务委员会会议和主任会议交办的工作；
列举前两项归类核对
-/
def check_07c7abefa00e_31 : Rule :=
  ⟨"秘书长的主要职责", .member, "负责省人民代表大会会议、常务委员会会议和主任会议的筹备组织工作", "负责处理常务委员会会议和主任会议交办的工作"⟩
theorem rule_07c7abefa00e_31 (e : Evidence) (i : Position) :
    review check_07c7abefa00e_31 e i = .listed ↔
    e.applies check_07c7abefa00e_31 i (words check_07c7abefa00e_31 i) = .yes ∧
    e.fact check_07c7abefa00e_31 i (words check_07c7abefa00e_31 i) = .yes :=
  positive_iff check_07c7abefa00e_31 e i
example : tests check_07c7abefa00e_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01893f3eb5cf7e2b
原文节选
第四十一条（节选）　办公厅是常务委员会的办事机构，主要职责：（一）承办省人民代表大会会议、常务委员会会议、主任会议以及常务委员会召开的其他会议的筹备工作，协同专门委员会做好专门委员会会议的服务工作；（二）拟订常务委员会年度工作要点、监督工作计划草案；
列举前两项归类核对
-/
def check_07c7abefa00e_41 : Rule :=
  ⟨"办公厅是常务委员会的办事机构，主要职责", .member, "承办省人民代表大会会议、常务委员会会议、主任会议以及常务委员会召开的其他会议的筹备工作，协同专门委员会做好专门委员会会议的服务工作", "拟订常务委员会年度工作要点、监督工作计划草案"⟩
theorem rule_07c7abefa00e_41 (e : Evidence) (i : Position) :
    review check_07c7abefa00e_41 e i = .listed ↔
    e.applies check_07c7abefa00e_41 i (words check_07c7abefa00e_41 i) = .yes ∧
    e.fact check_07c7abefa00e_41 i (words check_07c7abefa00e_41 i) = .yes :=
  positive_iff check_07c7abefa00e_41 e i
example : tests check_07c7abefa00e_41 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01893f3eb5cf7e2b
原文节选
第四十二条（节选）　法制工作委员会是常务委员会的工作机构，主要职责：（一）拟订常务委员会立法规划和年度立法工作计划草案；（二）受主任会议委托，拟订有关议案草案；
列举前两项归类核对
-/
def check_07c7abefa00e_42 : Rule :=
  ⟨"法制工作委员会是常务委员会的工作机构，主要职责", .member, "拟订常务委员会立法规划和年度立法工作计划草案", "受主任会议委托，拟订有关议案草案"⟩
theorem rule_07c7abefa00e_42 (e : Evidence) (i : Position) :
    review check_07c7abefa00e_42 e i = .listed ↔
    e.applies check_07c7abefa00e_42 i (words check_07c7abefa00e_42 i) = .yes ∧
    e.fact check_07c7abefa00e_42 i (words check_07c7abefa00e_42 i) = .yes :=
  positive_iff check_07c7abefa00e_42 e i
example : tests check_07c7abefa00e_42 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01893f3eb5cf7e2b
原文节选
第四十三条（节选）　预算工作委员会是常务委员会的工作机构，主要职责：（一）协助财政经济委员会承担省人民代表大会及其常务委员会审查预算决算、审查预算调整方案和监督预算执行方面的具体工作；（二）承担国有资产管理情况监督、审计工作及审计查出问题整改情况跟踪监督的具体工作；
列举前两项归类核对
-/
def check_07c7abefa00e_43 : Rule :=
  ⟨"预算工作委员会是常务委员会的工作机构，主要职责", .member, "协助财政经济委员会承担省人民代表大会及其常务委员会审查预算决算、审查预算调整方案和监督预算执行方面的具体工作", "承担国有资产管理情况监督、审计工作及审计查出问题整改情况跟踪监督的具体工作"⟩
theorem rule_07c7abefa00e_43 (e : Evidence) (i : Position) :
    review check_07c7abefa00e_43 e i = .listed ↔
    e.applies check_07c7abefa00e_43 i (words check_07c7abefa00e_43 i) = .yes ∧
    e.fact check_07c7abefa00e_43 i (words check_07c7abefa00e_43 i) = .yes :=
  positive_iff check_07c7abefa00e_43 e i
example : tests check_07c7abefa00e_43 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省人民调解工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe01143f19
原文节选
第三十七条（节选）　设立人民调解委员会的乡、民族乡、镇人民政府、街道办事处、村（牧）民委员会、居民委员会及其他单位和组织，应当为人民调解委员会开展工作创造下列基本条件：（一）开展人民调解工作必需的场所；（二）人民调解委员会的印章和标牌；
列举前两项分别核对
-/
def check_b40bb51e2733_37 : Rule :=
  ⟨"设立人民调解委员会的乡、民族乡、镇人民政府、街道办事处、村（牧）民委员会、居民委员会及其他单位和组织，应当为人民调解委员会开展工作创造下列基本条件", .must, "开展人民调解工作必需的场所", "人民调解委员会的印章和标牌"⟩
theorem rule_b40bb51e2733_37 (e : Evidence) (i : Position) :
    review check_b40bb51e2733_37 e i = .fulfilled ↔
    e.applies check_b40bb51e2733_37 i (words check_b40bb51e2733_37 i) = .yes ∧
    e.fact check_b40bb51e2733_37 i (words check_b40bb51e2733_37 i) = .yes :=
  positive_iff check_b40bb51e2733_37 e i
example : tests check_b40bb51e2733_37 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《青海省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f397cf4f3ad7
原文节选
第十二条（节选）　纳入公共信用信息目录的基础信息包括以下内容：（一）自然人的姓名、身份证号码等身份识别信息；（二）法人和非法人组织的登记注册信息；
列举前两项归类核对
-/
def check_5798ff94b3e4_12 : Rule :=
  ⟨"纳入公共信用信息目录的基础信息包括以下内容", .member, "自然人的姓名、身份证号码等身份识别信息", "法人和非法人组织的登记注册信息"⟩
theorem rule_5798ff94b3e4_12 (e : Evidence) (i : Position) :
    review check_5798ff94b3e4_12 e i = .listed ↔
    e.applies check_5798ff94b3e4_12 i (words check_5798ff94b3e4_12 i) = .yes ∧
    e.fact check_5798ff94b3e4_12 i (words check_5798ff94b3e4_12 i) = .yes :=
  positive_iff check_5798ff94b3e4_12 e i
example : tests check_5798ff94b3e4_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f397cf4f3ad7
原文节选
第十四条（节选）　纳入公共信用信息目录的其他信息包括以下内容：（一）见义勇为、慈善捐赠、志愿服务等信息；（二）获得表彰、奖励等信息；
列举前两项归类核对
-/
def check_5798ff94b3e4_14 : Rule :=
  ⟨"纳入公共信用信息目录的其他信息包括以下内容", .member, "见义勇为、慈善捐赠、志愿服务等信息", "获得表彰、奖励等信息"⟩
theorem rule_5798ff94b3e4_14 (e : Evidence) (i : Position) :
    review check_5798ff94b3e4_14 e i = .listed ↔
    e.applies check_5798ff94b3e4_14 i (words check_5798ff94b3e4_14 i) = .yes ∧
    e.fact check_5798ff94b3e4_14 i (words check_5798ff94b3e4_14 i) = .yes :=
  positive_iff check_5798ff94b3e4_14 e i
example : tests check_5798ff94b3e4_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f62a5e45c66
原文节选
第二十三条（节选）　对规范性文件进行审查，应当重点审查以下内容：（一）是否符合党中央的重大决策部署和国家重大改革方向；（二）是否超越权限，减损公民、法人和其他组织权利或者增加其义务；
列举前两项分别核对
-/
def check_b29b9a103b77_23 : Rule :=
  ⟨"对规范性文件进行审查，应当重点审查以下内容", .must, "是否符合党中央的重大决策部署和国家重大改革方向", "是否超越权限，减损公民、法人和其他组织权利或者增加其义务"⟩
theorem rule_b29b9a103b77_23 (e : Evidence) (i : Position) :
    review check_b29b9a103b77_23 e i = .fulfilled ↔
    e.applies check_b29b9a103b77_23 i (words check_b29b9a103b77_23 i) = .yes ∧
    e.fact check_b29b9a103b77_23 i (words check_b29b9a103b77_23 i) = .yes :=
  positive_iff check_b29b9a103b77_23 e i
example : tests check_b29b9a103b77_23 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《青海省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a3d21a92705c3
原文节选
第三十条（节选）　作出房屋征收决定的市、县级人民政府应当对被征收人给予补偿，补偿的范围包括：（一）被征收房屋价值的补偿；（二）因征收房屋造成搬迁、临时安置的补偿；
列举前两项归类核对
-/
def check_4379b9a28128_30 : Rule :=
  ⟨"作出房屋征收决定的市、县级人民政府应当对被征收人给予补偿，补偿的范围包括", .member, "被征收房屋价值的补偿", "因征收房屋造成搬迁、临时安置的补偿"⟩
theorem rule_4379b9a28128_30 (e : Evidence) (i : Position) :
    review check_4379b9a28128_30 e i = .listed ↔
    e.applies check_4379b9a28128_30 i (words check_4379b9a28128_30 i) = .yes ∧
    e.fact check_4379b9a28128_30 i (words check_4379b9a28128_30 i) = .yes :=
  positive_iff check_4379b9a28128_30 e i
example : tests check_4379b9a28128_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101a43ca5d06
原文节选
第十三条（节选）　房地产转让主要包括下列方式：（一）买卖；（二）交换；
列举前两项归类核对
-/
def check_fbe7b8f32a14_13 : Rule :=
  ⟨"房地产转让主要包括下列方式", .member, "买卖", "交换"⟩
theorem rule_fbe7b8f32a14_13 (e : Evidence) (i : Position) :
    review check_fbe7b8f32a14_13 e i = .listed ↔
    e.applies check_fbe7b8f32a14_13 i (words check_fbe7b8f32a14_13 i) = .yes ∧
    e.fact check_fbe7b8f32a14_13 i (words check_fbe7b8f32a14_13 i) = .yes :=
  positive_iff check_fbe7b8f32a14_13 e i
example : tests check_fbe7b8f32a14_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475c5b417567
原文节选
第二十五条（节选）　代表小组活动的主要内容：（一）学习宣传宪法、法律和法规，贯彻本级和上级人民代表大会及其常务委员会的决议、决定；（二）采取视察、调研、执法检查等多种形式联系人民群众，反映他们的意见和要求，推动本级人民政府改进工作；
列举前两项归类核对
-/
def check_934efe060df5_25 : Rule :=
  ⟨"代表小组活动的主要内容", .member, "学习宣传宪法、法律和法规，贯彻本级和上级人民代表大会及其常务委员会的决议、决定", "采取视察、调研、执法检查等多种形式联系人民群众，反映他们的意见和要求，推动本级人民政府改进工作"⟩
theorem rule_934efe060df5_25 (e : Evidence) (i : Position) :
    review check_934efe060df5_25 e i = .listed ↔
    e.applies check_934efe060df5_25 i (words check_934efe060df5_25 i) = .yes ∧
    e.fact check_934efe060df5_25 i (words check_934efe060df5_25 i) = .yes :=
  positive_iff check_934efe060df5_25 e i
example : tests check_934efe060df5_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文节选
第三十一条（节选）　规划条件应当依据控制性详细规划确定，规划条件包括：（一）出让地块的位置、范围、使用性质；（二）土地的开发强度，主要包括容积率、绿地率、建筑密度和建筑高度；
列举前两项归类核对
-/
def check_06da40a84176_31 : Rule :=
  ⟨"规划条件应当依据控制性详细规划确定，规划条件包括", .member, "出让地块的位置、范围、使用性质", "土地的开发强度，主要包括容积率、绿地率、建筑密度和建筑高度"⟩
theorem rule_06da40a84176_31 (e : Evidence) (i : Position) :
    review check_06da40a84176_31 e i = .listed ↔
    e.applies check_06da40a84176_31 i (words check_06da40a84176_31 i) = .yes ∧
    e.fact check_06da40a84176_31 i (words check_06da40a84176_31 i) = .yes :=
  positive_iff check_06da40a84176_31 e i
example : tests check_06da40a84176_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741072d78a5d73
原文节选
第四十九条（节选）　城乡规划的评估主要包括以下内容：（一）城市、镇发展方向和空间布局是否与规划一致；（二）规划阶段性目标的落实情况；
列举前两项归类核对
-/
def check_06da40a84176_49 : Rule :=
  ⟨"城乡规划的评估主要包括以下内容", .member, "城市、镇发展方向和空间布局是否与规划一致", "规划阶段性目标的落实情况"⟩
theorem rule_06da40a84176_49 (e : Evidence) (i : Position) :
    review check_06da40a84176_49 e i = .listed ↔
    e.applies check_06da40a84176_49 i (words check_06da40a84176_49 i) = .yes ∧
    e.fact check_06da40a84176_49 i (words check_06da40a84176_49 i) = .yes :=
  positive_iff check_06da40a84176_49 e i
example : tests check_06da40a84176_49 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d87cfbd0273b1
原文节选
第十三条（节选）　在自然发火严重的矿井开采，应当采取以下措施：（一）主要运输巷道和总回风道布置在岩层内或者不易自然发火的矿层内；（二）及时清除采场浮矿和其他可燃物质，回采结束后及时封闭采空区；
列举前两项分别核对
-/
def check_92ee84967417_13 : Rule :=
  ⟨"在自然发火严重的矿井开采，应当采取以下措施", .must, "主要运输巷道和总回风道布置在岩层内或者不易自然发火的矿层内", "及时清除采场浮矿和其他可燃物质，回采结束后及时封闭采空区"⟩
theorem rule_92ee84967417_13 (e : Evidence) (i : Position) :
    review check_92ee84967417_13 e i = .fulfilled ↔
    e.applies check_92ee84967417_13 i (words check_92ee84967417_13 i) = .yes ∧
    e.fact check_92ee84967417_13 i (words check_92ee84967417_13 i) = .yes :=
  positive_iff check_92ee84967417_13 e i
example : tests check_92ee84967417_13 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《青海省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1a7e6c700a73
原文节选
第十条（节选）　其职责是：（一）监督同级红十字会理事会、执行委员会依照有关法律法规和章程开展工作情况；（二）监督理事会对会员代表大会决议，执行委员会对理事会决议的执行情况；
列举前两项归类核对
-/
def check_47495c5b81e5_10 : Rule :=
  ⟨"其职责是", .member, "监督同级红十字会理事会、执行委员会依照有关法律法规和章程开展工作情况", "监督理事会对会员代表大会决议，执行委员会对理事会决议的执行情况"⟩
theorem rule_47495c5b81e5_10 (e : Evidence) (i : Position) :
    review check_47495c5b81e5_10 e i = .listed ↔
    e.applies check_47495c5b81e5_10 i (words check_47495c5b81e5_10 i) = .yes ∧
    e.fact check_47495c5b81e5_10 i (words check_47495c5b81e5_10 i) = .yes :=
  positive_iff check_47495c5b81e5_10 e i
example : tests check_47495c5b81e5_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285edfe21e12
原文节选
第二条（节选）　本条例所称户外广告包括：（一）利用公共或自有场地的建筑物、构筑物、空间设置的路牌、霓虹灯、电子显示屏、灯箱、实物模型、橱窗、横幅、招牌等广告；（二）利用交通工具（包括各种水上漂浮物和空中飞行物）设置、绘制、张贴的广告；
列举前两项归类核对
-/
def check_0466b24a3275_2 : Rule :=
  ⟨"本条例所称户外广告包括", .member, "利用公共或自有场地的建筑物、构筑物、空间设置的路牌、霓虹灯、电子显示屏、灯箱、实物模型、橱窗、横幅、招牌等广告", "利用交通工具（包括各种水上漂浮物和空中飞行物）设置、绘制、张贴的广告"⟩
theorem rule_0466b24a3275_2 (e : Evidence) (i : Position) :
    review check_0466b24a3275_2 e i = .listed ↔
    e.applies check_0466b24a3275_2 i (words check_0466b24a3275_2 i) = .yes ∧
    e.fact check_0466b24a3275_2 i (words check_0466b24a3275_2 i) = .yes :=
  positive_iff check_0466b24a3275_2 e i
example : tests check_0466b24a3275_2 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802e2e84483
原文节选
第七条（节选）　社会科学普及的基本内容包括：（一）马克思列宁主义、毛泽东思想，中国特色社会主义理论体系；（二）宪法和法律、法规常识；
列举前两项归类核对
-/
def check_5d4de8d3b67a_7 : Rule :=
  ⟨"社会科学普及的基本内容包括", .member, "马克思列宁主义、毛泽东思想，中国特色社会主义理论体系", "宪法和法律、法规常识"⟩
theorem rule_5d4de8d3b67a_7 (e : Evidence) (i : Position) :
    review check_5d4de8d3b67a_7 e i = .listed ↔
    e.applies check_5d4de8d3b67a_7 i (words check_5d4de8d3b67a_7 i) = .yes ∧
    e.fact check_5d4de8d3b67a_7 i (words check_5d4de8d3b67a_7 i) = .yes :=
  positive_iff check_5d4de8d3b67a_7 e i
example : tests check_5d4de8d3b67a_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《青海省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe37ad830f0a
原文节选
第十二条（节选）　行政执法监督主要包括下列内容：（一）行政执法主体、人员、权限、程序的合法性；（二）行政许可、行政处罚、行政强制、行政征收征用、行政给付、行政检查等行政执法决定的合法性、适当性；
列举前两项归类核对
-/
def check_5b672b06cc6b_12 : Rule :=
  ⟨"行政执法监督主要包括下列内容", .member, "行政执法主体、人员、权限、程序的合法性", "行政许可、行政处罚、行政强制、行政征收征用、行政给付、行政检查等行政执法决定的合法性、适当性"⟩
theorem rule_5b672b06cc6b_12 (e : Evidence) (i : Position) :
    review check_5b672b06cc6b_12 e i = .listed ↔
    e.applies check_5b672b06cc6b_12 i (words check_5b672b06cc6b_12 i) = .yes ∧
    e.fact check_5b672b06cc6b_12 i (words check_5b672b06cc6b_12 i) = .yes :=
  positive_iff check_5b672b06cc6b_12 e i
example : tests check_5b672b06cc6b_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement

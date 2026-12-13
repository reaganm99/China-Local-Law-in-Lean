import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《吉林省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a228017ac6b02d040d91
原文节选
第二十八条（节选）　县级以上农业机械安全监理机构负责本行政区域内下列农业机械安全监督管理工作：（一）拖拉机、联合收割机的登记、核发牌证、安全技术检验；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_5659c0141131_28 : Rule :=
  ⟨"县级以上农业机械安全监理机构负责本行政区域内下列农业机械安全监督管理工作", .includeItem, ["拖拉机、联合收割机的登记、核发牌证、安全技术检验"]⟩
theorem rule_5659c0141131_28 (e : Evidence) :
    review check_5659c0141131_28 1 e = positive check_5659c0141131_28.mode ↔
    e.scope check_5659c0141131_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5659c0141131_28 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_5659c0141131_28 1 e
set_option maxRecDepth 4096 in
example : tests check_5659c0141131_28 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_5659c0141131_28 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《吉林省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f22cfa20a90
原文节选
第二十二条（节选）　供水单位应当建立健全运行管理制度，依法取得取水许可证，并履行下列义务：（一）供水水量、水质符合有关规定，定期检查、维护供水设施，供水设施发生故障时及时组织抢修，保证正常供水；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_14a4fb4679e8_22 : Rule :=
  ⟨"供水单位应当建立健全运行管理制度，依法取得取水许可证，并履行下列义务", .includeItem, ["供水水量、水质符合有关规定，定期检查、维护供水设施，供水设施发生故障时及时组织抢修，保证正常供水"]⟩
theorem rule_14a4fb4679e8_22 (e : Evidence) :
    review check_14a4fb4679e8_22 1 e = positive check_14a4fb4679e8_22.mode ↔
    e.scope check_14a4fb4679e8_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_14a4fb4679e8_22 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_14a4fb4679e8_22 1 e
set_option maxRecDepth 4096 in
example : tests check_14a4fb4679e8_22 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_14a4fb4679e8_22 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《吉林省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f22cfa20a90
原文节选
第四十条（节选）　本条例中下列用语的含义：（一）供水单位，是指负责供水工程日常运行、管理的单位，可以是乡镇人民政府、街道办事处、村民委员会，也可以是企事业单位、集体合作组织、用水户协会或者个人。
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_14a4fb4679e8_40 : Rule :=
  ⟨"本条例中下列用语的含义", .includeItem, ["供水单位，是指负责供水工程日常运行、管理的单位，可以是乡镇人民政府、街道办事处、村民委员会，也可以是企事业单位、集体合作组织、用水户协会或者个人"]⟩
theorem rule_14a4fb4679e8_40 (e : Evidence) :
    review check_14a4fb4679e8_40 1 e = positive check_14a4fb4679e8_40.mode ↔
    e.scope check_14a4fb4679e8_40.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_14a4fb4679e8_40 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_14a4fb4679e8_40 1 e
set_option maxRecDepth 4096 in
example : tests check_14a4fb4679e8_40 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_14a4fb4679e8_40 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《吉林省农村水利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128567cb115d1
原文节选
第三十四条（节选）　未经当地水行政主管部门批准，不得在农村水利工程管理和保护范围内从事下列活动:（一）挖塘、打井、修窑、建房或修建其他工程和建筑物；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0499cfb75e65_34 : Rule :=
  ⟨"未经当地水行政主管部门批准，不得在农村水利工程管理和保护范围内从事下列活动", .includeItem, ["挖塘、打井、修窑、建房或修建其他工程和建筑物"]⟩
theorem rule_0499cfb75e65_34 (e : Evidence) :
    review check_0499cfb75e65_34 1 e = positive check_0499cfb75e65_34.mode ↔
    e.scope check_0499cfb75e65_34.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0499cfb75e65_34 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0499cfb75e65_34 1 e
set_option maxRecDepth 4096 in
example : tests check_0499cfb75e65_34 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0499cfb75e65_34 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《吉林省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6b5023d0b4b
原文节选
第二十四条（节选）　下列人员准予进行选民登记：（一）被判处有期徒刑、拘役、管制而没有附加剥夺政治权利的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b609e7393bec_24 : Rule :=
  ⟨"下列人员准予进行选民登记", .includeItem, ["被判处有期徒刑、拘役、管制而没有附加剥夺政治权利的"]⟩
theorem rule_b609e7393bec_24 (e : Evidence) :
    review check_b609e7393bec_24 1 e = positive check_b609e7393bec_24.mode ↔
    e.scope check_b609e7393bec_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b609e7393bec_24 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b609e7393bec_24 1 e
set_option maxRecDepth 4096 in
example : tests check_b609e7393bec_24 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b609e7393bec_24 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《吉林省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dc7229cb7023c
原文节选
第四十九条（节选）　县级以上人民政府及其有关部门和工作人员违反本条例规定，有下列行为之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分；涉嫌犯罪的，依法移送有关机关处理：（一）未依法履行地方金融监督管理职责的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_3654ed5b08b4_49 : Rule :=
  ⟨"县级以上人民政府及其有关部门和工作人员违反本条例规定，有下列行为之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分；涉嫌犯罪的，依法移送有关机关处理", .includeItem, ["未依法履行地方金融监督管理职责的"]⟩
theorem rule_3654ed5b08b4_49 (e : Evidence) :
    review check_3654ed5b08b4_49 1 e = positive check_3654ed5b08b4_49.mode ↔
    e.scope check_3654ed5b08b4_49.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3654ed5b08b4_49 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_3654ed5b08b4_49 1 e
set_option maxRecDepth 4096 in
example : tests check_3654ed5b08b4_49 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_3654ed5b08b4_49 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《吉林省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f27d903254
原文节选
第四十四条（节选）　学前教育机构及其从业人员不得实施下列行为:（一）未经监护人委托为儿童服用药品以及保健品；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_fa9cb7ce2361_44 : Rule :=
  ⟨"学前教育机构及其从业人员不得实施下列行为", .ban, ["未经监护人委托为儿童服用药品以及保健品"]⟩
theorem rule_fa9cb7ce2361_44 (e : Evidence) :
    review check_fa9cb7ce2361_44 1 e = positive check_fa9cb7ce2361_44.mode ↔
    e.scope check_fa9cb7ce2361_44.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fa9cb7ce2361_44 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_fa9cb7ce2361_44 1 e
set_option maxRecDepth 4096 in
example : tests check_fa9cb7ce2361_44 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_fa9cb7ce2361_44 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《吉林省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e23c4c212c
原文节选
第十五条（节选）　矿山企业和个体采矿者在矿山安全方面的主要职责是：（一）执行有关矿山安全法律、法规、规程和规范；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6661b50fcd3a_15 : Rule :=
  ⟨"矿山企业和个体采矿者在矿山安全方面的主要职责是", .includeItem, ["执行有关矿山安全法律、法规、规程和规范"]⟩
theorem rule_6661b50fcd3a_15 (e : Evidence) :
    review check_6661b50fcd3a_15 1 e = positive check_6661b50fcd3a_15.mode ↔
    e.scope check_6661b50fcd3a_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6661b50fcd3a_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6661b50fcd3a_15 1 e
set_option maxRecDepth 4096 in
example : tests check_6661b50fcd3a_15 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6661b50fcd3a_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《吉林省广播电视设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174526a0485103e
原文节选
第十六条（节选）　禁止任何单位和个人从事下列危及广播电视设施安全和影响广播电视设施使用效能的活动：（一）非法移动、损坏广播电视设施、标志物；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_68763c07e918_16 : Rule :=
  ⟨"禁止任何单位和个人从事下列危及广播电视设施安全和影响广播电视设施使用效能的活动", .ban, ["非法移动、损坏广播电视设施、标志物"]⟩
theorem rule_68763c07e918_16 (e : Evidence) :
    review check_68763c07e918_16 1 e = positive check_68763c07e918_16.mode ↔
    e.scope check_68763c07e918_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_68763c07e918_16 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_68763c07e918_16 1 e
set_option maxRecDepth 4096 in
example : tests check_68763c07e918_16 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_68763c07e918_16 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《吉林省森林管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c69eb85c20453
原文节选
第八条（节选）　省内的森林、林木，按照下列规定确定权属：（一）在全民所有的土地上，自然生长的和林业经营单位的林木，以及其他按照政府有关规定和依照法律由合同约定属于全民所有的林木，所有权属于国家。
首项核对办理规定
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_686679d1da66_8 : Rule :=
  ⟨"省内的森林、林木，按照下列规定确定权属", .standard, ["在全民所有的土地上，自然生长的和林业经营单位的林木，以及其他按照政府有关规定和依照法律由合同约定属于全民所有的林木，所有权属于国家"]⟩
theorem rule_686679d1da66_8 (e : Evidence) :
    review check_686679d1da66_8 1 e = positive check_686679d1da66_8.mode ↔
    e.scope check_686679d1da66_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_686679d1da66_8 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_686679d1da66_8 1 e
set_option maxRecDepth 4096 in
example : tests check_686679d1da66_8 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_686679d1da66_8 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《吉林省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f284da325d
原文节选
第二十三条（节选）　在机场净空保护区域内，禁止从事下列活动:（一）排放大量烟雾、粉尘、火焰、废气等影响航空器飞行安全的物质；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_91b31d7a41ce_23 : Rule :=
  ⟨"在机场净空保护区域内，禁止从事下列活动", .ban, ["排放大量烟雾、粉尘、火焰、废气等影响航空器飞行安全的物质"]⟩
theorem rule_91b31d7a41ce_23 (e : Evidence) :
    review check_91b31d7a41ce_23 1 e = positive check_91b31d7a41ce_23.mode ↔
    e.scope check_91b31d7a41ce_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_91b31d7a41ce_23 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_91b31d7a41ce_23 1 e
set_option maxRecDepth 4096 in
example : tests check_91b31d7a41ce_23 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_91b31d7a41ce_23 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《吉林省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ade05f9e0708
原文节选
第二十三条（节选）　县级以上气象主管机构应当加强对雷电防御工作的组织管理：（一）会同有关部门指导对可能遭受雷击的建筑物、构筑物和其他设施的防雷装置的检测工作；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_9f629c603d43_23 : Rule :=
  ⟨"县级以上气象主管机构应当加强对雷电防御工作的组织管理", .includeItem, ["会同有关部门指导对可能遭受雷击的建筑物、构筑物和其他设施的防雷装置的检测工作"]⟩
theorem rule_9f629c603d43_23 (e : Evidence) :
    review check_9f629c603d43_23 1 e = positive check_9f629c603d43_23.mode ↔
    e.scope check_9f629c603d43_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9f629c603d43_23 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_9f629c603d43_23 1 e
set_option maxRecDepth 4096 in
example : tests check_9f629c603d43_23 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_9f629c603d43_23 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《吉林省气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892bef4495c
原文节选
第十四条（节选）　禁止实施下列危害气象设施的行为:（一）侵占、损毁或者擅自移动气象设施；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0821c50c221d_14 : Rule :=
  ⟨"禁止实施下列危害气象设施的行为", .ban, ["侵占、损毁或者擅自移动气象设施"]⟩
theorem rule_0821c50c221d_14 (e : Evidence) :
    review check_0821c50c221d_14 1 e = positive check_0821c50c221d_14.mode ↔
    e.scope check_0821c50c221d_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0821c50c221d_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0821c50c221d_14 1 e
set_option maxRecDepth 4096 in
example : tests check_0821c50c221d_14 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0821c50c221d_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《吉林省水网建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c89489300e08
原文节选
第十七条（节选）　水网工程管理单位应当按照法律法规和国家、省有关规定，结合工程实际履行下列责任：（一）宣传、贯彻有关法律法规；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c24229e3dc52_17 : Rule :=
  ⟨"水网工程管理单位应当按照法律法规和国家、省有关规定，结合工程实际履行下列责任", .duty, ["宣传、贯彻有关法律法规"]⟩
theorem rule_c24229e3dc52_17 (e : Evidence) :
    review check_c24229e3dc52_17 1 e = positive check_c24229e3dc52_17.mode ↔
    e.scope check_c24229e3dc52_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c24229e3dc52_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c24229e3dc52_17 1 e
set_option maxRecDepth 4096 in
example : tests check_c24229e3dc52_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c24229e3dc52_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《吉林省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6a163930a5b
原文节选
第十六条（节选）　在河道管理范围内（不包括堤防和护堤地）进行下列活动，应当报经县级以上人民政府水行政主管部门批准；涉及其他部门的，由县级以上人民政府水行政主管部门会同有关部门批准：（一）采砂、取土、淘金、弃置砂石或者淤泥；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_01dab53e3469_16 : Rule :=
  ⟨"在河道管理范围内（不包括堤防和护堤地）进行下列活动，应当报经县级以上人民政府水行政主管部门批准；涉及其他部门的，由县级以上人民政府水行政主管部门会同有关部门批准", .includeItem, ["采砂、取土、淘金、弃置砂石或者淤泥"]⟩
theorem rule_01dab53e3469_16 (e : Evidence) :
    review check_01dab53e3469_16 1 e = positive check_01dab53e3469_16.mode ↔
    e.scope check_01dab53e3469_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_01dab53e3469_16 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_01dab53e3469_16 1 e
set_option maxRecDepth 4096 in
example : tests check_01dab53e3469_16 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_01dab53e3469_16 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文节选
第十六条（节选）　建设工程施工单位应当保证施工工地的消防安全，履行下列消防安全责任：（一）制定施工现场消防安全管理制度、确定施工现场的消防安全负责人，设置防火警示标志，实行严格管理；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_25a3e998ed82_16 : Rule :=
  ⟨"建设工程施工单位应当保证施工工地的消防安全，履行下列消防安全责任", .duty, ["制定施工现场消防安全管理制度、确定施工现场的消防安全负责人，设置防火警示标志，实行严格管理"]⟩
theorem rule_25a3e998ed82_16 (e : Evidence) :
    review check_25a3e998ed82_16 1 e = positive check_25a3e998ed82_16.mode ↔
    e.scope check_25a3e998ed82_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_25a3e998ed82_16 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_25a3e998ed82_16 1 e
set_option maxRecDepth 4096 in
example : tests check_25a3e998ed82_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_25a3e998ed82_16 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《吉林省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabe1ed2412c
原文节选
第二十八条（节选）　下列人员应当接受消防安全专业培训：（一）单位消防安全责任人、消防安全管理人、专兼职消防管理人员；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_25a3e998ed82_28 : Rule :=
  ⟨"下列人员应当接受消防安全专业培训", .includeItem, ["单位消防安全责任人、消防安全管理人、专兼职消防管理人员"]⟩
theorem rule_25a3e998ed82_28 (e : Evidence) :
    review check_25a3e998ed82_28 1 e = positive check_25a3e998ed82_28.mode ↔
    e.scope check_25a3e998ed82_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_25a3e998ed82_28 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_25a3e998ed82_28 1 e
set_option maxRecDepth 4096 in
example : tests check_25a3e998ed82_28 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_25a3e998ed82_28 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《吉林省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009f5ae94dd5
原文节选
第十条（节选）　发电、变电设施的保护范围：（一）发电厂、变电站、换流站（接地极址）、开关站、储能电站等厂、站及厂、站内的设施；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d70b7ebaa6e2_10 : Rule :=
  ⟨"发电、变电设施的保护范围", .includeItem, ["发电厂、变电站、换流站（接地极址）、开关站、储能电站等厂、站及厂、站内的设施"]⟩
theorem rule_d70b7ebaa6e2_10 (e : Evidence) :
    review check_d70b7ebaa6e2_10 1 e = positive check_d70b7ebaa6e2_10.mode ↔
    e.scope check_d70b7ebaa6e2_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d70b7ebaa6e2_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d70b7ebaa6e2_10 1 e
set_option maxRecDepth 4096 in
example : tests check_d70b7ebaa6e2_10 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d70b7ebaa6e2_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《吉林省见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f02130b5
原文节选
第十五条（节选）　见义勇为负伤人员在救治期间的医疗、交通、食宿、护理等费用，应当分别不同情况，依据有关法律、法规，由以下各方承担：（一）由加害人依法承担；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_3fee857051a3_15 : Rule :=
  ⟨"见义勇为负伤人员在救治期间的医疗、交通、食宿、护理等费用，应当分别不同情况，依据有关法律、法规，由以下各方承担", .duty, ["由加害人依法承担"]⟩
theorem rule_3fee857051a3_15 (e : Evidence) :
    review check_3fee857051a3_15 1 e = positive check_3fee857051a3_15.mode ↔
    e.scope check_3fee857051a3_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3fee857051a3_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_3fee857051a3_15 1 e
set_option maxRecDepth 4096 in
example : tests check_3fee857051a3_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_3fee857051a3_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《吉林省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd593934813ab
原文节选
第二十九条（节选）　已经建成的下列建设工程，未采取抗震设防措施或者抗震设防措施未达到抗震设防要求的，应当按照国家有关规定进行抗震性能鉴定，并采取必要的抗震加固措施:（一）对社会有重大价值或者有重大影响的建设工程；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_2d817a16367d_29 : Rule :=
  ⟨"已经建成的下列建设工程，未采取抗震设防措施或者抗震设防措施未达到抗震设防要求的，应当按照国家有关规定进行抗震性能鉴定，并采取必要的抗震加固措施", .duty, ["对社会有重大价值或者有重大影响的建设工程"]⟩
theorem rule_2d817a16367d_29 (e : Evidence) :
    review check_2d817a16367d_29 1 e = positive check_2d817a16367d_29.mode ↔
    e.scope check_2d817a16367d_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2d817a16367d_29 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_2d817a16367d_29 1 e
set_option maxRecDepth 4096 in
example : tests check_2d817a16367d_29 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_2d817a16367d_29 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《吉林省食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e753a1bce2354
原文节选
第十九条（节选）　食品小作坊、小餐饮店、小食杂店和食品摊贩从事食品生产经营，应当遵守下列规定：（一）不得经营超过保质期或者有效期的食品；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_3ca79ad0afe8_19 : Rule :=
  ⟨"食品小作坊、小餐饮店、小食杂店和食品摊贩从事食品生产经营，应当遵守下列规定", .includeItem, ["不得经营超过保质期或者有效期的食品"]⟩
theorem rule_3ca79ad0afe8_19 (e : Evidence) :
    review check_3ca79ad0afe8_19 1 e = positive check_3ca79ad0afe8_19.mode ↔
    e.scope check_3ca79ad0afe8_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3ca79ad0afe8_19 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_3ca79ad0afe8_19 1 e
set_option maxRecDepth 4096 in
example : tests check_3ca79ad0afe8_19 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_3ca79ad0afe8_19 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement

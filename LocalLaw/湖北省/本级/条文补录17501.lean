import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《湖北省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816128d4630387
原文节选
第五十一条（节选）　下列与中医药有关的评审、评选、鉴定活动，应当以中医药专家为主组织开展：（一）纳入基本医疗保险药品和诊疗项目目录的中药药品、中医诊疗技术评选；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b4d0975baf0a_51 : Rule :=
  ⟨"下列与中医药有关的评审、评选、鉴定活动，应当以中医药专家为主组织开展", .duty, ["纳入基本医疗保险药品和诊疗项目目录的中药药品、中医诊疗技术评选"]⟩
theorem rule_b4d0975baf0a_51 (e : Evidence) :
    review check_b4d0975baf0a_51 1 e = positive check_b4d0975baf0a_51.mode ↔
    e.scope check_b4d0975baf0a_51.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b4d0975baf0a_51 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b4d0975baf0a_51 1 e
set_option maxRecDepth 4096 in
example : tests check_b4d0975baf0a_51 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b4d0975baf0a_51 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖北省土地管理实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857485c1698
原文节选
第三十一条（节选）　乡（镇）、村兴建公共设施和公益事业使用农民集体所有的土地，乡（镇）、村兴办企业使用本集体经济组织农民集体所有的土地的审批权按以下规定执行（其中，涉及占用农用地的，应当依照本实施办法第二十四条的规定先行办理农用地转用审批手续）：（一）0.5公顷以下，由县人民政府批准；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_4631bcea6ac5_31 : Rule :=
  ⟨"乡（镇）、村兴建公共设施和公益事业使用农民集体所有的土地，乡（镇）、村兴办企业使用本集体经济组织农民集体所有的土地的审批权按以下规定执行（其中，涉及占用农用地的，应当依照本实施办法第二十四条的规定先行办理农用地转用审批手续）", .duty, ["0.5公顷以下，由县人民政府批准"]⟩
theorem rule_4631bcea6ac5_31 (e : Evidence) :
    review check_4631bcea6ac5_31 1 e = positive check_4631bcea6ac5_31.mode ↔
    e.scope check_4631bcea6ac5_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4631bcea6ac5_31 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_4631bcea6ac5_31 1 e
set_option maxRecDepth 4096 in
example : tests check_4631bcea6ac5_31 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_4631bcea6ac5_31 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb295a9350cc4
原文节选
第二十三条（节选）　从事工业生产活动的单位和个人应当采取下列措施，防止土壤污染：（一）优先选择无毒无害的原材料，采用消耗低、排放少的先进技术、工艺和设备，生产易回收、易拆解、易降解和低残留或者无残留的工业产品；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b306c911ce54_23 : Rule :=
  ⟨"从事工业生产活动的单位和个人应当采取下列措施，防止土壤污染", .duty, ["优先选择无毒无害的原材料，采用消耗低、排放少的先进技术、工艺和设备，生产易回收、易拆解、易降解和低残留或者无残留的工业产品"]⟩
theorem rule_b306c911ce54_23 (e : Evidence) :
    review check_b306c911ce54_23 1 e = positive check_b306c911ce54_23.mode ↔
    e.scope check_b306c911ce54_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b306c911ce54_23 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b306c911ce54_23 1 e
set_option maxRecDepth 4096 in
example : tests check_b306c911ce54_23 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b306c911ce54_23 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖北省城镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cf87607d84
原文节选
第十七条（节选）　在安全保护区内，禁止从事下列活动：（一）建造建筑物、构筑物；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_8d89cff50cae_17 : Rule :=
  ⟨"在安全保护区内，禁止从事下列活动", .ban, ["建造建筑物、构筑物"]⟩
theorem rule_8d89cff50cae_17 (e : Evidence) :
    review check_8d89cff50cae_17 1 e = positive check_8d89cff50cae_17.mode ↔
    e.scope check_8d89cff50cae_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8d89cff50cae_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_8d89cff50cae_17 1 e
set_option maxRecDepth 4096 in
example : tests check_8d89cff50cae_17 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_8d89cff50cae_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730efbbc0629f6
原文节选
第二十一条（节选）　学校应当依法履行下列职责：（一）建立健全、落实安全管理制度和工作责任制；
首项核对明列职责
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_baff3bd55a11_21 : Rule :=
  ⟨"学校应当依法履行下列职责", .role, ["建立健全、落实安全管理制度和工作责任制"]⟩
theorem rule_baff3bd55a11_21 (e : Evidence) :
    review check_baff3bd55a11_21 1 e = positive check_baff3bd55a11_21.mode ↔
    e.scope check_baff3bd55a11_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_baff3bd55a11_21 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_baff3bd55a11_21 1 e
set_option maxRecDepth 4096 in
example : tests check_baff3bd55a11_21 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_baff3bd55a11_21 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖北省民用机场净空安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810f80a5161
原文节选
第十一条（节选）　在民用机场净空保护区域内，禁止下列行为：（一）修建超过民用机场净空障碍物限制高度的建筑物或者设施；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d4fdb04e05a8_11 : Rule :=
  ⟨"在民用机场净空保护区域内，禁止下列行为", .ban, ["修建超过民用机场净空障碍物限制高度的建筑物或者设施"]⟩
theorem rule_d4fdb04e05a8_11 (e : Evidence) :
    review check_d4fdb04e05a8_11 1 e = positive check_d4fdb04e05a8_11.mode ↔
    e.scope check_d4fdb04e05a8_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d4fdb04e05a8_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d4fdb04e05a8_11 1 e
set_option maxRecDepth 4096 in
example : tests check_d4fdb04e05a8_11 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d4fdb04e05a8_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖北省民用机场净空安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810f80a5161
原文节选
第十四条（节选）　在民用机场净空保护区边界接壤的区域升放的无人驾驶自由气球、系留气球发生下列异常情形之一的，升放单位或者个人应当立即向空中交通管理部门和气象主管机构报告：（一）无人驾驶自由气球非正常运行的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d4fdb04e05a8_14 : Rule :=
  ⟨"在民用机场净空保护区边界接壤的区域升放的无人驾驶自由气球、系留气球发生下列异常情形之一的，升放单位或者个人应当立即向空中交通管理部门和气象主管机构报告", .includeItem, ["无人驾驶自由气球非正常运行的"]⟩
theorem rule_d4fdb04e05a8_14 (e : Evidence) :
    review check_d4fdb04e05a8_14 1 e = positive check_d4fdb04e05a8_14.mode ↔
    e.scope check_d4fdb04e05a8_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d4fdb04e05a8_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d4fdb04e05a8_14 1 e
set_option maxRecDepth 4096 in
example : tests check_d4fdb04e05a8_14 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d4fdb04e05a8_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖北省民用机场净空安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810f80a5161
原文节选
第二十三条（节选）　禁止在民用航空无线电台（站）电磁环境保护区域内，从事下列影响民用机场电磁环境的活动：（一）修建高压输电线、架空金属线、电气化铁路、公路、无线电发射设备试验发射场所等；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d4fdb04e05a8_23 : Rule :=
  ⟨"禁止在民用航空无线电台（站）电磁环境保护区域内，从事下列影响民用机场电磁环境的活动", .includeItem, ["修建高压输电线、架空金属线、电气化铁路、公路、无线电发射设备试验发射场所等"]⟩
theorem rule_d4fdb04e05a8_23 (e : Evidence) :
    review check_d4fdb04e05a8_23 1 e = positive check_d4fdb04e05a8_23.mode ↔
    e.scope check_d4fdb04e05a8_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d4fdb04e05a8_23 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d4fdb04e05a8_23 1 e
set_option maxRecDepth 4096 in
example : tests check_d4fdb04e05a8_23 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d4fdb04e05a8_23 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖北省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d1d91651bc
原文节选
第十一条（节选）　下列时段为禁采期：（一）主汛期；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_4eae8bf072a2_11 : Rule :=
  ⟨"下列时段为禁采期", .includeItem, ["主汛期"]⟩
theorem rule_4eae8bf072a2_11 (e : Evidence) :
    review check_4eae8bf072a2_11 1 e = positive check_4eae8bf072a2_11.mode ↔
    e.scope check_4eae8bf072a2_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4eae8bf072a2_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_4eae8bf072a2_11 1 e
set_option maxRecDepth 4096 in
example : tests check_4eae8bf072a2_11 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_4eae8bf072a2_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖北省流动人口服务和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e1b584475
原文节选
第十七条（节选）　居住证持有人在居住地享受下列便利：（一）按照国家有关规定办理出入境证件；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_176346ce7c47_17 : Rule :=
  ⟨"居住证持有人在居住地享受下列便利", .includeItem, ["按照国家有关规定办理出入境证件"]⟩
theorem rule_176346ce7c47_17 (e : Evidence) :
    review check_176346ce7c47_17 1 e = positive check_176346ce7c47_17.mode ↔
    e.scope check_176346ce7c47_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_176346ce7c47_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_176346ce7c47_17 1 e
set_option maxRecDepth 4096 in
example : tests check_176346ce7c47_17 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_176346ce7c47_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖北省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019614a170082641
原文节选
第十二条（节选）　集体协商双方可以就下列事项进行平等协商，签订劳动安全卫生专项集体合同：（一）劳动安全卫生责任制；
首项核对可选方式
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a22c73038ed0_12 : Rule :=
  ⟨"集体协商双方可以就下列事项进行平等协商，签订劳动安全卫生专项集体合同", .option, ["劳动安全卫生责任制"]⟩
theorem rule_a22c73038ed0_12 (e : Evidence) :
    review check_a22c73038ed0_12 1 e = positive check_a22c73038ed0_12.mode ↔
    e.scope check_a22c73038ed0_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a22c73038ed0_12 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a22c73038ed0_12 1 e
set_option maxRecDepth 4096 in
example : tests check_a22c73038ed0_12 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .optionMatch, .optionMatch, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a22c73038ed0_12 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc586a272fba
原文节选
第三十三条（节选）　未成年人不良行为，是指未成年人实施的不利于其健康成长的下列行为：（一）吸烟（含电子烟）、饮酒、文身；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_cfc90dae5a2f_33 : Rule :=
  ⟨"未成年人不良行为，是指未成年人实施的不利于其健康成长的下列行为", .includeItem, ["吸烟（含电子烟）、饮酒、文身"]⟩
theorem rule_cfc90dae5a2f_33 (e : Evidence) :
    review check_cfc90dae5a2f_33 1 e = positive check_cfc90dae5a2f_33.mode ↔
    e.scope check_cfc90dae5a2f_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cfc90dae5a2f_33 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_cfc90dae5a2f_33 1 e
set_option maxRecDepth 4096 in
example : tests check_cfc90dae5a2f_33 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_cfc90dae5a2f_33 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc586a272fba
原文节选
第三十九条（节选）　未成年人严重不良行为，是指未成年人实施的有刑法规定、因不满法定刑事责任年龄不予刑事处罚的行为，以及严重危害社会的下列行为：（一）结伙斗殴，追逐、拦截他人，强拿硬要或者任意损毁、占用公私财物等寻衅滋事行为；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_cfc90dae5a2f_39 : Rule :=
  ⟨"未成年人严重不良行为，是指未成年人实施的有刑法规定、因不满法定刑事责任年龄不予刑事处罚的行为，以及严重危害社会的下列行为", .includeItem, ["结伙斗殴，追逐、拦截他人，强拿硬要或者任意损毁、占用公私财物等寻衅滋事行为"]⟩
theorem rule_cfc90dae5a2f_39 (e : Evidence) :
    review check_cfc90dae5a2f_39 1 e = positive check_cfc90dae5a2f_39.mode ↔
    e.scope check_cfc90dae5a2f_39.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cfc90dae5a2f_39 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_cfc90dae5a2f_39 1 e
set_option maxRecDepth 4096 in
example : tests check_cfc90dae5a2f_39 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_cfc90dae5a2f_39 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第三十三条（节选）　从事食品生产加工的小作坊，应当符合下列条件，取得食品生产加工小作坊生产许可证：（一）具有与生产加工的食品品种、数量相适应的食品原料处理和食品加工、包装、贮存、经营等场所，生产经营区和生活区有效分隔，保持生产经营场所环境整洁，并与有毒、有害场所以及其他污染源保持规定的距离；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_73230c315ebb_33 : Rule :=
  ⟨"从事食品生产加工的小作坊，应当符合下列条件，取得食品生产加工小作坊生产许可证", .duty, ["具有与生产加工的食品品种、数量相适应的食品原料处理和食品加工、包装、贮存、经营等场所，生产经营区和生活区有效分隔，保持生产经营场所环境整洁，并与有毒、有害场所以及其他污染源保持规定的距离"]⟩
theorem rule_73230c315ebb_33 (e : Evidence) :
    review check_73230c315ebb_33 1 e = positive check_73230c315ebb_33.mode ↔
    e.scope check_73230c315ebb_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_73230c315ebb_33 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_73230c315ebb_33 1 e
set_option maxRecDepth 4096 in
example : tests check_73230c315ebb_33 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_73230c315ebb_33 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第三十六条（节选）　禁止食品生产加工小作坊生产加工食品添加剂和下列食品：（一）保健食品、特殊医学用途配方食品和婴幼儿配方食品等特殊食品；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_73230c315ebb_36 : Rule :=
  ⟨"禁止食品生产加工小作坊生产加工食品添加剂和下列食品", .includeItem, ["保健食品、特殊医学用途配方食品和婴幼儿配方食品等特殊食品"]⟩
theorem rule_73230c315ebb_36 (e : Evidence) :
    review check_73230c315ebb_36 1 e = positive check_73230c315ebb_36.mode ↔
    e.scope check_73230c315ebb_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_73230c315ebb_36 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_73230c315ebb_36 1 e
set_option maxRecDepth 4096 in
example : tests check_73230c315ebb_36 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_73230c315ebb_36 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《湖北省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855288326e261f
原文节选
第五十一条（节选）　本条例有关用语含义如下：（一）“高速公路”是指按照国家公路工程技术标准建设的专供汽车分向、分车道行驶并应全部控制出入的多车道公路（含桥梁和隧道）。
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b3ba3e7c2f82_51 : Rule :=
  ⟨"本条例有关用语含义如下", .includeItem, ["“高速公路”是指按照国家公路工程技术标准建设的专供汽车分向、分车道行驶并应全部控制出入的多车道公路（含桥梁和隧道）"]⟩
theorem rule_b3ba3e7c2f82_51 (e : Evidence) :
    review check_b3ba3e7c2f82_51 1 e = positive check_b3ba3e7c2f82_51.mode ↔
    e.scope check_b3ba3e7c2f82_51.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b3ba3e7c2f82_51 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b3ba3e7c2f82_51 1 e
set_option maxRecDepth 4096 in
example : tests check_b3ba3e7c2f82_51 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b3ba3e7c2f82_51 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《神农架国家公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dc70db52a1
原文节选
第三十三条（节选）　在神农架国家公园内从事下列活动，应当经国家公园管理机构同意：（一）在严格保护区内建设防火、科研、监测等保护设施或者因科学研究确需进入严格保护区的；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c51764d30e3d_33 : Rule :=
  ⟨"在神农架国家公园内从事下列活动，应当经国家公园管理机构同意", .duty, ["在严格保护区内建设防火、科研、监测等保护设施或者因科学研究确需进入严格保护区的"]⟩
theorem rule_c51764d30e3d_33 (e : Evidence) :
    review check_c51764d30e3d_33 1 e = positive check_c51764d30e3d_33.mode ↔
    e.scope check_c51764d30e3d_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c51764d30e3d_33 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c51764d30e3d_33 1 e
set_option maxRecDepth 4096 in
example : tests check_c51764d30e3d_33 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c51764d30e3d_33 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement

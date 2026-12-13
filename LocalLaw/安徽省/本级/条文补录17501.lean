import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《安徽省人民代表大会常务委员会听取和审议专项工作报告及满意度测评办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df26841dfe
原文节选
第六条（节选）　听取和审议专项工作报告议题，可以由专门委员会或者工作机构根据下列途径反映的问题提出：（一）常委会在执法检查中发现的突出问题；
首项核对可选方式
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_00c214b84e8b_6 : Rule :=
  ⟨"听取和审议专项工作报告议题，可以由专门委员会或者工作机构根据下列途径反映的问题提出", .option, ["常委会在执法检查中发现的突出问题"]⟩
theorem rule_00c214b84e8b_6 (e : Evidence) :
    review check_00c214b84e8b_6 1 e = positive check_00c214b84e8b_6.mode ↔
    e.scope check_00c214b84e8b_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_00c214b84e8b_6 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_00c214b84e8b_6 1 e
set_option maxRecDepth 4096 in
example : tests check_00c214b84e8b_6 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .optionMatch, .optionMatch, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_00c214b84e8b_6 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《安徽省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d750afe5d91
原文节选
第十条（节选）　勤务辅警在人民警察的带领下依法协助开展下列工作：（一）租赁住房治安管理、特种行业、禁毒、移民、边防检查、出境入境等相关管理服务活动；
首项核对列明工作
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_ef64308d471f_10 : Rule :=
  ⟨"勤务辅警在人民警察的带领下依法协助开展下列工作", .task, ["租赁住房治安管理、特种行业、禁毒、移民、边防检查、出境入境等相关管理服务活动"]⟩
theorem rule_ef64308d471f_10 (e : Evidence) :
    review check_ef64308d471f_10 1 e = positive check_ef64308d471f_10.mode ↔
    e.scope check_ef64308d471f_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ef64308d471f_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_ef64308d471f_10 1 e
set_option maxRecDepth 4096 in
example : tests check_ef64308d471f_10 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .taskMatch, .taskMatch, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_ef64308d471f_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《安徽省劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d6d9c7ce9
原文节选
第二十条（节选）　劳动作业场所应符合下列要求：（一）国家规定的各类物理的、化学的和生物的职业危害因素的浓度、强度，并定期进行检测；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_4c8391f57392_20 : Rule :=
  ⟨"劳动作业场所应符合下列要求", .duty, ["国家规定的各类物理的、化学的和生物的职业危害因素的浓度、强度，并定期进行检测"]⟩
theorem rule_4c8391f57392_20 (e : Evidence) :
    review check_4c8391f57392_20 1 e = positive check_4c8391f57392_20.mode ↔
    e.scope check_4c8391f57392_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4c8391f57392_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_4c8391f57392_20 1 e
set_option maxRecDepth 4096 in
example : tests check_4c8391f57392_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_4c8391f57392_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《安徽省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221ae363fa
原文节选
第二十二条（节选）　司法鉴定人享有下列权利：（一）了解、查阅与鉴定事项有关的情况和资料，询问与鉴定事项有关的当事人、证人等；
首项核对权利行使
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f750bbe7913a_22 : Rule :=
  ⟨"司法鉴定人享有下列权利", .right, ["了解、查阅与鉴定事项有关的情况和资料，询问与鉴定事项有关的当事人、证人等"]⟩
theorem rule_f750bbe7913a_22 (e : Evidence) :
    review check_f750bbe7913a_22 1 e = positive check_f750bbe7913a_22.mode ↔
    e.scope check_f750bbe7913a_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f750bbe7913a_22 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f750bbe7913a_22 1 e
set_option maxRecDepth 4096 in
example : tests check_f750bbe7913a_22 =
    [.badIndex, .badIndex, .rightMatch, .rightMatch, .rightMatch, .rightMatch, .rightMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f750bbe7913a_22 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《安徽省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa28875192f28
原文节选
第二十六条（节选）　下列人员准予行使选举权利，应当进行选民登记:（一）已被判处有期徒刑、拘役、管制而没有附加剥夺政治权利的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_8238333422ae_26 : Rule :=
  ⟨"下列人员准予行使选举权利，应当进行选民登记", .includeItem, ["已被判处有期徒刑、拘役、管制而没有附加剥夺政治权利的"]⟩
theorem rule_8238333422ae_26 (e : Evidence) :
    review check_8238333422ae_26 1 e = positive check_8238333422ae_26.mode ↔
    e.scope check_8238333422ae_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8238333422ae_26 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_8238333422ae_26 1 e
set_option maxRecDepth 4096 in
example : tests check_8238333422ae_26 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_8238333422ae_26 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《安徽省土地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a503a19dd12e0
原文节选
第十条（节选）　乡（镇）村办企业、事业使用集体所有的土地，按下列规定确定权属：（一）《六十条》实施以前使用的，乡（镇）办的属于乡（镇）农民集体所有，村办的属于村农民集体所有，其使用权属现用地单位；
首项核对办理规定
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a790cf29f769_10 : Rule :=
  ⟨"乡（镇）村办企业、事业使用集体所有的土地，按下列规定确定权属", .standard, ["《六十条》实施以前使用的，乡（镇）办的属于乡（镇）农民集体所有，村办的属于村农民集体所有，其使用权属现用地单位"]⟩
theorem rule_a790cf29f769_10 (e : Evidence) :
    review check_a790cf29f769_10 1 e = positive check_a790cf29f769_10.mode ↔
    e.scope check_a790cf29f769_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a790cf29f769_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a790cf29f769_10 1 e
set_option maxRecDepth 4096 in
example : tests check_a790cf29f769_10 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a790cf29f769_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《安徽省土地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a503a19dd12e0
原文节选
第十五条（节选）　修建公路（不包括乡道），占用农民集体土地发生权属争议，按下列规定处理：（一）一九六六年五月十六日以前占用的，其土地所有权属于国家，使用权属于用地单位；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a790cf29f769_15 : Rule :=
  ⟨"修建公路（不包括乡道），占用农民集体土地发生权属争议，按下列规定处理", .includeItem, ["一九六六年五月十六日以前占用的，其土地所有权属于国家，使用权属于用地单位"]⟩
theorem rule_a790cf29f769_15 (e : Evidence) :
    review check_a790cf29f769_15 1 e = positive check_a790cf29f769_15.mode ↔
    e.scope check_a790cf29f769_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a790cf29f769_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a790cf29f769_15 1 e
set_option maxRecDepth 4096 in
example : tests check_a790cf29f769_15 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a790cf29f769_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《安徽省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb30850b83
原文节选
第三十二条（节选）　幼儿园不得聘用下列人员：（一）受到剥夺政治权利或者因故意犯罪受过有期徒刑以上刑事处罚的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_4a2203e96636_32 : Rule :=
  ⟨"幼儿园不得聘用下列人员", .includeItem, ["受到剥夺政治权利或者因故意犯罪受过有期徒刑以上刑事处罚的"]⟩
theorem rule_4a2203e96636_32 (e : Evidence) :
    review check_4a2203e96636_32 1 e = positive check_4a2203e96636_32.mode ↔
    e.scope check_4a2203e96636_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4a2203e96636_32 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_4a2203e96636_32 1 e
set_option maxRecDepth 4096 in
example : tests check_4a2203e96636_32 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_4a2203e96636_32 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《安徽省引江济淮工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff274dc7be6
原文节选
第四十三条（节选）　负有引江济淮工程管理职责的有关部门及其工作人员违反本条例规定，有下列行为之一的，由有权机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分：（一）不按照规定制定水量分配方案的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_69948308459d_43 : Rule :=
  ⟨"负有引江济淮工程管理职责的有关部门及其工作人员违反本条例规定，有下列行为之一的，由有权机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分", .includeItem, ["不按照规定制定水量分配方案的"]⟩
theorem rule_69948308459d_43 (e : Evidence) :
    review check_69948308459d_43 1 e = positive check_69948308459d_43.mode ↔
    e.scope check_69948308459d_43.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_69948308459d_43 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_69948308459d_43 1 e
set_option maxRecDepth 4096 in
example : tests check_69948308459d_43 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_69948308459d_43 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《安徽省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a17d83e5144
原文节选
第二十九条（节选）　旅馆、宾馆、酒店等住宿经营者接待未成年人入住，发现下列情形之一的，应当立即向公安机关报告，及时联系未成年人的父母或者其他监护人，并采取相应安全保护措施：（一）成年人携带未成年人入住，但不能说明身份关系或身份关系明显不合理的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c64f875be52e_29 : Rule :=
  ⟨"旅馆、宾馆、酒店等住宿经营者接待未成年人入住，发现下列情形之一的，应当立即向公安机关报告，及时联系未成年人的父母或者其他监护人，并采取相应安全保护措施", .includeItem, ["成年人携带未成年人入住，但不能说明身份关系或身份关系明显不合理的"]⟩
theorem rule_c64f875be52e_29 (e : Evidence) :
    review check_c64f875be52e_29 1 e = positive check_c64f875be52e_29.mode ↔
    e.scope check_c64f875be52e_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c64f875be52e_29 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c64f875be52e_29 1 e
set_option maxRecDepth 4096 in
example : tests check_c64f875be52e_29 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c64f875be52e_29 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《安徽省气象管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fb9234620c
原文节选
第二十六条（节选）　公益气象服务主要包括：（一）为各级人民政府指挥工农业生产、防灾抗灾和环境保护提供决策依据；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_76b96af48ee4_26 : Rule :=
  ⟨"公益气象服务主要包括", .includeItem, ["为各级人民政府指挥工农业生产、防灾抗灾和环境保护提供决策依据"]⟩
theorem rule_76b96af48ee4_26 (e : Evidence) :
    review check_76b96af48ee4_26 1 e = positive check_76b96af48ee4_26.mode ↔
    e.scope check_76b96af48ee4_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_76b96af48ee4_26 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_76b96af48ee4_26 1 e
set_option maxRecDepth 4096 in
example : tests check_76b96af48ee4_26 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_76b96af48ee4_26 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《安徽省水文条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0552e2a788b
原文节选
第三十条（节选）　禁止在水文监测环境保护范围内从事下列活动：（一）种植高秆作物、堆放物料、修建建筑物、停靠船只；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_bca1ff00ceb9_30 : Rule :=
  ⟨"禁止在水文监测环境保护范围内从事下列活动", .ban, ["种植高秆作物、堆放物料、修建建筑物、停靠船只"]⟩
theorem rule_bca1ff00ceb9_30 (e : Evidence) :
    review check_bca1ff00ceb9_30 1 e = positive check_bca1ff00ceb9_30.mode ↔
    e.scope check_bca1ff00ceb9_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bca1ff00ceb9_30 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_bca1ff00ceb9_30 1 e
set_option maxRecDepth 4096 in
example : tests check_bca1ff00ceb9_30 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_bca1ff00ceb9_30 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《安徽省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc39391b05
原文节选
第三十三条（节选）　县级以上人民政府负有货运车辆超限超载治理工作职责的单位和人员有下列情形之一的，对其主管人员和直接责任人员，由所在单位或者监察机关依法给予处分；构成犯罪的，依法追究刑事责任：（一）对不符合机动车国家安全技术标准的货运车辆予以登记、发放检验合格标志的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_63873c4e4175_33 : Rule :=
  ⟨"县级以上人民政府负有货运车辆超限超载治理工作职责的单位和人员有下列情形之一的，对其主管人员和直接责任人员，由所在单位或者监察机关依法给予处分；构成犯罪的，依法追究刑事责任", .includeItem, ["对不符合机动车国家安全技术标准的货运车辆予以登记、发放检验合格标志的"]⟩
theorem rule_63873c4e4175_33 (e : Evidence) :
    review check_63873c4e4175_33 1 e = positive check_63873c4e4175_33.mode ↔
    e.scope check_63873c4e4175_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_63873c4e4175_33 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_63873c4e4175_33 1 e
set_option maxRecDepth 4096 in
example : tests check_63873c4e4175_33 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_63873c4e4175_33 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第十四条（节选）　消防救援机构履行下列消防工作职责：（一）依法开展消防监督检查，监督指导单位落实消防安全责任；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_797aea3f5e44_14 : Rule :=
  ⟨"消防救援机构履行下列消防工作职责", .includeItem, ["依法开展消防监督检查，监督指导单位落实消防安全责任"]⟩
theorem rule_797aea3f5e44_14 (e : Evidence) :
    review check_797aea3f5e44_14 1 e = positive check_797aea3f5e44_14.mode ↔
    e.scope check_797aea3f5e44_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_797aea3f5e44_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_797aea3f5e44_14 1 e
set_option maxRecDepth 4096 in
example : tests check_797aea3f5e44_14 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_797aea3f5e44_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《安徽省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892405448df
原文节选
第五十七条（节选）　政府或者其所属部门、强制隔离戒毒场所违反本条例规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未依法履行禁毒工作职责的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_5438c35b5889_57 : Rule :=
  ⟨"政府或者其所属部门、强制隔离戒毒场所违反本条例规定，有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .includeItem, ["未依法履行禁毒工作职责的"]⟩
theorem rule_5438c35b5889_57 (e : Evidence) :
    review check_5438c35b5889_57 1 e = positive check_5438c35b5889_57.mode ↔
    e.scope check_5438c35b5889_57.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5438c35b5889_57 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_5438c35b5889_57 1 e
set_option maxRecDepth 4096 in
example : tests check_5438c35b5889_57 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_5438c35b5889_57 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《安徽省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d86e6a1767
原文节选
第七条（节选）　下列单位应当制定突发事件具体应急预案：（一）矿山、冶金、建筑施工、商贸等大型企业；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_afac3910cb48_7 : Rule :=
  ⟨"下列单位应当制定突发事件具体应急预案", .includeItem, ["矿山、冶金、建筑施工、商贸等大型企业"]⟩
theorem rule_afac3910cb48_7 (e : Evidence) :
    review check_afac3910cb48_7 1 e = positive check_afac3910cb48_7.mode ↔
    e.scope check_afac3910cb48_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_afac3910cb48_7 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_afac3910cb48_7 1 e
set_option maxRecDepth 4096 in
example : tests check_afac3910cb48_7 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_afac3910cb48_7 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement

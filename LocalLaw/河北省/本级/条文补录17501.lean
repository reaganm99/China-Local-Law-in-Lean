import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《河北省企业集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c57610620833
原文节选
第二十一条（节选）　职工方和企业应当就下列事项进行集体协商，签订劳动安全卫生专项集体合同：（一）劳动安全卫生责任制；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_2e375e61cdda_21 : Rule :=
  ⟨"职工方和企业应当就下列事项进行集体协商，签订劳动安全卫生专项集体合同", .duty, ["劳动安全卫生责任制"]⟩
theorem rule_2e375e61cdda_21 (e : Evidence) :
    review check_2e375e61cdda_21 1 e = positive check_2e375e61cdda_21.mode ↔
    e.scope check_2e375e61cdda_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2e375e61cdda_21 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_2e375e61cdda_21 1 e
set_option maxRecDepth 4096 in
example : tests check_2e375e61cdda_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_2e375e61cdda_21 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《河北省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02
原文节选
第二十七条（节选）　下列人员准予行使选举权利：（一）被判处有期徒刑、拘役、管制而没有附加剥夺政治权利的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_8cc259167bfe_27 : Rule :=
  ⟨"下列人员准予行使选举权利", .includeItem, ["被判处有期徒刑、拘役、管制而没有附加剥夺政治权利的"]⟩
theorem rule_8cc259167bfe_27 (e : Evidence) :
    review check_8cc259167bfe_27 1 e = positive check_8cc259167bfe_27.mode ↔
    e.scope check_8cc259167bfe_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8cc259167bfe_27 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_8cc259167bfe_27 1 e
set_option maxRecDepth 4096 in
example : tests check_8cc259167bfe_27 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_8cc259167bfe_27 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《河北省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128300b617394
原文节选
第四十五条（节选）　违反本条例规定，国家机关、社会团体及其工作人员在妇女权益保障工作中，有下列行为之一的，直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）对接到性骚扰报告不予处理的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_efb3addc320f_45 : Rule :=
  ⟨"违反本条例规定，国家机关、社会团体及其工作人员在妇女权益保障工作中，有下列行为之一的，直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任", .includeItem, ["对接到性骚扰报告不予处理的"]⟩
theorem rule_efb3addc320f_45 (e : Evidence) :
    review check_efb3addc320f_45 1 e = positive check_efb3addc320f_45.mode ↔
    e.scope check_efb3addc320f_45.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_efb3addc320f_45 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_efb3addc320f_45 1 e
set_option maxRecDepth 4096 in
example : tests check_efb3addc320f_45 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_efb3addc320f_45 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文节选
第十五条（节选）　生产经营单位的主要负责人对本单位安全生产工作负有下列职责：（一）建立健全并落实本单位全员安全生产责任制，加强安全生产标准化建设；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_16c5d607e5bb_15 : Rule :=
  ⟨"生产经营单位的主要负责人对本单位安全生产工作负有下列职责", .includeItem, ["建立健全并落实本单位全员安全生产责任制，加强安全生产标准化建设"]⟩
theorem rule_16c5d607e5bb_15 (e : Evidence) :
    review check_16c5d607e5bb_15 1 e = positive check_16c5d607e5bb_15.mode ↔
    e.scope check_16c5d607e5bb_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_16c5d607e5bb_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_16c5d607e5bb_15 1 e
set_option maxRecDepth 4096 in
example : tests check_16c5d607e5bb_15 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_16c5d607e5bb_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《河北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3073b7e186e
原文节选
第五十六条（节选）　有关地区和单位违反本条例规定，未履行或者未正确履行平安建设职责，有下列情形之一，由平安建设主管机关责令限期整改、约谈、通报、挂牌督办、一票否决；情节严重的，对负有责任的领导人员和直接责任人，依法给予处分：（一）未落实平安建设工作措施，导致社会治安秩序混乱的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_64f30e7d3c81_56 : Rule :=
  ⟨"有关地区和单位违反本条例规定，未履行或者未正确履行平安建设职责，有下列情形之一，由平安建设主管机关责令限期整改、约谈、通报、挂牌督办、一票否决；情节严重的，对负有责任的领导人员和直接责任人，依法给予处分", .includeItem, ["未落实平安建设工作措施，导致社会治安秩序混乱的"]⟩
theorem rule_64f30e7d3c81_56 (e : Evidence) :
    review check_64f30e7d3c81_56 1 e = positive check_64f30e7d3c81_56.mode ↔
    e.scope check_64f30e7d3c81_56.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_64f30e7d3c81_56 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_64f30e7d3c81_56 1 e
set_option maxRecDepth 4096 in
example : tests check_64f30e7d3c81_56 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_64f30e7d3c81_56 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《河北省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca4f907b56990
原文节选
第三十七条（节选）　县级以上人民政府可以根据气象灾害应急处置的需要，依法采取下列措施：（一）实行交通管制；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_4f4e48859405_37 : Rule :=
  ⟨"县级以上人民政府可以根据气象灾害应急处置的需要，依法采取下列措施", .includeItem, ["实行交通管制"]⟩
theorem rule_4f4e48859405_37 (e : Evidence) :
    review check_4f4e48859405_37 1 e = positive check_4f4e48859405_37.mode ↔
    e.scope check_4f4e48859405_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4f4e48859405_37 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_4f4e48859405_37 1 e
set_option maxRecDepth 4096 in
example : tests check_4f4e48859405_37 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_4f4e48859405_37 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《河北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b88a9422a
原文节选
第十四条（节选）　经营者在提供商品或者服务时，应当根据商品或者服务的性质，明示下列事项：（一）商品的名称、价格、性能、用途、规格、质量标准、等级、主要成份、净含量、检验合格证明、生产者、产地、生产日期、有效期限、使用说明、售后服务及投诉方式；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e832468b6ebf_14 : Rule :=
  ⟨"经营者在提供商品或者服务时，应当根据商品或者服务的性质，明示下列事项", .duty, ["商品的名称、价格、性能、用途、规格、质量标准、等级、主要成份、净含量、检验合格证明、生产者、产地、生产日期、有效期限、使用说明、售后服务及投诉方式"]⟩
theorem rule_e832468b6ebf_14 (e : Evidence) :
    review check_e832468b6ebf_14 1 e = positive check_e832468b6ebf_14.mode ↔
    e.scope check_e832468b6ebf_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e832468b6ebf_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e832468b6ebf_14 1 e
set_option maxRecDepth 4096 in
example : tests check_e832468b6ebf_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e832468b6ebf_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第二十七条（节选）　下列人员应当接受消防安全专业培训：（一）单位的消防安全责任人、消防安全管理人员、专职消防队员；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7f6d626aee9b_27 : Rule :=
  ⟨"下列人员应当接受消防安全专业培训", .includeItem, ["单位的消防安全责任人、消防安全管理人员、专职消防队员"]⟩
theorem rule_7f6d626aee9b_27 (e : Evidence) :
    review check_7f6d626aee9b_27 1 e = positive check_7f6d626aee9b_27.mode ↔
    e.scope check_7f6d626aee9b_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7f6d626aee9b_27 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7f6d626aee9b_27 1 e
set_option maxRecDepth 4096 in
example : tests check_7f6d626aee9b_27 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7f6d626aee9b_27 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《河北省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291e9b4bf09f0
原文节选
第三十九条（节选）　排放污染物的企业事业单位和其他生产经营者是污染防治的责任主体，应当建立以下生态环境保护责任制度，明确负责人和相关人员的责任：（一）确定生态环境保护工作机构或者生态环境保护工作人员；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_11bc839b1335_39 : Rule :=
  ⟨"排放污染物的企业事业单位和其他生产经营者是污染防治的责任主体，应当建立以下生态环境保护责任制度，明确负责人和相关人员的责任", .duty, ["确定生态环境保护工作机构或者生态环境保护工作人员"]⟩
theorem rule_11bc839b1335_39 (e : Evidence) :
    review check_11bc839b1335_39 1 e = positive check_11bc839b1335_39.mode ↔
    e.scope check_11bc839b1335_39.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_11bc839b1335_39 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_11bc839b1335_39 1 e
set_option maxRecDepth 4096 in
example : tests check_11bc839b1335_39 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_11bc839b1335_39 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《河北省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a8cc35b8c
原文节选
第十二条（节选）　下列单位应当制定突发事件具体应急预案：（一）采（选）矿、冶炼和建筑施工企业；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_1479882e7e1d_12 : Rule :=
  ⟨"下列单位应当制定突发事件具体应急预案", .includeItem, ["采（选）矿、冶炼和建筑施工企业"]⟩
theorem rule_1479882e7e1d_12 (e : Evidence) :
    review check_1479882e7e1d_12 1 e = positive check_1479882e7e1d_12.mode ↔
    e.scope check_1479882e7e1d_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1479882e7e1d_12 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_1479882e7e1d_12 1 e
set_option maxRecDepth 4096 in
example : tests check_1479882e7e1d_12 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_1479882e7e1d_12 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《河北省非煤矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e4a20a228e3
原文节选
第二十七条（节选）　非煤矿山企业应当严格控制粉尘、扬尘和气态污染物的排放，并采取下列防尘、抑尘、降尘和收尘措施：（一）凿岩、穿孔作业采用湿式作业方式或者带有收尘净化装置的凿岩设备，并根据需要设置通风设施；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7508e01623e8_27 : Rule :=
  ⟨"非煤矿山企业应当严格控制粉尘、扬尘和气态污染物的排放，并采取下列防尘、抑尘、降尘和收尘措施", .duty, ["凿岩、穿孔作业采用湿式作业方式或者带有收尘净化装置的凿岩设备，并根据需要设置通风设施"]⟩
theorem rule_7508e01623e8_27 (e : Evidence) :
    review check_7508e01623e8_27 1 e = positive check_7508e01623e8_27.mode ↔
    e.scope check_7508e01623e8_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7508e01623e8_27 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7508e01623e8_27 1 e
set_option maxRecDepth 4096 in
example : tests check_7508e01623e8_27 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7508e01623e8_27 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《河北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4
原文节选
第二十六条（节选）　本条例所称不良行为，是指未成年人实施的不利于其健康成长的下列行为：（一）吸烟（含电子烟）、饮酒；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b7359f663cf3_26 : Rule :=
  ⟨"本条例所称不良行为，是指未成年人实施的不利于其健康成长的下列行为", .includeItem, ["吸烟（含电子烟）、饮酒"]⟩
theorem rule_b7359f663cf3_26 (e : Evidence) :
    review check_b7359f663cf3_26 1 e = positive check_b7359f663cf3_26.mode ↔
    e.scope check_b7359f663cf3_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b7359f663cf3_26 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b7359f663cf3_26 1 e
set_option maxRecDepth 4096 in
example : tests check_b7359f663cf3_26 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b7359f663cf3_26 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《河北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d46efb9a323e4
原文节选
第三十八条（节选）　本条例所称严重不良行为，是指未成年人实施的有刑法规定、因不满法定刑事责任年龄不予刑事处罚的行为，以及严重危害社会的下列行为：（一）结伙斗殴或者随意殴打他人，追逐、拦截他人，强拿硬要或者任意损毁、占用公私财物等寻衅滋事行为；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b7359f663cf3_38 : Rule :=
  ⟨"本条例所称严重不良行为，是指未成年人实施的有刑法规定、因不满法定刑事责任年龄不予刑事处罚的行为，以及严重危害社会的下列行为", .includeItem, ["结伙斗殴或者随意殴打他人，追逐、拦截他人，强拿硬要或者任意损毁、占用公私财物等寻衅滋事行为"]⟩
theorem rule_b7359f663cf3_38 (e : Evidence) :
    review check_b7359f663cf3_38 1 e = positive check_b7359f663cf3_38.mode ↔
    e.scope check_b7359f663cf3_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b7359f663cf3_38 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b7359f663cf3_38 1 e
set_option maxRecDepth 4096 in
example : tests check_b7359f663cf3_38 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b7359f663cf3_38 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第二十二条（节选）　雄安新区应当重点承接以下北京非首都功能疏解：（一）在京高等学校及其分校、分院、研究生院，事业单位；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c3cbbfd622d8_22 : Rule :=
  ⟨"雄安新区应当重点承接以下北京非首都功能疏解", .duty, ["在京高等学校及其分校、分院、研究生院，事业单位"]⟩
theorem rule_c3cbbfd622d8_22 (e : Evidence) :
    review check_c3cbbfd622d8_22 1 e = positive check_c3cbbfd622d8_22.mode ↔
    e.scope check_c3cbbfd622d8_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c3cbbfd622d8_22 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c3cbbfd622d8_22 1 e
set_option maxRecDepth 4096 in
example : tests check_c3cbbfd622d8_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c3cbbfd622d8_22 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《河北雄安新区轨道快线运营安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ebae11d4105fa
原文节选
第二十七条（节选）　禁止在车站、车厢内从事下列影响轨道快线公共秩序、公共场所容貌和环境卫生的行为：（一）在车站出入口、疏散通道内、闸机口滞留；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0c61d0d66c1f_27 : Rule :=
  ⟨"禁止在车站、车厢内从事下列影响轨道快线公共秩序、公共场所容貌和环境卫生的行为", .ban, ["在车站出入口、疏散通道内、闸机口滞留"]⟩
theorem rule_0c61d0d66c1f_27 (e : Evidence) :
    review check_0c61d0d66c1f_27 1 e = positive check_0c61d0d66c1f_27.mode ↔
    e.scope check_0c61d0d66c1f_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0c61d0d66c1f_27 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0c61d0d66c1f_27 1 e
set_option maxRecDepth 4096 in
example : tests check_0c61d0d66c1f_27 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0c61d0d66c1f_27 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《河北雄安新区轨道快线运营安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ebae11d4105fa
原文节选
第三十五条（节选）　违反本条例规定，运营单位有下列行为之一的，由雄安新区或者轨道快线沿线设区的市、县级人民政府交通运输主管部门及相关部门责令限期改正，并依照《中华人民共和国安全生产法》《城市公共交通条例》等法律、行政法规有关规定予以处罚：（一）未设置安全生产管理机构或者未配备安全生产管理人员；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0c61d0d66c1f_35 : Rule :=
  ⟨"违反本条例规定，运营单位有下列行为之一的，由雄安新区或者轨道快线沿线设区的市、县级人民政府交通运输主管部门及相关部门责令限期改正，并依照《中华人民共和国安全生产法》《城市公共交通条例》等法律、行政法规有关规定予以处罚", .includeItem, ["未设置安全生产管理机构或者未配备安全生产管理人员"]⟩
theorem rule_0c61d0d66c1f_35 (e : Evidence) :
    review check_0c61d0d66c1f_35 1 e = positive check_0c61d0d66c1f_35.mode ↔
    e.scope check_0c61d0d66c1f_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0c61d0d66c1f_35 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0c61d0d66c1f_35 1 e
set_option maxRecDepth 4096 in
example : tests check_0c61d0d66c1f_35 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0c61d0d66c1f_35 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement

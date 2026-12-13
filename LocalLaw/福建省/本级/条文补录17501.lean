import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《福州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3704be534406
原文节选
第五条（节选）　居家养老服务主要包括以下内容：（一）短期托养、日间照料、助餐、助洁、助浴、助行及代购代缴等生活照料服务；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d74f3835b931_5 : Rule :=
  ⟨"居家养老服务主要包括以下内容", .includeItem, ["短期托养、日间照料、助餐、助洁、助浴、助行及代购代缴等生活照料服务"]⟩
theorem rule_d74f3835b931_5 (e : Evidence) :
    review check_d74f3835b931_5 1 e = positive check_d74f3835b931_5.mode ↔
    e.scope check_d74f3835b931_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d74f3835b931_5 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d74f3835b931_5 1 e
set_option maxRecDepth 4096 in
example : tests check_d74f3835b931_5 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d74f3835b931_5 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文节选
第三十条（节选）　下列人员准予行使选举权利：（一）被判处有期徒刑、拘役、管制而没有附加剥夺政治权利的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_27c48bbf3fdd_30 : Rule :=
  ⟨"下列人员准予行使选举权利", .includeItem, ["被判处有期徒刑、拘役、管制而没有附加剥夺政治权利的"]⟩
theorem rule_27c48bbf3fdd_30 (e : Evidence) :
    review check_27c48bbf3fdd_30 1 e = positive check_27c48bbf3fdd_30.mode ↔
    e.scope check_27c48bbf3fdd_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_27c48bbf3fdd_30 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_27c48bbf3fdd_30 1 e
set_option maxRecDepth 4096 in
example : tests check_27c48bbf3fdd_30 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_27c48bbf3fdd_30 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文节选
第十九条（节选）　永久基本农田以外的农用地转为建设用地，按照下列程序报批：（一）国务院批准国土空间总体规划的城市在建设用地规模范围内按照土地利用年度计划分批次将农用地转为建设用地的，报国务院审批或者经国务院授权由省人民政府审批；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a6764ba02342_19 : Rule :=
  ⟨"永久基本农田以外的农用地转为建设用地，按照下列程序报批", .includeItem, ["国务院批准国土空间总体规划的城市在建设用地规模范围内按照土地利用年度计划分批次将农用地转为建设用地的，报国务院审批或者经国务院授权由省人民政府审批"]⟩
theorem rule_a6764ba02342_19 (e : Evidence) :
    review check_a6764ba02342_19 1 e = positive check_a6764ba02342_19.mode ↔
    e.scope check_a6764ba02342_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a6764ba02342_19 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a6764ba02342_19 1 e
set_option maxRecDepth 4096 in
example : tests check_a6764ba02342_19 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a6764ba02342_19 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文节选
第四十七条（节选）　在城乡公共供水管道及其附属设施的安全保护范围内，禁止下列活动：（一）建造建筑物、构筑物；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0188c5294eeb_47 : Rule :=
  ⟨"在城乡公共供水管道及其附属设施的安全保护范围内，禁止下列活动", .ban, ["建造建筑物、构筑物"]⟩
theorem rule_0188c5294eeb_47 (e : Evidence) :
    review check_0188c5294eeb_47 1 e = positive check_0188c5294eeb_47.mode ↔
    e.scope check_0188c5294eeb_47.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0188c5294eeb_47 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0188c5294eeb_47 1 e
set_option maxRecDepth 4096 in
example : tests check_0188c5294eeb_47 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0188c5294eeb_47 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《福建省学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db44ca8c932b6
原文节选
第十条（节选）　县级以上地方人民政府公安机关履行下列学校安全工作职责：（一）加强对学校及周边的治安、交通安全管理；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b5496b09eb24_10 : Rule :=
  ⟨"县级以上地方人民政府公安机关履行下列学校安全工作职责", .includeItem, ["加强对学校及周边的治安、交通安全管理"]⟩
theorem rule_b5496b09eb24_10 (e : Evidence) :
    review check_b5496b09eb24_10 1 e = positive check_b5496b09eb24_10.mode ↔
    e.scope check_b5496b09eb24_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b5496b09eb24_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b5496b09eb24_10 1 e
set_option maxRecDepth 4096 in
example : tests check_b5496b09eb24_10 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b5496b09eb24_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文节选
第二十四条（节选）　城乡规划确定的下列基础设施、公共服务设施和生态环境保护用地，禁止擅自改变用途：(一)铁路、公路、轨道交通、港口、机场、道路、广场；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_8bb9819fece5_24 : Rule :=
  ⟨"城乡规划确定的下列基础设施、公共服务设施和生态环境保护用地，禁止擅自改变用途", .includeItem, ["铁路、公路、轨道交通、港口、机场、道路、广场"]⟩
theorem rule_8bb9819fece5_24 (e : Evidence) :
    review check_8bb9819fece5_24 1 e = positive check_8bb9819fece5_24.mode ↔
    e.scope check_8bb9819fece5_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8bb9819fece5_24 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_8bb9819fece5_24 1 e
set_option maxRecDepth 4096 in
example : tests check_8bb9819fece5_24 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_8bb9819fece5_24 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《福建省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9f4a13ab9
原文节选
第十五条（节选）　县级以上地方人民政府和有关部门应当有计划地开展残疾预防工作，加强对残疾预防工作的领导，普及残疾预防知识，建立健全残疾预防体系，提高全民残疾预防水平：(一)普及母婴保健知识，做好孕产期保健和产前诊断，减少出生缺陷和先天残疾的发生；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_1b7ae0a399a8_15 : Rule :=
  ⟨"县级以上地方人民政府和有关部门应当有计划地开展残疾预防工作，加强对残疾预防工作的领导，普及残疾预防知识，建立健全残疾预防体系，提高全民残疾预防水平", .includeItem, ["普及母婴保健知识，做好孕产期保健和产前诊断，减少出生缺陷和先天残疾的发生"]⟩
theorem rule_1b7ae0a399a8_15 (e : Evidence) :
    review check_1b7ae0a399a8_15 1 e = positive check_1b7ae0a399a8_15.mode ↔
    e.scope check_1b7ae0a399a8_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1b7ae0a399a8_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_1b7ae0a399a8_15 1 e
set_option maxRecDepth 4096 in
example : tests check_1b7ae0a399a8_15 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_1b7ae0a399a8_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《福建省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e510abc6610
原文节选
第五十九条（节选）　有下列情形之一的，对县级以上地方人民政府渔业行政主管部门和其所属的渔政渔港监督管理机构及其工作人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）违反本办法规定核发许可证或者分配捕捞限额的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_8324ad2d5752_59 : Rule :=
  ⟨"有下列情形之一的，对县级以上地方人民政府渔业行政主管部门和其所属的渔政渔港监督管理机构及其工作人员依法给予行政处分；构成犯罪的，依法追究刑事责任", .includeItem, ["违反本办法规定核发许可证或者分配捕捞限额的"]⟩
theorem rule_8324ad2d5752_59 (e : Evidence) :
    review check_8324ad2d5752_59 1 e = positive check_8324ad2d5752_59.mode ↔
    e.scope check_8324ad2d5752_59.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8324ad2d5752_59 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_8324ad2d5752_59 1 e
set_option maxRecDepth 4096 in
example : tests check_8324ad2d5752_59 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_8324ad2d5752_59 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《福建省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807b3a0498e
原文节选
第三十四条（节选）　有下列行为之一的矿山企业，劳动行政主管部门除按本办法第三十条至三十三条执行外，可提请县级以上人民政府决定责令停产整顿；对主管人员和直接责任人员由其所在单位或上级主管机关给予行政处分：（一）对百分之五十以上职工未进行安全教育、培训，分配上岗作业的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_536d3066d874_34 : Rule :=
  ⟨"有下列行为之一的矿山企业，劳动行政主管部门除按本办法第三十条至三十三条执行外，可提请县级以上人民政府决定责令停产整顿；对主管人员和直接责任人员由其所在单位或上级主管机关给予行政处分", .includeItem, ["对百分之五十以上职工未进行安全教育、培训，分配上岗作业的"]⟩
theorem rule_536d3066d874_34 (e : Evidence) :
    review check_536d3066d874_34 1 e = positive check_536d3066d874_34.mode ↔
    e.scope check_536d3066d874_34.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_536d3066d874_34 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_536d3066d874_34 1 e
set_option maxRecDepth 4096 in
example : tests check_536d3066d874_34 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_536d3066d874_34 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《福建省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174249905357086
原文节选
第十二条（节选）　父母或者其他监护人应当预防和制止未成年人有下列行为：（一）旷课逃学、夜不归宿、离家出走、沉迷网络、吸烟、饮酒、校园欺凌、打架斗殴、偷窃、赌博、吸毒等；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a6192947366f_12 : Rule :=
  ⟨"父母或者其他监护人应当预防和制止未成年人有下列行为", .duty, ["旷课逃学、夜不归宿、离家出走、沉迷网络、吸烟、饮酒、校园欺凌、打架斗殴、偷窃、赌博、吸毒等"]⟩
theorem rule_a6192947366f_12 (e : Evidence) :
    review check_a6192947366f_12 1 e = positive check_a6192947366f_12.mode ↔
    e.scope check_a6192947366f_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a6192947366f_12 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a6192947366f_12 1 e
set_option maxRecDepth 4096 in
example : tests check_a6192947366f_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a6192947366f_12 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《福建省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198df5ee39c00d8
原文节选
第五十条（节选）　国家机关违反本条例规定，有下列情形之一的，由平安建设主管机构予以约谈、通报、挂牌督办，并责令限期整改；逾期不整改的，由有权机关对负有责任的领导人员和直接责任人员按照国家和本省有关规定予以处理：（一）未落实平安建设工作措施，基层基础工作薄弱，导致社会治安秩序混乱的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_55dd285e32aa_50 : Rule :=
  ⟨"国家机关违反本条例规定，有下列情形之一的，由平安建设主管机构予以约谈、通报、挂牌督办，并责令限期整改；逾期不整改的，由有权机关对负有责任的领导人员和直接责任人员按照国家和本省有关规定予以处理", .includeItem, ["未落实平安建设工作措施，基层基础工作薄弱，导致社会治安秩序混乱的"]⟩
theorem rule_55dd285e32aa_50 (e : Evidence) :
    review check_55dd285e32aa_50 1 e = positive check_55dd285e32aa_50.mode ↔
    e.scope check_55dd285e32aa_50.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_55dd285e32aa_50 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_55dd285e32aa_50 1 e
set_option maxRecDepth 4096 in
example : tests check_55dd285e32aa_50 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_55dd285e32aa_50 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《福建省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0428620e46154
原文节选
第十七条（节选）　下列人员申请法律援助的，不受经济困难条件的限制：（一）义务兵、供给制学员及其家属；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e28281b09d7b_17 : Rule :=
  ⟨"下列人员申请法律援助的，不受经济困难条件的限制", .includeItem, ["义务兵、供给制学员及其家属"]⟩
theorem rule_e28281b09d7b_17 (e : Evidence) :
    review check_e28281b09d7b_17 1 e = positive check_e28281b09d7b_17.mode ↔
    e.scope check_e28281b09d7b_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e28281b09d7b_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e28281b09d7b_17 1 e
set_option maxRecDepth 4096 in
example : tests check_e28281b09d7b_17 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e28281b09d7b_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《福建省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5532e3580
原文节选
第二十六条（节选）　发生下列森林火灾的，设区市人民政府森林防火指挥机构应当立即报告省人民政府森林防火指挥机构，由省人民政府森林防火指挥机构按照规定报告省人民政府和国家森林防火指挥机构，并通报有关部门和武警福建省森林部队：（一）省界附近的森林火灾；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7241dc953955_26 : Rule :=
  ⟨"发生下列森林火灾的，设区市人民政府森林防火指挥机构应当立即报告省人民政府森林防火指挥机构，由省人民政府森林防火指挥机构按照规定报告省人民政府和国家森林防火指挥机构，并通报有关部门和武警福建省森林部队", .duty, ["省界附近的森林火灾"]⟩
theorem rule_7241dc953955_26 (e : Evidence) :
    review check_7241dc953955_26 1 e = positive check_7241dc953955_26.mode ↔
    e.scope check_7241dc953955_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7241dc953955_26 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7241dc953955_26 1 e
set_option maxRecDepth 4096 in
example : tests check_7241dc953955_26 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7241dc953955_26 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《福建省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816156de0a08e1
原文节选
第三十一条（节选）　有关部门或者气象主管机构及其所属气象台站的工作人员有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）未依法履行审查、许可、颁发证照等监督管理职责的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_3ff2f7382de5_31 : Rule :=
  ⟨"有关部门或者气象主管机构及其所属气象台站的工作人员有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任", .includeItem, ["未依法履行审查、许可、颁发证照等监督管理职责的"]⟩
theorem rule_3ff2f7382de5_31 (e : Evidence) :
    review check_3ff2f7382de5_31 1 e = positive check_3ff2f7382de5_31.mode ↔
    e.scope check_3ff2f7382de5_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3ff2f7382de5_31 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_3ff2f7382de5_31 1 e
set_option maxRecDepth 4096 in
example : tests check_3ff2f7382de5_31 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_3ff2f7382de5_31 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文节选
第十八条（节选）　村（居）民委员会应当履行下列消防安全职责：（一）制定包含用火、用电方面内容的防火安全公约，督促村（居）民遵守；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_ef8e53219b83_18 : Rule :=
  ⟨"村（居）民委员会应当履行下列消防安全职责", .duty, ["制定包含用火、用电方面内容的防火安全公约，督促村（居）民遵守"]⟩
theorem rule_ef8e53219b83_18 (e : Evidence) :
    review check_ef8e53219b83_18 1 e = positive check_ef8e53219b83_18.mode ↔
    e.scope check_ef8e53219b83_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ef8e53219b83_18 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_ef8e53219b83_18 1 e
set_option maxRecDepth 4096 in
example : tests check_ef8e53219b83_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_ef8e53219b83_18 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文节选
第二十条（节选）　物业服务人在物业服务区域内应当履行下列消防安全责任：（一）制定物业服务区域的消防安全管理制度，建立消防档案；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_ef8e53219b83_20 : Rule :=
  ⟨"物业服务人在物业服务区域内应当履行下列消防安全责任", .duty, ["制定物业服务区域的消防安全管理制度，建立消防档案"]⟩
theorem rule_ef8e53219b83_20 (e : Evidence) :
    review check_ef8e53219b83_20 1 e = positive check_ef8e53219b83_20.mode ↔
    e.scope check_ef8e53219b83_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ef8e53219b83_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_ef8e53219b83_20 1 e
set_option maxRecDepth 4096 in
example : tests check_ef8e53219b83_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_ef8e53219b83_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文节选
第三十八条（节选）　单位应当定期组织下列人员参加消防安全培训：（一）消防安全责任人、消防安全管理人；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_ef8e53219b83_38 : Rule :=
  ⟨"单位应当定期组织下列人员参加消防安全培训", .includeItem, ["消防安全责任人、消防安全管理人"]⟩
theorem rule_ef8e53219b83_38 (e : Evidence) :
    review check_ef8e53219b83_38 1 e = positive check_ef8e53219b83_38.mode ↔
    e.scope check_ef8e53219b83_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ef8e53219b83_38 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_ef8e53219b83_38 1 e
set_option maxRecDepth 4096 in
example : tests check_ef8e53219b83_38 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_ef8e53219b83_38 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《福建省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21764d2e0c4c
原文节选
第二十条（节选）　按照国家和本省有关规定，符合下列情形之一的，由县级以上地方人民政府和红十字会给予奖励或者表扬：（一）献血量累计达到一千毫升的个人；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_87af5dab2e76_20 : Rule :=
  ⟨"按照国家和本省有关规定，符合下列情形之一的，由县级以上地方人民政府和红十字会给予奖励或者表扬", .includeItem, ["献血量累计达到一千毫升的个人"]⟩
theorem rule_87af5dab2e76_20 (e : Evidence) :
    review check_87af5dab2e76_20 1 e = positive check_87af5dab2e76_20.mode ↔
    e.scope check_87af5dab2e76_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_87af5dab2e76_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_87af5dab2e76_20 1 e
set_option maxRecDepth 4096 in
example : tests check_87af5dab2e76_20 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_87af5dab2e76_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《福建省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd00fbf54bfd
原文节选
第四十一条（节选）　地震灾害发生后，县级以上地方人民政府抗震救灾指挥机构应当立即组织有关部门和单位查清受灾情况，并采取下列紧急措施：（一）组织地震灾害紧急救援队伍迅速开展救援工作，组织地震灾害救援志愿者和其他民众有序参加抗震救灾活动；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_184ed64d7549_41 : Rule :=
  ⟨"地震灾害发生后，县级以上地方人民政府抗震救灾指挥机构应当立即组织有关部门和单位查清受灾情况，并采取下列紧急措施", .duty, ["组织地震灾害紧急救援队伍迅速开展救援工作，组织地震灾害救援志愿者和其他民众有序参加抗震救灾活动"]⟩
theorem rule_184ed64d7549_41 (e : Evidence) :
    review check_184ed64d7549_41 1 e = positive check_184ed64d7549_41.mode ↔
    e.scope check_184ed64d7549_41.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_184ed64d7549_41 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_184ed64d7549_41 1 e
set_option maxRecDepth 4096 in
example : tests check_184ed64d7549_41 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_184ed64d7549_41 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement

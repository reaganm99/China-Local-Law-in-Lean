import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第二十三条（节选）　有下列情形之一的，经城乡规划审批机关批准，规划组织编制机关可以按照规定的权限和程序，对修建性详细规划进行修改：\（一）因控制性详细规划的修改导致规划无法实施的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7633544400d9_23 : Rule :=
  ⟨"有下列情形之一的，经城乡规划审批机关批准，规划组织编制机关可以按照规定的权限和程序，对修建性详细规划进行修改：", .includeItem, ["因控制性详细规划的修改导致规划无法实施的；"]⟩
theorem rule_7633544400d9_23 (e : Evidence) :
    review check_7633544400d9_23 1 e = positive check_7633544400d9_23.mode ↔
    e.scope check_7633544400d9_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7633544400d9_23 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7633544400d9_23 1 e
set_option maxRecDepth 4096 in
example : tests check_7633544400d9_23 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7633544400d9_23 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山东省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848957607a2
原文节选
第十一条（节选）　基本农田保护区按照下列规定划定：\(一)设区的市人民政府土地行政主管部门会同同级农业行政主管部门，根据土地利用总体规划和省人民政府下达的基本农田保护数量指标，编制本行政区域内的基本农田保护区划定方案，经本级人民政府审定，报省人民政府批准后组织实施；
列举首项与共同条件之按项核对办理规定
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_8b9c7bb76098_11 : Rule :=
  ⟨"基本农田保护区按照下列规定划定：", .standard, ["设区的市人民政府土地行政主管部门会同同级农业行政主管部门，根据土地利用总体规划和省人民政府下达的基本农田保护数量指标，编制本行政区域内的基本农田保护区划定方案，经本级人民政府审定，报省人民政府批准后组织实施；"]⟩
theorem rule_8b9c7bb76098_11 (e : Evidence) :
    review check_8b9c7bb76098_11 1 e = positive check_8b9c7bb76098_11.mode ↔
    e.scope check_8b9c7bb76098_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8b9c7bb76098_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_8b9c7bb76098_11 1 e
set_option maxRecDepth 4096 in
example : tests check_8b9c7bb76098_11 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_8b9c7bb76098_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山东省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848957607a2
原文节选
第十六条（节选）　县(市)或者设区的市人民政府土地行政主管部门上报占用基本农田申请时，应当提交下列资料：\(一)使用基本农田申请报告；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_8b9c7bb76098_16 : Rule :=
  ⟨"县(市)或者设区的市人民政府土地行政主管部门上报占用基本农田申请时，应当提交下列资料：", .duty, ["使用基本农田申请报告；"]⟩
theorem rule_8b9c7bb76098_16 (e : Evidence) :
    review check_8b9c7bb76098_16 1 e = positive check_8b9c7bb76098_16.mode ↔
    e.scope check_8b9c7bb76098_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8b9c7bb76098_16 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_8b9c7bb76098_16 1 e
set_option maxRecDepth 4096 in
example : tests check_8b9c7bb76098_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_8b9c7bb76098_16 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第四条（节选）　纠纷多元化解促进工作应当遵循下列原则:（一）尊重当事人意愿；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_9c7edd3960be_4 : Rule :=
  ⟨"纠纷多元化解促进工作应当遵循下列原则:", .duty, ["尊重当事人意愿；"]⟩
theorem rule_9c7edd3960be_4 (e : Evidence) :
    review check_9c7edd3960be_4 1 e = positive check_9c7edd3960be_4.mode ↔
    e.scope check_9c7edd3960be_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9c7edd3960be_4 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_9c7edd3960be_4 1 e
set_option maxRecDepth 4096 in
example : tests check_9c7edd3960be_4 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_9c7edd3960be_4 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第十八条（节选）　当事人可以依法自主选择下列纠纷化解途径：\（一）和解；
列举首项与共同条件之按项核对可选方式
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_9c7edd3960be_18 : Rule :=
  ⟨"当事人可以依法自主选择下列纠纷化解途径：", .option, ["和解；"]⟩
theorem rule_9c7edd3960be_18 (e : Evidence) :
    review check_9c7edd3960be_18 1 e = positive check_9c7edd3960be_18.mode ↔
    e.scope check_9c7edd3960be_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9c7edd3960be_18 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_9c7edd3960be_18 1 e
set_option maxRecDepth 4096 in
example : tests check_9c7edd3960be_18 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .optionMatch, .optionMatch, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_9c7edd3960be_18 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826542a68da
原文节选
第五条（节选）　凡属于国家确定的招标范围内的工程建设项目，达到下列标准之一的，必须进行招标：（一）施工单项合同估算价在二百万元人民币以上的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6abcebca8cd5_5 : Rule :=
  ⟨"凡属于国家确定的招标范围内的工程建设项目，达到下列标准之一的，必须进行招标：", .includeItem, ["施工单项合同估算价在二百万元人民币以上的；"]⟩
theorem rule_6abcebca8cd5_5 (e : Evidence) :
    review check_6abcebca8cd5_5 1 e = positive check_6abcebca8cd5_5.mode ↔
    e.scope check_6abcebca8cd5_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6abcebca8cd5_5 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6abcebca8cd5_5 1 e
set_option maxRecDepth 4096 in
example : tests check_6abcebca8cd5_5 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6abcebca8cd5_5 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826542a68da
原文节选
第二十条（节选）　投标文件一般包括下列内容：（一）投标函；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6abcebca8cd5_20 : Rule :=
  ⟨"投标文件一般包括下列内容：", .includeItem, ["投标函；"]⟩
theorem rule_6abcebca8cd5_20 (e : Evidence) :
    review check_6abcebca8cd5_20 1 e = positive check_6abcebca8cd5_20.mode ↔
    e.scope check_6abcebca8cd5_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6abcebca8cd5_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6abcebca8cd5_20 1 e
set_option maxRecDepth 4096 in
example : tests check_6abcebca8cd5_20 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6abcebca8cd5_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826542a68da
原文节选
第三十三条（节选）　有下列情形之一的，由评标委员会初审后按废标处理：\（一）投标人的资格、条件不符合国家有关规定和招标文件要求的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6abcebca8cd5_33 : Rule :=
  ⟨"有下列情形之一的，由评标委员会初审后按废标处理：", .includeItem, ["投标人的资格、条件不符合国家有关规定和招标文件要求的；"]⟩
theorem rule_6abcebca8cd5_33 (e : Evidence) :
    review check_6abcebca8cd5_33 1 e = positive check_6abcebca8cd5_33.mode ↔
    e.scope check_6abcebca8cd5_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6abcebca8cd5_33 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6abcebca8cd5_33 1 e
set_option maxRecDepth 4096 in
example : tests check_6abcebca8cd5_33 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6abcebca8cd5_33 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826542a68da
原文节选
第五十二条（节选）　违反本办法规定，有下列行为之一的，由有关行政监督部门依据《中华人民共和国招标投标法》的规定处罚：\（一）依法必须进行招标的项目，招标人或者招标代理机构在开标前泄露标底的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6abcebca8cd5_52 : Rule :=
  ⟨"违反本办法规定，有下列行为之一的，由有关行政监督部门依据《中华人民共和国招标投标法》的规定处罚：", .includeItem, ["依法必须进行招标的项目，招标人或者招标代理机构在开标前泄露标底的；"]⟩
theorem rule_6abcebca8cd5_52 (e : Evidence) :
    review check_6abcebca8cd5_52 1 e = positive check_6abcebca8cd5_52.mode ↔
    e.scope check_6abcebca8cd5_52.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6abcebca8cd5_52 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6abcebca8cd5_52 1 e
set_option maxRecDepth 4096 in
example : tests check_6abcebca8cd5_52 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6abcebca8cd5_52 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山东省循环经济条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c954530a34
原文节选
第二十六条（节选）　新建、改建和扩建下列建设项目，建设单位应当按照再生水利用设施建设规范和标准，配套建设再生水利用设施：\（一）建筑面积超过二万平方米的宾馆、饭店、公寓、综合性服务楼；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_9a5819594652_26 : Rule :=
  ⟨"新建、改建和扩建下列建设项目，建设单位应当按照再生水利用设施建设规范和标准，配套建设再生水利用设施：", .includeItem, ["建筑面积超过二万平方米的宾馆、饭店、公寓、综合性服务楼；"]⟩
theorem rule_9a5819594652_26 (e : Evidence) :
    review check_9a5819594652_26 1 e = positive check_9a5819594652_26.mode ↔
    e.scope check_9a5819594652_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9a5819594652_26 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_9a5819594652_26 1 e
set_option maxRecDepth 4096 in
example : tests check_9a5819594652_26 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_9a5819594652_26 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山东省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca0b67c15
原文节选
第二十七条（节选）　从事下列港口经营活动，应当具有固定的经营场所，具备相应的设施、设备、专业技术人员和管理人员，并符合国家规定的其他经营条件，依法取得港口经营许可证，并办理工商登记：\（一）为船舶提供码头、过驳锚地、浮筒等服务设施；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_4d5da570eeed_27 : Rule :=
  ⟨"从事下列港口经营活动，应当具有固定的经营场所，具备相应的设施、设备、专业技术人员和管理人员，并符合国家规定的其他经营条件，依法取得港口经营许可证，并办理工商登记：", .includeItem, ["为船舶提供码头、过驳锚地、浮筒等服务设施；"]⟩
theorem rule_4d5da570eeed_27 (e : Evidence) :
    review check_4d5da570eeed_27 1 e = positive check_4d5da570eeed_27.mode ↔
    e.scope check_4d5da570eeed_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4d5da570eeed_27 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_4d5da570eeed_27 1 e
set_option maxRecDepth 4096 in
example : tests check_4d5da570eeed_27 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_4d5da570eeed_27 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山东省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca0b67c15
原文节选
第三十三条（节选）　港口经营人不得实施下列行为：\（一）限制船舶代理、货运代理、理货、船舶物料供应等港口配套服务经营人及其交通工具进入港区从事合法经营活动；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_4d5da570eeed_33 : Rule :=
  ⟨"港口经营人不得实施下列行为：", .ban, ["限制船舶代理、货运代理、理货、船舶物料供应等港口配套服务经营人及其交通工具进入港区从事合法经营活动；"]⟩
theorem rule_4d5da570eeed_33 (e : Evidence) :
    review check_4d5da570eeed_33 1 e = positive check_4d5da570eeed_33.mode ↔
    e.scope check_4d5da570eeed_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4d5da570eeed_33 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_4d5da570eeed_33 1 e
set_option maxRecDepth 4096 in
example : tests check_4d5da570eeed_33 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_4d5da570eeed_33 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山东省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca0b67c15
原文节选
第五十一条（节选）　禁止在港口水域从事下列活动：\（一）养殖、种植或者捕捞作业；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_4d5da570eeed_51 : Rule :=
  ⟨"禁止在港口水域从事下列活动：", .ban, ["养殖、种植或者捕捞作业；"]⟩
theorem rule_4d5da570eeed_51 (e : Evidence) :
    review check_4d5da570eeed_51 1 e = positive check_4d5da570eeed_51.mode ↔
    e.scope check_4d5da570eeed_51.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4d5da570eeed_51 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_4d5da570eeed_51 1 e
set_option maxRecDepth 4096 in
example : tests check_4d5da570eeed_51 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_4d5da570eeed_51 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山东省资源综合利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287238c93042
原文节选
第三条（节选）　本条例所称资源综合利用是指：（一）在矿产资源开采过程中对共生、伴生矿进行综合开发和合理利用；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6f95209abc2d_3 : Rule :=
  ⟨"本条例所称资源综合利用是指：", .includeItem, ["在矿产资源开采过程中对共生、伴生矿进行综合开发和合理利用；"]⟩
theorem rule_6f95209abc2d_3 (e : Evidence) :
    review check_6f95209abc2d_3 1 e = positive check_6f95209abc2d_3.mode ↔
    e.scope check_6f95209abc2d_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6f95209abc2d_3 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6f95209abc2d_3 1 e
set_option maxRecDepth 4096 in
example : tests check_6f95209abc2d_3 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6f95209abc2d_3 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山东省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288831823f77
原文节选
第二十二条（节选）　邮政企业及其工作人员不得实施下列行为：\（一）私拆、隐匿、毁弃、盗窃邮件，贪污、冒领用户款项；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e6384622f691_22 : Rule :=
  ⟨"邮政企业及其工作人员不得实施下列行为：", .ban, ["私拆、隐匿、毁弃、盗窃邮件，贪污、冒领用户款项；"]⟩
theorem rule_e6384622f691_22 (e : Evidence) :
    review check_e6384622f691_22 1 e = positive check_e6384622f691_22.mode ↔
    e.scope check_e6384622f691_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e6384622f691_22 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e6384622f691_22 1 e
set_option maxRecDepth 4096 in
example : tests check_e6384622f691_22 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e6384622f691_22 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山东省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288831823f77
原文节选
第二十五条（节选）　任何单位和个人不得实施下列行为：\（一）擅自迁移、污损邮政信筒（箱）、阅报栏、邮政报刊亭、信报箱等邮政设施；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e6384622f691_25 : Rule :=
  ⟨"任何单位和个人不得实施下列行为：", .ban, ["擅自迁移、污损邮政信筒（箱）、阅报栏、邮政报刊亭、信报箱等邮政设施；"]⟩
theorem rule_e6384622f691_25 (e : Evidence) :
    review check_e6384622f691_25 1 e = positive check_e6384622f691_25.mode ↔
    e.scope check_e6384622f691_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e6384622f691_25 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e6384622f691_25 1 e
set_option maxRecDepth 4096 in
example : tests check_e6384622f691_25 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e6384622f691_25 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山东省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288831823f77
原文节选
第三十条（节选）　任何单位和个人不得实施下列行为：\（一）未取得经营资格批准文件从事邮政专营和快件寄递业务、集邮票品经营业务；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e6384622f691_30 : Rule :=
  ⟨"任何单位和个人不得实施下列行为：", .ban, ["未取得经营资格批准文件从事邮政专营和快件寄递业务、集邮票品经营业务；"]⟩
theorem rule_e6384622f691_30 (e : Evidence) :
    review check_e6384622f691_30 1 e = positive check_e6384622f691_30.mode ↔
    e.scope check_e6384622f691_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e6384622f691_30 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e6384622f691_30 1 e
set_option maxRecDepth 4096 in
example : tests check_e6384622f691_30 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e6384622f691_30 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山东省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288831823f77
原文节选
第三十七条（节选）　违反本条例第三十条规定的，按照下列规定予以处罚：\（一）未取得经营资格批准文件或者未经邮政企业委托从事邮政专营业务、快件寄递业务和集邮票品经营业务的，由邮政管理部门和工商行政管理部门按照各自的职责责令限期改正，有违法所得的，没收违法所得，并可处以一万元以上三万元以下罚款。
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e6384622f691_37 : Rule :=
  ⟨"违反本条例第三十条规定的，按照下列规定予以处罚：", .includeItem, ["未取得经营资格批准文件或者未经邮政企业委托从事邮政专营业务、快件寄递业务和集邮票品经营业务的，由邮政管理部门和工商行政管理部门按照各自的职责责令限期改正，有违法所得的，没收违法所得，并可处以一万元以上三万元以下罚款。"]⟩
theorem rule_e6384622f691_37 (e : Evidence) :
    review check_e6384622f691_37 1 e = positive check_e6384622f691_37.mode ↔
    e.scope check_e6384622f691_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e6384622f691_37 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e6384622f691_37 1 e
set_option maxRecDepth 4096 in
example : tests check_e6384622f691_37 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e6384622f691_37 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c79d430877
原文节选
第三条（节选）　本条例所称非物质文化遗产，是指各族人民世代相传并视为其文化遗产组成部分的各种传统文化表现形式，以及与传统文化表现形式相关的实物和场所，包括：\（一）传统口头文学以及作为其载体的语言；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_362e5db5185c_3 : Rule :=
  ⟨"本条例所称非物质文化遗产，是指各族人民世代相传并视为其文化遗产组成部分的各种传统文化表现形式，以及与传统文化表现形式相关的实物和场所，包括：", .includeItem, ["传统口头文学以及作为其载体的语言；"]⟩
theorem rule_362e5db5185c_3 (e : Evidence) :
    review check_362e5db5185c_3 1 e = positive check_362e5db5185c_3.mode ↔
    e.scope check_362e5db5185c_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_362e5db5185c_3 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_362e5db5185c_3 1 e
set_option maxRecDepth 4096 in
example : tests check_362e5db5185c_3 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_362e5db5185c_3 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c79d430877
原文节选
第二十四条（节选）　非物质文化遗产代表性项目保护单位应当履行下列职责：\（一）制定、实施项目保护规划，并按照规定报告规划实施情况；
列举首项与共同条件之按项核对明列职责
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_362e5db5185c_24 : Rule :=
  ⟨"非物质文化遗产代表性项目保护单位应当履行下列职责：", .role, ["制定、实施项目保护规划，并按照规定报告规划实施情况；"]⟩
theorem rule_362e5db5185c_24 (e : Evidence) :
    review check_362e5db5185c_24 1 e = positive check_362e5db5185c_24.mode ↔
    e.scope check_362e5db5185c_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_362e5db5185c_24 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_362e5db5185c_24 1 e
set_option maxRecDepth 4096 in
example : tests check_362e5db5185c_24 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_362e5db5185c_24 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c79d430877
原文节选
第二十六条（节选）　县级以上人民政府文化主管部门，可以采取下列措施，支持非物质文化遗产代表性项目的代表性传承人开展传承、传播活动：\（一）提供必要的传承场所；
列举首项与共同条件之按项核对可选方式
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_362e5db5185c_26 : Rule :=
  ⟨"县级以上人民政府文化主管部门，可以采取下列措施，支持非物质文化遗产代表性项目的代表性传承人开展传承、传播活动：", .option, ["提供必要的传承场所；"]⟩
theorem rule_362e5db5185c_26 (e : Evidence) :
    review check_362e5db5185c_26 1 e = positive check_362e5db5185c_26.mode ↔
    e.scope check_362e5db5185c_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_362e5db5185c_26 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_362e5db5185c_26 1 e
set_option maxRecDepth 4096 in
example : tests check_362e5db5185c_26 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .optionMatch, .optionMatch, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_362e5db5185c_26 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c79d430877
原文节选
第二十八条（节选）　非物质文化遗产代表性项目的代表性传承人应当履行下列义务：\（一）保护、保存非物质文化遗产知识、技艺和有关实物、资料；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_362e5db5185c_28 : Rule :=
  ⟨"非物质文化遗产代表性项目的代表性传承人应当履行下列义务：", .duty, ["保护、保存非物质文化遗产知识、技艺和有关实物、资料；"]⟩
theorem rule_362e5db5185c_28 (e : Evidence) :
    review check_362e5db5185c_28 1 e = positive check_362e5db5185c_28.mode ↔
    e.scope check_362e5db5185c_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_362e5db5185c_28 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_362e5db5185c_28 1 e
set_option maxRecDepth 4096 in
example : tests check_362e5db5185c_28 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_362e5db5185c_28 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement

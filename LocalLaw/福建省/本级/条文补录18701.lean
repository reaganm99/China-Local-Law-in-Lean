import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《福建省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878aa143642
原文节选
第二十条（节选）　专业技术人员违反本条例，有下列行为之一的，所在单位可根据不同情节，分别给予通报批评、不予报销学习费用或责令退还学习费用、缓聘或解聘其专业技术职务等处理。（一）不服从本单位继续教育学习安排的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_60835743f05b_20 : Rule :=
  ⟨"专业技术人员违反本条例，有下列行为之一的，所在单位可根据不同情节，分别给予通报批评、不予报销学习费用或责令退还学习费用、缓聘或解聘其专业技术职务等处理。", .includeItem, ["不服从本单位继续教育学习安排的；"]⟩
theorem rule_60835743f05b_20 (e : Evidence) :
    review check_60835743f05b_20 1 e = positive check_60835743f05b_20.mode ↔
    e.scope check_60835743f05b_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_60835743f05b_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_60835743f05b_20 1 e
set_option maxRecDepth 4096 in
example : tests check_60835743f05b_20 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_60835743f05b_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《福建省人民代表大会常务委员会关于加强对法律法规执行情况检查监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f97d7e3a39
原文节选
第十五条（节选）　被检查的本级人民政府及其部门、人民法院、人民检察院及其有关人员有下列情形之一的，省人大常委会应当责成其限期改正，并可以建议有关机关对有关责任人员给予批评或者行政处分，情节严重的，省人大常委会可以对由人大选举的人员依法提出罢免案，对由其任命的人员依法撤销职务。（一）干扰、阻碍执法检查监督正常进行的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7567bd1001b7_15 : Rule :=
  ⟨"被检查的本级人民政府及其部门、人民法院、人民检察院及其有关人员有下列情形之一的，省人大常委会应当责成其限期改正，并可以建议有关机关对有关责任人员给予批评或者行政处分，情节严重的，省人大常委会可以对由人大选举的人员依法提出罢免案，对由其任命的人员依法撤销职务。", .includeItem, ["干扰、阻碍执法检查监督正常进行的；"]⟩
theorem rule_7567bd1001b7_15 (e : Evidence) :
    review check_7567bd1001b7_15 1 e = positive check_7567bd1001b7_15.mode ↔
    e.scope check_7567bd1001b7_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7567bd1001b7_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7567bd1001b7_15 1 e
set_option maxRecDepth 4096 in
example : tests check_7567bd1001b7_15 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7567bd1001b7_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《福建省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe971d3fc4
原文节选
第二十四条（节选）　有下列行为之一的，由县级以上农业行政主管部门责令其如数退还非法收取的款物，情节严重的，对单位负责人和直接责任人处以五百元到二千元罚款。（一）强制或变相强制农民集资、捐资的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0e82387f850e_24 : Rule :=
  ⟨"有下列行为之一的，由县级以上农业行政主管部门责令其如数退还非法收取的款物，情节严重的，对单位负责人和直接责任人处以五百元到二千元罚款。", .includeItem, ["强制或变相强制农民集资、捐资的；"]⟩
theorem rule_0e82387f850e_24 (e : Evidence) :
    review check_0e82387f850e_24 1 e = positive check_0e82387f850e_24.mode ↔
    e.scope check_0e82387f850e_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0e82387f850e_24 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0e82387f850e_24 1 e
set_option maxRecDepth 4096 in
example : tests check_0e82387f850e_24 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0e82387f850e_24 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《福建省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df70e8c2e4e24
原文节选
第四条（节选）　下列事项应当提请本级人大常委会审议，并由人大常委会作出相应的决议或者决定：（一）保证宪法、法律、法规和上级人大及其常委会以及本级人民代表大会的决议、决定得到遵守和执行的重大措施；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_08c489470381_4 : Rule :=
  ⟨"下列事项应当提请本级人大常委会审议，并由人大常委会作出相应的决议或者决定：", .includeItem, ["保证宪法、法律、法规和上级人大及其常委会以及本级人民代表大会的决议、决定得到遵守和执行的重大措施；"]⟩
theorem rule_08c489470381_4 (e : Evidence) :
    review check_08c489470381_4 1 e = positive check_08c489470381_4.mode ↔
    e.scope check_08c489470381_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_08c489470381_4 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_08c489470381_4 1 e
set_option maxRecDepth 4096 in
example : tests check_08c489470381_4 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_08c489470381_4 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《福建省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df70e8c2e4e24
原文节选
第九条（节选）　提请人大常委会审议的重大事项的议案、报告，一般包括以下主要内容：\（一）基本情况和需要解决的问题；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_08c489470381_9 : Rule :=
  ⟨"提请人大常委会审议的重大事项的议案、报告，一般包括以下主要内容：", .includeItem, ["基本情况和需要解决的问题；"]⟩
theorem rule_08c489470381_9 (e : Evidence) :
    review check_08c489470381_9 1 e = positive check_08c489470381_9.mode ↔
    e.scope check_08c489470381_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_08c489470381_9 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_08c489470381_9 1 e
set_option maxRecDepth 4096 in
example : tests check_08c489470381_9 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_08c489470381_9 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《福建省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bc29707841
原文节选
第十八条（节选）　生产、使用、贮存、运输、回收、处置、排放有毒有害物质的单位和个人，应当采取下列措施，防止有毒有害物质渗漏、流失、扬散，避免土壤受到污染：（一）优先采用易回收、易拆解、易降解、无毒无害或者低毒低害的材料以及先进的技术、工艺和设备；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6460a94dc013_18 : Rule :=
  ⟨"生产、使用、贮存、运输、回收、处置、排放有毒有害物质的单位和个人，应当采取下列措施，防止有毒有害物质渗漏、流失、扬散，避免土壤受到污染：", .duty, ["优先采用易回收、易拆解、易降解、无毒无害或者低毒低害的材料以及先进的技术、工艺和设备；"]⟩
theorem rule_6460a94dc013_18 (e : Evidence) :
    review check_6460a94dc013_18 1 e = positive check_6460a94dc013_18.mode ↔
    e.scope check_6460a94dc013_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6460a94dc013_18 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6460a94dc013_18 1 e
set_option maxRecDepth 4096 in
example : tests check_6460a94dc013_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6460a94dc013_18 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《福建省森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016998f59978689a
原文节选
第八条（节选）　有下列成绩之一的单位和个人，由县级以上人民政府或其主管部门给予物质或精神奖励。（一）认真贯彻有关自然资源保护的法律、法规和政策，在保护区管理工作中取得显著成绩的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_8c2a5e439b99_8 : Rule :=
  ⟨"有下列成绩之一的单位和个人，由县级以上人民政府或其主管部门给予物质或精神奖励。", .includeItem, ["认真贯彻有关自然资源保护的法律、法规和政策，在保护区管理工作中取得显著成绩的；"]⟩
theorem rule_8c2a5e439b99_8 (e : Evidence) :
    review check_8c2a5e439b99_8 1 e = positive check_8c2a5e439b99_8.mode ↔
    e.scope check_8c2a5e439b99_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8c2a5e439b99_8 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_8c2a5e439b99_8 1 e
set_option maxRecDepth 4096 in
example : tests check_8c2a5e439b99_8 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_8c2a5e439b99_8 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《福建省森林条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0b0e403be8
原文节选
第十一条（节选）　国有单位经营集体拨交的林地，应当按下列规定支付林地使用费:\（一）用材林（不含竹林）一个轮伐期的林地使用费不得低于省人民政府规定的林价款的百分之二十；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_16e65e9f344c_11 : Rule :=
  ⟨"国有单位经营集体拨交的林地，应当按下列规定支付林地使用费:", .includeItem, ["用材林（不含竹林）一个轮伐期的林地使用费不得低于省人民政府规定的林价款的百分之二十；"]⟩
theorem rule_16e65e9f344c_11 (e : Evidence) :
    review check_16e65e9f344c_11 1 e = positive check_16e65e9f344c_11.mode ↔
    e.scope check_16e65e9f344c_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_16e65e9f344c_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_16e65e9f344c_11 1 e
set_option maxRecDepth 4096 in
example : tests check_16e65e9f344c_11 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_16e65e9f344c_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《福建省森林条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0b0e403be8
原文节选
第四十二条（节选）　有下列行为之一的，没收木材或者木材价款，并处没收木材价款百分之十至百分之三十的罚款:\（一）收购、销售的木材没有林木采伐许可证或者无合法来源证明的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_16e65e9f344c_42 : Rule :=
  ⟨"有下列行为之一的，没收木材或者木材价款，并处没收木材价款百分之十至百分之三十的罚款:", .includeItem, ["收购、销售的木材没有林木采伐许可证或者无合法来源证明的；"]⟩
theorem rule_16e65e9f344c_42 (e : Evidence) :
    review check_16e65e9f344c_42 1 e = positive check_16e65e9f344c_42.mode ↔
    e.scope check_16e65e9f344c_42.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_16e65e9f344c_42 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_16e65e9f344c_42 1 e
set_option maxRecDepth 4096 in
example : tests check_16e65e9f344c_42 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_16e65e9f344c_42 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《福建省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190256e7de652ff
原文节选
第十九条（节选）　核心保护区禁止人为活动，但下列活动除外：（一）管护巡护、保护执法、调查监测、防灾减灾救灾、应急救援等活动以及相关必要设施的修筑；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_3111ea86d4ef_19 : Rule :=
  ⟨"核心保护区禁止人为活动，但下列活动除外：", .includeItem, ["管护巡护、保护执法、调查监测、防灾减灾救灾、应急救援等活动以及相关必要设施的修筑；"]⟩
theorem rule_3111ea86d4ef_19 (e : Evidence) :
    review check_3111ea86d4ef_19 1 e = positive check_3111ea86d4ef_19.mode ↔
    e.scope check_3111ea86d4ef_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3111ea86d4ef_19 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_3111ea86d4ef_19 1 e
set_option maxRecDepth 4096 in
example : tests check_3111ea86d4ef_19 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_3111ea86d4ef_19 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《福建省特种行业和公共场所治安管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c3fa0410ed6
原文节选
第六条（节选）　经营旅馆业，应当遵守下列规定：\（一）执行住宿登记制度，五十个床位以上以及其他有条件的旅馆应当建立旅馆业治安管理信息系统；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c4cdc9040c4a_6 : Rule :=
  ⟨"经营旅馆业，应当遵守下列规定：", .duty, ["执行住宿登记制度，五十个床位以上以及其他有条件的旅馆应当建立旅馆业治安管理信息系统；"]⟩
theorem rule_c4cdc9040c4a_6 (e : Evidence) :
    review check_c4cdc9040c4a_6 1 e = positive check_c4cdc9040c4a_6.mode ↔
    e.scope check_c4cdc9040c4a_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c4cdc9040c4a_6 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c4cdc9040c4a_6 1 e
set_option maxRecDepth 4096 in
example : tests check_c4cdc9040c4a_6 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c4cdc9040c4a_6 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《福建省特种行业和公共场所治安管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c3fa0410ed6
原文节选
第七条（节选）　经营印章刻制业，应当遵守下列规定：\（一）未经许可不得承接公章刻制业务；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c4cdc9040c4a_7 : Rule :=
  ⟨"经营印章刻制业，应当遵守下列规定：", .includeItem, ["未经许可不得承接公章刻制业务；"]⟩
theorem rule_c4cdc9040c4a_7 (e : Evidence) :
    review check_c4cdc9040c4a_7 1 e = positive check_c4cdc9040c4a_7.mode ↔
    e.scope check_c4cdc9040c4a_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c4cdc9040c4a_7 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c4cdc9040c4a_7 1 e
set_option maxRecDepth 4096 in
example : tests check_c4cdc9040c4a_7 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c4cdc9040c4a_7 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《福建省特种行业和公共场所治安管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c3fa0410ed6
原文节选
第八条（节选）　经营旧货交易、废旧金属收购、典当、拍卖业，应当遵守下列规定：\（一）执行收购、寄售、典当和拍卖验证、登记制度；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c4cdc9040c4a_8 : Rule :=
  ⟨"经营旧货交易、废旧金属收购、典当、拍卖业，应当遵守下列规定：", .duty, ["执行收购、寄售、典当和拍卖验证、登记制度；"]⟩
theorem rule_c4cdc9040c4a_8 (e : Evidence) :
    review check_c4cdc9040c4a_8 1 e = positive check_c4cdc9040c4a_8.mode ↔
    e.scope check_c4cdc9040c4a_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c4cdc9040c4a_8 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c4cdc9040c4a_8 1 e
set_option maxRecDepth 4096 in
example : tests check_c4cdc9040c4a_8 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c4cdc9040c4a_8 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《福建省特种行业和公共场所治安管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c3fa0410ed6
原文节选
第九条（节选）　经营机动车维修业，应当遵守下列规定：\（一）更换发动机或者车身（架）、改装车型，应当查验公安交通管理部门出具的机动车变更、改装证明，并执行验证、登记制度；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c4cdc9040c4a_9 : Rule :=
  ⟨"经营机动车维修业，应当遵守下列规定：", .duty, ["更换发动机或者车身（架）、改装车型，应当查验公安交通管理部门出具的机动车变更、改装证明，并执行验证、登记制度；"]⟩
theorem rule_c4cdc9040c4a_9 (e : Evidence) :
    review check_c4cdc9040c4a_9 1 e = positive check_c4cdc9040c4a_9.mode ↔
    e.scope check_c4cdc9040c4a_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c4cdc9040c4a_9 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c4cdc9040c4a_9 1 e
set_option maxRecDepth 4096 in
example : tests check_c4cdc9040c4a_9 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c4cdc9040c4a_9 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《福建省特种行业和公共场所治安管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c3fa0410ed6
原文节选
第十一条（节选）　经营娱乐、按摩场所，应当遵守下列规定：\（一）设置的包间、按摩操作间应当安装展现室内整体环境的透明门窗；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c4cdc9040c4a_11 : Rule :=
  ⟨"经营娱乐、按摩场所，应当遵守下列规定：", .duty, ["设置的包间、按摩操作间应当安装展现室内整体环境的透明门窗；"]⟩
theorem rule_c4cdc9040c4a_11 (e : Evidence) :
    review check_c4cdc9040c4a_11 1 e = positive check_c4cdc9040c4a_11.mode ↔
    e.scope check_c4cdc9040c4a_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c4cdc9040c4a_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c4cdc9040c4a_11 1 e
set_option maxRecDepth 4096 in
example : tests check_c4cdc9040c4a_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c4cdc9040c4a_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《福建省特种行业和公共场所治安管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c3fa0410ed6
原文节选
第二十条（节选）　公安机关的治安管理职责：\（一）监督治安责任人建立治安安全制度、落实治安安全措施；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c4cdc9040c4a_20 : Rule :=
  ⟨"公安机关的治安管理职责：", .includeItem, ["监督治安责任人建立治安安全制度、落实治安安全措施；"]⟩
theorem rule_c4cdc9040c4a_20 (e : Evidence) :
    review check_c4cdc9040c4a_20 1 e = positive check_c4cdc9040c4a_20.mode ↔
    e.scope check_c4cdc9040c4a_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c4cdc9040c4a_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c4cdc9040c4a_20 1 e
set_option maxRecDepth 4096 in
example : tests check_c4cdc9040c4a_20 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c4cdc9040c4a_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《福建省特种行业和公共场所治安管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c3fa0410ed6
原文节选
第二十二条（节选）　公安民警在特种行业、公共场所治安管理中，应当文明执法、公正执法，禁止有下列行为：\（一）参与特种行业、公共场所的经营活动或者利用职务便利谋取个人利益；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c4cdc9040c4a_22 : Rule :=
  ⟨"公安民警在特种行业、公共场所治安管理中，应当文明执法、公正执法，禁止有下列行为：", .includeItem, ["参与特种行业、公共场所的经营活动或者利用职务便利谋取个人利益；"]⟩
theorem rule_c4cdc9040c4a_22 (e : Evidence) :
    review check_c4cdc9040c4a_22 1 e = positive check_c4cdc9040c4a_22.mode ↔
    e.scope check_c4cdc9040c4a_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c4cdc9040c4a_22 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c4cdc9040c4a_22 1 e
set_option maxRecDepth 4096 in
example : tests check_c4cdc9040c4a_22 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c4cdc9040c4a_22 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement

import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第二十一条（节选）　自贸试验区采取下列措施，推动区内商事登记便利化：（一）实施商事登记确认制度，登记机关对申请人提交的登记材料实行形式审查，审查通过后即时予以登记确认，核发营业执照；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_3add263d9e0c_21 : Rule :=
  ⟨"自贸试验区采取下列措施，推动区内商事登记便利化", .includeItem, ["实施商事登记确认制度，登记机关对申请人提交的登记材料实行形式审查，审查通过后即时予以登记确认，核发营业执照"]⟩
theorem rule_3add263d9e0c_21 (e : Evidence) :
    review check_3add263d9e0c_21 1 e = positive check_3add263d9e0c_21.mode ↔
    e.scope check_3add263d9e0c_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3add263d9e0c_21 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_3add263d9e0c_21 1 e
set_option maxRecDepth 4096 in
example : tests check_3add263d9e0c_21 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_3add263d9e0c_21 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《中国（江苏）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
原文节选
第五十二条（节选）　在自贸试验区内采取下列外汇管理措施，提升跨境贸易投资便利化水平：（一）研究开展合格境内投资企业（QDIE）政策试点；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_3add263d9e0c_52 : Rule :=
  ⟨"在自贸试验区内采取下列外汇管理措施，提升跨境贸易投资便利化水平", .includeItem, ["研究开展合格境内投资企业（QDIE）政策试点"]⟩
theorem rule_3add263d9e0c_52 (e : Evidence) :
    review check_3add263d9e0c_52 1 e = positive check_3add263d9e0c_52.mode ↔
    e.scope check_3add263d9e0c_52.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3add263d9e0c_52 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_3add263d9e0c_52 1 e
set_option maxRecDepth 4096 in
example : tests check_3add263d9e0c_52 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_3add263d9e0c_52 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文节选
第十六条（节选）　人民检察院负责下列信访事项：（一）对人民检察院处理决定不服的申诉；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b6b5b679d27a_16 : Rule :=
  ⟨"人民检察院负责下列信访事项", .includeItem, ["对人民检察院处理决定不服的申诉"]⟩
theorem rule_b6b5b679d27a_16 (e : Evidence) :
    review check_b6b5b679d27a_16 1 e = positive check_b6b5b679d27a_16.mode ↔
    e.scope check_b6b5b679d27a_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b6b5b679d27a_16 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b6b5b679d27a_16 1 e
set_option maxRecDepth 4096 in
example : tests check_b6b5b679d27a_16 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b6b5b679d27a_16 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第三十三条（节选）　下列人员应当准予行使选举权利：（一）被判处有期徒刑、拘役、管制而没有附加剥夺政治权利的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_85a0262c198f_33 : Rule :=
  ⟨"下列人员应当准予行使选举权利", .includeItem, ["被判处有期徒刑、拘役、管制而没有附加剥夺政治权利的"]⟩
theorem rule_85a0262c198f_33 (e : Evidence) :
    review check_85a0262c198f_33 1 e = positive check_85a0262c198f_33.mode ↔
    e.scope check_85a0262c198f_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_85a0262c198f_33 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_85a0262c198f_33 1 e
set_option maxRecDepth 4096 in
example : tests check_85a0262c198f_33 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_85a0262c198f_33 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《江苏省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb8c5393907
原文节选
第二十八条（节选）　禁止任何单位或者个人从事下列活动：（一）在取水口、沉淀池、贮水池保护范围内设置排污管道和有毒有害场所；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_447d787a3cf1_28 : Rule :=
  ⟨"禁止任何单位或者个人从事下列活动", .ban, ["在取水口、沉淀池、贮水池保护范围内设置排污管道和有毒有害场所"]⟩
theorem rule_447d787a3cf1_28 (e : Evidence) :
    review check_447d787a3cf1_28 1 e = positive check_447d787a3cf1_28.mode ↔
    e.scope check_447d787a3cf1_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_447d787a3cf1_28 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_447d787a3cf1_28 1 e
set_option maxRecDepth 4096 in
example : tests check_447d787a3cf1_28 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_447d787a3cf1_28 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文节选
第六十三条（节选）　宗教活动场所违反本条例规定，有下列行为之一的，由宗教事务部门责令改正；情节较重的，责令撤换直接负责的主管人员；情节严重的，责令撤换主要负责人，停止日常活动，限期整改；拒不整改的，依法吊销其登记证书；有违法所得、非法财物的，予以没收；构成犯罪的，依法追究刑事责任：（一）管理组织无故未按期换届的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_35d9f85b351c_63 : Rule :=
  ⟨"宗教活动场所违反本条例规定，有下列行为之一的，由宗教事务部门责令改正；情节较重的，责令撤换直接负责的主管人员；情节严重的，责令撤换主要负责人，停止日常活动，限期整改；拒不整改的，依法吊销其登记证书；有违法所得、非法财物的，予以没收；构成犯罪的，依法追究刑事责任", .includeItem, ["管理组织无故未按期换届的"]⟩
theorem rule_35d9f85b351c_63 (e : Evidence) :
    review check_35d9f85b351c_63 1 e = positive check_35d9f85b351c_63.mode ↔
    e.scope check_35d9f85b351c_63.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_35d9f85b351c_63 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_35d9f85b351c_63 1 e
set_option maxRecDepth 4096 in
example : tests check_35d9f85b351c_63 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_35d9f85b351c_63 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《江苏省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2655b8450a40
原文节选
第二十三条（节选）　在下列场所周边距离十米至三百米内，未经省人民政府批准，不得举行集会、游行、示威：（一）国宾下榻处；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_222e627e9f62_23 : Rule :=
  ⟨"在下列场所周边距离十米至三百米内，未经省人民政府批准，不得举行集会、游行、示威", .includeItem, ["国宾下榻处"]⟩
theorem rule_222e627e9f62_23 (e : Evidence) :
    review check_222e627e9f62_23 1 e = positive check_222e627e9f62_23.mode ↔
    e.scope check_222e627e9f62_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_222e627e9f62_23 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_222e627e9f62_23 1 e
set_option maxRecDepth 4096 in
example : tests check_222e627e9f62_23 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_222e627e9f62_23 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文节选
第十一条（节选）　属于依法必须进行招标的项目，有下列情形之一的，经依法认定，可以不进行招标：（一）涉及国家安全和国家秘密；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_1f012bf1d8d5_11 : Rule :=
  ⟨"属于依法必须进行招标的项目，有下列情形之一的，经依法认定，可以不进行招标", .includeItem, ["涉及国家安全和国家秘密"]⟩
theorem rule_1f012bf1d8d5_11 (e : Evidence) :
    review check_1f012bf1d8d5_11 1 e = positive check_1f012bf1d8d5_11.mode ↔
    e.scope check_1f012bf1d8d5_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1f012bf1d8d5_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_1f012bf1d8d5_11 1 e
set_option maxRecDepth 4096 in
example : tests check_1f012bf1d8d5_11 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_1f012bf1d8d5_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《江苏省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cb3346fd8
原文节选
第十条（节选）　用于水上长途客运、长途旅游的船舶和公路渡口的渡船，应当具备下列治安安全条件：（一）配备应急照明装置，设置紧急疏散指示标志，在醒目位置张贴安全须知；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0ff3dfd51d73_10 : Rule :=
  ⟨"用于水上长途客运、长途旅游的船舶和公路渡口的渡船，应当具备下列治安安全条件", .duty, ["配备应急照明装置，设置紧急疏散指示标志，在醒目位置张贴安全须知"]⟩
theorem rule_0ff3dfd51d73_10 (e : Evidence) :
    review check_0ff3dfd51d73_10 1 e = positive check_0ff3dfd51d73_10.mode ↔
    e.scope check_0ff3dfd51d73_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0ff3dfd51d73_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0ff3dfd51d73_10 1 e
set_option maxRecDepth 4096 in
example : tests check_0ff3dfd51d73_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0ff3dfd51d73_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《江苏省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cb3346fd8
原文节选
第十一条（节选）　水域游览、游乐场所应当具备下列治安安全条件：（一）出入口通道分开设置，营业时间保持畅通，并配备应急照明装置；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0ff3dfd51d73_11 : Rule :=
  ⟨"水域游览、游乐场所应当具备下列治安安全条件", .duty, ["出入口通道分开设置，营业时间保持畅通，并配备应急照明装置"]⟩
theorem rule_0ff3dfd51d73_11 (e : Evidence) :
    review check_0ff3dfd51d73_11 1 e = positive check_0ff3dfd51d73_11.mode ↔
    e.scope check_0ff3dfd51d73_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0ff3dfd51d73_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0ff3dfd51d73_11 1 e
set_option maxRecDepth 4096 in
example : tests check_0ff3dfd51d73_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0ff3dfd51d73_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《江苏省水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bb08f01441a3
原文节选
第三十五条（节选）　禁止在水库生态保护带内从事下列活动：（一）设置除生活污水集中处理设施以外的其他排污口；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d62f180aa3a4_35 : Rule :=
  ⟨"禁止在水库生态保护带内从事下列活动", .ban, ["设置除生活污水集中处理设施以外的其他排污口"]⟩
theorem rule_d62f180aa3a4_35 (e : Evidence) :
    review check_d62f180aa3a4_35 1 e = positive check_d62f180aa3a4_35.mode ↔
    e.scope check_d62f180aa3a4_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d62f180aa3a4_35 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d62f180aa3a4_35 1 e
set_option maxRecDepth 4096 in
example : tests check_d62f180aa3a4_35 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d62f180aa3a4_35 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《江苏省水文条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e84a144d9
原文节选
第三十条（节选）　禁止在水文监测环境保护范围内从事下列活动：（一）种植高秆作物，堆放砂石、煤炭等物料，修建建筑物、构筑物，停靠船只；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_ea3356327426_30 : Rule :=
  ⟨"禁止在水文监测环境保护范围内从事下列活动", .ban, ["种植高秆作物，堆放砂石、煤炭等物料，修建建筑物、构筑物，停靠船只"]⟩
theorem rule_ea3356327426_30 (e : Evidence) :
    review check_ea3356327426_30 1 e = positive check_ea3356327426_30.mode ↔
    e.scope check_ea3356327426_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ea3356327426_30 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_ea3356327426_30 1 e
set_option maxRecDepth 4096 in
example : tests check_ea3356327426_30 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_ea3356327426_30 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《江苏省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbd183d1626
原文节选
第二十七条（节选）　在河道管理范围内禁止下列活动：（一）倾倒、排放、堆放、填埋矿渣、石渣、煤灰、泥土、泥浆、垃圾等废弃物；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_8acff79b0580_27 : Rule :=
  ⟨"在河道管理范围内禁止下列活动", .ban, ["倾倒、排放、堆放、填埋矿渣、石渣、煤灰、泥土、泥浆、垃圾等废弃物"]⟩
theorem rule_8acff79b0580_27 (e : Evidence) :
    review check_8acff79b0580_27 1 e = positive check_8acff79b0580_27.mode ↔
    e.scope check_8acff79b0580_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8acff79b0580_27 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_8acff79b0580_27 1 e
set_option maxRecDepth 4096 in
example : tests check_8acff79b0580_27 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_8acff79b0580_27 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《江苏省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb249bb38d0
原文节选
第十七条（节选）　下列重点海域，禁止设置排污口、排放污染物、开采海砂，并严格控制其他严重影响海洋生态环境的活动：（一）自然保护地、海珍品保护区；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_aed9ba28e3b9_17 : Rule :=
  ⟨"下列重点海域，禁止设置排污口、排放污染物、开采海砂，并严格控制其他严重影响海洋生态环境的活动", .includeItem, ["自然保护地、海珍品保护区"]⟩
theorem rule_aed9ba28e3b9_17 (e : Evidence) :
    review check_aed9ba28e3b9_17 1 e = positive check_aed9ba28e3b9_17.mode ↔
    e.scope check_aed9ba28e3b9_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_aed9ba28e3b9_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_aed9ba28e3b9_17 1 e
set_option maxRecDepth 4096 in
example : tests check_aed9ba28e3b9_17 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_aed9ba28e3b9_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第十条（节选）　乡镇人民政府、街道办事处应当履行下列消防工作职责：（一）加强消防安全组织建设，建立健全消防安全制度，监督、检查本地区消防安全状况，落实消防安全措施；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_01a9c73ee46d_10 : Rule :=
  ⟨"乡镇人民政府、街道办事处应当履行下列消防工作职责", .duty, ["加强消防安全组织建设，建立健全消防安全制度，监督、检查本地区消防安全状况，落实消防安全措施"]⟩
theorem rule_01a9c73ee46d_10 (e : Evidence) :
    review check_01a9c73ee46d_10 1 e = positive check_01a9c73ee46d_10.mode ↔
    e.scope check_01a9c73ee46d_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_01a9c73ee46d_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_01a9c73ee46d_10 1 e
set_option maxRecDepth 4096 in
example : tests check_01a9c73ee46d_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_01a9c73ee46d_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《江苏省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb1bc36f505e
原文节选
第七十七条（节选）　发生下列危及房屋安全情形之一，需要立即对住宅物业共用部分、共用设施设备进行应急维修、更新和改造的，业主大会或者业主委员会可以申请使用建筑物及其附属设施的维修资金，提出应急处置方案，经住宅专项维修资金代管部门复核后进行应急处置：（一）屋面防水损坏造成渗漏的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_4ba1afce5484_77 : Rule :=
  ⟨"发生下列危及房屋安全情形之一，需要立即对住宅物业共用部分、共用设施设备进行应急维修、更新和改造的，业主大会或者业主委员会可以申请使用建筑物及其附属设施的维修资金，提出应急处置方案，经住宅专项维修资金代管部门复核后进行应急处置", .includeItem, ["屋面防水损坏造成渗漏的"]⟩
theorem rule_4ba1afce5484_77 (e : Evidence) :
    review check_4ba1afce5484_77 1 e = positive check_4ba1afce5484_77.mode ↔
    e.scope check_4ba1afce5484_77.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4ba1afce5484_77 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_4ba1afce5484_77 1 e
set_option maxRecDepth 4096 in
example : tests check_4ba1afce5484_77 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_4ba1afce5484_77 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《江苏省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06ba78e1b1563
原文节选
第五十一条（节选）　排污单位应当采取有效措施防治环境污染，依法落实下列生态环境保护主体责任：（一）建立污染防治责任制度，明确责任机构或者人员、责任范围和考核要求等；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_494db03361b4_51 : Rule :=
  ⟨"排污单位应当采取有效措施防治环境污染，依法落实下列生态环境保护主体责任", .duty, ["建立污染防治责任制度，明确责任机构或者人员、责任范围和考核要求等"]⟩
theorem rule_494db03361b4_51 (e : Evidence) :
    review check_494db03361b4_51 1 e = positive check_494db03361b4_51.mode ↔
    e.scope check_494db03361b4_51.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_494db03361b4_51 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_494db03361b4_51 1 e
set_option maxRecDepth 4096 in
example : tests check_494db03361b4_51 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_494db03361b4_51 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《江苏省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b0cdeb1d01687
原文节选
第四条（节选）　社会治安综合治理的基本任务是：（一）依法打击各种犯罪活动，严惩严重危害社会治安的犯罪分子；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_04dab6aed38c_4 : Rule :=
  ⟨"社会治安综合治理的基本任务是", .includeItem, ["依法打击各种犯罪活动，严惩严重危害社会治安的犯罪分子"]⟩
theorem rule_04dab6aed38c_4 (e : Evidence) :
    review check_04dab6aed38c_4 1 e = positive check_04dab6aed38c_4.mode ↔
    e.scope check_04dab6aed38c_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_04dab6aed38c_4 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_04dab6aed38c_4 1 e
set_option maxRecDepth 4096 in
example : tests check_04dab6aed38c_4 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_04dab6aed38c_4 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《江苏省社会科学普及促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5735e0648
原文节选
第十条（节选）　社会科学普及的主要内容包括：（一）马克思列宁主义、毛泽东思想、中国特色社会主义理论体系；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7c737ddaa256_10 : Rule :=
  ⟨"社会科学普及的主要内容包括", .includeItem, ["马克思列宁主义、毛泽东思想、中国特色社会主义理论体系"]⟩
theorem rule_7c737ddaa256_10 (e : Evidence) :
    review check_7c737ddaa256_10 1 e = positive check_7c737ddaa256_10.mode ↔
    e.scope check_7c737ddaa256_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7c737ddaa256_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7c737ddaa256_10 1 e
set_option maxRecDepth 4096 in
example : tests check_7c737ddaa256_10 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7c737ddaa256_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《江苏省野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bc55f8a164b
原文节选
第三十条（节选）　全面禁止食用下列野生动物及其制品：（一）国家重点保护野生动物；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_cb938474e9d3_30 : Rule :=
  ⟨"全面禁止食用下列野生动物及其制品", .ban, ["国家重点保护野生动物"]⟩
theorem rule_cb938474e9d3_30 (e : Evidence) :
    review check_cb938474e9d3_30 1 e = positive check_cb938474e9d3_30.mode ↔
    e.scope check_cb938474e9d3_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cb938474e9d3_30 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_cb938474e9d3_30 1 e
set_option maxRecDepth 4096 in
example : tests check_cb938474e9d3_30 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_cb938474e9d3_30 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《江苏省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc764374857
原文节选
第六十八条（节选）　本条例下列用语的含义是：（一）含油类污染物，是指船舶机器设备运行所产生的含油污水、残油、废油和油泥等污染物；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f7c43b52ef60_68 : Rule :=
  ⟨"本条例下列用语的含义是", .includeItem, ["含油类污染物，是指船舶机器设备运行所产生的含油污水、残油、废油和油泥等污染物"]⟩
theorem rule_f7c43b52ef60_68 (e : Evidence) :
    review check_f7c43b52ef60_68 1 e = positive check_f7c43b52ef60_68.mode ↔
    e.scope check_f7c43b52ef60_68.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f7c43b52ef60_68 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f7c43b52ef60_68 1 e
set_option maxRecDepth 4096 in
example : tests check_f7c43b52ef60_68 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f7c43b52ef60_68 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《江苏省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d55d8b23c1d
原文节选
第十九条（节选）　未成年人不良行为，是指未成年人实施的不利于其健康成长的下列行为：（一）吸烟（含电子烟）、饮酒；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e484e80ff537_19 : Rule :=
  ⟨"未成年人不良行为，是指未成年人实施的不利于其健康成长的下列行为", .includeItem, ["吸烟（含电子烟）、饮酒"]⟩
theorem rule_e484e80ff537_19 (e : Evidence) :
    review check_e484e80ff537_19 1 e = positive check_e484e80ff537_19.mode ↔
    e.scope check_e484e80ff537_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e484e80ff537_19 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e484e80ff537_19 1 e
set_option maxRecDepth 4096 in
example : tests check_e484e80ff537_19 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e484e80ff537_19 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《江苏省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d55d8b23c1d
原文节选
第二十三条（节选）　未成年人严重不良行为，是指未成年人实施的有刑法规定、因不满法定刑事责任年龄不予刑事处罚的行为，以及严重危害社会的下列行为：（一）结伙斗殴，追逐、拦截他人，强拿硬要或者任意损毁、占用公私财物等寻衅滋事行为；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e484e80ff537_23 : Rule :=
  ⟨"未成年人严重不良行为，是指未成年人实施的有刑法规定、因不满法定刑事责任年龄不予刑事处罚的行为，以及严重危害社会的下列行为", .includeItem, ["结伙斗殴，追逐、拦截他人，强拿硬要或者任意损毁、占用公私财物等寻衅滋事行为"]⟩
theorem rule_e484e80ff537_23 (e : Evidence) :
    review check_e484e80ff537_23 1 e = positive check_e484e80ff537_23.mode ↔
    e.scope check_e484e80ff537_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e484e80ff537_23 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e484e80ff537_23 1 e
set_option maxRecDepth 4096 in
example : tests check_e484e80ff537_23 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e484e80ff537_23 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement

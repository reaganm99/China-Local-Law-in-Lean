import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《武汉市中小学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804992c4638
原文节选
第十七条（节选）　学校教职员工有下列维护学校安全的职责：（一）发现学生打架斗殴、寻衅滋事的，及时制止并向学校报告；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7833e3d77cd0_17 : Rule :=
  ⟨"学校教职员工有下列维护学校安全的职责", .includeItem, ["发现学生打架斗殴、寻衅滋事的，及时制止并向学校报告"]⟩
theorem rule_7833e3d77cd0_17 (e : Evidence) :
    review check_7833e3d77cd0_17 1 e = positive check_7833e3d77cd0_17.mode ↔
    e.scope check_7833e3d77cd0_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7833e3d77cd0_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7833e3d77cd0_17 1 e
set_option maxRecDepth 4096 in
example : tests check_7833e3d77cd0_17 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7833e3d77cd0_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《武汉市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5ec67acc4e46
原文节选
第二十五条（节选）　在安全保护区内，禁止从事下列活动：（一）建造建筑物、构筑物；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_91bbf04d9f30_25 : Rule :=
  ⟨"在安全保护区内，禁止从事下列活动", .ban, ["建造建筑物、构筑物"]⟩
theorem rule_91bbf04d9f30_25 (e : Evidence) :
    review check_91bbf04d9f30_25 1 e = positive check_91bbf04d9f30_25.mode ↔
    e.scope check_91bbf04d9f30_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_91bbf04d9f30_25 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_91bbf04d9f30_25 1 e
set_option maxRecDepth 4096 in
example : tests check_91bbf04d9f30_25 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_91bbf04d9f30_25 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第三十八条（节选）　养老机构应当按照国家标准和签订的服务合同，为入住老年人提供下列养老服务：（一）提供满足日常生活需求的集中住宿、营养膳食、生活起居照料、洗涤与清洁卫生、室内外活动等生活照护服务；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_44df46b30abd_38 : Rule :=
  ⟨"养老机构应当按照国家标准和签订的服务合同，为入住老年人提供下列养老服务", .duty, ["提供满足日常生活需求的集中住宿、营养膳食、生活起居照料、洗涤与清洁卫生、室内外活动等生活照护服务"]⟩
theorem rule_44df46b30abd_38 (e : Evidence) :
    review check_44df46b30abd_38 1 e = positive check_44df46b30abd_38.mode ↔
    e.scope check_44df46b30abd_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_44df46b30abd_38 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_44df46b30abd_38 1 e
set_option maxRecDepth 4096 in
example : tests check_44df46b30abd_38 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_44df46b30abd_38 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《武汉市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f0198166da34e5c9b
原文节选
第八十一条（节选）　本条例下列用语的含义是：（一）养老服务，是指在家庭成员承担赡养、扶养义务的基础上，由政府和社会为老年人提供的生活照料、健康管理、康复护理、精神慰藉、紧急救援等服务，包括居家养老服务、社区养老服务和机构养老服务等。
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_44df46b30abd_81 : Rule :=
  ⟨"本条例下列用语的含义是", .includeItem, ["养老服务，是指在家庭成员承担赡养、扶养义务的基础上，由政府和社会为老年人提供的生活照料、健康管理、康复护理、精神慰藉、紧急救援等服务，包括居家养老服务、社区养老服务和机构养老服务等"]⟩
theorem rule_44df46b30abd_81 (e : Evidence) :
    review check_44df46b30abd_81 1 e = positive check_44df46b30abd_81.mode ↔
    e.scope check_44df46b30abd_81.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_44df46b30abd_81 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_44df46b30abd_81 1 e
set_option maxRecDepth 4096 in
example : tests check_44df46b30abd_81 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_44df46b30abd_81 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《武汉市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2
原文节选
第二十条（节选）　既有建筑幕墙自竣工验收交付使用后，原则上每十年进行一次安全性鉴定，出现下列情形之一时，其安全责任人应当及时委托具有建筑幕墙检测与设计能力的单位进行安全性鉴定：（一）面板、连接构件或者局部墙面等出现异常变形、脱落、爆裂现象；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_de65460be91e_20 : Rule :=
  ⟨"既有建筑幕墙自竣工验收交付使用后，原则上每十年进行一次安全性鉴定，出现下列情形之一时，其安全责任人应当及时委托具有建筑幕墙检测与设计能力的单位进行安全性鉴定", .includeItem, ["面板、连接构件或者局部墙面等出现异常变形、脱落、爆裂现象"]⟩
theorem rule_de65460be91e_20 (e : Evidence) :
    review check_de65460be91e_20 1 e = positive check_de65460be91e_20.mode ↔
    e.scope check_de65460be91e_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_de65460be91e_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_de65460be91e_20 1 e
set_option maxRecDepth 4096 in
example : tests check_de65460be91e_20 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_de65460be91e_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《武汉市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c26177929
原文节选
第四十一条（节选）　生态环境、公安、交通运输、市场监督管理、商务、建设、城市管理等部门及其工作人员有下列情形之一的，对负有责任的领导人员和直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未依照规定办理机动车注册或者转入登记，核发安全技术检验合格标志的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_3e1c0df76e8c_41 : Rule :=
  ⟨"生态环境、公安、交通运输、市场监督管理、商务、建设、城市管理等部门及其工作人员有下列情形之一的，对负有责任的领导人员和直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .includeItem, ["未依照规定办理机动车注册或者转入登记，核发安全技术检验合格标志的"]⟩
theorem rule_3e1c0df76e8c_41 (e : Evidence) :
    review check_3e1c0df76e8c_41 1 e = positive check_3e1c0df76e8c_41.mode ↔
    e.scope check_3e1c0df76e8c_41.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3e1c0df76e8c_41 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_3e1c0df76e8c_41 1 e
set_option maxRecDepth 4096 in
example : tests check_3e1c0df76e8c_41 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_3e1c0df76e8c_41 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《武汉市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbbe8304242f
原文节选
第十八条（节选）　各类档案馆应对所保管的档案采取下列管理措施：（一）建立科学的管理制度，逐步实现保管的规范化、标准化；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_2b7db9dc2ddb_18 : Rule :=
  ⟨"各类档案馆应对所保管的档案采取下列管理措施", .includeItem, ["建立科学的管理制度，逐步实现保管的规范化、标准化"]⟩
theorem rule_2b7db9dc2ddb_18 (e : Evidence) :
    review check_2b7db9dc2ddb_18 1 e = positive check_2b7db9dc2ddb_18.mode ↔
    e.scope check_2b7db9dc2ddb_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2b7db9dc2ddb_18 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_2b7db9dc2ddb_18 1 e
set_option maxRecDepth 4096 in
example : tests check_2b7db9dc2ddb_18 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_2b7db9dc2ddb_18 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文节选
第四十四条（节选）　物业服务企业应当按照物业服务合同的约定提供物业服务，并遵守下列规定：（一）明确员工聘用条件，开展文明服务、消防安全等职业培训，提高物业服务水平；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e20e554c4e88_44 : Rule :=
  ⟨"物业服务企业应当按照物业服务合同的约定提供物业服务，并遵守下列规定", .duty, ["明确员工聘用条件，开展文明服务、消防安全等职业培训，提高物业服务水平"]⟩
theorem rule_e20e554c4e88_44 (e : Evidence) :
    review check_e20e554c4e88_44 1 e = positive check_e20e554c4e88_44.mode ↔
    e.scope check_e20e554c4e88_44.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e20e554c4e88_44 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e20e554c4e88_44 1 e
set_option maxRecDepth 4096 in
example : tests check_e20e554c4e88_44 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e20e554c4e88_44 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《武汉市禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b69c11ab6219a
原文节选
第五十六条（节选）　国家机关和有关单位有下列情形之一的，由同级禁毒委员会或者上级机关、主管部门责令限期改正；逾期不改正的，予以通报批评；情节严重的，由上级机关、主管部门或者监察机关对直接负责的主管人员和其他直接责任人员依法给予处理：（一）未依法履行禁毒工作职责的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_88dc54c14d2b_56 : Rule :=
  ⟨"国家机关和有关单位有下列情形之一的，由同级禁毒委员会或者上级机关、主管部门责令限期改正；逾期不改正的，予以通报批评；情节严重的，由上级机关、主管部门或者监察机关对直接负责的主管人员和其他直接责任人员依法给予处理", .includeItem, ["未依法履行禁毒工作职责的"]⟩
theorem rule_88dc54c14d2b_56 (e : Evidence) :
    review check_88dc54c14d2b_56 1 e = positive check_88dc54c14d2b_56.mode ↔
    e.scope check_88dc54c14d2b_56.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_88dc54c14d2b_56 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_88dc54c14d2b_56 1 e
set_option maxRecDepth 4096 in
example : tests check_88dc54c14d2b_56 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_88dc54c14d2b_56 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《武汉市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ab3de4bed
原文节选
第九条（节选）　经卫生主管部门批准，具备下列条件的医疗机构可以设立急救站，并纳入院前医疗急救网络：（一）二级以上综合医院及专科医院；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_be3d90d59304_9 : Rule :=
  ⟨"经卫生主管部门批准，具备下列条件的医疗机构可以设立急救站，并纳入院前医疗急救网络", .includeItem, ["二级以上综合医院及专科医院"]⟩
theorem rule_be3d90d59304_9 (e : Evidence) :
    review check_be3d90d59304_9 1 e = positive check_be3d90d59304_9.mode ↔
    e.scope check_be3d90d59304_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_be3d90d59304_9 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_be3d90d59304_9 1 e
set_option maxRecDepth 4096 in
example : tests check_be3d90d59304_9 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_be3d90d59304_9 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《武汉经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621c60d30770
原文节选
第二十五条（节选）　下列外商投资企业享受地方所得税减免优惠：（一）产品出口企业，先进技术企业，经市税务部门批准，可在依法免征和减征企业所得税期间，免征地方所得税，并在期满后继续免征地方所得税9年。
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_159c8e3f5e67_25 : Rule :=
  ⟨"下列外商投资企业享受地方所得税减免优惠", .includeItem, ["产品出口企业，先进技术企业，经市税务部门批准，可在依法免征和减征企业所得税期间，免征地方所得税，并在期满后继续免征地方所得税9年"]⟩
theorem rule_159c8e3f5e67_25 (e : Evidence) :
    review check_159c8e3f5e67_25 1 e = positive check_159c8e3f5e67_25.mode ↔
    e.scope check_159c8e3f5e67_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_159c8e3f5e67_25 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_159c8e3f5e67_25 1 e
set_option maxRecDepth 4096 in
example : tests check_159c8e3f5e67_25 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_159c8e3f5e67_25 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement

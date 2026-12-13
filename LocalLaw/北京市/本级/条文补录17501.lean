import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《北京国际商事仲裁中心建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0a9b445e2782
原文节选
第二十五条（节选）　本市采取下列措施加强仲裁人才队伍建设：（一）建立国际商事仲裁和争议解决人才库；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_fa5052356a3c_25 : Rule :=
  ⟨"本市采取下列措施加强仲裁人才队伍建设", .includeItem, ["建立国际商事仲裁和争议解决人才库"]⟩
theorem rule_fa5052356a3c_25 (e : Evidence) :
    review check_fa5052356a3c_25 1 e = positive check_fa5052356a3c_25.mode ↔
    e.scope check_fa5052356a3c_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fa5052356a3c_25 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_fa5052356a3c_25 1 e
set_option maxRecDepth 4096 in
example : tests check_fa5052356a3c_25 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_fa5052356a3c_25 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《北京市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d45c36740e25
原文节选
第二十九条（节选）　本条例下列用语的含义为：（一）中小学校是指本市行政区域内经批准设立的全日制小学、初级中学、高级中学、各类中等职业学校、特殊教育学校和专门学校。
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d83eea7a6cd1_29 : Rule :=
  ⟨"本条例下列用语的含义为", .includeItem, ["中小学校是指本市行政区域内经批准设立的全日制小学、初级中学、高级中学、各类中等职业学校、特殊教育学校和专门学校"]⟩
theorem rule_d83eea7a6cd1_29 (e : Evidence) :
    review check_d83eea7a6cd1_29 1 e = positive check_d83eea7a6cd1_29.mode ↔
    e.scope check_d83eea7a6cd1_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d83eea7a6cd1_29 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d83eea7a6cd1_29 1 e
set_option maxRecDepth 4096 in
example : tests check_d83eea7a6cd1_29 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d83eea7a6cd1_29 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《北京市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee15cac9236c
原文节选
第四十五条（节选）　从事建设用地土壤污染风险管控和修复活动的，应当严格遵守下列规定：（一）在土壤污染风险管控和修复从业单位和个人执业情况信用记录系统中统一记录本单位和从业个人相关信息，并对信息的真实性、准确性和完整性负责；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d51425112e1d_45 : Rule :=
  ⟨"从事建设用地土壤污染风险管控和修复活动的，应当严格遵守下列规定", .duty, ["在土壤污染风险管控和修复从业单位和个人执业情况信用记录系统中统一记录本单位和从业个人相关信息，并对信息的真实性、准确性和完整性负责"]⟩
theorem rule_d51425112e1d_45 (e : Evidence) :
    review check_d51425112e1d_45 1 e = positive check_d51425112e1d_45.mode ↔
    e.scope check_d51425112e1d_45.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d51425112e1d_45 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d51425112e1d_45 1 e
set_option maxRecDepth 4096 in
example : tests check_d51425112e1d_45 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d51425112e1d_45 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《北京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2
原文节选
第十八条（节选）　生产经营单位的决策机构、主要负责人或者个人经营的投资人应当保证安全生产所必需的资金投入，并专项用于下列安全生产事项：（一）安全技术措施工程建设；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_714a6aeecc12_18 : Rule :=
  ⟨"生产经营单位的决策机构、主要负责人或者个人经营的投资人应当保证安全生产所必需的资金投入，并专项用于下列安全生产事项", .duty, ["安全技术措施工程建设"]⟩
theorem rule_714a6aeecc12_18 (e : Evidence) :
    review check_714a6aeecc12_18 1 e = positive check_714a6aeecc12_18.mode ↔
    e.scope check_714a6aeecc12_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_714a6aeecc12_18 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_714a6aeecc12_18 1 e
set_option maxRecDepth 4096 in
example : tests check_714a6aeecc12_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_714a6aeecc12_18 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第二十条（节选）　车站、机场、体育场（馆）、影剧院、歌舞厅、医院、商（市）场、宾馆、饭店、旅游区（点）、互联网上网服务营业场所等公共场所和其他人员密集场所的经营、管理单位，应当遵守下列安全管理规定：（一）制定有效的安全管理措施和突发事件应急救援预案，配备应急救援人员；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c747a087ce4a_20 : Rule :=
  ⟨"车站、机场、体育场（馆）、影剧院、歌舞厅、医院、商（市）场、宾馆、饭店、旅游区（点）、互联网上网服务营业场所等公共场所和其他人员密集场所的经营、管理单位，应当遵守下列安全管理规定", .duty, ["制定有效的安全管理措施和突发事件应急救援预案，配备应急救援人员"]⟩
theorem rule_c747a087ce4a_20 (e : Evidence) :
    review check_c747a087ce4a_20 1 e = positive check_c747a087ce4a_20.mode ↔
    e.scope check_c747a087ce4a_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c747a087ce4a_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c747a087ce4a_20 1 e
set_option maxRecDepth 4096 in
example : tests check_c747a087ce4a_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c747a087ce4a_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《北京市小规模食品生产经营管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016999e194926943
原文节选
第十条（节选）　开办小餐饮店，应当向所在地的区市场监督管理部门申请许可，并符合下列条件：（一）经营场所卫生环境保持整洁，通风良好，并与有毒、有害场所及其他污染源保持规定的距离；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_02061cc0a627_10 : Rule :=
  ⟨"开办小餐饮店，应当向所在地的区市场监督管理部门申请许可，并符合下列条件", .duty, ["经营场所卫生环境保持整洁，通风良好，并与有毒、有害场所及其他污染源保持规定的距离"]⟩
theorem rule_02061cc0a627_10 (e : Evidence) :
    review check_02061cc0a627_10 1 e = positive check_02061cc0a627_10.mode ↔
    e.scope check_02061cc0a627_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_02061cc0a627_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_02061cc0a627_10 1 e
set_option maxRecDepth 4096 in
example : tests check_02061cc0a627_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_02061cc0a627_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《北京市房屋建筑使用安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedafd2ca3c19
原文节选
第十六条（节选）　房屋建筑使用安全责任人应当承担下列责任：（一）按照规划用途和设计要求等合理使用房屋建筑；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0358d2cfdd3e_16 : Rule :=
  ⟨"房屋建筑使用安全责任人应当承担下列责任", .duty, ["按照规划用途和设计要求等合理使用房屋建筑"]⟩
theorem rule_0358d2cfdd3e_16 (e : Evidence) :
    review check_0358d2cfdd3e_16 1 e = positive check_0358d2cfdd3e_16.mode ↔
    e.scope check_0358d2cfdd3e_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0358d2cfdd3e_16 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0358d2cfdd3e_16 1 e
set_option maxRecDepth 4096 in
example : tests check_0358d2cfdd3e_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0358d2cfdd3e_16 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文节选
第十四条（节选）　本市支持和鼓励下列体现社会主义核心价值观，弘扬社会正气的文明行为：（一）见义勇为，参加抢险救灾救人，依法制止违法犯罪行为；
首项核对政策支持
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f169fc7964b5_14 : Rule :=
  ⟨"本市支持和鼓励下列体现社会主义核心价值观，弘扬社会正气的文明行为", .support, ["见义勇为，参加抢险救灾救人，依法制止违法犯罪行为"]⟩
theorem rule_f169fc7964b5_14 (e : Evidence) :
    review check_f169fc7964b5_14 1 e = positive check_f169fc7964b5_14.mode ↔
    e.scope check_f169fc7964b5_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f169fc7964b5_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f169fc7964b5_14 1 e
set_option maxRecDepth 4096 in
example : tests check_f169fc7964b5_14 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f169fc7964b5_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文节选
第二十四条（节选）　在健康文明、绿色环保生活方面，提倡下列行为：（一）节约水、电、气等公共资源；
首项核对政策支持
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f169fc7964b5_24 : Rule :=
  ⟨"在健康文明、绿色环保生活方面，提倡下列行为", .support, ["节约水、电、气等公共资源"]⟩
theorem rule_f169fc7964b5_24 (e : Evidence) :
    review check_f169fc7964b5_24 1 e = positive check_f169fc7964b5_24.mode ↔
    e.scope check_f169fc7964b5_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f169fc7964b5_24 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f169fc7964b5_24 1 e
set_option maxRecDepth 4096 in
example : tests check_f169fc7964b5_24 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f169fc7964b5_24 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文节选
第六十条（节选）　有下列情形之一，构成违反治安管理行为的，由公安机关依法处理；构成犯罪的，依法追究刑事责任：（一）违反本条例规定，拒不配合行政执法工作，拒不履行行政处罚决定；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f169fc7964b5_60 : Rule :=
  ⟨"有下列情形之一，构成违反治安管理行为的，由公安机关依法处理；构成犯罪的，依法追究刑事责任", .includeItem, ["违反本条例规定，拒不配合行政执法工作，拒不履行行政处罚决定"]⟩
theorem rule_f169fc7964b5_60 (e : Evidence) :
    review check_f169fc7964b5_60 1 e = positive check_f169fc7964b5_60.mode ↔
    e.scope check_f169fc7964b5_60.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f169fc7964b5_60 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f169fc7964b5_60 1 e
set_option maxRecDepth 4096 in
example : tests check_f169fc7964b5_60 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f169fc7964b5_60 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第十一条（节选）　乡镇人民政府和街道办事处应当履行下列消防安全职责：（一）明确负责本辖区消防工作的具体机构和人员，落实消防安全责任制，保障消防工作经费；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e9ae54ac125c_11 : Rule :=
  ⟨"乡镇人民政府和街道办事处应当履行下列消防安全职责", .duty, ["明确负责本辖区消防工作的具体机构和人员，落实消防安全责任制，保障消防工作经费"]⟩
theorem rule_e9ae54ac125c_11 (e : Evidence) :
    review check_e9ae54ac125c_11 1 e = positive check_e9ae54ac125c_11.mode ↔
    e.scope check_e9ae54ac125c_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e9ae54ac125c_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e9ae54ac125c_11 1 e
set_option maxRecDepth 4096 in
example : tests check_e9ae54ac125c_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e9ae54ac125c_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第十二条（节选）　消防监管部门应当履行下列消防安全职责：（一）开展消防法律、法规宣传，组织指导社会消防力量建设，根据需要对单位消防安全工作进行指导培训；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e9ae54ac125c_12 : Rule :=
  ⟨"消防监管部门应当履行下列消防安全职责", .duty, ["开展消防法律、法规宣传，组织指导社会消防力量建设，根据需要对单位消防安全工作进行指导培训"]⟩
theorem rule_e9ae54ac125c_12 (e : Evidence) :
    review check_e9ae54ac125c_12 1 e = positive check_e9ae54ac125c_12.mode ↔
    e.scope check_e9ae54ac125c_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e9ae54ac125c_12 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e9ae54ac125c_12 1 e
set_option maxRecDepth 4096 in
example : tests check_e9ae54ac125c_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e9ae54ac125c_12 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第十八条（节选）　个人除应当遵守本条例第六条规定外，还应当履行下列消防安全义务：（一）遵守消防法律、法规和消防安全规定；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e9ae54ac125c_18 : Rule :=
  ⟨"个人除应当遵守本条例第六条规定外，还应当履行下列消防安全义务", .duty, ["遵守消防法律、法规和消防安全规定"]⟩
theorem rule_e9ae54ac125c_18 (e : Evidence) :
    review check_e9ae54ac125c_18 1 e = positive check_e9ae54ac125c_18.mode ↔
    e.scope check_e9ae54ac125c_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e9ae54ac125c_18 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e9ae54ac125c_18 1 e
set_option maxRecDepth 4096 in
example : tests check_e9ae54ac125c_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e9ae54ac125c_18 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第二十七条（节选）　住宅区的物业服务企业或者其他管理人应当做好下列消防安全工作：（一）开展日常消防安全宣传教育，提示火灾隐患，组织居民进行灭火和应急疏散演练。
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e9ae54ac125c_27 : Rule :=
  ⟨"住宅区的物业服务企业或者其他管理人应当做好下列消防安全工作", .duty, ["开展日常消防安全宣传教育，提示火灾隐患，组织居民进行灭火和应急疏散演练"]⟩
theorem rule_e9ae54ac125c_27 (e : Evidence) :
    review check_e9ae54ac125c_27 1 e = positive check_e9ae54ac125c_27.mode ↔
    e.scope check_e9ae54ac125c_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e9ae54ac125c_27 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e9ae54ac125c_27 1 e
set_option maxRecDepth 4096 in
example : tests check_e9ae54ac125c_27 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e9ae54ac125c_27 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第二十九条（节选）　大型商业综合体的经营管理人应当遵守下列消防安全规定：（一）与商户签订消防安全协议，明确商户消防安全责任范围和责任人，建立健全消防安全考核制度；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e9ae54ac125c_29 : Rule :=
  ⟨"大型商业综合体的经营管理人应当遵守下列消防安全规定", .duty, ["与商户签订消防安全协议，明确商户消防安全责任范围和责任人，建立健全消防安全考核制度"]⟩
theorem rule_e9ae54ac125c_29 (e : Evidence) :
    review check_e9ae54ac125c_29 1 e = positive check_e9ae54ac125c_29.mode ↔
    e.scope check_e9ae54ac125c_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e9ae54ac125c_29 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e9ae54ac125c_29 1 e
set_option maxRecDepth 4096 in
example : tests check_e9ae54ac125c_29 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e9ae54ac125c_29 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第三十五条（节选）　医疗机构和养老、康复、托管等服务机构应当遵守下列消防安全规定：（一）按照国家工程建设消防技术标准设置避难间及其标志，不得违规占用；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e9ae54ac125c_35 : Rule :=
  ⟨"医疗机构和养老、康复、托管等服务机构应当遵守下列消防安全规定", .includeItem, ["按照国家工程建设消防技术标准设置避难间及其标志，不得违规占用"]⟩
theorem rule_e9ae54ac125c_35 (e : Evidence) :
    review check_e9ae54ac125c_35 1 e = positive check_e9ae54ac125c_35.mode ↔
    e.scope check_e9ae54ac125c_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e9ae54ac125c_35 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e9ae54ac125c_35 1 e
set_option maxRecDepth 4096 in
example : tests check_e9ae54ac125c_35 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e9ae54ac125c_35 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文节选
第七十八条（节选）　本条例中有关用语的含义：（一）建设工程配套生活垃圾分类设施，包括垃圾分类投放站（间）、垃圾分类收集房、密闭式垃圾分类清洁站等设施设备。
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_1cbc7a1b3f49_78 : Rule :=
  ⟨"本条例中有关用语的含义", .includeItem, ["建设工程配套生活垃圾分类设施，包括垃圾分类投放站（间）、垃圾分类收集房、密闭式垃圾分类清洁站等设施设备"]⟩
theorem rule_1cbc7a1b3f49_78 (e : Evidence) :
    review check_1cbc7a1b3f49_78 1 e = positive check_1cbc7a1b3f49_78.mode ↔
    e.scope check_1cbc7a1b3f49_78.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1cbc7a1b3f49_78 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_1cbc7a1b3f49_78 1 e
set_option maxRecDepth 4096 in
example : tests check_1cbc7a1b3f49_78 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_1cbc7a1b3f49_78 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第四十条（节选）　区人民政府应当落实属地政府责任，做好下列工作：（一）落实市人民政府部署的应对措施和任务；
首项核对列明工作
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d0d3c410d074_40 : Rule :=
  ⟨"区人民政府应当落实属地政府责任，做好下列工作", .task, ["落实市人民政府部署的应对措施和任务"]⟩
theorem rule_d0d3c410d074_40 (e : Evidence) :
    review check_d0d3c410d074_40 1 e = positive check_d0d3c410d074_40.mode ↔
    e.scope check_d0d3c410d074_40.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d0d3c410d074_40 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d0d3c410d074_40 1 e
set_option maxRecDepth 4096 in
example : tests check_d0d3c410d074_40 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .taskMatch, .taskMatch, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d0d3c410d074_40 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第四十三条（节选）　市、区人民政府有关部门应当依法履行突发公共卫生事件应急工作职责，重点做好下列工作：（一）交通部门负责做好公交、轨道、出租、省际客运、货运、客运枢纽、公路等交通领域的应对工作，指导生产运营单位对地铁、公交等公共交通工具采取必要的人员限流和其他应对措施，保障应急物资和应急处置人员等及时运送；
首项核对列明工作
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d0d3c410d074_43 : Rule :=
  ⟨"市、区人民政府有关部门应当依法履行突发公共卫生事件应急工作职责，重点做好下列工作", .task, ["交通部门负责做好公交、轨道、出租、省际客运、货运、客运枢纽、公路等交通领域的应对工作，指导生产运营单位对地铁、公交等公共交通工具采取必要的人员限流和其他应对措施，保障应急物资和应急处置人员等及时运送"]⟩
theorem rule_d0d3c410d074_43 (e : Evidence) :
    review check_d0d3c410d074_43 1 e = positive check_d0d3c410d074_43.mode ↔
    e.scope check_d0d3c410d074_43.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d0d3c410d074_43 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d0d3c410d074_43 1 e
set_option maxRecDepth 4096 in
example : tests check_d0d3c410d074_43 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .taskMatch, .taskMatch, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d0d3c410d074_43 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第五十八条（节选）　在突发公共卫生事件发生期间，有下列行为之一，构成违反治安管理行为的，由公安机关依法给予处罚；构成犯罪的，依法追究刑事责任：（一）编造、故意传播有关突发公共卫生事件事态发展或者应急处置工作虚假信息，造成严重影响的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d0d3c410d074_58 : Rule :=
  ⟨"在突发公共卫生事件发生期间，有下列行为之一，构成违反治安管理行为的，由公安机关依法给予处罚；构成犯罪的，依法追究刑事责任", .includeItem, ["编造、故意传播有关突发公共卫生事件事态发展或者应急处置工作虚假信息，造成严重影响的"]⟩
theorem rule_d0d3c410d074_58 (e : Evidence) :
    review check_d0d3c410d074_58 1 e = positive check_d0d3c410d074_58.mode ↔
    e.scope check_d0d3c410d074_58.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d0d3c410d074_58 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d0d3c410d074_58 1 e
set_option maxRecDepth 4096 in
example : tests check_d0d3c410d074_58 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d0d3c410d074_58 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《北京市突发公共卫生事件应急条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178685f400b1830
原文节选
第五十九条（节选）　在突发公共卫生事件发生期间，有下列行为之一，扰乱市场秩序的，由市场监督管理部门依法从重处罚，情节严重的，吊销营业执照、生产经营许可证；构成犯罪的，依法追究刑事责任：（一）违反有关市场经营、价格管理等规定，哄抬应急物资或者其他涉及民生的物品价格，囤积居奇的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d0d3c410d074_59 : Rule :=
  ⟨"在突发公共卫生事件发生期间，有下列行为之一，扰乱市场秩序的，由市场监督管理部门依法从重处罚，情节严重的，吊销营业执照、生产经营许可证；构成犯罪的，依法追究刑事责任", .includeItem, ["违反有关市场经营、价格管理等规定，哄抬应急物资或者其他涉及民生的物品价格，囤积居奇的"]⟩
theorem rule_d0d3c410d074_59 (e : Evidence) :
    review check_d0d3c410d074_59 1 e = positive check_d0d3c410d074_59.mode ↔
    e.scope check_d0d3c410d074_59.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d0d3c410d074_59 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d0d3c410d074_59 1 e
set_option maxRecDepth 4096 in
example : tests check_d0d3c410d074_59 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d0d3c410d074_59 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《北京市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc
原文节选
第四十四条（节选）　道路危险货物运输经营者应当遵守下列运营安全规定：（一）主要负责人和专职安全管理人员经法定主管部门考核合格；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_80728dd05c7f_44 : Rule :=
  ⟨"道路危险货物运输经营者应当遵守下列运营安全规定", .duty, ["主要负责人和专职安全管理人员经法定主管部门考核合格"]⟩
theorem rule_80728dd05c7f_44 (e : Evidence) :
    review check_80728dd05c7f_44 1 e = positive check_80728dd05c7f_44.mode ↔
    e.scope check_80728dd05c7f_44.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_80728dd05c7f_44 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_80728dd05c7f_44 1 e
set_option maxRecDepth 4096 in
example : tests check_80728dd05c7f_44 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_80728dd05c7f_44 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《北京市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f8ce9aea01c8
原文节选
第六十条（节选）　单位和个人有下列情形之一，扰乱院前医疗急救服务工作秩序，构成违反治安管理行为的，由公安机关按照《中华人民共和国治安管理处罚法》的规定给予治安管理处罚；构成犯罪的，依法追究刑事责任：（一）恶意拨打、占用急救呼叫号码和线路的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_07bdbb0617bb_60 : Rule :=
  ⟨"单位和个人有下列情形之一，扰乱院前医疗急救服务工作秩序，构成违反治安管理行为的，由公安机关按照《中华人民共和国治安管理处罚法》的规定给予治安管理处罚；构成犯罪的，依法追究刑事责任", .includeItem, ["恶意拨打、占用急救呼叫号码和线路的"]⟩
theorem rule_07bdbb0617bb_60 (e : Evidence) :
    review check_07bdbb0617bb_60 1 e = positive check_07bdbb0617bb_60.mode ↔
    e.scope check_07bdbb0617bb_60.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_07bdbb0617bb_60 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_07bdbb0617bb_60 1 e
set_option maxRecDepth 4096 in
example : tests check_07bdbb0617bb_60 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_07bdbb0617bb_60 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《北京市集体合同条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aaad7de22016
原文节选
第二十五条（节选）　劳动安全与卫生协商内容主要包括：（一）劳动安全卫生责任制；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6c4a53bd9021_25 : Rule :=
  ⟨"劳动安全与卫生协商内容主要包括", .includeItem, ["劳动安全卫生责任制"]⟩
theorem rule_6c4a53bd9021_25 (e : Evidence) :
    review check_6c4a53bd9021_25 1 e = positive check_6c4a53bd9021_25.mode ↔
    e.scope check_6c4a53bd9021_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6c4a53bd9021_25 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6c4a53bd9021_25 1 e
set_option maxRecDepth 4096 in
example : tests check_6c4a53bd9021_25 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6c4a53bd9021_25 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement

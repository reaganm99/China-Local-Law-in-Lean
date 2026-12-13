import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文节选
第二十六条（节选）　下列人员准予行使选举权利，并进行选民登记：（一）被判处有期徒刑、拘役、管制而没有附加剥夺政治权利的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_9dd5f7b353fc_26 : Rule :=
  ⟨"下列人员准予行使选举权利，并进行选民登记", .includeItem, ["被判处有期徒刑、拘役、管制而没有附加剥夺政治权利的"]⟩
theorem rule_9dd5f7b353fc_26 (e : Evidence) :
    review check_9dd5f7b353fc_26 1 e = positive check_9dd5f7b353fc_26.mode ↔
    e.scope check_9dd5f7b353fc_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9dd5f7b353fc_26 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_9dd5f7b353fc_26 1 e
set_option maxRecDepth 4096 in
example : tests check_9dd5f7b353fc_26 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_9dd5f7b353fc_26 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《四川省《中华人民共和国母婴保健法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601656ae7444b0802
原文节选
第十五条（节选）　医疗保健机构发现孕妇患有下列严重疾病或者接触物理、化学、生物等有毒、有害因素，可能危及孕妇生命安全或者可能严重影响孕妇健康和胎儿正常发育的，应当对孕妇进行医学指导和医学检查：（一）严重的妊娠合并症或者并发症；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_9d360930a176_15 : Rule :=
  ⟨"医疗保健机构发现孕妇患有下列严重疾病或者接触物理、化学、生物等有毒、有害因素，可能危及孕妇生命安全或者可能严重影响孕妇健康和胎儿正常发育的，应当对孕妇进行医学指导和医学检查", .duty, ["严重的妊娠合并症或者并发症"]⟩
theorem rule_9d360930a176_15 (e : Evidence) :
    review check_9d360930a176_15 1 e = positive check_9d360930a176_15.mode ↔
    e.scope check_9d360930a176_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9d360930a176_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_9d360930a176_15 1 e
set_option maxRecDepth 4096 in
example : tests check_9d360930a176_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_9d360930a176_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《四川省《中华人民共和国水法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a3689484f
原文节选
第二十条（节选）　在水工程管理范围内（包括水利工程用地、护渠地、护堤地），禁止从事下列活动：（一）损害水工程建筑物及其附属设施；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_86573cdf3649_20 : Rule :=
  ⟨"在水工程管理范围内（包括水利工程用地、护渠地、护堤地），禁止从事下列活动", .ban, ["损害水工程建筑物及其附属设施"]⟩
theorem rule_86573cdf3649_20 (e : Evidence) :
    review check_86573cdf3649_20 1 e = positive check_86573cdf3649_20.mode ↔
    e.scope check_86573cdf3649_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_86573cdf3649_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_86573cdf3649_20 1 e
set_option maxRecDepth 4096 in
example : tests check_86573cdf3649_20 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_86573cdf3649_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《四川省《中华人民共和国矿山安全法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e89d6610
原文节选
第十四条（节选）　矿山企业必须按照国家规定的安全条件进行生产，并安排资金用于下列改善矿山安全生产条件的项目：（一）预防矿山事故的安全技术措施；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c96271d04ce1_14 : Rule :=
  ⟨"矿山企业必须按照国家规定的安全条件进行生产，并安排资金用于下列改善矿山安全生产条件的项目", .duty, ["预防矿山事故的安全技术措施"]⟩
theorem rule_c96271d04ce1_14 (e : Evidence) :
    review check_c96271d04ce1_14 1 e = positive check_c96271d04ce1_14.mode ↔
    e.scope check_c96271d04ce1_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c96271d04ce1_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c96271d04ce1_14 1 e
set_option maxRecDepth 4096 in
example : tests check_c96271d04ce1_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c96271d04ce1_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《四川省《中华人民共和国矿山安全法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e89d6610
原文节选
第二十四条（节选）　矿山企业应对下列情况采取预防措施：（一）冒顶、片帮、边坡滑落和地表塌陷；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c96271d04ce1_24 : Rule :=
  ⟨"矿山企业应对下列情况采取预防措施", .includeItem, ["冒顶、片帮、边坡滑落和地表塌陷"]⟩
theorem rule_c96271d04ce1_24 (e : Evidence) :
    review check_c96271d04ce1_24 1 e = positive check_c96271d04ce1_24.mode ↔
    e.scope check_c96271d04ce1_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c96271d04ce1_24 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c96271d04ce1_24 1 e
set_option maxRecDepth 4096 in
example : tests check_c96271d04ce1_24 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c96271d04ce1_24 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《四川省《中华人民共和国道路交通安全法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e8f08d35f06a3
原文节选
第五十一条（节选）　对交通事故受伤人员的医疗费，责任人无力承担、逃逸或者无法查明的，分别情况进行处理：（一）受伤人员所在单位参加工伤保险、城镇居民基本医疗保险、农村新型合作医疗的，由社会保险机构依法支付；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_89eb25c392be_51 : Rule :=
  ⟨"对交通事故受伤人员的医疗费，责任人无力承担、逃逸或者无法查明的，分别情况进行处理", .includeItem, ["受伤人员所在单位参加工伤保险、城镇居民基本医疗保险、农村新型合作医疗的，由社会保险机构依法支付"]⟩
theorem rule_89eb25c392be_51 (e : Evidence) :
    review check_89eb25c392be_51 1 e = positive check_89eb25c392be_51.mode ↔
    e.scope check_89eb25c392be_51.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_89eb25c392be_51 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_89eb25c392be_51 1 e
set_option maxRecDepth 4096 in
example : tests check_89eb25c392be_51 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_89eb25c392be_51 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《四川省企业技术创新条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823f8fe6624
原文节选
第十三条（节选）　符合本条例第十二条规定的企业，其技术创新项目申请省级产业技术研究与开发专项资金资助时，还须同时具备下列条件：（一）项目自有资金不低于国家规定；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6672fb9fa0a5_13 : Rule :=
  ⟨"符合本条例第十二条规定的企业，其技术创新项目申请省级产业技术研究与开发专项资金资助时，还须同时具备下列条件", .includeItem, ["项目自有资金不低于国家规定"]⟩
theorem rule_6672fb9fa0a5_13 (e : Evidence) :
    review check_6672fb9fa0a5_13 1 e = positive check_6672fb9fa0a5_13.mode ↔
    e.scope check_6672fb9fa0a5_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6672fb9fa0a5_13 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6672fb9fa0a5_13 1 e
set_option maxRecDepth 4096 in
example : tests check_6672fb9fa0a5_13 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6672fb9fa0a5_13 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《四川省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019407000a7425c6
原文节选
第十六条（节选）　个人申请司法鉴定人登记的，应当具备下列条件：（一）中华人民共和国公民，拥护宪法，遵守法律、法规和社会公德，品行良好。
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7268988f6dfc_16 : Rule :=
  ⟨"个人申请司法鉴定人登记的，应当具备下列条件", .duty, ["中华人民共和国公民，拥护宪法，遵守法律、法规和社会公德，品行良好"]⟩
theorem rule_7268988f6dfc_16 (e : Evidence) :
    review check_7268988f6dfc_16 1 e = positive check_7268988f6dfc_16.mode ↔
    e.scope check_7268988f6dfc_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7268988f6dfc_16 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7268988f6dfc_16 1 e
set_option maxRecDepth 4096 in
example : tests check_7268988f6dfc_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7268988f6dfc_16 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《四川省城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24cba6e971aa
原文节选
第四十七条（节选）　任何单位和个人不得有下列用水行为：（一）非法充值结算水表磁卡；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c9d1e62c7bd2_47 : Rule :=
  ⟨"任何单位和个人不得有下列用水行为", .ban, ["非法充值结算水表磁卡"]⟩
theorem rule_c9d1e62c7bd2_47 (e : Evidence) :
    review check_c9d1e62c7bd2_47 1 e = positive check_c9d1e62c7bd2_47.mode ↔
    e.scope check_c9d1e62c7bd2_47.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c9d1e62c7bd2_47 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c9d1e62c7bd2_47 1 e
set_option maxRecDepth 4096 in
example : tests check_c9d1e62c7bd2_47 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c9d1e62c7bd2_47 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《四川省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281657425718
原文节选
第十四条（节选）　生产经营单位主要负责人应当履行下列安全生产职责：（一）执行安全生产的法律、法规和有关规定；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_57de30009e03_14 : Rule :=
  ⟨"生产经营单位主要负责人应当履行下列安全生产职责", .duty, ["执行安全生产的法律、法规和有关规定"]⟩
theorem rule_57de30009e03_14 (e : Evidence) :
    review check_57de30009e03_14 1 e = positive check_57de30009e03_14.mode ↔
    e.scope check_57de30009e03_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_57de30009e03_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_57de30009e03_14 1 e
set_option maxRecDepth 4096 in
example : tests check_57de30009e03_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_57de30009e03_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第五十条（节选）　从事互联网宗教信息服务，应当遵守国家有关法律、法规和规章，不得含有下列内容：（一）攻击国家宗教政策法规，宣扬极端主义、恐怖主义、分裂主义和宗教狂热的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_41b71eea06fb_50 : Rule :=
  ⟨"从事互联网宗教信息服务，应当遵守国家有关法律、法规和规章，不得含有下列内容", .includeItem, ["攻击国家宗教政策法规，宣扬极端主义、恐怖主义、分裂主义和宗教狂热的"]⟩
theorem rule_41b71eea06fb_50 (e : Evidence) :
    review check_41b71eea06fb_50 1 e = positive check_41b71eea06fb_50.mode ↔
    e.scope check_41b71eea06fb_50.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_41b71eea06fb_50 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_41b71eea06fb_50 1 e
set_option maxRecDepth 4096 in
example : tests check_41b71eea06fb_50 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_41b71eea06fb_50 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《四川省推进科技创新中心建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03ce439e2428d
原文节选
第二十二条（节选）　本省会同重庆市加强统筹规划，健全合作机制，协同推进跨区域、跨领域重大事项，采取下列措施共同建设科技创新中心：（一）优化空间布局，合作共建西部科学城、成渝中线科创大走廊、川渝毗邻地区融合创新发展带；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_9d06f69eb09e_22 : Rule :=
  ⟨"本省会同重庆市加强统筹规划，健全合作机制，协同推进跨区域、跨领域重大事项，采取下列措施共同建设科技创新中心", .includeItem, ["优化空间布局，合作共建西部科学城、成渝中线科创大走廊、川渝毗邻地区融合创新发展带"]⟩
theorem rule_9d06f69eb09e_22 (e : Evidence) :
    review check_9d06f69eb09e_22 1 e = positive check_9d06f69eb09e_22.mode ↔
    e.scope check_9d06f69eb09e_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9d06f69eb09e_22 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_9d06f69eb09e_22 1 e
set_option maxRecDepth 4096 in
example : tests check_9d06f69eb09e_22 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_9d06f69eb09e_22 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《四川省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282539616794
原文节选
第四十二条（节选）　违反本条例规定，县级以上地方人民政府及其森林防火指挥机构、林业行政主管部门和其他有关部门及其工作人员，有下列行为之一的，由其上级行政机关或监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分：（一）未按照有关规定编制或修订森林火灾应急预案和应急处置办法的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b96fa3783d71_42 : Rule :=
  ⟨"违反本条例规定，县级以上地方人民政府及其森林防火指挥机构、林业行政主管部门和其他有关部门及其工作人员，有下列行为之一的，由其上级行政机关或监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分", .includeItem, ["未按照有关规定编制或修订森林火灾应急预案和应急处置办法的"]⟩
theorem rule_b96fa3783d71_42 (e : Evidence) :
    review check_b96fa3783d71_42 1 e = positive check_b96fa3783d71_42.mode ↔
    e.scope check_b96fa3783d71_42.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b96fa3783d71_42 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b96fa3783d71_42 1 e
set_option maxRecDepth 4096 in
example : tests check_b96fa3783d71_42 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b96fa3783d71_42 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《四川省民用机场净空及电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817b339584b
原文节选
第八条（节选）　禁止在民用机场净空保护区域内从事下列活动：（一）修建超过民用机场净空障碍物限制高度的建筑物、构筑物或者其他设施；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_1547c0c6a78f_8 : Rule :=
  ⟨"禁止在民用机场净空保护区域内从事下列活动", .ban, ["修建超过民用机场净空障碍物限制高度的建筑物、构筑物或者其他设施"]⟩
theorem rule_1547c0c6a78f_8 (e : Evidence) :
    review check_1547c0c6a78f_8 1 e = positive check_1547c0c6a78f_8.mode ↔
    e.scope check_1547c0c6a78f_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1547c0c6a78f_8 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_1547c0c6a78f_8 1 e
set_option maxRecDepth 4096 in
example : tests check_1547c0c6a78f_8 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_1547c0c6a78f_8 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《四川省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d
原文节选
第二十八条（节选）　在水利工程管理范围内，禁止下列活动：（一）围库造地、围垦种植、建池养殖、家畜家禽养殖等；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_1ef748246169_28 : Rule :=
  ⟨"在水利工程管理范围内，禁止下列活动", .ban, ["围库造地、围垦种植、建池养殖、家畜家禽养殖等"]⟩
theorem rule_1ef748246169_28 (e : Evidence) :
    review check_1ef748246169_28 1 e = positive check_1ef748246169_28.mode ↔
    e.scope check_1ef748246169_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1ef748246169_28 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_1ef748246169_28 1 e
set_option maxRecDepth 4096 in
example : tests check_1ef748246169_28 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_1ef748246169_28 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《四川省水文条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b21d4453ed0
原文节选
第三十一条（节选）　禁止在水文监测环境保护范围内从事下列活动：（一）种植高秆作物、堆放物料、修建建筑物、停靠船只；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_4a58e0a5b1a2_31 : Rule :=
  ⟨"禁止在水文监测环境保护范围内从事下列活动", .ban, ["种植高秆作物、堆放物料、修建建筑物、停靠船只"]⟩
theorem rule_4a58e0a5b1a2_31 (e : Evidence) :
    review check_4a58e0a5b1a2_31 1 e = positive check_4a58e0a5b1a2_31.mode ↔
    e.scope check_4a58e0a5b1a2_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4a58e0a5b1a2_31 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_4a58e0a5b1a2_31 1 e
set_option maxRecDepth 4096 in
example : tests check_4a58e0a5b1a2_31 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_4a58e0a5b1a2_31 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《四川省河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ef5c5605a
原文节选
第十二条（节选）　下列时段为禁采期：（一）主汛期；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_eed328498255_12 : Rule :=
  ⟨"下列时段为禁采期", .includeItem, ["主汛期"]⟩
theorem rule_eed328498255_12 (e : Evidence) :
    review check_eed328498255_12 1 e = positive check_eed328498255_12.mode ↔
    e.scope check_eed328498255_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_eed328498255_12 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_eed328498255_12 1 e
set_option maxRecDepth 4096 in
example : tests check_eed328498255_12 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_eed328498255_12 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《四川省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3
原文节选
第十五条（节选）　下列建设工程应当设置强震动监测设施：（一）核电站和核设施建设工程；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e6dde9287e30_15 : Rule :=
  ⟨"下列建设工程应当设置强震动监测设施", .duty, ["核电站和核设施建设工程"]⟩
theorem rule_e6dde9287e30_15 (e : Evidence) :
    review check_e6dde9287e30_15 1 e = positive check_e6dde9287e30_15.mode ↔
    e.scope check_e6dde9287e30_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e6dde9287e30_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e6dde9287e30_15 1 e
set_option maxRecDepth 4096 in
example : tests check_e6dde9287e30_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e6dde9287e30_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《四川省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3
原文节选
第四十九条（节选）　有关地方人民政府抗震救灾指挥机构应当公告地震可能影响的区域范围和程度，并组织有关部门采取下列应急措施：（一）发布避震通知，必要时组织避震疏散；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e6dde9287e30_49 : Rule :=
  ⟨"有关地方人民政府抗震救灾指挥机构应当公告地震可能影响的区域范围和程度，并组织有关部门采取下列应急措施", .duty, ["发布避震通知，必要时组织避震疏散"]⟩
theorem rule_e6dde9287e30_49 (e : Evidence) :
    review check_e6dde9287e30_49 1 e = positive check_e6dde9287e30_49.mode ↔
    e.scope check_e6dde9287e30_49.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e6dde9287e30_49 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e6dde9287e30_49 1 e
set_option maxRecDepth 4096 in
example : tests check_e6dde9287e30_49 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e6dde9287e30_49 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement

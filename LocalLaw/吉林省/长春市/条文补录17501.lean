import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《长春市农村供水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666957c357ace
原文节选
第二十二条（节选）　供水单位应当建立健全运行管理制度，依法取得取水许可证，并履行下列义务：（一）供水水量、水质符合有关规定，定期检查、维护供水设施，供水设施发生故障时及时组织抢修，保证正常供水；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6c3174938729_22 : Rule :=
  ⟨"供水单位应当建立健全运行管理制度，依法取得取水许可证，并履行下列义务", .includeItem, ["供水水量、水质符合有关规定，定期检查、维护供水设施，供水设施发生故障时及时组织抢修，保证正常供水"]⟩
theorem rule_6c3174938729_22 (e : Evidence) :
    review check_6c3174938729_22 1 e = positive check_6c3174938729_22.mode ↔
    e.scope check_6c3174938729_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6c3174938729_22 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6c3174938729_22 1 e
set_option maxRecDepth 4096 in
example : tests check_6c3174938729_22 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6c3174938729_22 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《长春市农村环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7557f9067983
原文节选
第十六条（节选）　乡（镇）人民政府、街道办事处应当指导村民委员会通过村民会议，将下列事项纳入村规民约：（一）保洁员的管理、保洁费的筹集和使用办法；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b66879de6dcf_16 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处应当指导村民委员会通过村民会议，将下列事项纳入村规民约", .duty, ["保洁员的管理、保洁费的筹集和使用办法"]⟩
theorem rule_b66879de6dcf_16 (e : Evidence) :
    review check_b66879de6dcf_16 1 e = positive check_b66879de6dcf_16.mode ↔
    e.scope check_b66879de6dcf_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b66879de6dcf_16 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b66879de6dcf_16 1 e
set_option maxRecDepth 4096 in
example : tests check_b66879de6dcf_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b66879de6dcf_16 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《长春市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
原文节选
第二十二条（节选）　安全生产管理制度包括下列内容：（一）设立专兼职班组安全员，明确岗位安全生产责任职责；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_df78ac8642fc_22 : Rule :=
  ⟨"安全生产管理制度包括下列内容", .includeItem, ["设立专兼职班组安全员，明确岗位安全生产责任职责"]⟩
theorem rule_df78ac8642fc_22 (e : Evidence) :
    review check_df78ac8642fc_22 1 e = positive check_df78ac8642fc_22.mode ↔
    e.scope check_df78ac8642fc_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_df78ac8642fc_22 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_df78ac8642fc_22 1 e
set_option maxRecDepth 4096 in
example : tests check_df78ac8642fc_22 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_df78ac8642fc_22 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《长春市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
原文节选
第三十六条（节选）　车站、机场、歌舞厅、影剧院、体育场馆、医院、学校、养老院、福利院、托儿所、幼儿园、宾馆、饭店、商场、集贸市场、旅游景区、娱乐场所等人员密集场所，应当符合下列要求：（一）在经营场所设置标志明显的安全出口和符合疏散要求的疏散通道，并确保畅通;
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_df78ac8642fc_36 : Rule :=
  ⟨"车站、机场、歌舞厅、影剧院、体育场馆、医院、学校、养老院、福利院、托儿所、幼儿园、宾馆、饭店、商场、集贸市场、旅游景区、娱乐场所等人员密集场所，应当符合下列要求", .duty, ["在经营场所设置标志明显的安全出口和符合疏散要求的疏散通道，并确保畅通"]⟩
theorem rule_df78ac8642fc_36 (e : Evidence) :
    review check_df78ac8642fc_36 1 e = positive check_df78ac8642fc_36.mode ↔
    e.scope check_df78ac8642fc_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_df78ac8642fc_36 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_df78ac8642fc_36 1 e
set_option maxRecDepth 4096 in
example : tests check_df78ac8642fc_36 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_df78ac8642fc_36 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《长春市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
原文节选
第四十四条（节选）　生产经营单位应当对重大危险源采取下列管理措施：（一）对重大危险源登记建档，安排专门人员实施管控；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_df78ac8642fc_44 : Rule :=
  ⟨"生产经营单位应当对重大危险源采取下列管理措施", .duty, ["对重大危险源登记建档，安排专门人员实施管控"]⟩
theorem rule_df78ac8642fc_44 (e : Evidence) :
    review check_df78ac8642fc_44 1 e = positive check_df78ac8642fc_44.mode ↔
    e.scope check_df78ac8642fc_44.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_df78ac8642fc_44 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_df78ac8642fc_44 1 e
set_option maxRecDepth 4096 in
example : tests check_df78ac8642fc_44 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_df78ac8642fc_44 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《长春市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191742fbe587702
原文节选
第十五条（节选）　申请网络预约出租汽车经营许可，应当向所在地交通运输主管部门提出申请，并具备线上线下服务能力，符合下列条件：（一）具有企业法人资格；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b03e8c085231_15 : Rule :=
  ⟨"申请网络预约出租汽车经营许可，应当向所在地交通运输主管部门提出申请，并具备线上线下服务能力，符合下列条件", .duty, ["具有企业法人资格"]⟩
theorem rule_b03e8c085231_15 (e : Evidence) :
    review check_b03e8c085231_15 1 e = positive check_b03e8c085231_15.mode ↔
    e.scope check_b03e8c085231_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b03e8c085231_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b03e8c085231_15 1 e
set_option maxRecDepth 4096 in
example : tests check_b03e8c085231_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b03e8c085231_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《长春市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188298650b17fa1
原文节选
第二十四条（节选）　取水人退水时应当遵守下列规定：（一）不得向供水水源地一、二级保护区及供水渠道内排放退水；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_16ca5008cc00_24 : Rule :=
  ⟨"取水人退水时应当遵守下列规定", .includeItem, ["不得向供水水源地一、二级保护区及供水渠道内排放退水"]⟩
theorem rule_16ca5008cc00_24 (e : Evidence) :
    review check_16ca5008cc00_24 1 e = positive check_16ca5008cc00_24.mode ↔
    e.scope check_16ca5008cc00_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_16ca5008cc00_24 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_16ca5008cc00_24 1 e
set_option maxRecDepth 4096 in
example : tests check_16ca5008cc00_24 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_16ca5008cc00_24 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《长春市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f1d5f1b0a65
原文节选
第三十一条（节选）　本条例下列用语的含义：（一）雨水年径流总量控制率，是指通过自然与人工强化的渗透、滞蓄、净化等方式控制城市建设下垫面的降雨径流，得到控制的年均降雨量与年均降雨总量的比值。
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_8538a111b5d9_31 : Rule :=
  ⟨"本条例下列用语的含义", .includeItem, ["雨水年径流总量控制率，是指通过自然与人工强化的渗透、滞蓄、净化等方式控制城市建设下垫面的降雨径流，得到控制的年均降雨量与年均降雨总量的比值"]⟩
theorem rule_8538a111b5d9_31 (e : Evidence) :
    review check_8538a111b5d9_31 1 e = positive check_8538a111b5d9_31.mode ↔
    e.scope check_8538a111b5d9_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8538a111b5d9_31 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_8538a111b5d9_31 1 e
set_option maxRecDepth 4096 in
example : tests check_8538a111b5d9_31 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_8538a111b5d9_31 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文节选
第三十四条（节选）　在燃气设施安全保护范围内，禁止从事下列危及燃气设施安全的活动：（一）建设占压地下燃气管线的建筑物、构筑物或者其他设施；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_efdbfeede6b7_34 : Rule :=
  ⟨"在燃气设施安全保护范围内，禁止从事下列危及燃气设施安全的活动", .ban, ["建设占压地下燃气管线的建筑物、构筑物或者其他设施"]⟩
theorem rule_efdbfeede6b7_34 (e : Evidence) :
    review check_efdbfeede6b7_34 1 e = positive check_efdbfeede6b7_34.mode ↔
    e.scope check_efdbfeede6b7_34.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_efdbfeede6b7_34 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_efdbfeede6b7_34 1 e
set_option maxRecDepth 4096 in
example : tests check_efdbfeede6b7_34 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_efdbfeede6b7_34 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《长春市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666aae09c4a5d
原文节选
第四十二条（节选）　违反本条例规定，院前医疗急救机构有下列情形之一的，由卫生健康主管部门责令改正、通报批评、给予警告；对直接负责的主管人员和其他直接责任人员，根据情节轻重，依法给予处分：（一）未执行二十四小时受理急救呼叫；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_ce4d30c74586_42 : Rule :=
  ⟨"违反本条例规定，院前医疗急救机构有下列情形之一的，由卫生健康主管部门责令改正、通报批评、给予警告；对直接负责的主管人员和其他直接责任人员，根据情节轻重，依法给予处分", .includeItem, ["未执行二十四小时受理急救呼叫"]⟩
theorem rule_ce4d30c74586_42 (e : Evidence) :
    review check_ce4d30c74586_42 1 e = positive check_ce4d30c74586_42.mode ↔
    e.scope check_ce4d30c74586_42.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ce4d30c74586_42 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_ce4d30c74586_42 1 e
set_option maxRecDepth 4096 in
example : tests check_ce4d30c74586_42 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_ce4d30c74586_42 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《长春市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666aae09c4a5d
原文节选
第四十五条（节选）　违反本条例规定，有下列行为之一，构成违反治安管理行为的，由公安机关依法予以治安处罚；构成犯罪的，依法追究刑事责任：（一）恶意拨打“120”急救呼叫电话，编造虚假信息干扰院前医疗急救工作；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_ce4d30c74586_45 : Rule :=
  ⟨"违反本条例规定，有下列行为之一，构成违反治安管理行为的，由公安机关依法予以治安处罚；构成犯罪的，依法追究刑事责任", .includeItem, ["恶意拨打“120”急救呼叫电话，编造虚假信息干扰院前医疗急救工作"]⟩
theorem rule_ce4d30c74586_45 (e : Evidence) :
    review check_ce4d30c74586_45 1 e = positive check_ce4d30c74586_45.mode ↔
    e.scope check_ce4d30c74586_45.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ce4d30c74586_45 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_ce4d30c74586_45 1 e
set_option maxRecDepth 4096 in
example : tests check_ce4d30c74586_45 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_ce4d30c74586_45 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《长春市社会科学优秀成果奖励条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887a9403f02
原文节选
第十条（节选）　凡符合下列范围之一的成果，可以申报社会科学优秀成果奖：（一）本市社会科学研究和教学单位、学术团体、政策研究单位、其它工作部门的集体或者个人在规定期间内公开出版或者发表的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_bc76fff56a18_10 : Rule :=
  ⟨"凡符合下列范围之一的成果，可以申报社会科学优秀成果奖", .includeItem, ["本市社会科学研究和教学单位、学术团体、政策研究单位、其它工作部门的集体或者个人在规定期间内公开出版或者发表的"]⟩
theorem rule_bc76fff56a18_10 (e : Evidence) :
    review check_bc76fff56a18_10 1 e = positive check_bc76fff56a18_10.mode ↔
    e.scope check_bc76fff56a18_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bc76fff56a18_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_bc76fff56a18_10 1 e
set_option maxRecDepth 4096 in
example : tests check_bc76fff56a18_10 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_bc76fff56a18_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《长春市肉品管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bbac8087e2cf5
原文节选
第二十条（节选）　禁止任何组织和个人，收购、加工、经营下列肉品：（一）封锁疫区内的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d77b6c85b624_20 : Rule :=
  ⟨"禁止任何组织和个人，收购、加工、经营下列肉品", .includeItem, ["封锁疫区内的"]⟩
theorem rule_d77b6c85b624_20 (e : Evidence) :
    review check_d77b6c85b624_20 1 e = positive check_d77b6c85b624_20.mode ↔
    e.scope check_d77b6c85b624_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d77b6c85b624_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d77b6c85b624_20 1 e
set_option maxRecDepth 4096 in
example : tests check_d77b6c85b624_20 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d77b6c85b624_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement

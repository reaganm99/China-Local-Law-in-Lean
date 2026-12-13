import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第六条（节选）　市人民代表大会常务委员会在市人民代表大会会议举行前，应当做好下列准备工作：（一）决定会议召开日期；
列举首项与共同条件之按项核对列明工作
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_04048ecbfdd0_6 : Rule :=
  ⟨"市人民代表大会常务委员会在市人民代表大会会议举行前，应当做好下列准备工作：", .task, ["决定会议召开日期；"]⟩
theorem rule_04048ecbfdd0_6 (e : Evidence) :
    review check_04048ecbfdd0_6 1 e = positive check_04048ecbfdd0_6.mode ↔
    e.scope check_04048ecbfdd0_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_04048ecbfdd0_6 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_04048ecbfdd0_6 1 e
set_option maxRecDepth 4096 in
example : tests check_04048ecbfdd0_6 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .taskMatch, .taskMatch, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_04048ecbfdd0_6 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南昌市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287ab3f4373a
原文节选
第十二条（节选）　主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任每次大会全体会议的执行主席，并决定下列事项：（一）副秘书长的人选；
列举首项与共同条件之按项核对审议与决定事项
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_04048ecbfdd0_12 : Rule :=
  ⟨"主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任每次大会全体会议的执行主席，并决定下列事项：", .agenda, ["副秘书长的人选；"]⟩
theorem rule_04048ecbfdd0_12 (e : Evidence) :
    review check_04048ecbfdd0_12 1 e = positive check_04048ecbfdd0_12.mode ↔
    e.scope check_04048ecbfdd0_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_04048ecbfdd0_12 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_04048ecbfdd0_12 1 e
set_option maxRecDepth 4096 in
example : tests check_04048ecbfdd0_12 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .agendaMatter, .agendaMatter, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_04048ecbfdd0_12 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第十条（节选）　下列政务信息应当向社会公开：（一）地方性法规、规章和其他规范性文件、政策措施；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f9422a839238_10 : Rule :=
  ⟨"下列政务信息应当向社会公开：", .includeItem, ["地方性法规、规章和其他规范性文件、政策措施；"]⟩
theorem rule_f9422a839238_10 (e : Evidence) :
    review check_f9422a839238_10 1 e = positive check_f9422a839238_10.mode ↔
    e.scope check_f9422a839238_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f9422a839238_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f9422a839238_10 1 e
set_option maxRecDepth 4096 in
example : tests check_f9422a839238_10 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f9422a839238_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第十六条（节选）　行政机关及其工作人员不得有以下行为：（一）履行公务时超出本部门的法定职权，要求企业派车接送，接受企业宴请，提出购买商品、接受有偿服务等不正当要求；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f9422a839238_16 : Rule :=
  ⟨"行政机关及其工作人员不得有以下行为：", .ban, ["履行公务时超出本部门的法定职权，要求企业派车接送，接受企业宴请，提出购买商品、接受有偿服务等不正当要求；"]⟩
theorem rule_f9422a839238_16 (e : Evidence) :
    review check_f9422a839238_16 1 e = positive check_f9422a839238_16.mode ↔
    e.scope check_f9422a839238_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f9422a839238_16 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f9422a839238_16 1 e
set_option maxRecDepth 4096 in
example : tests check_f9422a839238_16 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f9422a839238_16 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第六十三条（节选）　违反本条例规定，有下列行为之一的，由其上级行政机关或者有关行政管理部门责令改正，并可以对直接负责的主管人员和其他直接责任人员依法给予行政处分：（一）对索取书面信息资料拒不提供的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f9422a839238_63 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，由其上级行政机关或者有关行政管理部门责令改正，并可以对直接负责的主管人员和其他直接责任人员依法给予行政处分：", .includeItem, ["对索取书面信息资料拒不提供的；"]⟩
theorem rule_f9422a839238_63 (e : Evidence) :
    review check_f9422a839238_63 1 e = positive check_f9422a839238_63.mode ↔
    e.scope check_f9422a839238_63.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f9422a839238_63 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f9422a839238_63 1 e
set_option maxRecDepth 4096 in
example : tests check_f9422a839238_63 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f9422a839238_63 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南昌市优化投资环境条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b5f2b5c7e
原文节选
第六十四条（节选）　违反本条例规定，有下列行为之一的，由其上级行政机关或者有关行政管理部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予行政处分：（一）超越职权的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f9422a839238_64 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，由其上级行政机关或者有关行政管理部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予行政处分：", .includeItem, ["超越职权的；"]⟩
theorem rule_f9422a839238_64 (e : Evidence) :
    review check_f9422a839238_64 1 e = positive check_f9422a839238_64.mode ↔
    e.scope check_f9422a839238_64.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f9422a839238_64 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f9422a839238_64 1 e
set_option maxRecDepth 4096 in
example : tests check_f9422a839238_64 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f9422a839238_64 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南昌市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281beea65d06
原文节选
第十一条（节选）　市人民代表大会会议期间，市人民代表大会代表依法向市人民代表大会提出并经大会通过列入大会议程的法规案、常务委员会组成人员依法向常务委员会提出并经主任会议决定列入常务委员会会议议程的法规案，需要组织起草的，分别由主席团、常务委员会主任会议决定，并可以按下列规定委托起草：（一）涉及规范地方国家权力机关活动的，由市人民代表大会有关专门委员会或者常务委员会工作机构组织起草；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_3147a4f1ca12_11 : Rule :=
  ⟨"市人民代表大会会议期间，市人民代表大会代表依法向市人民代表大会提出并经大会通过列入大会议程的法规案、常务委员会组成人员依法向常务委员会提出并经主任会议决定列入常务委员会会议议程的法规案，需要组织起草的，分别由主席团、常务委员会主任会议决定，并可以按下列规定委托起草：", .includeItem, ["涉及规范地方国家权力机关活动的，由市人民代表大会有关专门委员会或者常务委员会工作机构组织起草；"]⟩
theorem rule_3147a4f1ca12_11 (e : Evidence) :
    review check_3147a4f1ca12_11 1 e = positive check_3147a4f1ca12_11.mode ↔
    e.scope check_3147a4f1ca12_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3147a4f1ca12_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_3147a4f1ca12_11 1 e
set_option maxRecDepth 4096 in
example : tests check_3147a4f1ca12_11 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_3147a4f1ca12_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南昌市城市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287acadc3749
原文节选
第十六条（节选）　凡投标或者申请从事公共汽车电车客运业务的，必须具备下列条件：（一）有城市公共客运企业资质证明；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_abe2e8cb0423_16 : Rule :=
  ⟨"凡投标或者申请从事公共汽车电车客运业务的，必须具备下列条件：", .duty, ["有城市公共客运企业资质证明；"]⟩
theorem rule_abe2e8cb0423_16 (e : Evidence) :
    review check_abe2e8cb0423_16 1 e = positive check_abe2e8cb0423_16.mode ↔
    e.scope check_abe2e8cb0423_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_abe2e8cb0423_16 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_abe2e8cb0423_16 1 e
set_option maxRecDepth 4096 in
example : tests check_abe2e8cb0423_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_abe2e8cb0423_16 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南昌市城市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287acadc3749
原文节选
第二十二条（节选）　公共汽车电车客运经营者应当遵守下列规定：（一）执行公共汽车电车行业管理标准，教育员工安全行车，规范经营，热情服务；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_abe2e8cb0423_22 : Rule :=
  ⟨"公共汽车电车客运经营者应当遵守下列规定：", .duty, ["执行公共汽车电车行业管理标准，教育员工安全行车，规范经营，热情服务；"]⟩
theorem rule_abe2e8cb0423_22 (e : Evidence) :
    review check_abe2e8cb0423_22 1 e = positive check_abe2e8cb0423_22.mode ↔
    e.scope check_abe2e8cb0423_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_abe2e8cb0423_22 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_abe2e8cb0423_22 1 e
set_option maxRecDepth 4096 in
example : tests check_abe2e8cb0423_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_abe2e8cb0423_22 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南昌市城市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287acadc3749
原文节选
第二十四条（节选）　驾驶员、乘务员应当遵守下列规定：（一）佩戴统一服务标志，衣着整洁，仪表大方，随车携带营运证和服务证件，遵守服务规范；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_abe2e8cb0423_24 : Rule :=
  ⟨"驾驶员、乘务员应当遵守下列规定：", .duty, ["佩戴统一服务标志，衣着整洁，仪表大方，随车携带营运证和服务证件，遵守服务规范；"]⟩
theorem rule_abe2e8cb0423_24 (e : Evidence) :
    review check_abe2e8cb0423_24 1 e = positive check_abe2e8cb0423_24.mode ↔
    e.scope check_abe2e8cb0423_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_abe2e8cb0423_24 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_abe2e8cb0423_24 1 e
set_option maxRecDepth 4096 in
example : tests check_abe2e8cb0423_24 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_abe2e8cb0423_24 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南昌市城市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287acadc3749
原文节选
第三十六条（节选）　违反本条例规定，有下列行为之一的，责令改正，没收其违法所得，并处5000元以上2万元以下罚款：（一）擅自转让公共汽车电车客运线路专营权的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_abe2e8cb0423_36 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，责令改正，没收其违法所得，并处5000元以上2万元以下罚款：", .includeItem, ["擅自转让公共汽车电车客运线路专营权的；"]⟩
theorem rule_abe2e8cb0423_36 (e : Evidence) :
    review check_abe2e8cb0423_36 1 e = positive check_abe2e8cb0423_36.mode ↔
    e.scope check_abe2e8cb0423_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_abe2e8cb0423_36 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_abe2e8cb0423_36 1 e
set_option maxRecDepth 4096 in
example : tests check_abe2e8cb0423_36 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_abe2e8cb0423_36 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南昌市城市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287acadc3749
原文节选
第三十八条（节选）　违反本条例规定，经营者有下列行为之一的，责令改正，拒不改正的，处1000元以上5000元以下罚款：（一）《线路经营权证书》未按照规定进行审验的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_abe2e8cb0423_38 : Rule :=
  ⟨"违反本条例规定，经营者有下列行为之一的，责令改正，拒不改正的，处1000元以上5000元以下罚款：", .includeItem, ["《线路经营权证书》未按照规定进行审验的；"]⟩
theorem rule_abe2e8cb0423_38 (e : Evidence) :
    review check_abe2e8cb0423_38 1 e = positive check_abe2e8cb0423_38.mode ↔
    e.scope check_abe2e8cb0423_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_abe2e8cb0423_38 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_abe2e8cb0423_38 1 e
set_option maxRecDepth 4096 in
example : tests check_abe2e8cb0423_38 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_abe2e8cb0423_38 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南昌市城市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287acadc3749
原文节选
第四十一条（节选）　违反本条例规定，有下列行为之一的，责令改正，并处50元以上200元以下罚款：（一）伪造、涂改、转借乘车票证的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_abe2e8cb0423_41 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，责令改正，并处50元以上200元以下罚款：", .includeItem, ["伪造、涂改、转借乘车票证的；"]⟩
theorem rule_abe2e8cb0423_41 (e : Evidence) :
    review check_abe2e8cb0423_41 1 e = positive check_abe2e8cb0423_41.mode ↔
    e.scope check_abe2e8cb0423_41.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_abe2e8cb0423_41 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_abe2e8cb0423_41 1 e
set_option maxRecDepth 4096 in
example : tests check_abe2e8cb0423_41 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_abe2e8cb0423_41 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南昌市城市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876cc4b34b9
原文节选
第七条（节选）　从事客运服务的企业，必须符合下列条件：（一）有符合规定要求的客运车辆和相应的资金；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0f9b0e745a36_7 : Rule :=
  ⟨"从事客运服务的企业，必须符合下列条件：", .duty, ["有符合规定要求的客运车辆和相应的资金；"]⟩
theorem rule_0f9b0e745a36_7 (e : Evidence) :
    review check_0f9b0e745a36_7 1 e = positive check_0f9b0e745a36_7.mode ↔
    e.scope check_0f9b0e745a36_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0f9b0e745a36_7 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0f9b0e745a36_7 1 e
set_option maxRecDepth 4096 in
example : tests check_0f9b0e745a36_7 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0f9b0e745a36_7 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南昌市城市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876cc4b34b9
原文节选
第八条（节选）　从事客运服务的个体工商户，必须符合下列条件：（一）有本市的常住户口或者暂住证；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0f9b0e745a36_8 : Rule :=
  ⟨"从事客运服务的个体工商户，必须符合下列条件：", .duty, ["有本市的常住户口或者暂住证；"]⟩
theorem rule_0f9b0e745a36_8 (e : Evidence) :
    review check_0f9b0e745a36_8 1 e = positive check_0f9b0e745a36_8.mode ↔
    e.scope check_0f9b0e745a36_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0f9b0e745a36_8 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0f9b0e745a36_8 1 e
set_option maxRecDepth 4096 in
example : tests check_0f9b0e745a36_8 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0f9b0e745a36_8 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南昌市城市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876cc4b34b9
原文节选
第十条（节选）　出租汽车驾驶员必须符合下列条件：（一）有本市的常住户口或者暂住证；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0f9b0e745a36_10 : Rule :=
  ⟨"出租汽车驾驶员必须符合下列条件：", .duty, ["有本市的常住户口或者暂住证；"]⟩
theorem rule_0f9b0e745a36_10 (e : Evidence) :
    review check_0f9b0e745a36_10 1 e = positive check_0f9b0e745a36_10.mode ↔
    e.scope check_0f9b0e745a36_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0f9b0e745a36_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0f9b0e745a36_10 1 e
set_option maxRecDepth 4096 in
example : tests check_0f9b0e745a36_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0f9b0e745a36_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南昌市城市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876cc4b34b9
原文节选
第十五条（节选）　经营者应当对出租汽车驾驶员进行职业道德教育，开展精神文明建设活动，并遵守下列规定：（一）不得将客运服务车辆交给无服务证的人员驾驶；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0f9b0e745a36_15 : Rule :=
  ⟨"经营者应当对出租汽车驾驶员进行职业道德教育，开展精神文明建设活动，并遵守下列规定：", .includeItem, ["不得将客运服务车辆交给无服务证的人员驾驶；"]⟩
theorem rule_0f9b0e745a36_15 (e : Evidence) :
    review check_0f9b0e745a36_15 1 e = positive check_0f9b0e745a36_15.mode ↔
    e.scope check_0f9b0e745a36_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0f9b0e745a36_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0f9b0e745a36_15 1 e
set_option maxRecDepth 4096 in
example : tests check_0f9b0e745a36_15 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0f9b0e745a36_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南昌市城市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876cc4b34b9
原文节选
第十六条（节选）　客运服务车辆必须符合下列规定：（一）车况符合出租汽车运行技术条件，并按照车辆管理机关规定的期限接受检验；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0f9b0e745a36_16 : Rule :=
  ⟨"客运服务车辆必须符合下列规定：", .duty, ["车况符合出租汽车运行技术条件，并按照车辆管理机关规定的期限接受检验；"]⟩
theorem rule_0f9b0e745a36_16 (e : Evidence) :
    review check_0f9b0e745a36_16 1 e = positive check_0f9b0e745a36_16.mode ↔
    e.scope check_0f9b0e745a36_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0f9b0e745a36_16 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0f9b0e745a36_16 1 e
set_option maxRecDepth 4096 in
example : tests check_0f9b0e745a36_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0f9b0e745a36_16 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南昌市城市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876cc4b34b9
原文节选
第二十一条（节选）　乘客应当遵守下列规定：（一）不在车厢内吸烟，不乱扔废弃物，不污损车辆；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0f9b0e745a36_21 : Rule :=
  ⟨"乘客应当遵守下列规定：", .duty, ["不在车厢内吸烟，不乱扔废弃物，不污损车辆；"]⟩
theorem rule_0f9b0e745a36_21 (e : Evidence) :
    review check_0f9b0e745a36_21 1 e = positive check_0f9b0e745a36_21.mode ↔
    e.scope check_0f9b0e745a36_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0f9b0e745a36_21 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0f9b0e745a36_21 1 e
set_option maxRecDepth 4096 in
example : tests check_0f9b0e745a36_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0f9b0e745a36_21 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南昌市城市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876cc4b34b9
原文节选
第二十七条（节选）　租赁服务车辆必须符合下列规定：（一）车况符合出租汽车运行技术条件，并按照车辆管理机关规定的期限接受检验；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0f9b0e745a36_27 : Rule :=
  ⟨"租赁服务车辆必须符合下列规定：", .duty, ["车况符合出租汽车运行技术条件，并按照车辆管理机关规定的期限接受检验；"]⟩
theorem rule_0f9b0e745a36_27 (e : Evidence) :
    review check_0f9b0e745a36_27 1 e = positive check_0f9b0e745a36_27.mode ↔
    e.scope check_0f9b0e745a36_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0f9b0e745a36_27 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0f9b0e745a36_27 1 e
set_option maxRecDepth 4096 in
example : tests check_0f9b0e745a36_27 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0f9b0e745a36_27 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南昌市城市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876cc4b34b9
原文节选
第三十六条（节选）　经营者违反本条例规定，有下列行为之一的，由市交通运输主管部门责令改正，并予以处罚：（一）将客运服务车辆交给无服务证的人员驾驶的，处500元罚款；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0f9b0e745a36_36 : Rule :=
  ⟨"经营者违反本条例规定，有下列行为之一的，由市交通运输主管部门责令改正，并予以处罚：", .includeItem, ["将客运服务车辆交给无服务证的人员驾驶的，处500元罚款；"]⟩
theorem rule_0f9b0e745a36_36 (e : Evidence) :
    review check_0f9b0e745a36_36 1 e = positive check_0f9b0e745a36_36.mode ↔
    e.scope check_0f9b0e745a36_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0f9b0e745a36_36 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0f9b0e745a36_36 1 e
set_option maxRecDepth 4096 in
example : tests check_0f9b0e745a36_36 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0f9b0e745a36_36 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南昌市城市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876cc4b34b9
原文节选
第三十七条（节选）　出租汽车不符合本条例规定，有下列情形之一的，由市交通运输主管部门责令改正，并予以处罚：（一）车身两侧不标明经营者名称和监督电话的，处300元罚款；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0f9b0e745a36_37 : Rule :=
  ⟨"出租汽车不符合本条例规定，有下列情形之一的，由市交通运输主管部门责令改正，并予以处罚：", .includeItem, ["车身两侧不标明经营者名称和监督电话的，处300元罚款；"]⟩
theorem rule_0f9b0e745a36_37 (e : Evidence) :
    review check_0f9b0e745a36_37 1 e = positive check_0f9b0e745a36_37.mode ↔
    e.scope check_0f9b0e745a36_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0f9b0e745a36_37 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0f9b0e745a36_37 1 e
set_option maxRecDepth 4096 in
example : tests check_0f9b0e745a36_37 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0f9b0e745a36_37 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南昌市城市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876cc4b34b9
原文节选
第三十八条（节选）　出租汽车驾驶员违反本条例规定，有下列行为之一的，由市交通运输主管部门予以处罚：（一）不携带城市公共客运交通营运证的，处200元以下罚款；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0f9b0e745a36_38 : Rule :=
  ⟨"出租汽车驾驶员违反本条例规定，有下列行为之一的，由市交通运输主管部门予以处罚：", .includeItem, ["不携带城市公共客运交通营运证的，处200元以下罚款；"]⟩
theorem rule_0f9b0e745a36_38 (e : Evidence) :
    review check_0f9b0e745a36_38 1 e = positive check_0f9b0e745a36_38.mode ↔
    e.scope check_0f9b0e745a36_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0f9b0e745a36_38 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0f9b0e745a36_38 1 e
set_option maxRecDepth 4096 in
example : tests check_0f9b0e745a36_38 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0f9b0e745a36_38 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南昌市城市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a67ac5b61
原文节选
第十三条（节选）　水土保持方案由建设单位或者个人按照以下规定报水行政主管部门同意：（一）占用土地面积在10万平方米以下的建设项目，报县（区）水行政主管部门同意，并报市水行政主管部门备案；
列举首项与共同条件之按项核对办理规定
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_57e9a59c4355_13 : Rule :=
  ⟨"水土保持方案由建设单位或者个人按照以下规定报水行政主管部门同意：", .standard, ["占用土地面积在10万平方米以下的建设项目，报县（区）水行政主管部门同意，并报市水行政主管部门备案；"]⟩
theorem rule_57e9a59c4355_13 (e : Evidence) :
    review check_57e9a59c4355_13 1 e = positive check_57e9a59c4355_13.mode ↔
    e.scope check_57e9a59c4355_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_57e9a59c4355_13 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_57e9a59c4355_13 1 e
set_option maxRecDepth 4096 in
example : tests check_57e9a59c4355_13 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_57e9a59c4355_13 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南昌市安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287369a6315f
原文节选
第十一条（节选）　生产经营单位应当遵守下列安全生产规定：（一）生产经营场所、设施、设备和工艺符合安全生产的要求。
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_4731334622b0_11 : Rule :=
  ⟨"生产经营单位应当遵守下列安全生产规定：", .duty, ["生产经营场所、设施、设备和工艺符合安全生产的要求。"]⟩
theorem rule_4731334622b0_11 (e : Evidence) :
    review check_4731334622b0_11 1 e = positive check_4731334622b0_11.mode ↔
    e.scope check_4731334622b0_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4731334622b0_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_4731334622b0_11 1 e
set_option maxRecDepth 4096 in
example : tests check_4731334622b0_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_4731334622b0_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南昌市安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287369a6315f
原文节选
第十三条（节选）　生产经营单位制定的安全生产规章制度应当包括：（一）安全生产会议制度；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_4731334622b0_13 : Rule :=
  ⟨"生产经营单位制定的安全生产规章制度应当包括：", .includeItem, ["安全生产会议制度；"]⟩
theorem rule_4731334622b0_13 (e : Evidence) :
    review check_4731334622b0_13 1 e = positive check_4731334622b0_13.mode ↔
    e.scope check_4731334622b0_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4731334622b0_13 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_4731334622b0_13 1 e
set_option maxRecDepth 4096 in
example : tests check_4731334622b0_13 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_4731334622b0_13 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南昌市安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287369a6315f
原文节选
第十八条（节选）　安全生产教育和培训主要包括下列内容：（一）安全生产法律、法规、规章、政策和标准；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_4731334622b0_18 : Rule :=
  ⟨"安全生产教育和培训主要包括下列内容：", .includeItem, ["安全生产法律、法规、规章、政策和标准；"]⟩
theorem rule_4731334622b0_18 (e : Evidence) :
    review check_4731334622b0_18 1 e = positive check_4731334622b0_18.mode ↔
    e.scope check_4731334622b0_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4731334622b0_18 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_4731334622b0_18 1 e
set_option maxRecDepth 4096 in
example : tests check_4731334622b0_18 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_4731334622b0_18 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南昌市安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287369a6315f
原文节选
第二十七条（节选）　人员密集的生产经营场所，生产经营单位应当遵守下列规定：（一）在经营场所设有符合紧急疏散要求、标志明显的出口，并保持畅通；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_4731334622b0_27 : Rule :=
  ⟨"人员密集的生产经营场所，生产经营单位应当遵守下列规定：", .duty, ["在经营场所设有符合紧急疏散要求、标志明显的出口，并保持畅通；"]⟩
theorem rule_4731334622b0_27 (e : Evidence) :
    review check_4731334622b0_27 1 e = positive check_4731334622b0_27.mode ↔
    e.scope check_4731334622b0_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4731334622b0_27 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_4731334622b0_27 1 e
set_option maxRecDepth 4096 in
example : tests check_4731334622b0_27 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_4731334622b0_27 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南昌市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287591d53377
原文节选
第二十七条（节选）　在城市桥涵范围内禁止下列行为：（一）在桥上摆摊设点、施工作业、堆放物料；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_626236e74fa5_27 : Rule :=
  ⟨"在城市桥涵范围内禁止下列行为：", .ban, ["在桥上摆摊设点、施工作业、堆放物料；"]⟩
theorem rule_626236e74fa5_27 (e : Evidence) :
    review check_626236e74fa5_27 1 e = positive check_626236e74fa5_27.mode ↔
    e.scope check_626236e74fa5_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_626236e74fa5_27 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_626236e74fa5_27 1 e
set_option maxRecDepth 4096 in
example : tests check_626236e74fa5_27 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_626236e74fa5_27 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南昌市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287591d53377
原文节选
第二十九条（节选）　在城市排水设施范围内禁止下列行为：（一）占压、损坏、堵塞、移动、偷盗排水设施；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_626236e74fa5_29 : Rule :=
  ⟨"在城市排水设施范围内禁止下列行为：", .ban, ["占压、损坏、堵塞、移动、偷盗排水设施；"]⟩
theorem rule_626236e74fa5_29 (e : Evidence) :
    review check_626236e74fa5_29 1 e = positive check_626236e74fa5_29.mode ↔
    e.scope check_626236e74fa5_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_626236e74fa5_29 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_626236e74fa5_29 1 e
set_option maxRecDepth 4096 in
example : tests check_626236e74fa5_29 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_626236e74fa5_29 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南昌市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287591d53377
原文节选
第三十四条（节选）　在城市照明设施范围内禁止下列行为：（一）偷盗、损坏或者擅自拆除、迁移、改动城市照明设施；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_626236e74fa5_34 : Rule :=
  ⟨"在城市照明设施范围内禁止下列行为：", .ban, ["偷盗、损坏或者擅自拆除、迁移、改动城市照明设施；"]⟩
theorem rule_626236e74fa5_34 (e : Evidence) :
    review check_626236e74fa5_34 1 e = positive check_626236e74fa5_34.mode ↔
    e.scope check_626236e74fa5_34.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_626236e74fa5_34 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_626236e74fa5_34 1 e
set_option maxRecDepth 4096 in
example : tests check_626236e74fa5_34 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_626236e74fa5_34 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南昌市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287591d53377
原文节选
第三十八条（节选）　违反本条例规定，有下列情形之一的，由市政行政管理部门或者其他有关部门责令限期改正，可以视情节轻重处以罚款：（一）擅自占用城市道路施工作业、堆放物料，或者擅自占用城市道路设置台阶、门坡、阳台、站台、书报亭、电话亭、治安亭、指路牌、井具、广告牌等的，处城市道路占用费2倍的罚款，但最高不得超过2万元；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_626236e74fa5_38 : Rule :=
  ⟨"违反本条例规定，有下列情形之一的，由市政行政管理部门或者其他有关部门责令限期改正，可以视情节轻重处以罚款：", .includeItem, ["擅自占用城市道路施工作业、堆放物料，或者擅自占用城市道路设置台阶、门坡、阳台、站台、书报亭、电话亭、治安亭、指路牌、井具、广告牌等的，处城市道路占用费2倍的罚款，但最高不得超过2万元；"]⟩
theorem rule_626236e74fa5_38 (e : Evidence) :
    review check_626236e74fa5_38 1 e = positive check_626236e74fa5_38.mode ↔
    e.scope check_626236e74fa5_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_626236e74fa5_38 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_626236e74fa5_38 1 e
set_option maxRecDepth 4096 in
example : tests check_626236e74fa5_38 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_626236e74fa5_38 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南昌市森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a796d5b74
原文节选
第二十一条（节选）　森林公园内禁止下列行为：（一）排放超标准的废水、废气、噪声，倾倒固体废物；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_edc15a268f3c_21 : Rule :=
  ⟨"森林公园内禁止下列行为：", .ban, ["排放超标准的废水、废气、噪声，倾倒固体废物；"]⟩
theorem rule_edc15a268f3c_21 (e : Evidence) :
    review check_edc15a268f3c_21 1 e = positive check_edc15a268f3c_21.mode ↔
    e.scope check_edc15a268f3c_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_edc15a268f3c_21 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_edc15a268f3c_21 1 e
set_option maxRecDepth 4096 in
example : tests check_edc15a268f3c_21 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_edc15a268f3c_21 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南昌市森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a796d5b74
原文节选
第二十四条（节选）　违反本条例规定，有下列行为之一的，由林业行政主管部门或者委托林业公安机构按照下列规定处罚：（一）未经同意或者不按照规定地点从事经营活动的，处50元以上500元以下罚款；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_edc15a268f3c_24 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，由林业行政主管部门或者委托林业公安机构按照下列规定处罚：", .includeItem, ["未经同意或者不按照规定地点从事经营活动的，处50元以上500元以下罚款；"]⟩
theorem rule_edc15a268f3c_24 (e : Evidence) :
    review check_edc15a268f3c_24 1 e = positive check_edc15a268f3c_24.mode ↔
    e.scope check_edc15a268f3c_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_edc15a268f3c_24 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_edc15a268f3c_24 1 e
set_option maxRecDepth 4096 in
example : tests check_edc15a268f3c_24 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_edc15a268f3c_24 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南昌市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b3a5829bb
原文节选
第八条（节选）　在实行火葬地区死亡的人员，除下列情况外，应当实行火葬：（一）按照少数民族丧葬习俗不实行火葬的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0929beb286f5_8 : Rule :=
  ⟨"在实行火葬地区死亡的人员，除下列情况外，应当实行火葬：", .includeItem, ["按照少数民族丧葬习俗不实行火葬的；"]⟩
theorem rule_0929beb286f5_8 (e : Evidence) :
    review check_0929beb286f5_8 1 e = positive check_0929beb286f5_8.mode ↔
    e.scope check_0929beb286f5_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0929beb286f5_8 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0929beb286f5_8 1 e
set_option maxRecDepth 4096 in
example : tests check_0929beb286f5_8 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0929beb286f5_8 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南昌市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b3a5829bb
原文节选
第二十四条（节选）　禁止在下列地区建造坟墓：（一）城市规划区；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0929beb286f5_24 : Rule :=
  ⟨"禁止在下列地区建造坟墓：", .includeItem, ["城市规划区；"]⟩
theorem rule_0929beb286f5_24 (e : Evidence) :
    review check_0929beb286f5_24 1 e = positive check_0929beb286f5_24.mode ↔
    e.scope check_0929beb286f5_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0929beb286f5_24 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0929beb286f5_24 1 e
set_option maxRecDepth 4096 in
example : tests check_0929beb286f5_24 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0929beb286f5_24 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南昌市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b3a5829bb
原文节选
第二十七条（节选）　除国家另有规定外，公墓墓穴占地面积应当符合以下规定：（一）安葬骨灰的单人墓或者双人合葬墓占地面积不得超过1平方米；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0929beb286f5_27 : Rule :=
  ⟨"除国家另有规定外，公墓墓穴占地面积应当符合以下规定：", .includeItem, ["安葬骨灰的单人墓或者双人合葬墓占地面积不得超过1平方米；"]⟩
theorem rule_0929beb286f5_27 (e : Evidence) :
    review check_0929beb286f5_27 1 e = positive check_0929beb286f5_27.mode ↔
    e.scope check_0929beb286f5_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0929beb286f5_27 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0929beb286f5_27 1 e
set_option maxRecDepth 4096 in
example : tests check_0929beb286f5_27 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0929beb286f5_27 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南昌市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286b3a5829bb
原文节选
第三十七条（节选）　违反本条例规定，有下列行为之一的，由民政主管部门会同工商行政管理部门没收违法所得和有关商品或者物品，并处违法所得1倍以上3倍以下罚款：（一）非殡葬服务单位承办对遗体防腐、整容、更衣等业务的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0929beb286f5_37 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，由民政主管部门会同工商行政管理部门没收违法所得和有关商品或者物品，并处违法所得1倍以上3倍以下罚款：", .includeItem, ["非殡葬服务单位承办对遗体防腐、整容、更衣等业务的；"]⟩
theorem rule_0929beb286f5_37 (e : Evidence) :
    review check_0929beb286f5_37 1 e = positive check_0929beb286f5_37.mode ↔
    e.scope check_0929beb286f5_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0929beb286f5_37 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0929beb286f5_37 1 e
set_option maxRecDepth 4096 in
example : tests check_0929beb286f5_37 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0929beb286f5_37 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南昌市滕王阁名胜区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876b022349d
原文节选
第二条（节选）　根据南昌市城市总体规划，滕王阁名胜区保护范围划分为：（一）景区为东至东仿古街（含东大门至滕王阁牌楼的道路），南至南仿古街，西至赣江防洪墙，北至水产码头围墙；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_93f65d7999e0_2 : Rule :=
  ⟨"根据南昌市城市总体规划，滕王阁名胜区保护范围划分为：", .includeItem, ["景区为东至东仿古街（含东大门至滕王阁牌楼的道路），南至南仿古街，西至赣江防洪墙，北至水产码头围墙；"]⟩
theorem rule_93f65d7999e0_2 (e : Evidence) :
    review check_93f65d7999e0_2 1 e = positive check_93f65d7999e0_2.mode ↔
    e.scope check_93f65d7999e0_2.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_93f65d7999e0_2 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_93f65d7999e0_2 1 e
set_option maxRecDepth 4096 in
example : tests check_93f65d7999e0_2 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_93f65d7999e0_2 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南昌市滕王阁名胜区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876b022349d
原文节选
第十七条（节选）　违反本条例规定，有下列行为之一的，由市滕王阁管理部门视情节轻重予以处罚：（一）在景区建筑物、构筑物、树木和陈列品上涂写、刻画的，处50元至100元罚款；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_93f65d7999e0_17 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，由市滕王阁管理部门视情节轻重予以处罚：", .includeItem, ["在景区建筑物、构筑物、树木和陈列品上涂写、刻画的，处50元至100元罚款；"]⟩
theorem rule_93f65d7999e0_17 (e : Evidence) :
    review check_93f65d7999e0_17 1 e = positive check_93f65d7999e0_17.mode ↔
    e.scope check_93f65d7999e0_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_93f65d7999e0_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_93f65d7999e0_17 1 e
set_option maxRecDepth 4096 in
example : tests check_93f65d7999e0_17 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_93f65d7999e0_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南昌市滕王阁名胜区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612876b022349d
原文节选
第十八条（节选）　违反本条例规定，有下列行为之一的，由其主管部门或者上级机关责令改正，并视情节轻重追究有关直接责任人和负责人的责任：（一）擅自改变景区、控制发展区详细规划的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_93f65d7999e0_18 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，由其主管部门或者上级机关责令改正，并视情节轻重追究有关直接责任人和负责人的责任：", .includeItem, ["擅自改变景区、控制发展区详细规划的；"]⟩
theorem rule_93f65d7999e0_18 (e : Evidence) :
    review check_93f65d7999e0_18 1 e = positive check_93f65d7999e0_18.mode ↔
    e.scope check_93f65d7999e0_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_93f65d7999e0_18 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_93f65d7999e0_18 1 e
set_option maxRecDepth 4096 in
example : tests check_93f65d7999e0_18 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_93f65d7999e0_18 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南昌市荣誉市民条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b1c84017f405769b436ec
原文节选
第三条（节选）　凡遵守中华人民共和国宪法和法律法规，并具备下列条件之一的外籍人士、华侨、港澳台同胞以及其他非本市人士，可以被授予荣誉市民称号：（一）在本市经济社会发展、城乡规划建设管理、生态环境保护和资源科学利用等方面提出建议，经采纳后产生重大社会或者经济效益的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_84a2604601ac_3 : Rule :=
  ⟨"凡遵守中华人民共和国宪法和法律法规，并具备下列条件之一的外籍人士、华侨、港澳台同胞以及其他非本市人士，可以被授予荣誉市民称号：", .includeItem, ["在本市经济社会发展、城乡规划建设管理、生态环境保护和资源科学利用等方面提出建议，经采纳后产生重大社会或者经济效益的；"]⟩
theorem rule_84a2604601ac_3 (e : Evidence) :
    review check_84a2604601ac_3 1 e = positive check_84a2604601ac_3.mode ↔
    e.scope check_84a2604601ac_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_84a2604601ac_3 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_84a2604601ac_3 1 e
set_option maxRecDepth 4096 in
example : tests check_84a2604601ac_3 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_84a2604601ac_3 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南昌市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a7dd45b79
原文节选
第八条（节选）　符合下列条件之一的，可以申报见义勇为行为：（一）同正在实施危害国家安全、危害公共安全或者妨害社会管理秩序的违法犯罪行为作斗争的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_9d688e19a9fb_8 : Rule :=
  ⟨"符合下列条件之一的，可以申报见义勇为行为：", .includeItem, ["同正在实施危害国家安全、危害公共安全或者妨害社会管理秩序的违法犯罪行为作斗争的；"]⟩
theorem rule_9d688e19a9fb_8 (e : Evidence) :
    review check_9d688e19a9fb_8 1 e = positive check_9d688e19a9fb_8.mode ↔
    e.scope check_9d688e19a9fb_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9d688e19a9fb_8 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_9d688e19a9fb_8 1 e
set_option maxRecDepth 4096 in
example : tests check_9d688e19a9fb_8 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_9d688e19a9fb_8 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南昌市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a7dd45b79
原文节选
第十三条（节选）　基金通过下列途径筹集：（一）财政拨款；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_9d688e19a9fb_13 : Rule :=
  ⟨"基金通过下列途径筹集：", .includeItem, ["财政拨款；"]⟩
theorem rule_9d688e19a9fb_13 (e : Evidence) :
    review check_9d688e19a9fb_13 1 e = positive check_9d688e19a9fb_13.mode ↔
    e.scope check_9d688e19a9fb_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9d688e19a9fb_13 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_9d688e19a9fb_13 1 e
set_option maxRecDepth 4096 in
example : tests check_9d688e19a9fb_13 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_9d688e19a9fb_13 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南昌市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a7dd45b79
原文节选
第十七条（节选）　市、县（区）人民政府根据见义勇为人员的事迹，给予其下列单项或者多项奖励：（一）通报嘉奖；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_9d688e19a9fb_17 : Rule :=
  ⟨"市、县（区）人民政府根据见义勇为人员的事迹，给予其下列单项或者多项奖励：", .includeItem, ["通报嘉奖；"]⟩
theorem rule_9d688e19a9fb_17 (e : Evidence) :
    review check_9d688e19a9fb_17 1 e = positive check_9d688e19a9fb_17.mode ↔
    e.scope check_9d688e19a9fb_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9d688e19a9fb_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_9d688e19a9fb_17 1 e
set_option maxRecDepth 4096 in
example : tests check_9d688e19a9fb_17 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_9d688e19a9fb_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南昌市轨道交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817ef815890
原文节选
第二十七条（节选）　轨道交通经营单位应当采取下列措施，为乘客提供良好的乘车环境：（一）建立公共卫生管理制度，落实卫生管理措施，保持车站和车厢整洁、卫生，保证空气质量和卫生状况符合国家标准；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_28c96519ed73_27 : Rule :=
  ⟨"轨道交通经营单位应当采取下列措施，为乘客提供良好的乘车环境：", .duty, ["建立公共卫生管理制度，落实卫生管理措施，保持车站和车厢整洁、卫生，保证空气质量和卫生状况符合国家标准；"]⟩
theorem rule_28c96519ed73_27 (e : Evidence) :
    review check_28c96519ed73_27 1 e = positive check_28c96519ed73_27.mode ↔
    e.scope check_28c96519ed73_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_28c96519ed73_27 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_28c96519ed73_27 1 e
set_option maxRecDepth 4096 in
example : tests check_28c96519ed73_27 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_28c96519ed73_27 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南昌市青山湖保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873ad2f31a3
原文节选
第十三条（节选）　在保护区内禁止下列行为：（一）侵占水面、绿地；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_69694ad9599f_13 : Rule :=
  ⟨"在保护区内禁止下列行为：", .ban, ["侵占水面、绿地；"]⟩
theorem rule_69694ad9599f_13 (e : Evidence) :
    review check_69694ad9599f_13 1 e = positive check_69694ad9599f_13.mode ↔
    e.scope check_69694ad9599f_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_69694ad9599f_13 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_69694ad9599f_13 1 e
set_option maxRecDepth 4096 in
example : tests check_69694ad9599f_13 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_69694ad9599f_13 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南昌经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a948a5b96
原文节选
第七条（节选）　南昌经济技术开发区管理委员会（以下简称开发区管委会）受市人民政府委托，对开发区实行统一管理，行使以下职权：（一）根据城市总体规划，会同市城市规划行政主管部门编制开发区详细规划，编制开发区经济、社会发展计划，报市人民政府批准后组织实施；
列举首项与共同条件之按项核对明列职责
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7a9ee90f8115_7 : Rule :=
  ⟨"南昌经济技术开发区管理委员会（以下简称开发区管委会）受市人民政府委托，对开发区实行统一管理，行使以下职权：", .role, ["根据城市总体规划，会同市城市规划行政主管部门编制开发区详细规划，编制开发区经济、社会发展计划，报市人民政府批准后组织实施；"]⟩
theorem rule_7a9ee90f8115_7 (e : Evidence) :
    review check_7a9ee90f8115_7 1 e = positive check_7a9ee90f8115_7.mode ↔
    e.scope check_7a9ee90f8115_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7a9ee90f8115_7 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7a9ee90f8115_7 1 e
set_option maxRecDepth 4096 in
example : tests check_7a9ee90f8115_7 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7a9ee90f8115_7 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《南昌高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c75355d9d
原文节选
第十二条（节选）　鼓励符合下列条件之一的企业进入高新区：（一）国内外高新技术企业；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_047e107cf487_12 : Rule :=
  ⟨"鼓励符合下列条件之一的企业进入高新区：", .includeItem, ["国内外高新技术企业；"]⟩
theorem rule_047e107cf487_12 (e : Evidence) :
    review check_047e107cf487_12 1 e = positive check_047e107cf487_12.mode ↔
    e.scope check_047e107cf487_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_047e107cf487_12 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_047e107cf487_12 1 e
set_option maxRecDepth 4096 in
example : tests check_047e107cf487_12 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_047e107cf487_12 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement

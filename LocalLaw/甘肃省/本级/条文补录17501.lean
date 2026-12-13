import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《甘肃省中小学校安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177051466330610
原文节选
第四十二条（节选）　公安、文化旅游、卫生健康、市场监管、城市管理等部门应当按照各自职责，采取以下措施维护校园周边安全：（一）依法取缔在校园安全保护区范围内设立的歌舞厅、互联网上网服务营业场所、电子游戏等经营场所；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a5c6ea98f137_42 : Rule :=
  ⟨"公安、文化旅游、卫生健康、市场监管、城市管理等部门应当按照各自职责，采取以下措施维护校园周边安全", .duty, ["依法取缔在校园安全保护区范围内设立的歌舞厅、互联网上网服务营业场所、电子游戏等经营场所"]⟩
theorem rule_a5c6ea98f137_42 (e : Evidence) :
    review check_a5c6ea98f137_42 1 e = positive check_a5c6ea98f137_42.mode ↔
    e.scope check_a5c6ea98f137_42.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a5c6ea98f137_42 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a5c6ea98f137_42 1 e
set_option maxRecDepth 4096 in
example : tests check_a5c6ea98f137_42 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a5c6ea98f137_42 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文节选
第十七条（节选）　安全生产费用计入生产成本，由生产经营单位自提自用、专户核算，不得挪作他用，专门用于与本单位安全生产直接相关的下列支出：（一）安全技术措施工程建设；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_2c9bd9d35166_17 : Rule :=
  ⟨"安全生产费用计入生产成本，由生产经营单位自提自用、专户核算，不得挪作他用，专门用于与本单位安全生产直接相关的下列支出", .includeItem, ["安全技术措施工程建设"]⟩
theorem rule_2c9bd9d35166_17 (e : Evidence) :
    review check_2c9bd9d35166_17 1 e = positive check_2c9bd9d35166_17.mode ↔
    e.scope check_2c9bd9d35166_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2c9bd9d35166_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_2c9bd9d35166_17 1 e
set_option maxRecDepth 4096 in
example : tests check_2c9bd9d35166_17 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_2c9bd9d35166_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《甘肃省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c73cf31c10
原文节选
第二十二条（节选）　生产经营单位的生产经营场所应当符合以下要求：（一）通风系统、消防通道、安全出口符合紧急疏散、救援要求；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_2c9bd9d35166_22 : Rule :=
  ⟨"生产经营单位的生产经营场所应当符合以下要求", .duty, ["通风系统、消防通道、安全出口符合紧急疏散、救援要求"]⟩
theorem rule_2c9bd9d35166_22 (e : Evidence) :
    review check_2c9bd9d35166_22 1 e = positive check_2c9bd9d35166_22.mode ↔
    e.scope check_2c9bd9d35166_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2c9bd9d35166_22 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_2c9bd9d35166_22 1 e
set_option maxRecDepth 4096 in
example : tests check_2c9bd9d35166_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_2c9bd9d35166_22 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第三十七条（节选）　宗教活动场所管理组织应当履行以下职责：（一）宣传宪法、法律、法规、规章和政策，团结和教育信教公民；
首项核对明列职责
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_4bc68c1b298e_37 : Rule :=
  ⟨"宗教活动场所管理组织应当履行以下职责", .role, ["宣传宪法、法律、法规、规章和政策，团结和教育信教公民"]⟩
theorem rule_4bc68c1b298e_37 (e : Evidence) :
    review check_4bc68c1b298e_37 1 e = positive check_4bc68c1b298e_37.mode ↔
    e.scope check_4bc68c1b298e_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4bc68c1b298e_37 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_4bc68c1b298e_37 1 e
set_option maxRecDepth 4096 in
example : tests check_4bc68c1b298e_37 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_4bc68c1b298e_37 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《甘肃省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d6d73865
原文节选
第十三条（节选）　下列单位应当制定突发事件具体应急预案：（一）采（选）矿、冶炼企业，建筑施工单位；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_3d2631f4608e_13 : Rule :=
  ⟨"下列单位应当制定突发事件具体应急预案", .includeItem, ["采（选）矿、冶炼企业，建筑施工单位"]⟩
theorem rule_3d2631f4608e_13 (e : Evidence) :
    review check_3d2631f4608e_13 1 e = positive check_3d2631f4608e_13.mode ↔
    e.scope check_3d2631f4608e_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3d2631f4608e_13 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_3d2631f4608e_13 1 e
set_option maxRecDepth 4096 in
example : tests check_3d2631f4608e_13 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_3d2631f4608e_13 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《甘肃省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b69d08e285d0e
原文节选
第五条（节选）　平安建设的主要任务是：（一）维护国家政治安全；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_977271dc10d2_5 : Rule :=
  ⟨"平安建设的主要任务是", .includeItem, ["维护国家政治安全"]⟩
theorem rule_977271dc10d2_5 (e : Evidence) :
    review check_977271dc10d2_5 1 e = positive check_977271dc10d2_5.mode ↔
    e.scope check_977271dc10d2_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_977271dc10d2_5 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_977271dc10d2_5 1 e
set_option maxRecDepth 4096 in
example : tests check_977271dc10d2_5 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_977271dc10d2_5 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《甘肃省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167edb805ee4a49
原文节选
第二十一条（节选）　农作物种子、林木种子、草种子、种畜禽、水产苗种和种养殖广告关于品种名称、生产性能、生长量或者产量、品质、抗性、特殊使用价值、经济价值、适宜种植或者养殖的范围和条件等方面的表述应当真实、清楚、明白，并不得含有下列内容：(一)作科学上无法验证的断言;
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_78669e779933_21 : Rule :=
  ⟨"农作物种子、林木种子、草种子、种畜禽、水产苗种和种养殖广告关于品种名称、生产性能、生长量或者产量、品质、抗性、特殊使用价值、经济价值、适宜种植或者养殖的范围和条件等方面的表述应当真实、清楚、明白，并不得含有下列内容", .includeItem, ["作科学上无法验证的断言"]⟩
theorem rule_78669e779933_21 (e : Evidence) :
    review check_78669e779933_21 1 e = positive check_78669e779933_21.mode ↔
    e.scope check_78669e779933_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_78669e779933_21 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_78669e779933_21 1 e
set_option maxRecDepth 4096 in
example : tests check_78669e779933_21 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_78669e779933_21 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《甘肃省建设工程质量和建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c3487a7973150
原文节选
第二十五条（节选）　施工单位在施工前，应当编制施工组织设计文件，对国家规定的危险性较大的分部分项工程编制专项施工方案，并明确下列内容：（一）与设计要求相适应的施工工艺、施工过程中的质量和安全控制措施以及应急处置预案；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_40eb5e28222a_25 : Rule :=
  ⟨"施工单位在施工前，应当编制施工组织设计文件，对国家规定的危险性较大的分部分项工程编制专项施工方案，并明确下列内容", .duty, ["与设计要求相适应的施工工艺、施工过程中的质量和安全控制措施以及应急处置预案"]⟩
theorem rule_40eb5e28222a_25 (e : Evidence) :
    review check_40eb5e28222a_25 1 e = positive check_40eb5e28222a_25.mode ↔
    e.scope check_40eb5e28222a_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_40eb5e28222a_25 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_40eb5e28222a_25 1 e
set_option maxRecDepth 4096 in
example : tests check_40eb5e28222a_25 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_40eb5e28222a_25 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《甘肃省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c34a05c3d36aa
原文节选
第四十九条（节选）　旅游经营者应当就旅游活动中的下列事项，以明示的方式事先向旅游者作出说明或者警示：（一）正确使用相关设施、设备的方法；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_00a1e21648f1_49 : Rule :=
  ⟨"旅游经营者应当就旅游活动中的下列事项，以明示的方式事先向旅游者作出说明或者警示", .duty, ["正确使用相关设施、设备的方法"]⟩
theorem rule_00a1e21648f1_49 (e : Evidence) :
    review check_00a1e21648f1_49 1 e = positive check_00a1e21648f1_49.mode ↔
    e.scope check_00a1e21648f1_49.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_00a1e21648f1_49 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_00a1e21648f1_49 1 e
set_option maxRecDepth 4096 in
example : tests check_00a1e21648f1_49 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_00a1e21648f1_49 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《甘肃省林木种苗管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657e01d9510cc3
原文节选
第二十九条（节选）　县级以上林业主管部门及其所属的林木种苗管理机构的工作人员依法履行林木种苗监督检查职责时，应当持证上岗，并有权采取下列措施：（一）进入生产经营场所进行现场检查；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_72699bfb0296_29 : Rule :=
  ⟨"县级以上林业主管部门及其所属的林木种苗管理机构的工作人员依法履行林木种苗监督检查职责时，应当持证上岗，并有权采取下列措施", .includeItem, ["进入生产经营场所进行现场检查"]⟩
theorem rule_72699bfb0296_29 (e : Evidence) :
    review check_72699bfb0296_29 1 e = positive check_72699bfb0296_29.mode ↔
    e.scope check_72699bfb0296_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_72699bfb0296_29 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_72699bfb0296_29 1 e
set_option maxRecDepth 4096 in
example : tests check_72699bfb0296_29 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_72699bfb0296_29 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《甘肃省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2330eab5348
原文节选
第三十一条（节选）　县级以上人民政府可以根据气象灾害应急处置需要，组织有关部门采取下列处置措施：（一）划定气象灾害危险区域，组织人员撤离危险区域；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_fbe069d32dbf_31 : Rule :=
  ⟨"县级以上人民政府可以根据气象灾害应急处置需要，组织有关部门采取下列处置措施", .includeItem, ["划定气象灾害危险区域，组织人员撤离危险区域"]⟩
theorem rule_fbe069d32dbf_31 (e : Evidence) :
    review check_fbe069d32dbf_31 1 e = positive check_fbe069d32dbf_31.mode ↔
    e.scope check_fbe069d32dbf_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fbe069d32dbf_31 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_fbe069d32dbf_31 1 e
set_option maxRecDepth 4096 in
example : tests check_fbe069d32dbf_31 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_fbe069d32dbf_31 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《甘肃省水利工程设施管理保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2403e65548e
原文节选
第十条（节选）　水利工程设施管理单位应当结合工程实际，履行下列有关职责：（一）宣传、贯彻有关法律、法规；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a3309b8c371f_10 : Rule :=
  ⟨"水利工程设施管理单位应当结合工程实际，履行下列有关职责", .duty, ["宣传、贯彻有关法律、法规"]⟩
theorem rule_a3309b8c371f_10 (e : Evidence) :
    review check_a3309b8c371f_10 1 e = positive check_a3309b8c371f_10.mode ↔
    e.scope check_a3309b8c371f_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a3309b8c371f_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a3309b8c371f_10 1 e
set_option maxRecDepth 4096 in
example : tests check_a3309b8c371f_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a3309b8c371f_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《甘肃省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04204be1009a6
原文节选
第十四条（节选）　在河道管理范围内进行下列活动，必须报经水行政主管部门批准；涉及其他部门的，由水行政主管部门会同有关部门批准：（一）采砂、取土、淘金、弃置砂石或者淤泥；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e2029201b2bb_14 : Rule :=
  ⟨"在河道管理范围内进行下列活动，必须报经水行政主管部门批准；涉及其他部门的，由水行政主管部门会同有关部门批准", .includeItem, ["采砂、取土、淘金、弃置砂石或者淤泥"]⟩
theorem rule_e2029201b2bb_14 (e : Evidence) :
    review check_e2029201b2bb_14 1 e = positive check_e2029201b2bb_14.mode ↔
    e.scope check_e2029201b2bb_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e2029201b2bb_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e2029201b2bb_14 1 e
set_option maxRecDepth 4096 in
example : tests check_e2029201b2bb_14 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e2029201b2bb_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《甘肃省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c345a5ea730f7
原文节选
第五十八条（节选）　下列单位应当建立单位专职消防队，承担本单位的火灾扑救工作：（一）大型核设施单位、大型发电厂、民用机场；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_94c68ecf1065_58 : Rule :=
  ⟨"下列单位应当建立单位专职消防队，承担本单位的火灾扑救工作", .includeItem, ["大型核设施单位、大型发电厂、民用机场"]⟩
theorem rule_94c68ecf1065_58 (e : Evidence) :
    review check_94c68ecf1065_58 1 e = positive check_94c68ecf1065_58.mode ↔
    e.scope check_94c68ecf1065_58.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_94c68ecf1065_58 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_94c68ecf1065_58 1 e
set_option maxRecDepth 4096 in
example : tests check_94c68ecf1065_58 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_94c68ecf1065_58 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《甘肃省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0dcaa6876203
原文节选
第四十二条（节选）　在燃气设施保护范围内，禁止从事下列危及燃气设施安全的活动：（一）建设占压地下燃气管线的建筑物、构筑物或者其他设施；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_35cd305b4b5f_42 : Rule :=
  ⟨"在燃气设施保护范围内，禁止从事下列危及燃气设施安全的活动", .ban, ["建设占压地下燃气管线的建筑物、构筑物或者其他设施"]⟩
theorem rule_35cd305b4b5f_42 (e : Evidence) :
    review check_35cd305b4b5f_42 1 e = positive check_35cd305b4b5f_42.mode ↔
    e.scope check_35cd305b4b5f_42.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_35cd305b4b5f_42 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_35cd305b4b5f_42 1 e
set_option maxRecDepth 4096 in
example : tests check_35cd305b4b5f_42 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_35cd305b4b5f_42 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《甘肃省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0f84b55090d
原文节选
第二十八条（节选）　任何组织和个人不得实施以下行为：（一）越权查询社会信用信息；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_8569de9331d4_28 : Rule :=
  ⟨"任何组织和个人不得实施以下行为", .ban, ["越权查询社会信用信息"]⟩
theorem rule_8569de9331d4_28 (e : Evidence) :
    review check_8569de9331d4_28 1 e = positive check_8569de9331d4_28.mode ↔
    e.scope check_8569de9331d4_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8569de9331d4_28 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_8569de9331d4_28 1 e
set_option maxRecDepth 4096 in
example : tests check_8569de9331d4_28 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_8569de9331d4_28 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《甘肃省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533d673167da3
原文节选
第十三条（节选）　任何组织或者个人从事下列活动，应当按照有关规定经县级以上人民政府或者有关主管部门批准；有关主管部门应当征求外事、公安边境管理部门和有关机关的意见：（一）在陆地国界中方内侧五百米范围内采矿、勘查等；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_1ee18854a5aa_13 : Rule :=
  ⟨"任何组织或者个人从事下列活动，应当按照有关规定经县级以上人民政府或者有关主管部门批准；有关主管部门应当征求外事、公安边境管理部门和有关机关的意见", .duty, ["在陆地国界中方内侧五百米范围内采矿、勘查等"]⟩
theorem rule_1ee18854a5aa_13 (e : Evidence) :
    review check_1ee18854a5aa_13 1 e = positive check_1ee18854a5aa_13.mode ↔
    e.scope check_1ee18854a5aa_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1ee18854a5aa_13 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_1ee18854a5aa_13 1 e
set_option maxRecDepth 4096 in
example : tests check_1ee18854a5aa_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_1ee18854a5aa_13 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《甘肃省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533d673167da3
原文节选
第十四条（节选）　禁止任何组织或者个人在边境管理区范围内从事下列活动：（一）人为阻止野生动物跨越边界迁徙；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_1ee18854a5aa_14 : Rule :=
  ⟨"禁止任何组织或者个人在边境管理区范围内从事下列活动", .includeItem, ["人为阻止野生动物跨越边界迁徙"]⟩
theorem rule_1ee18854a5aa_14 (e : Evidence) :
    review check_1ee18854a5aa_14 1 e = positive check_1ee18854a5aa_14.mode ↔
    e.scope check_1ee18854a5aa_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1ee18854a5aa_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_1ee18854a5aa_14 1 e
set_option maxRecDepth 4096 in
example : tests check_1ee18854a5aa_14 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_1ee18854a5aa_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《甘肃省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018063b1cf205fa5
原文节选
第四十九条（节选）　地震灾害发生后，县级以上人民政府抗震救灾指挥机构应当立即组织有关部门和单位迅速查清受灾情况，提出地震应急救援力量的配置方案，除采取法律、行政法规规定的紧急措施外，还应当根据救灾需要采取下列紧急措施：（一）撤离危险地区的人员；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6f8d478bc6cb_49 : Rule :=
  ⟨"地震灾害发生后，县级以上人民政府抗震救灾指挥机构应当立即组织有关部门和单位迅速查清受灾情况，提出地震应急救援力量的配置方案，除采取法律、行政法规规定的紧急措施外，还应当根据救灾需要采取下列紧急措施", .duty, ["撤离危险地区的人员"]⟩
theorem rule_6f8d478bc6cb_49 (e : Evidence) :
    review check_6f8d478bc6cb_49 1 e = positive check_6f8d478bc6cb_49.mode ↔
    e.scope check_6f8d478bc6cb_49.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6f8d478bc6cb_49 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6f8d478bc6cb_49 1 e
set_option maxRecDepth 4096 in
example : tests check_6f8d478bc6cb_49 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6f8d478bc6cb_49 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《甘肃省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128121bc952a7
原文节选
第四十三条（节选）　工资专项集体合同包括以下全部或者部分内容：(一)计时工资、计件单价、劳动定额标准；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b260650b176f_43 : Rule :=
  ⟨"工资专项集体合同包括以下全部或者部分内容", .includeItem, ["计时工资、计件单价、劳动定额标准"]⟩
theorem rule_b260650b176f_43 (e : Evidence) :
    review check_b260650b176f_43 1 e = positive check_b260650b176f_43.mode ↔
    e.scope check_b260650b176f_43.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b260650b176f_43 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b260650b176f_43 1 e
set_option maxRecDepth 4096 in
example : tests check_b260650b176f_43 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b260650b176f_43 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement

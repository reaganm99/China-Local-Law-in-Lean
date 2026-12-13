import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第四十七条（节选）　自贸试验区依法采取下列措施推动贸易新业态、新模式发展：（一）与有关部门建立适应跨境电子商务贸易特点的海关、税务、外汇、邮政新机制，支持跨境电子商务创新发展；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_91637a509686_47 : Rule :=
  ⟨"自贸试验区依法采取下列措施推动贸易新业态、新模式发展", .includeItem, ["与有关部门建立适应跨境电子商务贸易特点的海关、税务、外汇、邮政新机制，支持跨境电子商务创新发展"]⟩
theorem rule_91637a509686_47 (e : Evidence) :
    review check_91637a509686_47 1 e = positive check_91637a509686_47.mode ↔
    e.scope check_91637a509686_47.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_91637a509686_47 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_91637a509686_47 1 e
set_option maxRecDepth 4096 in
example : tests check_91637a509686_47 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_91637a509686_47 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《云南省云龙水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13804417b2689
原文节选
第二十五条（节选）　禁止在倒虹吸管、沟埋管、结合井、管理井等输水设施两侧水平外延50米以内，隧道、检修洞两侧水平外延100米以内，输水设施检修专用道路两侧水平外延5米以内的区域实施下列行为：（一）建设影响输水设施安全运行的建筑物、构筑物及其他设施；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_59a511bca632_25 : Rule :=
  ⟨"禁止在倒虹吸管、沟埋管、结合井、管理井等输水设施两侧水平外延50米以内，隧道、检修洞两侧水平外延100米以内，输水设施检修专用道路两侧水平外延5米以内的区域实施下列行为", .includeItem, ["建设影响输水设施安全运行的建筑物、构筑物及其他设施"]⟩
theorem rule_59a511bca632_25 (e : Evidence) :
    review check_59a511bca632_25 1 e = positive check_59a511bca632_25.mode ↔
    e.scope check_59a511bca632_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_59a511bca632_25 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_59a511bca632_25 1 e
set_option maxRecDepth 4096 in
example : tests check_59a511bca632_25 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_59a511bca632_25 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《云南省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca750c0afc
原文节选
第十四条（节选）　发布封锁令的人民政府应当对封锁区采取下列措施：（一）将封锁令的内容公布告知封锁区内的自然人、法人和其他组织；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_423421a802a5_14 : Rule :=
  ⟨"发布封锁令的人民政府应当对封锁区采取下列措施", .duty, ["将封锁令的内容公布告知封锁区内的自然人、法人和其他组织"]⟩
theorem rule_423421a802a5_14 (e : Evidence) :
    review check_423421a802a5_14 1 e = positive check_423421a802a5_14.mode ↔
    e.scope check_423421a802a5_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_423421a802a5_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_423421a802a5_14 1 e
set_option maxRecDepth 4096 in
example : tests check_423421a802a5_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_423421a802a5_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《云南省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a66920eec391d
原文节选
第三十二条（节选）　下列人员应予行使选举权利：（一）被判处有期徒刑、拘役、管制而没有附加剥夺政治权利的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_dbd3652ddcc7_32 : Rule :=
  ⟨"下列人员应予行使选举权利", .includeItem, ["被判处有期徒刑、拘役、管制而没有附加剥夺政治权利的"]⟩
theorem rule_dbd3652ddcc7_32 (e : Evidence) :
    review check_dbd3652ddcc7_32 1 e = positive check_dbd3652ddcc7_32.mode ↔
    e.scope check_dbd3652ddcc7_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_dbd3652ddcc7_32 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_dbd3652ddcc7_32 1 e
set_option maxRecDepth 4096 in
example : tests check_dbd3652ddcc7_32 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_dbd3652ddcc7_32 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《云南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f548c4f4601
原文节选
第二十条（节选）　司法鉴定人执业享有下列权利：（一）查阅、复制与司法鉴定事项有关的资料，必要时询问有关当事人、证人；
首项核对权利行使
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_1e78d0a27883_20 : Rule :=
  ⟨"司法鉴定人执业享有下列权利", .right, ["查阅、复制与司法鉴定事项有关的资料，必要时询问有关当事人、证人"]⟩
theorem rule_1e78d0a27883_20 (e : Evidence) :
    review check_1e78d0a27883_20 1 e = positive check_1e78d0a27883_20.mode ↔
    e.scope check_1e78d0a27883_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1e78d0a27883_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_1e78d0a27883_20 1 e
set_option maxRecDepth 4096 in
example : tests check_1e78d0a27883_20 =
    [.badIndex, .badIndex, .rightMatch, .rightMatch, .rightMatch, .rightMatch, .rightMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_1e78d0a27883_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文节选
第二十一条（节选）　生产经营单位应当按照国家有关规定，办理重大危险源及有关安全措施、应急措施备案，并对重大危险源采取下列管理措施：（一）对重大危险源登记建档；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_2f23ad7f1a9c_21 : Rule :=
  ⟨"生产经营单位应当按照国家有关规定，办理重大危险源及有关安全措施、应急措施备案，并对重大危险源采取下列管理措施", .duty, ["对重大危险源登记建档"]⟩
theorem rule_2f23ad7f1a9c_21 (e : Evidence) :
    review check_2f23ad7f1a9c_21 1 e = positive check_2f23ad7f1a9c_21.mode ↔
    e.scope check_2f23ad7f1a9c_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2f23ad7f1a9c_21 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_2f23ad7f1a9c_21 1 e
set_option maxRecDepth 4096 in
example : tests check_2f23ad7f1a9c_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_2f23ad7f1a9c_21 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《云南省昭通渔洞水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13454a8ba7f22
原文节选
第十四条（节选）　二级保护区内禁止下列行为：（一）新建、改建、扩建排放污染物的建设项目；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_bd7f344690f6_14 : Rule :=
  ⟨"二级保护区内禁止下列行为", .ban, ["新建、改建、扩建排放污染物的建设项目"]⟩
theorem rule_bd7f344690f6_14 (e : Evidence) :
    review check_bd7f344690f6_14 1 e = positive check_bd7f344690f6_14.mode ↔
    e.scope check_bd7f344690f6_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bd7f344690f6_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_bd7f344690f6_14 1 e
set_option maxRecDepth 4096 in
example : tests check_bd7f344690f6_14 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_bd7f344690f6_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《云南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292fcd7f530de
原文节选
第三十三条（节选）　县级以上人民政府根据气象灾害应急处置需要，可以采取下列措施：（一）划定并公告气象灾害危险区域；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f9edccf1ee61_33 : Rule :=
  ⟨"县级以上人民政府根据气象灾害应急处置需要，可以采取下列措施", .includeItem, ["划定并公告气象灾害危险区域"]⟩
theorem rule_f9edccf1ee61_33 (e : Evidence) :
    review check_f9edccf1ee61_33 1 e = positive check_f9edccf1ee61_33.mode ↔
    e.scope check_f9edccf1ee61_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f9edccf1ee61_33 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f9edccf1ee61_33 1 e
set_option maxRecDepth 4096 in
example : tests check_f9edccf1ee61_33 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f9edccf1ee61_33 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《云南省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b886e9e87044
原文节选
第十三条（节选）　发电设施、变电设施的保护范围：（一）发电厂、变电站、换流站、开关站等厂（站）内的设施；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b5cedd6ce132_13 : Rule :=
  ⟨"发电设施、变电设施的保护范围", .includeItem, ["发电厂、变电站、换流站、开关站等厂（站）内的设施"]⟩
theorem rule_b5cedd6ce132_13 (e : Evidence) :
    review check_b5cedd6ce132_13 1 e = positive check_b5cedd6ce132_13.mode ↔
    e.scope check_b5cedd6ce132_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b5cedd6ce132_13 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b5cedd6ce132_13 1 e
set_option maxRecDepth 4096 in
example : tests check_b5cedd6ce132_13 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b5cedd6ce132_13 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《云南省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b886e9e87044
原文节选
第十九条（节选）　禁止任何单位和个人从事下列危害发电设施、变电设施的行为：（一）擅自进入发电厂、变电站、换流站、开关站等厂（站）或者电力调度交易场所；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b5cedd6ce132_19 : Rule :=
  ⟨"禁止任何单位和个人从事下列危害发电设施、变电设施的行为", .ban, ["擅自进入发电厂、变电站、换流站、开关站等厂（站）或者电力调度交易场所"]⟩
theorem rule_b5cedd6ce132_19 (e : Evidence) :
    review check_b5cedd6ce132_19 1 e = positive check_b5cedd6ce132_19.mode ↔
    e.scope check_b5cedd6ce132_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b5cedd6ce132_19 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b5cedd6ce132_19 1 e
set_option maxRecDepth 4096 in
example : tests check_b5cedd6ce132_19 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b5cedd6ce132_19 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《云南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560fcfe513fe4
原文节选
第十条（节选）　下列信息应当依法审慎纳入地方公共信用信息补充目录：（一）涉及商业秘密、个人隐私的信息，以及涉及未成年人、不具备完全民事行为能力的其他自然人的信息，除法律、法规明确规定外，不得纳入公共信用信息范围；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_646339c1cae0_10 : Rule :=
  ⟨"下列信息应当依法审慎纳入地方公共信用信息补充目录", .includeItem, ["涉及商业秘密、个人隐私的信息，以及涉及未成年人、不具备完全民事行为能力的其他自然人的信息，除法律、法规明确规定外，不得纳入公共信用信息范围"]⟩
theorem rule_646339c1cae0_10 (e : Evidence) :
    review check_646339c1cae0_10 1 e = positive check_646339c1cae0_10.mode ↔
    e.scope check_646339c1cae0_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_646339c1cae0_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_646339c1cae0_10 1 e
set_option maxRecDepth 4096 in
example : tests check_646339c1cae0_10 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_646339c1cae0_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《云南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560fcfe513fe4
原文节选
第二十五条（节选）　国家机关和法律、法规授权的具有管理公共事务职能的组织，对按照规定认定的信用状况良好的信用主体，在法定权限范围内可以采取下列激励措施:（一）在行政管理和公共服务中，根据实际情况实施“绿色通道”“先行受理”和“容缺受理”等便利服务；
首项核对可选方式
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_646339c1cae0_25 : Rule :=
  ⟨"国家机关和法律、法规授权的具有管理公共事务职能的组织，对按照规定认定的信用状况良好的信用主体，在法定权限范围内可以采取下列激励措施", .option, ["在行政管理和公共服务中，根据实际情况实施“绿色通道”“先行受理”和“容缺受理”等便利服务"]⟩
theorem rule_646339c1cae0_25 (e : Evidence) :
    review check_646339c1cae0_25 1 e = positive check_646339c1cae0_25.mode ↔
    e.scope check_646339c1cae0_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_646339c1cae0_25 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_646339c1cae0_25 1 e
set_option maxRecDepth 4096 in
example : tests check_646339c1cae0_25 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .optionMatch, .optionMatch, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_646339c1cae0_25 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《云南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f989a7f15
原文节选
第九条（节选）　主要职责是：（一）教育职工及其家属、子女遵守国家法律，自觉维护社会治安秩序和公共安全；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7782c8f83ee5_9 : Rule :=
  ⟨"主要职责是", .includeItem, ["教育职工及其家属、子女遵守国家法律，自觉维护社会治安秩序和公共安全"]⟩
theorem rule_7782c8f83ee5_9 (e : Evidence) :
    review check_7782c8f83ee5_9 1 e = positive check_7782c8f83ee5_9.mode ↔
    e.scope check_7782c8f83ee5_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7782c8f83ee5_9 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7782c8f83ee5_9 1 e
set_option maxRecDepth 4096 in
example : tests check_7782c8f83ee5_9 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7782c8f83ee5_9 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《云南省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1bc2d20ae
原文节选
第三十条（节选）　较大以上突发事件发生后，发生地的县级人民政府应当组织有关部门采取下列措施进行先期处置：（一）实施紧急疏散和救援行动，组织群众开展自救互救；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_52075afc5d6d_30 : Rule :=
  ⟨"较大以上突发事件发生后，发生地的县级人民政府应当组织有关部门采取下列措施进行先期处置", .duty, ["实施紧急疏散和救援行动，组织群众开展自救互救"]⟩
theorem rule_52075afc5d6d_30 (e : Evidence) :
    review check_52075afc5d6d_30 1 e = positive check_52075afc5d6d_30.mode ↔
    e.scope check_52075afc5d6d_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_52075afc5d6d_30 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_52075afc5d6d_30 1 e
set_option maxRecDepth 4096 in
example : tests check_52075afc5d6d_30 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_52075afc5d6d_30 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《云南省艾滋病防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764523c3ac67cc
原文节选
第二十四条（节选）　医疗卫生机构开展日常妇幼保健和疾病防控工作，履行下列职责：（一）对育龄或怀孕妇女及配偶开展防艾知识宣传教育和咨询，引导婚姻登记人群、孕产妇及配偶及时接受相关检测；
首项核对明列职责
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e18947a3f914_24 : Rule :=
  ⟨"医疗卫生机构开展日常妇幼保健和疾病防控工作，履行下列职责", .role, ["对育龄或怀孕妇女及配偶开展防艾知识宣传教育和咨询，引导婚姻登记人群、孕产妇及配偶及时接受相关检测"]⟩
theorem rule_e18947a3f914_24 (e : Evidence) :
    review check_e18947a3f914_24 1 e = positive check_e18947a3f914_24.mode ↔
    e.scope check_e18947a3f914_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e18947a3f914_24 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e18947a3f914_24 1 e
set_option maxRecDepth 4096 in
example : tests check_e18947a3f914_24 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e18947a3f914_24 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《云南省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262bd9dc5332d
原文节选
第二十七条（节选）　本条例所称严重不良行为，是指未成年人实施的有刑法规定、因不满法定刑事责任年龄不予刑事处罚的行为，以及严重危害社会的下列行为：（一）结伙斗殴，追逐、拦截他人，强拿硬要或者任意损毁、占用公私财物等寻衅滋事行为；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_ad2cf94bfbcd_27 : Rule :=
  ⟨"本条例所称严重不良行为，是指未成年人实施的有刑法规定、因不满法定刑事责任年龄不予刑事处罚的行为，以及严重危害社会的下列行为", .includeItem, ["结伙斗殴，追逐、拦截他人，强拿硬要或者任意损毁、占用公私财物等寻衅滋事行为"]⟩
theorem rule_ad2cf94bfbcd_27 (e : Evidence) :
    review check_ad2cf94bfbcd_27 1 e = positive check_ad2cf94bfbcd_27.mode ↔
    e.scope check_ad2cf94bfbcd_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ad2cf94bfbcd_27 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_ad2cf94bfbcd_27 1 e
set_option maxRecDepth 4096 in
example : tests check_ad2cf94bfbcd_27 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_ad2cf94bfbcd_27 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement

import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《陕西省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192f9feecae406b
原文节选
第五条（节选）　人大街道工委根据县级人大常委会的安排，做好下列工作：（一）组织由本辖区选举产生的县级人大代表听取街道办事处关于承办公共服务、公共管理、公共安全等工作，依法履行综合管理、统筹协调、应急处置和行政执法等职责，以及落实民生实事项目情况的报告，并进行评议；
首项核对列明工作
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_87fbb739f86f_5 : Rule :=
  ⟨"人大街道工委根据县级人大常委会的安排，做好下列工作", .task, ["组织由本辖区选举产生的县级人大代表听取街道办事处关于承办公共服务、公共管理、公共安全等工作，依法履行综合管理、统筹协调、应急处置和行政执法等职责，以及落实民生实事项目情况的报告，并进行评议"]⟩
theorem rule_87fbb739f86f_5 (e : Evidence) :
    review check_87fbb739f86f_5 1 e = positive check_87fbb739f86f_5.mode ↔
    e.scope check_87fbb739f86f_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_87fbb739f86f_5 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_87fbb739f86f_5 1 e
set_option maxRecDepth 4096 in
example : tests check_87fbb739f86f_5 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .taskMatch, .taskMatch, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_87fbb739f86f_5 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《陕西省国家建设项目审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb493b073b
原文节选
第三条（节选）　本条例所称国家建设项目是指：（一）政府投资和以政府投资为主的建设项目；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_17f1625481ff_3 : Rule :=
  ⟨"本条例所称国家建设项目是指", .includeItem, ["政府投资和以政府投资为主的建设项目"]⟩
theorem rule_17f1625481ff_3 (e : Evidence) :
    review check_17f1625481ff_3 1 e = positive check_17f1625481ff_3.mode ↔
    e.scope check_17f1625481ff_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_17f1625481ff_3 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_17f1625481ff_3 1 e
set_option maxRecDepth 4096 in
example : tests check_17f1625481ff_3 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_17f1625481ff_3 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《陕西省城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500e50dd0c04
原文节选
第十一条（节选）　城市管理综合执法主管部门集中行使下列行政处罚权：（一）住房城乡建设行政主管部门行使的行政处罚权；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_472d861e4bd9_11 : Rule :=
  ⟨"城市管理综合执法主管部门集中行使下列行政处罚权", .includeItem, ["住房城乡建设行政主管部门行使的行政处罚权"]⟩
theorem rule_472d861e4bd9_11 (e : Evidence) :
    review check_472d861e4bd9_11 1 e = positive check_472d861e4bd9_11.mode ↔
    e.scope check_472d861e4bd9_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_472d861e4bd9_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_472d861e4bd9_11 1 e
set_option maxRecDepth 4096 in
example : tests check_472d861e4bd9_11 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_472d861e4bd9_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《陕西省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166f0c559eb126b
原文节选
第三十四条（节选）　违反本条例规定，在见义勇为奖励和保护工作中，有下列行为之一的，由县级以上人民政府或者有关主管部门责令改正；拒不改正的，对其主要负责人和直接责任人员依法给予政务处分；构成犯罪的，依法追究刑事责任：（一）不及时核实确认见义勇为行为的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_4ca281ff9f8d_34 : Rule :=
  ⟨"违反本条例规定，在见义勇为奖励和保护工作中，有下列行为之一的，由县级以上人民政府或者有关主管部门责令改正；拒不改正的，对其主要负责人和直接责任人员依法给予政务处分；构成犯罪的，依法追究刑事责任", .includeItem, ["不及时核实确认见义勇为行为的"]⟩
theorem rule_4ca281ff9f8d_34 (e : Evidence) :
    review check_4ca281ff9f8d_34 1 e = positive check_4ca281ff9f8d_34.mode ↔
    e.scope check_4ca281ff9f8d_34.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4ca281ff9f8d_34 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_4ca281ff9f8d_34 1 e
set_option maxRecDepth 4096 in
example : tests check_4ca281ff9f8d_34 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_4ca281ff9f8d_34 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《陕西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c328488b812a4
原文节选
第三十九条（节选）　生产经营单位的从业人员应当落实岗位安全责任，履行下列义务：（一）遵守本单位的安全生产规章制度和操作、作业规程；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a97f9804cb12_39 : Rule :=
  ⟨"生产经营单位的从业人员应当落实岗位安全责任，履行下列义务", .duty, ["遵守本单位的安全生产规章制度和操作、作业规程"]⟩
theorem rule_a97f9804cb12_39 (e : Evidence) :
    review check_a97f9804cb12_39 1 e = positive check_a97f9804cb12_39.mode ↔
    e.scope check_a97f9804cb12_39.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a97f9804cb12_39 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a97f9804cb12_39 1 e
set_option maxRecDepth 4096 in
example : tests check_a97f9804cb12_39 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a97f9804cb12_39 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《陕西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a342a2b7d5136
原文节选
第三十三条（节选）　母婴保健服务机构开展母婴保健专项技术服务，应当按照下列规定经卫生健康主管部门许可，取得母婴保健技术服务执业许可证：（一）开展结扎手术、终止妊娠手术、助产技术服务、婚前医学检查、产前筛查的，必须经县级卫生健康主管部门许可。
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_9bcc500c60e1_33 : Rule :=
  ⟨"母婴保健服务机构开展母婴保健专项技术服务，应当按照下列规定经卫生健康主管部门许可，取得母婴保健技术服务执业许可证", .duty, ["开展结扎手术、终止妊娠手术、助产技术服务、婚前医学检查、产前筛查的，必须经县级卫生健康主管部门许可"]⟩
theorem rule_9bcc500c60e1_33 (e : Evidence) :
    review check_9bcc500c60e1_33 1 e = positive check_9bcc500c60e1_33.mode ↔
    e.scope check_9bcc500c60e1_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9bcc500c60e1_33 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_9bcc500c60e1_33 1 e
set_option maxRecDepth 4096 in
example : tests check_9bcc500c60e1_33 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_9bcc500c60e1_33 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第十八条（节选）　〔单位应急预案〕下列单位应当结合工作实际制定具体的突发事件应急预案：（一）矿山、建筑施工单位；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_8aee92e0b832_18 : Rule :=
  ⟨"〔单位应急预案〕下列单位应当结合工作实际制定具体的突发事件应急预案", .includeItem, ["矿山、建筑施工单位"]⟩
theorem rule_8aee92e0b832_18 (e : Evidence) :
    review check_8aee92e0b832_18 1 e = positive check_8aee92e0b832_18.mode ↔
    e.scope check_8aee92e0b832_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8aee92e0b832_18 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_8aee92e0b832_18 1 e
set_option maxRecDepth 4096 in
example : tests check_8aee92e0b832_18 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_8aee92e0b832_18 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《陕西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6b1817c6f70
原文节选
第三十五条（节选）　新兵因下列行为被部队作退回处理的，由有关部门取消、追缴其因被征集服现役而取得的相关荣誉、待遇、抚恤优待以及其他利益：（一）入伍前有犯罪行为或者记录，故意隐瞒的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_bdb3d05b3392_35 : Rule :=
  ⟨"新兵因下列行为被部队作退回处理的，由有关部门取消、追缴其因被征集服现役而取得的相关荣誉、待遇、抚恤优待以及其他利益", .includeItem, ["入伍前有犯罪行为或者记录，故意隐瞒的"]⟩
theorem rule_bdb3d05b3392_35 (e : Evidence) :
    review check_bdb3d05b3392_35 1 e = positive check_bdb3d05b3392_35.mode ↔
    e.scope check_bdb3d05b3392_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bdb3d05b3392_35 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_bdb3d05b3392_35 1 e
set_option maxRecDepth 4096 in
example : tests check_bdb3d05b3392_35 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_bdb3d05b3392_35 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《陕西省放射性污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fc6ef6a79652f
原文节选
第二十二条（节选）　下列涉辐单位应当按照国家规定对停止使用的设施、设备和场所实施退役：（一）使用Ⅰ类、Ⅱ类、Ⅲ类放射源的单位；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_66410aa3f088_22 : Rule :=
  ⟨"下列涉辐单位应当按照国家规定对停止使用的设施、设备和场所实施退役", .duty, ["使用Ⅰ类、Ⅱ类、Ⅲ类放射源的单位"]⟩
theorem rule_66410aa3f088_22 (e : Evidence) :
    review check_66410aa3f088_22 1 e = positive check_66410aa3f088_22.mode ↔
    e.scope check_66410aa3f088_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_66410aa3f088_22 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_66410aa3f088_22 1 e
set_option maxRecDepth 4096 in
example : tests check_66410aa3f088_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_66410aa3f088_22 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《陕西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970f7d5d2478
原文节选
第十六条（节选）　下列单位可以确定为气象灾害防御重点单位：（一）学校、医院、大型商场、体育场馆、火车站、客运车站、地铁站、客运码头、民用机场、旅游景区等人员密集场所的单位或者运行管理单位；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_12e4d23439a2_16 : Rule :=
  ⟨"下列单位可以确定为气象灾害防御重点单位", .includeItem, ["学校、医院、大型商场、体育场馆、火车站、客运车站、地铁站、客运码头、民用机场、旅游景区等人员密集场所的单位或者运行管理单位"]⟩
theorem rule_12e4d23439a2_16 (e : Evidence) :
    review check_12e4d23439a2_16 1 e = positive check_12e4d23439a2_16.mode ↔
    e.scope check_12e4d23439a2_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_12e4d23439a2_16 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_12e4d23439a2_16 1 e
set_option maxRecDepth 4096 in
example : tests check_12e4d23439a2_16 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_12e4d23439a2_16 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《陕西省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a3428dc3b3fd7
原文节选
第十九条（节选）　禁止在航道、港口水域内从事下列活动：（一）养殖、种植；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6a6d80b280cc_19 : Rule :=
  ⟨"禁止在航道、港口水域内从事下列活动", .ban, ["养殖、种植"]⟩
theorem rule_6a6d80b280cc_19 (e : Evidence) :
    review check_6a6d80b280cc_19 1 e = positive check_6a6d80b280cc_19.mode ↔
    e.scope check_6a6d80b280cc_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6a6d80b280cc_19 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6a6d80b280cc_19 1 e
set_option maxRecDepth 4096 in
example : tests check_6a6d80b280cc_19 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6a6d80b280cc_19 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第十五条（节选）　县级以上住房城乡建设主管部门履行下列消防工作职责：（一）依法负责建设工程消防设计审查、建筑材料使用监管、消防验收、备案和抽查工作；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a983eb2c3aed_15 : Rule :=
  ⟨"县级以上住房城乡建设主管部门履行下列消防工作职责", .includeItem, ["依法负责建设工程消防设计审查、建筑材料使用监管、消防验收、备案和抽查工作"]⟩
theorem rule_a983eb2c3aed_15 (e : Evidence) :
    review check_a983eb2c3aed_15 1 e = positive check_a983eb2c3aed_15.mode ↔
    e.scope check_a983eb2c3aed_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a983eb2c3aed_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a983eb2c3aed_15 1 e
set_option maxRecDepth 4096 in
example : tests check_a983eb2c3aed_15 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a983eb2c3aed_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《陕西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d9905390c99
原文节选
第六十条（节选）　下列单位应当建立单位专职消防队，承担本单位的火灾扑救工作：（一）大型核设施单位、大型发电厂、民用机场、大型煤矿、城市轨道交通运营单位；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a983eb2c3aed_60 : Rule :=
  ⟨"下列单位应当建立单位专职消防队，承担本单位的火灾扑救工作", .includeItem, ["大型核设施单位、大型发电厂、民用机场、大型煤矿、城市轨道交通运营单位"]⟩
theorem rule_a983eb2c3aed_60 (e : Evidence) :
    review check_a983eb2c3aed_60 1 e = positive check_a983eb2c3aed_60.mode ↔
    e.scope check_a983eb2c3aed_60.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a983eb2c3aed_60 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a983eb2c3aed_60 1 e
set_option maxRecDepth 4096 in
example : tests check_a983eb2c3aed_60 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a983eb2c3aed_60 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《陕西省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba1e28836106
原文节选
第十一条（节选）　爱国卫生工作实行爱卫会成员部门分工负责制，各成员部门按照下列职责分工，负责本部门承担的爱国卫生工作：（一）发展和改革行政部门负责把爱国卫生事业纳入国民经济和社会发展计划；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_ac633ebc2004_11 : Rule :=
  ⟨"爱国卫生工作实行爱卫会成员部门分工负责制，各成员部门按照下列职责分工，负责本部门承担的爱国卫生工作", .includeItem, ["发展和改革行政部门负责把爱国卫生事业纳入国民经济和社会发展计划"]⟩
theorem rule_ac633ebc2004_11 (e : Evidence) :
    review check_ac633ebc2004_11 1 e = positive check_ac633ebc2004_11.mode ↔
    e.scope check_ac633ebc2004_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ac633ebc2004_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_ac633ebc2004_11 1 e
set_option maxRecDepth 4096 in
example : tests check_ac633ebc2004_11 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_ac633ebc2004_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《陕西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b267193b208f4
原文节选
第三条（节选）　本条例所称畜禽包括：（一）人工饲养的猪、牛、羊等牲畜；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_68a00af2e0b4_3 : Rule :=
  ⟨"本条例所称畜禽包括", .includeItem, ["人工饲养的猪、牛、羊等牲畜"]⟩
theorem rule_68a00af2e0b4_3 (e : Evidence) :
    review check_68a00af2e0b4_3 1 e = positive check_68a00af2e0b4_3.mode ↔
    e.scope check_68a00af2e0b4_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_68a00af2e0b4_3 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_68a00af2e0b4_3 1 e
set_option maxRecDepth 4096 in
example : tests check_68a00af2e0b4_3 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_68a00af2e0b4_3 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《陕西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b267193b208f4
原文节选
第十二条（节选）　符合下列情形的，畜禽定点屠宰厂（场）应当重新申请畜禽定点屠宰证书：（一）迁址新建的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_68a00af2e0b4_12 : Rule :=
  ⟨"符合下列情形的，畜禽定点屠宰厂（场）应当重新申请畜禽定点屠宰证书", .includeItem, ["迁址新建的"]⟩
theorem rule_68a00af2e0b4_12 (e : Evidence) :
    review check_68a00af2e0b4_12 1 e = positive check_68a00af2e0b4_12.mode ↔
    e.scope check_68a00af2e0b4_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_68a00af2e0b4_12 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_68a00af2e0b4_12 1 e
set_option maxRecDepth 4096 in
example : tests check_68a00af2e0b4_12 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_68a00af2e0b4_12 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《陕西省畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b267193b208f4
原文节选
第二十条（节选）　畜禽肉品品质检验主要内容：（一）畜禽健康状况；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_68a00af2e0b4_20 : Rule :=
  ⟨"畜禽肉品品质检验主要内容", .includeItem, ["畜禽健康状况"]⟩
theorem rule_68a00af2e0b4_20 (e : Evidence) :
    review check_68a00af2e0b4_20 1 e = positive check_68a00af2e0b4_20.mode ↔
    e.scope check_68a00af2e0b4_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_68a00af2e0b4_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_68a00af2e0b4_20 1 e
set_option maxRecDepth 4096 in
example : tests check_68a00af2e0b4_20 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_68a00af2e0b4_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《陕西省石峁遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d565d7094
原文节选
第十八条（节选）　石峁遗址保护范围内禁止下列行为：（一）未经批准擅自新建、改建、扩建建筑物、构筑物；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e26d9d33de57_18 : Rule :=
  ⟨"石峁遗址保护范围内禁止下列行为", .ban, ["未经批准擅自新建、改建、扩建建筑物、构筑物"]⟩
theorem rule_e26d9d33de57_18 (e : Evidence) :
    review check_e26d9d33de57_18 1 e = positive check_e26d9d33de57_18.mode ↔
    e.scope check_e26d9d33de57_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e26d9d33de57_18 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e26d9d33de57_18 1 e
set_option maxRecDepth 4096 in
example : tests check_e26d9d33de57_18 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e26d9d33de57_18 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《陕西省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174348461867eea
原文节选
第十条（节选）　申请勘查下列矿产资源，由省人民政府自然资源行政主管部门审批登记，颁发勘查许可证：（一）国务院自然资源行政主管部门审批登记范围以外的矿产资源；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_eca64a133a9b_10 : Rule :=
  ⟨"申请勘查下列矿产资源，由省人民政府自然资源行政主管部门审批登记，颁发勘查许可证", .includeItem, ["国务院自然资源行政主管部门审批登记范围以外的矿产资源"]⟩
theorem rule_eca64a133a9b_10 (e : Evidence) :
    review check_eca64a133a9b_10 1 e = positive check_eca64a133a9b_10.mode ↔
    e.scope check_eca64a133a9b_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_eca64a133a9b_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_eca64a133a9b_10 1 e
set_option maxRecDepth 4096 in
example : tests check_eca64a133a9b_10 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_eca64a133a9b_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《陕西省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba8cfdeb684d
原文节选
第三条（节选）　社会治安综合治理的主要工作是：（一）打击各种危害社会的违法犯罪活动，依法惩处严重危害社会治安的刑事犯罪分子；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_ef23a25d815c_3 : Rule :=
  ⟨"社会治安综合治理的主要工作是", .includeItem, ["打击各种危害社会的违法犯罪活动，依法惩处严重危害社会治安的刑事犯罪分子"]⟩
theorem rule_ef23a25d815c_3 (e : Evidence) :
    review check_ef23a25d815c_3 1 e = positive check_ef23a25d815c_3.mode ↔
    e.scope check_ef23a25d815c_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ef23a25d815c_3 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_ef23a25d815c_3 1 e
set_option maxRecDepth 4096 in
example : tests check_ef23a25d815c_3 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_ef23a25d815c_3 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《陕西省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba8cfdeb684d
原文节选
第十一条（节选）　公安部门在社会治安综合治理工作中的主要职责是：（一）依法查处刑事犯罪活动和违反社会治安管理的行为；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_ef23a25d815c_11 : Rule :=
  ⟨"公安部门在社会治安综合治理工作中的主要职责是", .includeItem, ["依法查处刑事犯罪活动和违反社会治安管理的行为"]⟩
theorem rule_ef23a25d815c_11 (e : Evidence) :
    review check_ef23a25d815c_11 1 e = positive check_ef23a25d815c_11.mode ↔
    e.scope check_ef23a25d815c_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ef23a25d815c_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_ef23a25d815c_11 1 e
set_option maxRecDepth 4096 in
example : tests check_ef23a25d815c_11 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_ef23a25d815c_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《陕西省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba8cfdeb684d
原文节选
第二十二条（节选）　各机关、社会团体、企业事业单位和其他组织，应当依照国家有关法律、法规和本条例的规定，认真落实社会治安综合治理措施，其主要职责是：（一）根据需要设立机构或者确定专职、兼职人员，明确责任；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_ef23a25d815c_22 : Rule :=
  ⟨"各机关、社会团体、企业事业单位和其他组织，应当依照国家有关法律、法规和本条例的规定，认真落实社会治安综合治理措施，其主要职责是", .includeItem, ["根据需要设立机构或者确定专职、兼职人员，明确责任"]⟩
theorem rule_ef23a25d815c_22 (e : Evidence) :
    review check_ef23a25d815c_22 1 e = positive check_ef23a25d815c_22.mode ↔
    e.scope check_ef23a25d815c_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ef23a25d815c_22 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_ef23a25d815c_22 1 e
set_option maxRecDepth 4096 in
example : tests check_ef23a25d815c_22 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_ef23a25d815c_22 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《陕西省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b7d90281034
原文节选
第三十八条（节选）　下列建设工程应当按照有关规定进行地震安全性评价：（一）国家和本省确定的重大建设工程；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0e4ea36d8450_38 : Rule :=
  ⟨"下列建设工程应当按照有关规定进行地震安全性评价", .duty, ["国家和本省确定的重大建设工程"]⟩
theorem rule_0e4ea36d8450_38 (e : Evidence) :
    review check_0e4ea36d8450_38 1 e = positive check_0e4ea36d8450_38.mode ↔
    e.scope check_0e4ea36d8450_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0e4ea36d8450_38 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0e4ea36d8450_38 1 e
set_option maxRecDepth 4096 in
example : tests check_0e4ea36d8450_38 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0e4ea36d8450_38 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《陕西省食品小作坊小餐饮及摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd4f3f89c4642
原文节选
第十五条（节选）　从事食品生产加工的小作坊应当符合下列条件，依法办理市场主体注册登记，并取得食品生产加工小作坊许可证：（一）具有与生产加工的食品品种、数量相适应的固定场所，与有毒、有害场所以及其他污染源保持安全距离;
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_24bcf4fbd2f5_15 : Rule :=
  ⟨"从事食品生产加工的小作坊应当符合下列条件，依法办理市场主体注册登记，并取得食品生产加工小作坊许可证", .duty, ["具有与生产加工的食品品种、数量相适应的固定场所，与有毒、有害场所以及其他污染源保持安全距离"]⟩
theorem rule_24bcf4fbd2f5_15 (e : Evidence) :
    review check_24bcf4fbd2f5_15 1 e = positive check_24bcf4fbd2f5_15.mode ↔
    e.scope check_24bcf4fbd2f5_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_24bcf4fbd2f5_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_24bcf4fbd2f5_15 1 e
set_option maxRecDepth 4096 in
example : tests check_24bcf4fbd2f5_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_24bcf4fbd2f5_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement

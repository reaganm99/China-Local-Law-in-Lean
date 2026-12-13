import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第二十八条（节选）　自贸试验区应当推行下列外汇管理制度改革：（一）在真实、合法交易基础上，区内货物贸易外汇管理分类等级为A类的企业外汇收入无需开立待核查账户；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_717d784f77f3_28 : Rule :=
  ⟨"自贸试验区应当推行下列外汇管理制度改革", .duty, ["在真实、合法交易基础上，区内货物贸易外汇管理分类等级为A类的企业外汇收入无需开立待核查账户"]⟩
theorem rule_717d784f77f3_28 (e : Evidence) :
    review check_717d784f77f3_28 1 e = positive check_717d784f77f3_28.mode ↔
    e.scope check_717d784f77f3_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_717d784f77f3_28 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_717d784f77f3_28 1 e
set_option maxRecDepth 4096 in
example : tests check_717d784f77f3_28 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_717d784f77f3_28 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《辽宁省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1fe608a873ea
原文节选
第五十二条（节选）　开展下列与中医药有关的评审、评估、鉴定等相关活动的，应当成立中医药专家组，或者以中医药专家为主开展：（一）纳入基本医疗保险药品和诊疗项目目录的中药药品、中医诊疗技术评选；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_83c1cf6cfbdb_52 : Rule :=
  ⟨"开展下列与中医药有关的评审、评估、鉴定等相关活动的，应当成立中医药专家组，或者以中医药专家为主开展", .duty, ["纳入基本医疗保险药品和诊疗项目目录的中药药品、中医诊疗技术评选"]⟩
theorem rule_83c1cf6cfbdb_52 (e : Evidence) :
    review check_83c1cf6cfbdb_52 1 e = positive check_83c1cf6cfbdb_52.mode ↔
    e.scope check_83c1cf6cfbdb_52.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_83c1cf6cfbdb_52 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_83c1cf6cfbdb_52 1 e
set_option maxRecDepth 4096 in
example : tests check_83c1cf6cfbdb_52 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_83c1cf6cfbdb_52 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《辽宁省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1fe608a873ea
原文节选
第五十四条（节选）　对有下列情形的组织和个人，由市人民政府或者省中医药主管部门依法给予表彰、奖励：（一）在挖掘民间中医诊疗技术和方药、保护利用珍贵中医药古籍文献方面取得突出成绩的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_83c1cf6cfbdb_54 : Rule :=
  ⟨"对有下列情形的组织和个人，由市人民政府或者省中医药主管部门依法给予表彰、奖励", .includeItem, ["在挖掘民间中医诊疗技术和方药、保护利用珍贵中医药古籍文献方面取得突出成绩的"]⟩
theorem rule_83c1cf6cfbdb_54 (e : Evidence) :
    review check_83c1cf6cfbdb_54 1 e = positive check_83c1cf6cfbdb_54.mode ↔
    e.scope check_83c1cf6cfbdb_54.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_83c1cf6cfbdb_54 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_83c1cf6cfbdb_54 1 e
set_option maxRecDepth 4096 in
example : tests check_83c1cf6cfbdb_54 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_83c1cf6cfbdb_54 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文节选
第六十二条（节选）　各级机关和有关部门、单位及其工作人员在优化营商环境、推进深化改革中探索试验、敢于担当，工作中出现失误错误，但符合下列条件之一的，对有关单位和个人不作负面评价，免予追究责任：（一）符合国家和省确定的改革方向；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_40647c718fb4_62 : Rule :=
  ⟨"各级机关和有关部门、单位及其工作人员在优化营商环境、推进深化改革中探索试验、敢于担当，工作中出现失误错误，但符合下列条件之一的，对有关单位和个人不作负面评价，免予追究责任", .includeItem, ["符合国家和省确定的改革方向"]⟩
theorem rule_40647c718fb4_62 (e : Evidence) :
    review check_40647c718fb4_62 1 e = positive check_40647c718fb4_62.mode ↔
    e.scope check_40647c718fb4_62.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_40647c718fb4_62 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_40647c718fb4_62 1 e
set_option maxRecDepth 4096 in
example : tests check_40647c718fb4_62 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_40647c718fb4_62 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《辽宁省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b377fc7521fd5
原文节选
第十八条（节选）　勤务辅警在人民警察的指挥下，可以协助开展下列工作：（一）接受、处理群众救助；
首项核对可选方式
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_5a79a9060513_18 : Rule :=
  ⟨"勤务辅警在人民警察的指挥下，可以协助开展下列工作", .option, ["接受、处理群众救助"]⟩
theorem rule_5a79a9060513_18 (e : Evidence) :
    review check_5a79a9060513_18 1 e = positive check_5a79a9060513_18.mode ↔
    e.scope check_5a79a9060513_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5a79a9060513_18 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_5a79a9060513_18 1 e
set_option maxRecDepth 4096 in
example : tests check_5a79a9060513_18 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .optionMatch, .optionMatch, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_5a79a9060513_18 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《辽宁省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ed8e12d0b
原文节选
第八条（节选）　地名的更名应遵守下列规定：（一）凡有损我国领土主权和民族尊严的，带有民族歧视性质和妨碍民族团结的，带有侮辱性质的，以及其他违背国家方针、政策的地名，必须更名；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_30a7c90e68c7_8 : Rule :=
  ⟨"地名的更名应遵守下列规定", .duty, ["凡有损我国领土主权和民族尊严的，带有民族歧视性质和妨碍民族团结的，带有侮辱性质的，以及其他违背国家方针、政策的地名，必须更名"]⟩
theorem rule_30a7c90e68c7_8 (e : Evidence) :
    review check_30a7c90e68c7_8 1 e = positive check_30a7c90e68c7_8.mode ↔
    e.scope check_30a7c90e68c7_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_30a7c90e68c7_8 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_30a7c90e68c7_8 1 e
set_option maxRecDepth 4096 in
example : tests check_30a7c90e68c7_8 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_30a7c90e68c7_8 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《辽宁省大伙房饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee1907fb08ba
原文节选
第八条（节选）　在准保护区内，禁止下列活动：（一）新建、扩建对水体污染严重的建设项目；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0d76753d5ac8_8 : Rule :=
  ⟨"在准保护区内，禁止下列活动", .ban, ["新建、扩建对水体污染严重的建设项目"]⟩
theorem rule_0d76753d5ac8_8 (e : Evidence) :
    review check_0d76753d5ac8_8 1 e = positive check_0d76753d5ac8_8.mode ↔
    e.scope check_0d76753d5ac8_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0d76753d5ac8_8 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0d76753d5ac8_8 1 e
set_option maxRecDepth 4096 in
example : tests check_0d76753d5ac8_8 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0d76753d5ac8_8 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《辽宁省学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee237a2dee
原文节选
第四十条（节选）　学校及其教职工违反本条例规定，有下列情形之一的，由学校主管部门责令改正；造成后果的，对学校校长及直接责任人员，由有关部门和学校给予相应的行政处分：（一）使用未经安全技术检验合格的车辆或者聘用不合格驾驶人员的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_343cf70ce6f5_40 : Rule :=
  ⟨"学校及其教职工违反本条例规定，有下列情形之一的，由学校主管部门责令改正；造成后果的，对学校校长及直接责任人员，由有关部门和学校给予相应的行政处分", .includeItem, ["使用未经安全技术检验合格的车辆或者聘用不合格驾驶人员的"]⟩
theorem rule_343cf70ce6f5_40 (e : Evidence) :
    review check_343cf70ce6f5_40 1 e = positive check_343cf70ce6f5_40.mode ↔
    e.scope check_343cf70ce6f5_40.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_343cf70ce6f5_40 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_343cf70ce6f5_40 1 e
set_option maxRecDepth 4096 in
example : tests check_343cf70ce6f5_40 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_343cf70ce6f5_40 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《辽宁省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938
原文节选
第十七条（节选）　生产经营单位的主要负责人对本单位安全生产工作负有下列职责：（一）建立健全并落实本单位全员安全生产责任制，加强安全生产标准化建设；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_bc112a34703f_17 : Rule :=
  ⟨"生产经营单位的主要负责人对本单位安全生产工作负有下列职责", .includeItem, ["建立健全并落实本单位全员安全生产责任制，加强安全生产标准化建设"]⟩
theorem rule_bc112a34703f_17 (e : Evidence) :
    review check_bc112a34703f_17 1 e = positive check_bc112a34703f_17.mode ↔
    e.scope check_bc112a34703f_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bc112a34703f_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_bc112a34703f_17 1 e
set_option maxRecDepth 4096 in
example : tests check_bc112a34703f_17 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_bc112a34703f_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《辽宁省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681fac26d3
原文节选
第四十条（节选）　矿长应当定期向职工代表大会或者职工大会报告安全工作，内容包括：（一）企业安全生产重大决策和安全技术措施计划制定情况；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_8b7aaf407bf8_40 : Rule :=
  ⟨"矿长应当定期向职工代表大会或者职工大会报告安全工作，内容包括", .includeItem, ["企业安全生产重大决策和安全技术措施计划制定情况"]⟩
theorem rule_8b7aaf407bf8_40 (e : Evidence) :
    review check_8b7aaf407bf8_40 1 e = positive check_8b7aaf407bf8_40.mode ↔
    e.scope check_8b7aaf407bf8_40.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8b7aaf407bf8_40 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_8b7aaf407bf8_40 1 e
set_option maxRecDepth 4096 in
example : tests check_8b7aaf407bf8_40 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_8b7aaf407bf8_40 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《辽宁省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128681fac26d3
原文节选
第五十三条（节选）　对有《中华人民共和国矿山安全法》第四十条所列行为之一，应当实施罚款的，分别按下列规定执行：（一）未对职工进行安全教育、培训、分配职工上岗作业的，处以1000元至4万元罚款；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_8b7aaf407bf8_53 : Rule :=
  ⟨"对有《中华人民共和国矿山安全法》第四十条所列行为之一，应当实施罚款的，分别按下列规定执行", .includeItem, ["未对职工进行安全教育、培训、分配职工上岗作业的，处以1000元至4万元罚款"]⟩
theorem rule_8b7aaf407bf8_53 (e : Evidence) :
    review check_8b7aaf407bf8_53 1 e = positive check_8b7aaf407bf8_53.mode ↔
    e.scope check_8b7aaf407bf8_53.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8b7aaf407bf8_53 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_8b7aaf407bf8_53 1 e
set_option maxRecDepth 4096 in
example : tests check_8b7aaf407bf8_53 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_8b7aaf407bf8_53 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《辽宁省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7c5440fc2cce
原文节选
第十条（节选）　全社会鼓励下列弘扬社会正气的行为：（一）见义勇为，为保护国家利益、社会公共利益或者他人的人身、财产安全，依法制止正在实施的违法犯罪等不法侵害行为，勇于参加抢险救灾救人；
首项核对政策支持
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_20b8f0a91543_10 : Rule :=
  ⟨"全社会鼓励下列弘扬社会正气的行为", .support, ["见义勇为，为保护国家利益、社会公共利益或者他人的人身、财产安全，依法制止正在实施的违法犯罪等不法侵害行为，勇于参加抢险救灾救人"]⟩
theorem rule_20b8f0a91543_10 (e : Evidence) :
    review check_20b8f0a91543_10 1 e = positive check_20b8f0a91543_10.mode ↔
    e.scope check_20b8f0a91543_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_20b8f0a91543_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_20b8f0a91543_10 1 e
set_option maxRecDepth 4096 in
example : tests check_20b8f0a91543_10 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_20b8f0a91543_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《辽宁省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7c5440fc2cce
原文节选
第十三条（节选）　公民应当维护公共环境卫生，遵守下列行为规范：（一）不随地吐痰、便溺，不乱丢弃烟头、纸屑、果皮、包装袋、垃圾袋、废旧电池等废弃物；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_20b8f0a91543_13 : Rule :=
  ⟨"公民应当维护公共环境卫生，遵守下列行为规范", .duty, ["不随地吐痰、便溺，不乱丢弃烟头、纸屑、果皮、包装袋、垃圾袋、废旧电池等废弃物"]⟩
theorem rule_20b8f0a91543_13 (e : Evidence) :
    review check_20b8f0a91543_13 1 e = positive check_20b8f0a91543_13.mode ↔
    e.scope check_20b8f0a91543_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_20b8f0a91543_13 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_20b8f0a91543_13 1 e
set_option maxRecDepth 4096 in
example : tests check_20b8f0a91543_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_20b8f0a91543_13 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《辽宁省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d7c5440fc2cce
原文节选
第十九条（节选）　公民应当维护社区文明，遵守下列行为规范：（一）不违规养犬，携犬出户采取束犬链（绳）等安全措施，主动避让他人，即时清除犬只粪便，不进入禁犬区域；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_20b8f0a91543_19 : Rule :=
  ⟨"公民应当维护社区文明，遵守下列行为规范", .duty, ["不违规养犬，携犬出户采取束犬链（绳）等安全措施，主动避让他人，即时清除犬只粪便，不进入禁犬区域"]⟩
theorem rule_20b8f0a91543_19 (e : Evidence) :
    review check_20b8f0a91543_19 1 e = positive check_20b8f0a91543_19.mode ↔
    e.scope check_20b8f0a91543_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_20b8f0a91543_19 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_20b8f0a91543_19 1 e
set_option maxRecDepth 4096 in
example : tests check_20b8f0a91543_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_20b8f0a91543_19 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《辽宁省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819951e0520199521ba0a40156
原文节选
第十四条（节选）　在河道管理范围内进行下列活动，应当报经水行政主管部门批准；涉及其他部门的，由水行政主管部门会同有关部门批准：（一）采砂、取土、淘金、弃置砂石或者淤泥；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_5f86fcfe0080_14 : Rule :=
  ⟨"在河道管理范围内进行下列活动，应当报经水行政主管部门批准；涉及其他部门的，由水行政主管部门会同有关部门批准", .duty, ["采砂、取土、淘金、弃置砂石或者淤泥"]⟩
theorem rule_5f86fcfe0080_14 (e : Evidence) :
    review check_5f86fcfe0080_14 1 e = positive check_5f86fcfe0080_14.mode ↔
    e.scope check_5f86fcfe0080_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5f86fcfe0080_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_5f86fcfe0080_14 1 e
set_option maxRecDepth 4096 in
example : tests check_5f86fcfe0080_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_5f86fcfe0080_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《辽宁省煤矿安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018113f41abe0dc7
原文节选
第八条（节选）　煤矿企业的主要负责人对本煤矿安全生产工作负有下列职责：（一）建立、健全并组织落实本煤矿安全生产责任制；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_80cae21d12f7_8 : Rule :=
  ⟨"煤矿企业的主要负责人对本煤矿安全生产工作负有下列职责", .includeItem, ["建立、健全并组织落实本煤矿安全生产责任制"]⟩
theorem rule_80cae21d12f7_8 (e : Evidence) :
    review check_80cae21d12f7_8 1 e = positive check_80cae21d12f7_8.mode ↔
    e.scope check_80cae21d12f7_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_80cae21d12f7_8 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_80cae21d12f7_8 1 e
set_option maxRecDepth 4096 in
example : tests check_80cae21d12f7_8 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_80cae21d12f7_8 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《辽宁省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016ae988540813cc
原文节选
第九条（节选）　供水单位应当遵守下列卫生管理要求：（一）供水水质符合国家卫生标准；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_cbdfd8f27e8b_9 : Rule :=
  ⟨"供水单位应当遵守下列卫生管理要求", .duty, ["供水水质符合国家卫生标准"]⟩
theorem rule_cbdfd8f27e8b_9 (e : Evidence) :
    review check_cbdfd8f27e8b_9 1 e = positive check_cbdfd8f27e8b_9.mode ↔
    e.scope check_cbdfd8f27e8b_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cbdfd8f27e8b_9 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_cbdfd8f27e8b_9 1 e
set_option maxRecDepth 4096 in
example : tests check_cbdfd8f27e8b_9 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_cbdfd8f27e8b_9 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《辽宁省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff9a92f651e
原文节选
第十一条（节选）　发电、变电设施及其辅助设施的保护范围：（一）发电厂、变电站、换流站、开关站等厂、站内的设施；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_28c7987d7db7_11 : Rule :=
  ⟨"发电、变电设施及其辅助设施的保护范围", .includeItem, ["发电厂、变电站、换流站、开关站等厂、站内的设施"]⟩
theorem rule_28c7987d7db7_11 (e : Evidence) :
    review check_28c7987d7db7_11 1 e = positive check_28c7987d7db7_11.mode ↔
    e.scope check_28c7987d7db7_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_28c7987d7db7_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_28c7987d7db7_11 1 e
set_option maxRecDepth 4096 in
example : tests check_28c7987d7db7_11 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_28c7987d7db7_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《辽宁省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff9a92f651e
原文节选
第二十二条（节选）　任何单位和个人不得从事下列危害发电、变电设施及其辅助设施的行为：（一）闯入发电厂、变电站内扰乱生产和工作秩序，移动、损害标志物；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_28c7987d7db7_22 : Rule :=
  ⟨"任何单位和个人不得从事下列危害发电、变电设施及其辅助设施的行为", .ban, ["闯入发电厂、变电站内扰乱生产和工作秩序，移动、损害标志物"]⟩
theorem rule_28c7987d7db7_22 (e : Evidence) :
    review check_28c7987d7db7_22 1 e = positive check_28c7987d7db7_22.mode ↔
    e.scope check_28c7987d7db7_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_28c7987d7db7_22 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_28c7987d7db7_22 1 e
set_option maxRecDepth 4096 in
example : tests check_28c7987d7db7_22 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_28c7987d7db7_22 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《辽宁省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68dc13d027d
原文节选
第十九条（节选）　电梯使用单位应当建立安全风险分级管控和隐患排查治理双重预防机制，并履行下列安全管理职责：（一）制定安全运行管理制度，建立安全技术档案以数据形式保存，并上传至电梯安全管理服务平台；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e5f1bc90fe6c_19 : Rule :=
  ⟨"电梯使用单位应当建立安全风险分级管控和隐患排查治理双重预防机制，并履行下列安全管理职责", .duty, ["制定安全运行管理制度，建立安全技术档案以数据形式保存，并上传至电梯安全管理服务平台"]⟩
theorem rule_e5f1bc90fe6c_19 (e : Evidence) :
    review check_e5f1bc90fe6c_19 1 e = positive check_e5f1bc90fe6c_19.mode ↔
    e.scope check_e5f1bc90fe6c_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e5f1bc90fe6c_19 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e5f1bc90fe6c_19 1 e
set_option maxRecDepth 4096 in
example : tests check_e5f1bc90fe6c_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e5f1bc90fe6c_19 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《辽宁省畜禽产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a97d219d
原文节选
第二十五条（节选）　禁止收购、屠宰、贮藏、运输下列畜禽产品：（一）含有瘦肉精、三聚氰胺等国家规定禁止使用的药品和其他化合物的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_95a90ad40c50_25 : Rule :=
  ⟨"禁止收购、屠宰、贮藏、运输下列畜禽产品", .includeItem, ["含有瘦肉精、三聚氰胺等国家规定禁止使用的药品和其他化合物的"]⟩
theorem rule_95a90ad40c50_25 (e : Evidence) :
    review check_95a90ad40c50_25 1 e = positive check_95a90ad40c50_25.mode ↔
    e.scope check_95a90ad40c50_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_95a90ad40c50_25 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_95a90ad40c50_25 1 e
set_option maxRecDepth 4096 in
example : tests check_95a90ad40c50_25 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_95a90ad40c50_25 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《辽宁省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
原文节选
第四十八条（节选）　省、市人民政府应当共同推进区域科技创新中心建设，按照下列规定支持重大科技基础设施和科技创新平台建设：（一）依托有条件的科研单位加快布局重大科技基础设施，分别落实建设资金；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7cb127f765c1_48 : Rule :=
  ⟨"省、市人民政府应当共同推进区域科技创新中心建设，按照下列规定支持重大科技基础设施和科技创新平台建设", .includeItem, ["依托有条件的科研单位加快布局重大科技基础设施，分别落实建设资金"]⟩
theorem rule_7cb127f765c1_48 (e : Evidence) :
    review check_7cb127f765c1_48 1 e = positive check_7cb127f765c1_48.mode ↔
    e.scope check_7cb127f765c1_48.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7cb127f765c1_48 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7cb127f765c1_48 1 e
set_option maxRecDepth 4096 in
example : tests check_7cb127f765c1_48 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7cb127f765c1_48 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《辽宁省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a45217cb406d
原文节选
第四条（节选）　省、市、县人民政府应当根据本行政区域服务人口、精神卫生服务资源等情况，分级分类设置精神卫生医疗机构：（一）设区的市至少设置一所精神专科医院或者依托综合医院设置精神专科和病房；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d502d5820df7_4 : Rule :=
  ⟨"省、市、县人民政府应当根据本行政区域服务人口、精神卫生服务资源等情况，分级分类设置精神卫生医疗机构", .includeItem, ["设区的市至少设置一所精神专科医院或者依托综合医院设置精神专科和病房"]⟩
theorem rule_d502d5820df7_4 (e : Evidence) :
    review check_d502d5820df7_4 1 e = positive check_d502d5820df7_4.mode ↔
    e.scope check_d502d5820df7_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d502d5820df7_4 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d502d5820df7_4 1 e
set_option maxRecDepth 4096 in
example : tests check_d502d5820df7_4 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d502d5820df7_4 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《辽宁省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a45217cb406d
原文节选
第十条（节选）　精神卫生医疗机构应当加强资金使用管理，保证各项资金用于合理、必要的医疗、生活服务和医务人员的工资保障支出，按照国家规定的精神障碍分类、诊断标准、治疗规范，对精神障碍患者进行诊断、治疗：（一）对就诊的疑似精神障碍患者，应当按照国家制定或者认可的诊断标准和规范作出诊断；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d502d5820df7_10 : Rule :=
  ⟨"精神卫生医疗机构应当加强资金使用管理，保证各项资金用于合理、必要的医疗、生活服务和医务人员的工资保障支出，按照国家规定的精神障碍分类、诊断标准、治疗规范，对精神障碍患者进行诊断、治疗", .includeItem, ["对就诊的疑似精神障碍患者，应当按照国家制定或者认可的诊断标准和规范作出诊断"]⟩
theorem rule_d502d5820df7_10 (e : Evidence) :
    review check_d502d5820df7_10 1 e = positive check_d502d5820df7_10.mode ↔
    e.scope check_d502d5820df7_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d502d5820df7_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d502d5820df7_10 1 e
set_option maxRecDepth 4096 in
example : tests check_d502d5820df7_10 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d502d5820df7_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《辽宁省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a45217cb406d
原文节选
第十四条（节选）　省卫生健康部门应当建立全省统一的精神卫生大数据管理平台，实时录入、更新精神卫生相关数据信息，推动数字资源共享，为有关政府及其行政部门和社会组织开展流行病学研究、疾病经济负担研究、患者救治救助、分类管理服务等相关工作提供数据支撑：（一）实现行政区域之间、上下级政府之间以及卫生健康、财政、医疗保障、民政、公安等部门之间的数据资源共享；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d502d5820df7_14 : Rule :=
  ⟨"省卫生健康部门应当建立全省统一的精神卫生大数据管理平台，实时录入、更新精神卫生相关数据信息，推动数字资源共享，为有关政府及其行政部门和社会组织开展流行病学研究、疾病经济负担研究、患者救治救助、分类管理服务等相关工作提供数据支撑", .includeItem, ["实现行政区域之间、上下级政府之间以及卫生健康、财政、医疗保障、民政、公安等部门之间的数据资源共享"]⟩
theorem rule_d502d5820df7_14 (e : Evidence) :
    review check_d502d5820df7_14 1 e = positive check_d502d5820df7_14.mode ↔
    e.scope check_d502d5820df7_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d502d5820df7_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d502d5820df7_14 1 e
set_option maxRecDepth 4096 in
example : tests check_d502d5820df7_14 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d502d5820df7_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《辽宁省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a45217cb406d
原文节选
第十五条（节选）　省、市、县人民政府应当完善政策措施，加强辖区内精神卫生监督检查工作，对有关部门承担的精神卫生工作进行考核：（一）卫生健康部门应当对本行政区域内精神卫生医疗机构从事心理咨询、心理治疗、精神障碍诊断和治疗服务进行监督检查，对其服务质量作出评价并及时向社会公布；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d502d5820df7_15 : Rule :=
  ⟨"省、市、县人民政府应当完善政策措施，加强辖区内精神卫生监督检查工作，对有关部门承担的精神卫生工作进行考核", .includeItem, ["卫生健康部门应当对本行政区域内精神卫生医疗机构从事心理咨询、心理治疗、精神障碍诊断和治疗服务进行监督检查，对其服务质量作出评价并及时向社会公布"]⟩
theorem rule_d502d5820df7_15 (e : Evidence) :
    review check_d502d5820df7_15 1 e = positive check_d502d5820df7_15.mode ↔
    e.scope check_d502d5820df7_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d502d5820df7_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d502d5820df7_15 1 e
set_option maxRecDepth 4096 in
example : tests check_d502d5820df7_15 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d502d5820df7_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《辽宁省货物运输车辆超限超载治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e5074b332e1
原文节选
第三十五条（节选）　交通运输、公安机关交通管理等部门及其工作人员违反本条例规定，有下列情形之一的，由其所在单位或者监察机关对直接负责的主管人员和其他直接责任人员，依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）对不符合机动车国家安全技术标准的货运车辆予以注册登记、发放检验合格标志的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_1d06e046d1dc_35 : Rule :=
  ⟨"交通运输、公安机关交通管理等部门及其工作人员违反本条例规定，有下列情形之一的，由其所在单位或者监察机关对直接负责的主管人员和其他直接责任人员，依法给予行政处分；构成犯罪的，依法追究刑事责任", .includeItem, ["对不符合机动车国家安全技术标准的货运车辆予以注册登记、发放检验合格标志的"]⟩
theorem rule_1d06e046d1dc_35 (e : Evidence) :
    review check_1d06e046d1dc_35 1 e = positive check_1d06e046d1dc_35.mode ↔
    e.scope check_1d06e046d1dc_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1d06e046d1dc_35 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_1d06e046d1dc_35 1 e
set_option maxRecDepth 4096 in
example : tests check_1d06e046d1dc_35 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_1d06e046d1dc_35 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《辽宁省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6c6ac2b0362
原文节选
第十九条（节选）　在铁路线路安全保护区内禁止实施以下危及铁路安全的行为：（一）烧荒、放养牲畜、种植影响铁路线路安全和行车瞭望的树木等植物；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6c13638bc8ac_19 : Rule :=
  ⟨"在铁路线路安全保护区内禁止实施以下危及铁路安全的行为", .ban, ["烧荒、放养牲畜、种植影响铁路线路安全和行车瞭望的树木等植物"]⟩
theorem rule_6c13638bc8ac_19 (e : Evidence) :
    review check_6c13638bc8ac_19 1 e = positive check_6c13638bc8ac_19.mode ↔
    e.scope check_6c13638bc8ac_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6c13638bc8ac_19 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6c13638bc8ac_19 1 e
set_option maxRecDepth 4096 in
example : tests check_6c13638bc8ac_19 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6c13638bc8ac_19 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《辽宁省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd1d9f1fa4fec
原文节选
第四十一条（节选）　食品小作坊从事食品生产加工应当符合食品安全标准，并符合下列要求：（一）具有与生产经营的食品品种、规模相适应的生产加工场所，并与有毒、有害场所以及其他污染源保持规定的距离；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7eb974fe22eb_41 : Rule :=
  ⟨"食品小作坊从事食品生产加工应当符合食品安全标准，并符合下列要求", .duty, ["具有与生产经营的食品品种、规模相适应的生产加工场所，并与有毒、有害场所以及其他污染源保持规定的距离"]⟩
theorem rule_7eb974fe22eb_41 (e : Evidence) :
    review check_7eb974fe22eb_41 1 e = positive check_7eb974fe22eb_41.mode ↔
    e.scope check_7eb974fe22eb_41.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7eb974fe22eb_41 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7eb974fe22eb_41 1 e
set_option maxRecDepth 4096 in
example : tests check_7eb974fe22eb_41 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7eb974fe22eb_41 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《辽宁省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192660718095757
原文节选
第十八条（节选）　省、市、县人民政府应当组织有关部门采取以下综合性措施改善和修复黑土地生态环境：（一）农业农村部门会同有关部门，综合运用工程、农艺、化学和生物等措施，分区分类开展盐碱耕地治理和易盐碱化耕地防治，防止黑土地盐碱化、盐渍化。
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_84b33b841b09_18 : Rule :=
  ⟨"省、市、县人民政府应当组织有关部门采取以下综合性措施改善和修复黑土地生态环境", .duty, ["农业农村部门会同有关部门，综合运用工程、农艺、化学和生物等措施，分区分类开展盐碱耕地治理和易盐碱化耕地防治，防止黑土地盐碱化、盐渍化"]⟩
theorem rule_84b33b841b09_18 (e : Evidence) :
    review check_84b33b841b09_18 1 e = positive check_84b33b841b09_18.mode ↔
    e.scope check_84b33b841b09_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_84b33b841b09_18 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_84b33b841b09_18 1 e
set_option maxRecDepth 4096 in
example : tests check_84b33b841b09_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_84b33b841b09_18 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement

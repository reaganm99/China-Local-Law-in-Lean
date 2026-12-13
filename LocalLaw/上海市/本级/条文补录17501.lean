import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《上海市中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39cfd9017b4d1cc7ba11b0
原文节选
第五十二条（节选）　开展下列相关活动时，应当成立中医药评审、评估、鉴定专家组，或者以中医药专家为主开展：（一）纳入基本医疗保险药品和诊疗项目目录的中药药品、中医诊疗技术评选；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_081afdb5775d_52 : Rule :=
  ⟨"开展下列相关活动时，应当成立中医药评审、评估、鉴定专家组，或者以中医药专家为主开展", .duty, ["纳入基本医疗保险药品和诊疗项目目录的中药药品、中医诊疗技术评选"]⟩
theorem rule_081afdb5775d_52 (e : Evidence) :
    review check_081afdb5775d_52 1 e = positive check_081afdb5775d_52.mode ↔
    e.scope check_081afdb5775d_52.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_081afdb5775d_52 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_081afdb5775d_52 1 e
set_option maxRecDepth 4096 in
example : tests check_081afdb5775d_52 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_081afdb5775d_52 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《上海市中小学校学生伤害事故处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fc30c7d2b24
原文节选
第二十四条（节选）　本条例下列用语的含义为：（一）中小学校，是指本市行政区域内符合本市学校设置条件，经市或者区主管部门批准的公办和民办的全日制小学、初级中学、高级中学、中等职业学校和其他中等以下教育教学机构；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_911c981b2ee7_24 : Rule :=
  ⟨"本条例下列用语的含义为", .includeItem, ["中小学校，是指本市行政区域内符合本市学校设置条件，经市或者区主管部门批准的公办和民办的全日制小学、初级中学、高级中学、中等职业学校和其他中等以下教育教学机构"]⟩
theorem rule_911c981b2ee7_24 (e : Evidence) :
    review check_911c981b2ee7_24 1 e = positive check_911c981b2ee7_24.mode ↔
    e.scope check_911c981b2ee7_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_911c981b2ee7_24 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_911c981b2ee7_24 1 e
set_option maxRecDepth 4096 in
example : tests check_911c981b2ee7_24 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_911c981b2ee7_24 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《上海市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb47234d0232
原文节选
第二十六条（节选）　有下列行为之一的，由市或者区绿化行政管理部门责令其停止侵害；造成损失的，应当赔偿，并按环境保护和环境卫生有关规定给予处罚：（一）向公园水体排放不符合排放标准的污水或者向公园水体内倾倒杂物、垃圾的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_90f9289fdf52_26 : Rule :=
  ⟨"有下列行为之一的，由市或者区绿化行政管理部门责令其停止侵害；造成损失的，应当赔偿，并按环境保护和环境卫生有关规定给予处罚", .includeItem, ["向公园水体排放不符合排放标准的污水或者向公园水体内倾倒杂物、垃圾的"]⟩
theorem rule_90f9289fdf52_26 (e : Evidence) :
    review check_90f9289fdf52_26 1 e = positive check_90f9289fdf52_26.mode ↔
    e.scope check_90f9289fdf52_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_90f9289fdf52_26 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_90f9289fdf52_26 1 e
set_option maxRecDepth 4096 in
example : tests check_90f9289fdf52_26 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_90f9289fdf52_26 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文节选
第四十二条（节选）　有下列情形之一的，用人单位应当根据劳动者在本单位工作年限，每满一年给予劳动者本人一个月工资收入的经济补偿：（一）用人单位依据本条例第二十九条规定提出与劳动者解除劳动合同的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0c5515efa38c_42 : Rule :=
  ⟨"有下列情形之一的，用人单位应当根据劳动者在本单位工作年限，每满一年给予劳动者本人一个月工资收入的经济补偿", .includeItem, ["用人单位依据本条例第二十九条规定提出与劳动者解除劳动合同的"]⟩
theorem rule_0c5515efa38c_42 (e : Evidence) :
    review check_0c5515efa38c_42 1 e = positive check_0c5515efa38c_42.mode ↔
    e.scope check_0c5515efa38c_42.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0c5515efa38c_42 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0c5515efa38c_42 1 e
set_option maxRecDepth 4096 in
example : tests check_0c5515efa38c_42 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0c5515efa38c_42 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《上海市区和乡镇人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817c63656c017c78b05bc75e9e
原文节选
第二十四条（节选）　下列人员依法准予行使选举权利：（一）被判处有期徒刑、拘役、管制而没有附加剥夺政治权利的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c4eb1675a11e_24 : Rule :=
  ⟨"下列人员依法准予行使选举权利", .includeItem, ["被判处有期徒刑、拘役、管制而没有附加剥夺政治权利的"]⟩
theorem rule_c4eb1675a11e_24 (e : Evidence) :
    review check_c4eb1675a11e_24 1 e = positive check_c4eb1675a11e_24.mode ↔
    e.scope check_c4eb1675a11e_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c4eb1675a11e_24 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c4eb1675a11e_24 1 e
set_option maxRecDepth 4096 in
example : tests check_c4eb1675a11e_24 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c4eb1675a11e_24 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《上海市反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b84311ad8
原文节选
第十五条（节选）　经营者不得采用下列手段侵犯商业秘密：（一）以盗窃、利诱、胁迫或者其他不正当手段获取权利人的商业秘密；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e8af45c92c0a_15 : Rule :=
  ⟨"经营者不得采用下列手段侵犯商业秘密", .ban, ["以盗窃、利诱、胁迫或者其他不正当手段获取权利人的商业秘密"]⟩
theorem rule_e8af45c92c0a_15 (e : Evidence) :
    review check_e8af45c92c0a_15 1 e = positive check_e8af45c92c0a_15.mode ↔
    e.scope check_e8af45c92c0a_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e8af45c92c0a_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e8af45c92c0a_15 1 e
set_option maxRecDepth 4096 in
example : tests check_e8af45c92c0a_15 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e8af45c92c0a_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《上海市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9
原文节选
第十二条（节选）　个人申请取得司法鉴定人执业证应当具备下列条件：（一）中华人民共和国公民，拥护宪法，遵守法律、法规和社会公德，品行良好。
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_48d2c42b3aa9_12 : Rule :=
  ⟨"个人申请取得司法鉴定人执业证应当具备下列条件", .duty, ["中华人民共和国公民，拥护宪法，遵守法律、法规和社会公德，品行良好"]⟩
theorem rule_48d2c42b3aa9_12 (e : Evidence) :
    review check_48d2c42b3aa9_12 1 e = positive check_48d2c42b3aa9_12.mode ↔
    e.scope check_48d2c42b3aa9_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_48d2c42b3aa9_12 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_48d2c42b3aa9_12 1 e
set_option maxRecDepth 4096 in
example : tests check_48d2c42b3aa9_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_48d2c42b3aa9_12 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文节选
第四十三条（节选）　幼儿园和托育机构、社区托育点聘任（用）从业人员前，应当进行背景调查和健康检查，有以下情形之一的，不得聘任（用）：（一）有犯罪记录的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c1af9d7fab8a_43 : Rule :=
  ⟨"幼儿园和托育机构、社区托育点聘任（用）从业人员前，应当进行背景调查和健康检查，有以下情形之一的，不得聘任（用）", .includeItem, ["有犯罪记录的"]⟩
theorem rule_c1af9d7fab8a_43 (e : Evidence) :
    review check_c1af9d7fab8a_43 1 e = positive check_c1af9d7fab8a_43.mode ↔
    e.scope check_c1af9d7fab8a_43.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c1af9d7fab8a_43 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c1af9d7fab8a_43 1 e
set_option maxRecDepth 4096 in
example : tests check_c1af9d7fab8a_43 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c1af9d7fab8a_43 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《上海市学前教育与托育服务条例》
https://flk.npc.gov.cn/detail?id=ff808181868d642201869789350503eb
原文节选
第六十二条（节选）　幼儿园有下列情形之一的，由教育部门或者有关主管部门责令限期改正，并予以警告；有违法所得的，退还所收费用后没收违法所得；情节严重的，责令停止招生，吊销幼儿园的办学许可证：（一）违反国家和本市规定收取费用，或者克扣、挪用相关费用的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c1af9d7fab8a_62 : Rule :=
  ⟨"幼儿园有下列情形之一的，由教育部门或者有关主管部门责令限期改正，并予以警告；有违法所得的，退还所收费用后没收违法所得；情节严重的，责令停止招生，吊销幼儿园的办学许可证", .includeItem, ["违反国家和本市规定收取费用，或者克扣、挪用相关费用的"]⟩
theorem rule_c1af9d7fab8a_62 (e : Evidence) :
    review check_c1af9d7fab8a_62 1 e = positive check_c1af9d7fab8a_62.mode ↔
    e.scope check_c1af9d7fab8a_62.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c1af9d7fab8a_62 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c1af9d7fab8a_62 1 e
set_option maxRecDepth 4096 in
example : tests check_c1af9d7fab8a_62 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c1af9d7fab8a_62 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《上海市急救医疗服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173e6bbc7bc367a
原文节选
第六十四条（节选）　卫生健康等行政管理部门及其工作人员违反本条例规定，有下列行为之一，造成不良后果的，由所在单位或者监察机关依法对负有直接责任的主管人员和其他直接责任人员给予警告或者记过处分；情节较重的，给予记大过或者降级处分；情节严重的，给予撤职处分：（一）未及时制定院前急救医疗工作规范和质量控制标准；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_28c4a859cadc_64 : Rule :=
  ⟨"卫生健康等行政管理部门及其工作人员违反本条例规定，有下列行为之一，造成不良后果的，由所在单位或者监察机关依法对负有直接责任的主管人员和其他直接责任人员给予警告或者记过处分；情节较重的，给予记大过或者降级处分；情节严重的，给予撤职处分", .includeItem, ["未及时制定院前急救医疗工作规范和质量控制标准"]⟩
theorem rule_28c4a859cadc_64 (e : Evidence) :
    review check_28c4a859cadc_64 1 e = positive check_28c4a859cadc_64.mode ↔
    e.scope check_28c4a859cadc_64.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_28c4a859cadc_64 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_28c4a859cadc_64 1 e
set_option maxRecDepth 4096 in
example : tests check_28c4a859cadc_64 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_28c4a859cadc_64 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《上海市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869273ef1907f1
原文节选
第三十四条（节选）　在河道管理范围内，不得从事下列活动：（一）倾倒工业、农业、建筑等废弃物以及生活垃圾、粪便；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b15b03ef2e8b_34 : Rule :=
  ⟨"在河道管理范围内，不得从事下列活动", .ban, ["倾倒工业、农业、建筑等废弃物以及生活垃圾、粪便"]⟩
theorem rule_b15b03ef2e8b_34 (e : Evidence) :
    review check_b15b03ef2e8b_34 1 e = positive check_b15b03ef2e8b_34.mode ↔
    e.scope check_b15b03ef2e8b_34.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b15b03ef2e8b_34 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b15b03ef2e8b_34 1 e
set_option maxRecDepth 4096 in
example : tests check_b15b03ef2e8b_34 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b15b03ef2e8b_34 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第四十五条（节选）　下列人员应当接受消防安全培训：（一）消防安全管理人员；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7fa2c991aff9_45 : Rule :=
  ⟨"下列人员应当接受消防安全培训", .includeItem, ["消防安全管理人员"]⟩
theorem rule_7fa2c991aff9_45 (e : Evidence) :
    review check_7fa2c991aff9_45 1 e = positive check_7fa2c991aff9_45.mode ↔
    e.scope check_7fa2c991aff9_45.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7fa2c991aff9_45 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7fa2c991aff9_45 1 e
set_option maxRecDepth 4096 in
example : tests check_7fa2c991aff9_45 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7fa2c991aff9_45 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《上海市燃气条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94
原文节选
第四十条（节选）　在燃气设施保护范围内，不得有下列行为：（一）建设占压地下燃气管线的建筑物、构筑物或者其他设施；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_177d5a71248a_40 : Rule :=
  ⟨"在燃气设施保护范围内，不得有下列行为", .ban, ["建设占压地下燃气管线的建筑物、构筑物或者其他设施"]⟩
theorem rule_177d5a71248a_40 (e : Evidence) :
    review check_177d5a71248a_40 1 e = positive check_177d5a71248a_40.mode ↔
    e.scope check_177d5a71248a_40.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_177d5a71248a_40 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_177d5a71248a_40 1 e
set_option maxRecDepth 4096 in
example : tests check_177d5a71248a_40 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_177d5a71248a_40 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《上海市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f541bbcdc55fc
原文节选
第六条（节选）　市卫生健康部门是本市行政区域内献血工作的主管部门，其主要职责是：（一）拟订本市年度献血计划，督促、检查献血计划的实施；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_467b73f31d73_6 : Rule :=
  ⟨"市卫生健康部门是本市行政区域内献血工作的主管部门，其主要职责是", .includeItem, ["拟订本市年度献血计划，督促、检查献血计划的实施"]⟩
theorem rule_467b73f31d73_6 (e : Evidence) :
    review check_467b73f31d73_6 1 e = positive check_467b73f31d73_6.mode ↔
    e.scope check_467b73f31d73_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_467b73f31d73_6 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_467b73f31d73_6 1 e
set_option maxRecDepth 4096 in
example : tests check_467b73f31d73_6 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_467b73f31d73_6 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《上海市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f541bbcdc55fc
原文节选
第七条（节选）　区卫生健康部门负责管辖范围内献血的监督管理工作，其主要职责是：（一）根椐本市年度献血计划，拟订本区的年度献血实施计划，安排、指导和督促献血实施计划的落实；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_467b73f31d73_7 : Rule :=
  ⟨"区卫生健康部门负责管辖范围内献血的监督管理工作，其主要职责是", .includeItem, ["根椐本市年度献血计划，拟订本区的年度献血实施计划，安排、指导和督促献血实施计划的落实"]⟩
theorem rule_467b73f31d73_7 (e : Evidence) :
    review check_467b73f31d73_7 1 e = positive check_467b73f31d73_7.mode ↔
    e.scope check_467b73f31d73_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_467b73f31d73_7 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_467b73f31d73_7 1 e
set_option maxRecDepth 4096 in
example : tests check_467b73f31d73_7 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_467b73f31d73_7 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《上海市药品和医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954b2c646b587f
原文节选
第十九条（节选）　具有以下情形之一的第二类医疗器械，可以向市药品监管部门申请适用优先注册程序：（一）诊断或者治疗罕见病的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0b9a2e7e1cb4_19 : Rule :=
  ⟨"具有以下情形之一的第二类医疗器械，可以向市药品监管部门申请适用优先注册程序", .includeItem, ["诊断或者治疗罕见病的"]⟩
theorem rule_0b9a2e7e1cb4_19 (e : Evidence) :
    review check_0b9a2e7e1cb4_19 1 e = positive check_0b9a2e7e1cb4_19.mode ↔
    e.scope check_0b9a2e7e1cb4_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0b9a2e7e1cb4_19 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0b9a2e7e1cb4_19 1 e
set_option maxRecDepth 4096 in
example : tests check_0b9a2e7e1cb4_19 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0b9a2e7e1cb4_19 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《上海市防汛条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05
原文节选
第五十六条（节选）　防汛指挥机构、水行政主管部门、有防汛任务的部门和单位及其工作人员违反本条例规定，有下列行为之一的，视情节和危害后果，由其所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员给予处分；构成犯罪的，依法追究刑事责任：（一）未按照要求制定和执行防汛预案的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_80cb2a349fed_56 : Rule :=
  ⟨"防汛指挥机构、水行政主管部门、有防汛任务的部门和单位及其工作人员违反本条例规定，有下列行为之一的，视情节和危害后果，由其所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员给予处分；构成犯罪的，依法追究刑事责任", .includeItem, ["未按照要求制定和执行防汛预案的"]⟩
theorem rule_80cb2a349fed_56 (e : Evidence) :
    review check_80cb2a349fed_56 1 e = positive check_80cb2a349fed_56.mode ↔
    e.scope check_80cb2a349fed_56.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_80cb2a349fed_56 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_80cb2a349fed_56 1 e
set_option maxRecDepth 4096 in
example : tests check_80cb2a349fed_56 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_80cb2a349fed_56 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《上海市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
原文节选
第三十八条（节选）　未成年人严重不良行为，是指未成年人实施的有刑法规定、因不满法定刑事责任年龄不予刑事处罚的行为，以及严重危害社会的下列行为：（一）结伙斗殴，追逐、拦截他人，强拿硬要或者任意损毁、占用公私财物等寻衅滋事行为；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_861079669184_38 : Rule :=
  ⟨"未成年人严重不良行为，是指未成年人实施的有刑法规定、因不满法定刑事责任年龄不予刑事处罚的行为，以及严重危害社会的下列行为", .includeItem, ["结伙斗殴，追逐、拦截他人，强拿硬要或者任意损毁、占用公私财物等寻衅滋事行为"]⟩
theorem rule_861079669184_38 (e : Evidence) :
    review check_861079669184_38 1 e = positive check_861079669184_38.mode ↔
    e.scope check_861079669184_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_861079669184_38 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_861079669184_38 1 e
set_option maxRecDepth 4096 in
example : tests check_861079669184_38 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_861079669184_38 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第二十四条（节选）　禁止生产经营下列食品、食品添加剂和食品相关产品：（一）《食品安全法》禁止生产经营的食品、食品添加剂和食品相关产品；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_aabc3adf7d85_24 : Rule :=
  ⟨"禁止生产经营下列食品、食品添加剂和食品相关产品", .includeItem, ["《食品安全法》禁止生产经营的食品、食品添加剂和食品相关产品"]⟩
theorem rule_aabc3adf7d85_24 (e : Evidence) :
    review check_aabc3adf7d85_24 1 e = positive check_aabc3adf7d85_24.mode ↔
    e.scope check_aabc3adf7d85_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_aabc3adf7d85_24 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_aabc3adf7d85_24 1 e
set_option maxRecDepth 4096 in
example : tests check_aabc3adf7d85_24 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_aabc3adf7d85_24 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第十五条（节选）　自贸试验区通过下列方式，促进贸易转型升级，推进内外贸一体化，发展货物贸易新业态，主要包括：（一）加强离岸贸易业务创新，优化支付结算、贸易融资等金融服务，提升离岸贸易国际竞争力；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_61edc11408c6_15 : Rule :=
  ⟨"自贸试验区通过下列方式，促进贸易转型升级，推进内外贸一体化，发展货物贸易新业态，主要包括", .includeItem, ["加强离岸贸易业务创新，优化支付结算、贸易融资等金融服务，提升离岸贸易国际竞争力"]⟩
theorem rule_61edc11408c6_15 (e : Evidence) :
    review check_61edc11408c6_15 1 e = positive check_61edc11408c6_15.mode ↔
    e.scope check_61edc11408c6_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_61edc11408c6_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_61edc11408c6_15 1 e
set_option maxRecDepth 4096 in
example : tests check_61edc11408c6_15 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_61edc11408c6_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《中国（上海）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ac96123b02cad
原文节选
第二十三条（节选）　自贸试验区按照国家部署，推进金融要素市场扩大对外开放，主要包括：（一）提升人民币跨境支付系统功能和全球网络覆盖范围，为人民币计价的全球贸易、航运及投融资等提供安全高效的跨境结算清算服务；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_61edc11408c6_23 : Rule :=
  ⟨"自贸试验区按照国家部署，推进金融要素市场扩大对外开放，主要包括", .includeItem, ["提升人民币跨境支付系统功能和全球网络覆盖范围，为人民币计价的全球贸易、航运及投融资等提供安全高效的跨境结算清算服务"]⟩
theorem rule_61edc11408c6_23 (e : Evidence) :
    review check_61edc11408c6_23 1 e = positive check_61edc11408c6_23.mode ↔
    e.scope check_61edc11408c6_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_61edc11408c6_23 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_61edc11408c6_23 1 e
set_option maxRecDepth 4096 in
example : tests check_61edc11408c6_23 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_61edc11408c6_23 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement

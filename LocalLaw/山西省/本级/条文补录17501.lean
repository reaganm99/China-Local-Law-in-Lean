import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文节选
第二十五条（节选）　下列人员予以选民登记：（一）被判处有期徒刑、拘役、管制而没有附加剥夺政治权利的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_4d4f4eb0ccae_25 : Rule :=
  ⟨"下列人员予以选民登记", .includeItem, ["被判处有期徒刑、拘役、管制而没有附加剥夺政治权利的"]⟩
theorem rule_4d4f4eb0ccae_25 (e : Evidence) :
    review check_4d4f4eb0ccae_25 1 e = positive check_4d4f4eb0ccae_25.mode ↔
    e.scope check_4d4f4eb0ccae_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4d4f4eb0ccae_25 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_4d4f4eb0ccae_25 1 e
set_option maxRecDepth 4096 in
example : tests check_4d4f4eb0ccae_25 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_4d4f4eb0ccae_25 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文节选
第九条（节选）　生产经营单位应当具备下列安全生产条件：（一）依法取得相应证照；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d5ea0dcba52e_9 : Rule :=
  ⟨"生产经营单位应当具备下列安全生产条件", .duty, ["依法取得相应证照"]⟩
theorem rule_d5ea0dcba52e_9 (e : Evidence) :
    review check_d5ea0dcba52e_9 1 e = positive check_d5ea0dcba52e_9.mode ↔
    e.scope check_d5ea0dcba52e_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d5ea0dcba52e_9 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d5ea0dcba52e_9 1 e
set_option maxRecDepth 4096 in
example : tests check_d5ea0dcba52e_9 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d5ea0dcba52e_9 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文节选
第四十七条（节选）　人员密集场所的经营单位，应当遵守下列安全规定：（一）不得擅自改变场所建筑的主体、承重结构、使用功能；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d5ea0dcba52e_47 : Rule :=
  ⟨"人员密集场所的经营单位，应当遵守下列安全规定", .includeItem, ["不得擅自改变场所建筑的主体、承重结构、使用功能"]⟩
theorem rule_d5ea0dcba52e_47 (e : Evidence) :
    review check_d5ea0dcba52e_47 1 e = positive check_d5ea0dcba52e_47.mode ↔
    e.scope check_d5ea0dcba52e_47.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d5ea0dcba52e_47 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d5ea0dcba52e_47 1 e
set_option maxRecDepth 4096 in
example : tests check_d5ea0dcba52e_47 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d5ea0dcba52e_47 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文节选
第五十九条（节选）　负有安全生产监督管理职责的部门可以采取下列方式，进行安全生产监督管理：（一）根据职责建立安全生产联席会议制度，分析研究相关行业、领域安全生产情况，协调解决相关行业、领域安全生产工作中存在的重大问题；
首项核对可选方式
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d5ea0dcba52e_59 : Rule :=
  ⟨"负有安全生产监督管理职责的部门可以采取下列方式，进行安全生产监督管理", .option, ["根据职责建立安全生产联席会议制度，分析研究相关行业、领域安全生产情况，协调解决相关行业、领域安全生产工作中存在的重大问题"]⟩
theorem rule_d5ea0dcba52e_59 (e : Evidence) :
    review check_d5ea0dcba52e_59 1 e = positive check_d5ea0dcba52e_59.mode ↔
    e.scope check_d5ea0dcba52e_59.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d5ea0dcba52e_59 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d5ea0dcba52e_59 1 e
set_option maxRecDepth 4096 in
example : tests check_d5ea0dcba52e_59 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .optionMatch, .optionMatch, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d5ea0dcba52e_59 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山西省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f49fec1867a76
原文节选
第十七条（节选）　省人民政府农业农村部门应当会同相关部门完善有机旱作农业技术体系，组织各级国家农业技术推广机构、农业科研单位、有关学校，结合当地生态特点研究、试验和推广下列有机旱作农业技术：（一）传统种植技艺与现代农机装备融合的轻减化栽培技术；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_fee73ff7866d_17 : Rule :=
  ⟨"省人民政府农业农村部门应当会同相关部门完善有机旱作农业技术体系，组织各级国家农业技术推广机构、农业科研单位、有关学校，结合当地生态特点研究、试验和推广下列有机旱作农业技术", .duty, ["传统种植技艺与现代农机装备融合的轻减化栽培技术"]⟩
theorem rule_fee73ff7866d_17 (e : Evidence) :
    review check_fee73ff7866d_17 1 e = positive check_fee73ff7866d_17.mode ↔
    e.scope check_fee73ff7866d_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fee73ff7866d_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_fee73ff7866d_17 1 e
set_option maxRecDepth 4096 in
example : tests check_fee73ff7866d_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_fee73ff7866d_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山西省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028f97d7543d
原文节选
第三十八条（节选）　采伐森林和林木必须遵守下列规定:（一）成熟的用材林应当根据不同情况，分别采取择伐、皆伐和渐伐方式，皆伐应当严格控制，并在采伐的当年或者次年内完成更新造林;
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_06e6f8ea9e51_38 : Rule :=
  ⟨"采伐森林和林木必须遵守下列规定", .duty, ["成熟的用材林应当根据不同情况，分别采取择伐、皆伐和渐伐方式，皆伐应当严格控制，并在采伐的当年或者次年内完成更新造林"]⟩
theorem rule_06e6f8ea9e51_38 (e : Evidence) :
    review check_06e6f8ea9e51_38 1 e = positive check_06e6f8ea9e51_38.mode ↔
    e.scope check_06e6f8ea9e51_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_06e6f8ea9e51_38 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_06e6f8ea9e51_38 1 e
set_option maxRecDepth 4096 in
example : tests check_06e6f8ea9e51_38 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_06e6f8ea9e51_38 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b0f84450
原文节选
第二十六条（节选）　在下列场所周边距离十米至三百米内，非经省人民政府批准，不得举行集会、游行、示威：（一）国宾下榻处；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0e4272cdcfeb_26 : Rule :=
  ⟨"在下列场所周边距离十米至三百米内，非经省人民政府批准，不得举行集会、游行、示威", .includeItem, ["国宾下榻处"]⟩
theorem rule_0e4272cdcfeb_26 (e : Evidence) :
    review check_0e4272cdcfeb_26 1 e = positive check_0e4272cdcfeb_26.mode ↔
    e.scope check_0e4272cdcfeb_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0e4272cdcfeb_26 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0e4272cdcfeb_26 1 e
set_option maxRecDepth 4096 in
example : tests check_0e4272cdcfeb_26 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0e4272cdcfeb_26 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1
原文节选
第二十一条（节选）　机关、团体、企业、事业等单位应当履行下列消防安全职责：（一）建立消防安全责任制，确定所属部门、岗位的消防安全责任人及其职责，定期开展防火检查，及时消除火灾隐患；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_926a84e4ae54_21 : Rule :=
  ⟨"机关、团体、企业、事业等单位应当履行下列消防安全职责", .duty, ["建立消防安全责任制，确定所属部门、岗位的消防安全责任人及其职责，定期开展防火检查，及时消除火灾隐患"]⟩
theorem rule_926a84e4ae54_21 (e : Evidence) :
    review check_926a84e4ae54_21 1 e = positive check_926a84e4ae54_21.mode ↔
    e.scope check_926a84e4ae54_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_926a84e4ae54_21 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_926a84e4ae54_21 1 e
set_option maxRecDepth 4096 in
example : tests check_926a84e4ae54_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_926a84e4ae54_21 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1
原文节选
第四十一条（节选）　下列人员应当接受消防安全培训：（一）单位的消防安全责任人、消防安全管理人；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_926a84e4ae54_41 : Rule :=
  ⟨"下列人员应当接受消防安全培训", .includeItem, ["单位的消防安全责任人、消防安全管理人"]⟩
theorem rule_926a84e4ae54_41 (e : Evidence) :
    review check_926a84e4ae54_41 1 e = positive check_926a84e4ae54_41.mode ↔
    e.scope check_926a84e4ae54_41.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_926a84e4ae54_41 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_926a84e4ae54_41 1 e
set_option maxRecDepth 4096 in
example : tests check_926a84e4ae54_41 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_926a84e4ae54_41 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山西省涉及国家安全事项建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019ca360bbd5280b
原文节选
第七条（节选）　县级以上人民政府实施下列事项，应当充分考虑国家安全因素和划定的安全控制区域，征求国家安全机关的意见：（一）编制国民经济和社会发展规划、国土空间规划及其相关专项规划等有关规划；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7d93b769f2d4_7 : Rule :=
  ⟨"县级以上人民政府实施下列事项，应当充分考虑国家安全因素和划定的安全控制区域，征求国家安全机关的意见", .includeItem, ["编制国民经济和社会发展规划、国土空间规划及其相关专项规划等有关规划"]⟩
theorem rule_7d93b769f2d4_7 (e : Evidence) :
    review check_7d93b769f2d4_7 1 e = positive check_7d93b769f2d4_7.mode ↔
    e.scope check_7d93b769f2d4_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7d93b769f2d4_7 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7d93b769f2d4_7 1 e
set_option maxRecDepth 4096 in
example : tests check_7d93b769f2d4_7 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7d93b769f2d4_7 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山西省涉及国家安全事项建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019ca360bbd5280b
原文节选
第十八条（节选）　设区的市国家安全机关对申请材料进行审查后，根据下列情况作出书面决定：（一）符合维护国家安全要求的，作出准予许可的决定；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7d93b769f2d4_18 : Rule :=
  ⟨"设区的市国家安全机关对申请材料进行审查后，根据下列情况作出书面决定", .includeItem, ["符合维护国家安全要求的，作出准予许可的决定"]⟩
theorem rule_7d93b769f2d4_18 (e : Evidence) :
    review check_7d93b769f2d4_18 1 e = positive check_7d93b769f2d4_18.mode ↔
    e.scope check_7d93b769f2d4_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7d93b769f2d4_18 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7d93b769f2d4_18 1 e
set_option maxRecDepth 4096 in
example : tests check_7d93b769f2d4_18 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7d93b769f2d4_18 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山西省电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e34db5224e
原文节选
第二十五条（节选）　在架空电力线路保护区，不得从事下列影响电力设施安全的行为：（一）堆放或者焚烧秸秆、草料、木材、油料、塑料地膜等物品；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_4992678c1e0e_25 : Rule :=
  ⟨"在架空电力线路保护区，不得从事下列影响电力设施安全的行为", .ban, ["堆放或者焚烧秸秆、草料、木材、油料、塑料地膜等物品"]⟩
theorem rule_4992678c1e0e_25 (e : Evidence) :
    review check_4992678c1e0e_25 1 e = positive check_4992678c1e0e_25.mode ↔
    e.scope check_4992678c1e0e_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4992678c1e0e_25 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_4992678c1e0e_25 1 e
set_option maxRecDepth 4096 in
example : tests check_4992678c1e0e_25 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_4992678c1e0e_25 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山西省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5767f35ab
原文节选
第十二条（节选）　下列单位应当制定突发事件应急预案:（一）煤矿，非煤矿山，冶炼、化工、制药企业，建筑施工单位;
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_3b529a425401_12 : Rule :=
  ⟨"下列单位应当制定突发事件应急预案", .includeItem, ["煤矿，非煤矿山，冶炼、化工、制药企业，建筑施工单位"]⟩
theorem rule_3b529a425401_12 (e : Evidence) :
    review check_3b529a425401_12 1 e = positive check_3b529a425401_12.mode ↔
    e.scope check_3b529a425401_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3b529a425401_12 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_3b529a425401_12 1 e
set_option maxRecDepth 4096 in
example : tests check_3b529a425401_12 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_3b529a425401_12 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山西省计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f91f2e38de
原文节选
第二十一条（节选）　第二级计算机信息系统的运营、使用单位应当采取下列安全保护技术措施：（一）重要数据库和系统主要设备的冗余或者备份；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_8412fa87a1a9_21 : Rule :=
  ⟨"第二级计算机信息系统的运营、使用单位应当采取下列安全保护技术措施", .duty, ["重要数据库和系统主要设备的冗余或者备份"]⟩
theorem rule_8412fa87a1a9_21 (e : Evidence) :
    review check_8412fa87a1a9_21 1 e = positive check_8412fa87a1a9_21.mode ↔
    e.scope check_8412fa87a1a9_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8412fa87a1a9_21 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_8412fa87a1a9_21 1 e
set_option maxRecDepth 4096 in
example : tests check_8412fa87a1a9_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_8412fa87a1a9_21 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《山西省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a12f8564fc5be0
原文节选
第十九条（节选）　发现下列可疑情形，住宿经营者应当立即向公安机关报告，及时联系未成年人的父母或者其他监护人，并采取相应的安全保护措施：（一）成年人携未成年人入住，不能说明身份关系或者身份关系明显不合理的；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e2e5ce352c7f_19 : Rule :=
  ⟨"发现下列可疑情形，住宿经营者应当立即向公安机关报告，及时联系未成年人的父母或者其他监护人，并采取相应的安全保护措施", .duty, ["成年人携未成年人入住，不能说明身份关系或者身份关系明显不合理的"]⟩
theorem rule_e2e5ce352c7f_19 (e : Evidence) :
    review check_e2e5ce352c7f_19 1 e = positive check_e2e5ce352c7f_19.mode ↔
    e.scope check_e2e5ce352c7f_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e2e5ce352c7f_19 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e2e5ce352c7f_19 1 e
set_option maxRecDepth 4096 in
example : tests check_e2e5ce352c7f_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e2e5ce352c7f_19 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement

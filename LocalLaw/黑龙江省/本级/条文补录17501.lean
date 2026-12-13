import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《黑龙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759128d3b259b5
原文节选
第五十五条（节选）　组织开展下列评审、评选、鉴定活动，应当以中医药专家为主：（一）纳入基本医疗保险药品和诊疗项目目录的中药药品、中医诊疗技术评选；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_ff926fcc50f5_55 : Rule :=
  ⟨"组织开展下列评审、评选、鉴定活动，应当以中医药专家为主", .duty, ["纳入基本医疗保险药品和诊疗项目目录的中药药品、中医诊疗技术评选"]⟩
theorem rule_ff926fcc50f5_55 (e : Evidence) :
    review check_ff926fcc50f5_55 1 e = positive check_ff926fcc50f5_55.mode ↔
    e.scope check_ff926fcc50f5_55.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ff926fcc50f5_55 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_ff926fcc50f5_55 1 e
set_option maxRecDepth 4096 in
example : tests check_ff926fcc50f5_55 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_ff926fcc50f5_55 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省公共场所和特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3d925902813
原文节选
第四十七条（节选）　本条例下列用语的含义是：（一）旅馆业是指经营接待旅客住宿的宾馆、饭店、旅店、招待所以及其他以洗浴、计时休息、酒店式公寓、办事处等形式提供住宿休息服务的行业。
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_864f6caba34a_47 : Rule :=
  ⟨"本条例下列用语的含义是", .includeItem, ["旅馆业是指经营接待旅客住宿的宾馆、饭店、旅店、招待所以及其他以洗浴、计时休息、酒店式公寓、办事处等形式提供住宿休息服务的行业"]⟩
theorem rule_864f6caba34a_47 (e : Evidence) :
    review check_864f6caba34a_47 1 e = positive check_864f6caba34a_47.mode ↔
    e.scope check_864f6caba34a_47.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_864f6caba34a_47 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_864f6caba34a_47 1 e
set_option maxRecDepth 4096 in
example : tests check_864f6caba34a_47 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_864f6caba34a_47 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017704dab00e03f3
原文节选
第十九条（节选）　勤务辅警应当在人民警察指挥下协助从事下列工作：（一）巡逻、值守；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_1c05df9149d2_19 : Rule :=
  ⟨"勤务辅警应当在人民警察指挥下协助从事下列工作", .duty, ["巡逻、值守"]⟩
theorem rule_1c05df9149d2_19 (e : Evidence) :
    review check_1c05df9149d2_19 1 e = positive check_1c05df9149d2_19.mode ↔
    e.scope check_1c05df9149d2_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1c05df9149d2_19 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_1c05df9149d2_19 1 e
set_option maxRecDepth 4096 in
example : tests check_1c05df9149d2_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_1c05df9149d2_19 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017704dab00e03f3
原文节选
第二十条（节选）　勤务辅警应当在人民警察带领下，协助从事下列工作：（一）预防、制止违法犯罪活动；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_1c05df9149d2_20 : Rule :=
  ⟨"勤务辅警应当在人民警察带领下，协助从事下列工作", .duty, ["预防、制止违法犯罪活动"]⟩
theorem rule_1c05df9149d2_20 (e : Evidence) :
    review check_1c05df9149d2_20 1 e = positive check_1c05df9149d2_20.mode ↔
    e.scope check_1c05df9149d2_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1c05df9149d2_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_1c05df9149d2_20 1 e
set_option maxRecDepth 4096 in
example : tests check_1c05df9149d2_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_1c05df9149d2_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省历史文化建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280819484a05
原文节选
第二十九条（节选）　禁止下列影响历史文化建筑保护的活动：（一）涂污、刻划、损坏历史文化建筑；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6a7768162515_29 : Rule :=
  ⟨"禁止下列影响历史文化建筑保护的活动", .ban, ["涂污、刻划、损坏历史文化建筑"]⟩
theorem rule_6a7768162515_29 (e : Evidence) :
    review check_6a7768162515_29 1 e = positive check_6a7768162515_29.mode ↔
    e.scope check_6a7768162515_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6a7768162515_29 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6a7768162515_29 1 e
set_option maxRecDepth 4096 in
example : tests check_6a7768162515_29 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6a7768162515_29 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省县、乡两级人民代表大会代表选举工作实施细则》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017704d3a4801b2e
原文节选
第三十五条（节选）　对下列人员可准予登记：（一）被判处有期徒刑、拘役、管制而没有附加剥夺政治权利的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_187968d4aeae_35 : Rule :=
  ⟨"对下列人员可准予登记", .includeItem, ["被判处有期徒刑、拘役、管制而没有附加剥夺政治权利的"]⟩
theorem rule_187968d4aeae_35 (e : Evidence) :
    review check_187968d4aeae_35 1 e = positive check_187968d4aeae_35.mode ↔
    e.scope check_187968d4aeae_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_187968d4aeae_35 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_187968d4aeae_35 1 e
set_option maxRecDepth 4096 in
example : tests check_187968d4aeae_35 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_187968d4aeae_35 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec057117778aa
原文节选
第十五条（节选）　经营者不得实施下列侵犯商业秘密的行为:（一）以盗窃、利诱、胁迫或者其他不正当手段获取权利人的商业秘密;
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_edfff2d48ad5_15 : Rule :=
  ⟨"经营者不得实施下列侵犯商业秘密的行为", .ban, ["以盗窃、利诱、胁迫或者其他不正当手段获取权利人的商业秘密"]⟩
theorem rule_edfff2d48ad5_15 (e : Evidence) :
    review check_edfff2d48ad5_15 1 e = positive check_edfff2d48ad5_15.mode ↔
    e.scope check_edfff2d48ad5_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_edfff2d48ad5_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_edfff2d48ad5_15 1 e
set_option maxRecDepth 4096 in
example : tests check_edfff2d48ad5_15 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_edfff2d48ad5_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495
原文节选
第三十二条（节选）　县级以上其他有关行政主管部门，应当履行下列燃气安全监督管理职责：（一）安全生产监督管理部门负责燃气安全生产工作的综合监督管理，根据本级人民政府的授权或者委托组织调查处理燃气生产安全事故；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0a5e361c8c30_32 : Rule :=
  ⟨"县级以上其他有关行政主管部门，应当履行下列燃气安全监督管理职责", .duty, ["安全生产监督管理部门负责燃气安全生产工作的综合监督管理，根据本级人民政府的授权或者委托组织调查处理燃气生产安全事故"]⟩
theorem rule_0a5e361c8c30_32 (e : Evidence) :
    review check_0a5e361c8c30_32 1 e = positive check_0a5e361c8c30_32.mode ↔
    e.scope check_0a5e361c8c30_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0a5e361c8c30_32 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0a5e361c8c30_32 1 e
set_option maxRecDepth 4096 in
example : tests check_0a5e361c8c30_32 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0a5e361c8c30_32 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第十三条（节选）　父母或者其他监护人应当对未成年子女或者被监护的未成年人的下列不良或者违法行为进行批评、教育、制止和矫正：（一）吸烟、饮酒；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_8e306630cda0_13 : Rule :=
  ⟨"父母或者其他监护人应当对未成年子女或者被监护的未成年人的下列不良或者违法行为进行批评、教育、制止和矫正", .duty, ["吸烟、饮酒"]⟩
theorem rule_8e306630cda0_13 (e : Evidence) :
    review check_8e306630cda0_13 1 e = positive check_8e306630cda0_13.mode ↔
    e.scope check_8e306630cda0_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8e306630cda0_13 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_8e306630cda0_13 1 e
set_option maxRecDepth 4096 in
example : tests check_8e306630cda0_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_8e306630cda0_13 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839912f7907
原文节选
第十四条（节选）　父母或者其他监护人不得对未成年子女或者被监护的未成年人施行下列行为：（一）歧视、遗弃；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_8e306630cda0_14 : Rule :=
  ⟨"父母或者其他监护人不得对未成年子女或者被监护的未成年人施行下列行为", .ban, ["歧视、遗弃"]⟩
theorem rule_8e306630cda0_14 (e : Evidence) :
    review check_8e306630cda0_14 1 e = positive check_8e306630cda0_14.mode ↔
    e.scope check_8e306630cda0_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8e306630cda0_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_8e306630cda0_14 1 e
set_option maxRecDepth 4096 in
example : tests check_8e306630cda0_14 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_8e306630cda0_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb46c0010216
原文节选
第三十五条（节选）　因扑救森林火灾的需要，县级以上森林防火指挥机构可以决定采取下列措施：（一）开设应急防火隔离带或者转移疏散人员；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_ca5fde6b4452_35 : Rule :=
  ⟨"因扑救森林火灾的需要，县级以上森林防火指挥机构可以决定采取下列措施", .includeItem, ["开设应急防火隔离带或者转移疏散人员"]⟩
theorem rule_ca5fde6b4452_35 (e : Evidence) :
    review check_ca5fde6b4452_35 1 e = positive check_ca5fde6b4452_35.mode ↔
    e.scope check_ca5fde6b4452_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ca5fde6b4452_35 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_ca5fde6b4452_35 1 e
set_option maxRecDepth 4096 in
example : tests check_ca5fde6b4452_35 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_ca5fde6b4452_35 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed43105473bd0
原文节选
第十六条（节选）　各级医疗保健机构发现有下列情况之一的，应当告知孕妇到省卫生和计划生育行政部门批准的医疗保健机构进行产前诊断，并接受医学指导：（一）羊水过多或者过少；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_2faecfb8e650_16 : Rule :=
  ⟨"各级医疗保健机构发现有下列情况之一的，应当告知孕妇到省卫生和计划生育行政部门批准的医疗保健机构进行产前诊断，并接受医学指导", .includeItem, ["羊水过多或者过少"]⟩
theorem rule_2faecfb8e650_16 (e : Evidence) :
    review check_2faecfb8e650_16 1 e = positive check_2faecfb8e650_16.mode ↔
    e.scope check_2faecfb8e650_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2faecfb8e650_16 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_2faecfb8e650_16 1 e
set_option maxRecDepth 4096 in
example : tests check_2faecfb8e650_16 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_2faecfb8e650_16 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a317ded32354
原文节选
第二十五条（节选）　在河道管理范围内进行下列活动，应当报经县级以上人民政府水行政主管部门批准，并按照批准的范围和作业方式实施；涉及其他部门的，由水行政主管部门会同有关部门批准：（一）采砂、取土、淘金、弃置砂石或者淤泥；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e30c4a30459d_25 : Rule :=
  ⟨"在河道管理范围内进行下列活动，应当报经县级以上人民政府水行政主管部门批准，并按照批准的范围和作业方式实施；涉及其他部门的，由水行政主管部门会同有关部门批准", .duty, ["采砂、取土、淘金、弃置砂石或者淤泥"]⟩
theorem rule_e30c4a30459d_25 (e : Evidence) :
    review check_e30c4a30459d_25 1 e = positive check_e30c4a30459d_25.mode ↔
    e.scope check_e30c4a30459d_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e30c4a30459d_25 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e30c4a30459d_25 1 e
set_option maxRecDepth 4096 in
example : tests check_e30c4a30459d_25 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e30c4a30459d_25 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a31fbebe031b
原文节选
第十一条（节选）　乡（镇）人民政府、街道办事处应当履行下列消防工作职责：（一）明确负责消防工作的机构和人员，将有关消防工作纳入网格治理体系；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b3b514684164_11 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处应当履行下列消防工作职责", .duty, ["明确负责消防工作的机构和人员，将有关消防工作纳入网格治理体系"]⟩
theorem rule_b3b514684164_11 (e : Evidence) :
    review check_b3b514684164_11 1 e = positive check_b3b514684164_11.mode ↔
    e.scope check_b3b514684164_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b3b514684164_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b3b514684164_11 1 e
set_option maxRecDepth 4096 in
example : tests check_b3b514684164_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b3b514684164_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e997b2de4802
原文节选
第二十四条（节选）　乘客被困电梯时，按照下列程序处置：（一）电梯使用单位知道乘客被困电梯后，应当立即组织人员赶赴现场，对被困乘客进行安全指导和安抚，并立即通知电梯维护保养单位现场救援；
首项核对办理规定
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d706d33accc0_24 : Rule :=
  ⟨"乘客被困电梯时，按照下列程序处置", .standard, ["电梯使用单位知道乘客被困电梯后，应当立即组织人员赶赴现场，对被困乘客进行安全指导和安抚，并立即通知电梯维护保养单位现场救援"]⟩
theorem rule_d706d33accc0_24 (e : Evidence) :
    review check_d706d33accc0_24 1 e = positive check_d706d33accc0_24.mode ↔
    e.scope check_d706d33accc0_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d706d33accc0_24 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d706d33accc0_24 1 e
set_option maxRecDepth 4096 in
example : tests check_d706d33accc0_24 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d706d33accc0_24 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省税收保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826ad5f6942
原文节选
第六条（节选）　有关部门和单位应当通过涉税信息交换平台，及时、准确、完整地提供因下列事项产生的涉税信息：（一）经依法登记成立的法人及其分支机构、非法人组织、个体工商户的设立、变更、注销登记；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_edb296c1ed6e_6 : Rule :=
  ⟨"有关部门和单位应当通过涉税信息交换平台，及时、准确、完整地提供因下列事项产生的涉税信息", .duty, ["经依法登记成立的法人及其分支机构、非法人组织、个体工商户的设立、变更、注销登记"]⟩
theorem rule_edb296c1ed6e_6 (e : Evidence) :
    review check_edb296c1ed6e_6 1 e = positive check_edb296c1ed6e_6.mode ↔
    e.scope check_edb296c1ed6e_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_edb296c1ed6e_6 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_edb296c1ed6e_6 1 e
set_option maxRecDepth 4096 in
example : tests check_edb296c1ed6e_6 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_edb296c1ed6e_6 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第十九条（节选）　机动车安全技术检验机构应当经过计量认证合格，方可开展检验工作，并遵守下列规定：（一）执行机动车国家安全技术标准；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d3f68cd1e21b_19 : Rule :=
  ⟨"机动车安全技术检验机构应当经过计量认证合格，方可开展检验工作，并遵守下列规定", .duty, ["执行机动车国家安全技术标准"]⟩
theorem rule_d3f68cd1e21b_19 (e : Evidence) :
    review check_d3f68cd1e21b_19 1 e = positive check_d3f68cd1e21b_19.mode ↔
    e.scope check_d3f68cd1e21b_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d3f68cd1e21b_19 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d3f68cd1e21b_19 1 e
set_option maxRecDepth 4096 in
example : tests check_d3f68cd1e21b_19 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d3f68cd1e21b_19 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be2e97e813099
原文节选
第四十二条（节选）　县级以上人民代表大会常务委员会应当加强对部门决算草案的审查，重点审查下列内容：（一）部门决算与预算存在差异变化及其合法性与合理性情况；
首项核对审议与决定事项
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_8cc466d56f62_42 : Rule :=
  ⟨"县级以上人民代表大会常务委员会应当加强对部门决算草案的审查，重点审查下列内容", .agenda, ["部门决算与预算存在差异变化及其合法性与合理性情况"]⟩
theorem rule_8cc466d56f62_42 (e : Evidence) :
    review check_8cc466d56f62_42 1 e = positive check_8cc466d56f62_42.mode ↔
    e.scope check_8cc466d56f62_42.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8cc466d56f62_42 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_8cc466d56f62_42 1 e
set_option maxRecDepth 4096 in
example : tests check_8cc466d56f62_42 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .agendaMatter, .agendaMatter, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_8cc466d56f62_42 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement

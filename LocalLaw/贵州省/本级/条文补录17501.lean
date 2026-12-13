import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《贵州省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b325c25675a6
原文节选
第四十一条（节选）　职务科技成果转化、转移后，科技成果完成单位应当给予本单位下列人员奖励和报酬：（一）对职务科技成果完成做出重要贡献的人员，即对职务科技成果的实质性特点做出创造性贡献的个人或者团队；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_cbe903034ad2_41 : Rule :=
  ⟨"职务科技成果转化、转移后，科技成果完成单位应当给予本单位下列人员奖励和报酬", .includeItem, ["对职务科技成果完成做出重要贡献的人员，即对职务科技成果的实质性特点做出创造性贡献的个人或者团队"]⟩
theorem rule_cbe903034ad2_41 (e : Evidence) :
    review check_cbe903034ad2_41 1 e = positive check_cbe903034ad2_41.mode ↔
    e.scope check_cbe903034ad2_41.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cbe903034ad2_41 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_cbe903034ad2_41 1 e
set_option maxRecDepth 4096 in
example : tests check_cbe903034ad2_41 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_cbe903034ad2_41 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《贵州省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183b6ce7fcb5c83
原文节选
第九条（节选）　勤务辅警按照规定协助人民警察开展下列工作：（一）巡逻、值守，预防、制止违法犯罪活动；
首项核对列明工作
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0eed7c43ff5b_9 : Rule :=
  ⟨"勤务辅警按照规定协助人民警察开展下列工作", .task, ["巡逻、值守，预防、制止违法犯罪活动"]⟩
theorem rule_0eed7c43ff5b_9 (e : Evidence) :
    review check_0eed7c43ff5b_9 1 e = positive check_0eed7c43ff5b_9.mode ↔
    e.scope check_0eed7c43ff5b_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0eed7c43ff5b_9 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0eed7c43ff5b_9 1 e
set_option maxRecDepth 4096 in
example : tests check_0eed7c43ff5b_9 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .taskMatch, .taskMatch, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0eed7c43ff5b_9 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《贵州省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019300de530206f6
原文节选
第三十一条（节选）　对在农业技术推广工作中做出贡献的单位和个人，分别由县级以上人民政府或者农业行政部门给予精神和物质奖励：（一）推广农业科学技术成果，促进农业生产发展，取得显著成绩者；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_84fb2e1917f4_31 : Rule :=
  ⟨"对在农业技术推广工作中做出贡献的单位和个人，分别由县级以上人民政府或者农业行政部门给予精神和物质奖励", .includeItem, ["推广农业科学技术成果，促进农业生产发展，取得显著成绩者"]⟩
theorem rule_84fb2e1917f4_31 (e : Evidence) :
    review check_84fb2e1917f4_31 1 e = positive check_84fb2e1917f4_31.mode ↔
    e.scope check_84fb2e1917f4_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_84fb2e1917f4_31 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_84fb2e1917f4_31 1 e
set_option maxRecDepth 4096 in
example : tests check_84fb2e1917f4_31 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_84fb2e1917f4_31 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《贵州省古树名木大树保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101721760080f46d6
原文节选
第二十八条（节选）　在古树名木大树保护范围内禁止下列行为：（一）新建、扩建建（构）筑物，硬化地面；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e79eae5b1b8a_28 : Rule :=
  ⟨"在古树名木大树保护范围内禁止下列行为", .ban, ["新建、扩建建（构）筑物，硬化地面"]⟩
theorem rule_e79eae5b1b8a_28 (e : Evidence) :
    review check_e79eae5b1b8a_28 1 e = positive check_e79eae5b1b8a_28.mode ↔
    e.scope check_e79eae5b1b8a_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e79eae5b1b8a_28 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e79eae5b1b8a_28 1 e
set_option maxRecDepth 4096 in
example : tests check_e79eae5b1b8a_28 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e79eae5b1b8a_28 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《贵州省各级人民代表大会代表选举条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a
原文节选
第二十五条（节选）　依照《若干规定》，下列人员准予行使选举权利：（一）被判处有期徒刑、拘役、管制而没有附加剥夺政治权利的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e5d95655f0a8_25 : Rule :=
  ⟨"依照《若干规定》，下列人员准予行使选举权利", .includeItem, ["被判处有期徒刑、拘役、管制而没有附加剥夺政治权利的"]⟩
theorem rule_e5d95655f0a8_25 (e : Evidence) :
    review check_e5d95655f0a8_25 1 e = positive check_e5d95655f0a8_25.mode ↔
    e.scope check_e5d95655f0a8_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e5d95655f0a8_25 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e5d95655f0a8_25 1 e
set_option maxRecDepth 4096 in
example : tests check_e5d95655f0a8_25 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e5d95655f0a8_25 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《贵州省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad9e761503e
原文节选
第二十六条（节选）　永久基本农田以外的农用地转为建设用地，按照下列程序报批：（一）国务院批准国土空间总体规划的城市在建设用地规模范围内按照土地利用年度计划分批次将农用地转为建设用地的，报国务院批准或者经国务院授权由省人民政府批准；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_8fb18be3bb51_26 : Rule :=
  ⟨"永久基本农田以外的农用地转为建设用地，按照下列程序报批", .includeItem, ["国务院批准国土空间总体规划的城市在建设用地规模范围内按照土地利用年度计划分批次将农用地转为建设用地的，报国务院批准或者经国务院授权由省人民政府批准"]⟩
theorem rule_8fb18be3bb51_26 (e : Evidence) :
    review check_8fb18be3bb51_26 1 e = positive check_8fb18be3bb51_26.mode ↔
    e.scope check_8fb18be3bb51_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8fb18be3bb51_26 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_8fb18be3bb51_26 1 e
set_option maxRecDepth 4096 in
example : tests check_8fb18be3bb51_26 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_8fb18be3bb51_26 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《贵州省大数据安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13ff31d657d6
原文节选
第七条（节选）　县级以上有关部门按照下列规定，履行大数据安全保障职责：（一）网信部门负责统筹协调、检查指导和相关监督管理等工作；
首项核对办理规定
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a29264758ec6_7 : Rule :=
  ⟨"县级以上有关部门按照下列规定，履行大数据安全保障职责", .standard, ["网信部门负责统筹协调、检查指导和相关监督管理等工作"]⟩
theorem rule_a29264758ec6_7 (e : Evidence) :
    review check_a29264758ec6_7 1 e = positive check_a29264758ec6_7.mode ↔
    e.scope check_a29264758ec6_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a29264758ec6_7 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a29264758ec6_7 1 e
set_option maxRecDepth 4096 in
example : tests check_a29264758ec6_7 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a29264758ec6_7 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《贵州省开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c2b774cc1
原文节选
第三十五条（节选）　开发区内高新技术企业、项目、人才等享受以下优惠待遇：（一）优先安排生产经营所需土地，对其建设项目的用地价格，根据项目投入产出情况享受相应的政策优惠;
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0a3fa4418af9_35 : Rule :=
  ⟨"开发区内高新技术企业、项目、人才等享受以下优惠待遇", .includeItem, ["优先安排生产经营所需土地，对其建设项目的用地价格，根据项目投入产出情况享受相应的政策优惠"]⟩
theorem rule_0a3fa4418af9_35 (e : Evidence) :
    review check_0a3fa4418af9_35 1 e = positive check_0a3fa4418af9_35.mode ↔
    e.scope check_0a3fa4418af9_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0a3fa4418af9_35 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0a3fa4418af9_35 1 e
set_option maxRecDepth 4096 in
example : tests check_0a3fa4418af9_35 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0a3fa4418af9_35 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《贵州省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c10676a15fc1
原文节选
第十四条（节选）　公民应当文明生活，自觉遵守下列规定：（一）厉行节约、反对浪费，树立文明、健康、理性、绿色的消费理念，践行文明健康、简约适度、绿色低碳的生活方式；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0b7bbd2bd614_14 : Rule :=
  ⟨"公民应当文明生活，自觉遵守下列规定", .duty, ["厉行节约、反对浪费，树立文明、健康、理性、绿色的消费理念，践行文明健康、简约适度、绿色低碳的生活方式"]⟩
theorem rule_0b7bbd2bd614_14 (e : Evidence) :
    review check_0b7bbd2bd614_14 1 e = positive check_0b7bbd2bd614_14.mode ↔
    e.scope check_0b7bbd2bd614_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0b7bbd2bd614_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0b7bbd2bd614_14 1 e
set_option maxRecDepth 4096 in
example : tests check_0b7bbd2bd614_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0b7bbd2bd614_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《贵州省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d116ba047119c
原文节选
第四十四条（节选）　禁止在机场净空保护区域内从事下列活动：（一）排放影响飞行安全的烟雾、粉尘、火焰、废气等物质；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c16980c9bd82_44 : Rule :=
  ⟨"禁止在机场净空保护区域内从事下列活动", .ban, ["排放影响飞行安全的烟雾、粉尘、火焰、废气等物质"]⟩
theorem rule_c16980c9bd82_44 (e : Evidence) :
    review check_c16980c9bd82_44 1 e = positive check_c16980c9bd82_44.mode ↔
    e.scope check_c16980c9bd82_44.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c16980c9bd82_44 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c16980c9bd82_44 1 e
set_option maxRecDepth 4096 in
example : tests check_c16980c9bd82_44 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c16980c9bd82_44 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《贵州省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb93818f1a4b
原文节选
第十八条（节选）　县级以上人民政府可以根据气象灾害应急处置需要，组织有关部门采取下列处置措施：（一）划定气象灾害危险区域，组织人员撤离危险区域；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_4b4f544c5e69_18 : Rule :=
  ⟨"县级以上人民政府可以根据气象灾害应急处置需要，组织有关部门采取下列处置措施", .includeItem, ["划定气象灾害危险区域，组织人员撤离危险区域"]⟩
theorem rule_4b4f544c5e69_18 (e : Evidence) :
    review check_4b4f544c5e69_18 1 e = positive check_4b4f544c5e69_18.mode ↔
    e.scope check_4b4f544c5e69_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4b4f544c5e69_18 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_4b4f544c5e69_18 1 e
set_option maxRecDepth 4096 in
example : tests check_4b4f544c5e69_18 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_4b4f544c5e69_18 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《贵州省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb93818f1a4b
原文节选
第三十三条（节选）　国家行政机关工作人员在气象灾害防御工作中有下列行为之一，尚不构成犯罪的，依法给予行政处分：（一）未按照气象灾害防御规划和应急预案的要求采取必要措施、履行有关职责，导致重大或者特大事故的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_4b4f544c5e69_33 : Rule :=
  ⟨"国家行政机关工作人员在气象灾害防御工作中有下列行为之一，尚不构成犯罪的，依法给予行政处分", .includeItem, ["未按照气象灾害防御规划和应急预案的要求采取必要措施、履行有关职责，导致重大或者特大事故的"]⟩
theorem rule_4b4f544c5e69_33 (e : Evidence) :
    review check_4b4f544c5e69_33 1 e = positive check_4b4f544c5e69_33.mode ↔
    e.scope check_4b4f544c5e69_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4b4f544c5e69_33 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_4b4f544c5e69_33 1 e
set_option maxRecDepth 4096 in
example : tests check_4b4f544c5e69_33 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_4b4f544c5e69_33 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《贵州省河道条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aec339e5140
原文节选
第二十九条（节选）　在河道管理范围内进行下列活动，应当报经县级人民政府水行政主管部门批准；涉及其他部门的，由县级人民政府水行政主管部门会同有关部门批准：（一）取土、淘金；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e26f067e61cc_29 : Rule :=
  ⟨"在河道管理范围内进行下列活动，应当报经县级人民政府水行政主管部门批准；涉及其他部门的，由县级人民政府水行政主管部门会同有关部门批准", .duty, ["取土、淘金"]⟩
theorem rule_e26f067e61cc_29 (e : Evidence) :
    review check_e26f067e61cc_29 1 e = positive check_e26f067e61cc_29.mode ↔
    e.scope check_e26f067e61cc_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e26f067e61cc_29 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e26f067e61cc_29 1 e
set_option maxRecDepth 4096 in
example : tests check_e26f067e61cc_29 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e26f067e61cc_29 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第十七条（节选）　县级以上人民政府有关部门在各自职责范围内履行下列消防工作职责：（一）根据工作特点，将消防安全内容纳入本行业、本系统安全生产政策、规划计划和应急预案；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_662daf1c56b6_17 : Rule :=
  ⟨"县级以上人民政府有关部门在各自职责范围内履行下列消防工作职责", .includeItem, ["根据工作特点，将消防安全内容纳入本行业、本系统安全生产政策、规划计划和应急预案"]⟩
theorem rule_662daf1c56b6_17 (e : Evidence) :
    review check_662daf1c56b6_17 1 e = positive check_662daf1c56b6_17.mode ↔
    e.scope check_662daf1c56b6_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_662daf1c56b6_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_662daf1c56b6_17 1 e
set_option maxRecDepth 4096 in
example : tests check_662daf1c56b6_17 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_662daf1c56b6_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《贵州省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196138661df4bf3
原文节选
第二十二条（节选）　住宅区的物业服务企业或者其他管理人应当履行下列消防工作职责：（一）建立健全消防安全制度，明确消防安全管理人，制定灭火和应急疏散预案；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_662daf1c56b6_22 : Rule :=
  ⟨"住宅区的物业服务企业或者其他管理人应当履行下列消防工作职责", .duty, ["建立健全消防安全制度，明确消防安全管理人，制定灭火和应急疏散预案"]⟩
theorem rule_662daf1c56b6_22 (e : Evidence) :
    review check_662daf1c56b6_22 1 e = positive check_662daf1c56b6_22.mode ↔
    e.scope check_662daf1c56b6_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_662daf1c56b6_22 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_662daf1c56b6_22 1 e
set_option maxRecDepth 4096 in
example : tests check_662daf1c56b6_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_662daf1c56b6_22 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《贵州省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb883a26173c
原文节选
第十一条（节选）　从事水产苗种生产的，应当具备以下条件，并向县级人民政府渔业行政主管部门申请水产苗种生产许可证：（一）有固定的生产场地，水源充足，水质符合渔业用水标准；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b1f26de35566_11 : Rule :=
  ⟨"从事水产苗种生产的，应当具备以下条件，并向县级人民政府渔业行政主管部门申请水产苗种生产许可证", .duty, ["有固定的生产场地，水源充足，水质符合渔业用水标准"]⟩
theorem rule_b1f26de35566_11 (e : Evidence) :
    review check_b1f26de35566_11 1 e = positive check_b1f26de35566_11.mode ↔
    e.scope check_b1f26de35566_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b1f26de35566_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b1f26de35566_11 1 e
set_option maxRecDepth 4096 in
example : tests check_b1f26de35566_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b1f26de35566_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《贵州省畜禽屠宰条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aefd19a516f
原文节选
第二十二条（节选）　严禁畜禽定点屠宰场（点）以及其他单位和个人从事下列活动：（一）对畜禽、畜禽产品注水或者注入其他物质；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a05095de9da9_22 : Rule :=
  ⟨"严禁畜禽定点屠宰场（点）以及其他单位和个人从事下列活动", .includeItem, ["对畜禽、畜禽产品注水或者注入其他物质"]⟩
theorem rule_a05095de9da9_22 (e : Evidence) :
    review check_a05095de9da9_22 1 e = positive check_a05095de9da9_22.mode ↔
    e.scope check_a05095de9da9_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a05095de9da9_22 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a05095de9da9_22 1 e
set_option maxRecDepth 4096 in
example : tests check_a05095de9da9_22 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a05095de9da9_22 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《贵州省自然灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae2eba7a0a20
原文节选
第四十六条（节选）　自然灾害发生后，履行统一领导职责的人民政府应当采取下列一项或者多项应急处置措施：（一）立即向社会发布政府应对措施和公众防范措施；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_46c6e8b741f1_46 : Rule :=
  ⟨"自然灾害发生后，履行统一领导职责的人民政府应当采取下列一项或者多项应急处置措施", .duty, ["立即向社会发布政府应对措施和公众防范措施"]⟩
theorem rule_46c6e8b741f1_46 (e : Evidence) :
    review check_46c6e8b741f1_46 1 e = positive check_46c6e8b741f1_46.mode ↔
    e.scope check_46c6e8b741f1_46.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_46c6e8b741f1_46 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_46c6e8b741f1_46 1 e
set_option maxRecDepth 4096 in
example : tests check_46c6e8b741f1_46 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_46c6e8b741f1_46 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《贵州省茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b32ad5230ac3
原文节选
第十三条（节选）　产茶地区县级以上人民政府及其有关部门应当做好以下茶树种植基地建设工作：（一）鼓励茶树种植基地依法流转，促进规模化经营；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_4d625032bfb3_13 : Rule :=
  ⟨"产茶地区县级以上人民政府及其有关部门应当做好以下茶树种植基地建设工作", .duty, ["鼓励茶树种植基地依法流转，促进规模化经营"]⟩
theorem rule_4d625032bfb3_13 (e : Evidence) :
    review check_4d625032bfb3_13 1 e = positive check_4d625032bfb3_13.mode ↔
    e.scope check_4d625032bfb3_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4d625032bfb3_13 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_4d625032bfb3_13 1 e
set_option maxRecDepth 4096 in
example : tests check_4d625032bfb3_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_4d625032bfb3_13 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《贵州省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf8414875427
原文节选
第二十六条（节选）　地震灾害发生后，地震灾区的县级以上人民政府应当立即启动地震应急预案，其抗震救灾指挥机构应当采取以下紧急措施：（一）迅速组织力量调查并上报受灾情况，提出地震应急救援需求及力量配置方案；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b1002372d816_26 : Rule :=
  ⟨"地震灾害发生后，地震灾区的县级以上人民政府应当立即启动地震应急预案，其抗震救灾指挥机构应当采取以下紧急措施", .duty, ["迅速组织力量调查并上报受灾情况，提出地震应急救援需求及力量配置方案"]⟩
theorem rule_b1002372d816_26 (e : Evidence) :
    review check_b1002372d816_26 1 e = positive check_b1002372d816_26.mode ↔
    e.scope check_b1002372d816_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b1002372d816_26 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b1002372d816_26 1 e
set_option maxRecDepth 4096 in
example : tests check_b1002372d816_26 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b1002372d816_26 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《贵州省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced5d5c3b748f
原文节选
第六十条（节选）　散装食品经营应当符合食品安全标准，并符合下列要求：（一）具有与经营散装食品品种、规模相适应的销售场所；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_fe71c29d6ed8_60 : Rule :=
  ⟨"散装食品经营应当符合食品安全标准，并符合下列要求", .duty, ["具有与经营散装食品品种、规模相适应的销售场所"]⟩
theorem rule_fe71c29d6ed8_60 (e : Evidence) :
    review check_fe71c29d6ed8_60 1 e = positive check_fe71c29d6ed8_60.mode ↔
    e.scope check_fe71c29d6ed8_60.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fe71c29d6ed8_60 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_fe71c29d6ed8_60 1 e
set_option maxRecDepth 4096 in
example : tests check_fe71c29d6ed8_60 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_fe71c29d6ed8_60 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement

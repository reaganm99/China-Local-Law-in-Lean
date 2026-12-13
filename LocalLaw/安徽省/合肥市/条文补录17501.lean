import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《合肥市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfef18f71bb1
原文节选
第三十七条（节选）　本条例下列用语的含义为：（一）中小学校，是指全日制的小学、初级中学、高级中学、特殊教育学校和各类中等职业学校等教育机构；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_44043b58d5e1_37 : Rule :=
  ⟨"本条例下列用语的含义为", .includeItem, ["中小学校，是指全日制的小学、初级中学、高级中学、特殊教育学校和各类中等职业学校等教育机构"]⟩
theorem rule_44043b58d5e1_37 (e : Evidence) :
    review check_44043b58d5e1_37 1 e = positive check_44043b58d5e1_37.mode ↔
    e.scope check_44043b58d5e1_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_44043b58d5e1_37 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_44043b58d5e1_37 1 e
set_option maxRecDepth 4096 in
example : tests check_44043b58d5e1_37 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_44043b58d5e1_37 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《合肥市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efd450eb73ff
原文节选
第四十条（节选）　发生下列危及安全情形之一，需要立即使用建筑物及其附属设施的维修资金的，业主委员会、相关业主应当提出应急处置方案，并在住宅小区公告，报维修资金监管部门审核后，直接申请使用：（一）屋面、外墙体防水损坏造成渗漏的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_acefd529c497_40 : Rule :=
  ⟨"发生下列危及安全情形之一，需要立即使用建筑物及其附属设施的维修资金的，业主委员会、相关业主应当提出应急处置方案，并在住宅小区公告，报维修资金监管部门审核后，直接申请使用", .includeItem, ["屋面、外墙体防水损坏造成渗漏的"]⟩
theorem rule_acefd529c497_40 (e : Evidence) :
    review check_acefd529c497_40 1 e = positive check_acefd529c497_40.mode ↔
    e.scope check_acefd529c497_40.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_acefd529c497_40 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_acefd529c497_40 1 e
set_option maxRecDepth 4096 in
example : tests check_acefd529c497_40 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_acefd529c497_40 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《合肥市文物保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ae68e419c
原文节选
第十条（节选）　在文物保护单位保护范围内，不得从事下列活动：（一）擅自进行与文物保护无关的建设工程；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c88ce677dfa7_10 : Rule :=
  ⟨"在文物保护单位保护范围内，不得从事下列活动", .ban, ["擅自进行与文物保护无关的建设工程"]⟩
theorem rule_c88ce677dfa7_10 (e : Evidence) :
    review check_c88ce677dfa7_10 1 e = positive check_c88ce677dfa7_10.mode ↔
    e.scope check_c88ce677dfa7_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c88ce677dfa7_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c88ce677dfa7_10 1 e
set_option maxRecDepth 4096 in
example : tests check_c88ce677dfa7_10 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c88ce677dfa7_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《合肥市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9
原文节选
第八条（节选）　乡镇人民政府、街道办事处应当做好下列工作：（一）建立消防安全组织，根据需要设立消防安全工作站，确定消防管理人员，负责日常消防管理工作；
首项核对列明工作
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d236f17a97c9_8 : Rule :=
  ⟨"乡镇人民政府、街道办事处应当做好下列工作", .task, ["建立消防安全组织，根据需要设立消防安全工作站，确定消防管理人员，负责日常消防管理工作"]⟩
theorem rule_d236f17a97c9_8 (e : Evidence) :
    review check_d236f17a97c9_8 1 e = positive check_d236f17a97c9_8.mode ↔
    e.scope check_d236f17a97c9_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d236f17a97c9_8 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d236f17a97c9_8 1 e
set_option maxRecDepth 4096 in
example : tests check_d236f17a97c9_8 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .taskMatch, .taskMatch, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d236f17a97c9_8 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《合肥市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9
原文节选
第九条（节选）　市、县（市）区消防救援机构应当做好下列工作：（一）定期对本地区消防安全形势进行一次综合分析评估，并报告本级人民政府；
首项核对列明工作
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d236f17a97c9_9 : Rule :=
  ⟨"市、县（市）区消防救援机构应当做好下列工作", .task, ["定期对本地区消防安全形势进行一次综合分析评估，并报告本级人民政府"]⟩
theorem rule_d236f17a97c9_9 (e : Evidence) :
    review check_d236f17a97c9_9 1 e = positive check_d236f17a97c9_9.mode ↔
    e.scope check_d236f17a97c9_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d236f17a97c9_9 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d236f17a97c9_9 1 e
set_option maxRecDepth 4096 in
example : tests check_d236f17a97c9_9 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .taskMatch, .taskMatch, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d236f17a97c9_9 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《合肥市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180747d968d124d
原文节选
第三十二条（节选）　在燃气设施保护范围内，禁止从事下列危及燃气设施安全的活动：（一）建设占压地下燃气管线的建筑物、构筑物或者其他设施；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_4025f028eb97_32 : Rule :=
  ⟨"在燃气设施保护范围内，禁止从事下列危及燃气设施安全的活动", .ban, ["建设占压地下燃气管线的建筑物、构筑物或者其他设施"]⟩
theorem rule_4025f028eb97_32 (e : Evidence) :
    review check_4025f028eb97_32 1 e = positive check_4025f028eb97_32.mode ↔
    e.scope check_4025f028eb97_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4025f028eb97_32 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_4025f028eb97_32 1 e
set_option maxRecDepth 4096 in
example : tests check_4025f028eb97_32 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_4025f028eb97_32 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《合肥市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845a43a04e3
原文节选
第五条（节选）　社会治安综合治理的主要任务是：（一）依法打击各种危害社会的犯罪活动，严惩严重危害社会治安的刑事犯罪分子，查禁、取缔各种危害社会治安的丑恶行为；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_4938627d94e0_5 : Rule :=
  ⟨"社会治安综合治理的主要任务是", .includeItem, ["依法打击各种危害社会的犯罪活动，严惩严重危害社会治安的刑事犯罪分子，查禁、取缔各种危害社会治安的丑恶行为"]⟩
theorem rule_4938627d94e0_5 (e : Evidence) :
    review check_4938627d94e0_5 1 e = positive check_4938627d94e0_5.mode ↔
    e.scope check_4938627d94e0_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4938627d94e0_5 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_4938627d94e0_5 1 e
set_option maxRecDepth 4096 in
example : tests check_4938627d94e0_5 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_4938627d94e0_5 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《合肥市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284603bd0539
原文节选
第三十二条（节选）　高架道路和上跨式立交桥，禁止行人和下列车辆通行：（一）摩托车、非标准车、残疾人机动轮椅车、电动自行车、自行车以及其他非机动车；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c8b59d605363_32 : Rule :=
  ⟨"高架道路和上跨式立交桥，禁止行人和下列车辆通行", .ban, ["摩托车、非标准车、残疾人机动轮椅车、电动自行车、自行车以及其他非机动车"]⟩
theorem rule_c8b59d605363_32 (e : Evidence) :
    review check_c8b59d605363_32 1 e = positive check_c8b59d605363_32.mode ↔
    e.scope check_c8b59d605363_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c8b59d605363_32 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c8b59d605363_32 1 e
set_option maxRecDepth 4096 in
example : tests check_c8b59d605363_32 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c8b59d605363_32 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《合肥市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844f848b5e305f
原文节选
第十七条（节选）　下列区域不得停放非机动车：（一）消防车通道、消防车登高操作场地、疏散通道、安全出口、公交及轨道交通站点等公共设施处；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a761f4bb454d_17 : Rule :=
  ⟨"下列区域不得停放非机动车", .includeItem, ["消防车通道、消防车登高操作场地、疏散通道、安全出口、公交及轨道交通站点等公共设施处"]⟩
theorem rule_a761f4bb454d_17 (e : Evidence) :
    review check_a761f4bb454d_17 1 e = positive check_a761f4bb454d_17.mode ↔
    e.scope check_a761f4bb454d_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a761f4bb454d_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a761f4bb454d_17 1 e
set_option maxRecDepth 4096 in
example : tests check_a761f4bb454d_17 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a761f4bb454d_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement

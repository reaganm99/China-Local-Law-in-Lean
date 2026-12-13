import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文节选
第二十七条（节选）　下列人员准予行使选举权利，可予选民登记：（一）被判处有期徒刑、拘役、管制而没有附加剥夺政治权利的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0c99e12c1a6d_27 : Rule :=
  ⟨"下列人员准予行使选举权利，可予选民登记", .includeItem, ["被判处有期徒刑、拘役、管制而没有附加剥夺政治权利的"]⟩
theorem rule_0c99e12c1a6d_27 (e : Evidence) :
    review check_0c99e12c1a6d_27 1 e = positive check_0c99e12c1a6d_27.mode ↔
    e.scope check_0c99e12c1a6d_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0c99e12c1a6d_27 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0c99e12c1a6d_27 1 e
set_option maxRecDepth 4096 in
example : tests check_0c99e12c1a6d_27 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0c99e12c1a6d_27 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《海南省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017330f6deb00ba9
原文节选
第三条（节选）　多元化解纠纷工作应当坚持党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的社会治理体系，并遵循下列原则：（一）尊重当事人意愿；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_efdd6ec6e3bf_3 : Rule :=
  ⟨"多元化解纠纷工作应当坚持党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的社会治理体系，并遵循下列原则", .duty, ["尊重当事人意愿"]⟩
theorem rule_efdd6ec6e3bf_3 (e : Evidence) :
    review check_efdd6ec6e3bf_3 1 e = positive check_efdd6ec6e3bf_3.mode ↔
    e.scope check_efdd6ec6e3bf_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_efdd6ec6e3bf_3 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_efdd6ec6e3bf_3 1 e
set_option maxRecDepth 4096 in
example : tests check_efdd6ec6e3bf_3 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_efdd6ec6e3bf_3 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《海南省大数据开发应用条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd8bb2b814a5e
原文节选
第四十四条（节选）　县级以上有关部门按照下列规定，履行大数据安全管理职责：（一）网信部门负责统筹协调大数据安全和相关监督管理。
首项核对办理规定
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_9693e8ff41f2_44 : Rule :=
  ⟨"县级以上有关部门按照下列规定，履行大数据安全管理职责", .standard, ["网信部门负责统筹协调大数据安全和相关监督管理"]⟩
theorem rule_9693e8ff41f2_44 (e : Evidence) :
    review check_9693e8ff41f2_44 1 e = positive check_9693e8ff41f2_44.mode ↔
    e.scope check_9693e8ff41f2_44.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9693e8ff41f2_44 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_9693e8ff41f2_44 1 e
set_option maxRecDepth 4096 in
example : tests check_9693e8ff41f2_44 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_9693e8ff41f2_44 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《海南省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a7785095a
原文节选
第十九条（节选）　对依法举行的集会、游行、示威，主管机关应派出人民警察采取有效措施，保障其顺利进行：(一)疏导车辆、行人，维护交通秩序；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b0ec215c7918_19 : Rule :=
  ⟨"对依法举行的集会、游行、示威，主管机关应派出人民警察采取有效措施，保障其顺利进行", .includeItem, ["疏导车辆、行人，维护交通秩序"]⟩
theorem rule_b0ec215c7918_19 (e : Evidence) :
    review check_b0ec215c7918_19 1 e = positive check_b0ec215c7918_19.mode ↔
    e.scope check_b0ec215c7918_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b0ec215c7918_19 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b0ec215c7918_19 1 e
set_option maxRecDepth 4096 in
example : tests check_b0ec215c7918_19 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b0ec215c7918_19 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《海南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756987c28c3ab2
原文节选
第十条（节选）　公民应当提高生态环保意识，自觉爱护生态环境，遵守下列规定：（一）不露天焚烧秸秆、垃圾；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d75aef215379_10 : Rule :=
  ⟨"公民应当提高生态环保意识，自觉爱护生态环境，遵守下列规定", .duty, ["不露天焚烧秸秆、垃圾"]⟩
theorem rule_d75aef215379_10 (e : Evidence) :
    review check_d75aef215379_10 1 e = positive check_d75aef215379_10.mode ↔
    e.scope check_d75aef215379_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d75aef215379_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d75aef215379_10 1 e
set_option maxRecDepth 4096 in
example : tests check_d75aef215379_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d75aef215379_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《海南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756987c28c3ab2
原文节选
第十七条（节选）　公民应当文明就医，遵守下列规定：（一）尊重医学规律和医务人员，遵守诊疗服务制度，配合开展诊疗活动；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d75aef215379_17 : Rule :=
  ⟨"公民应当文明就医，遵守下列规定", .duty, ["尊重医学规律和医务人员，遵守诊疗服务制度，配合开展诊疗活动"]⟩
theorem rule_d75aef215379_17 (e : Evidence) :
    review check_d75aef215379_17 1 e = positive check_d75aef215379_17.mode ↔
    e.scope check_d75aef215379_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d75aef215379_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d75aef215379_17 1 e
set_option maxRecDepth 4096 in
example : tests check_d75aef215379_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d75aef215379_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《海南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128009c7641fb
原文节选
第四条（节选）　社会治安综合治理的主要任务：(一)打击各种危害社会的违法犯罪活动，依法严惩严重危害社会治安和经济建设的犯罪分子；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_87004d71769d_4 : Rule :=
  ⟨"社会治安综合治理的主要任务", .includeItem, ["打击各种危害社会的违法犯罪活动，依法严惩严重危害社会治安和经济建设的犯罪分子"]⟩
theorem rule_87004d71769d_4 (e : Evidence) :
    review check_87004d71769d_4 1 e = positive check_87004d71769d_4.mode ↔
    e.scope check_87004d71769d_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_87004d71769d_4 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_87004d71769d_4 1 e
set_option maxRecDepth 4096 in
example : tests check_87004d71769d_4 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_87004d71769d_4 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《海南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128009c7641fb
原文节选
第十三条（节选）　人民检察机关主要职责：(一)行使检察权，严厉打击严重危害社会治安的刑事犯罪活动，依法严惩贪污、贿赂犯罪分子；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_87004d71769d_13 : Rule :=
  ⟨"人民检察机关主要职责", .includeItem, ["行使检察权，严厉打击严重危害社会治安的刑事犯罪活动，依法严惩贪污、贿赂犯罪分子"]⟩
theorem rule_87004d71769d_13 (e : Evidence) :
    review check_87004d71769d_13 1 e = positive check_87004d71769d_13.mode ↔
    e.scope check_87004d71769d_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_87004d71769d_13 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_87004d71769d_13 1 e
set_option maxRecDepth 4096 in
example : tests check_87004d71769d_13 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_87004d71769d_13 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《海南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592ed01890
原文节选
第三十条（节选）　任何单位和个人不得有下列行为:（一）擅自拆除、迁移、损毁邮政信箱（筒）、邮政报刊亭、信报箱等邮政设施；
首项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_54f7ec134c97_30 : Rule :=
  ⟨"任何单位和个人不得有下列行为", .ban, ["擅自拆除、迁移、损毁邮政信箱（筒）、邮政报刊亭、信报箱等邮政设施"]⟩
theorem rule_54f7ec134c97_30 (e : Evidence) :
    review check_54f7ec134c97_30 1 e = positive check_54f7ec134c97_30.mode ↔
    e.scope check_54f7ec134c97_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_54f7ec134c97_30 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_54f7ec134c97_30 1 e
set_option maxRecDepth 4096 in
example : tests check_54f7ec134c97_30 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_54f7ec134c97_30 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《海南省院前医疗急救管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a30788e9028e8
原文节选
第二十八条（节选）　单位和个人有下列情形之一，扰乱院前医疗急救服务工作秩序，构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：（一）恶意拨打、占用“120”呼叫号码和线路资源，冒用院前医疗急救机构以及“120”的名称和标识，致使院前医疗急救服务工作不能正常进行；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_8e86b1c274aa_28 : Rule :=
  ⟨"单位和个人有下列情形之一，扰乱院前医疗急救服务工作秩序，构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任", .includeItem, ["恶意拨打、占用“120”呼叫号码和线路资源，冒用院前医疗急救机构以及“120”的名称和标识，致使院前医疗急救服务工作不能正常进行"]⟩
theorem rule_8e86b1c274aa_28 (e : Evidence) :
    review check_8e86b1c274aa_28 1 e = positive check_8e86b1c274aa_28.mode ↔
    e.scope check_8e86b1c274aa_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8e86b1c274aa_28 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_8e86b1c274aa_28 1 e
set_option maxRecDepth 4096 in
example : tests check_8e86b1c274aa_28 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_8e86b1c274aa_28 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement

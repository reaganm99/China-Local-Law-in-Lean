import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《黑龙江省产品质量条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48812873cdf
原文节选
第八条（节选）　监督检查以及产品质量检验的依据：\（一）法律、法规和规章的规定；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d5e72f3df432_8 : Rule :=
  ⟨"监督检查以及产品质量检验的依据：", .includeItem, ["法律、法规和规章的规定；"]⟩
theorem rule_d5e72f3df432_8 (e : Evidence) :
    review check_d5e72f3df432_8 1 e = positive check_d5e72f3df432_8.mode ↔
    e.scope check_d5e72f3df432_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d5e72f3df432_8 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d5e72f3df432_8 1 e
set_option maxRecDepth 4096 in
example : tests check_d5e72f3df432_8 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d5e72f3df432_8 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省产品质量条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48812873cdf
原文节选
第十二条（节选）　县级以上产品质量监督部门根据已经取得的违法嫌疑证据或者举报，对涉嫌违反《产品质量法》和本条例规定的行为进行日常检查时，不受本条例第六条的限制，并可以行使下列职权：\（一）实施现场检查；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d5e72f3df432_12 : Rule :=
  ⟨"县级以上产品质量监督部门根据已经取得的违法嫌疑证据或者举报，对涉嫌违反《产品质量法》和本条例规定的行为进行日常检查时，不受本条例第六条的限制，并可以行使下列职权：", .includeItem, ["实施现场检查；"]⟩
theorem rule_d5e72f3df432_12 (e : Evidence) :
    review check_d5e72f3df432_12 1 e = positive check_d5e72f3df432_12.mode ↔
    e.scope check_d5e72f3df432_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d5e72f3df432_12 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d5e72f3df432_12 1 e
set_option maxRecDepth 4096 in
example : tests check_d5e72f3df432_12 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d5e72f3df432_12 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省产品质量条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48812873cdf
原文节选
第十七条（节选）　产品质量应当符合下列要求：\（一）不存在危及人身、财产安全的不合理的危险，有保障人体健康和人身、财产安全的国家标准、行业标准、地方标准的，应当符合该标准；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d5e72f3df432_17 : Rule :=
  ⟨"产品质量应当符合下列要求：", .duty, ["不存在危及人身、财产安全的不合理的危险，有保障人体健康和人身、财产安全的国家标准、行业标准、地方标准的，应当符合该标准；"]⟩
theorem rule_d5e72f3df432_17 (e : Evidence) :
    review check_d5e72f3df432_17 1 e = positive check_d5e72f3df432_17.mode ↔
    e.scope check_d5e72f3df432_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d5e72f3df432_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d5e72f3df432_17 1 e
set_option maxRecDepth 4096 in
example : tests check_d5e72f3df432_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d5e72f3df432_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省产品质量条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48812873cdf
原文节选
第三十九条（节选）　有下列行为之一的，依照本条例对销售者的处罚规定处罚：\（一）在产品销售和服务贸易中的赠品、各种抽奖活动中的奖品以及削价产品不符合质量规定的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d5e72f3df432_39 : Rule :=
  ⟨"有下列行为之一的，依照本条例对销售者的处罚规定处罚：", .includeItem, ["在产品销售和服务贸易中的赠品、各种抽奖活动中的奖品以及削价产品不符合质量规定的；"]⟩
theorem rule_d5e72f3df432_39 (e : Evidence) :
    review check_d5e72f3df432_39 1 e = positive check_d5e72f3df432_39.mode ↔
    e.scope check_d5e72f3df432_39.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d5e72f3df432_39 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d5e72f3df432_39 1 e
set_option maxRecDepth 4096 in
example : tests check_d5e72f3df432_39 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d5e72f3df432_39 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省产品质量条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48812873cdf
原文节选
第四十五条（节选）　产品质量监督部门或者工商行政管理部门的行政执法人员以及有关人员有下列行为之一的，依法给予行政处分：\（一）不履行法定职责的失职行为；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d5e72f3df432_45 : Rule :=
  ⟨"产品质量监督部门或者工商行政管理部门的行政执法人员以及有关人员有下列行为之一的，依法给予行政处分：", .includeItem, ["不履行法定职责的失职行为；"]⟩
theorem rule_d5e72f3df432_45 (e : Evidence) :
    review check_d5e72f3df432_45 1 e = positive check_d5e72f3df432_45.mode ↔
    e.scope check_d5e72f3df432_45.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d5e72f3df432_45 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d5e72f3df432_45 1 e
set_option maxRecDepth 4096 in
example : tests check_d5e72f3df432_45 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d5e72f3df432_45 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省体育场所管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec05145f97748
原文节选
第二十三条（节选）　对违反本条例的单位和个人，县级以上体育行政部门，可视情节轻重按下列规定予以处罚：\（一）违反本条例第十条，未经体育行政部门同意改建、扩建及拆迁公共体育场所，造成其使用性质改变、使用面积减少的，责令其立即改正，并处５０００元至５万元罚款。
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c19d20ccd193_23 : Rule :=
  ⟨"对违反本条例的单位和个人，县级以上体育行政部门，可视情节轻重按下列规定予以处罚：", .includeItem, ["违反本条例第十条，未经体育行政部门同意改建、扩建及拆迁公共体育场所，造成其使用性质改变、使用面积减少的，责令其立即改正，并处５０００元至５万元罚款。"]⟩
theorem rule_c19d20ccd193_23 (e : Evidence) :
    review check_c19d20ccd193_23 1 e = positive check_c19d20ccd193_23.mode ↔
    e.scope check_c19d20ccd193_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c19d20ccd193_23 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c19d20ccd193_23 1 e
set_option maxRecDepth 4096 in
example : tests check_c19d20ccd193_23 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c19d20ccd193_23 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省公共场所和特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3d925902813
原文节选
第三条（节选）　本条例所称公共场所是指：（一）车站、港口、码头、机场、停车场等交通运输场所；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_864f6caba34a_3 : Rule :=
  ⟨"本条例所称公共场所是指：", .includeItem, ["车站、港口、码头、机场、停车场等交通运输场所；"]⟩
theorem rule_864f6caba34a_3 (e : Evidence) :
    review check_864f6caba34a_3 1 e = positive check_864f6caba34a_3.mode ↔
    e.scope check_864f6caba34a_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_864f6caba34a_3 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_864f6caba34a_3 1 e
set_option maxRecDepth 4096 in
example : tests check_864f6caba34a_3 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_864f6caba34a_3 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省公共场所和特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3d925902813
原文节选
第四条（节选）　本条例所称的特种行业是指：（一）旅馆业；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_864f6caba34a_4 : Rule :=
  ⟨"本条例所称的特种行业是指：", .includeItem, ["旅馆业；"]⟩
theorem rule_864f6caba34a_4 (e : Evidence) :
    review check_864f6caba34a_4 1 e = positive check_864f6caba34a_4.mode ↔
    e.scope check_864f6caba34a_4.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_864f6caba34a_4 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_864f6caba34a_4 1 e
set_option maxRecDepth 4096 in
example : tests check_864f6caba34a_4 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_864f6caba34a_4 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省公共场所和特种行业治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3d925902813
原文节选
第十一条（节选）　公共场所、特种行业的法定代表人或者负责人为治安责任人，其责任是：（一）根据场所规模，配备专、兼职治安员或者按照有关规定配备保安员，组织本单位的保安员、治安员接受治安业务培训；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_864f6caba34a_11 : Rule :=
  ⟨"公共场所、特种行业的法定代表人或者负责人为治安责任人，其责任是：", .includeItem, ["根据场所规模，配备专、兼职治安员或者按照有关规定配备保安员，组织本单位的保安员、治安员接受治安业务培训；"]⟩
theorem rule_864f6caba34a_11 (e : Evidence) :
    review check_864f6caba34a_11 1 e = positive check_864f6caba34a_11.mode ↔
    e.scope check_864f6caba34a_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_864f6caba34a_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_864f6caba34a_11 1 e
set_option maxRecDepth 4096 in
example : tests check_864f6caba34a_11 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_864f6caba34a_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省农村合作经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd42440d69
原文节选
第十四条（节选）　承包合同有下列情况之一的，为无效合同:\（一）违反国家法律、法规的;
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0df572eb6a0a_14 : Rule :=
  ⟨"承包合同有下列情况之一的，为无效合同:", .includeItem, ["违反国家法律、法规的;"]⟩
theorem rule_0df572eb6a0a_14 (e : Evidence) :
    review check_0df572eb6a0a_14 1 e = positive check_0df572eb6a0a_14.mode ↔
    e.scope check_0df572eb6a0a_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0df572eb6a0a_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0df572eb6a0a_14 1 e
set_option maxRecDepth 4096 in
example : tests check_0df572eb6a0a_14 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0df572eb6a0a_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省农村合作经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd42440d69
原文节选
第十七条（节选）　凡发生下列情况之一的，允许变更或解除承包合同:\（一）承包合同当事人双方协商一致，且不损害国家、集体利益的;
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0df572eb6a0a_17 : Rule :=
  ⟨"凡发生下列情况之一的，允许变更或解除承包合同:", .includeItem, ["承包合同当事人双方协商一致，且不损害国家、集体利益的;"]⟩
theorem rule_0df572eb6a0a_17 (e : Evidence) :
    review check_0df572eb6a0a_17 1 e = positive check_0df572eb6a0a_17.mode ↔
    e.scope check_0df572eb6a0a_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0df572eb6a0a_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0df572eb6a0a_17 1 e
set_option maxRecDepth 4096 in
example : tests check_0df572eb6a0a_17 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0df572eb6a0a_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省农村合作经济承包合同管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd42440d69
原文节选
第二十一条（节选）　发包方未履行承包合同义务，有下列行为之一的，应向承包方赔偿经济损失，并追究其当事人的责任。\（一）不按承包合同规定提供生产条件和服务的;
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0df572eb6a0a_21 : Rule :=
  ⟨"发包方未履行承包合同义务，有下列行为之一的，应向承包方赔偿经济损失，并追究其当事人的责任。", .includeItem, ["不按承包合同规定提供生产条件和服务的;"]⟩
theorem rule_0df572eb6a0a_21 (e : Evidence) :
    review check_0df572eb6a0a_21 1 e = positive check_0df572eb6a0a_21.mode ↔
    e.scope check_0df572eb6a0a_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0df572eb6a0a_21 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0df572eb6a0a_21 1 e
set_option maxRecDepth 4096 in
example : tests check_0df572eb6a0a_21 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0df572eb6a0a_21 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174b9d25b050c17
原文节选
第十条（节选）　农村集体经济组织成员享有下列权利：（一）选举权和被选举权、表决权；
列举首项与共同条件之按项核对权利行使
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_dfdb2f762c2a_10 : Rule :=
  ⟨"农村集体经济组织成员享有下列权利：", .right, ["选举权和被选举权、表决权；"]⟩
theorem rule_dfdb2f762c2a_10 (e : Evidence) :
    review check_dfdb2f762c2a_10 1 e = positive check_dfdb2f762c2a_10.mode ↔
    e.scope check_dfdb2f762c2a_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_dfdb2f762c2a_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_dfdb2f762c2a_10 1 e
set_option maxRecDepth 4096 in
example : tests check_dfdb2f762c2a_10 =
    [.badIndex, .badIndex, .rightMatch, .rightMatch, .rightMatch, .rightMatch, .rightMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_dfdb2f762c2a_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省发展乡镇企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf70e8fb50a9
原文节选
第二条（节选）　本条例所称乡镇企业包括：\(一)乡镇、村(含村民小组，下同)集体企业；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_be3312706a53_2 : Rule :=
  ⟨"本条例所称乡镇企业包括：", .includeItem, ["乡镇、村(含村民小组，下同)集体企业；"]⟩
theorem rule_be3312706a53_2 (e : Evidence) :
    review check_be3312706a53_2 1 e = positive check_be3312706a53_2.mode ↔
    e.scope check_be3312706a53_2.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_be3312706a53_2 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_be3312706a53_2 1 e
set_option maxRecDepth 4096 in
example : tests check_be3312706a53_2 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_be3312706a53_2 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省发展乡镇企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf70e8fb50a9
原文节选
第十四条（节选）　对下列乡镇企业，金融机构在同等条件下优先给予贷款扶持：\(一)从事农副产品加工、贮存、运销经营的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_be3312706a53_14 : Rule :=
  ⟨"对下列乡镇企业，金融机构在同等条件下优先给予贷款扶持：", .includeItem, ["从事农副产品加工、贮存、运销经营的；"]⟩
theorem rule_be3312706a53_14 (e : Evidence) :
    review check_be3312706a53_14 1 e = positive check_be3312706a53_14.mode ↔
    e.scope check_be3312706a53_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_be3312706a53_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_be3312706a53_14 1 e
set_option maxRecDepth 4096 in
example : tests check_be3312706a53_14 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_be3312706a53_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省唐渤海国上京龙泉府遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128468f5905ad
原文节选
第十九条（节选）　在重点保护区内，禁止与文物保护无关的下列行为：\（一）挖沟、取土、筑路、打井、建房、修坟、深翻、平整土地、采伐树木、放牧等；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_65200513a5f1_19 : Rule :=
  ⟨"在重点保护区内，禁止与文物保护无关的下列行为：", .ban, ["挖沟、取土、筑路、打井、建房、修坟、深翻、平整土地、采伐树木、放牧等；"]⟩
theorem rule_65200513a5f1_19 (e : Evidence) :
    review check_65200513a5f1_19 1 e = positive check_65200513a5f1_19.mode ↔
    e.scope check_65200513a5f1_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_65200513a5f1_19 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_65200513a5f1_19 1 e
set_option maxRecDepth 4096 in
example : tests check_65200513a5f1_19 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_65200513a5f1_19 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06dec9d7c7b
原文节选
第十九条（节选）　失业保险基金用于下列项目支出：\（一）失业保险金；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_fe251720b6fc_19 : Rule :=
  ⟨"失业保险基金用于下列项目支出：", .includeItem, ["失业保险金；"]⟩
theorem rule_fe251720b6fc_19 (e : Evidence) :
    review check_fe251720b6fc_19 1 e = positive check_fe251720b6fc_19.mode ↔
    e.scope check_fe251720b6fc_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fe251720b6fc_19 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_fe251720b6fc_19 1 e
set_option maxRecDepth 4096 in
example : tests check_fe251720b6fc_19 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_fe251720b6fc_19 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06dec9d7c7b
原文节选
第二十五条（节选）　失业人员有下列情形之一的，不得继续享受失业保险待遇：\（一）重新就业的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_fe251720b6fc_25 : Rule :=
  ⟨"失业人员有下列情形之一的，不得继续享受失业保险待遇：", .includeItem, ["重新就业的；"]⟩
theorem rule_fe251720b6fc_25 (e : Evidence) :
    review check_fe251720b6fc_25 1 e = positive check_fe251720b6fc_25.mode ↔
    e.scope check_fe251720b6fc_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fe251720b6fc_25 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_fe251720b6fc_25 1 e
set_option maxRecDepth 4096 in
example : tests check_fe251720b6fc_25 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_fe251720b6fc_25 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06dec9d7c7b
原文节选
第二十八条（节选）　失业人员在领取失业保险金期间的医疗补助金按月发给，其标准为：\（一）缴费时间不足5年的，为本人失业保险金的6%；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_fe251720b6fc_28 : Rule :=
  ⟨"失业人员在领取失业保险金期间的医疗补助金按月发给，其标准为：", .includeItem, ["缴费时间不足5年的，为本人失业保险金的6%；"]⟩
theorem rule_fe251720b6fc_28 (e : Evidence) :
    review check_fe251720b6fc_28 1 e = positive check_fe251720b6fc_28.mode ↔
    e.scope check_fe251720b6fc_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fe251720b6fc_28 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_fe251720b6fc_28 1 e
set_option maxRecDepth 4096 in
example : tests check_fe251720b6fc_28 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_fe251720b6fc_28 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06dec9d7c7b
原文节选
第三十条（节选）　失业人员领取失业保险金期间死亡的，一次性发给其供养的配偶、直系亲属抚恤金，具体标准为：\（一）供养1人的，为死者生前12个月的失业保险金；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_fe251720b6fc_30 : Rule :=
  ⟨"失业人员领取失业保险金期间死亡的，一次性发给其供养的配偶、直系亲属抚恤金，具体标准为：", .includeItem, ["供养1人的，为死者生前12个月的失业保险金；"]⟩
theorem rule_fe251720b6fc_30 (e : Evidence) :
    review check_fe251720b6fc_30 1 e = positive check_fe251720b6fc_30.mode ↔
    e.scope check_fe251720b6fc_30.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fe251720b6fc_30 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_fe251720b6fc_30 1 e
set_option maxRecDepth 4096 in
example : tests check_fe251720b6fc_30 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_fe251720b6fc_30 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06dec9d7c7b
原文节选
第三十二条（节选）　劳动保障行政部门管理失业保险工作，履行下列职责：\（一）宣传贯彻实施失业保险法律、法规；
列举首项与共同条件之按项核对明列职责
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_fe251720b6fc_32 : Rule :=
  ⟨"劳动保障行政部门管理失业保险工作，履行下列职责：", .role, ["宣传贯彻实施失业保险法律、法规；"]⟩
theorem rule_fe251720b6fc_32 (e : Evidence) :
    review check_fe251720b6fc_32 1 e = positive check_fe251720b6fc_32.mode ↔
    e.scope check_fe251720b6fc_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fe251720b6fc_32 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_fe251720b6fc_32 1 e
set_option maxRecDepth 4096 in
example : tests check_fe251720b6fc_32 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_fe251720b6fc_32 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06dec9d7c7b
原文节选
第三十三条（节选）　社会保险经办机构具体承办失业保险工作，履行下列职责：\（一）负责失业人员的登记、调查、统计和管理工作；
列举首项与共同条件之按项核对明列职责
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_fe251720b6fc_33 : Rule :=
  ⟨"社会保险经办机构具体承办失业保险工作，履行下列职责：", .role, ["负责失业人员的登记、调查、统计和管理工作；"]⟩
theorem rule_fe251720b6fc_33 (e : Evidence) :
    review check_fe251720b6fc_33 1 e = positive check_fe251720b6fc_33.mode ↔
    e.scope check_fe251720b6fc_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fe251720b6fc_33 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_fe251720b6fc_33 1 e
set_option maxRecDepth 4096 in
example : tests check_fe251720b6fc_33 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_fe251720b6fc_33 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省奶业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb813b041533
原文节选
第七条（节选）　奶牛饲养应当具备的基本条件：\（一）有独立的奶牛饲养场区或者圈舍；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0256bb63654b_7 : Rule :=
  ⟨"奶牛饲养应当具备的基本条件：", .includeItem, ["有独立的奶牛饲养场区或者圈舍；"]⟩
theorem rule_0256bb63654b_7 (e : Evidence) :
    review check_0256bb63654b_7 1 e = positive check_0256bb63654b_7.mode ↔
    e.scope check_0256bb63654b_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0256bb63654b_7 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0256bb63654b_7 1 e
set_option maxRecDepth 4096 in
example : tests check_0256bb63654b_7 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0256bb63654b_7 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省奶业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb813b041533
原文节选
第二十四条（节选）　奶站建立的基本条件：\（一）有固定房舍八十平方米以上；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0256bb63654b_24 : Rule :=
  ⟨"奶站建立的基本条件：", .includeItem, ["有固定房舍八十平方米以上；"]⟩
theorem rule_0256bb63654b_24 (e : Evidence) :
    review check_0256bb63654b_24 1 e = positive check_0256bb63654b_24.mode ↔
    e.scope check_0256bb63654b_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0256bb63654b_24 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0256bb63654b_24 1 e
set_option maxRecDepth 4096 in
example : tests check_0256bb63654b_24 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0256bb63654b_24 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省奶业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb813b041533
原文节选
第二十八条（节选）　企业、奶站收购或者销售生牛奶时，不得有下列行为：\（一）掺杂使假；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0256bb63654b_28 : Rule :=
  ⟨"企业、奶站收购或者销售生牛奶时，不得有下列行为：", .ban, ["掺杂使假；"]⟩
theorem rule_0256bb63654b_28 (e : Evidence) :
    review check_0256bb63654b_28 1 e = positive check_0256bb63654b_28.mode ↔
    e.scope check_0256bb63654b_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0256bb63654b_28 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0256bb63654b_28 1 e
set_option maxRecDepth 4096 in
example : tests check_0256bb63654b_28 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0256bb63654b_28 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省奶业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb813b041533
原文节选
第二十九条（节选）　奶户、场销售生牛奶时，不得有下列行为：\（一）掺杂使假；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0256bb63654b_29 : Rule :=
  ⟨"奶户、场销售生牛奶时，不得有下列行为：", .ban, ["掺杂使假；"]⟩
theorem rule_0256bb63654b_29 (e : Evidence) :
    review check_0256bb63654b_29 1 e = positive check_0256bb63654b_29.mode ↔
    e.scope check_0256bb63654b_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0256bb63654b_29 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0256bb63654b_29 1 e
set_option maxRecDepth 4096 in
example : tests check_0256bb63654b_29 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0256bb63654b_29 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省奶业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb813b041533
原文节选
第三十七条（节选）　企业设立应当具备下列条件：\（一）符合省奶业发展规划；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0256bb63654b_37 : Rule :=
  ⟨"企业设立应当具备下列条件：", .duty, ["符合省奶业发展规划；"]⟩
theorem rule_0256bb63654b_37 (e : Evidence) :
    review check_0256bb63654b_37 1 e = positive check_0256bb63654b_37.mode ↔
    e.scope check_0256bb63654b_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0256bb63654b_37 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0256bb63654b_37 1 e
set_option maxRecDepth 4096 in
example : tests check_0256bb63654b_37 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0256bb63654b_37 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省实施《中华人民共和国公益事业捐赠法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d760381659
原文节选
第十八条（节选）　受赠人的行政主管部门对受赠人，应当行使以下监督职权:\（一）负责受赠财产使用管理情况的年度检查;
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7cfc5bd2fa3b_18 : Rule :=
  ⟨"受赠人的行政主管部门对受赠人，应当行使以下监督职权:", .duty, ["负责受赠财产使用管理情况的年度检查;"]⟩
theorem rule_7cfc5bd2fa3b_18 (e : Evidence) :
    review check_7cfc5bd2fa3b_18 1 e = positive check_7cfc5bd2fa3b_18.mode ↔
    e.scope check_7cfc5bd2fa3b_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7cfc5bd2fa3b_18 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7cfc5bd2fa3b_18 1 e
set_option maxRecDepth 4096 in
example : tests check_7cfc5bd2fa3b_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7cfc5bd2fa3b_18 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d259ab11bc
原文节选
第五条（节选）　台湾同胞投资者在本省可以下列形式进行投资:\（一）兴办合资经营企业、合作经营企业;
列举首项与共同条件之按项核对可选方式
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_8c060a090c18_5 : Rule :=
  ⟨"台湾同胞投资者在本省可以下列形式进行投资:", .option, ["兴办合资经营企业、合作经营企业;"]⟩
theorem rule_8c060a090c18_5 (e : Evidence) :
    review check_8c060a090c18_5 1 e = positive check_8c060a090c18_5.mode ↔
    e.scope check_8c060a090c18_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8c060a090c18_5 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_8c060a090c18_5 1 e
set_option maxRecDepth 4096 in
example : tests check_8c060a090c18_5 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .optionMatch, .optionMatch, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_8c060a090c18_5 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d259ab11bc
原文节选
第六条（节选）　鼓励台湾同胞投资者投资下列项目:\（一）农业、林业、畜牧业、水产养殖业的开发及其基础设施建设、产品深加工项目;
列举首项与共同条件之按项核对政策支持
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_8c060a090c18_6 : Rule :=
  ⟨"鼓励台湾同胞投资者投资下列项目:", .support, ["农业、林业、畜牧业、水产养殖业的开发及其基础设施建设、产品深加工项目;"]⟩
theorem rule_8c060a090c18_6 (e : Evidence) :
    review check_8c060a090c18_6 1 e = positive check_8c060a090c18_6.mode ↔
    e.scope check_8c060a090c18_6.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8c060a090c18_6 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_8c060a090c18_6 1 e
set_option maxRecDepth 4096 in
example : tests check_8c060a090c18_6 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_8c060a090c18_6 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d259ab11bc
原文节选
第十四条（节选）　台湾同胞投资者本人和随行眷属及受聘于台湾同胞投资企业的台湾同胞，凭《台商投资证书》享受下列待遇:\（一）申请办理暂住手续和多次出入境签注;
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_8c060a090c18_14 : Rule :=
  ⟨"台湾同胞投资者本人和随行眷属及受聘于台湾同胞投资企业的台湾同胞，凭《台商投资证书》享受下列待遇:", .includeItem, ["申请办理暂住手续和多次出入境签注;"]⟩
theorem rule_8c060a090c18_14 (e : Evidence) :
    review check_8c060a090c18_14 1 e = positive check_8c060a090c18_14.mode ↔
    e.scope check_8c060a090c18_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_8c060a090c18_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_8c060a090c18_14 1 e
set_option maxRecDepth 4096 in
example : tests check_8c060a090c18_14 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_8c060a090c18_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01681a06b5b
原文节选
第十八条（节选）　居民会议行使下列权利：\（一）听取并审议居民委员会的工作报告和工作计划；
列举首项与共同条件之按项核对权利行使
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_caba268d0afc_18 : Rule :=
  ⟨"居民会议行使下列权利：", .right, ["听取并审议居民委员会的工作报告和工作计划；"]⟩
theorem rule_caba268d0afc_18 (e : Evidence) :
    review check_caba268d0afc_18 1 e = positive check_caba268d0afc_18.mode ↔
    e.scope check_caba268d0afc_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_caba268d0afc_18 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_caba268d0afc_18 1 e
set_option maxRecDepth 4096 in
example : tests check_caba268d0afc_18 =
    [.badIndex, .badIndex, .rightMatch, .rightMatch, .rightMatch, .rightMatch, .rightMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_caba268d0afc_18 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省实施《中华人民共和国教师法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840fc840080
原文节选
第七条（节选）　教师资格分为以下类别:\（一）幼儿园教师;
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_34ed1c097421_7 : Rule :=
  ⟨"教师资格分为以下类别:", .includeItem, ["幼儿园教师;"]⟩
theorem rule_34ed1c097421_7 (e : Evidence) :
    review check_34ed1c097421_7 1 e = positive check_34ed1c097421_7.mode ↔
    e.scope check_34ed1c097421_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_34ed1c097421_7 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_34ed1c097421_7 1 e
set_option maxRecDepth 4096 in
example : tests check_34ed1c097421_7 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_34ed1c097421_7 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省实施《中华人民共和国红十字会法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d25fa611c0
原文节选
第九条（节选）　红十字会履行下列职责:\（一）宣传、贯彻《中华人民共和国红十字会法》和本条例;
列举首项与共同条件之按项核对明列职责
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_bc1c7fcb64f3_9 : Rule :=
  ⟨"红十字会履行下列职责:", .role, ["宣传、贯彻《中华人民共和国红十字会法》和本条例;"]⟩
theorem rule_bc1c7fcb64f3_9 (e : Evidence) :
    review check_bc1c7fcb64f3_9 1 e = positive check_bc1c7fcb64f3_9.mode ↔
    e.scope check_bc1c7fcb64f3_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bc1c7fcb64f3_9 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_bc1c7fcb64f3_9 1 e
set_option maxRecDepth 4096 in
example : tests check_bc1c7fcb64f3_9 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_bc1c7fcb64f3_9 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2
原文节选
第十七条（节选）　县级以上地方人民政府向本级人民代表大会常务员委会提出审计机关对预算执行和其他财政收支的审计工作报告，应当包括下列内容:\（一）预算执行和其他财政收支的审计工作情况;
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b8b5bce993c6_17 : Rule :=
  ⟨"县级以上地方人民政府向本级人民代表大会常务员委会提出审计机关对预算执行和其他财政收支的审计工作报告，应当包括下列内容:", .duty, ["预算执行和其他财政收支的审计工作情况;"]⟩
theorem rule_b8b5bce993c6_17 (e : Evidence) :
    review check_b8b5bce993c6_17 1 e = positive check_b8b5bce993c6_17.mode ↔
    e.scope check_b8b5bce993c6_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b8b5bce993c6_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b8b5bce993c6_17 1 e
set_option maxRecDepth 4096 in
example : tests check_b8b5bce993c6_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b8b5bce993c6_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2
原文节选
第十八条（节选）　审计机关按照审计署的授权，对下列国有金融机构的资产、负债、损益情况，依法进行审计监督:\（一）国家政策性银行;
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b8b5bce993c6_18 : Rule :=
  ⟨"审计机关按照审计署的授权，对下列国有金融机构的资产、负债、损益情况，依法进行审计监督:", .includeItem, ["国家政策性银行;"]⟩
theorem rule_b8b5bce993c6_18 (e : Evidence) :
    review check_b8b5bce993c6_18 1 e = positive check_b8b5bce993c6_18.mode ↔
    e.scope check_b8b5bce993c6_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b8b5bce993c6_18 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b8b5bce993c6_18 1 e
set_option maxRecDepth 4096 in
example : tests check_b8b5bce993c6_18 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b8b5bce993c6_18 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2
原文节选
第五十条（节选）　对本级各部门（含直属单位）和下级政府违反预算的行为或者其他违反国家规定的财政收支行为，审计机关在法定的职权范围内，区别情况对违法取得的资产按照下列规定处理:\（一）责令限期缴纳、上缴应当缴纳或者上缴的财政收入;
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b8b5bce993c6_50 : Rule :=
  ⟨"对本级各部门（含直属单位）和下级政府违反预算的行为或者其他违反国家规定的财政收支行为，审计机关在法定的职权范围内，区别情况对违法取得的资产按照下列规定处理:", .includeItem, ["责令限期缴纳、上缴应当缴纳或者上缴的财政收入;"]⟩
theorem rule_b8b5bce993c6_50 (e : Evidence) :
    review check_b8b5bce993c6_50 1 e = positive check_b8b5bce993c6_50.mode ↔
    e.scope check_b8b5bce993c6_50.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b8b5bce993c6_50 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b8b5bce993c6_50 1 e
set_option maxRecDepth 4096 in
example : tests check_b8b5bce993c6_50 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b8b5bce993c6_50 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2
原文节选
第五十四条（节选）　审计人员有下列情形之一的，由其所在单位或者有关主管部门视其情节给予行政处分:\（一）违反审计工作程序或者超越审计监督范围实施审计的;
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b8b5bce993c6_54 : Rule :=
  ⟨"审计人员有下列情形之一的，由其所在单位或者有关主管部门视其情节给予行政处分:", .includeItem, ["违反审计工作程序或者超越审计监督范围实施审计的;"]⟩
theorem rule_b8b5bce993c6_54 (e : Evidence) :
    review check_b8b5bce993c6_54 1 e = positive check_b8b5bce993c6_54.mode ↔
    e.scope check_b8b5bce993c6_54.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b8b5bce993c6_54 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b8b5bce993c6_54 1 e
set_option maxRecDepth 4096 in
example : tests check_b8b5bce993c6_54 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b8b5bce993c6_54 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec03d47bd73d9
原文节选
第九条（节选）　省技术市场管理机构的主要职责是：\（一）宣传、贯彻、执行有关技术市场的法律、法规；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_67b1e7f64844_9 : Rule :=
  ⟨"省技术市场管理机构的主要职责是：", .includeItem, ["宣传、贯彻、执行有关技术市场的法律、法规；"]⟩
theorem rule_67b1e7f64844_9 (e : Evidence) :
    review check_67b1e7f64844_9 1 e = positive check_67b1e7f64844_9.mode ↔
    e.scope check_67b1e7f64844_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_67b1e7f64844_9 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_67b1e7f64844_9 1 e
set_option maxRecDepth 4096 in
example : tests check_67b1e7f64844_9 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_67b1e7f64844_9 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省文物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b4bd310b09
原文节选
第二条（节选）　本条例适用于本省境内的下列文物：\（一）具有历史、艺术、科学价值的古文化遗址、古墓葬、古建筑、石刻及其附属文物；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_68dcd8146f67_2 : Rule :=
  ⟨"本条例适用于本省境内的下列文物：", .includeItem, ["具有历史、艺术、科学价值的古文化遗址、古墓葬、古建筑、石刻及其附属文物；"]⟩
theorem rule_68dcd8146f67_2 (e : Evidence) :
    review check_68dcd8146f67_2 1 e = positive check_68dcd8146f67_2.mode ↔
    e.scope check_68dcd8146f67_2.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_68dcd8146f67_2 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_68dcd8146f67_2 1 e
set_option maxRecDepth 4096 in
example : tests check_68dcd8146f67_2 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_68dcd8146f67_2 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省文物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b4bd310b09
原文节选
第八条（节选）　文物保护单位的保护范围，按下列要求划定特别保护区、重点保护区和一般保护区，有些文物保护单位应划出建设控制地带。\（一）纪念建筑和古建筑周围，以主体建筑物高度的二至五倍为保护范围，主体建筑物高度的四至八倍为建设控制地带；
列举首项与共同条件之按项核对办理规定
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_68dcd8146f67_8 : Rule :=
  ⟨"文物保护单位的保护范围，按下列要求划定特别保护区、重点保护区和一般保护区，有些文物保护单位应划出建设控制地带。", .standard, ["纪念建筑和古建筑周围，以主体建筑物高度的二至五倍为保护范围，主体建筑物高度的四至八倍为建设控制地带；"]⟩
theorem rule_68dcd8146f67_8 (e : Evidence) :
    review check_68dcd8146f67_8 1 e = positive check_68dcd8146f67_8.mode ↔
    e.scope check_68dcd8146f67_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_68dcd8146f67_8 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_68dcd8146f67_8 1 e
set_option maxRecDepth 4096 in
example : tests check_68dcd8146f67_8 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_68dcd8146f67_8 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省文物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b4bd310b09
原文节选
第三十五条（节选）　对有下列事迹之一的单位或个人，分别给予表彰奖励：\（一）认真执行文物政策、法规，保护文物成绩显著的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_68dcd8146f67_35 : Rule :=
  ⟨"对有下列事迹之一的单位或个人，分别给予表彰奖励：", .includeItem, ["认真执行文物政策、法规，保护文物成绩显著的；"]⟩
theorem rule_68dcd8146f67_35 (e : Evidence) :
    review check_68dcd8146f67_35 1 e = positive check_68dcd8146f67_35.mode ↔
    e.scope check_68dcd8146f67_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_68dcd8146f67_35 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_68dcd8146f67_35 1 e
set_option maxRecDepth 4096 in
example : tests check_68dcd8146f67_35 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_68dcd8146f67_35 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省文物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b4bd310b09
原文节选
第三十六条（节选）　对有下列行为之一的单位或个人，根据情节轻重，由当地有关部门给予两万元以下罚款及其它行政处罚：\（一）在地下、水下及其他场所发现文物隐匿不报，不上交国家的，由公安部门给予警告或罚款，并追缴其非法所得的文物；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_68dcd8146f67_36 : Rule :=
  ⟨"对有下列行为之一的单位或个人，根据情节轻重，由当地有关部门给予两万元以下罚款及其它行政处罚：", .includeItem, ["在地下、水下及其他场所发现文物隐匿不报，不上交国家的，由公安部门给予警告或罚款，并追缴其非法所得的文物；"]⟩
theorem rule_68dcd8146f67_36 (e : Evidence) :
    review check_68dcd8146f67_36 1 e = positive check_68dcd8146f67_36.mode ↔
    e.scope check_68dcd8146f67_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_68dcd8146f67_36 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_68dcd8146f67_36 1 e
set_option maxRecDepth 4096 in
example : tests check_68dcd8146f67_36 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_68dcd8146f67_36 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省文物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b4bd310b09
原文节选
第三十八条（节选）　有下列行为之一的，由司法机关依法追究刑事责任：\（一）贪污、盗窃国家文物或盗掘古遗址、古墓葬的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_68dcd8146f67_38 : Rule :=
  ⟨"有下列行为之一的，由司法机关依法追究刑事责任：", .includeItem, ["贪污、盗窃国家文物或盗掘古遗址、古墓葬的；"]⟩
theorem rule_68dcd8146f67_38 (e : Evidence) :
    review check_68dcd8146f67_38 1 e = positive check_68dcd8146f67_38.mode ↔
    e.scope check_68dcd8146f67_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_68dcd8146f67_38 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_68dcd8146f67_38 1 e
set_option maxRecDepth 4096 in
example : tests check_68dcd8146f67_38 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_68dcd8146f67_38 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省汉语言文字应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cf0080bb4
原文节选
第十条（节选）　下列活动应当使用普通话:\（一）广播电台、电视台播音、主持、采访等;
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_eb04d6a5d824_10 : Rule :=
  ⟨"下列活动应当使用普通话:", .includeItem, ["广播电台、电视台播音、主持、采访等;"]⟩
theorem rule_eb04d6a5d824_10 (e : Evidence) :
    review check_eb04d6a5d824_10 1 e = positive check_eb04d6a5d824_10.mode ↔
    e.scope check_eb04d6a5d824_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_eb04d6a5d824_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_eb04d6a5d824_10 1 e
set_option maxRecDepth 4096 in
example : tests check_eb04d6a5d824_10 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_eb04d6a5d824_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省汉语言文字应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cf0080bb4
原文节选
第十一条（节选）　下列情况应当使用规范汉字:\（一）信息技术产品用字;
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_eb04d6a5d824_11 : Rule :=
  ⟨"下列情况应当使用规范汉字:", .includeItem, ["信息技术产品用字;"]⟩
theorem rule_eb04d6a5d824_11 (e : Evidence) :
    review check_eb04d6a5d824_11 1 e = positive check_eb04d6a5d824_11.mode ↔
    e.scope check_eb04d6a5d824_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_eb04d6a5d824_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_eb04d6a5d824_11 1 e
set_option maxRecDepth 4096 in
example : tests check_eb04d6a5d824_11 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_eb04d6a5d824_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省汉语言文字应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cf0080bb4
原文节选
第十三条（节选）　使用国家通用的语言文字时，应当执行下列标准:\（一）汉字依照国家1986年发表的《简化字总表》，1988年发布的《现代汉语通用字表》，1955年发表的《第一批异体字整理表》;
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_eb04d6a5d824_13 : Rule :=
  ⟨"使用国家通用的语言文字时，应当执行下列标准:", .duty, ["汉字依照国家1986年发表的《简化字总表》，1988年发布的《现代汉语通用字表》，1955年发表的《第一批异体字整理表》;"]⟩
theorem rule_eb04d6a5d824_13 (e : Evidence) :
    review check_eb04d6a5d824_13 1 e = positive check_eb04d6a5d824_13.mode ↔
    e.scope check_eb04d6a5d824_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_eb04d6a5d824_13 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_eb04d6a5d824_13 1 e
set_option maxRecDepth 4096 in
example : tests check_eb04d6a5d824_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_eb04d6a5d824_13 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省汉语言文字应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cf0080bb4
原文节选
第十四条（节选）　社会用字不得使用下列汉字:\（一）已经简化的繁体字;
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_eb04d6a5d824_14 : Rule :=
  ⟨"社会用字不得使用下列汉字:", .ban, ["已经简化的繁体字;"]⟩
theorem rule_eb04d6a5d824_14 (e : Evidence) :
    review check_eb04d6a5d824_14 1 e = positive check_eb04d6a5d824_14.mode ↔
    e.scope check_eb04d6a5d824_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_eb04d6a5d824_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_eb04d6a5d824_14 1 e
set_option maxRecDepth 4096 in
example : tests check_eb04d6a5d824_14 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_eb04d6a5d824_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省汉语言文字应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cf0080bb4
原文节选
第十七条（节选）　下列情况可以使用或保留繁体字、异体字:\（一）研究、整理、出版古代典籍和历史档案;
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_eb04d6a5d824_17 : Rule :=
  ⟨"下列情况可以使用或保留繁体字、异体字:", .includeItem, ["研究、整理、出版古代典籍和历史档案;"]⟩
theorem rule_eb04d6a5d824_17 (e : Evidence) :
    review check_eb04d6a5d824_17 1 e = positive check_eb04d6a5d824_17.mode ↔
    e.scope check_eb04d6a5d824_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_eb04d6a5d824_17 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_eb04d6a5d824_17 1 e
set_option maxRecDepth 4096 in
example : tests check_eb04d6a5d824_17 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_eb04d6a5d824_17 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省汉语言文字应用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cf0080bb4
原文节选
第二十四条（节选）　各级人民政府语言文字工作主管部门应当对下列行业用字用语进行监督:\（一）报纸、期刊、图书等公开发行的出版物、印刷品的用字;
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_eb04d6a5d824_24 : Rule :=
  ⟨"各级人民政府语言文字工作主管部门应当对下列行业用字用语进行监督:", .duty, ["报纸、期刊、图书等公开发行的出版物、印刷品的用字;"]⟩
theorem rule_eb04d6a5d824_24 (e : Evidence) :
    review check_eb04d6a5d824_24 1 e = positive check_eb04d6a5d824_24.mode ↔
    e.scope check_eb04d6a5d824_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_eb04d6a5d824_24 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_eb04d6a5d824_24 1 e
set_option maxRecDepth 4096 in
example : tests check_eb04d6a5d824_24 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_eb04d6a5d824_24 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省涉案物价格鉴证条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed499ebb83e34
原文节选
第十三条（节选）　涉案物价格鉴证委托书应当包括下列内容：\（一）案件名称、性质；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_70c73e77f330_13 : Rule :=
  ⟨"涉案物价格鉴证委托书应当包括下列内容：", .duty, ["案件名称、性质；"]⟩
theorem rule_70c73e77f330_13 (e : Evidence) :
    review check_70c73e77f330_13 1 e = positive check_70c73e77f330_13.mode ↔
    e.scope check_70c73e77f330_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_70c73e77f330_13 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_70c73e77f330_13 1 e
set_option maxRecDepth 4096 in
example : tests check_70c73e77f330_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_70c73e77f330_13 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省涉案物价格鉴证条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed499ebb83e34
原文节选
第二十八条（节选）　价格鉴证机构或者价格鉴证人员违反本条例规定，有下列情形之一的，由价格主管部门或者行政监察机关对直接负责的主管人员和其他直接责任人员依法给予行政处分：\（一）价格鉴证人员同时在两个以上价格鉴证机构执业或者以个人名义接受涉案物价格鉴证业务的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_70c73e77f330_28 : Rule :=
  ⟨"价格鉴证机构或者价格鉴证人员违反本条例规定，有下列情形之一的，由价格主管部门或者行政监察机关对直接负责的主管人员和其他直接责任人员依法给予行政处分：", .includeItem, ["价格鉴证人员同时在两个以上价格鉴证机构执业或者以个人名义接受涉案物价格鉴证业务的；"]⟩
theorem rule_70c73e77f330_28 (e : Evidence) :
    review check_70c73e77f330_28 1 e = positive check_70c73e77f330_28.mode ↔
    e.scope check_70c73e77f330_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_70c73e77f330_28 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_70c73e77f330_28 1 e
set_option maxRecDepth 4096 in
example : tests check_70c73e77f330_28 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_70c73e77f330_28 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省涉案物价格鉴证条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed499ebb83e34
原文节选
第二十九条（节选）　办案机构或者其他有关单位和人员，违反本条例规定有下列情形之一的，由有关主管部门或者行政监察机关对直接负责的主管人员和其他直接责任人员给予处分：\（一）委托价格鉴证机构以外的其他组织或者个人进行价格鉴证的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_70c73e77f330_29 : Rule :=
  ⟨"办案机构或者其他有关单位和人员，违反本条例规定有下列情形之一的，由有关主管部门或者行政监察机关对直接负责的主管人员和其他直接责任人员给予处分：", .includeItem, ["委托价格鉴证机构以外的其他组织或者个人进行价格鉴证的；"]⟩
theorem rule_70c73e77f330_29 (e : Evidence) :
    review check_70c73e77f330_29 1 e = positive check_70c73e77f330_29.mode ↔
    e.scope check_70c73e77f330_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_70c73e77f330_29 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_70c73e77f330_29 1 e
set_option maxRecDepth 4096 in
example : tests check_70c73e77f330_29 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_70c73e77f330_29 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfe9f81a167f
原文节选
第二十五条（节选）　有下列情形之一者，应撤销爱国卫生荣誉称号。（一）弄虚作假取得荣誉称号的;
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7ef417de5629_25 : Rule :=
  ⟨"有下列情形之一者，应撤销爱国卫生荣誉称号。", .includeItem, ["弄虚作假取得荣誉称号的;"]⟩
theorem rule_7ef417de5629_25 (e : Evidence) :
    review check_7ef417de5629_25 1 e = positive check_7ef417de5629_25.mode ↔
    e.scope check_7ef417de5629_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7ef417de5629_25 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7ef417de5629_25 1 e
set_option maxRecDepth 4096 in
example : tests check_7ef417de5629_25 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7ef417de5629_25 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec070c2f87d04
原文节选
第七条（节选）　各级卫生和计划生育行政部门在本行政区域内献血工作中的职责是:\（一）监督、检查献血计划的实施;
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0bad8bc0616e_7 : Rule :=
  ⟨"各级卫生和计划生育行政部门在本行政区域内献血工作中的职责是:", .includeItem, ["监督、检查献血计划的实施;"]⟩
theorem rule_0bad8bc0616e_7 (e : Evidence) :
    review check_0bad8bc0616e_7 1 e = positive check_0bad8bc0616e_7.mode ↔
    e.scope check_0bad8bc0616e_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0bad8bc0616e_7 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0bad8bc0616e_7 1 e
set_option maxRecDepth 4096 in
example : tests check_0bad8bc0616e_7 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0bad8bc0616e_7 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec070c2f87d04
原文节选
第三十三条（节选）　无偿献血者自初次献血30日起，可凭本人居民身份证和《无偿献血证》按下列规定免费用血:\（一）5年内，可享用献血量3倍的血量;
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0bad8bc0616e_33 : Rule :=
  ⟨"无偿献血者自初次献血30日起，可凭本人居民身份证和《无偿献血证》按下列规定免费用血:", .includeItem, ["5年内，可享用献血量3倍的血量;"]⟩
theorem rule_0bad8bc0616e_33 (e : Evidence) :
    review check_0bad8bc0616e_33 1 e = positive check_0bad8bc0616e_33.mode ↔
    e.scope check_0bad8bc0616e_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0bad8bc0616e_33 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0bad8bc0616e_33 1 e
set_option maxRecDepth 4096 in
example : tests check_0bad8bc0616e_33 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0bad8bc0616e_33 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4d260c94293
原文节选
第二十五条（节选）　任何单位和个人不得从事下列危害发电设施、变电设施的行为：\（一）闯入发电厂、变电站内扰乱生产和工作秩序，移动、损坏标志物；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6609f2a8cf6b_25 : Rule :=
  ⟨"任何单位和个人不得从事下列危害发电设施、变电设施的行为：", .ban, ["闯入发电厂、变电站内扰乱生产和工作秩序，移动、损坏标志物；"]⟩
theorem rule_6609f2a8cf6b_25 (e : Evidence) :
    review check_6609f2a8cf6b_25 1 e = positive check_6609f2a8cf6b_25.mode ↔
    e.scope check_6609f2a8cf6b_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6609f2a8cf6b_25 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6609f2a8cf6b_25 1 e
set_option maxRecDepth 4096 in
example : tests check_6609f2a8cf6b_25 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6609f2a8cf6b_25 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省绿色食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d263ae08c23b8
原文节选
第九条（节选）　申请绿色食品标志使用权的产品，应当符合国家有关部门规定的下列标准或条件：\（一）产品或产品原料产地环境符合绿色食品产地环境质量标准；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b37d833d52df_9 : Rule :=
  ⟨"申请绿色食品标志使用权的产品，应当符合国家有关部门规定的下列标准或条件：", .duty, ["产品或产品原料产地环境符合绿色食品产地环境质量标准；"]⟩
theorem rule_b37d833d52df_9 (e : Evidence) :
    review check_b37d833d52df_9 1 e = positive check_b37d833d52df_9.mode ↔
    e.scope check_b37d833d52df_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b37d833d52df_9 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b37d833d52df_9 1 e
set_option maxRecDepth 4096 in
example : tests check_b37d833d52df_9 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b37d833d52df_9 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省绿色食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d263ae08c23b8
原文节选
第十条（节选）　申请绿色食品标志使用权的绿色食品专营单位和个人，应当符合下列条件：（一）具有食品生产经营许可证和公共场所卫生许可证；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b37d833d52df_10 : Rule :=
  ⟨"申请绿色食品标志使用权的绿色食品专营单位和个人，应当符合下列条件：", .duty, ["具有食品生产经营许可证和公共场所卫生许可证；"]⟩
theorem rule_b37d833d52df_10 (e : Evidence) :
    review check_b37d833d52df_10 1 e = positive check_b37d833d52df_10.mode ↔
    e.scope check_b37d833d52df_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b37d833d52df_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b37d833d52df_10 1 e
set_option maxRecDepth 4096 in
example : tests check_b37d833d52df_10 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b37d833d52df_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省绿色食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d263ae08c23b8
原文节选
第十一条（节选）　申请绿色食品标志使用权的程序：\（一）申请人向被委托机构提出申请；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b37d833d52df_11 : Rule :=
  ⟨"申请绿色食品标志使用权的程序：", .includeItem, ["申请人向被委托机构提出申请；"]⟩
theorem rule_b37d833d52df_11 (e : Evidence) :
    review check_b37d833d52df_11 1 e = positive check_b37d833d52df_11.mode ↔
    e.scope check_b37d833d52df_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b37d833d52df_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b37d833d52df_11 1 e
set_option maxRecDepth 4096 in
example : tests check_b37d833d52df_11 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b37d833d52df_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省绿色食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d263ae08c23b8
原文节选
第十三条（节选）　未经所有权人同意，绿色食品标志的使用人，不得有下列行为：\（一）自行改变绿色食品标志；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b37d833d52df_13 : Rule :=
  ⟨"未经所有权人同意，绿色食品标志的使用人，不得有下列行为：", .includeItem, ["自行改变绿色食品标志；"]⟩
theorem rule_b37d833d52df_13 (e : Evidence) :
    review check_b37d833d52df_13 1 e = positive check_b37d833d52df_13.mode ↔
    e.scope check_b37d833d52df_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b37d833d52df_13 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b37d833d52df_13 1 e
set_option maxRecDepth 4096 in
example : tests check_b37d833d52df_13 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b37d833d52df_13 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省绿色食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d263ae08c23b8
原文节选
第十四条（节选）　有下列行为之一的，均属侵犯绿色食品标志使用权的行为：\（一）使用与绿色食品标志相同或者近似标志，并足以造成误认的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b37d833d52df_14 : Rule :=
  ⟨"有下列行为之一的，均属侵犯绿色食品标志使用权的行为：", .includeItem, ["使用与绿色食品标志相同或者近似标志，并足以造成误认的；"]⟩
theorem rule_b37d833d52df_14 (e : Evidence) :
    review check_b37d833d52df_14 1 e = positive check_b37d833d52df_14.mode ↔
    e.scope check_b37d833d52df_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b37d833d52df_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b37d833d52df_14 1 e
set_option maxRecDepth 4096 in
example : tests check_b37d833d52df_14 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b37d833d52df_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省绿色食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d263ae08c23b8
原文节选
第十六条（节选）　生产、经营绿色食品的单位和个人，应当具备下列条件：\（一）符合绿色食品产地环境技术条件；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b37d833d52df_16 : Rule :=
  ⟨"生产、经营绿色食品的单位和个人，应当具备下列条件：", .duty, ["符合绿色食品产地环境技术条件；"]⟩
theorem rule_b37d833d52df_16 (e : Evidence) :
    review check_b37d833d52df_16 1 e = positive check_b37d833d52df_16.mode ↔
    e.scope check_b37d833d52df_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b37d833d52df_16 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b37d833d52df_16 1 e
set_option maxRecDepth 4096 in
example : tests check_b37d833d52df_16 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b37d833d52df_16 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省绿色食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d263ae08c23b8
原文节选
第二十条（节选）　省人民政府农业农村行政主管部门应当根据绿色食品标准和以下条件，指导、支持县级人民政府和生产单位建设绿色食品原料标准化生产基地：\（一）具有一定规模，并为绿色食品加工企业提供优质专用原料；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b37d833d52df_20 : Rule :=
  ⟨"省人民政府农业农村行政主管部门应当根据绿色食品标准和以下条件，指导、支持县级人民政府和生产单位建设绿色食品原料标准化生产基地：", .includeItem, ["具有一定规模，并为绿色食品加工企业提供优质专用原料；"]⟩
theorem rule_b37d833d52df_20 (e : Evidence) :
    review check_b37d833d52df_20 1 e = positive check_b37d833d52df_20.mode ↔
    e.scope check_b37d833d52df_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b37d833d52df_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b37d833d52df_20 1 e
set_option maxRecDepth 4096 in
example : tests check_b37d833d52df_20 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b37d833d52df_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省绿色食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d263ae08c23b8
原文节选
第二十一条（节选）　省人民政府农业农村行政主管部门应当根据绿色食品标准和以下条件，支持生产单位申请使用绿色食品标志：\（一）能够独立承担民事责任；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b37d833d52df_21 : Rule :=
  ⟨"省人民政府农业农村行政主管部门应当根据绿色食品标准和以下条件，支持生产单位申请使用绿色食品标志：", .includeItem, ["能够独立承担民事责任；"]⟩
theorem rule_b37d833d52df_21 (e : Evidence) :
    review check_b37d833d52df_21 1 e = positive check_b37d833d52df_21.mode ↔
    e.scope check_b37d833d52df_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b37d833d52df_21 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b37d833d52df_21 1 e
set_option maxRecDepth 4096 in
example : tests check_b37d833d52df_21 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b37d833d52df_21 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省绿色食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d263ae08c23b8
原文节选
第二十五条（节选）　经营绿色食品的批发市场、配送中心、专卖商店、专柜及餐饮业，应当遵守下列规定：\（一）提供绿色食品标志使用证书，出示相应的绿色食品质量检测报告；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b37d833d52df_25 : Rule :=
  ⟨"经营绿色食品的批发市场、配送中心、专卖商店、专柜及餐饮业，应当遵守下列规定：", .duty, ["提供绿色食品标志使用证书，出示相应的绿色食品质量检测报告；"]⟩
theorem rule_b37d833d52df_25 (e : Evidence) :
    review check_b37d833d52df_25 1 e = positive check_b37d833d52df_25.mode ↔
    e.scope check_b37d833d52df_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b37d833d52df_25 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b37d833d52df_25 1 e
set_option maxRecDepth 4096 in
example : tests check_b37d833d52df_25 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b37d833d52df_25 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省绿色食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d263ae08c23b8
原文节选
第二十八条（节选）　各级人民政府应当积极扶持绿色食品的生产和经营活动：\（一）安排一定资金用于绿色食品的研制、开发；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b37d833d52df_28 : Rule :=
  ⟨"各级人民政府应当积极扶持绿色食品的生产和经营活动：", .includeItem, ["安排一定资金用于绿色食品的研制、开发；"]⟩
theorem rule_b37d833d52df_28 (e : Evidence) :
    review check_b37d833d52df_28 1 e = positive check_b37d833d52df_28.mode ↔
    e.scope check_b37d833d52df_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b37d833d52df_28 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b37d833d52df_28 1 e
set_option maxRecDepth 4096 in
example : tests check_b37d833d52df_28 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b37d833d52df_28 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省绿色食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d263ae08c23b8
原文节选
第三十一条（节选）　县级以上人民政府农业农村行政主管部门会同市场监督管理、生态环境和卫生健康等部门对绿色食品生产和经营的全过程进行监督检查，并按各自职能行使下列职责：\（一）按照规定程序询问被检查的生产经营者、利害关系人、证明人，并要求提供与经营活动有关的资料；
列举首项与共同条件之按项核对明列职责
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b37d833d52df_31 : Rule :=
  ⟨"县级以上人民政府农业农村行政主管部门会同市场监督管理、生态环境和卫生健康等部门对绿色食品生产和经营的全过程进行监督检查，并按各自职能行使下列职责：", .role, ["按照规定程序询问被检查的生产经营者、利害关系人、证明人，并要求提供与经营活动有关的资料；"]⟩
theorem rule_b37d833d52df_31 (e : Evidence) :
    review check_b37d833d52df_31 1 e = positive check_b37d833d52df_31.mode ↔
    e.scope check_b37d833d52df_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b37d833d52df_31 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b37d833d52df_31 1 e
set_option maxRecDepth 4096 in
example : tests check_b37d833d52df_31 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b37d833d52df_31 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48a81303d32
原文节选
第十一条（节选）　职业学校的设立，应当具备下列基本条件：\（一）有健全的学校管理机构和符合要求的办学章程；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_98b9df1fa250_11 : Rule :=
  ⟨"职业学校的设立，应当具备下列基本条件：", .duty, ["有健全的学校管理机构和符合要求的办学章程；"]⟩
theorem rule_98b9df1fa250_11 (e : Evidence) :
    review check_98b9df1fa250_11 1 e = positive check_98b9df1fa250_11.mode ↔
    e.scope check_98b9df1fa250_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_98b9df1fa250_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_98b9df1fa250_11 1 e
set_option maxRecDepth 4096 in
example : tests check_98b9df1fa250_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_98b9df1fa250_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48a81303d32
原文节选
第四十五条（节选）　教育行政部门、其他行政管理部门及其工作人员在学校环境管理工作中玩忽职守、徇私舞弊、滥用职权，有下列情形之一，尚未构成犯罪的，由其所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员给予行政处分：\（一）未履行法定职责造成后果的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_98b9df1fa250_45 : Rule :=
  ⟨"教育行政部门、其他行政管理部门及其工作人员在学校环境管理工作中玩忽职守、徇私舞弊、滥用职权，有下列情形之一，尚未构成犯罪的，由其所在单位或者上级主管部门对直接负责的主管人员和其他直接责任人员给予行政处分：", .includeItem, ["未履行法定职责造成后果的；"]⟩
theorem rule_98b9df1fa250_45 (e : Evidence) :
    review check_98b9df1fa250_45 1 e = positive check_98b9df1fa250_45.mode ↔
    e.scope check_98b9df1fa250_45.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_98b9df1fa250_45 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_98b9df1fa250_45 1 e
set_option maxRecDepth 4096 in
example : tests check_98b9df1fa250_45 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_98b9df1fa250_45 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省行政执法与监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb847c3c75
原文节选
第三十一条（节选）　行政执法监督可以通过下列方式进行，有关行政执法机关及其行政执法人员应当配合：\（一）明察暗访开展行政执法监督工作；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_ab04127999c6_31 : Rule :=
  ⟨"行政执法监督可以通过下列方式进行，有关行政执法机关及其行政执法人员应当配合：", .includeItem, ["明察暗访开展行政执法监督工作；"]⟩
theorem rule_ab04127999c6_31 (e : Evidence) :
    review check_ab04127999c6_31 1 e = positive check_ab04127999c6_31.mode ↔
    e.scope check_ab04127999c6_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ab04127999c6_31 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_ab04127999c6_31 1 e
set_option maxRecDepth 4096 in
example : tests check_ab04127999c6_31 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_ab04127999c6_31 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省行政执法与监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb847c3c75
原文节选
第三十五条（节选）　行政执法机关对行政执法违法行为，有权作出以下处理：（一）责令立即纠正或者限期改正；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_ab04127999c6_35 : Rule :=
  ⟨"行政执法机关对行政执法违法行为，有权作出以下处理：", .includeItem, ["责令立即纠正或者限期改正；"]⟩
theorem rule_ab04127999c6_35 (e : Evidence) :
    review check_ab04127999c6_35 1 e = positive check_ab04127999c6_35.mode ↔
    e.scope check_ab04127999c6_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ab04127999c6_35 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_ab04127999c6_35 1 e
set_option maxRecDepth 4096 in
example : tests check_ab04127999c6_35 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_ab04127999c6_35 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省边境经济合作区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d851121748
原文节选
第七条（节选）　管委会行使下列职权:\（一）按照法律、法规规定，结合合作区实际，制定合作区具体优惠政策和行政管理规定，并组织实施，同时报所在市人民政府备案;
列举首项与共同条件之按项核对明列职责
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_dbb87c3a9025_7 : Rule :=
  ⟨"管委会行使下列职权:", .role, ["按照法律、法规规定，结合合作区实际，制定合作区具体优惠政策和行政管理规定，并组织实施，同时报所在市人民政府备案;"]⟩
theorem rule_dbb87c3a9025_7 (e : Evidence) :
    review check_dbb87c3a9025_7 1 e = positive check_dbb87c3a9025_7.mode ↔
    e.scope check_dbb87c3a9025_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_dbb87c3a9025_7 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_dbb87c3a9025_7 1 e
set_option maxRecDepth 4096 in
example : tests check_dbb87c3a9025_7 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_dbb87c3a9025_7 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省边境经济合作区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d851121748
原文节选
第十条（节选）　合作区以边境贸易为先导，积极发展贸工型企业，鼓励兴办下列产业:\（一）出口加工业;
列举首项与共同条件之按项核对政策支持
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_dbb87c3a9025_10 : Rule :=
  ⟨"合作区以边境贸易为先导，积极发展贸工型企业，鼓励兴办下列产业:", .support, ["出口加工业;"]⟩
theorem rule_dbb87c3a9025_10 (e : Evidence) :
    review check_dbb87c3a9025_10 1 e = positive check_dbb87c3a9025_10.mode ↔
    e.scope check_dbb87c3a9025_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_dbb87c3a9025_10 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_dbb87c3a9025_10 1 e
set_option maxRecDepth 4096 in
example : tests check_dbb87c3a9025_10 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_dbb87c3a9025_10 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省边境经济合作区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d851121748
原文节选
第十一条（节选）　合作区禁止开办下列项目:\（一）技术落后或者设备陈旧的;
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_dbb87c3a9025_11 : Rule :=
  ⟨"合作区禁止开办下列项目:", .ban, ["技术落后或者设备陈旧的;"]⟩
theorem rule_dbb87c3a9025_11 (e : Evidence) :
    review check_dbb87c3a9025_11 1 e = positive check_dbb87c3a9025_11.mode ↔
    e.scope check_dbb87c3a9025_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_dbb87c3a9025_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_dbb87c3a9025_11 1 e
set_option maxRecDepth 4096 in
example : tests check_dbb87c3a9025_11 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_dbb87c3a9025_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文节选
第二十三条（节选）　公共汽（电）车客运驾驶员在运营服务中，应当携带相关证件，文明安全驾驶，规范作业，不得有下列行为：（一）不按照规定线路行驶或者不按照规定站点停靠；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_12453068b92d_23 : Rule :=
  ⟨"公共汽（电）车客运驾驶员在运营服务中，应当携带相关证件，文明安全驾驶，规范作业，不得有下列行为：", .includeItem, ["不按照规定线路行驶或者不按照规定站点停靠；"]⟩
theorem rule_12453068b92d_23 (e : Evidence) :
    review check_12453068b92d_23 1 e = positive check_12453068b92d_23.mode ↔
    e.scope check_12453068b92d_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_12453068b92d_23 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_12453068b92d_23 1 e
set_option maxRecDepth 4096 in
example : tests check_12453068b92d_23 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_12453068b92d_23 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement

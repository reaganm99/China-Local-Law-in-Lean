import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《广州市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6dcb13637e8
原文节选
第二十四条（节选）　城市轨道交通经营单位应当依法承担城市轨道交通运营安全生产责任，并履行以下安全生产职责：（一）设立安全生产管理机构，配备专职安全生产管理人员，保证安全生产所必需的资金投入；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_bd6d64d17615_24 : Rule :=
  ⟨"城市轨道交通经营单位应当依法承担城市轨道交通运营安全生产责任，并履行以下安全生产职责", .duty, ["设立安全生产管理机构，配备专职安全生产管理人员，保证安全生产所必需的资金投入"]⟩
theorem rule_bd6d64d17615_24 (e : Evidence) :
    review check_bd6d64d17615_24 1 e = positive check_bd6d64d17615_24.mode ↔
    e.scope check_bd6d64d17615_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bd6d64d17615_24 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_bd6d64d17615_24 1 e
set_option maxRecDepth 4096 in
example : tests check_bd6d64d17615_24 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_bd6d64d17615_24 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文节选
第十二条（节选）　生产经营单位应当具备下列安全生产条件：（一）生产经营场所和设备、设施、工艺符合有关安全生产法律、法规、规章的规定和国家标准或者行业标准的要求；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_bf01e52da037_12 : Rule :=
  ⟨"生产经营单位应当具备下列安全生产条件", .duty, ["生产经营场所和设备、设施、工艺符合有关安全生产法律、法规、规章的规定和国家标准或者行业标准的要求"]⟩
theorem rule_bf01e52da037_12 (e : Evidence) :
    review check_bf01e52da037_12 1 e = positive check_bf01e52da037_12.mode ↔
    e.scope check_bf01e52da037_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bf01e52da037_12 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_bf01e52da037_12 1 e
set_option maxRecDepth 4096 in
example : tests check_bf01e52da037_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_bf01e52da037_12 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广州市巡游出租汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea645d017cfee56bf64a4e
原文节选
第二十九条（节选）　巡游出租汽车驾驶员应当按照国家出租汽车服务标准提供服务，遵守下列规定：（一）服饰整洁，使用文明用语，礼貌待客，督促乘客系好安全带；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_78c65d315673_29 : Rule :=
  ⟨"巡游出租汽车驾驶员应当按照国家出租汽车服务标准提供服务，遵守下列规定", .duty, ["服饰整洁，使用文明用语，礼貌待客，督促乘客系好安全带"]⟩
theorem rule_78c65d315673_29 (e : Evidence) :
    review check_78c65d315673_29 1 e = positive check_78c65d315673_29.mode ↔
    e.scope check_78c65d315673_29.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_78c65d315673_29 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_78c65d315673_29 1 e
set_option maxRecDepth 4096 in
example : tests check_78c65d315673_29 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_78c65d315673_29 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广州市未成年人保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec800964524
原文节选
第三十八条（节选）　学校、幼儿园、托儿所、医疗机构、救助保护机构、居民委员会、村民委员会及其工作人员发现下列情形之一的，应当立即向公安机关报告：（一）未成年人被操纵、教唆、引诱从事违法犯罪活动的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d166b0c88325_38 : Rule :=
  ⟨"学校、幼儿园、托儿所、医疗机构、救助保护机构、居民委员会、村民委员会及其工作人员发现下列情形之一的，应当立即向公安机关报告", .includeItem, ["未成年人被操纵、教唆、引诱从事违法犯罪活动的"]⟩
theorem rule_d166b0c88325_38 (e : Evidence) :
    review check_d166b0c88325_38 1 e = positive check_d166b0c88325_38.mode ↔
    e.scope check_d166b0c88325_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d166b0c88325_38 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d166b0c88325_38 1 e
set_option maxRecDepth 4096 in
example : tests check_d166b0c88325_38 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d166b0c88325_38 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广州市未成年人保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec800964524
原文节选
第五十二条（节选）　相关管理部门及其工作人员有下列情形之一的，由任免机关或者监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分：（一）违反本规定第九条规定，不依法处理投诉、举报和求助事项的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d166b0c88325_52 : Rule :=
  ⟨"相关管理部门及其工作人员有下列情形之一的，由任免机关或者监察机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分", .includeItem, ["违反本规定第九条规定，不依法处理投诉、举报和求助事项的"]⟩
theorem rule_d166b0c88325_52 (e : Evidence) :
    review check_d166b0c88325_52 1 e = positive check_d166b0c88325_52.mode ↔
    e.scope check_d166b0c88325_52.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d166b0c88325_52 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d166b0c88325_52 1 e
set_option maxRecDepth 4096 in
example : tests check_d166b0c88325_52 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d166b0c88325_52 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广州市未成年人保护规定》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec800964524
原文节选
第五十五条（节选）　学校、幼儿园、托儿所及其教职员工有下列情形之一的，由教育行政管理部门或者其所在单位责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法予以处理：（一）违反本规定第二十四条规定，强迫或者变相强迫未成年学生购买商品、教学辅助材料、捐款捐物，索要、变相索要或者收受财物的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d166b0c88325_55 : Rule :=
  ⟨"学校、幼儿园、托儿所及其教职员工有下列情形之一的，由教育行政管理部门或者其所在单位责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法予以处理", .includeItem, ["违反本规定第二十四条规定，强迫或者变相强迫未成年学生购买商品、教学辅助材料、捐款捐物，索要、变相索要或者收受财物的"]⟩
theorem rule_d166b0c88325_55 (e : Evidence) :
    review check_d166b0c88325_55 1 e = positive check_d166b0c88325_55.mode ↔
    e.scope check_d166b0c88325_55.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d166b0c88325_55 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d166b0c88325_55 1 e
set_option maxRecDepth 4096 in
example : tests check_d166b0c88325_55 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d166b0c88325_55 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广州市消防规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce71293792f3e
原文节选
第十二条（节选）　消防安全重点单位应当实施标准化管理，履行下列消防安全职责：（一）定期完善灭火和应急疏散预案，落实火灾防范措施，并公示消防安全责任人、消防安全管理人；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6ed59a425910_12 : Rule :=
  ⟨"消防安全重点单位应当实施标准化管理，履行下列消防安全职责", .duty, ["定期完善灭火和应急疏散预案，落实火灾防范措施，并公示消防安全责任人、消防安全管理人"]⟩
theorem rule_6ed59a425910_12 (e : Evidence) :
    review check_6ed59a425910_12 1 e = positive check_6ed59a425910_12.mode ↔
    e.scope check_6ed59a425910_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6ed59a425910_12 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6ed59a425910_12 1 e
set_option maxRecDepth 4096 in
example : tests check_6ed59a425910_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6ed59a425910_12 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd83dec355474
原文节选
第三十八条（节选）　物业服务人应当协助做好物业服务区域内的燃气安全管理工作，履行下列义务：（一）配合政府有关部门和燃气经营者进行燃气安全宣传教育；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_bec106dd19b2_38 : Rule :=
  ⟨"物业服务人应当协助做好物业服务区域内的燃气安全管理工作，履行下列义务", .duty, ["配合政府有关部门和燃气经营者进行燃气安全宣传教育"]⟩
theorem rule_bec106dd19b2_38 (e : Evidence) :
    review check_bec106dd19b2_38 1 e = positive check_bec106dd19b2_38.mode ↔
    e.scope check_bec106dd19b2_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bec106dd19b2_38 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_bec106dd19b2_38 1 e
set_option maxRecDepth 4096 in
example : tests check_bec106dd19b2_38 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_bec106dd19b2_38 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cac2fea377a
原文节选
第二十条（节选）　业主在物业管理活动中，履行下列义务：（一）遵守管理规约、业主大会议事规则；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0297df22a88d_20 : Rule :=
  ⟨"业主在物业管理活动中，履行下列义务", .includeItem, ["遵守管理规约、业主大会议事规则"]⟩
theorem rule_0297df22a88d_20 (e : Evidence) :
    review check_0297df22a88d_20 1 e = positive check_0297df22a88d_20.mode ↔
    e.scope check_0297df22a88d_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0297df22a88d_20 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0297df22a88d_20 1 e
set_option maxRecDepth 4096 in
example : tests check_0297df22a88d_20 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0297df22a88d_20 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement

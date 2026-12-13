import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《成都市公共场所治安管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288035ee3a07
原文节选
第十四条（节选）　治安责任人必须履行以下职责：（一）宣传和遵守公共场所治安管理的法律、法规和规章；
首项核对明列职责
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_bad9d2312979_14 : Rule :=
  ⟨"治安责任人必须履行以下职责", .role, ["宣传和遵守公共场所治安管理的法律、法规和规章"]⟩
theorem rule_bad9d2312979_14 (e : Evidence) :
    review check_bad9d2312979_14 1 e = positive check_bad9d2312979_14.mode ↔
    e.scope check_bad9d2312979_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bad9d2312979_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_bad9d2312979_14 1 e
set_option maxRecDepth 4096 in
example : tests check_bad9d2312979_14 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_bad9d2312979_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《成都市公共场所治安管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288035ee3a07
原文节选
第十五条（节选）　公安机关应当履行下列职责：（一）宣传和执行公共场所治安管理的法律、法规和规章；
首项核对明列职责
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_bad9d2312979_15 : Rule :=
  ⟨"公安机关应当履行下列职责", .role, ["宣传和执行公共场所治安管理的法律、法规和规章"]⟩
theorem rule_bad9d2312979_15 (e : Evidence) :
    review check_bad9d2312979_15 1 e = positive check_bad9d2312979_15.mode ↔
    e.scope check_bad9d2312979_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bad9d2312979_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_bad9d2312979_15 1 e
set_option maxRecDepth 4096 in
example : tests check_bad9d2312979_15 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_bad9d2312979_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《成都市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f024c726f
原文节选
第八条（节选）　市和区（市）县城市管理综合行政执法部门依照有关法律、法规、规章的规定，对下列需要给予行政处罚的违法行为实施处罚：（一）违反住房城乡建设领域法律、法规、规章规定的行为。
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0828bd8d83dc_8 : Rule :=
  ⟨"市和区（市）县城市管理综合行政执法部门依照有关法律、法规、规章的规定，对下列需要给予行政处罚的违法行为实施处罚", .includeItem, ["违反住房城乡建设领域法律、法规、规章规定的行为"]⟩
theorem rule_0828bd8d83dc_8 (e : Evidence) :
    review check_0828bd8d83dc_8 1 e = positive check_0828bd8d83dc_8.mode ↔
    e.scope check_0828bd8d83dc_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0828bd8d83dc_8 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0828bd8d83dc_8 1 e
set_option maxRecDepth 4096 in
example : tests check_0828bd8d83dc_8 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0828bd8d83dc_8 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第二十六条（节选）　城市轨道交通运营单位应当履行下列职责：（一）拟订企业运营服务标准及规范，建立驾驶、调度和站务等主要岗位的服务作业标准以及车站、列车、设施设备和线路运营管理标准；
首项核对明列职责
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_41d7b33bcc53_26 : Rule :=
  ⟨"城市轨道交通运营单位应当履行下列职责", .role, ["拟订企业运营服务标准及规范，建立驾驶、调度和站务等主要岗位的服务作业标准以及车站、列车、设施设备和线路运营管理标准"]⟩
theorem rule_41d7b33bcc53_26 (e : Evidence) :
    review check_41d7b33bcc53_26 1 e = positive check_41d7b33bcc53_26.mode ↔
    e.scope check_41d7b33bcc53_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_41d7b33bcc53_26 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_41d7b33bcc53_26 1 e
set_option maxRecDepth 4096 in
example : tests check_41d7b33bcc53_26 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_41d7b33bcc53_26 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第五十九条（节选）　城市轨道交通建设单位和运营单位依法承担城市轨道交通建设、运营安全管理主体责任，履行以下职责：（一）制定突发事件应急处置预案，报市应急管理、公安、住建、交通运输、安全生产监督等主管部门备案；
首项核对明列职责
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_41d7b33bcc53_59 : Rule :=
  ⟨"城市轨道交通建设单位和运营单位依法承担城市轨道交通建设、运营安全管理主体责任，履行以下职责", .role, ["制定突发事件应急处置预案，报市应急管理、公安、住建、交通运输、安全生产监督等主管部门备案"]⟩
theorem rule_41d7b33bcc53_59 (e : Evidence) :
    review check_41d7b33bcc53_59 1 e = positive check_41d7b33bcc53_59.mode ↔
    e.scope check_41d7b33bcc53_59.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_41d7b33bcc53_59 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_41d7b33bcc53_59 1 e
set_option maxRecDepth 4096 in
example : tests check_41d7b33bcc53_59 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_41d7b33bcc53_59 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《成都市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f8fdcd60794
原文节选
第二十七条（节选）　施工单位负责下列建设施工现场消防安全管理工作：（一）按照国家、省、市相关消防安全技术标准规范要求，配备施工现场临时消防安全设施、设备，并保持完好有效；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_d299359a93b4_27 : Rule :=
  ⟨"施工单位负责下列建设施工现场消防安全管理工作", .includeItem, ["按照国家、省、市相关消防安全技术标准规范要求，配备施工现场临时消防安全设施、设备，并保持完好有效"]⟩
theorem rule_d299359a93b4_27 (e : Evidence) :
    review check_d299359a93b4_27 1 e = positive check_d299359a93b4_27.mode ↔
    e.scope check_d299359a93b4_27.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d299359a93b4_27 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_d299359a93b4_27 1 e
set_option maxRecDepth 4096 in
example : tests check_d299359a93b4_27 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_d299359a93b4_27 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《成都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ceb0a4639eb
原文节选
第二十六条（节选）　公共场所管理单位应当采取下列措施，参与、宣传、引导文明促进活动：（一）依照有关规定配备爱心座椅、轮椅、母婴室、自动体外除颤仪、第三卫生间等便民设施和无障碍设施；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_fb6b8ec3676f_26 : Rule :=
  ⟨"公共场所管理单位应当采取下列措施，参与、宣传、引导文明促进活动", .duty, ["依照有关规定配备爱心座椅、轮椅、母婴室、自动体外除颤仪、第三卫生间等便民设施和无障碍设施"]⟩
theorem rule_fb6b8ec3676f_26 (e : Evidence) :
    review check_fb6b8ec3676f_26 1 e = positive check_fb6b8ec3676f_26.mode ↔
    e.scope check_fb6b8ec3676f_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fb6b8ec3676f_26 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_fb6b8ec3676f_26 1 e
set_option maxRecDepth 4096 in
example : tests check_fb6b8ec3676f_26 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_fb6b8ec3676f_26 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《成都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ceb0a4639eb
原文节选
第二十八条（节选）　鼓励单位和个人采取下列措施，参与、组织公益志愿活动：（一）参与和组织科普教育、支教助学、慈善捐赠、医疗救助，以及扶贫、济困、助残、救孤、赈灾等公益和志愿活动；
首项核对政策支持
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_fb6b8ec3676f_28 : Rule :=
  ⟨"鼓励单位和个人采取下列措施，参与、组织公益志愿活动", .support, ["参与和组织科普教育、支教助学、慈善捐赠、医疗救助，以及扶贫、济困、助残、救孤、赈灾等公益和志愿活动"]⟩
theorem rule_fb6b8ec3676f_28 (e : Evidence) :
    review check_fb6b8ec3676f_28 1 e = positive check_fb6b8ec3676f_28.mode ↔
    e.scope check_fb6b8ec3676f_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fb6b8ec3676f_28 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_fb6b8ec3676f_28 1 e
set_option maxRecDepth 4096 in
example : tests check_fb6b8ec3676f_28 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_fb6b8ec3676f_28 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《成都市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a153091a54334d
原文节选
第二十二条（节选）　仓储物流企业应当落实消防安全责任，并遵守下列消防安全要求：（一）确定专人每日对仓储区及作业区进行防火巡查；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_1fe73089caaf_22 : Rule :=
  ⟨"仓储物流企业应当落实消防安全责任，并遵守下列消防安全要求", .duty, ["确定专人每日对仓储区及作业区进行防火巡查"]⟩
theorem rule_1fe73089caaf_22 (e : Evidence) :
    review check_1fe73089caaf_22 1 e = positive check_1fe73089caaf_22.mode ↔
    e.scope check_1fe73089caaf_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1fe73089caaf_22 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_1fe73089caaf_22 1 e
set_option maxRecDepth 4096 in
example : tests check_1fe73089caaf_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_1fe73089caaf_22 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《成都市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d3e1b7074
原文节选
第五十条（节选）　本条例中下列用语的含义：（一）燃气用户，是指燃气系统的终端用气单元，包括居民用户，商业用户，工业用户，采暖、制冷用户以及汽车用户等；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_4188d2d5268c_50 : Rule :=
  ⟨"本条例中下列用语的含义", .includeItem, ["燃气用户，是指燃气系统的终端用气单元，包括居民用户，商业用户，工业用户，采暖、制冷用户以及汽车用户等"]⟩
theorem rule_4188d2d5268c_50 (e : Evidence) :
    review check_4188d2d5268c_50 1 e = positive check_4188d2d5268c_50.mode ↔
    e.scope check_4188d2d5268c_50.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4188d2d5268c_50 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_4188d2d5268c_50 1 e
set_option maxRecDepth 4096 in
example : tests check_4188d2d5268c_50 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_4188d2d5268c_50 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《成都市社会急救医疗管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be8d07880459a
原文节选
第三十二条（节选）　市和区（市）县人民政府应当将下列事项所需经费纳入同级财政预算予以保障：（一）社会急救医疗指挥机构的建设和运行，社会急救医疗网络的建设和运行；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_584a32c36a02_32 : Rule :=
  ⟨"市和区（市）县人民政府应当将下列事项所需经费纳入同级财政预算予以保障", .includeItem, ["社会急救医疗指挥机构的建设和运行，社会急救医疗网络的建设和运行"]⟩
theorem rule_584a32c36a02_32 (e : Evidence) :
    review check_584a32c36a02_32 1 e = positive check_584a32c36a02_32.mode ↔
    e.scope check_584a32c36a02_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_584a32c36a02_32 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_584a32c36a02_32 1 e
set_option maxRecDepth 4096 in
example : tests check_584a32c36a02_32 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_584a32c36a02_32 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement

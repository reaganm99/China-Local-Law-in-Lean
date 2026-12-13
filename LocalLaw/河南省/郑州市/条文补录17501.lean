import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《郑州市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930955368c5fd9
原文节选
第十四条（节选）　绿地建设责任按照下列规定确定：（一）道路绿地、居住区以外的公园绿地，由市、县（市）、区城市园林绿化行政主管部门负责；
首项核对办理规定
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_69f5f8104f3f_14 : Rule :=
  ⟨"绿地建设责任按照下列规定确定", .standard, ["道路绿地、居住区以外的公园绿地，由市、县（市）、区城市园林绿化行政主管部门负责"]⟩
theorem rule_69f5f8104f3f_14 (e : Evidence) :
    review check_69f5f8104f3f_14 1 e = positive check_69f5f8104f3f_14.mode ↔
    e.scope check_69f5f8104f3f_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_69f5f8104f3f_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_69f5f8104f3f_14 1 e
set_option maxRecDepth 4096 in
example : tests check_69f5f8104f3f_14 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_69f5f8104f3f_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《郑州市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930955368c5fd9
原文节选
第三十九条（节选）　申请砍伐、移植树木的，应当具备下列条件之一：（一）建设工程施工所必须的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_69f5f8104f3f_39 : Rule :=
  ⟨"申请砍伐、移植树木的，应当具备下列条件之一", .includeItem, ["建设工程施工所必须的"]⟩
theorem rule_69f5f8104f3f_39 (e : Evidence) :
    review check_69f5f8104f3f_39 1 e = positive check_69f5f8104f3f_39.mode ↔
    e.scope check_69f5f8104f3f_39.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_69f5f8104f3f_39 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_69f5f8104f3f_39 1 e
set_option maxRecDepth 4096 in
example : tests check_69f5f8104f3f_39 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_69f5f8104f3f_39 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《郑州市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88c70231e19
原文节选
第二十一条（节选）　极端天气灾害发生后，市、县（市）、区人民政府应当采取下列一项或者多项应急处置措施：（一）加密会商调度，滚动研判形势，对险情救援及险情演变趋势进行专项研判，全面安排部署本行政区域抢险救灾工作；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_9eb365395497_21 : Rule :=
  ⟨"极端天气灾害发生后，市、县（市）、区人民政府应当采取下列一项或者多项应急处置措施", .duty, ["加密会商调度，滚动研判形势，对险情救援及险情演变趋势进行专项研判，全面安排部署本行政区域抢险救灾工作"]⟩
theorem rule_9eb365395497_21 (e : Evidence) :
    review check_9eb365395497_21 1 e = positive check_9eb365395497_21.mode ↔
    e.scope check_9eb365395497_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_9eb365395497_21 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_9eb365395497_21 1 e
set_option maxRecDepth 4096 in
example : tests check_9eb365395497_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_9eb365395497_21 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《郑州市确定土地权属条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284884950791
原文节选
第四十条（节选）　乡（镇）、村办企业事业单位使用的本乡（镇）、村集体所有土地，按下列规定确认土地所有权：（一）1961年开始，农村实行固定土地所有权前使用的，分别属于该企业隶属的乡（镇）、村农民集体所有。
首项核对办理规定
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_3a24525bf72e_40 : Rule :=
  ⟨"乡（镇）、村办企业事业单位使用的本乡（镇）、村集体所有土地，按下列规定确认土地所有权", .standard, ["1961年开始，农村实行固定土地所有权前使用的，分别属于该企业隶属的乡（镇）、村农民集体所有"]⟩
theorem rule_3a24525bf72e_40 (e : Evidence) :
    review check_3a24525bf72e_40 1 e = positive check_3a24525bf72e_40.mode ↔
    e.scope check_3a24525bf72e_40.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3a24525bf72e_40 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_3a24525bf72e_40 1 e
set_option maxRecDepth 4096 in
example : tests check_3a24525bf72e_40 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_3a24525bf72e_40 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《郑州市社会急救医疗条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0ed45f017a5
原文节选
第八条（节选）　本市社会急救医疗体系包括：（一）市、县（市）、上街区紧急医疗救援机构；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_1fed1a9eb02e_8 : Rule :=
  ⟨"本市社会急救医疗体系包括", .includeItem, ["市、县（市）、上街区紧急医疗救援机构"]⟩
theorem rule_1fed1a9eb02e_8 (e : Evidence) :
    review check_1fed1a9eb02e_8 1 e = positive check_1fed1a9eb02e_8.mode ↔
    e.scope check_1fed1a9eb02e_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1fed1a9eb02e_8 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_1fed1a9eb02e_8 1 e
set_option maxRecDepth 4096 in
example : tests check_1fed1a9eb02e_8 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_1fed1a9eb02e_8 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《郑州市社会急救医疗条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0ed45f017a5
原文节选
第三十三条（节选）　相关部门和单位应当按照下列规定，为社会急救医疗工作提供保障：（一）公安机关应当保障执行急救医疗任务车辆优先通行，维护急救现场秩序；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_1fed1a9eb02e_33 : Rule :=
  ⟨"相关部门和单位应当按照下列规定，为社会急救医疗工作提供保障", .duty, ["公安机关应当保障执行急救医疗任务车辆优先通行，维护急救现场秩序"]⟩
theorem rule_1fed1a9eb02e_33 (e : Evidence) :
    review check_1fed1a9eb02e_33 1 e = positive check_1fed1a9eb02e_33.mode ↔
    e.scope check_1fed1a9eb02e_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1fed1a9eb02e_33 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_1fed1a9eb02e_33 1 e
set_option maxRecDepth 4096 in
example : tests check_1fed1a9eb02e_33 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_1fed1a9eb02e_33 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《郑州市社会急救医疗条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0ed45f017a5
原文节选
第三十八条（节选）　有下列行为之一的，由公安机关依照《中华人民共和国治安管理处罚法》、《中华人民共和国道路交通安全法》等法律、法规规定予以处罚；造成损失的，依法予以赔偿；构成犯罪的，依法追究刑事责任：（一）擅自喷涂、安装、使用急救医疗车辆专用的或者与其相类似的标志图案、警报器或者标志灯具的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_1fed1a9eb02e_38 : Rule :=
  ⟨"有下列行为之一的，由公安机关依照《中华人民共和国治安管理处罚法》、《中华人民共和国道路交通安全法》等法律、法规规定予以处罚；造成损失的，依法予以赔偿；构成犯罪的，依法追究刑事责任", .includeItem, ["擅自喷涂、安装、使用急救医疗车辆专用的或者与其相类似的标志图案、警报器或者标志灯具的"]⟩
theorem rule_1fed1a9eb02e_38 (e : Evidence) :
    review check_1fed1a9eb02e_38 1 e = positive check_1fed1a9eb02e_38.mode ↔
    e.scope check_1fed1a9eb02e_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1fed1a9eb02e_38 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_1fed1a9eb02e_38 1 e
set_option maxRecDepth 4096 in
example : tests check_1fed1a9eb02e_38 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_1fed1a9eb02e_38 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement

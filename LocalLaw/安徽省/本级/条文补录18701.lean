import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《安徽省劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d6d9c7ce9
原文节选
第三十五条（节选）　县级以上卫生行政部门行使下列监督检查职责：\（一）对用人单位执行职业病防治的法律、法规、规章和标准的情况进行监督；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_4c8391f57392_35 : Rule :=
  ⟨"县级以上卫生行政部门行使下列监督检查职责：", .includeItem, ["对用人单位执行职业病防治的法律、法规、规章和标准的情况进行监督；"]⟩
theorem rule_4c8391f57392_35 (e : Evidence) :
    review check_4c8391f57392_35 1 e = positive check_4c8391f57392_35.mode ↔
    e.scope check_4c8391f57392_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4c8391f57392_35 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_4c8391f57392_35 1 e
set_option maxRecDepth 4096 in
example : tests check_4c8391f57392_35 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_4c8391f57392_35 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第十八条（节选）　上道路行驶的机动车，不得有下列情形：\（一）号牌未安装在机动车前后的规定位置或者倒置、折叠、重叠；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_aef7a980b8d3_18 : Rule :=
  ⟨"上道路行驶的机动车，不得有下列情形：", .ban, ["号牌未安装在机动车前后的规定位置或者倒置、折叠、重叠；"]⟩
theorem rule_aef7a980b8d3_18 (e : Evidence) :
    review check_aef7a980b8d3_18 1 e = positive check_aef7a980b8d3_18.mode ↔
    e.scope check_aef7a980b8d3_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_aef7a980b8d3_18 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_aef7a980b8d3_18 1 e
set_option maxRecDepth 4096 in
example : tests check_aef7a980b8d3_18 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_aef7a980b8d3_18 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第三十七条（节选）　机动车在道路上临时停放时，应当遵守下列规定：\（一）在路面宽度不足九米的道路上，不得并列双向停车；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_aef7a980b8d3_37 : Rule :=
  ⟨"机动车在道路上临时停放时，应当遵守下列规定：", .includeItem, ["在路面宽度不足九米的道路上，不得并列双向停车；"]⟩
theorem rule_aef7a980b8d3_37 (e : Evidence) :
    review check_aef7a980b8d3_37 1 e = positive check_aef7a980b8d3_37.mode ↔
    e.scope check_aef7a980b8d3_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_aef7a980b8d3_37 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_aef7a980b8d3_37 1 e
set_option maxRecDepth 4096 in
example : tests check_aef7a980b8d3_37 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_aef7a980b8d3_37 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第四十三条（节选）　乘车人应当遵守下列规定：\（一）乘坐公共汽车和公路客运汽车，在停靠站或者指定地点依次候车，待车停稳后，先下后上；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_aef7a980b8d3_43 : Rule :=
  ⟨"乘车人应当遵守下列规定：", .duty, ["乘坐公共汽车和公路客运汽车，在停靠站或者指定地点依次候车，待车停稳后，先下后上；"]⟩
theorem rule_aef7a980b8d3_43 (e : Evidence) :
    review check_aef7a980b8d3_43 1 e = positive check_aef7a980b8d3_43.mode ↔
    e.scope check_aef7a980b8d3_43.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_aef7a980b8d3_43 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_aef7a980b8d3_43 1 e
set_option maxRecDepth 4096 in
example : tests check_aef7a980b8d3_43 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_aef7a980b8d3_43 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第五十一条（节选）　未造成人员伤亡的交通事故，有下列情形之一的，当事人直接向保险公司报告，保险公司应当依法理赔：\（一）当事人依法自行协商处理的交通事故；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_aef7a980b8d3_51 : Rule :=
  ⟨"未造成人员伤亡的交通事故，有下列情形之一的，当事人直接向保险公司报告，保险公司应当依法理赔：", .includeItem, ["当事人依法自行协商处理的交通事故；"]⟩
theorem rule_aef7a980b8d3_51 (e : Evidence) :
    review check_aef7a980b8d3_51 1 e = positive check_aef7a980b8d3_51.mode ↔
    e.scope check_aef7a980b8d3_51.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_aef7a980b8d3_51 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_aef7a980b8d3_51 1 e
set_option maxRecDepth 4096 in
example : tests check_aef7a980b8d3_51 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_aef7a980b8d3_51 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第五十四条（节选）　机动车与非机动车驾驶人、行人之间发生交通事故的损失超出第三者责任强制保险责任限额的部分，机动车一方有事故责任的，由机动车一方按照下列规定承担赔偿责任：\（一）机动车一方在交通事故中负全部责任的，承担百分之一百的赔偿责任；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_aef7a980b8d3_54 : Rule :=
  ⟨"机动车与非机动车驾驶人、行人之间发生交通事故的损失超出第三者责任强制保险责任限额的部分，机动车一方有事故责任的，由机动车一方按照下列规定承担赔偿责任：", .includeItem, ["机动车一方在交通事故中负全部责任的，承担百分之一百的赔偿责任；"]⟩
theorem rule_aef7a980b8d3_54 (e : Evidence) :
    review check_aef7a980b8d3_54 1 e = positive check_aef7a980b8d3_54.mode ↔
    e.scope check_aef7a980b8d3_54.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_aef7a980b8d3_54 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_aef7a980b8d3_54 1 e
set_option maxRecDepth 4096 in
example : tests check_aef7a980b8d3_54 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_aef7a980b8d3_54 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第五十五条（节选）　机动车与非机动车驾驶人、行人之间发生交通事故的损失超出第三者责任强制保险责任限额的部分，有证据证明交通事故是由非机动车驾驶人、行人违反道路交通安全法律、法规造成，机动车驾驶人无事故责任，且已经采取必要处置措施的，按照下列规定承担赔偿责任：\（一）在高速公路、高架道路以及其他封闭道路上发生交通事故的，机动车一方承担百分之五的赔偿责任；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_aef7a980b8d3_55 : Rule :=
  ⟨"机动车与非机动车驾驶人、行人之间发生交通事故的损失超出第三者责任强制保险责任限额的部分，有证据证明交通事故是由非机动车驾驶人、行人违反道路交通安全法律、法规造成，机动车驾驶人无事故责任，且已经采取必要处置措施的，按照下列规定承担赔偿责任：", .includeItem, ["在高速公路、高架道路以及其他封闭道路上发生交通事故的，机动车一方承担百分之五的赔偿责任；"]⟩
theorem rule_aef7a980b8d3_55 (e : Evidence) :
    review check_aef7a980b8d3_55 1 e = positive check_aef7a980b8d3_55.mode ↔
    e.scope check_aef7a980b8d3_55.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_aef7a980b8d3_55 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_aef7a980b8d3_55 1 e
set_option maxRecDepth 4096 in
example : tests check_aef7a980b8d3_55 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_aef7a980b8d3_55 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第五十九条（节选）　行人有下列行为之一的，处警告或者五十元罚款：（一）违反交通信号的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_aef7a980b8d3_59 : Rule :=
  ⟨"行人有下列行为之一的，处警告或者五十元罚款：", .includeItem, ["违反交通信号的；"]⟩
theorem rule_aef7a980b8d3_59 (e : Evidence) :
    review check_aef7a980b8d3_59 1 e = positive check_aef7a980b8d3_59.mode ↔
    e.scope check_aef7a980b8d3_59.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_aef7a980b8d3_59 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_aef7a980b8d3_59 1 e
set_option maxRecDepth 4096 in
example : tests check_aef7a980b8d3_59 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_aef7a980b8d3_59 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第六十条（节选）　乘车人有下列行为之一的，处警告或者五十元罚款：\（一）未按规定使用安全带的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_aef7a980b8d3_60 : Rule :=
  ⟨"乘车人有下列行为之一的，处警告或者五十元罚款：", .includeItem, ["未按规定使用安全带的；"]⟩
theorem rule_aef7a980b8d3_60 (e : Evidence) :
    review check_aef7a980b8d3_60 1 e = positive check_aef7a980b8d3_60.mode ↔
    e.scope check_aef7a980b8d3_60.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_aef7a980b8d3_60 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_aef7a980b8d3_60 1 e
set_option maxRecDepth 4096 in
example : tests check_aef7a980b8d3_60 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_aef7a980b8d3_60 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第六十二条（节选）　机动车驾驶人有下列行为之一的，处警告或者五十元罚款：\（一）在实习期内驾驶机动车不按规定粘贴或者悬挂统一式样的实习标志的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_aef7a980b8d3_62 : Rule :=
  ⟨"机动车驾驶人有下列行为之一的，处警告或者五十元罚款：", .includeItem, ["在实习期内驾驶机动车不按规定粘贴或者悬挂统一式样的实习标志的；"]⟩
theorem rule_aef7a980b8d3_62 (e : Evidence) :
    review check_aef7a980b8d3_62 1 e = positive check_aef7a980b8d3_62.mode ↔
    e.scope check_aef7a980b8d3_62.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_aef7a980b8d3_62 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_aef7a980b8d3_62 1 e
set_option maxRecDepth 4096 in
example : tests check_aef7a980b8d3_62 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_aef7a980b8d3_62 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第六十三条（节选）　机动车驾驶人有下列行为之一的，处一百元罚款：\（一）未随车携带行驶证、驾驶证的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_aef7a980b8d3_63 : Rule :=
  ⟨"机动车驾驶人有下列行为之一的，处一百元罚款：", .includeItem, ["未随车携带行驶证、驾驶证的；"]⟩
theorem rule_aef7a980b8d3_63 (e : Evidence) :
    review check_aef7a980b8d3_63 1 e = positive check_aef7a980b8d3_63.mode ↔
    e.scope check_aef7a980b8d3_63.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_aef7a980b8d3_63 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_aef7a980b8d3_63 1 e
set_option maxRecDepth 4096 in
example : tests check_aef7a980b8d3_63 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_aef7a980b8d3_63 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第六十七条（节选）　有下列行为的，按以下规定处罚：\（一）驾驶拼装或者已达到报废标准的摩托车、拖拉机在道路上行驶的，对驾驶人处三百元罚款；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_aef7a980b8d3_67 : Rule :=
  ⟨"有下列行为的，按以下规定处罚：", .includeItem, ["驾驶拼装或者已达到报废标准的摩托车、拖拉机在道路上行驶的，对驾驶人处三百元罚款；"]⟩
theorem rule_aef7a980b8d3_67 (e : Evidence) :
    review check_aef7a980b8d3_67 1 e = positive check_aef7a980b8d3_67.mode ↔
    e.scope check_aef7a980b8d3_67.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_aef7a980b8d3_67 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_aef7a980b8d3_67 1 e
set_option maxRecDepth 4096 in
example : tests check_aef7a980b8d3_67 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_aef7a980b8d3_67 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《安徽省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283dd2367d4d
原文节选
第七十一条（节选）　公路客运车辆有下列情形的，按下列规定处罚：\（一）超过额定乘员不足百分之二十的，处二百元罚款；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_aef7a980b8d3_71 : Rule :=
  ⟨"公路客运车辆有下列情形的，按下列规定处罚：", .includeItem, ["超过额定乘员不足百分之二十的，处二百元罚款；"]⟩
theorem rule_aef7a980b8d3_71 (e : Evidence) :
    review check_aef7a980b8d3_71 1 e = positive check_aef7a980b8d3_71.mode ↔
    e.scope check_aef7a980b8d3_71.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_aef7a980b8d3_71 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_aef7a980b8d3_71 1 e
set_option maxRecDepth 4096 in
example : tests check_aef7a980b8d3_71 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_aef7a980b8d3_71 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《安徽省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128373ae676bc
原文节选
第二十四条（节选）　预算执行的监督内容：（一）执行人民代表大会及其常务委员会决议、决定的情况；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b59635758246_24 : Rule :=
  ⟨"预算执行的监督内容：", .includeItem, ["执行人民代表大会及其常务委员会决议、决定的情况；"]⟩
theorem rule_b59635758246_24 (e : Evidence) :
    review check_b59635758246_24 1 e = positive check_b59635758246_24.mode ↔
    e.scope check_b59635758246_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b59635758246_24 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b59635758246_24 1 e
set_option maxRecDepth 4096 in
example : tests check_b59635758246_24 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b59635758246_24 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement

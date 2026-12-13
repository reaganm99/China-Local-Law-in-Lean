import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文节选
第七十三条（节选）　发生下列危及住宅使用安全和人身财产安全的紧急情况，业主委员会或者代行职责的物业管理委员会、居民委员会或者村民委员会、物业服务人或者相关业主可以持房屋安全、设施设备鉴定机构出具的相关证明材料或者由街道办事处、乡镇人民政府出具的紧急维修情况说明以及使用方案，向县级住房城乡建设主管部门直接申请使用住宅专项维修资金，及时消除安全隐患：（一）电梯故障危及人身安全，无法正常使用严重影响业主生活的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_25c00395baee_73 : Rule :=
  ⟨"发生下列危及住宅使用安全和人身财产安全的紧急情况，业主委员会或者代行职责的物业管理委员会、居民委员会或者村民委员会、物业服务人或者相关业主可以持房屋安全、设施设备鉴定机构出具的相关证明材料或者由街道办事处、乡镇人民政府出具的紧急维修情况说明以及使用方案，向县级住房城乡建设主管部门直接申请使用住宅专项维修资金，及时消除安全隐患", .includeItem, ["电梯故障危及人身安全，无法正常使用严重影响业主生活的"]⟩
theorem rule_25c00395baee_73 (e : Evidence) :
    review check_25c00395baee_73 1 e = positive check_25c00395baee_73.mode ↔
    e.scope check_25c00395baee_73.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_25c00395baee_73 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_25c00395baee_73 1 e
set_option maxRecDepth 4096 in
example : tests check_25c00395baee_73 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_25c00395baee_73 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《唐山市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763f26d15d3d
原文节选
第二十八条（节选）　排放污染物的企业事业单位和其他生产经营者是污染防治的责任主体，应当建立以下生态环境保护责任制度，明确负责人和相关人员的责任：（一）确定生态环境保护工作机构或者配备专职管理人员；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f9474c35c808_28 : Rule :=
  ⟨"排放污染物的企业事业单位和其他生产经营者是污染防治的责任主体，应当建立以下生态环境保护责任制度，明确负责人和相关人员的责任", .duty, ["确定生态环境保护工作机构或者配备专职管理人员"]⟩
theorem rule_f9474c35c808_28 (e : Evidence) :
    review check_f9474c35c808_28 1 e = positive check_f9474c35c808_28.mode ↔
    e.scope check_f9474c35c808_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f9474c35c808_28 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f9474c35c808_28 1 e
set_option maxRecDepth 4096 in
example : tests check_f9474c35c808_28 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f9474c35c808_28 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《唐山市社会信用建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca51f37746b74
原文节选
第二十八条（节选）　国家机关和法律、法规授权的具有管理公共事务职能的组织对具有良好信用记录的信用主体采取下列激励措施：（一）在行政管理和公共服务中，给予优先办理、简化程序等便利；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_a34b40b41280_28 : Rule :=
  ⟨"国家机关和法律、法规授权的具有管理公共事务职能的组织对具有良好信用记录的信用主体采取下列激励措施", .includeItem, ["在行政管理和公共服务中，给予优先办理、简化程序等便利"]⟩
theorem rule_a34b40b41280_28 (e : Evidence) :
    review check_a34b40b41280_28 1 e = positive check_a34b40b41280_28.mode ↔
    e.scope check_a34b40b41280_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a34b40b41280_28 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_a34b40b41280_28 1 e
set_option maxRecDepth 4096 in
example : tests check_a34b40b41280_28 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_a34b40b41280_28 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《唐山市防灾减灾救灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179072293905d31
原文节选
第三十八条（节选）　自然灾害发生后，市、县级人民政府依照有关法律法规和国家、省其他有关规定，可以采取下列一项或者多项应急处置措施：（一）立即向社会发布政府应对措施和公众防范措施；
首项核对可选方式
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_bd806be771ec_38 : Rule :=
  ⟨"自然灾害发生后，市、县级人民政府依照有关法律法规和国家、省其他有关规定，可以采取下列一项或者多项应急处置措施", .option, ["立即向社会发布政府应对措施和公众防范措施"]⟩
theorem rule_bd806be771ec_38 (e : Evidence) :
    review check_bd806be771ec_38 1 e = positive check_bd806be771ec_38.mode ↔
    e.scope check_bd806be771ec_38.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bd806be771ec_38 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_bd806be771ec_38 1 e
set_option maxRecDepth 4096 in
example : tests check_bd806be771ec_38 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .optionMatch, .optionMatch, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_bd806be771ec_38 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement

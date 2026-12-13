import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《杭州市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec4e222c05
原文节选
第九条（节选）　工资集体协商应当包括以下内容:（一）劳动定额与计件单价；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e54f0ca5cc62_9 : Rule :=
  ⟨"工资集体协商应当包括以下内容", .duty, ["劳动定额与计件单价"]⟩
theorem rule_e54f0ca5cc62_9 (e : Evidence) :
    review check_e54f0ca5cc62_9 1 e = positive check_e54f0ca5cc62_9.mode ↔
    e.scope check_e54f0ca5cc62_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e54f0ca5cc62_9 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e54f0ca5cc62_9 1 e
set_option maxRecDepth 4096 in
example : tests check_e54f0ca5cc62_9 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e54f0ca5cc62_9 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《杭州市公安机关警务辅助人员管理规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769384298e1705
原文节选
第五条（节选）　勤务辅警可以按照国家有关规定，从事下列公安机关执法岗位的相关辅助工作：（一）协助预防、制止违法犯罪活动;
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b9024af08017_5 : Rule :=
  ⟨"勤务辅警可以按照国家有关规定，从事下列公安机关执法岗位的相关辅助工作", .includeItem, ["协助预防、制止违法犯罪活动"]⟩
theorem rule_b9024af08017_5 (e : Evidence) :
    review check_b9024af08017_5 1 e = positive check_b9024af08017_5.mode ↔
    e.scope check_b9024af08017_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b9024af08017_5 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b9024af08017_5 1 e
set_option maxRecDepth 4096 in
example : tests check_b9024af08017_5 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b9024af08017_5 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《杭州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8080817355b387017356f7360906cf
原文节选
第二十二条（节选）　卫生健康部门应当完善基层医疗卫生服务网络，加快推进医疗卫生服务进入社区（村）和居民家庭，指导并督促基层医疗卫生服务机构为居家老年人提供下列服务：（一）建立个人健康档案，开展慢性病管理、健康咨询、疾病预防、心理健康等公共卫生服务，开展自救和自我保健等健康指导；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_c8036594617d_22 : Rule :=
  ⟨"卫生健康部门应当完善基层医疗卫生服务网络，加快推进医疗卫生服务进入社区（村）和居民家庭，指导并督促基层医疗卫生服务机构为居家老年人提供下列服务", .duty, ["建立个人健康档案，开展慢性病管理、健康咨询、疾病预防、心理健康等公共卫生服务，开展自救和自我保健等健康指导"]⟩
theorem rule_c8036594617d_22 (e : Evidence) :
    review check_c8036594617d_22 1 e = positive check_c8036594617d_22.mode ↔
    e.scope check_c8036594617d_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c8036594617d_22 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_c8036594617d_22 1 e
set_option maxRecDepth 4096 in
example : tests check_c8036594617d_22 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_c8036594617d_22 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《杭州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c87d4e68705f
原文节选
第十一条（节选）　房屋使用安全责任人承担下列责任：（一）按照房屋设计用途或者依法批准的用途合理使用房屋；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f55caa1537d5_11 : Rule :=
  ⟨"房屋使用安全责任人承担下列责任", .includeItem, ["按照房屋设计用途或者依法批准的用途合理使用房屋"]⟩
theorem rule_f55caa1537d5_11 (e : Evidence) :
    review check_f55caa1537d5_11 1 e = positive check_f55caa1537d5_11.mode ↔
    e.scope check_f55caa1537d5_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f55caa1537d5_11 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f55caa1537d5_11 1 e
set_option maxRecDepth 4096 in
example : tests check_f55caa1537d5_11 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f55caa1537d5_11 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文节选
第十五条（节选）　业主在物业管理活动中，依法履行下列义务：（一）遵守管理规约、业主大会议事规则；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_2b7f3803d975_15 : Rule :=
  ⟨"业主在物业管理活动中，依法履行下列义务", .includeItem, ["遵守管理规约、业主大会议事规则"]⟩
theorem rule_2b7f3803d975_15 (e : Evidence) :
    review check_2b7f3803d975_15 1 e = positive check_2b7f3803d975_15.mode ↔
    e.scope check_2b7f3803d975_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2b7f3803d975_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_2b7f3803d975_15 1 e
set_option maxRecDepth 4096 in
example : tests check_2b7f3803d975_15 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_2b7f3803d975_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《杭州市院前医疗急救管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06a7950772ef8
原文节选
第十三条（节选）　院前医疗急救机构应当具备下列承担院前医疗急救的条件：（一）按照有关规定配备具有医疗急救专业知识和技能的执业医师，以及急救辅助人员；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_599f0ad5879f_13 : Rule :=
  ⟨"院前医疗急救机构应当具备下列承担院前医疗急救的条件", .duty, ["按照有关规定配备具有医疗急救专业知识和技能的执业医师，以及急救辅助人员"]⟩
theorem rule_599f0ad5879f_13 (e : Evidence) :
    review check_599f0ad5879f_13 1 e = positive check_599f0ad5879f_13.mode ↔
    e.scope check_599f0ad5879f_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_599f0ad5879f_13 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_599f0ad5879f_13 1 e
set_option maxRecDepth 4096 in
example : tests check_599f0ad5879f_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_599f0ad5879f_13 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement

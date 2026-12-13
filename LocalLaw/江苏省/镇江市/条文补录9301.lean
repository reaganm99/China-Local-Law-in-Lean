import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文节选
第三十六条（节选）　业主委员会换届选举工作组成立至新一届业主委员会选举产生期间，业主委员会不得组织召开业主大会会议对下列事项作出决定：（一）选聘、解聘物业服务企业；（二）调整物业服务收费标准；（三）物业服务用房，物业共用部分、共用设施设备的使用方案；（四）使用物业公共收益；（五）法律、法规规定的其他重大事项。
按项核对明列禁止
-/
def check_d7f796a17a9e_36 : Rule :=
  ⟨"业主委员会换届选举工作组成立至新一届业主委员会选举产生期间，业主委员会不得组织召开业主大会会议对下列事项作出决定：", .ban, ["选聘、解聘物业服务企业", "调整物业服务收费标准", "物业服务用房，物业共用部分、共用设施设备的使用方案", "使用物业公共收益", "法律、法规规定的其他重大事项"]⟩
theorem rule_d7f796a17a9e_36 (i : Nat) (e : Evidence) :
    review check_d7f796a17a9e_36 i e = positive check_d7f796a17a9e_36.mode ↔
    e.scope check_d7f796a17a9e_36.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d7f796a17a9e_36 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d7f796a17a9e_36 i e
example : tests check_d7f796a17a9e_36 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《镇江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f334eba6104f
原文节选
第七十四条（节选）　市物业管理主管部门应当会同有关部门，建立并推广使用物业管理公共服务平台，用于下列用途：（一）物业服务招投标、业主大会投票表决；（二）物业管理有关信息公开、物业管理纠纷投诉处理等；（三）录入并共享市、县级市（区）人民政府有关部门、街道办镇政府、居（村）民委员会在指导、监督物业管理工作中需要互通的信息；（四）物业服务企业信用信息；（五）其他与物业管理活动有关的用途。
按项核对办理要求
-/
def check_d7f796a17a9e_74 : Rule :=
  ⟨"市物业管理主管部门应当会同有关部门，建立并推广使用物业管理公共服务平台，用于下列用途：", .duty, ["物业服务招投标、业主大会投票表决", "物业管理有关信息公开、物业管理纠纷投诉处理等", "录入并共享市、县级市（区）人民政府有关部门、街道办镇政府、居（村）民委员会在指导、监督物业管理工作中需要互通的信息", "物业服务企业信用信息", "其他与物业管理活动有关的用途"]⟩
theorem rule_d7f796a17a9e_74 (i : Nat) (e : Evidence) :
    review check_d7f796a17a9e_74 i e = positive check_d7f796a17a9e_74.mode ↔
    e.scope check_d7f796a17a9e_74.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_d7f796a17a9e_74 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_d7f796a17a9e_74 i e
example : tests check_d7f796a17a9e_74 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《镇江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61ed54f35ab8
原文节选
第五条（节选）　市人民代表大会及其常务委员会可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面涉及的下列事项制定地方性法规：（一）为执行法律、行政法规和江苏省地方性法规的规定，需要根据本市实际情况作出具体规定的事项；（二）属于本市地方性事务需要制定地方性法规的事项；（三）除只能由法律规定的事项外，国家和江苏省尚未制定法律、法规，需要根据本市实际情况先行制定地方性法规的事项。
按项核对地方立法事项
-/
def check_a006f5967c82_5 : Rule :=
  ⟨"市人民代表大会及其常务委员会可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面涉及的下列事项制定地方性法规：", .legislation, ["为执行法律、行政法规和江苏省地方性法规的规定，需要根据本市实际情况作出具体规定的事项", "属于本市地方性事务需要制定地方性法规的事项", "除只能由法律规定的事项外，国家和江苏省尚未制定法律、法规，需要根据本市实际情况先行制定地方性法规的事项"]⟩
theorem rule_a006f5967c82_5 (i : Nat) (e : Evidence) :
    review check_a006f5967c82_5 i e = positive check_a006f5967c82_5.mode ↔
    e.scope check_a006f5967c82_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_a006f5967c82_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_a006f5967c82_5 i e
example : tests check_a006f5967c82_5 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《镇江市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f165343603
原文节选
第二十五条（节选）　按照下列情形，确定修复治理山体的责任主体：（一）因依法批准的建设活动造成山体破损的，由建设单位负责修复治理；（二）因违法行为造成山体破损的，由造成破损的单位和个人负责修复治理；（三）责任主体无法确定或者因自然原因导致山体破损，确需人工修复治理的，由县级市（区）人民政府有计划地组织修复治理。
按项核对办理规定
-/
def check_f497d4000a5c_25 : Rule :=
  ⟨"按照下列情形，确定修复治理山体的责任主体：", .standard, ["因依法批准的建设活动造成山体破损的，由建设单位负责修复治理", "因违法行为造成山体破损的，由造成破损的单位和个人负责修复治理", "责任主体无法确定或者因自然原因导致山体破损，确需人工修复治理的，由县级市（区）人民政府有计划地组织修复治理"]⟩
theorem rule_f497d4000a5c_25 (i : Nat) (e : Evidence) :
    review check_f497d4000a5c_25 i e = positive check_f497d4000a5c_25.mode ↔
    e.scope check_f497d4000a5c_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f497d4000a5c_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f497d4000a5c_25 i e
example : tests check_f497d4000a5c_25 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《镇江市工业固体废物管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f3220c0f51
原文节选
第十一条（节选）　鼓励企业采取下列工业固体废物减量措施：（一）非强制性清洁生产企业自愿实施清洁生产审核；（二）综合利用工业固体废物进行生产。
按项核对政策支持
-/
def check_422cbb0e73f5_11 : Rule :=
  ⟨"鼓励企业采取下列工业固体废物减量措施：", .support, ["非强制性清洁生产企业自愿实施清洁生产审核", "综合利用工业固体废物进行生产"]⟩
theorem rule_422cbb0e73f5_11 (i : Nat) (e : Evidence) :
    review check_422cbb0e73f5_11 i e = positive check_422cbb0e73f5_11.mode ↔
    e.scope check_422cbb0e73f5_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_422cbb0e73f5_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_422cbb0e73f5_11 i e
example : tests check_422cbb0e73f5_11 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement

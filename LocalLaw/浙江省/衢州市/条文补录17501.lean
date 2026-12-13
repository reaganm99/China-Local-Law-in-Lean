import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《衢州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776c46a9d315ed
原文节选
第四十条（节选）　违反本条例第二十七条规定，建筑施工企业或者农村建筑工匠有下列情形之一的，由住房和城乡建设主管部门责令限期改正，处五千元以上三万元以下罚款；情节严重的，处三万元以上十万元以下罚款：（一）对未取得宅基地用地审批或者乡村建设规划许可提供施工服务的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_b7005fb61a04_40 : Rule :=
  ⟨"违反本条例第二十七条规定，建筑施工企业或者农村建筑工匠有下列情形之一的，由住房和城乡建设主管部门责令限期改正，处五千元以上三万元以下罚款；情节严重的，处三万元以上十万元以下罚款", .includeItem, ["对未取得宅基地用地审批或者乡村建设规划许可提供施工服务的"]⟩
theorem rule_b7005fb61a04_40 (e : Evidence) :
    review check_b7005fb61a04_40 1 e = positive check_b7005fb61a04_40.mode ↔
    e.scope check_b7005fb61a04_40.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b7005fb61a04_40 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_b7005fb61a04_40 1 e
set_option maxRecDepth 4096 in
example : tests check_b7005fb61a04_40 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_b7005fb61a04_40 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《衢州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc0b134d11aa4
原文节选
第二十四条（节选）　卫生健康部门应当完善基层医疗卫生服务网络，指导并督促基层医疗卫生机构为居家老年人提供下列服务：（一）建立个人健康档案，开展慢性病管理、健康咨询、疾病预防、心理健康等公共卫生服务，开展自救和自我保健等健康指导；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_e7d352b9b692_24 : Rule :=
  ⟨"卫生健康部门应当完善基层医疗卫生服务网络，指导并督促基层医疗卫生机构为居家老年人提供下列服务", .duty, ["建立个人健康档案，开展慢性病管理、健康咨询、疾病预防、心理健康等公共卫生服务，开展自救和自我保健等健康指导"]⟩
theorem rule_e7d352b9b692_24 (e : Evidence) :
    review check_e7d352b9b692_24 1 e = positive check_e7d352b9b692_24.mode ↔
    e.scope check_e7d352b9b692_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e7d352b9b692_24 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_e7d352b9b692_24 1 e
set_option maxRecDepth 4096 in
example : tests check_e7d352b9b692_24 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_e7d352b9b692_24 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement

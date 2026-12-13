import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《日照市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a0186352cad5a2610
原文节选
第四十二条（节选）　服务对象有下列行为之一，构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：（一）恶意反复使用、故意长时间占用热线资源干扰热线正常运行，经工作人员劝阻无效的；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_7cec47f9997d_42 : Rule :=
  ⟨"服务对象有下列行为之一，构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任", .includeItem, ["恶意反复使用、故意长时间占用热线资源干扰热线正常运行，经工作人员劝阻无效的"]⟩
theorem rule_7cec47f9997d_42 (e : Evidence) :
    review check_7cec47f9997d_42 1 e = positive check_7cec47f9997d_42.mode ↔
    e.scope check_7cec47f9997d_42.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7cec47f9997d_42 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_7cec47f9997d_42 1 e
set_option maxRecDepth 4096 in
example : tests check_7cec47f9997d_42 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_7cec47f9997d_42 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文节选
第七十三条（节选）　市、县（区）相关行政主管部门应当按照各自职责，负责物业服务区域内下列事项的管理工作：（一）发展改革部门会同住房城乡建设部门依法制定实行政府指导价的普通住宅前期物业服务收费基准价及其浮动幅度，并向社会公布，指导、管理和监督公共信用信息目录内物业服务信用信息工作，协调供电企业对供电设施设备的投资建设、维护、管理，协调做好未移交的既有供电设施设备的交接工作，拟订电动汽车充电设施发展规划和扶持政策；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_72c390d7a7aa_73 : Rule :=
  ⟨"市、县（区）相关行政主管部门应当按照各自职责，负责物业服务区域内下列事项的管理工作", .duty, ["发展改革部门会同住房城乡建设部门依法制定实行政府指导价的普通住宅前期物业服务收费基准价及其浮动幅度，并向社会公布，指导、管理和监督公共信用信息目录内物业服务信用信息工作，协调供电企业对供电设施设备的投资建设、维护、管理，协调做好未移交的既有供电设施设备的交接工作，拟订电动汽车充电设施发展规划和扶持政策"]⟩
theorem rule_72c390d7a7aa_73 (e : Evidence) :
    review check_72c390d7a7aa_73 1 e = positive check_72c390d7a7aa_73.mode ↔
    e.scope check_72c390d7a7aa_73.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_72c390d7a7aa_73 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_72c390d7a7aa_73 1 e
set_option maxRecDepth 4096 in
example : tests check_72c390d7a7aa_73 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_72c390d7a7aa_73 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement

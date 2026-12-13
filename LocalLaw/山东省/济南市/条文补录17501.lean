import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文节选
第五十八条（节选）　物业服务人应当建立和保存下列档案和资料：（一）业主共有部分经营管理档案；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6a0924ef5b6d_58 : Rule :=
  ⟨"物业服务人应当建立和保存下列档案和资料", .duty, ["业主共有部分经营管理档案"]⟩
theorem rule_6a0924ef5b6d_58 (e : Evidence) :
    review check_6a0924ef5b6d_58 1 e = positive check_6a0924ef5b6d_58.mode ↔
    e.scope check_6a0924ef5b6d_58.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6a0924ef5b6d_58 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6a0924ef5b6d_58 1 e
set_option maxRecDepth 4096 in
example : tests check_6a0924ef5b6d_58 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6a0924ef5b6d_58 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《济南市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d11d31f36dd8
原文节选
第八十三条（节选）　市、区县相关行政主管部门应当按照各自职责，负责物业管理区域内下列事项的管理工作：（一）发展改革部门会同住房和城乡建设主管部门依法制定实行政府指导价的前期物业服务收费基准价及其浮动幅度，指导、管理和监督公共信用信息目录内物业服务信用信息工作，协调供电企业对供电设施设备的投资建设、维护、管理，协调做好未移交的既有供电设施设备的交接工作，拟订电动汽车充电设施发展规划和扶持政策；
首项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_6a0924ef5b6d_83 : Rule :=
  ⟨"市、区县相关行政主管部门应当按照各自职责，负责物业管理区域内下列事项的管理工作", .duty, ["发展改革部门会同住房和城乡建设主管部门依法制定实行政府指导价的前期物业服务收费基准价及其浮动幅度，指导、管理和监督公共信用信息目录内物业服务信用信息工作，协调供电企业对供电设施设备的投资建设、维护、管理，协调做好未移交的既有供电设施设备的交接工作，拟订电动汽车充电设施发展规划和扶持政策"]⟩
theorem rule_6a0924ef5b6d_83 (e : Evidence) :
    review check_6a0924ef5b6d_83 1 e = positive check_6a0924ef5b6d_83.mode ↔
    e.scope check_6a0924ef5b6d_83.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6a0924ef5b6d_83 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_6a0924ef5b6d_83 1 e
set_option maxRecDepth 4096 in
example : tests check_6a0924ef5b6d_83 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_6a0924ef5b6d_83 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《济南市生活垃圾减量与分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a022aa61f64f19
原文节选
第三条（节选）　生活垃圾分为以下四类：（一）可回收物，指适宜回收和资源利用的生活垃圾，包括废纸类、废塑料、废金属、废玻璃制品、废织物等；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_5792722dfe78_3 : Rule :=
  ⟨"生活垃圾分为以下四类", .includeItem, ["可回收物，指适宜回收和资源利用的生活垃圾，包括废纸类、废塑料、废金属、废玻璃制品、废织物等"]⟩
theorem rule_5792722dfe78_3 (e : Evidence) :
    review check_5792722dfe78_3 1 e = positive check_5792722dfe78_3.mode ↔
    e.scope check_5792722dfe78_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5792722dfe78_3 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_5792722dfe78_3 1 e
set_option maxRecDepth 4096 in
example : tests check_5792722dfe78_3 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_5792722dfe78_3 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《济南市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b91c10a62
原文节选
第八条（节选）　机关、团体、企业事业单位和村（居）民委员会在社会治安综合治理工作中的职责：（一）进行社会主义法制宣传教育；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_fae13ab59e26_8 : Rule :=
  ⟨"机关、团体、企业事业单位和村（居）民委员会在社会治安综合治理工作中的职责", .includeItem, ["进行社会主义法制宣传教育"]⟩
theorem rule_fae13ab59e26_8 (e : Evidence) :
    review check_fae13ab59e26_8 1 e = positive check_fae13ab59e26_8.mode ↔
    e.scope check_fae13ab59e26_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fae13ab59e26_8 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_fae13ab59e26_8 1 e
set_option maxRecDepth 4096 in
example : tests check_fae13ab59e26_8 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_fae13ab59e26_8 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《济南市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b6bc0ca0458d
原文节选
第三十五条（节选）　院前医疗急救工作由下列部门提供相关保障：（一）公安交通管理部门应当向市急救中心提供道路交通实况信息，保障执行急救任务的急救车优先通行；
首项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_cbf5d8cc7190_35 : Rule :=
  ⟨"院前医疗急救工作由下列部门提供相关保障", .includeItem, ["公安交通管理部门应当向市急救中心提供道路交通实况信息，保障执行急救任务的急救车优先通行"]⟩
theorem rule_cbf5d8cc7190_35 (e : Evidence) :
    review check_cbf5d8cc7190_35 1 e = positive check_cbf5d8cc7190_35.mode ↔
    e.scope check_cbf5d8cc7190_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_cbf5d8cc7190_35 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_cbf5d8cc7190_35 1 e
set_option maxRecDepth 4096 in
example : tests check_cbf5d8cc7190_35 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_cbf5d8cc7190_35 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement

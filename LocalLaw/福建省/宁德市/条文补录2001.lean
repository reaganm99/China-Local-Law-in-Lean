import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《宁德市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19bbf169f0c54
原文节选
第十四条（节选）　建设单位应当遵守下列建筑施工噪声污染防治规定：（一）将噪声污染防治费用列入工程造价；（二）将噪声污染防治内容纳入施工合同，明确施工单位噪声污染防治责任；（三）在噪声敏感建筑物集中区域施工作业或者因施工作业可能造成严重污染的，应当按照国家规定，设置噪声自动监测系统，并保持正常使用，与监督管理部门联网，保存原始监测记录，对监测数据的真实性、准确性和完整性负责；（四）监督施工单位落实噪声污染防治实施方案。
清单义务适用
-/
def check_b1ed619d3fc4_14 : Rule := ⟨.duty, "建设单位应当遵守下列建筑施工噪声污染防治规定：", ["将噪声污染防治费用列入工程造价", "将噪声污染防治内容纳入施工合同，明确施工单位噪声污染防治责任", "在噪声敏感建筑物集中区域施工作业或者因施工作业可能造成严重污染的，应当按照国家规定，设置噪声自动监测系统，并保持正常使用，与监督管理部门联网，保存原始监测记录，对监测数据的真实性、准确性和完整性负责", "监督施工单位落实噪声污染防治实施方案"]⟩
theorem rule_b1ed619d3fc4_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_b1ed619d3fc4_14.items[k]? = some s) (a : eligible e s) :
    review check_b1ed619d3fc4_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_b1ed619d3fc4_14 e k s h a
example : tests check_b1ed619d3fc4_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《宁德市幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b40a4f92f1da5
原文节选
第十九条（节选）　房地产开发企业建设配建幼儿园应当履行下列义务：（一）根据国有建设用地使用权划拨或者土地出让时约定的义务建设配建幼儿园；（二）配建幼儿园应当与居民住宅区同步设计、同步建设、同步验收、同步交付。
清单义务适用
-/
def check_aa29410bbfca_19 : Rule := ⟨.duty, "房地产开发企业建设配建幼儿园应当履行下列义务：", ["根据国有建设用地使用权划拨或者土地出让时约定的义务建设配建幼儿园", "配建幼儿园应当与居民住宅区同步设计、同步建设、同步验收、同步交付"]⟩
theorem rule_aa29410bbfca_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_aa29410bbfca_19.items[k]? = some s) (a : eligible e s) :
    review check_aa29410bbfca_19 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_aa29410bbfca_19 e k s h a
example : tests check_aa29410bbfca_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement

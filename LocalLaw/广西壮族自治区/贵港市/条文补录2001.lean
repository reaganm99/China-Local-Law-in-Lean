import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《贵港市古码头保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0934c5f7983
原文节选
第十九条（节选）　保护责任人应当履行下列保护责任：（一）对古码头进行日常管理和维护；（二）发现古码头存在险情时及时采取排险措施，并向所在地县（市、区）文化旅游行政主管部门报告；（三）发现破坏古码头等违法情形的，及时予以制止；（四）法律、法规规定的其他责任。
清单义务适用
-/
def check_1956de628438_19 : Rule := ⟨.duty, "保护责任人应当履行下列保护责任：", ["对古码头进行日常管理和维护", "发现古码头存在险情时及时采取排险措施，并向所在地县（市、区）文化旅游行政主管部门报告", "发现破坏古码头等违法情形的，及时予以制止", "法律、法规规定的其他责任"]⟩
theorem rule_1956de628438_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_1956de628438_19.items[k]? = some s) (a : eligible e s) :
    review check_1956de628438_19 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_1956de628438_19 e k s h a
example : tests check_1956de628438_19 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵港市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f530e8f510b0f
原文节选
第八条（节选）　设置户外广告设施应当遵守以下规定：（一）符合户外广告设施技术规范以及其他法律法规规定的安全技术标准和规范；（二）符合国家关于建（构）筑物结构荷载、防雷、防风、抗震、消防、电气安全以及环境保护的要求；（三）使用光源性装置的，应当符合《建筑照明设计规范》《城市夜景照明设计规范》，避免对生产生活和周边敏感目标造成不利影响；（四）符合法律、法规规定的其他条件和要求。
清单义务适用
-/
def check_25818a237a10_8 : Rule := ⟨.duty, "设置户外广告设施应当遵守以下规定：", ["符合户外广告设施技术规范以及其他法律法规规定的安全技术标准和规范", "符合国家关于建（构）筑物结构荷载、防雷、防风、抗震、消防、电气安全以及环境保护的要求", "使用光源性装置的，应当符合《建筑照明设计规范》《城市夜景照明设计规范》，避免对生产生活和周边敏感目标造成不利影响", "符合法律、法规规定的其他条件和要求"]⟩
theorem rule_25818a237a10_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_25818a237a10_8.items[k]? = some s) (a : eligible e s) :
    review check_25818a237a10_8 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_25818a237a10_8 e k s h a
example : tests check_25818a237a10_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵港市扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b683d03a42a2d
原文节选
第十四条（节选）　城市道路挖掘和地下管线施工，应当采取下列扬尘污染防治措施：（一）采用分段开挖、分段回填方式施工；（二）道路或者绿地内各类管线敷设完成后，及时修复破损路面或者绿化；（三）法律、法规规定的其他措施。
清单义务适用
-/
def check_796a87682c36_14 : Rule := ⟨.duty, "城市道路挖掘和地下管线施工，应当采取下列扬尘污染防治措施：", ["采用分段开挖、分段回填方式施工", "道路或者绿地内各类管线敷设完成后，及时修复破损路面或者绿化", "法律、法规规定的其他措施"]⟩
theorem rule_796a87682c36_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_796a87682c36_14.items[k]? = some s) (a : eligible e s) :
    review check_796a87682c36_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_796a87682c36_14 e k s h a
example : tests check_796a87682c36_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《贵港市扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b683d03a42a2d
原文节选
第十六条（节选）　城市园林绿化施工和养护作业应当采取下列扬尘污染防治措施：（一）种植土、弃土不得在道路路面直接堆放，应当铺垫隔离物；（二）栽植行道树，所挖树穴在四十八小时内不能栽植的，对树穴和栽种土采取覆盖、洒水等防尘措施；（三）对道路中心隔离带、分车带以及路边进行绿化，回填土边缘低于路缘石；（四）定期冲洗绿化带、行道树以及其他植物上附着的积尘；（五）法律、法规规定的其他措施。
清单义务适用
-/
def check_796a87682c36_16 : Rule := ⟨.duty, "城市园林绿化施工和养护作业应当采取下列扬尘污染防治措施：", ["种植土、弃土不得在道路路面直接堆放，应当铺垫隔离物", "栽植行道树，所挖树穴在四十八小时内不能栽植的，对树穴和栽种土采取覆盖、洒水等防尘措施", "对道路中心隔离带、分车带以及路边进行绿化，回填土边缘低于路缘石", "定期冲洗绿化带、行道树以及其他植物上附着的积尘", "法律、法规规定的其他措施"]⟩
theorem rule_796a87682c36_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_796a87682c36_16.items[k]? = some s) (a : eligible e s) :
    review check_796a87682c36_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_796a87682c36_16 e k s h a
example : tests check_796a87682c36_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement

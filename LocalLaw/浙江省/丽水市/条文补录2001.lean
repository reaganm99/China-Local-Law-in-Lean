import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《丽水市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a98d2460c97
原文节选
第四十九条（节选）　地方性法规草案的说明应当包括以下内容：（一）制定或者修改地方性法规的必要性、可行性和有关依据；（二）地方性法规草案的适用范围和主要内容；（三）起草过程中对重大分歧意见的协调处理情况；（四）其他应当说明的事项。
清单义务适用
-/
def check_e412f7978218_49 : Rule := ⟨.duty, "地方性法规草案的说明应当包括以下内容：", ["制定或者修改地方性法规的必要性、可行性和有关依据", "地方性法规草案的适用范围和主要内容", "起草过程中对重大分歧意见的协调处理情况", "其他应当说明的事项"]⟩
theorem rule_e412f7978218_49 (e : Evidence) (k : Nat) (s : String)
    (h : check_e412f7978218_49.items[k]? = some s) (a : eligible e s) :
    review check_e412f7978218_49 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e412f7978218_49 e k s h a
example : tests check_e412f7978218_49 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《丽水市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215bbbccc260a
原文节选
第十六条（节选）　个人办理养犬登记的，应当提供下列材料：（一）居民身份证和户口簿；（二）房产证明或者房屋租赁合同；（三）犬只正面彩色电子照片；（四）犬只狂犬病免疫证明；（五）因导盲、导听、扶助等需要饲养大型服务犬的，应当提供残疾人证和服务犬的相关专业训练证明或者服务证明。
清单义务适用
-/
def check_839a5fcdf7d8_16 : Rule := ⟨.duty, "个人办理养犬登记的，应当提供下列材料：", ["居民身份证和户口簿", "房产证明或者房屋租赁合同", "犬只正面彩色电子照片", "犬只狂犬病免疫证明", "因导盲、导听、扶助等需要饲养大型服务犬的，应当提供残疾人证和服务犬的相关专业训练证明或者服务证明"]⟩
theorem rule_839a5fcdf7d8_16 (e : Evidence) (k : Nat) (s : String)
    (h : check_839a5fcdf7d8_16.items[k]? = some s) (a : eligible e s) :
    review check_839a5fcdf7d8_16 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_839a5fcdf7d8_16 e k s h a
example : tests check_839a5fcdf7d8_16 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《丽水市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdaba5b804c14
原文节选
第十七条（节选）　电梯使用单位应当履行下列安全管理义务：（一）建立电梯安全管理制度、设备台账和安全技术档案；（二）制定电梯应急救援预案，定期组织应急救援演练；（三）在电梯显著位置张贴有效的特种设备使用标志、安全注意事项、警示标志、应急救援标识和维护保养信息；（四）对电梯使用情况进行日常巡查，保持电梯轿厢、机房、井道、底坑、层站等场所干净整洁、无渗漏水，保障电梯救援通道畅通，劝阻占用电梯相关公共空间的行为，确保电梯应急照明、紧急报警、运行监测等设施正常有效；（五）对电梯维护保养作业进行现场监督和确认，配合做好现场安全工作，并将确认资料存入电梯安全技术档案；（六）出现严重危及电梯安全运行的情形时，立即停止使用电梯，组织全面检查和修理，采取安全防护措施，公告停止使用的原因和时间；（七）组织电梯检验、检测，及时整改检验、检测中发现的问题；（八）防止电子广告显示屏等设施影响电梯安全运行，确保电梯装修不改变层门、轿厢结构和电梯安全性能；（九）物业服务人作为电梯使用单位的，在物业管理区域的显著位置及时公开电梯更新、改造、修理、使用物业专项维修资金等事项相关信息；（十）法律、法规规定的其他义务。
清单义务适用
-/
def check_3a127ea42977_17 : Rule := ⟨.duty, "电梯使用单位应当履行下列安全管理义务：", ["建立电梯安全管理制度、设备台账和安全技术档案", "制定电梯应急救援预案，定期组织应急救援演练", "在电梯显著位置张贴有效的特种设备使用标志、安全注意事项、警示标志、应急救援标识和维护保养信息", "对电梯使用情况进行日常巡查，保持电梯轿厢、机房、井道、底坑、层站等场所干净整洁、无渗漏水，保障电梯救援通道畅通，劝阻占用电梯相关公共空间的行为，确保电梯应急照明、紧急报警、运行监测等设施正常有效", "对电梯维护保养作业进行现场监督和确认，配合做好现场安全工作，并将确认资料存入电梯安全技术档案", "出现严重危及电梯安全运行的情形时，立即停止使用电梯，组织全面检查和修理，采取安全防护措施，公告停止使用的原因和时间", "组织电梯检验、检测，及时整改检验、检测中发现的问题", "防止电子广告显示屏等设施影响电梯安全运行，确保电梯装修不改变层门、轿厢结构和电梯安全性能", "物业服务人作为电梯使用单位的，在物业管理区域的显著位置及时公开电梯更新、改造、修理、使用物业专项维修资金等事项相关信息", "法律、法规规定的其他义务"]⟩
theorem rule_3a127ea42977_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_3a127ea42977_17.items[k]? = some s) (a : eligible e s) :
    review check_3a127ea42977_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_3a127ea42977_17 e k s h a
example : tests check_3a127ea42977_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《丽水市青田稻鱼共生系统保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194924bed9e24fb
原文节选
第十条（节选）　青田稻鱼共生系统保护利用专项规划应当包括以下内容：（一）主要特征、价值分析；（二）保护现状分析、评估；（三）保护利用的目标、内容；（四）遗产地保护范围和核心保护区及相应保护措施；（五）其他应当纳入规划的内容。
清单义务适用
-/
def check_5fe519a4b377_10 : Rule := ⟨.duty, "青田稻鱼共生系统保护利用专项规划应当包括以下内容：", ["主要特征、价值分析", "保护现状分析、评估", "保护利用的目标、内容", "遗产地保护范围和核心保护区及相应保护措施", "其他应当纳入规划的内容"]⟩
theorem rule_5fe519a4b377_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_5fe519a4b377_10.items[k]? = some s) (a : eligible e s) :
    review check_5fe519a4b377_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_5fe519a4b377_10 e k s h a
example : tests check_5fe519a4b377_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement

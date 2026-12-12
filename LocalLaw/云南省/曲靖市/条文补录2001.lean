import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《曲靖市万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b88f736b744e
原文节选
第八条（节选）　市人民政府应当履行以下职责：（一）领导和监督万峰湖保护工作，决定有关万峰湖保护的重大事项，组织编制、实施万峰湖生态保护与发展规划；（二）组织领导本区域生态保护补偿工作，落实国家生态保护补偿制度，建立健全万峰湖生态保护补偿协调工作机制，推动与黔西南州、百色市开展跨区域生态保护补偿工作；（三）法律、法规规定的其他职责。
清单义务适用
-/
def check_4495c8815c41_8 : Rule := ⟨.duty, "市人民政府应当履行以下职责：", ["领导和监督万峰湖保护工作，决定有关万峰湖保护的重大事项，组织编制、实施万峰湖生态保护与发展规划", "组织领导本区域生态保护补偿工作，落实国家生态保护补偿制度，建立健全万峰湖生态保护补偿协调工作机制，推动与黔西南州、百色市开展跨区域生态保护补偿工作", "法律、法规规定的其他职责"]⟩
theorem rule_4495c8815c41_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_4495c8815c41_8.items[k]? = some s) (a : eligible e s) :
    review check_4495c8815c41_8 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_4495c8815c41_8 e k s h a
example : tests check_4495c8815c41_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《曲靖市万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b88f736b744e
原文节选
第九条（节选）　万峰湖保护范围内县级人民政府应当履行以下职责：（一）落实万峰湖生态保护与发展规划；（二）落实万峰湖保护与管理的重大决策事项；（三）组织、协调、督促生态环境、水行政、农业农村、林业和草原、自然资源、交通运输等部门履行万峰湖保护与管理职责；（四）法律、法规规定的其他职责。
清单义务适用
-/
def check_4495c8815c41_9 : Rule := ⟨.duty, "万峰湖保护范围内县级人民政府应当履行以下职责：", ["落实万峰湖生态保护与发展规划", "落实万峰湖保护与管理的重大决策事项", "组织、协调、督促生态环境、水行政、农业农村、林业和草原、自然资源、交通运输等部门履行万峰湖保护与管理职责", "法律、法规规定的其他职责"]⟩
theorem rule_4495c8815c41_9 (e : Evidence) (k : Nat) (s : String)
    (h : check_4495c8815c41_9.items[k]? = some s) (a : eligible e s) :
    review check_4495c8815c41_9 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_4495c8815c41_9 e k s h a
example : tests check_4495c8815c41_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《曲靖市万峰湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b88f736b744e
原文节选
第十一条（节选）　万峰湖保护范围内乡（镇）人民政府应当履行以下职责：（一）协助开展万峰湖保护行政执法工作，配合查处有关违法行为；（二）组织或者协助开展辖区入湖河道、沟渠的管护和清理工作；（三）组织或者协助处理辖区污水、垃圾和其他废弃物；（四）组织或者协助对垂钓、搭棚、摆摊、烧烤、野炊、露营等活动进行监督和管理；（五）法律、法规规定的其他职责。
清单义务适用
-/
def check_4495c8815c41_11 : Rule := ⟨.duty, "万峰湖保护范围内乡（镇）人民政府应当履行以下职责：", ["协助开展万峰湖保护行政执法工作，配合查处有关违法行为", "组织或者协助开展辖区入湖河道、沟渠的管护和清理工作", "组织或者协助处理辖区污水、垃圾和其他废弃物", "组织或者协助对垂钓、搭棚、摆摊、烧烤、野炊、露营等活动进行监督和管理", "法律、法规规定的其他职责"]⟩
theorem rule_4495c8815c41_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_4495c8815c41_11.items[k]? = some s) (a : eligible e s) :
    review check_4495c8815c41_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_4495c8815c41_11 e k s h a
example : tests check_4495c8815c41_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《曲靖市河湖岸线保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f113196329e2
原文节选
第十三条（节选）　河湖岸线保护和利用规划应当明确以下内容：（一）保护利用的现状、需求；（二）保护利用的原则、目标和任务；（三）临水边界线、外缘边界线和河湖岸线保护区、保留区、控制利用区的具体范围；（四）保护管理措施；（五）其他应当纳入的内容。
清单义务适用
-/
def check_619024c77c1d_13 : Rule := ⟨.duty, "河湖岸线保护和利用规划应当明确以下内容：", ["保护利用的现状、需求", "保护利用的原则、目标和任务", "临水边界线、外缘边界线和河湖岸线保护区、保留区、控制利用区的具体范围", "保护管理措施", "其他应当纳入的内容"]⟩
theorem rule_619024c77c1d_13 (e : Evidence) (k : Nat) (s : String)
    (h : check_619024c77c1d_13.items[k]? = some s) (a : eligible e s) :
    review check_619024c77c1d_13 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_619024c77c1d_13 e k s h a
example : tests check_619024c77c1d_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement

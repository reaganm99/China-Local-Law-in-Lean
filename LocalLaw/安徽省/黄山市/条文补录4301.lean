import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《黄山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fcc8d1432c1
原文节选
第九条（节选）　个人申请养犬登记应当符合下列条件：（一）具有本市户籍或者持有本市居住证明;（二）具有完全民事行为能力；（三）具有固定住所。
逐项履行核对
-/
def check_1697c28ebab5_9 : Rule := ⟨.duty, "个人申请养犬登记应当符合下列条件：", ["具有本市户籍或者持有本市居住证明", "具有完全民事行为能力", "具有固定住所"]⟩
theorem rule_1697c28ebab5_9 (e : Evidence) (k : Nat) (s : String) (h : check_1697c28ebab5_9.items[k]? = some s) :
    (review check_1697c28ebab5_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1697c28ebab5_9 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_1697c28ebab5_9 e k s h, applicable check_1697c28ebab5_9 e k s h⟩
example : probes check_1697c28ebab5_9 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《黄山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fcc8d1432c1
原文节选
第十三条（节选）　互联网在线养犬管理平台应当记载下列信息：（一）养犬人的名称、住址或者饲养场所地址、联系方式;（二）犬只的免疫接种信息、出生时间、品种、主要体貌特征和照片；（三）养犬人因违法养犬受到行政处罚的记录；（四）养犬登记、延续、变更、注销等信息；（五）需要记载的其他信息。
逐项履行核对
-/
def check_1697c28ebab5_13 : Rule := ⟨.duty, "互联网在线养犬管理平台应当记载下列信息：", ["养犬人的名称、住址或者饲养场所地址、联系方式", "犬只的免疫接种信息、出生时间、品种、主要体貌特征和照片", "养犬人因违法养犬受到行政处罚的记录", "养犬登记、延续、变更、注销等信息", "需要记载的其他信息"]⟩
theorem rule_1697c28ebab5_13 (e : Evidence) (k : Nat) (s : String) (h : check_1697c28ebab5_13.items[k]? = some s) :
    (review check_1697c28ebab5_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_1697c28ebab5_13 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_1697c28ebab5_13 e k s h, applicable check_1697c28ebab5_13 e k s h⟩
example : probes check_1697c28ebab5_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

/- 《齐云山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a6cc4bf3a59
原文节选
第十二条（节选）　管委会应当加强管理，做好下列环境卫生工作：（一）污水处理达标排放；（二）垃圾及时清运、处置；（三）餐饮服务经营者应当安装和使用与其经营规模相匹配的油烟、废气和异味等污染防治处理设施；（四）其他环境卫生工作。
逐项履行核对
-/
def check_cd4986b2bce7_12 : Rule := ⟨.duty, "管委会应当加强管理，做好下列环境卫生工作：", ["污水处理达标排放", "垃圾及时清运、处置", "餐饮服务经营者应当安装和使用与其经营规模相匹配的油烟、废气和异味等污染防治处理设施", "其他环境卫生工作"]⟩
theorem rule_cd4986b2bce7_12 (e : Evidence) (k : Nat) (s : String) (h : check_cd4986b2bce7_12.items[k]? = some s) :
    (review check_cd4986b2bce7_12 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_cd4986b2bce7_12 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_cd4986b2bce7_12 e k s h, applicable check_cd4986b2bce7_12 e k s h⟩
example : probes check_cd4986b2bce7_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement

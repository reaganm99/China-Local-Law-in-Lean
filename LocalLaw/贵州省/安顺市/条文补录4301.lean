import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《安顺市村寨规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017848672182677b
原文节选
第二十三条（节选）　村寨建设，禁止下列行为：（一）改变村寨规划区内的土地用途；（二）在村寨建设规划区外建设房屋或者构筑物;（三）损毁或者占用公共设施、公用水体、山体;（四）未获得农村宅基地批准或者未按照批准面积、层高、楼高和四至等要求使用宅基地；（五）未取得乡村建设规划许可证或者未按照乡村建设规划许可范围施工;（六）法律、法规规定的其他行为。
逐项禁令核对
-/
def check_e20c5a812fd7_23 : Rule := ⟨.prohibition, "村寨建设，禁止下列行为：", ["改变村寨规划区内的土地用途", "在村寨建设规划区外建设房屋或者构筑物", "损毁或者占用公共设施、公用水体、山体", "未获得农村宅基地批准或者未按照批准面积、层高、楼高和四至等要求使用宅基地", "未取得乡村建设规划许可证或者未按照乡村建设规划许可范围施工", "法律、法规规定的其他行为"]⟩
theorem rule_e20c5a812fd7_23 (e : Evidence) (k : Nat) (s : String) (h : check_e20c5a812fd7_23.items[k]? = some s) :
    (review check_e20c5a812fd7_23 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e20c5a812fd7_23 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_e20c5a812fd7_23 e k s h, applicable check_e20c5a812fd7_23 e k s h⟩
example : probes check_e20c5a812fd7_23 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《安顺市黄果树旅游景区建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b87c46f3769a5
原文节选
第十三条（节选）　县级以上人民政府旅游主管部门应当组织编制旅游资源保护方案，重点保护下列旅游资源：（一）黄果树瀑布群、关岭冰臼群、白水河、坝陵河、黄龙湖、郎宫温泉等水体；（二）黄果树水帘洞、龙宫溶洞、奇峰异石；（三）植被、湿地、野生动物；（四）布依八寨、红崖天书、铜鼓十二调等文物古迹、人文景观和非物质文化遗产；（五）其它应当予以保护的资源。
逐项履行核对
-/
def check_e8b59fe22a8a_13 : Rule := ⟨.duty, "县级以上人民政府旅游主管部门应当组织编制旅游资源保护方案，重点保护下列旅游资源：", ["黄果树瀑布群、关岭冰臼群、白水河、坝陵河、黄龙湖、郎宫温泉等水体", "黄果树水帘洞、龙宫溶洞、奇峰异石", "植被、湿地、野生动物", "布依八寨、红崖天书、铜鼓十二调等文物古迹、人文景观和非物质文化遗产", "其它应当予以保护的资源"]⟩
theorem rule_e8b59fe22a8a_13 (e : Evidence) (k : Nat) (s : String) (h : check_e8b59fe22a8a_13.items[k]? = some s) :
    (review check_e8b59fe22a8a_13 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_e8b59fe22a8a_13 e (k+1) = resolve .duty (e.acted s)) :=
  ⟨exception_iff check_e8b59fe22a8a_13 e k s h, applicable check_e8b59fe22a8a_13 e k s h⟩
example : probes check_e8b59fe22a8a_13 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside,
     .pending, .met, .invalidIndex] := by rfl

end LocalLaw.Supplement

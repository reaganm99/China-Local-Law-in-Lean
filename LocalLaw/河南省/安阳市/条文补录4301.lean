import LocalLaw.NumberedItems

/- 按原文序号逐项核对，编号从一开始。先确认条首限定、该项适用事实和例外，
再按条首的规范方向取证。权利、许可、职权和职责分工均不据此推断已实际行使或履行。
条首、各项内部的条件、其他主体的要求和后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues
open LocalLaw.NumberedItems

/- 《安阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016913d21de30ee5
原文节选
第三十条（节选）　禁止下列损害城市园林绿化的行为：（一）攀折花木、掘取树根、剥取树皮、擅自采摘花果枝叶；（二）依树搭建或者在树木及绿化设施上拴挂、钉刻、晾晒衣物、涂抹、粘贴宣传品；（三）在花坛、绿地内堆放物品、倾倒垃圾；（四）在绿地内取土、挖石、填埋物品；（五）硬化树穴、树池或者向树穴、树池内倾倒妨害植物正常生长的物质；（六）在绿地内停放车辆、露营等踩踏毁损绿地；（七）在绿地内种植蔬菜等农作物或者饲养家禽家畜；（八）擅自在绿地内设置营业摊点、广告设施；（九）乱倒乱堆建筑渣土;（十）损毁园林绿化设施;（十一）其他损害绿化及其设施的行为。
逐项禁令核对
-/
def check_8fc54c951ed8_30 : Rule := ⟨.prohibition, "禁止下列损害城市园林绿化的行为：", ["攀折花木、掘取树根、剥取树皮、擅自采摘花果枝叶", "依树搭建或者在树木及绿化设施上拴挂、钉刻、晾晒衣物、涂抹、粘贴宣传品", "在花坛、绿地内堆放物品、倾倒垃圾", "在绿地内取土、挖石、填埋物品", "硬化树穴、树池或者向树穴、树池内倾倒妨害植物正常生长的物质", "在绿地内停放车辆、露营等踩踏毁损绿地", "在绿地内种植蔬菜等农作物或者饲养家禽家畜", "擅自在绿地内设置营业摊点、广告设施", "乱倒乱堆建筑渣土", "损毁园林绿化设施", "其他损害绿化及其设施的行为"]⟩
theorem rule_8fc54c951ed8_30 (e : Evidence) (k : Nat) (s : String) (h : check_8fc54c951ed8_30.items[k]? = some s) :
    (review check_8fc54c951ed8_30 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_8fc54c951ed8_30 e (k+1) = resolve .prohibition (e.acted s)) :=
  ⟨exception_iff check_8fc54c951ed8_30 e k s h, applicable check_8fc54c951ed8_30 e k s h⟩
example : probes check_8fc54c951ed8_30 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside,
     .pending, .prohibitedAct, .invalidIndex] := by rfl

/- 《安阳市小型生产经营场所消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190b3e647342087
原文节选
第九条（节选）　小型生产经营场所的法定代表人、主要负责人、经营者、实际控制人是消防安全责任人，履行下列消防安全职责：（一）贯彻执行消防法律法规，保障场所消防安全符合规定，掌握消防安全情况，向社会作出消防安全承诺；（二）统筹安排消防工作与经营、管理等活动；（三）组织防火检查，督促落实火灾隐患整改，及时处理涉及消防安全的重大问题；（四）组织制定符合本场所实际的灭火和应急疏散预案，并实施演练；（五）加强消防安全知识宣传，进行消防安全提示；（六）法律、法规规定的其他消防安全职责。
逐项分工核对
-/
def check_ed58b16a7439_9 : Rule := ⟨.responsibility, "小型生产经营场所的法定代表人、主要负责人、经营者、实际控制人是消防安全责任人，履行下列消防安全职责：", ["贯彻执行消防法律法规，保障场所消防安全符合规定，掌握消防安全情况，向社会作出消防安全承诺", "统筹安排消防工作与经营、管理等活动", "组织防火检查，督促落实火灾隐患整改，及时处理涉及消防安全的重大问题", "组织制定符合本场所实际的灭火和应急疏散预案，并实施演练", "加强消防安全知识宣传，进行消防安全提示", "法律、法规规定的其他消防安全职责"]⟩
theorem rule_ed58b16a7439_9 (e : Evidence) (k : Nat) (s : String) (h : check_ed58b16a7439_9.items[k]? = some s) :
    (review check_ed58b16a7439_9 e (k+1) = .excepted ↔
      e.scope = .yes ∧ e.applies s = .yes ∧ e.exceptionApplies s = .yes) ∧
    (eligible e s → review check_ed58b16a7439_9 e (k+1) = resolve .responsibility (e.acted s)) :=
  ⟨exception_iff check_ed58b16a7439_9 e k s h, applicable check_ed58b16a7439_9 e k s h⟩
example : probes check_ed58b16a7439_9 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside,
     .pending, .assignedResponsibility, .invalidIndex] := by rfl

end LocalLaw.Supplement

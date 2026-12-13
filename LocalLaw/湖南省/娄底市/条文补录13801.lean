import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《娄底市湄江风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1f31648dc3f48
原文节选
第十九条（节选）　湄江风景名胜区管理机构应当会同地质遗迹保护主管部门做好十二拐峡谷、湄峰湖、揽月古道崩塌遗迹、天生桥、仙人洞、一石八景石林、香炉山峰林、天弹待发危岩景观、长寿瀑、十里画廊崖壁、三道岩门崖壁、塞海湖、塞海崖壁、恐龙山崖壁、蝙蝠崖、石炭系与二叠系分界面剖面、龙泉峡峡谷、飞龙瀑、龙泉峡溪流跌水、龙泉线瀑、莲花涌泉、观音崖、藏君洞等重要地质遗迹的调查、监测、建档等保护工作。
适用语境与履行义务
-/
def check_b65071f4cc50_19 : Rule :=
  ⟨"湄江风景名胜区管理机构", "湄江风景名胜区管理机构", "", "会同地质遗迹保护主管部门做好十二拐峡谷、湄峰湖、揽月古道崩塌遗迹、天生桥、仙人洞、一石八景石林、香炉山峰林、天弹待发危岩景观、长寿瀑、十里画廊崖壁、三道岩门崖壁、塞海湖、塞海崖壁、恐龙山崖壁、蝙蝠崖、石炭系与二叠系分界面剖面、龙泉峡峡谷、飞龙瀑、龙泉峡溪流跌水、龙泉线瀑、莲花涌泉、观音崖、藏君洞等重要地质遗迹的调查、监测、建档等保护工作", .duty⟩
theorem rule_b65071f4cc50_19 (e : Evidence) :
    review check_b65071f4cc50_19 e = outcome check_b65071f4cc50_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_b65071f4cc50_19.context = .yes ∧ e.party check_b65071f4cc50_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b65071f4cc50_19.action = .yes ∧ qualification check_b65071f4cc50_19 e = .yes :=
  review_iff check_b65071f4cc50_19 e
example : tests check_b65071f4cc50_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

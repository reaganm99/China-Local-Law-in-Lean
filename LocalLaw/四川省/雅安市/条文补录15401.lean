import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《雅安市农村生活垃圾分类处理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570360aa4b8a
原文节选
第八条（节选）　农村生活垃圾分为以下四类：（一）可回收物，指可循环使用或者再生利用的废弃物；（二）有害垃圾，指列入《国家危险废物名录》的对人体健康、生态环境造成直接危害或者潜在危害的生活废弃物；（三）易腐烂垃圾，指家庭生活和生活性服务业等产生的可生物降解的有机废弃物，包括家庭生活产生的餐厨垃圾、集中供餐单位产生的餐厨垃圾、农产品经营场所产生的有机垃圾；（四）其他垃圾，除前三项规定以外的生活废弃物。
连续编号分项核对·列举事项的分项归属
-/
def check_e2921eecb814_8 : Rule :=
  ⟨"农村生活垃圾分为以下四类：", .candidate, ["可回收物，指可循环使用或者再生利用的废弃物", "有害垃圾，指列入《国家危险废物名录》的对人体健康、生态环境造成直接危害或者潜在危害的生活废弃物", "易腐烂垃圾，指家庭生活和生活性服务业等产生的可生物降解的有机废弃物，包括家庭生活产生的餐厨垃圾、集中供餐单位产生的餐厨垃圾、农产品经营场所产生的有机垃圾", "其他垃圾，除前三项规定以外的生活废弃物"]⟩
theorem rule_e2921eecb814_8 (e : Evidence) :
    confirmed check_e2921eecb814_8 e = true ↔ e.sameCase = true ∧ e.common check_e2921eecb814_8.head = .yes ∧
      (∃ s ∈ check_e2921eecb814_8.items, matched check_e2921eecb814_8 e s = true) ∧
      (requiresAll check_e2921eecb814_8.mode = true → ∀ s ∈ check_e2921eecb814_8.items, accounted check_e2921eecb814_8 e s = true) :=
  confirmed_iff check_e2921eecb814_8 e
set_option maxRecDepth 4096 in
example : tests check_e2921eecb814_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《雅安市村级河（湖）长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01dca9d95393
原文节选
第十二条（节选）　村级河（湖）长巡查并如实记载下列事项：（一）在河道管理范围及禁养区、河岸控制区内建设施工情况；（二）在河道管理范围内采砂、栽种植物、堆放物品和渔业养殖及捕捞等情况；（三）河道岸线及水体的环境卫生状况；（四）涉及水环境保护的防护设施、地理界标、警示标志、公示牌、拦污坝、导流渠、排污口等基础设施的损毁、涂改或者移动等情况；（五）水电站最小下泄流量泄放情况；（六）入河排污口增减及排污量变化和其他入河排污情况；（七）涉及水环境保护的其他事项。
连续编号分项核对·列举事项的分项归属
-/
def check_8ed7f38ad01a_12 : Rule :=
  ⟨"村级河（湖）长巡查并如实记载下列事项：", .candidate, ["在河道管理范围及禁养区、河岸控制区内建设施工情况", "在河道管理范围内采砂、栽种植物、堆放物品和渔业养殖及捕捞等情况", "河道岸线及水体的环境卫生状况", "涉及水环境保护的防护设施、地理界标、警示标志、公示牌、拦污坝、导流渠、排污口等基础设施的损毁、涂改或者移动等情况", "水电站最小下泄流量泄放情况", "入河排污口增减及排污量变化和其他入河排污情况", "涉及水环境保护的其他事项"]⟩
theorem rule_8ed7f38ad01a_12 (e : Evidence) :
    confirmed check_8ed7f38ad01a_12 e = true ↔ e.sameCase = true ∧ e.common check_8ed7f38ad01a_12.head = .yes ∧
      (∃ s ∈ check_8ed7f38ad01a_12.items, matched check_8ed7f38ad01a_12 e s = true) ∧
      (requiresAll check_8ed7f38ad01a_12.mode = true → ∀ s ∈ check_8ed7f38ad01a_12.items, accounted check_8ed7f38ad01a_12 e s = true) :=
  confirmed_iff check_8ed7f38ad01a_12 e
set_option maxRecDepth 4096 in
example : tests check_8ed7f38ad01a_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement

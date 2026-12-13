import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《牡丹江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143908c4511f4
原文节选
第十四条（节选）　在公共环境卫生方面，持续治理下列不文明行为：（一）在禁烟场所吸烟；（二）随地吐痰、便溺，乱扔废弃物，不按规定倾倒垃圾；（三）饲养人不即时清除宠物在公共场所的便溺；（四）损坏城市绿地、树木花草和绿化设施；（五）擅自占用、损毁、迁移、拆除环境卫生设施；（六）在建筑物、构筑物、市政设施及地面上乱喷涂、乱刻画、乱张贴；（七）擅自占道摆摊设点、堆放物料等。
列举事项的分项归属
-/
def check_dddb7f1c173c_14 : Rule :=
  ⟨"在公共环境卫生方面，持续治理下列不文明行为：", .candidate, ["在禁烟场所吸烟", "随地吐痰、便溺，乱扔废弃物，不按规定倾倒垃圾", "饲养人不即时清除宠物在公共场所的便溺", "损坏城市绿地、树木花草和绿化设施", "擅自占用、损毁、迁移、拆除环境卫生设施", "在建筑物、构筑物、市政设施及地面上乱喷涂、乱刻画、乱张贴", "擅自占道摆摊设点、堆放物料等"]⟩
theorem rule_dddb7f1c173c_14 (e : Evidence) :
    confirmed check_dddb7f1c173c_14 e = true ↔ e.sameCase = true ∧ e.common check_dddb7f1c173c_14.head = .yes ∧
      (∃ s ∈ check_dddb7f1c173c_14.items, matched check_dddb7f1c173c_14 e s = true) ∧
      (requiresAll check_dddb7f1c173c_14.mode = true → ∀ s ∈ check_dddb7f1c173c_14.items, accounted check_dddb7f1c173c_14 e s = true) :=
  confirmed_iff check_dddb7f1c173c_14 e
set_option maxRecDepth 4096 in
example : tests check_dddb7f1c173c_14 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《牡丹江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143908c4511f4
原文节选
第十六条（节选）　在交通秩序方面，持续治理下列不文明行为：（一）驾驶机动车乱穿插、乱鸣笛、不礼让行人、违规停放；（二）驾驶非机动车违反规定在机动车道行驶、逆行、闯红灯、乱穿道路、违规停放；（三）从车辆中向外抛洒物品；（四）行人闯红灯、乱穿道路、翻越交通护栏；（五）擅自设置地桩、地锁、交通锥或者其他障碍物占用公共停车泊位。
列举事项的分项归属
-/
def check_dddb7f1c173c_16 : Rule :=
  ⟨"在交通秩序方面，持续治理下列不文明行为：", .candidate, ["驾驶机动车乱穿插、乱鸣笛、不礼让行人、违规停放", "驾驶非机动车违反规定在机动车道行驶、逆行、闯红灯、乱穿道路、违规停放", "从车辆中向外抛洒物品", "行人闯红灯、乱穿道路、翻越交通护栏", "擅自设置地桩、地锁、交通锥或者其他障碍物占用公共停车泊位"]⟩
theorem rule_dddb7f1c173c_16 (e : Evidence) :
    confirmed check_dddb7f1c173c_16 e = true ↔ e.sameCase = true ∧ e.common check_dddb7f1c173c_16.head = .yes ∧
      (∃ s ∈ check_dddb7f1c173c_16.items, matched check_dddb7f1c173c_16 e s = true) ∧
      (requiresAll check_dddb7f1c173c_16.mode = true → ∀ s ∈ check_dddb7f1c173c_16.items, accounted check_dddb7f1c173c_16 e s = true) :=
  confirmed_iff check_dddb7f1c173c_16 e
set_option maxRecDepth 4096 in
example : tests check_dddb7f1c173c_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《牡丹江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143908c4511f4
原文节选
第十八条（节选）　在旅游方面，持续治理下列不文明行为：（一）刻划、涂污或者以其他方式损坏文物古迹、景物和旅游设施；（二）破坏风景名胜区景观、植被、地形地貌；（三）参观英雄烈士纪念设施、红色文化展馆时不遵守相关制度和礼仪规范。
列举事项的分项归属
-/
def check_dddb7f1c173c_18 : Rule :=
  ⟨"在旅游方面，持续治理下列不文明行为：", .candidate, ["刻划、涂污或者以其他方式损坏文物古迹、景物和旅游设施", "破坏风景名胜区景观、植被、地形地貌", "参观英雄烈士纪念设施、红色文化展馆时不遵守相关制度和礼仪规范"]⟩
theorem rule_dddb7f1c173c_18 (e : Evidence) :
    confirmed check_dddb7f1c173c_18 e = true ↔ e.sameCase = true ∧ e.common check_dddb7f1c173c_18.head = .yes ∧
      (∃ s ∈ check_dddb7f1c173c_18.items, matched check_dddb7f1c173c_18 e s = true) ∧
      (requiresAll check_dddb7f1c173c_18.mode = true → ∀ s ∈ check_dddb7f1c173c_18.items, accounted check_dddb7f1c173c_18 e s = true) :=
  confirmed_iff check_dddb7f1c173c_18 e
set_option maxRecDepth 4096 in
example : tests check_dddb7f1c173c_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《牡丹江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143908c4511f4
原文节选
第十九条（节选）　在网络使用方面，持续治理下列不文明行为：（一）编造、发布和传播虚假、低俗、封建迷信等不良信息；（二）擅自泄露他人信息和隐私；（三）以发帖、跟帖、转发、评论等方式侮辱、诽谤他人。
列举事项的分项归属
-/
def check_dddb7f1c173c_19 : Rule :=
  ⟨"在网络使用方面，持续治理下列不文明行为：", .candidate, ["编造、发布和传播虚假、低俗、封建迷信等不良信息", "擅自泄露他人信息和隐私", "以发帖、跟帖、转发、评论等方式侮辱、诽谤他人"]⟩
theorem rule_dddb7f1c173c_19 (e : Evidence) :
    confirmed check_dddb7f1c173c_19 e = true ↔ e.sameCase = true ∧ e.common check_dddb7f1c173c_19.head = .yes ∧
      (∃ s ∈ check_dddb7f1c173c_19.items, matched check_dddb7f1c173c_19 e s = true) ∧
      (requiresAll check_dddb7f1c173c_19.mode = true → ∀ s ∈ check_dddb7f1c173c_19.items, accounted check_dddb7f1c173c_19 e s = true) :=
  confirmed_iff check_dddb7f1c173c_19 e
set_option maxRecDepth 4096 in
example : tests check_dddb7f1c173c_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement

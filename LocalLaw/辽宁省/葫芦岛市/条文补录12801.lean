import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《葫芦岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3f9124b
原文节选
第二十二条（节选）　在公共环境卫生方面，重点治理下列行为：（一）随地吐痰、随处便溺；（二）乱丢烟头、口香糖、包装盒（袋）等废弃物，乱倒污水；（三）在公共建筑物、公共设施等处乱写、乱画和张贴、喷涂小广告；（四）在城市道路、广场、公园、居民区等公共场所焚烧丧葬祭奠物品。
列举事项的分项归属
-/
def check_23b6aaa64ac6_22 : Rule :=
  ⟨"在公共环境卫生方面，重点治理下列行为：", .candidate, ["随地吐痰、随处便溺", "乱丢烟头、口香糖、包装盒（袋）等废弃物，乱倒污水", "在公共建筑物、公共设施等处乱写、乱画和张贴、喷涂小广告", "在城市道路、广场、公园、居民区等公共场所焚烧丧葬祭奠物品"]⟩
theorem rule_23b6aaa64ac6_22 (e : Evidence) :
    confirmed check_23b6aaa64ac6_22 e = true ↔ e.sameCase = true ∧ e.common check_23b6aaa64ac6_22.head = .yes ∧
      (∃ s ∈ check_23b6aaa64ac6_22.items, matched check_23b6aaa64ac6_22 e s = true) ∧
      (requiresAll check_23b6aaa64ac6_22.mode = true → ∀ s ∈ check_23b6aaa64ac6_22.items, accounted check_23b6aaa64ac6_22 e s = true) :=
  confirmed_iff check_23b6aaa64ac6_22 e
set_option maxRecDepth 4096 in
example : tests check_23b6aaa64ac6_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《葫芦岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3f9124b
原文节选
第二十五条（节选）　在文明出行方面，重点治理下列行为：（一）驾驶机动车违反规定超车、变道、穿插和使用通讯工具，行经人行横道不礼让行人；（二）驾驶机动车乱鸣笛，夜间不规范使用远光灯；（三）驾驶非机动车不按照交通信号通行、逆向行驶；（四）行人闯红灯、乱穿马路、翻越交通护栏；（五）从车辆中向外抛撒物品。
列举事项的分项归属
-/
def check_23b6aaa64ac6_25 : Rule :=
  ⟨"在文明出行方面，重点治理下列行为：", .candidate, ["驾驶机动车违反规定超车、变道、穿插和使用通讯工具，行经人行横道不礼让行人", "驾驶机动车乱鸣笛，夜间不规范使用远光灯", "驾驶非机动车不按照交通信号通行、逆向行驶", "行人闯红灯、乱穿马路、翻越交通护栏", "从车辆中向外抛撒物品"]⟩
theorem rule_23b6aaa64ac6_25 (e : Evidence) :
    confirmed check_23b6aaa64ac6_25 e = true ↔ e.sameCase = true ∧ e.common check_23b6aaa64ac6_25.head = .yes ∧
      (∃ s ∈ check_23b6aaa64ac6_25.items, matched check_23b6aaa64ac6_25 e s = true) ∧
      (requiresAll check_23b6aaa64ac6_25.mode = true → ∀ s ∈ check_23b6aaa64ac6_25.items, accounted check_23b6aaa64ac6_25 e s = true) :=
  confirmed_iff check_23b6aaa64ac6_25 e
set_option maxRecDepth 4096 in
example : tests check_23b6aaa64ac6_25 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《葫芦岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0d860d3f9124b
原文节选
第二十六条（节选）　在文明饲养宠物方面，重点治理下列行为：（一）违反规定饲养烈性犬、大型犬；（二）携犬出户不按照规定束犬链；（三）不及时清理所携宠物在户外产生的粪便。
列举事项的分项归属
-/
def check_23b6aaa64ac6_26 : Rule :=
  ⟨"在文明饲养宠物方面，重点治理下列行为：", .candidate, ["违反规定饲养烈性犬、大型犬", "携犬出户不按照规定束犬链", "不及时清理所携宠物在户外产生的粪便"]⟩
theorem rule_23b6aaa64ac6_26 (e : Evidence) :
    confirmed check_23b6aaa64ac6_26 e = true ↔ e.sameCase = true ∧ e.common check_23b6aaa64ac6_26.head = .yes ∧
      (∃ s ∈ check_23b6aaa64ac6_26.items, matched check_23b6aaa64ac6_26 e s = true) ∧
      (requiresAll check_23b6aaa64ac6_26.mode = true → ∀ s ∈ check_23b6aaa64ac6_26.items, accounted check_23b6aaa64ac6_26 e s = true) :=
  confirmed_iff check_23b6aaa64ac6_26 e
set_option maxRecDepth 4096 in
example : tests check_23b6aaa64ac6_26 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement

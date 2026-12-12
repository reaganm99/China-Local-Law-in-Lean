import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《株洲市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97aac3c04c8
原文节选
第十二条（节选）　犬吠扰民的，养犬人或者犬只管理人应当采取有效措施制止犬吠，不得干扰他人正常生活。
条件下的义务与禁止
-/
def check_e46247ea50f9_12 : Branch := ⟨.db, "犬吠扰民的", "养犬人或者犬只管理人", "采取有效措施制止犬吠", "干扰他人正常生活"⟩
theorem rule_e46247ea50f9_12 (e) :
    evaluate check_e46247ea50f9_12 e = .opposed ↔ Violated check_e46247ea50f9_12 e :=
  conflict_iff _ _
example : tests check_e46247ea50f9_12 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文节选
第二十五条（节选）　任何单位和个人不得擅自在城市道路、公共场所和其他公共区域设置停车场、施划停车位，不得设置地锁等妨碍通行或者停车的设施。
两项禁止
-/
def check_28ac0bec9152_25 : Branch := ⟨.bb, "", "任何单位和个人", "擅自在城市道路、公共场所和其他公共区域设置停车场、施划停车位", "设置地锁等妨碍通行或者停车的设施"⟩
theorem rule_28ac0bec9152_25 (e) :
    evaluate check_28ac0bec9152_25 e = .opposed ↔ Violated check_28ac0bec9152_25 e :=
  conflict_iff _ _
example : tests check_28ac0bec9152_25 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《株洲市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa3246850f7
原文节选
第二十七条（节选）　对尚未使用的，供水、供电、供气、通信等相关单位不得办理供应或者接入手续。
分句条件禁止
-/
def check_28ac0bec9152_27 : Branch := ⟨.b, "对尚未使用的", "供水、供电、供气、通信等相关单位", "办理供应或者接入手续", ""⟩
theorem rule_28ac0bec9152_27 (e) :
    evaluate check_28ac0bec9152_27 e = .opposed ↔ Violated check_28ac0bec9152_27 e :=
  conflict_iff _ _
example : tests check_28ac0bec9152_27 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《株洲市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855afd01998f92734d1678
原文节选
第十一条（节选）　海绵城市设施未经验收或者验收不合格的，不得交付使用；
分句条件禁止
-/
def check_7d8ce92a3769_11 : Branch := ⟨.b, "海绵城市设施未经验收或者验收不合格的", "", "交付使用", ""⟩
theorem rule_7d8ce92a3769_11 (e) :
    evaluate check_7d8ce92a3769_11 e = .opposed ↔ Violated check_7d8ce92a3769_11 e :=
  conflict_iff _ _
example : tests check_7d8ce92a3769_11 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《株洲市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855afd01998f92734d1678
原文节选
第十三条（节选）　现有污水处理厂暂未实行厂网一体化、专业化运行维护的，应当逐步实行。
分句条件义务
-/
def check_7d8ce92a3769_13 : Branch := ⟨.d, "现有污水处理厂暂未实行厂网一体化、专业化运行维护的", "", "逐步实行", ""⟩
theorem rule_7d8ce92a3769_13 (e) :
    evaluate check_7d8ce92a3769_13 e = .opposed ↔ Violated check_7d8ce92a3769_13 e :=
  conflict_iff _ _
example : tests check_7d8ce92a3769_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《株洲市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855afd01998f92734d1678
原文节选
第十四条（节选）　工程建设完成后，应当及时恢复海绵城市设施并承担相关费用；
分句条件义务
-/
def check_7d8ce92a3769_14 : Branch := ⟨.d, "工程建设完成后", "", "及时恢复海绵城市设施并承担相关费用", ""⟩
theorem rule_7d8ce92a3769_14 (e) :
    evaluate check_7d8ce92a3769_14 e = .opposed ↔ Violated check_7d8ce92a3769_14 e :=
  conflict_iff _ _
example : tests check_7d8ce92a3769_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《株洲市电力设施保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d67188170650e
原文节选
第十五条（节选）　公告前已有的植物需要修剪或者砍伐的，电力建设单位应当给予一次性补偿，并依法办理相关手续。
条件下的两项义务
-/
def check_c4140f9d5dbf_15 : Branch := ⟨.dd, "公告前已有的植物需要修剪或者砍伐的", "电力建设单位", "给予一次性补偿", "依法办理相关手续"⟩
theorem rule_c4140f9d5dbf_15 (e) :
    evaluate check_c4140f9d5dbf_15 e = .opposed ↔ Violated check_c4140f9d5dbf_15 e :=
  conflict_iff _ _
example : tests check_c4140f9d5dbf_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement

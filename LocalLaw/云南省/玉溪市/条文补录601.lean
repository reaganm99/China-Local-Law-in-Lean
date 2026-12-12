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

/- 《玉溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dc15b7270261f
原文节选
第三十二条（节选）　不听劝阻或者制止无效的，应当及时报告有关行政执法部门。
分句条件义务
-/
def check_ebc49b155cab_32 : Branch := ⟨.d, "不听劝阻或者制止无效的", "", "及时报告有关行政执法部门", ""⟩
theorem rule_ebc49b155cab_32 (e) :
    evaluate check_ebc49b155cab_32 e = .opposed ↔ Violated check_ebc49b155cab_32 e :=
  conflict_iff _ _
example : tests check_ebc49b155cab_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《玉溪市森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634e4236fd43b6
原文节选
第二十条（节选）　任何单位和个人不得破坏和侵占森林防火通道、防火隔离带、宣传标志、瞭望台、检查站、蓄水输水、视频监控、通讯等设施设备，不得干扰森林防火专用电台频率的正常使用。
两项禁止
-/
def check_0fb1064fbee3_20 : Branch := ⟨.bb, "", "任何单位和个人", "破坏和侵占森林防火通道、防火隔离带、宣传标志、瞭望台、检查站、蓄水输水、视频监控、通讯等设施设备", "干扰森林防火专用电台频率的正常使用"⟩
theorem rule_0fb1064fbee3_20 (e) :
    evaluate check_0fb1064fbee3_20 e = .opposed ↔ Violated check_0fb1064fbee3_20 e :=
  conflict_iff _ _
example : tests check_0fb1064fbee3_20 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《玉溪市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13417aaff0f8c
原文节选
第二十一条（节选）　现有的集中式饮用水水源不符合国家有关标准要求、不能保障供水安全的，市、有关县（市、区）人民政府应当采取措施确保饮用水供水安全，并限期治理。
条件下的两项义务
-/
def check_db6e3f0fe175_21 : Branch := ⟨.dd, "现有的集中式饮用水水源不符合国家有关标准要求、不能保障供水安全的", "市、有关县（市、区）人民政府", "采取措施确保饮用水供水安全", "限期治理"⟩
theorem rule_db6e3f0fe175_21 (e) :
    evaluate check_db6e3f0fe175_21 e = .opposed ↔ Violated check_db6e3f0fe175_21 e :=
  conflict_iff _ _
example : tests check_db6e3f0fe175_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement

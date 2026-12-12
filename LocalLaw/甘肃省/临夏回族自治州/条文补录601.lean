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

/- 《甘肃省临夏回族自治州物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
原文节选
第三十九条（节选）　物业服务人不得采取停止供电、供水、供热、供气等方式催交物业费，也不得采取限制或者变相限制业主进出小区、入户、使用电梯以及车辆进出车位等方式催交物业费。
两项禁止
-/
def check_964f80f2700f_39 : Branch := ⟨.bb, "", "物业服务人", "采取停止供电、供水、供热、供气等方式催交物业费", "采取限制或者变相限制业主进出小区、入户、使用电梯以及车辆进出车位等方式催交物业费"⟩
theorem rule_964f80f2700f_39 (e) :
    evaluate check_964f80f2700f_39 e = .opposed ↔ Violated check_964f80f2700f_39 e :=
  conflict_iff _ _
example : tests check_964f80f2700f_39 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《甘肃省临夏回族自治州物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
原文节选
第四十三条（节选）　专业经营单位不得强制物业服务人代收有关费用，不得因物业服务人拒绝代收而停止提供服务。
两项禁止
-/
def check_964f80f2700f_43 : Branch := ⟨.bb, "", "专业经营单位", "强制物业服务人代收有关费用", "因物业服务人拒绝代收而停止提供服务"⟩
theorem rule_964f80f2700f_43 (e) :
    evaluate check_964f80f2700f_43 e = .opposed ↔ Violated check_964f80f2700f_43 e :=
  conflict_iff _ _
example : tests check_964f80f2700f_43 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement

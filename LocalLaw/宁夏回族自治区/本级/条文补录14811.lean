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

/- 《宁夏回族自治区行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e07ae61c38
原文节选
第二十一条（节选）　行政执法主体依法作出责令停产停业、吊销许可证或者营业执照、较大数额的罚款、没收较大数额的违法所得或者非法财物等重大行政处罚决定的，应当在作出决定之日起十五日内将处罚决定书和必要的说明材料抄报本级人民政府司法行政部门和上一级行政主管部门备案。
分句条件义务
-/
def check_59a581020a34_21 : Branch := ⟨.d, "行政执法主体依法作出责令停产停业、吊销许可证或者营业执照、较大数额的罚款、没收较大数额的违法所得或者非法财物等重大行政处罚决定的", "", "在作出决定之日起十五日内将处罚决定书和必要的说明材料抄报本级人民政府司法行政部门和上一级行政主管部门备案", ""⟩
theorem rule_59a581020a34_21 (e) :
    evaluate check_59a581020a34_21 e = .opposed ↔ Violated check_59a581020a34_21 e :=
  conflict_iff _ _
example : tests check_59a581020a34_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《宁夏回族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873359b312c
原文节选
第十条（节选）　未成年人的父母或者其他监护人有监护能力但不履行监护职责的，乡镇人民政府、街道办事处、居民委员会和村民委员会应当对其进行批评教育，责令其履行监护职责。
分句条件义务
-/
def check_73080d1649fa_10 : Branch := ⟨.d, "未成年人的父母或者其他监护人有监护能力但不履行监护职责的", "乡镇人民政府、街道办事处、居民委员会和村民委员会", "对其进行批评教育，责令其履行监护职责", ""⟩
theorem rule_73080d1649fa_10 (e) :
    evaluate check_73080d1649fa_10 e = .opposed ↔ Violated check_73080d1649fa_10 e :=
  conflict_iff _ _
example : tests check_73080d1649fa_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement

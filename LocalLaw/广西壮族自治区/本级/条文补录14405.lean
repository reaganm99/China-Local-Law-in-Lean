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

/- 《广西壮族自治区公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818124a72101813c25aaca32fa
原文节选
第三十九条（节选）　符合孤儿或者事实无人抚养儿童条件的，应当纳入孤儿或者事实无人抚养儿童保障体系。
分句条件义务
-/
def check_0725ff15442c_39 : Branch := ⟨.d, "符合孤儿或者事实无人抚养儿童条件的", "", "纳入孤儿或者事实无人抚养儿童保障体系", ""⟩
theorem rule_0725ff15442c_39 (e) :
    evaluate check_0725ff15442c_39 e = .opposed ↔ Violated check_0725ff15442c_39 e :=
  conflict_iff _ _
example : tests check_0725ff15442c_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广西壮族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854d12c1443
原文节选
第三十四条（节选）　对组织、教唆、胁迫、控制未成年人、残疾人乞讨盈利或者进行违法犯罪活动的，应当加大查处力度。
分句条件义务
-/
def check_64d571494e35_34 : Branch := ⟨.d, "对组织、教唆、胁迫、控制未成年人、残疾人乞讨盈利或者进行违法犯罪活动的", "", "加大查处力度", ""⟩
theorem rule_64d571494e35_34 (e) :
    evaluate check_64d571494e35_34 e = .opposed ↔ Violated check_64d571494e35_34 e :=
  conflict_iff _ _
example : tests check_64d571494e35_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广西壮族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019023dfb7804030
原文节选
第六十五条（节选）　其户籍所在地与现居住地不一致的，应当同时通知现居住地乡镇人民政府、街道办事处。
分句条件义务
-/
def check_fc4f32a08667_65 : Branch := ⟨.d, "其户籍所在地与现居住地不一致的", "", "同时通知现居住地乡镇人民政府、街道办事处", ""⟩
theorem rule_fc4f32a08667_65 (e) :
    evaluate check_fc4f32a08667_65 e = .opposed ↔ Violated check_fc4f32a08667_65 e :=
  conflict_iff _ _
example : tests check_fc4f32a08667_65 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement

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

/- 《丽江市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017dc163a17f5a72
原文节选
第十四条（节选）　确实不具备自行处理条件的，应当投放至市、县（区）人民政府划定的建筑垃圾收纳场所或者建筑垃圾临时堆放点。
分句条件义务
-/
def check_7f8750089561_14 : Branch := ⟨.d, "确实不具备自行处理条件的", "", "投放至市、县（区）人民政府划定的建筑垃圾收纳场所或者建筑垃圾临时堆放点", ""⟩
theorem rule_7f8750089561_14 (e) :
    evaluate check_7f8750089561_14 e = .opposed ↔ Violated check_7f8750089561_14 e :=
  conflict_iff _ _
example : tests check_7f8750089561_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《丽江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c9ea261c42411
原文节选
第二十一条（节选）　任何单位、家庭和个人不得随意倾倒、抛撒、堆放、焚烧生活垃圾，不得将工业固体废物、农业固体废物、建筑垃圾等混入生活垃圾。
两项禁止
-/
def check_8aaffd0a314c_21 : Branch := ⟨.bb, "", "任何单位、家庭和个人", "随意倾倒、抛撒、堆放、焚烧生活垃圾", "将工业固体废物、农业固体废物、建筑垃圾等混入生活垃圾"⟩
theorem rule_8aaffd0a314c_21 (e) :
    evaluate check_8aaffd0a314c_21 e = .opposed ↔ Violated check_8aaffd0a314c_21 e :=
  conflict_iff _ _
example : tests check_8aaffd0a314c_21 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《丽江市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea530a5577ea3
原文节选
第三十条（节选）　旅游地区发生自然灾害、疾病流行或者其他有可能危及旅游者人身财产安全的，旅游行政主管部门应当依据相关部门发布的通告，及时向旅游经营者和旅游者发布旅游警示信息。
分句条件义务
-/
def check_d62a4ddcdbe3_30 : Branch := ⟨.d, "旅游地区发生自然灾害、疾病流行或者其他有可能危及旅游者人身财产安全的", "旅游行政主管部门", "依据相关部门发布的通告，及时向旅游经营者和旅游者发布旅游警示信息", ""⟩
theorem rule_d62a4ddcdbe3_30 (e) :
    evaluate check_d62a4ddcdbe3_30 e = .opposed ↔ Violated check_d62a4ddcdbe3_30 e :=
  conflict_iff _ _
example : tests check_d62a4ddcdbe3_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement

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

/- 《保山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b06f879892f70
原文节选
第九条（节选）　已建成住宅小区无养老服务设施或者现有养老服务设施不符合规定和标准的，所在地县（市、区）人民政府应当通过新建、改建、购置、置换、租赁等方式，按照标准因地制宜补足养老服务设施。
分句条件义务
-/
def check_a71f237d9f2d_9 : Branch := ⟨.d, "已建成住宅小区无养老服务设施或者现有养老服务设施不符合规定和标准的", "所在地县（市、区）人民政府", "通过新建、改建、购置、置换、租赁等方式，按照标准因地制宜补足养老服务设施", ""⟩
theorem rule_a71f237d9f2d_9 (e) :
    evaluate check_a71f237d9f2d_9 e = .opposed ↔ Violated check_a71f237d9f2d_9 e :=
  conflict_iff _ _
example : tests check_a71f237d9f2d_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《保山市和顺古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808181799df4000179ad2f0f801497
原文节选
第二十条（节选）　和顺古镇核心保护区内游客数量可能达到最大承载量时，应当采取措施控制、疏散，并即时向社会公告。
条件下的两项义务
-/
def check_28c0b26859f3_20 : Branch := ⟨.dd, "和顺古镇核心保护区内游客数量可能达到最大承载量时", "", "采取措施控制、疏散", "即时向社会公告"⟩
theorem rule_28c0b26859f3_20 (e) :
    evaluate check_28c0b26859f3_20 e = .opposed ↔ Violated check_28c0b26859f3_20 e :=
  conflict_iff _ _
example : tests check_28c0b26859f3_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《保山市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cf518367a1f8e
原文节选
第十三条（节选）　未经城市环境卫生行政主管部门同意，不得擅自改变城市环境卫生设施用途，不得侵占、损坏、拆迁、封闭城市环境卫生设施。
条件下的两项禁止
-/
def check_d7c4982696b7_13 : Branch := ⟨.bb, "未经城市环境卫生行政主管部门同意", "", "擅自改变城市环境卫生设施用途", "侵占、损坏、拆迁、封闭城市环境卫生设施"⟩
theorem rule_d7c4982696b7_13 (e) :
    evaluate check_d7c4982696b7_13 e = .opposed ↔ Violated check_d7c4982696b7_13 e :=
  conflict_iff _ _
example : tests check_d7c4982696b7_13 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement

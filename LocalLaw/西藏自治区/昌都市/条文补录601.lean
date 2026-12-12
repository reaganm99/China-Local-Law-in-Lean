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

/- 《昌都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1
原文节选
第二十一条（节选）　提出地方性法规案的，应当按照市人民代表大会主席团（以下简称主席团）或者常务委员会规定的时间、文本格式和数量要求，一并报送地方性法规草案及其说明、必要的参阅资料；
分句条件义务
-/
def check_b1817d99a17d_21 : Branch := ⟨.d, "提出地方性法规案的", "", "按照市人民代表大会主席团（以下简称主席团）或者常务委员会规定的时间、文本格式和数量要求，一并报送地方性法规草案及其说明、必要的参阅资料", ""⟩
theorem rule_b1817d99a17d_21 (e) :
    evaluate check_b1817d99a17d_21 e = .opposed ↔ Violated check_b1817d99a17d_21 e :=
  conflict_iff _ _
example : tests check_b1817d99a17d_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昌都市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b
原文节选
第十五条（节选）　在主要道路及公共场所设置雕塑、建筑小品等建筑景观的，应当与周围景观相协调，并定期清洗和维护。
条件下的两项义务
-/
def check_aca150766727_15 : Branch := ⟨.dd, "在主要道路及公共场所设置雕塑、建筑小品等建筑景观的", "", "与周围景观相协调", "定期清洗和维护"⟩
theorem rule_aca150766727_15 (e) :
    evaluate check_aca150766727_15 e = .opposed ↔ Violated check_aca150766727_15 e :=
  conflict_iff _ _
example : tests check_aca150766727_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昌都市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b
原文节选
第二十二条（节选）　存在安全隐患的，应当及时拆除。
分句条件义务
-/
def check_aca150766727_22 : Branch := ⟨.d, "存在安全隐患的", "", "及时拆除", ""⟩
theorem rule_aca150766727_22 (e) :
    evaluate check_aca150766727_22 e = .opposed ↔ Violated check_aca150766727_22 e :=
  conflict_iff _ _
example : tests check_aca150766727_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《昌都市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401766fedd2f7761b
原文节选
第二十二条（节选）　被检查的单位和个人应当提供有关资料，不得隐瞒和拒绝。
义务与禁止
-/
def check_3f81fb051c07_22 : Branch := ⟨.db, "", "被检查的单位和个人", "提供有关资料", "隐瞒和拒绝"⟩
theorem rule_3f81fb051c07_22 (e) :
    evaluate check_3f81fb051c07_22 e = .opposed ↔ Violated check_3f81fb051c07_22 e :=
  conflict_iff _ _
example : tests check_3f81fb051c07_22 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement

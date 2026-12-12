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

/- 《内江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b7ecc6d32a8
原文节选
第十二条（节选）　市、县（市、区）人民政府及其有关部门应当履行依法向市场主体作出的政策承诺和与市场主体订立的合同，不得以行政区划调整、政府换届、机构或者职能调整以及相关人员更替等为由拒绝兑现政策承诺或者违约、毁约。
义务与禁止
-/
def check_8dd29563165c_12 : Branch := ⟨.db, "", "市、县（市、区）人民政府及其有关部门", "履行依法向市场主体作出的政策承诺和与市场主体订立的合同", "以行政区划调整、政府换届、机构或者职能调整以及相关人员更替等为由拒绝兑现政策承诺或者违约、毁约"⟩
theorem rule_8dd29563165c_12 (e) :
    evaluate check_8dd29563165c_12 e = .opposed ↔ Violated check_8dd29563165c_12 e :=
  conflict_iff _ _
example : tests check_8dd29563165c_12 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《内江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b7ecc6d32a8
原文节选
第十三条（节选）　行政机关不得为市场主体指定或者变相指定行政审批中介服务机构，不得要求其接受行政审批中介服务事项清单外的中介服务。
两项禁止
-/
def check_8dd29563165c_13 : Branch := ⟨.bb, "", "行政机关", "为市场主体指定或者变相指定行政审批中介服务机构", "要求其接受行政审批中介服务事项清单外的中介服务"⟩
theorem rule_8dd29563165c_13 (e) :
    evaluate check_8dd29563165c_13 e = .opposed ↔ Violated check_8dd29563165c_13 e :=
  conflict_iff _ _
example : tests check_8dd29563165c_13 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《内江市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee72e2974ab9
原文节选
第六条（节选）　依法调整绿线导致规划绿地减少的，应当规划新的绿地，不得减少规划绿地总量。
条件下的义务与禁止
-/
def check_01d02694f337_6 : Branch := ⟨.db, "依法调整绿线导致规划绿地减少的", "", "规划新的绿地", "减少规划绿地总量"⟩
theorem rule_01d02694f337_6 (e) :
    evaluate check_01d02694f337_6 e = .opposed ↔ Violated check_01d02694f337_6 e :=
  conflict_iff _ _
example : tests check_01d02694f337_6 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内江市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01e4053153a1
原文节选
第十八条（节选）　从事车辆维修、清洗、装饰和再生资源回收的，应当保持经营场所及周边环境整洁卫生，不得占用公共道路和公共场所。
条件下的义务与禁止
-/
def check_3a2a65458642_18 : Branch := ⟨.db, "从事车辆维修、清洗、装饰和再生资源回收的", "", "保持经营场所及周边环境整洁卫生", "占用公共道路和公共场所"⟩
theorem rule_3a2a65458642_18 (e) :
    evaluate check_3a2a65458642_18 e = .opposed ↔ Violated check_3a2a65458642_18 e :=
  conflict_iff _ _
example : tests check_3a2a65458642_18 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《内江市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176929b609e2209
原文节选
第十九条（节选）　违法建设当事人不得将违法建设作为生产和经营场所，不得将违法建设提供给他人作为生产和经营场所。
两项禁止
-/
def check_ba3efecb2ba9_19 : Branch := ⟨.bb, "", "违法建设当事人", "将违法建设作为生产和经营场所", "将违法建设提供给他人作为生产和经营场所"⟩
theorem rule_ba3efecb2ba9_19 (e) :
    evaluate check_ba3efecb2ba9_19 e = .opposed ↔ Violated check_ba3efecb2ba9_19 e :=
  conflict_iff _ _
example : tests check_ba3efecb2ba9_19 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement

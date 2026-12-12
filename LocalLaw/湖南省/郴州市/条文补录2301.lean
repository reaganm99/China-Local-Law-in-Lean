import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《郴州市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a75e7a892565
原文节选
第四十二条（节选）　提出地方性法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_a4f0c10d137c_42 : Rule := ⟨"提出地方性法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_a4f0c10d137c_42 (e : Evidence) :
    review check_a4f0c10d137c_42 e = .met ↔ fulfilled check_a4f0c10d137c_42 e :=
  met_iff check_a4f0c10d137c_42 e
example : tests check_a4f0c10d137c_42 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《郴州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c083bccd05e0
原文节选
第二十五条（节选）　市、县（市、区）人民政府市场监督管理、农业农村等部门应当依法对农贸市场开办者和场内经营者经营情况进行监督检查，并按照各自职责对进场销售的农产品进行抽样检验，
并列行为核对
-/
def check_c4557adc36ee_25 : Rule := ⟨"市、县（市、区）人民政府市场监督管理、农业农村等部门", "依法对农贸市场开办者和场内经营者经营情况进行监督检查", .none, "按照各自职责对进场销售的农产品进行抽样检验"⟩
theorem rule_c4557adc36ee_25 (e : Evidence) :
    review check_c4557adc36ee_25 e = .met ↔ fulfilled check_c4557adc36ee_25 e :=
  met_iff check_c4557adc36ee_25 e
example : tests check_c4557adc36ee_25 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《郴州市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c083bccd05e0
原文节选
第三十八条（节选）　市、县（市、区）人民政府应当组织制定农贸市场名录并向社会公布。
并列公开核对
-/
def check_c4557adc36ee_38 : Rule := ⟨"市、县（市、区）人民政府", "组织制定农贸市场名录", .audience "向社会", "公布"⟩
theorem rule_c4557adc36ee_38 (e : Evidence) :
    review check_c4557adc36ee_38 e = .met ↔ fulfilled check_c4557adc36ee_38 e :=
  met_iff check_c4557adc36ee_38 e
example : tests check_c4557adc36ee_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《郴州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185864da9391f9b
原文节选
第十五条（节选）　市、县（市、区）人民政府应当支持养老服务机构和符合条件的餐饮服务机构，为老年人提供助餐服务，并给予补贴。
并列行为核对
-/
def check_422c45febc0c_15 : Rule := ⟨"市、县（市、区）人民政府", "支持养老服务机构和符合条件的餐饮服务机构，为老年人提供助餐服务", .none, "给予补贴"⟩
theorem rule_422c45febc0c_15 (e : Evidence) :
    review check_422c45febc0c_15 e = .met ↔ fulfilled check_422c45febc0c_15 e :=
  met_iff check_422c45febc0c_15 e
example : tests check_422c45febc0c_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

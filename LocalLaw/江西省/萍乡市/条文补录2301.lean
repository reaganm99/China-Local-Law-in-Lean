import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《萍乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0170b50c14ad
原文节选
第十五条（节选）　县级以上人民政府市容环境卫生主管部门以及街道办事处、乡（镇）人民政府应当依照有关规定合理设置并公布本辖区早市、夜市、摊区、集贸市场、农副产品自产自销区等经营场所和经营时间。
并列行为核对
-/
def check_8af785fc3947_15 : Rule := ⟨"县级以上人民政府市容环境卫生主管部门以及街道办事处、乡（镇）人民政府", "依照有关规定合理设置", .none, "公布本辖区早市、夜市、摊区、集贸市场、农副产品自产自销区等经营场所和经营时间"⟩
theorem rule_8af785fc3947_15 (e : Evidence) :
    review check_8af785fc3947_15 e = .met ↔ fulfilled check_8af785fc3947_15 e :=
  met_iff check_8af785fc3947_15 e
example : tests check_8af785fc3947_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《萍乡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b32bec1a30413
原文节选
第十二条（节选）　燃气设施建设工程的勘察、设计、施工、监理和安全评价单位，应当具备相应资质等级，并将有关资料送燃气主管部门核实登记。
并列行为核对
-/
def check_481862debaf4_12 : Rule := ⟨"燃气设施建设工程的勘察、设计、施工、监理和安全评价单位，", "具备相应资质等级", .none, "将有关资料送燃气主管部门核实登记"⟩
theorem rule_481862debaf4_12 (e : Evidence) :
    review check_481862debaf4_12 e = .met ↔ fulfilled check_481862debaf4_12 e :=
  met_iff check_481862debaf4_12 e
example : tests check_481862debaf4_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《萍乡市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653ff6cd6450b
原文节选
第五条（节选）　电动车生产者应当严格依照《安全生产许可证条例》《中华人民共和国工业产品生产许可证管理条例》和其他有关法律、法规获得准入资格，并保障其生产工艺符合法定标准。
并列行为核对
-/
def check_4128eb28702e_5 : Rule := ⟨"电动车生产者", "严格依照《安全生产许可证条例》《中华人民共和国工业产品生产许可证管理条例》和其他有关法律、法规获得准入资格", .none, "保障其生产工艺符合法定标准"⟩
theorem rule_4128eb28702e_5 (e : Evidence) :
    review check_4128eb28702e_5 e = .met ↔ fulfilled check_4128eb28702e_5 e :=
  met_iff check_4128eb28702e_5 e
example : tests check_4128eb28702e_5 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《萍乡市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4dbbe0660b36
原文节选
第五十条（节选）　省人民代表大会常务委员会审议报请批准的地方性法规时，市人民代表大会常务委员会应当根据要求提交书面说明，并派人列席会议，
并列行为核对
-/
def check_918c4982f5e0_50 : Rule := ⟨"省人民代表大会常务委员会审议报请批准的地方性法规时，市人民代表大会常务委员会", "根据要求提交书面说明", .none, "派人列席会议"⟩
theorem rule_918c4982f5e0_50 (e : Evidence) :
    review check_918c4982f5e0_50 e = .met ↔ fulfilled check_918c4982f5e0_50 e :=
  met_iff check_918c4982f5e0_50 e
example : tests check_918c4982f5e0_50 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

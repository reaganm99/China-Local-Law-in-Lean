import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《湛江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e7bf77f010f
原文节选
第二十九条（节选）　除法律法规另有规定外，能够通过征求行业主管部门意见、加强事中事后监管可以解决，或者申请人可以按照要求自行完成的事项，不得强制或者变相强制市场主体接受中介服务。
另有规定例外核对
-/
def check_5f37970b3d5d_29 : Rule :=
  ⟨"除", "法律法规另有规定", "外，能够通过征求行业主管部门意见、加强事中事后监管可以解决，或者申请人可以按照要求自行完成的事项，不得强制或者变相强制市场主体接受中介服务", .law, [.regulation], false⟩
theorem rule_5f37970b3d5d_29 (e : Evidence) :
    review check_5f37970b3d5d_29 e = branch check_5f37970b3d5d_29 ↔ matched check_5f37970b3d5d_29 e :=
  branch_iff check_5f37970b3d5d_29 e
example : tests check_5f37970b3d5d_29 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《湛江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e7bf77f010f
原文节选
第四十二条（节选）　除法律、行政法规另有规定外，不得对不同所有制市场主体设置限制性的行业准入、资质标准、产业促进、政府采购、招标投标、公用事业服务、市场规制等措施。
另有规定例外核对
-/
def check_5f37970b3d5d_42 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，不得对不同所有制市场主体设置限制性的行业准入、资质标准、产业促进、政府采购、招标投标、公用事业服务、市场规制等措施", .law, [.administrative], false⟩
theorem rule_5f37970b3d5d_42 (e : Evidence) :
    review check_5f37970b3d5d_42 e = branch check_5f37970b3d5d_42 ↔ matched check_5f37970b3d5d_42 e :=
  branch_iff check_5f37970b3d5d_42 e
example : tests check_5f37970b3d5d_42 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《湛江市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168f07af75913b7
原文节选
第二条（节选）　法律、法规对自然保护区、风景名胜区、森林公园、湿地公园等管理另有规定的，适用其规定。
另有规定援引核对
-/
def check_ef5102b19337_2 : Rule :=
  ⟨"", "法律、法规对自然保护区、风景名胜区、森林公园、湿地公园等管理另有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_ef5102b19337_2 (e : Evidence) :
    review check_ef5102b19337_2 e = branch check_ef5102b19337_2 ↔ matched check_ef5102b19337_2 e :=
  branch_iff check_ef5102b19337_2 e
example : tests check_ef5102b19337_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《湛江市城区市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e94847bcd2b62
原文节选
第四十八条（节选）　违反本条例规定，有关法律法规已有法律责任规定的，依照其规定。
另有规定援引核对
-/
def check_da9342de2aa1_48 : Rule :=
  ⟨"违反本条例规定，", "有关法律法规已有法律责任规定", "的，依照其规定", .law, [.regulation], true⟩
theorem rule_da9342de2aa1_48 (e : Evidence) :
    review check_da9342de2aa1_48 e = branch check_da9342de2aa1_48 ↔ matched check_da9342de2aa1_48 e :=
  branch_iff check_da9342de2aa1_48 e
example : tests check_da9342de2aa1_48 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《湛江市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce6f184e15c80
原文节选
第三十八条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，依照其规定执行。
另有规定援引核对
-/
def check_2c29fa8beeac_38 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有法律责任规定", "的，依照其规定执行", .law, [.regulation], true⟩
theorem rule_2c29fa8beeac_38 (e : Evidence) :
    review check_2c29fa8beeac_38 e = branch check_2c29fa8beeac_38 ↔ matched check_2c29fa8beeac_38 e :=
  branch_iff check_2c29fa8beeac_38 e
example : tests check_2c29fa8beeac_38 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《湛江市鹤地水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdb362cd5270
原文节选
第三十一条（节选）　违反本条例规定，有关法律法规已有法律责任规定的，依照其规定。
另有规定援引核对
-/
def check_ee0619a55864_31 : Rule :=
  ⟨"违反本条例规定，", "有关法律法规已有法律责任规定", "的，依照其规定", .law, [.regulation], true⟩
theorem rule_ee0619a55864_31 (e : Evidence) :
    review check_ee0619a55864_31 e = branch check_ee0619a55864_31 ↔ matched check_ee0619a55864_31 e :=
  branch_iff check_ee0619a55864_31 e
example : tests check_ee0619a55864_31 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement

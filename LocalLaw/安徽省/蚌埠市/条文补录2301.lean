import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《蚌埠市公共资源交易监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c792225110e3
原文节选
第十五条（节选）　项目实施主体应当落实项目履约环节首位责任，并定期将履约情况报告有关行业主管部门。
并列时效核对
-/
def check_394f4cc1c28f_15 : Rule := ⟨"项目实施主体", "落实项目履约环节首位责任", .timing "定期", "将履约情况报告有关行业主管部门"⟩
theorem rule_394f4cc1c28f_15 (e : Evidence) :
    review check_394f4cc1c28f_15 e = .met ↔ fulfilled check_394f4cc1c28f_15 e :=
  met_iff check_394f4cc1c28f_15 e
example : tests check_394f4cc1c28f_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《蚌埠市大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aa29aa1c63012
原文节选
第八条（节选）　市、县、区人民政府应当按照大遗址保护规划，对大遗址保护范围内的村民、居民逐步迁出，并依法安置。
并列依据核对
-/
def check_6d5f6a366d15_8 : Rule := ⟨"市、县、区人民政府", "按照大遗址保护规划，对大遗址保护范围内的村民、居民逐步迁出", .legalBasis "依法", "安置"⟩
theorem rule_6d5f6a366d15_8 (e : Evidence) :
    review check_6d5f6a366d15_8 e = .met ↔ fulfilled check_6d5f6a366d15_8 e :=
  met_iff check_6d5f6a366d15_8 e
example : tests check_6d5f6a366d15_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《蚌埠市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e4f01a72efe
原文节选
第十一条（节选）　院前医疗急救人员应当接受急救中心组织的岗前培训，经考核合格后上岗，并定期参加在岗培训。
并列时效核对
-/
def check_58d3bbc0e1b1_11 : Rule := ⟨"院前医疗急救人员", "接受急救中心组织的岗前培训，经考核合格后上岗", .timing "定期", "参加在岗培训"⟩
theorem rule_58d3bbc0e1b1_11 (e : Evidence) :
    review check_58d3bbc0e1b1_11 e = .met ↔ fulfilled check_58d3bbc0e1b1_11 e :=
  met_iff check_58d3bbc0e1b1_11 e
example : tests check_58d3bbc0e1b1_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《（已记录）蚌埠市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773d8019ea4771
原文节选
第二十四条（节选）　市、县、区人民政府及其市场监督管理部门应当依法组织制定电梯事故应急预案，并纳入本行政区域应急处置与救援体系；
并列行为核对
-/
def check_ec22b26bd359_24 : Rule := ⟨"市、县、区人民政府及其市场监督管理部门", "依法组织制定电梯事故应急预案", .none, "纳入本行政区域应急处置与救援体系"⟩
theorem rule_ec22b26bd359_24 (e : Evidence) :
    review check_ec22b26bd359_24 e = .met ↔ fulfilled check_ec22b26bd359_24 e :=
  met_iff check_ec22b26bd359_24 e
example : tests check_ec22b26bd359_24 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

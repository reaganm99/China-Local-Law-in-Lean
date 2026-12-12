import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《盐城市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7
原文节选
第三十三条（节选）　从事海洋渔业生产的单位应当具备有关法律、法规规定的安全生产条件，并符合国家标准、行业标准、地方标准。
并列行为核对
-/
def check_0919c8706069_33 : Rule := ⟨"从事海洋渔业生产的单位", "具备有关法律、法规规定的安全生产条件", .none, "符合国家标准、行业标准、地方标准"⟩
theorem rule_0919c8706069_33 (e : Evidence) :
    review check_0919c8706069_33 e = .met ↔ fulfilled check_0919c8706069_33 e :=
  met_iff check_0919c8706069_33 e
example : tests check_0919c8706069_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《盐城市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175886ab12755d7
原文节选
第四十九条（节选）　市、县（市、区）人民政府应急管理部门应当会同保险行业监管部门，督促安全生产责任保险承保机构按照保险合同约定开展生产安全事故预防工作，根据生产经营单位安全生产标准化建设等工作情况确定保险差别费率和浮动费率，并运用现代信息技术，
并列行为核对
-/
def check_0919c8706069_49 : Rule := ⟨"市、县（市、区）人民政府应急管理部门", "会同保险行业监管部门，督促安全生产责任保险承保机构按照保险合同约定开展生产安全事故预防工作，根据生产经营单位安全生产标准化建设等工作情况确定保险差别费率和浮动费率", .none, "运用现代信息技术"⟩
theorem rule_0919c8706069_49 (e : Evidence) :
    review check_0919c8706069_49 e = .met ↔ fulfilled check_0919c8706069_49 e :=
  met_iff check_0919c8706069_49 e
example : tests check_0919c8706069_49 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《盐城市革命遗址和纪念设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a3ca8d5f06bd
原文节选
第十七条（节选）　市、县（市、区）人民政府制定城乡规划，应当事先由城乡规划主管部门会同文物主管部门、烈士褒扬主管部门商定本行政区域内革命遗址和纪念设施的保护措施，并将其纳入城乡规划。
并列行为核对
-/
def check_5af94f86c7f5_17 : Rule := ⟨"市、县（市、区）人民政府制定城乡规划，", "事先由城乡规划主管部门会同文物主管部门、烈士褒扬主管部门商定本行政区域内革命遗址和纪念设施的保护措施", .none, "将其纳入城乡规划"⟩
theorem rule_5af94f86c7f5_17 (e : Evidence) :
    review check_5af94f86c7f5_17 e = .met ↔ fulfilled check_5af94f86c7f5_17 e :=
  met_iff check_5af94f86c7f5_17 e
example : tests check_5af94f86c7f5_17 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《盐城市饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6a8813702ee
原文节选
第十条（节选）　供水单位应当编制供水范围内老旧、破损供水设施的更新改造计划并组织实施。
并列行为核对
-/
def check_10e8fa9cbdc0_10 : Rule := ⟨"供水单位", "编制供水范围内老旧、破损供水设施的更新改造计划", .none, "组织实施"⟩
theorem rule_10e8fa9cbdc0_10 (e : Evidence) :
    review check_10e8fa9cbdc0_10 e = .met ↔ fulfilled check_10e8fa9cbdc0_10 e :=
  met_iff check_10e8fa9cbdc0_10 e
example : tests check_10e8fa9cbdc0_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《盐城市黄海湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d7e3ed271c
原文节选
第十三条（节选）　市人民政府林业主管部门应当会同有关部门和县（市、区）人民政府，根据黄海湿地保护规划编制黄海湿地名录，报市人民政府批准，并向社会公布。
并列公开核对
-/
def check_621d53efe274_13 : Rule := ⟨"市人民政府林业主管部门", "会同有关部门和县（市、区）人民政府，根据黄海湿地保护规划编制黄海湿地名录，报市人民政府批准", .audience "向社会", "公布"⟩
theorem rule_621d53efe274_13 (e : Evidence) :
    review check_621d53efe274_13 e = .met ↔ fulfilled check_621d53efe274_13 e :=
  met_iff check_621d53efe274_13 e
example : tests check_621d53efe274_13 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

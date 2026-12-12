import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《巴彦淖尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190957d7f5e10bf
原文节选
第五十六条（节选）　提案人提出地方性法规案，应当同时提出地方性法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_d40e41838301_56 : Rule := ⟨"提案人提出地方性法规案，", "同时提出地方性法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_d40e41838301_56 (e : Evidence) :
    review check_d40e41838301_56 e = .met ↔ fulfilled check_d40e41838301_56 e :=
  met_iff check_d40e41838301_56 e
example : tests check_d40e41838301_56 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《巴彦淖尔市农田灌溉用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf6135634e59
原文节选
第八条（节选）　市、旗县区人民政府水行政、农牧主管部门应当依据经批准的农业节水灌溉规划和农业用水总量指标，会同其他有关部门制定农田灌溉用水年度计划，报本级人民政府批准，并报上一级人民政府水行政主管部门备案。
并列行为核对
-/
def check_9230279037de_8 : Rule := ⟨"市、旗县区人民政府水行政、农牧主管部门", "依据经批准的农业节水灌溉规划和农业用水总量指标，会同其他有关部门制定农田灌溉用水年度计划，报本级人民政府批准", .none, "报上一级人民政府水行政主管部门备案"⟩
theorem rule_9230279037de_8 (e : Evidence) :
    review check_9230279037de_8 e = .met ↔ fulfilled check_9230279037de_8 e :=
  met_iff check_9230279037de_8 e
example : tests check_9230279037de_8 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《巴彦淖尔市城市客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4958bba012be
原文节选
第十二条（节选）　制定、调整城市公共交通票价，应当统筹考虑企业运营成本、社会承受能力、交通供求状况等因素，并依法履行定价成本监审等程序。
并列依据核对
-/
def check_b15b544c0e05_12 : Rule := ⟨"制定、调整城市公共交通票价，", "统筹考虑企业运营成本、社会承受能力、交通供求状况等因素", .legalBasis "依法", "履行定价成本监审等程序"⟩
theorem rule_b15b544c0e05_12 (e : Evidence) :
    review check_b15b544c0e05_12 e = .met ↔ fulfilled check_b15b544c0e05_12 e :=
  met_iff check_b15b544c0e05_12 e
example : tests check_b15b544c0e05_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .detailMissing, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《巴彦淖尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572a37893bbc
原文节选
第十条（节选）　饮用水水源应当划定保护区并实施饮用水水源保护区制度。
并列行为核对
-/
def check_53f7e8d3f7b3_10 : Rule := ⟨"饮用水水源", "划定保护区", .none, "实施饮用水水源保护区制度"⟩
theorem rule_53f7e8d3f7b3_10 (e : Evidence) :
    review check_53f7e8d3f7b3_10 e = .met ↔ fulfilled check_53f7e8d3f7b3_10 e :=
  met_iff check_53f7e8d3f7b3_10 e
example : tests check_53f7e8d3f7b3_10 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《巴彦淖尔市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0572a37893bbc
原文节选
第二十七条（节选）　苏木乡镇人民政府、街道办事处应当对辖区内饮用水水源及保护区定期巡查，发现问题及时采取有效措施并向生态环境、水行政等主管部门报告。
并列行为核对
-/
def check_53f7e8d3f7b3_27 : Rule := ⟨"苏木乡镇人民政府、街道办事处", "对辖区内饮用水水源及保护区定期巡查，发现问题及时采取有效措施", .none, "向生态环境、水行政等主管部门报告"⟩
theorem rule_53f7e8d3f7b3_27 (e : Evidence) :
    review check_53f7e8d3f7b3_27 e = .met ↔ fulfilled check_53f7e8d3f7b3_27 e :=
  met_iff check_53f7e8d3f7b3_27 e
example : tests check_53f7e8d3f7b3_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

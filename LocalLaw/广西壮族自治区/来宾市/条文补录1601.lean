import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《来宾市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842c987ee80109
原文节选
第三十一条（节选）　市公安机关交通管理部门应当制定活动举办场所及其周边区域的交通疏导方案，
制定文件
-/
def check_e272a4ac54cd_31 : Rule := ⟨.formulate, "市公安机关交通管理部门", "活动举办场所及其周边区域的交通疏导方案"⟩
theorem rule_e272a4ac54cd_31 (e : Evidence) :
    review check_e272a4ac54cd_31 e = .missing ↔ gap check_e272a4ac54cd_31 e :=
  gap_iff check_e272a4ac54cd_31 e
example : tests check_e272a4ac54cd_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《来宾市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cecf061454b
原文节选
第六条（节选）　农贸市场开办者是农贸市场经营服务管理的第一责任主体，应当建立健全农贸市场管理制度，
建立与健全事项
-/
def check_114f15131365_6 : Rule := ⟨.both, "农贸市场开办者是农贸市场经营服务管理的第一责任主体，", "农贸市场管理制度"⟩
theorem rule_114f15131365_6 (e : Evidence) :
    review check_114f15131365_6 e = .missing ↔ gap check_114f15131365_6 e :=
  gap_iff check_114f15131365_6 e
example : tests check_114f15131365_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《来宾市忻城土司文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638a6c7c263433
原文节选
第三十四条（节选）　市人民政府、忻城县人民政府对优秀的与忻城土司文化相关联的非物质文化遗产，应当制定扶持政策，
制定文件
-/
def check_d6eb366b492e_34 : Rule := ⟨.formulate, "市人民政府、忻城县人民政府对优秀的与忻城土司文化相关联的非物质文化遗产，", "扶持政策"⟩
theorem rule_d6eb366b492e_34 (e : Evidence) :
    review check_d6eb366b492e_34 e = .missing ↔ gap check_d6eb366b492e_34 e :=
  gap_iff check_d6eb366b492e_34 e
example : tests check_d6eb366b492e_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

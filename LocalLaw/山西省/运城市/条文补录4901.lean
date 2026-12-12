import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《运城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e872ba75944d8
原文节选
第三十三条（节选）　电梯检验、检测机构应当在本市行政区域内首次开展电梯检验、检测前十日内，到市人民政府特种设备安全监督管理部门进行检验、检测信息数据端口对接，纳入全省检验、检测机构数据库管理。电梯检验、检测机构应当在本市行政区域内首次开展电梯检验、检测工作前，将从业资质、固定办公场所、作业人员、质量保证体系和检验、检测工作相关信息书面告知市人民政府特种设备安全监督管理部门。
两项义务分句核对
-/
def check_06d3b005f081_33 : Rule :=
  ⟨⟨"电梯检验、检测机构", .must, "在本市行政区域内首次开展电梯检验、检测前十日内，到市人民政府特种设备安全监督管理部门进行检验、检测信息数据端口对接，纳入全省检验、检测机构数据库管理"⟩, ⟨"电梯检验、检测机构", .must, "在本市行政区域内首次开展电梯检验、检测工作前，将从业资质、固定办公场所、作业人员、质量保证体系和检验、检测工作相关信息书面告知市人民政府特种设备安全监督管理部门"⟩⟩
theorem rule_06d3b005f081_33 (e : Evidence) :
    review check_06d3b005f081_33 e = (.satisfied, .satisfied) ↔
      (e.applies true check_06d3b005f081_33.first = .yes ∧ e.happened true check_06d3b005f081_33.first = desired .must) ∧
      (e.applies false check_06d3b005f081_33.second = .yes ∧ e.happened false check_06d3b005f081_33.second = desired .must) :=
  both_iff check_06d3b005f081_33 e
example : tests check_06d3b005f081_33 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《福州市城市排水设施建设与管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18002f3430f6b
原文节选
第二十条（节选）　城市污水集中处理设施按照国家规定向排污者提供污水处理的有偿服务，收取污水处理费用。
单类引用要求核对
-/
def check_148c18c0bd02_20 : Rule :=
  ⟨"城市污水集中处理设施", "按照国家规定", .national, none, "向排污者提供污水处理的有偿服务，收取污水处理费用"⟩
theorem rule_148c18c0bd02_20 (e : Evidence) :
    review check_148c18c0bd02_20 e = .conforms ↔ aligned check_148c18c0bd02_20 e :=
  aligned_iff check_148c18c0bd02_20 e
example : tests check_148c18c0bd02_20 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福州市水工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a180040d210e69
原文节选
第九条（节选）　从事水工程勘测、设计、施工、监理、检测的单位必须具备相应的资质等级，资质等级按照国家有关规定认定。
单类引用要求核对
-/
def check_2a1923a44b40_9 : Rule :=
  ⟨"从事水工程勘测、设计、施工、监理、检测的单位必须具备相应的资质等级，资质等级", "按照国家有关规定", .national, none, "认定"⟩
theorem rule_2a1923a44b40_9 (e : Evidence) :
    review check_2a1923a44b40_9 e = .conforms ↔ aligned check_2a1923a44b40_9 e :=
  aligned_iff check_2a1923a44b40_9 e
example : tests check_2a1923a44b40_9 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福州市河道防洪岸线管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852b7791265
原文节选
第二十二条（节选）　由此造成损失的，依照国家有关规定处理。
单类引用要求核对
-/
def check_934be0f954a0_22 : Rule :=
  ⟨"由此造成损失的，", "依照国家有关规定", .national, none, "处理"⟩
theorem rule_934be0f954a0_22 (e : Evidence) :
    review check_934be0f954a0_22 e = .conforms ↔ aligned check_934be0f954a0_22 e :=
  aligned_iff check_934be0f954a0_22 e
example : tests check_934be0f954a0_22 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《福州市风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe71f13f9a
原文节选
第十六条（节选）　风景名胜区的建设项目竣工后，建设单位应当按照法律、法规规定组织竣工验收，验收合格后，方可投入使用。
两类引用要求核对
-/
def check_f0449ff03fe0_16 : Rule :=
  ⟨"风景名胜区的建设项目竣工后，建设单位应当", "按照法律、法规规定", .laws, (some .regulations), "组织竣工验收，验收合格后，方可投入使用"⟩
theorem rule_f0449ff03fe0_16 (e : Evidence) :
    review check_f0449ff03fe0_16 e = .conforms ↔ aligned check_f0449ff03fe0_16 e :=
  aligned_iff check_f0449ff03fe0_16 e
example : tests check_f0449ff03fe0_16 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement

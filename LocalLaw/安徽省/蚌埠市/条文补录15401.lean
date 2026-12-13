import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《蚌埠市公共资源交易监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c792225110e3
原文节选
第二十二条（节选）　本条例中，下列用语的含义：（一）项目实施主体，是指参与公共资源交易的项目招标人、出让人、转让人、采购人等主体；（二）项目代理机构，是指从事公共资源交易的招标代理、采购代理、拍卖代理等服务主体；（三）竞争主体，是指参与公共资源交易市场竞争的投标人、供应商、意向受让人、竞买人等主体；（四）竞得人，是指中标人、受让人、成交供应商等主体；（五）评标评审委员会，是指公共资源交易项目实施主体在公共资源交易活动中依法组建的评标委员会、谈判小组、询价小组和单一来源采购评审小组。
连续编号分项核对·列举事项的分项归属
-/
def check_394f4cc1c28f_22 : Rule :=
  ⟨"本条例中，下列用语的含义：", .candidate, ["项目实施主体，是指参与公共资源交易的项目招标人、出让人、转让人、采购人等主体", "项目代理机构，是指从事公共资源交易的招标代理、采购代理、拍卖代理等服务主体", "竞争主体，是指参与公共资源交易市场竞争的投标人、供应商、意向受让人、竞买人等主体", "竞得人，是指中标人、受让人、成交供应商等主体", "评标评审委员会，是指公共资源交易项目实施主体在公共资源交易活动中依法组建的评标委员会、谈判小组、询价小组和单一来源采购评审小组"]⟩
theorem rule_394f4cc1c28f_22 (e : Evidence) :
    confirmed check_394f4cc1c28f_22 e = true ↔ e.sameCase = true ∧ e.common check_394f4cc1c28f_22.head = .yes ∧
      (∃ s ∈ check_394f4cc1c28f_22.items, matched check_394f4cc1c28f_22 e s = true) ∧
      (requiresAll check_394f4cc1c28f_22.mode = true → ∀ s ∈ check_394f4cc1c28f_22.items, accounted check_394f4cc1c28f_22 e s = true) :=
  confirmed_iff check_394f4cc1c28f_22 e
set_option maxRecDepth 4096 in
example : tests check_394f4cc1c28f_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《蚌埠市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681bc14eb80258
原文节选
第十六条（节选）　市、县、区人民政府及其文化行政主管部门应当根据需要，采取下列措施，支持代表性传承人和保护单位开展传承、传播活动:（一）提供必要的传承、传播场所；（二）提供必要的经费资助其开展授徒、传艺、交流等活动；（三）支持其参与社会公益性活动；（四）资助有关技艺资料的整理、出版；（五）协调代表性传承人及其学徒就业；（六）支持其开展传承、传播活动的其他措施。
连续编号分项核对·列举事项的分项归属
-/
def check_c1217b4f2188_16 : Rule :=
  ⟨"市、县、区人民政府及其文化行政主管部门应当根据需要，采取下列措施，支持代表性传承人和保护单位开展传承、传播活动:", .candidate, ["提供必要的传承、传播场所", "提供必要的经费资助其开展授徒、传艺、交流等活动", "支持其参与社会公益性活动", "资助有关技艺资料的整理、出版", "协调代表性传承人及其学徒就业", "支持其开展传承、传播活动的其他措施"]⟩
theorem rule_c1217b4f2188_16 (e : Evidence) :
    confirmed check_c1217b4f2188_16 e = true ↔ e.sameCase = true ∧ e.common check_c1217b4f2188_16.head = .yes ∧
      (∃ s ∈ check_c1217b4f2188_16.items, matched check_c1217b4f2188_16 e s = true) ∧
      (requiresAll check_c1217b4f2188_16.mode = true → ∀ s ∈ check_c1217b4f2188_16.items, accounted check_c1217b4f2188_16 e s = true) :=
  confirmed_iff check_c1217b4f2188_16 e
set_option maxRecDepth 4096 in
example : tests check_c1217b4f2188_16 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement

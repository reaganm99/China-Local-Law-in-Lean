import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《云南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185622941f57b24
原文节选
第四条（节选）　县级以上人民政府应当根据经济社会发展的需要，制定本行政区域道路交通安全规划和道路交通安全突发事件应急预案，并组织实施。
县级以上职责
-/
def check_3448b42a8954_4 : Rule := ⟨.countyUp, "县级以上人民政府", "根据经济社会发展的需要，制定本行政区域道路交通安全规划和道路交通安全突发事件应急预案，并组织实施", false⟩
theorem rule_3448b42a8954_4 (xs : List Entry) :
    review check_3448b42a8954_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3448b42a8954_4 x :=
  witness _ _
example : tests check_3448b42a8954_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df8e0c1e70
原文节选
第六条（节选）　县级以上人民政府水行政主管部门应当根据防洪规划，制定中长期建设计划，并组织实施。
县级以上职责
-/
def check_2ad8874db37a_6 : Rule := ⟨.countyUp, "县级以上人民政府水行政主管部门", "根据防洪规划，制定中长期建设计划，并组织实施", false⟩
theorem rule_2ad8874db37a_6 (xs : List Entry) :
    review check_2ad8874db37a_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2ad8874db37a_6 x :=
  witness _ _
example : tests check_2ad8874db37a_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省防洪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df8e0c1e70
原文节选
第二十六条（节选）　县级以上人民政府审计主管部门应当依法对防洪、救灾资金的使用情况进行审计监督。
县级以上职责
-/
def check_2ad8874db37a_26 : Rule := ⟨.countyUp, "县级以上人民政府审计主管部门", "依法对防洪、救灾资金的使用情况进行审计监督", false⟩
theorem rule_2ad8874db37a_26 (xs : List Entry) :
    review check_2ad8874db37a_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2ad8874db37a_26 x :=
  witness _ _
example : tests check_2ad8874db37a_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601929407d9783a5d
原文节选
第三十三条（节选）　村（居）民委员会应当组织开展防震减灾知识的宣传普及活动。
村居委员会职责
-/
def check_d4cbab675a47_33 : Rule := ⟨.committees, "村（居）民委员会", "组织开展防震减灾知识的宣传普及活动", false⟩
theorem rule_d4cbab675a47_33 (xs : List Entry) :
    review check_d4cbab675a47_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d4cbab675a47_33 x :=
  witness _ _
example : tests check_d4cbab675a47_33 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文节选
第五十八条（节选）　各级人民政府、管理机构应当加强对居民绿色消费的宣传教育，并采取有效措施，支持、引导居民绿色消费。
各级职责
-/
def check_a6c1c93fcfac_58 : Rule := ⟨.localLevels, "各级人民政府、管理机构", "加强对居民绿色消费的宣传教育，并采取有效措施，支持、引导居民绿色消费", false⟩
theorem rule_a6c1c93fcfac_58 (xs : List Entry) :
    review check_a6c1c93fcfac_58 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a6c1c93fcfac_58 x :=
  witness _ _
example : tests check_a6c1c93fcfac_58 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文节选
第六十七条（节选）　县级以上人民政府应当对负有阳宗海保护监管职责的本级部门和下一级人民政府及其负责人进行考核评价。
县级以上职责
-/
def check_a6c1c93fcfac_67 : Rule := ⟨.countyUp, "县级以上人民政府", "对负有阳宗海保护监管职责的本级部门和下一级人民政府及其负责人进行考核评价", false⟩
theorem rule_a6c1c93fcfac_67 (xs : List Entry) :
    review check_a6c1c93fcfac_67 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a6c1c93fcfac_67 x :=
  witness _ _
example : tests check_a6c1c93fcfac_67 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e9582061e2d62
原文节选
第十三条（节选）　县级以上人民政府林业草原主管部门应当加强对有关活动的指导和监督。
县级以上职责
-/
def check_70c04c95a4c5_13 : Rule := ⟨.countyUp, "县级以上人民政府林业草原主管部门", "加强对有关活动的指导和监督", false⟩
theorem rule_70c04c95a4c5_13 (xs : List Entry) :
    review check_70c04c95a4c5_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_70c04c95a4c5_13 x :=
  witness _ _
example : tests check_70c04c95a4c5_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e9582061e2d62
原文节选
第十四条（节选）　县级以上人民政府应当加强陆生野生动物收容救护能力建设。
县级以上职责
-/
def check_70c04c95a4c5_14 : Rule := ⟨.countyUp, "县级以上人民政府", "加强陆生野生动物收容救护能力建设", false⟩
theorem rule_70c04c95a4c5_14 (xs : List Entry) :
    review check_70c04c95a4c5_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_70c04c95a4c5_14 x :=
  witness _ _
example : tests check_70c04c95a4c5_14 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df95441e74
原文节选
第三十三条（节选）　县级以上人民政府财政、审计和监察行政主管部门应当对本行政区域内非物质文化遗产项目保护经费的使用情况进行监督和检查。
县级以上职责
-/
def check_f5ea3bef7e3b_33 : Rule := ⟨.countyUp, "县级以上人民政府财政、审计和监察行政主管部门", "对本行政区域内非物质文化遗产项目保护经费的使用情况进行监督和检查", false⟩
theorem rule_f5ea3bef7e3b_33 (xs : List Entry) :
    review check_f5ea3bef7e3b_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f5ea3bef7e3b_33 x :=
  witness _ _
example : tests check_f5ea3bef7e3b_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262b8c0f1330c
原文节选
第九条（节选）　县级以上人民政府应当将重点支出和重大项目绩效目标、绩效评价结果向本级人大常委会报告。
县级以上职责
-/
def check_e7cdf2e70fbc_9 : Rule := ⟨.countyUp, "县级以上人民政府", "将重点支出和重大项目绩效目标、绩效评价结果向本级人大常委会报告", false⟩
theorem rule_e7cdf2e70fbc_9 (xs : List Entry) :
    review check_e7cdf2e70fbc_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e7cdf2e70fbc_9 x :=
  witness _ _
example : tests check_e7cdf2e70fbc_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262b8c0f1330c
原文节选
第十条（节选）　县级以上人民政府应当按照规定将政府债务纳入预算管理，严格控制政府债务规模，建立健全债务信息公开机制、债务风险评估和预警机制、应急处置机制和责任追究制度。
县级以上职责
-/
def check_e7cdf2e70fbc_10 : Rule := ⟨.countyUp, "县级以上人民政府", "按照规定将政府债务纳入预算管理，严格控制政府债务规模，建立健全债务信息公开机制、债务风险评估和预警机制、应急处置机制和责任追究制度", false⟩
theorem rule_e7cdf2e70fbc_10 (xs : List Entry) :
    review check_e7cdf2e70fbc_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e7cdf2e70fbc_10 x :=
  witness _ _
example : tests check_e7cdf2e70fbc_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262b8c0f1330c
原文节选
第十一条（节选）　县级以上人民政府有关部门应当加强预算管理信息化建设，及时、准确、完整地向人大预算联网监督系统推送有关预决算、政府债务、国有资产管理、国库资金运行、宏观经济、审计、税务、社会保障等方面的政策和数据信息。
县级以上职责
-/
def check_e7cdf2e70fbc_11 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "加强预算管理信息化建设，及时、准确、完整地向人大预算联网监督系统推送有关预决算、政府债务、国有资产管理、国库资金运行、宏观经济、审计、税务、社会保障等方面的政策和数据信息", false⟩
theorem rule_e7cdf2e70fbc_11 (xs : List Entry) :
    review check_e7cdf2e70fbc_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e7cdf2e70fbc_11 x :=
  witness _ _
example : tests check_e7cdf2e70fbc_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262b8c0f1330c
原文节选
第二十三条（节选）　各级人民政府财政部门应当派人到会听取意见，回答人大代表询问。
各级职责
-/
def check_e7cdf2e70fbc_23 : Rule := ⟨.localLevels, "各级人民政府财政部门", "派人到会听取意见，回答人大代表询问", false⟩
theorem rule_e7cdf2e70fbc_23 (xs : List Entry) :
    review check_e7cdf2e70fbc_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e7cdf2e70fbc_23 x :=
  witness _ _
example : tests check_e7cdf2e70fbc_23 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262bd9dc5332d
原文节选
第十条（节选）　任何组织或者个人不得教唆、胁迫、引诱未成年人实施不良行为或者严重不良行为，以及为未成年人实施上述行为提供条件。
普遍禁止
-/
def check_ad2cf94bfbcd_10 : Rule := ⟨.publicActors, "任何组织或者个人", "教唆、胁迫、引诱未成年人实施不良行为或者严重不良行为，以及为未成年人实施上述行为提供条件", true⟩
theorem rule_ad2cf94bfbcd_10 (xs : List Entry) :
    review check_ad2cf94bfbcd_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ad2cf94bfbcd_10 x :=
  witness _ _
example : tests check_ad2cf94bfbcd_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《云南省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d46a777d26e6a
原文节选
第七条（节选）　各级人民政府和风景名胜区管理机构应当采取措施，保护投资者的合法权益。
各级职责
-/
def check_4527826d65d0_7 : Rule := ⟨.localLevels, "各级人民政府和风景名胜区管理机构", "采取措施，保护投资者的合法权益", false⟩
theorem rule_4527826d65d0_7 (xs : List Entry) :
    review check_4527826d65d0_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4527826d65d0_7 x :=
  witness _ _
example : tests check_4527826d65d0_7 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

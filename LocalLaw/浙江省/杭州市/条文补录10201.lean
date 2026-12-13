import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《杭州市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecdeb22c9a
原文节选
第二十二条（节选）　违反本条例第九条规定，政府采购部门在政府采购活动中，因未建立专利有效性审查制度、未在采购合同中落实专利纠纷预防措施、采购存在专利纠纷产品，导致侵权行为发生造成重大影响的，由同级人民政府管理专利工作的部门予以通报批评，并由有关部门按照规定对相关责任人予以行政处分。
同版引条前件
-/
def check_515045575a24_22 : Rule :=
  ⟨⟨"515045575a24", 9, 0, 0⟩, "政府采购部门在政府采购活动中，因未建立专利有效性审查制度、未在采购合同中落实专利纠纷预防措施、采购存在专利纠纷产品，导致侵权行为发生造成重大影响的，由同级人民政府管理专利工作的部门予以通报批评，并由有关部门按照规定对相关责任人予以行政处分"⟩
theorem rule_515045575a24_22 (e : Evidence) :
    review check_515045575a24_22 e = .triggerMatched ↔
      e.basis = check_515045575a24_22.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_515045575a24_22.remainder = .yes :=
  trigger_iff check_515045575a24_22 e
example : tests check_515045575a24_22 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《杭州市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd62273e65
原文节选
第六十五条（节选）　违反本条例第五十四条规定，在公共场所散发、涂写、张贴旅游产品宣传广告的，由城市管理行政执法部门依据相关法律法规的规定进行处罚。
同版引条前件
-/
def check_03816d55ea45_65 : Rule :=
  ⟨⟨"03816d55ea45", 54, 0, 0⟩, "在公共场所散发、涂写、张贴旅游产品宣传广告的，由城市管理行政执法部门依据相关法律法规的规定进行处罚"⟩
theorem rule_03816d55ea45_65 (e : Evidence) :
    review check_03816d55ea45_65 e = .triggerMatched ↔
      e.basis = check_03816d55ea45_65.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_03816d55ea45_65.remainder = .yes :=
  trigger_iff check_03816d55ea45_65 e
example : tests check_03816d55ea45_65 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《杭州市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
原文节选
第六十二条（节选）　违反本条例第十三条规定的，由市场监管主管部门依照《中华人民共和国产品质量法》、《中华人民共和国工业产品生产许可证管理条例》的有关规定给予处罚。
同版引条前件
-/
def check_77762c64847f_62 : Rule :=
  ⟨⟨"77762c64847f", 13, 0, 0⟩, "由市场监管主管部门依照《中华人民共和国产品质量法》、《中华人民共和国工业产品生产许可证管理条例》的有关规定给予处罚"⟩
theorem rule_77762c64847f_62 (e : Evidence) :
    review check_77762c64847f_62 e = .triggerMatched ↔
      e.basis = check_77762c64847f_62.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_77762c64847f_62.remainder = .yes :=
  trigger_iff check_77762c64847f_62 e
example : tests check_77762c64847f_62 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《杭州西湖文化景观保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f6a01e3703
原文节选
第二十三条（节选）　违反本条例第十二条第四款规定，建设单位、施工单位未在施工前将污染防治和水土保持方案报风景区管委会备案的，由风景区管委会责令限期改正。
同版引款前件
-/
def check_e0a9b96423fb_23 : Rule :=
  ⟨⟨"e0a9b96423fb", 12, 4, 0⟩, "建设单位、施工单位未在施工前将污染防治和水土保持方案报风景区管委会备案的，由风景区管委会责令限期改正"⟩
theorem rule_e0a9b96423fb_23 (e : Evidence) :
    review check_e0a9b96423fb_23 e = .triggerMatched ↔
      e.basis = check_e0a9b96423fb_23.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_e0a9b96423fb_23.remainder = .yes :=
  trigger_iff check_e0a9b96423fb_23 e
example : tests check_e0a9b96423fb_23 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文节选
第五十一条（节选）　违反本条例第二十二条规定的，责令其停止违法行为，限期改正，没收采集物，赔偿经济损失，并处以实际损失价值二倍至五倍的罚款。
同版引条前件
-/
def check_c7039608f55f_51 : Rule :=
  ⟨⟨"c7039608f55f", 22, 0, 0⟩, "责令其停止违法行为，限期改正，没收采集物，赔偿经济损失，并处以实际损失价值二倍至五倍的罚款"⟩
theorem rule_c7039608f55f_51 (e : Evidence) :
    review check_c7039608f55f_51 e = .triggerMatched ↔
      e.basis = check_c7039608f55f_51.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_c7039608f55f_51.remainder = .yes :=
  trigger_iff check_c7039608f55f_51 e
example : tests check_c7039608f55f_51 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement

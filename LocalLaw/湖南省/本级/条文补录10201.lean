import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《湖南省东江湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c3021b0b27de
原文节选
第二十八条（节选）　违反本条例第十一条第（一）项规定，依照《中华人民共和国水污染防治法》第八十五条的规定处罚。
同版引项前件
-/
def check_1194d1dd4b28_28 : Rule :=
  ⟨⟨"1194d1dd4b28", 11, 0, 1⟩, "依照《中华人民共和国水污染防治法》第八十五条的规定处罚"⟩
theorem rule_1194d1dd4b28_28 (e : Evidence) :
    review check_1194d1dd4b28_28 e = .triggerMatched ↔
      e.basis = check_1194d1dd4b28_28.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_1194d1dd4b28_28.remainder = .yes :=
  trigger_iff check_1194d1dd4b28_28 e
example : tests check_1194d1dd4b28_28 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《湖南省东江湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c3021b0b27de
原文节选
第三十条（节选）　违反本条例第十四条规定的，依照《中华人民共和国水污染防治法》第九十一条的规定处罚。
同版引条前件
-/
def check_1194d1dd4b28_30 : Rule :=
  ⟨⟨"1194d1dd4b28", 14, 0, 0⟩, "依照《中华人民共和国水污染防治法》第九十一条的规定处罚"⟩
theorem rule_1194d1dd4b28_30 (e : Evidence) :
    review check_1194d1dd4b28_30 e = .triggerMatched ↔
      e.basis = check_1194d1dd4b28_30.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_1194d1dd4b28_30.remainder = .yes :=
  trigger_iff check_1194d1dd4b28_30 e
example : tests check_1194d1dd4b28_30 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《湖南省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307b3f7403
原文节选
第四十条（节选）　违反本条例第九条第一款规定，政府投资的建设工程以施工单位带资、垫资承包的方式进行工程建设，情节严重的，按照人事管理权限，对建设单位的主要负责人和其他直接责任人员依法给予行政处分。
同版引款前件
-/
def check_c7d028f60503_40 : Rule :=
  ⟨⟨"c7d028f60503", 9, 1, 0⟩, "政府投资的建设工程以施工单位带资、垫资承包的方式进行工程建设，情节严重的，按照人事管理权限，对建设单位的主要负责人和其他直接责任人员依法给予行政处分"⟩
theorem rule_c7d028f60503_40 (e : Evidence) :
    review check_c7d028f60503_40 e = .triggerMatched ↔
      e.basis = check_c7d028f60503_40.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_c7d028f60503_40.remainder = .yes :=
  trigger_iff check_c7d028f60503_40 e
example : tests check_c7d028f60503_40 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《湖南省建设工程质量和安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128307b3f7403
原文节选
第四十一条（节选）　违反本条例第十条第一款规定，建设单位以欺骗、贿赂等不正当手段取得施工许可证的，由县级以上人民政府建设行政主管部门或者交通、水利等行政主管部门按照管理权限撤销施工许可。
同版引款前件
-/
def check_c7d028f60503_41 : Rule :=
  ⟨⟨"c7d028f60503", 10, 1, 0⟩, "建设单位以欺骗、贿赂等不正当手段取得施工许可证的，由县级以上人民政府建设行政主管部门或者交通、水利等行政主管部门按照管理权限撤销施工许可"⟩
theorem rule_c7d028f60503_41 (e : Evidence) :
    review check_c7d028f60503_41 e = .triggerMatched ↔
      e.basis = check_c7d028f60503_41.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_c7d028f60503_41.remainder = .yes :=
  trigger_iff check_c7d028f60503_41 e
example : tests check_c7d028f60503_41 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《湖南省洞庭湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0428308180ed9
原文节选
第四十八条（节选）　违反本条例第二十二条第二款规定，在湖区生产、销售含磷洗涤用品的，责令停止生产、销售，没收违法所得和违法生产、销售的产品，并处违法生产、销售产品货值金额百分之五十以上三倍以下罚款。
同版引款前件
-/
def check_d5d34d1941fb_48 : Rule :=
  ⟨⟨"d5d34d1941fb", 22, 2, 0⟩, "在湖区生产、销售含磷洗涤用品的，责令停止生产、销售，没收违法所得和违法生产、销售的产品，并处违法生产、销售产品货值金额百分之五十以上三倍以下罚款"⟩
theorem rule_d5d34d1941fb_48 (e : Evidence) :
    review check_d5d34d1941fb_48 e = .triggerMatched ↔
      e.basis = check_d5d34d1941fb_48.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_d5d34d1941fb_48.remainder = .yes :=
  trigger_iff check_d5d34d1941fb_48 e
example : tests check_d5d34d1941fb_48 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement

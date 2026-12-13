import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《宁波市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804ef8f5bf71f5
原文节选
第三十四条（节选）　违反本条例第十四条规定，单位和个人未依法办理市场主体登记从事再生资源回收经营业务的，由市场监督管理部门依法处罚。
同版引条前件
-/
def check_d560f8826a40_34 : Rule :=
  ⟨⟨"d560f8826a40", 14, 0, 0⟩, "单位和个人未依法办理市场主体登记从事再生资源回收经营业务的，由市场监督管理部门依法处罚"⟩
theorem rule_d560f8826a40_34 (e : Evidence) :
    review check_d560f8826a40_34 e = .triggerMatched ↔
      e.basis = check_d560f8826a40_34.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_d560f8826a40_34.remainder = .yes :=
  trigger_iff check_d560f8826a40_34 e
example : tests check_d560f8826a40_34 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《宁波市象山港海洋环境和渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808981b4a94
原文节选
第四十六条（节选）　违反本条例第三十五条规定的，由海洋行政主管部门按照《中华人民共和国海域使用管理法》的有关规定予以处罚。
同版引条前件
-/
def check_28c97f0a803d_46 : Rule :=
  ⟨⟨"28c97f0a803d", 35, 0, 0⟩, "由海洋行政主管部门按照《中华人民共和国海域使用管理法》的有关规定予以处罚"⟩
theorem rule_28c97f0a803d_46 (e : Evidence) :
    review check_28c97f0a803d_46 e = .triggerMatched ↔
      e.basis = check_28c97f0a803d_46.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_28c97f0a803d_46.remainder = .yes :=
  trigger_iff check_28c97f0a803d_46 e
example : tests check_28c97f0a803d_46 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《宁波市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c23883ae63515
原文节选
第三十一条（节选）　违反本条例第八条第二款规定，在本市生产、销售不符合国家标准，未取得电动自行车强制性产品认证的电动自行车的，依照《中华人民共和国产品质量法》等有关法律、法规规定处理。
同版引款前件
-/
def check_019cb12078a6_31 : Rule :=
  ⟨⟨"019cb12078a6", 8, 2, 0⟩, "在本市生产、销售不符合国家标准，未取得电动自行车强制性产品认证的电动自行车的，依照《中华人民共和国产品质量法》等有关法律、法规规定处理"⟩
theorem rule_019cb12078a6_31 (e : Evidence) :
    review check_019cb12078a6_31 e = .triggerMatched ↔
      e.basis = check_019cb12078a6_31.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_019cb12078a6_31.remainder = .yes :=
  trigger_iff check_019cb12078a6_31 e
example : tests check_019cb12078a6_31 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement

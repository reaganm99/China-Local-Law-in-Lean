import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《三亚市乡村民宿促进和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2f36df20344f
原文节选
第三十六条（节选）　违反本条例第二十三条规定，乡村民宿经营者发布虚假广告的，由综合行政执法部门依照《中华人民共和国广告法》的规定予以处罚。
同版引条前件
-/
def check_c97512fdbe0e_36 : Rule :=
  ⟨⟨"c97512fdbe0e", 23, 0, 0⟩, "乡村民宿经营者发布虚假广告的，由综合行政执法部门依照《中华人民共和国广告法》的规定予以处罚"⟩
theorem rule_c97512fdbe0e_36 (e : Evidence) :
    review check_c97512fdbe0e_36 e = .triggerMatched ↔
      e.basis = check_c97512fdbe0e_36.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_c97512fdbe0e_36.remainder = .yes :=
  trigger_iff check_c97512fdbe0e_36 e
example : tests check_c97512fdbe0e_36 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《三亚市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101722fe57b4652dd
原文节选
第三十二条（节选）　违反本条例第十四条规定，擅自在公园内建设与公园功能无关的建（构）筑物及临时设施的，依照《海南省查处违法建筑若干规定》的规定处罚。
同版引条前件
-/
def check_e0227a6c11db_32 : Rule :=
  ⟨⟨"e0227a6c11db", 14, 0, 0⟩, "擅自在公园内建设与公园功能无关的建（构）筑物及临时设施的，依照《海南省查处违法建筑若干规定》的规定处罚"⟩
theorem rule_e0227a6c11db_32 (e : Evidence) :
    review check_e0227a6c11db_32 e = .triggerMatched ↔
      e.basis = check_e0227a6c11db_32.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_e0227a6c11db_32.remainder = .yes :=
  trigger_iff check_e0227a6c11db_32 e
example : tests check_e0227a6c11db_32 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《三亚市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e965f2a304ac3
原文节选
第四十一条（节选）　违反本条例第二十条第二款规定，停车场建设工程未经验收或者验收不合格擅自交付使用的，由综合行政执法部门依照《建设工程质量管理条例》的规定进行处罚。
同版引款前件
-/
def check_1c2267857186_41 : Rule :=
  ⟨⟨"1c2267857186", 20, 2, 0⟩, "停车场建设工程未经验收或者验收不合格擅自交付使用的，由综合行政执法部门依照《建设工程质量管理条例》的规定进行处罚"⟩
theorem rule_1c2267857186_41 (e : Evidence) :
    review check_1c2267857186_41 e = .triggerMatched ↔
      e.basis = check_1c2267857186_41.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_1c2267857186_41.remainder = .yes :=
  trigger_iff check_1c2267857186_41 e
example : tests check_1c2267857186_41 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《三亚市白鹭公园保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280c97b34d11
原文节选
第二十一条（节选）　违反本规定第十条规定，擅自在白鹭公园内建设与公园功能无关的建筑物、构筑物及临时设施的，按照《海南省查处违法建筑若干规定》的规定处罚。
同版引条前件
-/
def check_0ceddbb4cf84_21 : Rule :=
  ⟨⟨"0ceddbb4cf84", 10, 0, 0⟩, "擅自在白鹭公园内建设与公园功能无关的建筑物、构筑物及临时设施的，按照《海南省查处违法建筑若干规定》的规定处罚"⟩
theorem rule_0ceddbb4cf84_21 (e : Evidence) :
    review check_0ceddbb4cf84_21 e = .triggerMatched ↔
      e.basis = check_0ceddbb4cf84_21.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_0ceddbb4cf84_21.remainder = .yes :=
  trigger_iff check_0ceddbb4cf84_21 e
example : tests check_0ceddbb4cf84_21 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement

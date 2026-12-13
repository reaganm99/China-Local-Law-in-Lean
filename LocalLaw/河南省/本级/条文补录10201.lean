import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《河南省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0f059f30e1
原文节选
第五十一条（节选）　违反本条例第四十五条规定，擅自改变居民住宅区规划的体育设施的建设项目和功能，缩小其建设规模，降低其用地指标的，由城乡规划主管部门按照《中华人民共和国城乡规划法》第六十四条的规定处理。
同版引条前件
-/
def check_4568346432a9_51 : Rule :=
  ⟨⟨"4568346432a9", 45, 0, 0⟩, "擅自改变居民住宅区规划的体育设施的建设项目和功能，缩小其建设规模，降低其用地指标的，由城乡规划主管部门按照《中华人民共和国城乡规划法》第六十四条的规定处理"⟩
theorem rule_4568346432a9_51 (e : Evidence) :
    review check_4568346432a9_51 e = .triggerMatched ↔
      e.basis = check_4568346432a9_51.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_4568346432a9_51.remainder = .yes :=
  trigger_iff check_4568346432a9_51 e
example : tests check_4568346432a9_51 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《河南省信息化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efefe62fc0
原文节选
第四十三条（节选）　违反本条例第二十条规定，在信息资源开发利用过程中，侵犯他人知识产权、商业秘密和个人隐私的，依法承担法律责任。
同版引条前件
-/
def check_87e005b3f4a7_43 : Rule :=
  ⟨⟨"87e005b3f4a7", 20, 0, 0⟩, "在信息资源开发利用过程中，侵犯他人知识产权、商业秘密和个人隐私的，依法承担法律责任"⟩
theorem rule_87e005b3f4a7_43 (e : Evidence) :
    review check_87e005b3f4a7_43 e = .triggerMatched ↔
      e.basis = check_87e005b3f4a7_43.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_87e005b3f4a7_43.remainder = .yes :=
  trigger_iff check_87e005b3f4a7_43 e
example : tests check_87e005b3f4a7_43 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《河南省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164d433ad4a066c
原文节选
第二十八条（节选）　违反本条例第十八条第三款规定，高速公路经营者放行超限超载货运车辆驶入高速公路的，由交通运输综合执法机构没收放行车辆的全部通行费，并按照每辆次处二千元罚款。
同版引款前件
-/
def check_980af972a570_28 : Rule :=
  ⟨⟨"980af972a570", 18, 3, 0⟩, "高速公路经营者放行超限超载货运车辆驶入高速公路的，由交通运输综合执法机构没收放行车辆的全部通行费，并按照每辆次处二千元罚款"⟩
theorem rule_980af972a570_28 (e : Evidence) :
    review check_980af972a570_28 e = .triggerMatched ↔
      e.basis = check_980af972a570_28.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_980af972a570_28.remainder = .yes :=
  trigger_iff check_980af972a570_28 e
example : tests check_980af972a570_28 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《河南省烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b67e8821b2408
原文节选
第三十九条（节选）　违反本条例第二十六条规定，非法储存烟草制品的，由烟草专卖行政主管部门没收违法所得，可以并处非法储存烟草制品货值总额百分之二十以上百分之五十以下罚款。
同版引条前件
-/
def check_c80d7d012819_39 : Rule :=
  ⟨⟨"c80d7d012819", 26, 0, 0⟩, "非法储存烟草制品的，由烟草专卖行政主管部门没收违法所得，可以并处非法储存烟草制品货值总额百分之二十以上百分之五十以下罚款"⟩
theorem rule_c80d7d012819_39 (e : Evidence) :
    review check_c80d7d012819_39 e = .triggerMatched ↔
      e.basis = check_c80d7d012819_39.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_c80d7d012819_39.remainder = .yes :=
  trigger_iff check_c80d7d012819_39 e
example : tests check_c80d7d012819_39 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement

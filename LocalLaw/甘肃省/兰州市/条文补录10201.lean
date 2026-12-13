import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《兰州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176e00b24870cb1
原文节选
第七十六条（节选）　违反本条例第五十五条规定的，由市、区（县）市场监督管理部门通过企业信用信息公示系统向社会公示，并依据《企业信息公示暂行条例》的相关规定予以处罚。
同版引条前件
-/
def check_1688784fbd3c_76 : Rule :=
  ⟨⟨"1688784fbd3c", 55, 0, 0⟩, "由市、区（县）市场监督管理部门通过企业信用信息公示系统向社会公示，并依据《企业信息公示暂行条例》的相关规定予以处罚"⟩
theorem rule_1688784fbd3c_76 (e : Evidence) :
    review check_1688784fbd3c_76 e = .triggerMatched ↔
      e.basis = check_1688784fbd3c_76.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_1688784fbd3c_76.remainder = .yes :=
  trigger_iff check_1688784fbd3c_76 e
example : tests check_1688784fbd3c_76 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《兰州市黄河风情线大景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191c4d61a6800f7
原文节选
第四十六条（节选）　违反本条例第二十四条第一款规定，擅自占用大景区绿化用地，擅自砍伐、移植、修剪大景区树木的，由大景区管理机构依照《兰州市城市园林绿化管理办法》进行处罚。
同版引款前件
-/
def check_02bf2fd9aeaf_46 : Rule :=
  ⟨⟨"02bf2fd9aeaf", 24, 1, 0⟩, "擅自占用大景区绿化用地，擅自砍伐、移植、修剪大景区树木的，由大景区管理机构依照《兰州市城市园林绿化管理办法》进行处罚"⟩
theorem rule_02bf2fd9aeaf_46 (e : Evidence) :
    review check_02bf2fd9aeaf_46 e = .triggerMatched ↔
      e.basis = check_02bf2fd9aeaf_46.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_02bf2fd9aeaf_46.remainder = .yes :=
  trigger_iff check_02bf2fd9aeaf_46 e
example : tests check_02bf2fd9aeaf_46 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement

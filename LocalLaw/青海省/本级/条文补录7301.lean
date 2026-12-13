import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《青海省人民调解工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe01143f19
原文节选
第二条（节选）　本条例所称人民调解，是指在人民调解委员会的主持下，以法律、法规、规章、政策和社会主义道德规范为依据，对民间纠纷当事人进行说服教育，规劝疏导，促使纠纷当事人平等协商，互谅互让，自愿达成协议，解决纠纷的群众自治活动。
定义的属类与限定语核对
-/
def check_b40bb51e2733_2 : Rule :=
  ⟨"人民调解", "在人民调解委员会的主持下，以法律、法规、规章、政策和社会主义道德规范为依据，对民间纠纷当事人进行说服教育，规劝疏导，促使纠纷当事人平等协商，互谅互让，自愿达成协议，解决纠纷", "群众自治活动", []⟩
theorem rule_b40bb51e2733_2 (e : Evidence) :
    review check_b40bb51e2733_2 e = .matched ↔ fits check_b40bb51e2733_2 e :=
  matched_iff check_b40bb51e2733_2 e
example : tests check_b40bb51e2733_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《青海省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101a43ca5d06
原文节选
第三条（节选）　本条例所称城市规划区，是指城市市区、近郊区以及城市行政区域内因城市建设和发展需要实行规划控制的区域。
定义的属类与限定语核对
-/
def check_fbe7b8f32a14_3 : Rule :=
  ⟨"城市规划区", "城市市区、近郊区以及城市行政区域内因城市建设和发展需要实行规划控制", "区域", []⟩
theorem rule_fbe7b8f32a14_3 (e : Evidence) :
    review check_fbe7b8f32a14_3 e = .matched ↔ fits check_fbe7b8f32a14_3 e :=
  matched_iff check_fbe7b8f32a14_3 e
example : tests check_fbe7b8f32a14_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《青海省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174102745f95a16
原文节选
第二条（节选）　本条例所称的绿化，是指在宜林、宜草的区域，因地制宜地植树种草，恢复和增加植被，保护林草资源，改善生态环境的行为。
定义的属类与限定语核对
-/
def check_485e4db4bdc5_2 : Rule :=
  ⟨"绿化", "在宜林、宜草的区域，因地制宜地植树种草，恢复和增加植被，保护林草资源，改善生态环境", "行为", []⟩
theorem rule_485e4db4bdc5_2 (e : Evidence) :
    review check_485e4db4bdc5_2 e = .matched ↔ fits check_485e4db4bdc5_2 e :=
  matched_iff check_485e4db4bdc5_2 e
example : tests check_485e4db4bdc5_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文节选
第六十二条（节选）　本条例所称邮政普遍服务，是指邮政企业按照国家规定的业务范围、服务标准，以合理的资费标准，为中华人民共和国境内所有用户持续提供的邮政服务。
定义的属类与限定语核对
-/
def check_66dc5d6ff3a0_62 : Rule :=
  ⟨"邮政普遍服务", "邮政企业按照国家规定的业务范围、服务标准，以合理的资费标准，为中华人民共和国境内所有用户持续提供", "邮政服务", []⟩
theorem rule_66dc5d6ff3a0_62 (e : Evidence) :
    review check_66dc5d6ff3a0_62 e = .matched ↔ fits check_66dc5d6ff3a0_62 e :=
  matched_iff check_66dc5d6ff3a0_62 e
example : tests check_66dc5d6ff3a0_62 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement

import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《盐城市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7370494e0c9e
原文节选
第五十四条（节选）　市、县（市、区）人民政府及其有关部门应当按照鼓励创新、确保质量和安全的原则，
并列原则分项复核
-/
def check_6933ba02e798_54 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门应当", "按照", "鼓励创新", "确保质量和安全", []⟩
theorem rule_6933ba02e798_54 (e : Evidence) :
    review check_6933ba02e798_54 e = .met ↔ confirmed check_6933ba02e798_54 e :=
  met_iff check_6933ba02e798_54 e
example : tests check_6933ba02e798_54 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《盐城市海洋经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b9010836ccd
原文节选
第三条（节选）　发展海洋经济应当坚持陆海统筹、河海联动，遵循创新引领、绿色低碳、开放合作的原则。
多项原则分项复核
-/
def check_a50627bafb6b_3 : Rule :=
  ⟨"发展海洋经济应当坚持陆海统筹、河海联动，", "遵循", "创新引领", "绿色低碳", ["开放合作"]⟩
theorem rule_a50627bafb6b_3 (e : Evidence) :
    review check_a50627bafb6b_3 e = .met ↔ confirmed check_a50627bafb6b_3 e :=
  met_iff check_a50627bafb6b_3 e
example : tests check_a50627bafb6b_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《盐城市革命遗址和纪念设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a3ca8d5f06bd
原文节选
第四条（节选）　革命遗址和纪念设施保护应当遵循保护为主、抢救第一、统筹管理、合理利用的原则。
多项原则分项复核
-/
def check_5af94f86c7f5_4 : Rule :=
  ⟨"革命遗址和纪念设施保护应当", "遵循", "保护为主", "抢救第一", ["统筹管理", "合理利用"]⟩
theorem rule_5af94f86c7f5_4 (e : Evidence) :
    review check_5af94f86c7f5_4 e = .met ↔ confirmed check_5af94f86c7f5_4 e :=
  met_iff check_5af94f86c7f5_4 e
example : tests check_5af94f86c7f5_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《盐城市饮用水安全保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6a8813702ee
原文节选
第四条（节选）　饮用水安全保护遵循统一规划、联动监管、保障供给、倡导节约的原则。
多项原则分项复核
-/
def check_10e8fa9cbdc0_4 : Rule :=
  ⟨"饮用水安全保护", "遵循", "统一规划", "联动监管", ["保障供给", "倡导节约"]⟩
theorem rule_10e8fa9cbdc0_4 (e : Evidence) :
    review check_10e8fa9cbdc0_4 e = .met ↔ confirmed check_10e8fa9cbdc0_4 e :=
  met_iff check_10e8fa9cbdc0_4 e
example : tests check_10e8fa9cbdc0_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《盐城市黄海湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d7e3ed271c
原文节选
第四条（节选）　黄海湿地保护遵循统筹规划、全面保护、科学修复、合理利用、可持续发展的原则。
多项原则分项复核
-/
def check_621d53efe274_4 : Rule :=
  ⟨"黄海湿地保护", "遵循", "统筹规划", "全面保护", ["科学修复", "合理利用", "可持续发展"]⟩
theorem rule_621d53efe274_4 (e : Evidence) :
    review check_621d53efe274_4 e = .met ↔ confirmed check_621d53efe274_4 e :=
  met_iff check_621d53efe274_4 e
example : tests check_621d53efe274_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

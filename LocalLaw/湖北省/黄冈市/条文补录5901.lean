import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《黄冈市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a0045eb2c29
原文节选
第五条（节选）　古树名木保护管理工作坚持中国共产党的领导，坚持保护第一、合理利用、分级管理的原则，
多项原则分项复核
-/
def check_0a9fe1ffa936_5 : Rule :=
  ⟨"古树名木保护管理工作坚持中国共产党的领导，", "坚持", "保护第一", "合理利用", ["分级管理"]⟩
theorem rule_0a9fe1ffa936_5 (e : Evidence) :
    review check_0a9fe1ffa936_5 e = .met ↔ confirmed check_0a9fe1ffa936_5 e :=
  met_iff check_0a9fe1ffa936_5 e
example : tests check_0a9fe1ffa936_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《黄冈市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c8f7f53e20a6
原文节选
第四条（节选）　城市公共交通的发展，应当坚持中国共产党的领导，遵循政府主导、统筹规划、优先发展、便捷高效、安全舒适、智能环保的原则。
多项原则分项复核
-/
def check_828faf43a59b_4 : Rule :=
  ⟨"城市公共交通的发展，应当坚持中国共产党的领导，", "遵循", "政府主导", "统筹规划", ["优先发展", "便捷高效", "安全舒适", "智能环保"]⟩
theorem rule_828faf43a59b_4 (e : Evidence) :
    review check_828faf43a59b_4 e = .met ↔ confirmed check_828faf43a59b_4 e :=
  met_iff check_828faf43a59b_4 e
example : tests check_828faf43a59b_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《黄冈市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047521eaa3308
原文节选
第四条（节选）　畜禽养殖污染防治，坚持科学规划、预防为主、防治结合、污染担责的原则，
多项原则分项复核
-/
def check_6d3924ce6023_4 : Rule :=
  ⟨"畜禽养殖污染防治，", "坚持", "科学规划", "预防为主", ["防治结合", "污染担责"]⟩
theorem rule_6d3924ce6023_4 (e : Evidence) :
    review check_6d3924ce6023_4 e = .met ↔ confirmed check_6d3924ce6023_4 e :=
  met_iff check_6d3924ce6023_4 e
example : tests check_6d3924ce6023_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

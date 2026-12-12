import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《龙岩市奇和洞遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d370f5df33a0a
原文节选
第四条（节选）　奇和洞遗址的保护应当坚持保护为主、抢救第一、合理利用、加强管理的原则，
多项原则分项复核
-/
def check_dc40a8f26159_4 : Rule :=
  ⟨"奇和洞遗址的保护应当", "坚持", "保护为主", "抢救第一", ["合理利用", "加强管理"]⟩
theorem rule_dc40a8f26159_4 (e : Evidence) :
    review check_dc40a8f26159_4 e = .met ↔ confirmed check_dc40a8f26159_4 e :=
  met_iff check_dc40a8f26159_4 e
example : tests check_dc40a8f26159_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《龙岩市奇和洞遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d370f5df33a0a
原文节选
第十九条（节选）　奇和洞国家考古遗址公园的建设，应当严格按照奇和洞遗址保护规划，遵循有利于遗址保护、展示与利用的原则，
并列原则分项复核
-/
def check_dc40a8f26159_19 : Rule :=
  ⟨"奇和洞国家考古遗址公园的建设，应当严格按照奇和洞遗址保护规划，", "遵循", "有利于遗址保护", "展示与利用", []⟩
theorem rule_dc40a8f26159_19 (e : Evidence) :
    review check_dc40a8f26159_19 e = .met ↔ confirmed check_dc40a8f26159_19 e :=
  met_iff check_dc40a8f26159_19 e
example : tests check_dc40a8f26159_19 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《龙岩市实施林长制条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a060e64960ccb
原文节选
第三条（节选）　实施林长制应当坚持生态优先、保护为主，坚持绿色发展、生态惠民，坚持问题导向、因地制宜，坚持党委领导、部门联动的原则，
并列原则分项复核
-/
def check_76674ea6bbe2_3 : Rule :=
  ⟨"实施林长制应当坚持生态优先、保护为主，坚持绿色发展、生态惠民，坚持问题导向、因地制宜，", "坚持", "党委领导", "部门联动", []⟩
theorem rule_76674ea6bbe2_3 (e : Evidence) :
    review check_76674ea6bbe2_3 e = .met ↔ confirmed check_76674ea6bbe2_3 e :=
  met_iff check_76674ea6bbe2_3 e
example : tests check_76674ea6bbe2_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《龙岩市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7af4e40aff
原文节选
第四条（节选）　扬尘污染防治应当坚持源头治理、预防为主、防治结合、强化监管、损害担责的原则，
多项原则分项复核
-/
def check_87d2ab12bcb9_4 : Rule :=
  ⟨"扬尘污染防治应当", "坚持", "源头治理", "预防为主", ["防治结合", "强化监管", "损害担责"]⟩
theorem rule_87d2ab12bcb9_4 (e : Evidence) :
    review check_87d2ab12bcb9_4 e = .met ↔ confirmed check_87d2ab12bcb9_4 e :=
  met_iff check_87d2ab12bcb9_4 e
example : tests check_87d2ab12bcb9_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《龙岩市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cf74f701e
原文节选
第四条（节选）　红色文化遗存的保护，应当坚持保护为主、抢救第一、科学规划、合理利用的原则，
多项原则分项复核
-/
def check_099bab24fe28_4 : Rule :=
  ⟨"红色文化遗存的保护，应当", "坚持", "保护为主", "抢救第一", ["科学规划", "合理利用"]⟩
theorem rule_099bab24fe28_4 (e : Evidence) :
    review check_099bab24fe28_4 e = .met ↔ confirmed check_099bab24fe28_4 e :=
  met_iff check_099bab24fe28_4 e
example : tests check_099bab24fe28_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

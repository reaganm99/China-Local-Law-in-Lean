import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《宜宾市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475508fc74d7
原文节选
第三条（节选）　地下管线管理遵循政府主导、统一规划、统筹建设、分工负责、信息共享、保障安全、节约资源的原则。
多项原则分项复核
-/
def check_5791222809b9_3 : Rule :=
  ⟨"地下管线管理", "遵循", "政府主导", "统一规划", ["统筹建设", "分工负责", "信息共享", "保障安全", "节约资源"]⟩
theorem rule_5791222809b9_3 (e : Evidence) :
    review check_5791222809b9_3 e = .met ↔ confirmed check_5791222809b9_3 e :=
  met_iff check_5791222809b9_3 e
example : tests check_5791222809b9_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《宜宾市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca557bf22558e
原文节选
第四十六条（节选）　县级人民政府按照因地制宜、切实可行的原则，
并列原则分项复核
-/
def check_861b96fa9ff0_46 : Rule :=
  ⟨"县级人民政府", "按照", "因地制宜", "切实可行", []⟩
theorem rule_861b96fa9ff0_46 (e : Evidence) :
    review check_861b96fa9ff0_46 e = .met ↔ confirmed check_861b96fa9ff0_46 e :=
  met_iff check_861b96fa9ff0_46 e
example : tests check_861b96fa9ff0_46 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《宜宾市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada01835a0a28e238d8
原文节选
第三十一条（节选）　县级人民政府按照因地制宜、切实可行的原则，
并列原则分项复核
-/
def check_2cebf5a3fb07_31 : Rule :=
  ⟨"县级人民政府", "按照", "因地制宜", "切实可行", []⟩
theorem rule_2cebf5a3fb07_31 (e : Evidence) :
    review check_2cebf5a3fb07_31 e = .met ↔ confirmed check_2cebf5a3fb07_31 e :=
  met_iff check_2cebf5a3fb07_31 e
example : tests check_2cebf5a3fb07_31 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《宜宾市翠屏山保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047541a9774b2
原文节选
第九条（节选）　翠屏山总体规划应当坚持有利于保护和改善生态环境、可持续利用的原则，
并列原则分项复核
-/
def check_17c773133541_9 : Rule :=
  ⟨"翠屏山总体规划应当", "坚持", "有利于保护和改善生态环境", "可持续利用", []⟩
theorem rule_17c773133541_9 (e : Evidence) :
    review check_17c773133541_9 e = .met ↔ confirmed check_17c773133541_9 e :=
  met_iff check_17c773133541_9 e
example : tests check_17c773133541_9 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《宜宾市蜀南竹海风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0475528d2338f
原文节选
第三条（节选）　蜀南竹海风景名胜区的保护管理，遵循科学规划、统一管理、严格保护、永续利用的原则。
多项原则分项复核
-/
def check_f07a1a038f03_3 : Rule :=
  ⟨"蜀南竹海风景名胜区的保护管理，", "遵循", "科学规划", "统一管理", ["严格保护", "永续利用"]⟩
theorem rule_f07a1a038f03_3 (e : Evidence) :
    review check_f07a1a038f03_3 e = .met ↔ confirmed check_f07a1a038f03_3 e :=
  met_iff check_f07a1a038f03_3 e
example : tests check_f07a1a038f03_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

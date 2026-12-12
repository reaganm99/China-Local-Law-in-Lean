import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《连云港市滨海湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b389e6e2f
原文节选
第四条（节选）　滨海湿地保护遵循保护优先、科学规划、合理利用和损害担责的原则。
多项原则分项复核
-/
def check_d34e704fd617_4 : Rule :=
  ⟨"滨海湿地保护", "遵循", "保护优先", "科学规划", ["合理利用和损害担责"]⟩
theorem rule_d34e704fd617_4 (e : Evidence) :
    review check_d34e704fd617_4 e = .met ↔ confirmed check_d34e704fd617_4 e :=
  met_iff check_d34e704fd617_4 e
example : tests check_d34e704fd617_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《连云港市石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a9d47c527cd
原文节选
第四条（节选）　石刻保护工作坚持保护为主、抢救第一、统筹规划、突出重点的原则，
多项原则分项复核
-/
def check_8d82ef973d90_4 : Rule :=
  ⟨"石刻保护工作", "坚持", "保护为主", "抢救第一", ["统筹规划", "突出重点"]⟩
theorem rule_8d82ef973d90_4 (e : Evidence) :
    review check_8d82ef973d90_4 e = .met ↔ confirmed check_8d82ef973d90_4 e :=
  met_iff check_8d82ef973d90_4 e
example : tests check_8d82ef973d90_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《连云港石化产业基地高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185851ee7b01616
原文节选
第三条（节选）　石化产业基地应当遵循新发展理念，坚持绿色低碳、智慧安全、开放创新、协调发展的原则，
多项原则分项复核
-/
def check_b1fcfe8310a3_3 : Rule :=
  ⟨"石化产业基地应当遵循新发展理念，", "坚持", "绿色低碳", "智慧安全", ["开放创新", "协调发展"]⟩
theorem rule_b1fcfe8310a3_3 (e : Evidence) :
    review check_b1fcfe8310a3_3 e = .met ↔ confirmed check_b1fcfe8310a3_3 e :=
  met_iff check_b1fcfe8310a3_3 e
example : tests check_b1fcfe8310a3_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《连云港石化产业基地高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e0185851ee7b01616
原文节选
第十九条（节选）　石化产业基地安全生产工作遵循党政同责、一岗双责、齐抓共管、失职追责的原则，
多项原则分项复核
-/
def check_b1fcfe8310a3_19 : Rule :=
  ⟨"石化产业基地安全生产工作", "遵循", "党政同责", "一岗双责", ["齐抓共管", "失职追责"]⟩
theorem rule_b1fcfe8310a3_19 (e : Evidence) :
    review check_b1fcfe8310a3_19 e = .met ↔ confirmed check_b1fcfe8310a3_19 e :=
  met_iff check_b1fcfe8310a3_19 e
example : tests check_b1fcfe8310a3_19 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

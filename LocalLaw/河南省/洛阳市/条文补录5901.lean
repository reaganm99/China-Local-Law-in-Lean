import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《洛阳市二里头遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018382ff2f364c8d
原文节选
第三条（节选）　二里头遗址保护工作应当遵循保护为主、抢救第一、合理利用、加强管理的原则，
多项原则分项复核
-/
def check_025ef944d995_3 : Rule :=
  ⟨"二里头遗址保护工作应当", "遵循", "保护为主", "抢救第一", ["合理利用", "加强管理"]⟩
theorem rule_025ef944d995_3 (e : Evidence) :
    review check_025ef944d995_3 e = .met ↔ confirmed check_025ef944d995_3 e :=
  met_iff check_025ef944d995_3 e
example : tests check_025ef944d995_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《洛阳市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715897d32743
原文节选
第四条（节选）　本市停车管理工作坚持政府主导、统筹规划、共治共享、市场运作、高效便民的原则。
多项原则分项复核
-/
def check_baf0b35fe86c_4 : Rule :=
  ⟨"本市停车管理工作", "坚持", "政府主导", "统筹规划", ["共治共享", "市场运作", "高效便民"]⟩
theorem rule_baf0b35fe86c_4 (e : Evidence) :
    review check_baf0b35fe86c_4 e = .met ↔ confirmed check_baf0b35fe86c_4 e :=
  met_iff check_baf0b35fe86c_4 e
example : tests check_baf0b35fe86c_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《洛阳市关林保护条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715620dc272a
原文节选
第三条（节选）　关林保护工作应当遵循保护为主、科学规划、分级管理、合理利用的原则，
多项原则分项复核
-/
def check_d1fe0527a545_3 : Rule :=
  ⟨"关林保护工作应当", "遵循", "保护为主", "科学规划", ["分级管理", "合理利用"]⟩
theorem rule_d1fe0527a545_3 (e : Evidence) :
    review check_d1fe0527a545_3 e = .met ↔ confirmed check_d1fe0527a545_3 e :=
  met_iff check_d1fe0527a545_3 e
example : tests check_d1fe0527a545_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《洛阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec29e47959ad
原文节选
第三条（节选）　养犬管理遵循严格限制、严格管理、限管结合的原则。
多项原则分项复核
-/
def check_9b3fd1a20095_3 : Rule :=
  ⟨"养犬管理", "遵循", "严格限制", "严格管理", ["限管结合"]⟩
theorem rule_9b3fd1a20095_3 (e : Evidence) :
    review check_9b3fd1a20095_3 e = .met ↔ confirmed check_9b3fd1a20095_3 e :=
  met_iff check_9b3fd1a20095_3 e
example : tests check_9b3fd1a20095_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《洛阳市县乡公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ee98e7e64
原文节选
第四条（节选）　县乡公路养护管理实行统一领导、行业管理、分级养护的原则。
多项原则分项复核
-/
def check_488d2070ba75_4 : Rule :=
  ⟨"县乡公路养护管理", "实行", "统一领导", "行业管理", ["分级养护"]⟩
theorem rule_488d2070ba75_4 (e : Evidence) :
    review check_488d2070ba75_4 e = .met ↔ confirmed check_488d2070ba75_4 e :=
  met_iff check_488d2070ba75_4 e
example : tests check_488d2070ba75_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《洛阳市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8b23927f9
原文节选
第五条（节选）　城市公共交通应当遵循统筹规划、政府主导、积极扶持、规范经营、方便群众的原则，
多项原则分项复核
-/
def check_f26ccb379476_5 : Rule :=
  ⟨"城市公共交通应当", "遵循", "统筹规划", "政府主导", ["积极扶持", "规范经营", "方便群众"]⟩
theorem rule_f26ccb379476_5 (e : Evidence) :
    review check_f26ccb379476_5 e = .met ↔ confirmed check_f26ccb379476_5 e :=
  met_iff check_f26ccb379476_5 e
example : tests check_f26ccb379476_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《洛阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359
原文节选
第四条（节选）　城市轨道交通属于市政公用事业，遵循政府主导、政策扶持、统筹规划、优先发展、安全运营、规范服务的原则。
多项原则分项复核
-/
def check_cbeff2c52096_4 : Rule :=
  ⟨"城市轨道交通属于市政公用事业，", "遵循", "政府主导", "政策扶持", ["统筹规划", "优先发展", "安全运营", "规范服务"]⟩
theorem rule_cbeff2c52096_4 (e : Evidence) :
    review check_cbeff2c52096_4 e = .met ↔ confirmed check_cbeff2c52096_4 e :=
  met_iff check_cbeff2c52096_4 e
example : tests check_cbeff2c52096_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《洛阳市村级道路管理养护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f84bbf38e1
原文节选
第四条（节选）　村级道路管理养护实行政府主管、行业指导、村级养护的原则，
多项原则分项复核
-/
def check_51c67d151935_4 : Rule :=
  ⟨"村级道路管理养护", "实行", "政府主管", "行业指导", ["村级养护"]⟩
theorem rule_51c67d151935_4 (e : Evidence) :
    review check_51c67d151935_4 e = .met ↔ confirmed check_51c67d151935_4 e :=
  met_iff check_51c67d151935_4 e
example : tests check_51c67d151935_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《洛阳市森林公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853ee1d137d
原文节选
第四条（节选）　森林公园的规划、建设、经营和管理，贯彻生态优先与生态效益、经济效益、社会效益相统一的方针，坚持严格保护、统一规划、合理开发、永续利用的原则。
多项原则分项复核
-/
def check_1e94a356f417_4 : Rule :=
  ⟨"森林公园的规划、建设、经营和管理，贯彻生态优先与生态效益、经济效益、社会效益相统一的方针，", "坚持", "严格保护", "统一规划", ["合理开发", "永续利用"]⟩
theorem rule_1e94a356f417_4 (e : Evidence) :
    review check_1e94a356f417_4 e = .met ↔ confirmed check_1e94a356f417_4 e :=
  met_iff check_1e94a356f417_4 e
example : tests check_1e94a356f417_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《洛阳市民宿业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efad10c35a43
原文节选
第四条（节选）　民宿业发展坚持政府引导、市场运作、全域统筹、突出特色的原则，
多项原则分项复核
-/
def check_b15aa76890a7_4 : Rule :=
  ⟨"民宿业发展", "坚持", "政府引导", "市场运作", ["全域统筹", "突出特色"]⟩
theorem rule_b15aa76890a7_4 (e : Evidence) :
    review check_b15aa76890a7_4 e = .met ↔ confirmed check_b15aa76890a7_4 e :=
  met_iff check_b15aa76890a7_4 e
example : tests check_b15aa76890a7_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

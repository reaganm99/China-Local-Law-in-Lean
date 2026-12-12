import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《威海市城市国际化促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0a6d0f1175
原文节选
第四十三条（节选）　市、区（县级市）人民政府应当坚持市场化、法治化、国际化原则，
多项原则分项复核
-/
def check_7ab13944d29f_43 : Rule :=
  ⟨"市、区（县级市）人民政府应当", "坚持", "市场化", "法治化", ["国际化"]⟩
theorem rule_7ab13944d29f_43 (e : Evidence) :
    review check_7ab13944d29f_43 e = .met ↔ confirmed check_7ab13944d29f_43 e :=
  met_iff check_7ab13944d29f_43 e
example : tests check_7ab13944d29f_43 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《威海市文登西洋参保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c548600c55486
原文节选
第三条（节选）　文登西洋参保护和发展遵循生态优先、质量为本、品牌引领、产业融合的原则。
多项原则分项复核
-/
def check_f1b72052fde5_3 : Rule :=
  ⟨"文登西洋参保护和发展", "遵循", "生态优先", "质量为本", ["品牌引领", "产业融合"]⟩
theorem rule_f1b72052fde5_3 (e : Evidence) :
    review check_f1b72052fde5_3 e = .met ↔ confirmed check_f1b72052fde5_3 e :=
  met_iff check_f1b72052fde5_3 e
example : tests check_f1b72052fde5_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《威海市气瓶安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb018635325f8b26d3
原文节选
第三条（节选）　气瓶安全管理工作应当树牢人民至上的安全发展理念，坚持安全第一、预防为主、闭环管理、综合治理的原则，
多项原则分项复核
-/
def check_1dd54055c470_3 : Rule :=
  ⟨"气瓶安全管理工作应当树牢人民至上的安全发展理念，", "坚持", "安全第一", "预防为主", ["闭环管理", "综合治理"]⟩
theorem rule_1dd54055c470_3 (e : Evidence) :
    review check_1dd54055c470_3 e = .met ↔ confirmed check_1dd54055c470_3 e :=
  met_iff check_1dd54055c470_3 e
example : tests check_1dd54055c470_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《威海市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6f63be180de0
原文节选
第三条（节选）　海上交通安全管理遵循以人为本、安全第一、预防为主、综合治理的原则，
多项原则分项复核
-/
def check_8fc48d1f0467_3 : Rule :=
  ⟨"海上交通安全管理", "遵循", "以人为本", "安全第一", ["预防为主", "综合治理"]⟩
theorem rule_8fc48d1f0467_3 (e : Evidence) :
    review check_8fc48d1f0467_3 e = .met ↔ confirmed check_8fc48d1f0467_3 e :=
  met_iff check_8fc48d1f0467_3 e
example : tests check_8fc48d1f0467_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《威海市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a024047df768ce
原文节选
第三条（节选）　向陆地一侧延伸的滨海陆地的范围根据保护区域的实际情况，按照生态优先、应保尽保、优化结构、强化管控的原则，
多项原则分项复核
-/
def check_329ec2c4b1d8_3 : Rule :=
  ⟨"向陆地一侧延伸的滨海陆地的范围根据保护区域的实际情况，", "按照", "生态优先", "应保尽保", ["优化结构", "强化管控"]⟩
theorem rule_329ec2c4b1d8_3 (e : Evidence) :
    review check_329ec2c4b1d8_3 e = .met ↔ confirmed check_329ec2c4b1d8_3 e :=
  met_iff check_329ec2c4b1d8_3 e
example : tests check_329ec2c4b1d8_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《威海市精致城市建设条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd453b653fb
原文节选
第十六条（节选）　市、区（县级市）人民政府应当本着节俭、实用、美观的原则，
多项原则分项复核
-/
def check_a351da003a05_16 : Rule :=
  ⟨"市、区（县级市）人民政府应当", "本着", "节俭", "实用", ["美观"]⟩
theorem rule_a351da003a05_16 (e : Evidence) :
    review check_a351da003a05_16 e = .met ↔ confirmed check_a351da003a05_16 e :=
  met_iff check_a351da003a05_16 e
example : tests check_a351da003a05_16 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《威海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a10452e5453ce
原文节选
第三十八条（节选）　市、区（县级市）人民政府应当根据当地经济发展水平和水资源状况，在确保居民基本生活用水的基础上，按照补偿成本、合理收益、优质优价、公平负担的原则，
多项原则分项复核
-/
def check_96c2df1d4fe3_38 : Rule :=
  ⟨"市、区（县级市）人民政府应当根据当地经济发展水平和水资源状况，在确保居民基本生活用水的基础上，", "按照", "补偿成本", "合理收益", ["优质优价", "公平负担"]⟩
theorem rule_96c2df1d4fe3_38 (e : Evidence) :
    review check_96c2df1d4fe3_38 e = .met ↔ confirmed check_96c2df1d4fe3_38 e :=
  met_iff check_96c2df1d4fe3_38 e
example : tests check_96c2df1d4fe3_38 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

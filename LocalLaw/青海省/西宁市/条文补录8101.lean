import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《西宁市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ab07ea0f6f61
原文节选
第十七条（节选）　市、县（区）园林绿化行政主管部门应当对城市园林绿化工程进行质量监督管理。
对字限定与同案行为核对
-/
def check_1afd785b7837_17 : Rule :=
  ⟨"市、县（区）园林绿化行政主管部门", false, .regarding, "城市园林绿化工程", "进行", "质量监督管理"⟩
theorem rule_1afd785b7837_17 (e : Evidence) :
    review check_1afd785b7837_17 e = .matched ↔ confirmed check_1afd785b7837_17 e :=
  matched_iff check_1afd785b7837_17 e
example : tests check_1afd785b7837_17 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《西宁市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b59eb9a10e3
原文节选
第二十二条（节选）　市人民政府自然资源规划、生态环境、水务、农业农村、林草等主管部门应当与本级检察机关建立生态环境损害赔偿与生态环境公益诉讼衔接机制，
与字限定与同案行为核对
-/
def check_666ea80f18bf_22 : Rule :=
  ⟨"市人民政府自然资源规划、生态环境、水务、农业农村、林草等主管部门", false, .withParty, "本级检察机关", "建立", "生态环境损害赔偿与生态环境公益诉讼衔接机制"⟩
theorem rule_666ea80f18bf_22 (e : Evidence) :
    review check_666ea80f18bf_22 e = .matched ↔ confirmed check_666ea80f18bf_22 e :=
  matched_iff check_666ea80f18bf_22 e
example : tests check_666ea80f18bf_22 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《西宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3135f2c44fb
原文节选
第十八条（节选）　电梯使用单位是电梯使用安全的责任主体，应当对电梯的使用安全负责。
对字限定与同案行为核对
-/
def check_fa6a11f072a8_18 : Rule :=
  ⟨"电梯使用单位是电梯使用安全的责任主体，", false, .regarding, "电梯的使用安全", "负责", ""⟩
theorem rule_fa6a11f072a8_18 (e : Evidence) :
    review check_fa6a11f072a8_18 e = .matched ↔ confirmed check_fa6a11f072a8_18 e :=
  matched_iff check_fa6a11f072a8_18 e
example : tests check_fa6a11f072a8_18 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《西宁市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179fa57500e0750
原文节选
第十八条（节选）　从事餐厨垃圾收集、运输服务企业应当与餐厨垃圾产生单位签订餐厨垃圾委托收集、运输协议，
与字限定与同案行为核对
-/
def check_d4c7f8dc6bba_18 : Rule :=
  ⟨"从事餐厨垃圾收集、运输服务企业", false, .withParty, "餐厨垃圾产生单位", "签订", "餐厨垃圾委托收集、运输协议"⟩
theorem rule_d4c7f8dc6bba_18 (e : Evidence) :
    review check_d4c7f8dc6bba_18 e = .matched ↔ confirmed check_d4c7f8dc6bba_18 e :=
  matched_iff check_d4c7f8dc6bba_18 e
example : tests check_d4c7f8dc6bba_18 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement

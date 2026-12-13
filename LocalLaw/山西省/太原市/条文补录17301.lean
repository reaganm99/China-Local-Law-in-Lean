import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《太原市动物和动物产品检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cc1313cd022cd
原文节选
第三条（节选）　本条例所称动物，是指家畜家禽和人工饲养、捕获的其他动物。
地方用语在完整释义下的个案归类
-/
def check_6db6170ec30e_3 : Rule :=
  ⟨"动物", "家畜家禽和人工饲养、捕获的其他动物"⟩
theorem rule_6db6170ec30e_3 (e : Review) :
    assess check_6db6170ec30e_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_6db6170ec30e_3.term = .yes ∧
      ((e.description check_6db6170ec30e_3.meaning = .yes ∧ e.usage check_6db6170ec30e_3.term = .no) ∨
       (e.description check_6db6170ec30e_3.meaning = .no ∧ e.usage check_6db6170ec30e_3.term = .yes)) :=
  conflict_iff check_6db6170ec30e_3 e
example : tests check_6db6170ec30e_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《太原市医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177f73d9ced0ee6
原文节选
第五十四条（节选）　本条例所称医疗急救，是指对急、危、重症患者以及灾害性、突发性事件伤病员进行的院前医疗急救、院内医疗急救和社会急救活动。
地方用语在完整释义下的个案归类
-/
def check_02613bc8e383_54 : Rule :=
  ⟨"医疗急救", "对急、危、重症患者以及灾害性、突发性事件伤病员进行的院前医疗急救、院内医疗急救和社会急救活动"⟩
theorem rule_02613bc8e383_54 (e : Review) :
    assess check_02613bc8e383_54 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_02613bc8e383_54.term = .yes ∧
      ((e.description check_02613bc8e383_54.meaning = .yes ∧ e.usage check_02613bc8e383_54.term = .no) ∨
       (e.description check_02613bc8e383_54.meaning = .no ∧ e.usage check_02613bc8e383_54.term = .yes)) :=
  conflict_iff check_02613bc8e383_54 e
example : tests check_02613bc8e383_54 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《太原市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a8170192273de04209ef
原文节选
第二十八条（节选）　本条例所称防雷装置，是指接闪器、引下线、接地装置、电涌保护器及其连接导体等构成的，用以防御雷电灾害的设施或者系统。
地方用语在完整释义下的个案归类
-/
def check_16545f4b3045_28 : Rule :=
  ⟨"防雷装置", "接闪器、引下线、接地装置、电涌保护器及其连接导体等构成的，用以防御雷电灾害的设施或者系统"⟩
theorem rule_16545f4b3045_28 (e : Review) :
    assess check_16545f4b3045_28 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_16545f4b3045_28.term = .yes ∧
      ((e.description check_16545f4b3045_28.meaning = .yes ∧ e.usage check_16545f4b3045_28.term = .no) ∨
       (e.description check_16545f4b3045_28.meaning = .no ∧ e.usage check_16545f4b3045_28.term = .yes)) :=
  conflict_iff check_16545f4b3045_28 e
example : tests check_16545f4b3045_28 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《临夏回族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dc5bdfa56140
原文节选
第四十八条（节选）　本条例所称的养犬人是指饲养犬只的单位或者个人。
本法规术语与完整定义的双向比对
-/
def check_3ff74e0b5e16_48 : Rule :=
  ⟨"养犬人", "饲养犬只的单位或者个人"⟩
theorem rule_3ff74e0b5e16_48 (e : Review) :
    assess check_3ff74e0b5e16_48 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3ff74e0b5e16_48.term = .yes ∧
      ((e.description check_3ff74e0b5e16_48.meaning = .yes ∧ e.usage check_3ff74e0b5e16_48.term = .no) ∨
       (e.description check_3ff74e0b5e16_48.meaning = .no ∧ e.usage check_3ff74e0b5e16_48.term = .yes)) :=
  conflict_iff check_3ff74e0b5e16_48 e
example : tests check_3ff74e0b5e16_48 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《临夏回族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b04570f4a07f1
原文节选
第三条（节选）　本条例所称古树，是指树龄一百年以上的树木。
本法规术语与完整定义的双向比对
-/
def check_c4951651c347_3 : Rule :=
  ⟨"古树", "树龄一百年以上的树木"⟩
theorem rule_c4951651c347_3 (e : Review) :
    assess check_c4951651c347_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c4951651c347_3.term = .yes ∧
      ((e.description check_c4951651c347_3.meaning = .yes ∧ e.usage check_c4951651c347_3.term = .no) ∨
       (e.description check_c4951651c347_3.meaning = .no ∧ e.usage check_c4951651c347_3.term = .yes)) :=
  conflict_iff check_c4951651c347_3 e
example : tests check_c4951651c347_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《临夏回族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b04570f4a07f1
原文节选
第四条（节选）　本条例所称名木，是指珍贵、稀有或者具有重要历史价值、纪念意义、科研价值的树木。
本法规术语与完整定义的双向比对
-/
def check_c4951651c347_4 : Rule :=
  ⟨"名木", "珍贵、稀有或者具有重要历史价值、纪念意义、科研价值的树木"⟩
theorem rule_c4951651c347_4 (e : Review) :
    assess check_c4951651c347_4 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c4951651c347_4.term = .yes ∧
      ((e.description check_c4951651c347_4.meaning = .yes ∧ e.usage check_c4951651c347_4.term = .no) ∨
       (e.description check_c4951651c347_4.meaning = .no ∧ e.usage check_c4951651c347_4.term = .yes)) :=
  conflict_iff check_c4951651c347_4 e
example : tests check_c4951651c347_4 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《临夏回族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b04570f4a07f1
原文节选
第五条（节选）　本条例所称古树后续资源，是指树龄在八十年以上不满一百年的树木。
本法规术语与完整定义的双向比对
-/
def check_c4951651c347_5 : Rule :=
  ⟨"古树后续资源", "树龄在八十年以上不满一百年的树木"⟩
theorem rule_c4951651c347_5 (e : Review) :
    assess check_c4951651c347_5 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c4951651c347_5.term = .yes ∧
      ((e.description check_c4951651c347_5.meaning = .yes ∧ e.usage check_c4951651c347_5.term = .no) ∨
       (e.description check_c4951651c347_5.meaning = .no ∧ e.usage check_c4951651c347_5.term = .yes)) :=
  conflict_iff check_c4951651c347_5 e
example : tests check_c4951651c347_5 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《临夏回族自治州城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b723a9576cea
原文节选
第三条（节选）　本条例所称机动车停车设施，是指供机动车停放的露天或者室内（含地上和地下）场所，包括公共停车场（库）、专用停车场（库）、道路临时停车泊位以及临时停车场。
本法规术语与完整定义的双向比对
-/
def check_2801b7164ddf_3 : Rule :=
  ⟨"机动车停车设施", "供机动车停放的露天或者室内（含地上和地下）场所，包括公共停车场（库）、专用停车场（库）、道路临时停车泊位以及临时停车场"⟩
theorem rule_2801b7164ddf_3 (e : Review) :
    assess check_2801b7164ddf_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_2801b7164ddf_3.term = .yes ∧
      ((e.description check_2801b7164ddf_3.meaning = .yes ∧ e.usage check_2801b7164ddf_3.term = .no) ∨
       (e.description check_2801b7164ddf_3.meaning = .no ∧ e.usage check_2801b7164ddf_3.term = .yes)) :=
  conflict_iff check_2801b7164ddf_3 e
example : tests check_2801b7164ddf_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement

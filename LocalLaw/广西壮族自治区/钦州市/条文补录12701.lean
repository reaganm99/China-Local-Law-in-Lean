import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《钦州市停车场建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b0826802d2ae3
原文节选
第三条（节选）　本条例所称停车场，是指供机动车和非机动车停放的场所，包括公共停车场、专用停车场和道路停车泊位。
本法规术语与完整定义的双向比对
-/
def check_4110ab6fce75_3 : Rule :=
  ⟨"停车场", "供机动车和非机动车停放的场所，包括公共停车场、专用停车场和道路停车泊位"⟩
theorem rule_4110ab6fce75_3 (e : Review) :
    assess check_4110ab6fce75_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_4110ab6fce75_3.term = .yes ∧
      ((e.description check_4110ab6fce75_3.meaning = .yes ∧ e.usage check_4110ab6fce75_3.term = .no) ∨
       (e.description check_4110ab6fce75_3.meaning = .no ∧ e.usage check_4110ab6fce75_3.term = .yes)) :=
  conflict_iff check_4110ab6fce75_3 e
example : tests check_4110ab6fce75_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《钦州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ade82b44f0ef9
原文节选
第五十九条（节选）　本条例所称大件垃圾是指重量超过5千克或体积超过0.2立方米或长度超1米、整体性强需要拆解后方可再利用或进一步处理的床架、床垫、沙发、桌椅、衣（书）柜等废旧生活、办公器具。
本法规术语与完整定义的双向比对
-/
def check_b837ab368e97_59 : Rule :=
  ⟨"大件垃圾", "重量超过5千克或体积超过0.2立方米或长度超1米、整体性强需要拆解后方可再利用或进一步处理的床架、床垫、沙发、桌椅、衣（书）柜等废旧生活、办公器具"⟩
theorem rule_b837ab368e97_59 (e : Review) :
    assess check_b837ab368e97_59 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_b837ab368e97_59.term = .yes ∧
      ((e.description check_b837ab368e97_59.meaning = .yes ∧ e.usage check_b837ab368e97_59.term = .no) ∨
       (e.description check_b837ab368e97_59.meaning = .no ∧ e.usage check_b837ab368e97_59.term = .yes)) :=
  conflict_iff check_b837ab368e97_59 e
example : tests check_b837ab368e97_59 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《钦州市青年水闸东西干渠管理利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa05f7a10697
原文节选
第二条（节选）　本条例所称青年水闸东西干渠是指本市主城区青年水闸东干渠、西干渠（含西总干渠、尖山干渠、康熙岭干渠）及其附属设施。
本法规术语与完整定义的双向比对
-/
def check_47ceeebc13d5_2 : Rule :=
  ⟨"青年水闸东西干渠", "本市主城区青年水闸东干渠、西干渠（含西总干渠、尖山干渠、康熙岭干渠）及其附属设施"⟩
theorem rule_47ceeebc13d5_2 (e : Review) :
    assess check_47ceeebc13d5_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_47ceeebc13d5_2.term = .yes ∧
      ((e.description check_47ceeebc13d5_2.meaning = .yes ∧ e.usage check_47ceeebc13d5_2.term = .no) ∨
       (e.description check_47ceeebc13d5_2.meaning = .no ∧ e.usage check_47ceeebc13d5_2.term = .yes)) :=
  conflict_iff check_47ceeebc13d5_2 e
example : tests check_47ceeebc13d5_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《钦州市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166536c692d03e3
原文节选
第三十四条（节选）　本条例所称饮用水水源调水工程，是指从饮用水水源地通过调水建筑物、输水建筑物引水、输水、配水至需水地的一种水利工程及其配套附属设备设施。
本法规术语与完整定义的双向比对
-/
def check_6f5d7de4f754_34 : Rule :=
  ⟨"饮用水水源调水工程", "从饮用水水源地通过调水建筑物、输水建筑物引水、输水、配水至需水地的一种水利工程及其配套附属设备设施"⟩
theorem rule_6f5d7de4f754_34 (e : Review) :
    assess check_6f5d7de4f754_34 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_6f5d7de4f754_34.term = .yes ∧
      ((e.description check_6f5d7de4f754_34.meaning = .yes ∧ e.usage check_6f5d7de4f754_34.term = .no) ∨
       (e.description check_6f5d7de4f754_34.meaning = .no ∧ e.usage check_6f5d7de4f754_34.term = .yes)) :=
  conflict_iff check_6f5d7de4f754_34 e
example : tests check_6f5d7de4f754_34 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文节选
第二条（节选）　在本市行政区域内制定和实施城乡规划，在城乡规划区内进行各项建设活动，必须遵守本条例。
遵守执行核对
-/
def check_e7117aa80d4e_2 : Rule := ⟨"在本市行政区域内制定和实施城乡规划，在城乡规划区内进行各项建设活动，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_e7117aa80d4e_2 (e : Evidence) :
    review check_e7117aa80d4e_2 e = .unmet ↔ gap check_e7117aa80d4e_2 e :=
  gap_iff check_e7117aa80d4e_2 e
example : tests check_e7117aa80d4e_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《拉萨市塑料购物袋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeb5f8ea15fb
原文节选
第二条（节选）　在本市行政区域内从事生产、运输、仓储、销售和使用塑料购物袋的组织或者个人，应当遵守本条例。
遵守执行核对
-/
def check_2d1ca9f2a705_2 : Rule := ⟨"在本市行政区域内从事生产、运输、仓储、销售和使用塑料购物袋的组织或者个人，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_2d1ca9f2a705_2 (e : Evidence) :
    review check_2d1ca9f2a705_2 e = .unmet ↔ gap check_2d1ca9f2a705_2 e :=
  gap_iff check_2d1ca9f2a705_2 e
example : tests check_2d1ca9f2a705_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《拉萨市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201bee76d2e7e
原文节选
第二条（节选）　凡在本市行政区域内的公共道路、露天公共场所举行集会、游行、示威，必须遵守集会游行示威法、西藏自治区实施办法和本办法。
遵守执行核对
-/
def check_4ea976024e74_2 : Rule := ⟨"凡在本市行政区域内的公共道路、露天公共场所举行集会、游行、示威，", some "本市行政区域内", .observe, "集会游行示威法、西藏自治区实施办法和本办法",
    "集会游行示威法、西藏自治区实施办法和本办法", [], none⟩
theorem rule_4ea976024e74_2 (e : Evidence) :
    review check_4ea976024e74_2 e = .unmet ↔ gap check_4ea976024e74_2 e :=
  gap_iff check_4ea976024e74_2 e
example : tests check_4ea976024e74_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《拉萨市拉鲁湿地国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f78a1f1a23a2
原文节选
第二条（节选）　在拉鲁湿地国家级自然保护区从事各项活动，应当遵守本条例。
遵守执行核对
-/
def check_debea8418514_2 : Rule := ⟨"在拉鲁湿地国家级自然保护区从事各项活动，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_debea8418514_2 (e : Evidence) :
    review check_debea8418514_2 e = .unmet ↔ gap check_debea8418514_2 e :=
  gap_iff check_debea8418514_2 e
example : tests check_debea8418514_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《拉萨市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149acc64b11a6
原文节选
第四条（节选）　机动车停车场的规划、建设、使用和管理应当遵循统筹规划、合理布局、建管并重、多方参与和方便群众的原则。
原则适用核对
-/
def check_a19eb95e29a2_4 : Rule := ⟨"机动车停车场的规划、建设、使用和管理", none, .principle, "统筹规划、合理布局、建管并重、多方参与和方便群众的原则",
    "统筹规划、合理布局、建管并重、多方参与和方便群众的原则", [], none⟩
theorem rule_a19eb95e29a2_4 (e : Evidence) :
    review check_a19eb95e29a2_4 e = .unmet ↔ gap check_a19eb95e29a2_4 e :=
  gap_iff check_a19eb95e29a2_4 e
example : tests check_a19eb95e29a2_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《拉萨市民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b134d27a44b89
原文节选
第二条（节选）　在本市行政区域内推进民族团结进步事业应当遵守本条例。
遵守执行核对
-/
def check_aab9b8466081_2 : Rule := ⟨"在本市行政区域内推进民族团结进步事业", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_aab9b8466081_2 (e : Evidence) :
    review check_aab9b8466081_2 e = .unmet ↔ gap check_aab9b8466081_2 e :=
  gap_iff check_aab9b8466081_2 e
example : tests check_aab9b8466081_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《拉萨市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977c118dc35cb5
原文节选
第三条（节选）　拉萨市行政区域内一切单位和个人，必须遵守本条例。
遵守执行核对
-/
def check_f6f1d07f3e52_3 : Rule := ⟨"拉萨市行政区域内一切单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_f6f1d07f3e52_3 (e : Evidence) :
    review check_f6f1d07f3e52_3 e = .unmet ↔ gap check_f6f1d07f3e52_3 e :=
  gap_iff check_f6f1d07f3e52_3 e
example : tests check_f6f1d07f3e52_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《拉萨市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b756bd6e3ee2
原文节选
第三条（节选）　海绵城市建设管理应当遵循生态为本、自然循环、因地制宜、规划引领、统筹推进、政府主导、社会参与的原则。
原则适用核对
-/
def check_f4b7430b8971_3 : Rule := ⟨"海绵城市建设管理", none, .principle, "生态为本、自然循环、因地制宜、规划引领、统筹推进、政府主导、社会参与的原则",
    "生态为本、自然循环、因地制宜、规划引领、统筹推进、政府主导、社会参与的原则", [], none⟩
theorem rule_f4b7430b8971_3 (e : Evidence) :
    review check_f4b7430b8971_3 e = .unmet ↔ gap check_f4b7430b8971_3 e :=
  gap_iff check_f4b7430b8971_3 e
example : tests check_f4b7430b8971_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文节选
第五十五条（节选）　物业服务收费应当遵循合理、公开以及费用与服务水平相适应的原则。
原则适用核对
-/
def check_6ce3c5d2fad8_55 : Rule := ⟨"物业服务收费", none, .principle, "合理、公开以及费用与服务水平相适应的原则",
    "合理、公开以及费用与服务水平相适应的原则", [], none⟩
theorem rule_6ce3c5d2fad8_55 (e : Evidence) :
    review check_6ce3c5d2fad8_55 e = .unmet ↔ gap check_6ce3c5d2fad8_55 e :=
  gap_iff check_6ce3c5d2fad8_55 e
example : tests check_6ce3c5d2fad8_55 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《拉萨市老城区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963206b9a7600d
原文节选
第三条（节选）　老城区区域内的任何单位、组织和个人以及进入老城区内的任何单位、组织和个人应当遵守本条例。
遵守执行核对
-/
def check_f03be32c6508_3 : Rule := ⟨"老城区区域内的任何单位、组织和个人以及进入老城区内的任何单位、组织和个人", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_f03be32c6508_3 (e : Evidence) :
    review check_f03be32c6508_3 e = .unmet ↔ gap check_f03be32c6508_3 e :=
  gap_iff check_f03be32c6508_3 e
example : tests check_f03be32c6508_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《拉萨市老城区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963206b9a7600d
原文节选
第四条（节选）　老城区保护应当遵循传承历史、保护为主、严格管理、合理利用、保持传统特色的原则。
原则适用核对
-/
def check_f03be32c6508_4 : Rule := ⟨"老城区保护", none, .principle, "传承历史、保护为主、严格管理、合理利用、保持传统特色的原则",
    "传承历史、保护为主、严格管理、合理利用、保持传统特色的原则", [], none⟩
theorem rule_f03be32c6508_4 (e : Evidence) :
    review check_f03be32c6508_4 e = .unmet ↔ gap check_f03be32c6508_4 e :=
  gap_iff check_f03be32c6508_4 e
example : tests check_f03be32c6508_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement

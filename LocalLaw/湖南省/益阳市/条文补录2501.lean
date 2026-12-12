import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《益阳市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197e3c5a0b37929
原文节选
第四十四条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构应当提前参与有关方面的地方性法规草案起草工作；
行动时效性核对
-/
def check_239aa8b2b51d_44 : Rule := ⟨"市人民代表大会有关的专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的地方性法规草案起草工作"⟩
theorem rule_239aa8b2b51d_44 (e : Evidence) :
    review check_239aa8b2b51d_44 e = .met ↔ fulfilled check_239aa8b2b51d_44 e :=
  met_iff check_239aa8b2b51d_44 e
example : tests check_239aa8b2b51d_44 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《益阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d30fbbda2174d
原文节选
第十一条（节选）　县（市、区）人民政府每年应当优先安排农村村民住房建设用地计划指标，
行动优先性核对
-/
def check_22518f8f11f9_11 : Rule := ⟨"县（市、区）人民政府每年", .priority, "优先", "安排农村村民住房建设用地计划指标"⟩
theorem rule_22518f8f11f9_11 (e : Evidence) :
    review check_22518f8f11f9_11 e = .met ↔ fulfilled check_22518f8f11f9_11 e :=
  met_iff check_22518f8f11f9_11 e
example : tests check_22518f8f11f9_11 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《益阳市安化黑茶文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161bb5a74930448
原文节选
第十五条（节选）　保护单位应当依法履行非物质文化遗产的保护职责。
行动合法性核对
-/
def check_7b9782f5cf34_15 : Rule := ⟨"保护单位", .lawful, "依法", "履行非物质文化遗产的保护职责"⟩
theorem rule_7b9782f5cf34_15 (e : Evidence) :
    review check_7b9782f5cf34_15 e = .met ↔ fulfilled check_7b9782f5cf34_15 e :=
  met_iff check_7b9782f5cf34_15 e
example : tests check_7b9782f5cf34_15 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《益阳市安化黑茶文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161bb5a74930448
原文节选
第十六条（节选）　安化黑茶非物质文化遗产代表性传承人应当依法履行义务。
行动合法性核对
-/
def check_7b9782f5cf34_16 : Rule := ⟨"安化黑茶非物质文化遗产代表性传承人", .lawful, "依法", "履行义务"⟩
theorem rule_7b9782f5cf34_16 (e : Evidence) :
    review check_7b9782f5cf34_16 e = .met ↔ fulfilled check_7b9782f5cf34_16 e :=
  met_iff check_7b9782f5cf34_16 e
example : tests check_7b9782f5cf34_16 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《益阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a1002957c5d
原文节选
第二十条（节选）　旅游景区、广场、公园、停车场、车站、市场等露天公共场所，经营管理单位应当按照规定进行清扫保洁，
行动与明示依据核对
-/
def check_729396205fcc_20 : Rule := ⟨"旅游景区、广场、公园、停车场、车站、市场等露天公共场所，经营管理单位", .reference, "按照规定", "进行清扫保洁"⟩
theorem rule_729396205fcc_20 (e : Evidence) :
    review check_729396205fcc_20 e = .met ↔ fulfilled check_729396205fcc_20 e :=
  met_iff check_729396205fcc_20 e
example : tests check_729396205fcc_20 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《益阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a1002957c5d
原文节选
第二十六条（节选）　工程渣土、建筑垃圾等废弃物应当按照规定进行处置，
行动与明示依据核对
-/
def check_729396205fcc_26 : Rule := ⟨"工程渣土、建筑垃圾等废弃物", .reference, "按照规定", "进行处置"⟩
theorem rule_729396205fcc_26 (e : Evidence) :
    review check_729396205fcc_26 e = .met ↔ fulfilled check_729396205fcc_26 e :=
  met_iff check_729396205fcc_26 e
example : tests check_729396205fcc_26 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《益阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fa838cb3bca
原文节选
第六条（节选）　资江流域各级河湖长应当依法履行河湖长职责，
行动合法性核对
-/
def check_3903067399c5_6 : Rule := ⟨"资江流域各级河湖长", .lawful, "依法", "履行河湖长职责"⟩
theorem rule_3903067399c5_6 (e : Evidence) :
    review check_3903067399c5_6 e = .met ↔ fulfilled check_3903067399c5_6 e :=
  met_iff check_3903067399c5_6 e
example : tests check_3903067399c5_6 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《益阳市餐饮业油烟污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932864e67b46bc
原文节选
第五条（节选）　环境保护、餐饮等行业组织应当充分发挥行业自律、引导、服务作用，
办理程度核对
-/
def check_adc1c9c70277_5 : Rule := ⟨"环境保护、餐饮等行业组织", .quality, "充分", "发挥行业自律、引导、服务作用"⟩
theorem rule_adc1c9c70277_5 (e : Evidence) :
    review check_adc1c9c70277_5 e = .met ↔ fulfilled check_adc1c9c70277_5 e :=
  met_iff check_adc1c9c70277_5 e
example : tests check_adc1c9c70277_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

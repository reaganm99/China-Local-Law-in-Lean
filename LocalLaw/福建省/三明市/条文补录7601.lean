import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《三明市万寿岩遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820be686263
原文节选
第十二条（节选）　在万寿岩遗址保护范围和建设控制地带内，不得建设污染遗址及其环境的设施，
禁止行为与对象同案核对
-/
def check_c289e5bf08d1_12 : Rule :=
  ⟨"在万寿岩遗址保护范围和建设控制地带内，", .ban, none, "建设", "污染遗址及其环境的设施"⟩
theorem rule_c289e5bf08d1_12 (e : Evidence) :
    review check_c289e5bf08d1_12 e = .fulfilled ∨ review check_c289e5bf08d1_12 e = .exercised ∨
      review check_c289e5bf08d1_12 e = .prohibited ↔ occurred check_c289e5bf08d1_12 e :=
  event_iff check_c289e5bf08d1_12 e
example : tests check_c289e5bf08d1_12 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《三明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b833314c1bbd
原文节选
第四条（节选）　地方立法应当严格遵循《中华人民共和国立法法》规定的各项基本原则，
正向行为及其限定核对
-/
def check_098a6b3f1848_4 : Rule :=
  ⟨"地方立法", .duty, (some "严格"), "遵循", "《中华人民共和国立法法》规定的各项基本原则"⟩
theorem rule_098a6b3f1848_4 (e : Evidence) :
    review check_098a6b3f1848_4 e = .fulfilled ∨ review check_098a6b3f1848_4 e = .exercised ∨
      review check_098a6b3f1848_4 e = .prohibited ↔ occurred check_098a6b3f1848_4 e :=
  event_iff check_098a6b3f1848_4 e
example : tests check_098a6b3f1848_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《三明市城市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1857aa70a6c24
原文节选
第十七条（节选）　运输煤炭、垃圾、渣土、砂石、土方、水泥、混凝土、砂浆等散装、流体物料的车辆应当符合规定条件，
正向行为及其限定核对
-/
def check_51ba0741494a_17 : Rule :=
  ⟨"运输煤炭、垃圾、渣土、砂石、土方、水泥、混凝土、砂浆等散装、流体物料的车辆", .duty, none, "符合", "规定条件"⟩
theorem rule_51ba0741494a_17 (e : Evidence) :
    review check_51ba0741494a_17 e = .fulfilled ∨ review check_51ba0741494a_17 e = .exercised ∨
      review check_51ba0741494a_17 e = .prohibited ↔ occurred check_51ba0741494a_17 e :=
  event_iff check_51ba0741494a_17 e
example : tests check_51ba0741494a_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement

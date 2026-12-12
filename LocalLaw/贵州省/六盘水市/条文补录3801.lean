import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《六盘水市六枝河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06611698d149d
原文节选
第三条（节选）　六枝河保护应当坚持生态优先、绿色发展、科学规划、综合治理、政府主导、社会参与的原则。
原则适用核对
-/
def check_e150380bf383_3 : Rule := ⟨"六枝河保护", none, .principle, "生态优先、绿色发展、科学规划、综合治理、政府主导、社会参与的原则",
    "生态优先、绿色发展、科学规划、综合治理、政府主导、社会参与的原则", [], none⟩
theorem rule_e150380bf383_3 (e : Evidence) :
    review check_e150380bf383_3 e = .unmet ↔ gap check_e150380bf383_3 e :=
  gap_iff check_e150380bf383_3 e
example : tests check_e150380bf383_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《六盘水市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e315d4b676ba7
原文节选
第四条（节选）　管廊的管理应当遵循政府主导、市场参与、科学规划、统筹建设、安全运营、依法入廊、有偿使用、集约利用的原则。
原则适用核对
-/
def check_370a73ff2613_4 : Rule := ⟨"管廊的管理", none, .principle, "政府主导、市场参与、科学规划、统筹建设、安全运营、依法入廊、有偿使用、集约利用的原则",
    "政府主导、市场参与、科学规划、统筹建设、安全运营、依法入廊、有偿使用、集约利用的原则", [], none⟩
theorem rule_370a73ff2613_4 (e : Evidence) :
    review check_370a73ff2613_4 e = .unmet ↔ gap check_370a73ff2613_4 e :=
  gap_iff check_370a73ff2613_4 e
example : tests check_370a73ff2613_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《六盘水市城市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066147eac6d72
原文节选
第三条（节选）　城市山体保护应当坚持生态优先、科学规划、综合治理、损害担责、公众参与的原则。
原则适用核对
-/
def check_32e302150251_3 : Rule := ⟨"城市山体保护", none, .principle, "生态优先、科学规划、综合治理、损害担责、公众参与的原则",
    "生态优先、科学规划、综合治理、损害担责、公众参与的原则", [], none⟩
theorem rule_32e302150251_3 (e : Evidence) :
    review check_32e302150251_3 e = .unmet ↔ gap check_32e302150251_3 e :=
  gap_iff check_32e302150251_3 e
example : tests check_32e302150251_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《六盘水市水城河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06610b31823e5
原文节选
第二十七条（节选）　向城镇污水集中处理设施排放水污染物，应当符合国家或者地方规定的水污染物排放标准。
符合要求核对
-/
def check_39885dfe01e3_27 : Rule := ⟨"向城镇污水集中处理设施排放水污染物，", none, .matchRule, "国家或者地方规定的水污染物排放标准",
    "国家或者地方规定的水污染物排放标准", [], none⟩
theorem rule_39885dfe01e3_27 (e : Evidence) :
    review check_39885dfe01e3_27 e = .unmet ↔ gap check_39885dfe01e3_27 e :=
  gap_iff check_39885dfe01e3_27 e
example : tests check_39885dfe01e3_27 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《六盘水市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0661211fc6d50
原文节选
第三条（节选）　集中式饮用水水源保护和管理应当坚持保护优先、科学规划、系统治理、公众参与、社会监督、确保安全的原则。
原则适用核对
-/
def check_057b76f6d51c_3 : Rule := ⟨"集中式饮用水水源保护和管理", none, .principle, "保护优先、科学规划、系统治理、公众参与、社会监督、确保安全的原则",
    "保护优先、科学规划、系统治理、公众参与、社会监督、确保安全的原则", [], none⟩
theorem rule_057b76f6d51c_3 (e : Evidence) :
    review check_057b76f6d51c_3 e = .unmet ↔ gap check_057b76f6d51c_3 e :=
  gap_iff check_057b76f6d51c_3 e
example : tests check_057b76f6d51c_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement

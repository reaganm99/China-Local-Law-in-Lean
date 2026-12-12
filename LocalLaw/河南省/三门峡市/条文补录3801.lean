import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《三门峡市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019197fd460c2a5b
原文节选
第三条（节选）　电梯安全管理工作应当坚持安全第一、预防为主、综合管理、多元共治的原则。
原则适用核对
-/
def check_15acfa3d6f96_3 : Rule := ⟨"电梯安全管理工作", none, .principle, "安全第一、预防为主、综合管理、多元共治的原则",
    "安全第一、预防为主、综合管理、多元共治的原则", [], none⟩
theorem rule_15acfa3d6f96_3 (e : Evidence) :
    review check_15acfa3d6f96_3 e = .unmet ↔ gap check_15acfa3d6f96_3 e :=
  gap_iff check_15acfa3d6f96_3 e
example : tests check_15acfa3d6f96_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《三门峡市白天鹅及其栖息地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805036c30e6b
原文节选
第四条（节选）　白天鹅及其栖息地保护应当遵循保护为主、生态优先、科学规划、属地管理、政府主导、社会参与的原则。
原则适用核对
-/
def check_2667b19caf67_4 : Rule := ⟨"白天鹅及其栖息地保护", none, .principle, "保护为主、生态优先、科学规划、属地管理、政府主导、社会参与的原则",
    "保护为主、生态优先、科学规划、属地管理、政府主导、社会参与的原则", [], none⟩
theorem rule_2667b19caf67_4 (e : Evidence) :
    review check_2667b19caf67_4 e = .unmet ↔ gap check_2667b19caf67_4 e :=
  gap_iff check_2667b19caf67_4 e
example : tests check_2667b19caf67_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《河南小秦岭国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080509e080e6c
原文节选
第三条（节选）　凡在小秦岭保护区内从事各种活动的单位和个人，都应当遵守本条例。
遵守执行核对
-/
def check_c3e40b26f7a9_3 : Rule := ⟨"凡在小秦岭保护区内从事各种活动的单位和个人，都", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_c3e40b26f7a9_3 (e : Evidence) :
    review check_c3e40b26f7a9_3 e = .unmet ↔ gap check_c3e40b26f7a9_3 e :=
  gap_iff check_c3e40b26f7a9_3 e
example : tests check_c3e40b26f7a9_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement

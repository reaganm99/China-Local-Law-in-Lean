import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《临沂市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd
原文节选
第二条（节选）　在本市行政区域内制定和实施城乡规划，在规划区内进行建设活动，应当遵守本条例。
遵守执行核对
-/
def check_d85671a16a8c_2 : Rule := ⟨"在本市行政区域内制定和实施城乡规划，在规划区内进行建设活动，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_d85671a16a8c_2 (e : Evidence) :
    review check_d85671a16a8c_2 e = .unmet ↔ gap check_d85671a16a8c_2 e :=
  gap_iff check_d85671a16a8c_2 e
example : tests check_d85671a16a8c_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《临沂市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd
原文节选
第十八条（节选）　经依法批准的各项城乡规划的修改，应当符合《中华人民共和国城乡规划法》、《山东省城乡规划条例》和本条例规定的法定条件、权限和程序。
符合要求核对
-/
def check_d85671a16a8c_18 : Rule := ⟨"经依法批准的各项城乡规划的修改，", none, .matchRule, "《中华人民共和国城乡规划法》、《山东省城乡规划条例》和本条例规定的法定条件、权限和程序",
    "《中华人民共和国城乡规划法》、《山东省城乡规划条例》和本条例规定的法定条件、权限和程序", [], none⟩
theorem rule_d85671a16a8c_18 (e : Evidence) :
    review check_d85671a16a8c_18 e = .unmet ↔ gap check_d85671a16a8c_18 e :=
  gap_iff check_d85671a16a8c_18 e
example : tests check_d85671a16a8c_18 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《临沂市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f58898987ed9
原文节选
第三条（节选）　电梯安全工作应当坚持安全第一、预防为主、权责明确、多元共治的原则。
原则适用核对
-/
def check_43edd8188fe4_3 : Rule := ⟨"电梯安全工作", none, .principle, "安全第一、预防为主、权责明确、多元共治的原则",
    "安全第一、预防为主、权责明确、多元共治的原则", [], none⟩
theorem rule_43edd8188fe4_3 (e : Evidence) :
    review check_43edd8188fe4_3 e = .unmet ↔ gap check_43edd8188fe4_3 e :=
  gap_iff check_43edd8188fe4_3 e
example : tests check_43edd8188fe4_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《临沂市红色文化保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d695421099d
原文节选
第四条（节选）　红色文化保护与传承工作应当遵循党委领导、政府负责、公众参与、科学规划、保护为主、传承发展的原则。
原则适用核对
-/
def check_8f262eb76525_4 : Rule := ⟨"红色文化保护与传承工作", none, .principle, "党委领导、政府负责、公众参与、科学规划、保护为主、传承发展的原则",
    "党委领导、政府负责、公众参与、科学规划、保护为主、传承发展的原则", [], none⟩
theorem rule_8f262eb76525_4 (e : Evidence) :
    review check_8f262eb76525_4 e = .unmet ↔ gap check_8f262eb76525_4 e :=
  gap_iff check_8f262eb76525_4 e
example : tests check_8f262eb76525_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《临沂市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0241f332f6a93
原文节选
第三条（节选）　饮用水水源地保护应当坚持科学规划、严格保护、预防为主、综合治理、保障安全的原则。
原则适用核对
-/
def check_24b216551924_3 : Rule := ⟨"饮用水水源地保护", none, .principle, "科学规划、严格保护、预防为主、综合治理、保障安全的原则",
    "科学规划、严格保护、预防为主、综合治理、保障安全的原则", [], none⟩
theorem rule_24b216551924_3 (e : Evidence) :
    review check_24b216551924_3 e = .unmet ↔ gap check_24b216551924_3 e :=
  gap_iff check_24b216551924_3 e
example : tests check_24b216551924_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement

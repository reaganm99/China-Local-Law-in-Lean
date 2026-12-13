import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《广州市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b967598f7b0f
原文节选
第一条（节选）　为规范公共汽车电车客运管理，维护公共汽车电车客运秩序，保障客运安全，提高客运服务质量，维护乘客、从业人员与公共汽车电车线路经营者的合法权益，促进公共汽车电车客运行业的发展，根据本市实际情况，制定本条例。
首条整组目的和明示背景核对
-/
def check_ac70a1a9a5c4_1 : Rule :=
  ⟨["规范公共汽车电车客运管理，维护公共汽车电车客运秩序，保障客运安全，提高客运服务质量，维护乘客、从业人员与公共汽车电车线路经营者的合法权益，促进公共汽车电车客运行业的发展"], none, some "根据本市实际情况"⟩
theorem rule_ac70a1a9a5c4_1 (e : Review) :
    linked check_ac70a1a9a5c4_1 e = true ↔ e.sameVersion = true ∧ check_ac70a1a9a5c4_1.goals ≠ [] ∧
      (∀ g ∈ check_ac70a1a9a5c4_1.goals, e.supported g = true) ∧
      (∀ s, check_ac70a1a9a5c4_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ac70a1a9a5c4_1.background = some s → e.identified s = true) :=
  linked_iff check_ac70a1a9a5c4_1 e
set_option maxRecDepth 4096 in
example : tests check_ac70a1a9a5c4_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《广州市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a54a0093a
原文节选
第一条（节选）　为规范城市管理综合执法行为，促进依法行政，保护公民、法人和其他组织的合法权益，根据《中华人民共和国行政处罚法》等有关法律、法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_cc21165aaf13_1 : Rule :=
  ⟨["规范城市管理综合执法行为，促进依法行政，保护公民、法人和其他组织的合法权益"], some "根据《中华人民共和国行政处罚法》等有关法律、法规", some "结合本市实际"⟩
theorem rule_cc21165aaf13_1 (e : Review) :
    linked check_cc21165aaf13_1 e = true ↔ e.sameVersion = true ∧ check_cc21165aaf13_1.goals ≠ [] ∧
      (∀ g ∈ check_cc21165aaf13_1.goals, e.supported g = true) ∧
      (∀ s, check_cc21165aaf13_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_cc21165aaf13_1.background = some s → e.identified s = true) :=
  linked_iff check_cc21165aaf13_1 e
set_option maxRecDepth 4096 in
example : tests check_cc21165aaf13_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广州市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b96b0ad076e6
原文节选
第一条（节选）　为弘扬社会正气，维护社会治安秩序，奖励和保护见义勇为人员，根据《全国人民代表大会常务委员会关于加强社会治安综合治理的决定》的有关规定，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_c3c0c3cf606d_1 : Rule :=
  ⟨["弘扬社会正气，维护社会治安秩序，奖励和保护见义勇为人员"], some "根据《全国人民代表大会常务委员会关于加强社会治安综合治理的决定》的有关规定", some "结合本市实际"⟩
theorem rule_c3c0c3cf606d_1 (e : Review) :
    linked check_c3c0c3cf606d_1 e = true ↔ e.sameVersion = true ∧ check_c3c0c3cf606d_1.goals ≠ [] ∧
      (∀ g ∈ check_c3c0c3cf606d_1.goals, e.supported g = true) ∧
      (∀ s, check_c3c0c3cf606d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c3c0c3cf606d_1.background = some s → e.identified s = true) :=
  linked_iff check_c3c0c3cf606d_1 e
set_option maxRecDepth 4096 in
example : tests check_c3c0c3cf606d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《广州市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
原文节选
第一条（节选）　为规范社会医疗保险关系，维护参保人员享受社会医疗保险待遇的合法权益，促进社会医疗保险事业的健康发展，根据《中华人民共和国社会保险法》等法律的有关规定，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_c44b958f285e_1 : Rule :=
  ⟨["规范社会医疗保险关系，维护参保人员享受社会医疗保险待遇的合法权益，促进社会医疗保险事业的健康发展"], some "根据《中华人民共和国社会保险法》等法律的有关规定", some "结合本市实际"⟩
theorem rule_c44b958f285e_1 (e : Review) :
    linked check_c44b958f285e_1 e = true ↔ e.sameVersion = true ∧ check_c44b958f285e_1.goals ≠ [] ∧
      (∀ g ∈ check_c44b958f285e_1.goals, e.supported g = true) ∧
      (∀ s, check_c44b958f285e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c44b958f285e_1.background = some s → e.identified s = true) :=
  linked_iff check_c44b958f285e_1 e
set_option maxRecDepth 4096 in
example : tests check_c44b958f285e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement

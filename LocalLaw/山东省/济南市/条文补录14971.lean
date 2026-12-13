import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《济南市水土保持管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f227cac580694
原文节选
第一条（节选）　为了防治水土流失，保护和合理利用水土资源，减轻水、旱、风沙灾害，改善生态环境，保持泉城特色，促进经济发展，根据《中华人民共和国水土保持法》、《中华人民共和国水土保持法实施条例》和《山东省实施〈中华人民共和国水土保持〉办法》的规定，结合本市实际，制定本办法。
首条整组目的和明示背景核对
-/
def check_6dd2040e348e_1 : Rule :=
  ⟨["防治水土流失，保护和合理利用水土资源，减轻水、旱、风沙灾害，改善生态环境，保持泉城特色，促进经济发展"], some "根据《中华人民共和国水土保持法》、《中华人民共和国水土保持法实施条例》和《山东省实施〈中华人民共和国水土保持〉办法》的规定", some "结合本市实际"⟩
theorem rule_6dd2040e348e_1 (e : Review) :
    linked check_6dd2040e348e_1 e = true ↔ e.sameVersion = true ∧ check_6dd2040e348e_1.goals ≠ [] ∧
      (∀ g ∈ check_6dd2040e348e_1.goals, e.supported g = true) ∧
      (∀ s, check_6dd2040e348e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6dd2040e348e_1.background = some s → e.identified s = true) :=
  linked_iff check_6dd2040e348e_1 e
set_option maxRecDepth 4096 in
example : tests check_6dd2040e348e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《济南市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284b91c10a62
原文节选
第一条（节选）　为了维护社会治安秩序和社会稳定，保障改革开放和社会主义现代化建设的顺利进行，根据《中华人民共和国宪法》、《全国人大常委会关于加强社会治安综合治理的决定》和《山东省社会治安综合治理的若干规定》等法律、法规，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_fae13ab59e26_1 : Rule :=
  ⟨["维护社会治安秩序和社会稳定，保障改革开放和社会主义现代化建设的顺利进行"], some "根据《中华人民共和国宪法》、《全国人大常委会关于加强社会治安综合治理的决定》和《山东省社会治安综合治理的若干规定》等法律、法规", some "结合本市实际"⟩
theorem rule_fae13ab59e26_1 (e : Review) :
    linked check_fae13ab59e26_1 e = true ↔ e.sameVersion = true ∧ check_fae13ab59e26_1.goals ≠ [] ∧
      (∀ g ∈ check_fae13ab59e26_1.goals, e.supported g = true) ∧
      (∀ s, check_fae13ab59e26_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_fae13ab59e26_1.background = some s → e.identified s = true) :=
  linked_iff check_fae13ab59e26_1 e
set_option maxRecDepth 4096 in
example : tests check_fae13ab59e26_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《济南市院前医疗急救条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b6bc0ca0458d
原文节选
第一条（节选）　为了规范院前医疗急救行为，健全院前医疗急救服务体系，发展院前医疗急救事业，保护公民身体健康和生命安全，根据《中华人民共和国基本医疗卫生与健康促进法》等法律、法规规定，结合本市实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_cbf5d8cc7190_1 : Rule :=
  ⟨["规范院前医疗急救行为，健全院前医疗急救服务体系，发展院前医疗急救事业，保护公民身体健康和生命安全"], some "根据《中华人民共和国基本医疗卫生与健康促进法》等法律、法规规定", some "结合本市实际"⟩
theorem rule_cbf5d8cc7190_1 (e : Review) :
    linked check_cbf5d8cc7190_1 e = true ↔ e.sameVersion = true ∧ check_cbf5d8cc7190_1.goals ≠ [] ∧
      (∀ g ∈ check_cbf5d8cc7190_1.goals, e.supported g = true) ∧
      (∀ s, check_cbf5d8cc7190_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_cbf5d8cc7190_1.background = some s → e.identified s = true) :=
  linked_iff check_cbf5d8cc7190_1 e
set_option maxRecDepth 4096 in
example : tests check_cbf5d8cc7190_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement

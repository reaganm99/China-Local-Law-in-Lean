import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《西藏自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a32bc7610f6
原文节选
第一条（节选）　为了全面实施以“神圣国土守护者、幸福家园建设者”为主题的乡村振兴战略，促进农牧业全面升级、农牧区全面进步、农牧民全面发展，加快实现农牧业农牧区现代化，实现各民族共同富裕，建设美丽幸福西藏，共圆伟大复兴梦想，根据《中华人民共和国乡村振兴促进法》等有关法律法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_6de1e1ec983d_1 : Rule :=
  ⟨["全面实施以“神圣国土守护者、幸福家园建设者”为主题的乡村振兴战略", "促进农牧业全面升级、农牧区全面进步、农牧民全面发展", "加快实现农牧业农牧区现代化", "实现各民族共同富裕", "建设美丽幸福西藏", "共圆伟大复兴梦想"], some "根据《中华人民共和国乡村振兴促进法》等有关法律法规", some "结合自治区实际"⟩
theorem rule_6de1e1ec983d_1 (e : Review) :
    linked check_6de1e1ec983d_1 e = true ↔ e.sameVersion = true ∧ check_6de1e1ec983d_1.goals ≠ [] ∧
      (∀ g ∈ check_6de1e1ec983d_1.goals, e.supported g = true) ∧
      (∀ s, check_6de1e1ec983d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6de1e1ec983d_1.background = some s → e.identified s = true) :=
  linked_iff check_6de1e1ec983d_1 e
set_option maxRecDepth 4096 in
example : tests check_6de1e1ec983d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《西藏自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a5d3c0942
原文节选
第一条（节选）　为了规范自治区人民代表大会常务委员会（以下简称自治区人大常委会）人事任免工作，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国各级人民代表大会常务委员会监督法》、《中华人民共和国人民法院组织法》、《中华人民共和国人民检察院组织法》等法律的规定，结合自治区实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_6075cdd2f89f_1 : Rule :=
  ⟨["规范自治区人民代表大会常务委员会（以下简称自治区人大常委会）人事任免工作"], some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国各级人民代表大会常务委员会监督法》、《中华人民共和国人民法院组织法》、《中华人民共和国人民检察院组织法》等法律的规定", some "结合自治区实际"⟩
theorem rule_6075cdd2f89f_1 (e : Review) :
    linked check_6075cdd2f89f_1 e = true ↔ e.sameVersion = true ∧ check_6075cdd2f89f_1.goals ≠ [] ∧
      (∀ g ∈ check_6075cdd2f89f_1.goals, e.supported g = true) ∧
      (∀ s, check_6075cdd2f89f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6075cdd2f89f_1.background = some s → e.identified s = true) :=
  linked_iff check_6075cdd2f89f_1 e
set_option maxRecDepth 4096 in
example : tests check_6075cdd2f89f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《西藏自治区各级人民代表大会常务委员会监督工作暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3a25033a1
原文节选
第一条（节选）　为了保证自治区各级人民代表大会常务委员会依法做好监督工作，根据宪法和法律规定，结合我区实际情况，制定本条例。
制定目的与依据及本地背景核对
-/
def check_89497bbd3ef3_1 : Rule :=
  ⟨["保证自治区各级人民代表大会常务委员会依法做好监督工作"], some "根据宪法和法律规定", some "结合我区实际情况"⟩
theorem rule_89497bbd3ef3_1 (e : Review) :
    linked check_89497bbd3ef3_1 e = true ↔ e.sameVersion = true ∧ check_89497bbd3ef3_1.goals ≠ [] ∧
      (∀ g ∈ check_89497bbd3ef3_1.goals, e.supported g = true) ∧
      (∀ s, check_89497bbd3ef3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_89497bbd3ef3_1.background = some s → e.identified s = true) :=
  linked_iff check_89497bbd3ef3_1 e
set_option maxRecDepth 4096 in
example : tests check_89497bbd3ef3_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《西藏自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbcb103cbb
原文节选
第一条（节选）　为实施《中华人民共和国义务教育法》，结合自治区实际，制定本办法。
制定目的与本地前提核对
-/
def check_b7c3d480147a_1 : Rule :=
  ⟨["实施《中华人民共和国义务教育法》"], none, some "结合自治区实际"⟩
theorem rule_b7c3d480147a_1 (e : Review) :
    linked check_b7c3d480147a_1 e = true ↔ e.sameVersion = true ∧ check_b7c3d480147a_1.goals ≠ [] ∧
      (∀ g ∈ check_b7c3d480147a_1.goals, e.supported g = true) ∧
      (∀ s, check_b7c3d480147a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b7c3d480147a_1.background = some s → e.identified s = true) :=
  linked_iff check_b7c3d480147a_1 e
set_option maxRecDepth 4096 in
example : tests check_b7c3d480147a_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《西藏自治区教育督导条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a65ea5930ad4
原文节选
第一条（节选）　为了深入贯彻习近平新时代中国特色社会主义思想和关于“教育强国”的重要论述，培养德智体美劳全面发展的社会主义建设者和接班人，围绕培养什么样的人、怎样培养人、为谁培养人这一根本问题，落实立德树人根本任务，保障教育法律、法规、规章和国家教育方针、政策的贯彻执行，提高教育质量，促进教育公平，推动教育事业科学发展，推动教育治理体系和治理能力建设，根据《中华人民共和国教育法》《教育督导条例》和有关法律法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_23ef6a56e9fa_1 : Rule :=
  ⟨["深入贯彻习近平新时代中国特色社会主义思想和关于“教育强国”的重要论述", "培养德智体美劳全面发展的社会主义建设者和接班人", "围绕培养什么样的人、怎样培养人、为谁培养人这一根本问题", "落实立德树人根本任务", "保障教育法律、法规、规章和国家教育方针、政策的贯彻执行", "提高教育质量", "促进教育公平", "推动教育事业科学发展", "推动教育治理体系和治理能力建设"], some "根据《中华人民共和国教育法》《教育督导条例》和有关法律法规", some "结合自治区实际"⟩
theorem rule_23ef6a56e9fa_1 (e : Review) :
    linked check_23ef6a56e9fa_1 e = true ↔ e.sameVersion = true ∧ check_23ef6a56e9fa_1.goals ≠ [] ∧
      (∀ g ∈ check_23ef6a56e9fa_1.goals, e.supported g = true) ∧
      (∀ s, check_23ef6a56e9fa_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_23ef6a56e9fa_1.background = some s → e.identified s = true) :=
  linked_iff check_23ef6a56e9fa_1 e
set_option maxRecDepth 4096 in
example : tests check_23ef6a56e9fa_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《西藏自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194967b24167887
原文节选
第一条（节选）　为了铸牢中华民族共同体意识，推进中华民族共同体建设，创建全国民族团结进步模范区，实现民族团结进步走在全国前列，根据宪法以及《中华人民共和国民族区域自治法》等法律法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_a8e2555458c8_1 : Rule :=
  ⟨["铸牢中华民族共同体意识", "推进中华民族共同体建设", "创建全国民族团结进步模范区", "实现民族团结进步走在全国前列"], some "根据宪法以及《中华人民共和国民族区域自治法》等法律法规", some "结合自治区实际"⟩
theorem rule_a8e2555458c8_1 (e : Review) :
    linked check_a8e2555458c8_1 e = true ↔ e.sameVersion = true ∧ check_a8e2555458c8_1.goals ≠ [] ∧
      (∀ g ∈ check_a8e2555458c8_1.goals, e.supported g = true) ∧
      (∀ s, check_a8e2555458c8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a8e2555458c8_1.background = some s → e.identified s = true) :=
  linked_iff check_a8e2555458c8_1 e
set_option maxRecDepth 4096 in
example : tests check_a8e2555458c8_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement

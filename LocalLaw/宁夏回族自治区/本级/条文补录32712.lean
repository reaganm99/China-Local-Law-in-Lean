import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《宁夏回族自治区乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a092458479e0
原文节选
第一条（节选）　为完善人民代表大会制度，加强乡、镇人民代表大会的工作
立法目的中相邻的多项目标
-/
def check_2cc02d9c2927_1 : Rule :=
  ⟨["完善人民代表大会制度", "加强乡、镇人民代表大会的工作"], none, none⟩
theorem rule_2cc02d9c2927_1 (e : Review) :
    linked check_2cc02d9c2927_1 e = true ↔ e.sameVersion = true ∧ check_2cc02d9c2927_1.goals ≠ [] ∧
      (∀ g ∈ check_2cc02d9c2927_1.goals, e.supported g = true) ∧
      (∀ s, check_2cc02d9c2927_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2cc02d9c2927_1.background = some s → e.identified s = true) :=
  linked_iff check_2cc02d9c2927_1 e
set_option maxRecDepth 4096 in
example : tests check_2cc02d9c2927_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《宁夏回族自治区人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ec1c33f350c0d
原文节选
第一条（节选）　为了规范自治区人民代表大会及其常务委员会立法活动，提高立法质量和效率，发挥立法的引领和推动作用
立法目的中相邻的多项目标
-/
def check_0d2d23e4876d_1 : Rule :=
  ⟨["规范自治区人民代表大会及其常务委员会立法活动", "提高立法质量和效率", "发挥立法的引领和推动作用"], none, none⟩
theorem rule_0d2d23e4876d_1 (e : Review) :
    linked check_0d2d23e4876d_1 e = true ↔ e.sameVersion = true ∧ check_0d2d23e4876d_1.goals ≠ [] ∧
      (∀ g ∈ check_0d2d23e4876d_1.goals, e.supported g = true) ∧
      (∀ s, check_0d2d23e4876d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0d2d23e4876d_1.background = some s → e.identified s = true) :=
  linked_iff check_0d2d23e4876d_1 e
set_option maxRecDepth 4096 in
example : tests check_0d2d23e4876d_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《宁夏回族自治区公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39bb2a9f0345
原文节选
第一条（节选）　为了加强公共卫生服务，预防和减少疾病，促进全民健康
立法目的中相邻的多项目标
-/
def check_fe6b5380da82_1 : Rule :=
  ⟨["加强公共卫生服务", "预防和减少疾病", "促进全民健康"], none, none⟩
theorem rule_fe6b5380da82_1 (e : Review) :
    linked check_fe6b5380da82_1 e = true ↔ e.sameVersion = true ∧ check_fe6b5380da82_1.goals ≠ [] ∧
      (∀ g ∈ check_fe6b5380da82_1.goals, e.supported g = true) ∧
      (∀ s, check_fe6b5380da82_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_fe6b5380da82_1.background = some s → e.identified s = true) :=
  linked_iff check_fe6b5380da82_1 e
set_option maxRecDepth 4096 in
example : tests check_fe6b5380da82_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《宁夏回族自治区地名条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d63af51537
原文节选
第一条（节选）　为了加强地名管理，适应城乡建设、社会发展和人民生活需要
立法目的中相邻的多项目标
-/
def check_0397479e945d_1 : Rule :=
  ⟨["加强地名管理", "适应城乡建设、社会发展和人民生活需要"], none, none⟩
theorem rule_0397479e945d_1 (e : Review) :
    linked check_0397479e945d_1 e = true ↔ e.sameVersion = true ∧ check_0397479e945d_1.goals ≠ [] ∧
      (∀ g ∈ check_0397479e945d_1.goals, e.supported g = true) ∧
      (∀ s, check_0397479e945d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0397479e945d_1.background = some s → e.identified s = true) :=
  linked_iff check_0397479e945d_1 e
set_option maxRecDepth 4096 in
example : tests check_0397479e945d_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《宁夏回族自治区旅游条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffbf9d3828fa
原文节选
第一条（节选）　为了保障旅游者和旅游经营者及旅游从业人员的合法权益，规范旅游市场秩序，保护和合理利用旅游资源，促进旅游业持续健康发展
立法目的中相邻的多项目标
-/
def check_19da1a6ddcf5_1 : Rule :=
  ⟨["保障旅游者和旅游经营者及旅游从业人员的合法权益", "规范旅游市场秩序", "保护和合理利用旅游资源", "促进旅游业持续健康发展"], none, none⟩
theorem rule_19da1a6ddcf5_1 (e : Review) :
    linked check_19da1a6ddcf5_1 e = true ↔ e.sameVersion = true ∧ check_19da1a6ddcf5_1.goals ≠ [] ∧
      (∀ g ∈ check_19da1a6ddcf5_1.goals, e.supported g = true) ∧
      (∀ s, check_19da1a6ddcf5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_19da1a6ddcf5_1.background = some s → e.identified s = true) :=
  linked_iff check_19da1a6ddcf5_1 e
set_option maxRecDepth 4096 in
example : tests check_19da1a6ddcf5_1 =
    [true, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement

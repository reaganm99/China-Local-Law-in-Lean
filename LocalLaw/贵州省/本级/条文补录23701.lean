import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《贵州省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901958ecc16107124
原文节选
第一条（节选）　为了健全省人民代表大会常务委员会（以下简称常务委员会）的议事程序，保障和规范其行使职权
立法目的中相邻的多项目标
-/
def check_8e9648ee3ad4_1 : Rule :=
  ⟨["健全省人民代表大会常务委员会（以下简称常务委员会）的议事程序", "保障和规范其行使职权"], none, none⟩
theorem rule_8e9648ee3ad4_1 (e : Review) :
    linked check_8e9648ee3ad4_1 e = true ↔ e.sameVersion = true ∧ check_8e9648ee3ad4_1.goals ≠ [] ∧
      (∀ g ∈ check_8e9648ee3ad4_1.goals, e.supported g = true) ∧
      (∀ s, check_8e9648ee3ad4_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8e9648ee3ad4_1.background = some s → e.identified s = true) :=
  linked_iff check_8e9648ee3ad4_1 e
set_option maxRecDepth 4096 in
example : tests check_8e9648ee3ad4_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第一条（节选）　为了保障省人民代表大会依法行使职权，坚持好、完善好、运行好人民代表大会制度
立法目的中相邻的多项目标
-/
def check_98c09cfc92aa_1 : Rule :=
  ⟨["保障省人民代表大会依法行使职权", "坚持好、完善好、运行好人民代表大会制度"], none, none⟩
theorem rule_98c09cfc92aa_1 (e : Review) :
    linked check_98c09cfc92aa_1 e = true ↔ e.sameVersion = true ∧ check_98c09cfc92aa_1.goals ≠ [] ∧
      (∀ g ∈ check_98c09cfc92aa_1.goals, e.supported g = true) ∧
      (∀ s, check_98c09cfc92aa_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_98c09cfc92aa_1.background = some s → e.identified s = true) :=
  linked_iff check_98c09cfc92aa_1 e
set_option maxRecDepth 4096 in
example : tests check_98c09cfc92aa_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《贵州省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b66b9aac09c8
原文节选
第一条（节选）　为了预防、控制、净化和消灭动物疫病，促进养殖业健康发展
立法目的中相邻的多项目标
-/
def check_77cfc6987009_1 : Rule :=
  ⟨["预防、控制、净化和消灭动物疫病", "促进养殖业健康发展"], none, none⟩
theorem rule_77cfc6987009_1 (e : Review) :
    linked check_77cfc6987009_1 e = true ↔ e.sameVersion = true ∧ check_77cfc6987009_1.goals ≠ [] ∧
      (∀ g ∈ check_77cfc6987009_1.goals, e.supported g = true) ∧
      (∀ s, check_77cfc6987009_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_77cfc6987009_1.background = some s → e.identified s = true) :=
  linked_iff check_77cfc6987009_1 e
set_option maxRecDepth 4096 in
example : tests check_77cfc6987009_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《贵州省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7be830895
原文节选
第一条（节选）　加快民族自治地方经济社会发展，促进各民族的团结和共同繁荣发展
立法目的中相邻的多项目标
-/
def check_3c5c2a096c79_1 : Rule :=
  ⟨["加快民族自治地方经济社会发展", "促进各民族的团结和共同繁荣发展"], none, none⟩
theorem rule_3c5c2a096c79_1 (e : Review) :
    linked check_3c5c2a096c79_1 e = true ↔ e.sameVersion = true ∧ check_3c5c2a096c79_1.goals ≠ [] ∧
      (∀ g ∈ check_3c5c2a096c79_1.goals, e.supported g = true) ∧
      (∀ s, check_3c5c2a096c79_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3c5c2a096c79_1.background = some s → e.identified s = true) :=
  linked_iff check_3c5c2a096c79_1 e
set_option maxRecDepth 4096 in
example : tests check_3c5c2a096c79_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《贵州省献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0d4f11084
原文节选
第一条（节选）　为了保证医疗临床用血的需要与安全，保障献血者和用血者身体健康
立法目的中相邻的多项目标
-/
def check_fc22918bcd9f_1 : Rule :=
  ⟨["保证医疗临床用血的需要与安全", "保障献血者和用血者身体健康"], none, none⟩
theorem rule_fc22918bcd9f_1 (e : Review) :
    linked check_fc22918bcd9f_1 e = true ↔ e.sameVersion = true ∧ check_fc22918bcd9f_1.goals ≠ [] ∧
      (∀ g ∈ check_fc22918bcd9f_1.goals, e.supported g = true) ∧
      (∀ s, check_fc22918bcd9f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_fc22918bcd9f_1.background = some s → e.identified s = true) :=
  linked_iff check_fc22918bcd9f_1 e
set_option maxRecDepth 4096 in
example : tests check_fc22918bcd9f_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《贵州省生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d92f3b1813
原文节选
第一条（节选）　为保证生活饮用水卫生安全，保障人体健康
立法目的中相邻的多项目标
-/
def check_801b24a25628_1 : Rule :=
  ⟨["保证生活饮用水卫生安全", "保障人体健康"], none, none⟩
theorem rule_801b24a25628_1 (e : Review) :
    linked check_801b24a25628_1 e = true ↔ e.sameVersion = true ∧ check_801b24a25628_1.goals ≠ [] ∧
      (∀ g ∈ check_801b24a25628_1.goals, e.supported g = true) ∧
      (∀ s, check_801b24a25628_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_801b24a25628_1.background = some s → e.identified s = true) :=
  linked_iff check_801b24a25628_1 e
set_option maxRecDepth 4096 in
example : tests check_801b24a25628_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《贵州省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2d72f31d73f7
原文节选
第一条（节选）　保护公民身心健康，维护社会秩序
立法目的中相邻的多项目标
-/
def check_e776f1680922_1 : Rule :=
  ⟨["保护公民身心健康", "维护社会秩序"], none, none⟩
theorem rule_e776f1680922_1 (e : Review) :
    linked check_e776f1680922_1 e = true ↔ e.sameVersion = true ∧ check_e776f1680922_1.goals ≠ [] ∧
      (∀ g ∈ check_e776f1680922_1.goals, e.supported g = true) ∧
      (∀ s, check_e776f1680922_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e776f1680922_1.background = some s → e.identified s = true) :=
  linked_iff check_e776f1680922_1 e
set_option maxRecDepth 4096 in
example : tests check_e776f1680922_1 =
    [true, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement

import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第一条（节选）　为了保障河南省人民代表大会依法行使职权，提高议事质量和效率
立法目的中相邻的多项目标
-/
def check_f58f26040028_1 : Rule :=
  ⟨["保障河南省人民代表大会依法行使职权", "提高议事质量和效率"], none, none⟩
theorem rule_f58f26040028_1 (e : Review) :
    linked check_f58f26040028_1 e = true ↔ e.sameVersion = true ∧ check_f58f26040028_1.goals ≠ [] ∧
      (∀ g ∈ check_f58f26040028_1.goals, e.supported g = true) ∧
      (∀ s, check_f58f26040028_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f58f26040028_1.background = some s → e.identified s = true) :=
  linked_iff check_f58f26040028_1 e
set_option maxRecDepth 4096 in
example : tests check_f58f26040028_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《河南省植物检疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddaca31c73
原文节选
第一条（节选）　为了防止为害植物的危险性病、虫、杂草传播蔓延，保护农业、林业生产安全
立法目的中相邻的多项目标
-/
def check_1dfc8830a085_1 : Rule :=
  ⟨["防止为害植物的危险性病、虫、杂草传播蔓延", "保护农业、林业生产安全"], none, none⟩
theorem rule_1dfc8830a085_1 (e : Review) :
    linked check_1dfc8830a085_1 e = true ↔ e.sameVersion = true ∧ check_1dfc8830a085_1.goals ≠ [] ∧
      (∀ g ∈ check_1dfc8830a085_1.goals, e.supported g = true) ∧
      (∀ s, check_1dfc8830a085_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1dfc8830a085_1.background = some s → e.identified s = true) :=
  linked_iff check_1dfc8830a085_1 e
set_option maxRecDepth 4096 in
example : tests check_1dfc8830a085_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《河南省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d993323e518e0
原文节选
第一条（节选）　为了保证医疗临床用血需要和安全，保障献血者和用血者身体健康，规范和推动献血工作，建设健康河南，弘扬社会主义核心价值观和人道主义精神
立法目的中相邻的多项目标
-/
def check_0b11df94ac09_1 : Rule :=
  ⟨["保证医疗临床用血需要和安全", "保障献血者和用血者身体健康", "规范和推动献血工作", "建设健康河南", "弘扬社会主义核心价值观和人道主义精神"], none, none⟩
theorem rule_0b11df94ac09_1 (e : Review) :
    linked check_0b11df94ac09_1 e = true ↔ e.sameVersion = true ∧ check_0b11df94ac09_1.goals ≠ [] ∧
      (∀ g ∈ check_0b11df94ac09_1.goals, e.supported g = true) ∧
      (∀ s, check_0b11df94ac09_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0b11df94ac09_1.background = some s → e.identified s = true) :=
  linked_iff check_0b11df94ac09_1 e
set_option maxRecDepth 4096 in
example : tests check_0b11df94ac09_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《河南省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70f41140fa2
原文节选
第一条（节选）　保护公民身心健康，维护公共安全和社会秩序
立法目的中相邻的多项目标
-/
def check_cfdbd5f9f651_1 : Rule :=
  ⟨["保护公民身心健康", "维护公共安全和社会秩序"], none, none⟩
theorem rule_cfdbd5f9f651_1 (e : Review) :
    linked check_cfdbd5f9f651_1 e = true ↔ e.sameVersion = true ∧ check_cfdbd5f9f651_1.goals ≠ [] ∧
      (∀ g ∈ check_cfdbd5f9f651_1.goals, e.supported g = true) ∧
      (∀ s, check_cfdbd5f9f651_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_cfdbd5f9f651_1.background = some s → e.identified s = true) :=
  linked_iff check_cfdbd5f9f651_1 e
set_option maxRecDepth 4096 in
example : tests check_cfdbd5f9f651_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《河南省餐饮服务从业人员佩戴口罩规定》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018050640b4028ea
原文节选
第一条（节选）　为了提高全民公共卫生意识，促进餐饮服务规范文明
立法目的中相邻的多项目标
-/
def check_ff0cf9089b30_1 : Rule :=
  ⟨["提高全民公共卫生意识", "促进餐饮服务规范文明"], none, none⟩
theorem rule_ff0cf9089b30_1 (e : Review) :
    linked check_ff0cf9089b30_1 e = true ↔ e.sameVersion = true ∧ check_ff0cf9089b30_1.goals ≠ [] ∧
      (∀ g ∈ check_ff0cf9089b30_1.goals, e.supported g = true) ∧
      (∀ s, check_ff0cf9089b30_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ff0cf9089b30_1.background = some s → e.identified s = true) :=
  linked_iff check_ff0cf9089b30_1 e
set_option maxRecDepth 4096 in
example : tests check_ff0cf9089b30_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《河南省黄河工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194ddeb137c0359
原文节选
第一条（节选）　为了加强黄河工程的管理，提高抗洪能力，发挥工程综合效益，保障经济建设、社会发展和人民生命财产的安全
立法目的中相邻的多项目标
-/
def check_c05832e41427_1 : Rule :=
  ⟨["加强黄河工程的管理", "提高抗洪能力", "发挥工程综合效益", "保障经济建设、社会发展和人民生命财产的安全"], none, none⟩
theorem rule_c05832e41427_1 (e : Review) :
    linked check_c05832e41427_1 e = true ↔ e.sameVersion = true ∧ check_c05832e41427_1.goals ≠ [] ∧
      (∀ g ∈ check_c05832e41427_1.goals, e.supported g = true) ∧
      (∀ s, check_c05832e41427_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c05832e41427_1.background = some s → e.identified s = true) :=
  linked_iff check_c05832e41427_1 e
set_option maxRecDepth 4096 in
example : tests check_c05832e41427_1 =
    [true, false, false, false, false, true, true, false] := by rfl

end LocalLaw.Supplement

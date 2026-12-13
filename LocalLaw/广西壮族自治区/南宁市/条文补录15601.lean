import LocalLaw.PolicyMeasures

/- 只核对明列的工作措施。主体省略时，结合完整条文核实主体、权限、条件和例外。
按同一对象分别举证。开展措施和实际结果分开记录，缺乏目标实现的证据不等于没有采取措施。
鼓励、提倡和支持不能据此推导接受方负有强制义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyMeasures
open LocalLaw.Conditional (Fact)

/- 《南宁—东盟经济开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9a9851893
原文节选
第十一条（节选）　开发区建立相应的财政体制，设立国库分支机构。
地方行动与政策成效分开记录
-/
def check_da0d7566ae59_11 : Rule :=
  ⟨"开发区", ["建立"], "相应的财政体制，设立国库分支机构"⟩
theorem rule_da0d7566ae59_11 (e : Evidence) (f : String → Fact) :
    ((review check_da0d7566ae59_11 e).1 = .recorded ↔
      check_da0d7566ae59_11.verbs ≠ [] ∧ e.scope check_da0d7566ae59_11.context = .yes ∧
      e.sameSubject check_da0d7566ae59_11.subject = .yes ∧
      ∀ v ∈ check_da0d7566ae59_11.verbs, e.measure v check_da0d7566ae59_11.subject = .yes) ∧
    review check_da0d7566ae59_11 {e with outcome := f} = ((review check_da0d7566ae59_11 e).1, f check_da0d7566ae59_11.subject) :=
  ⟨recorded_iff check_da0d7566ae59_11 e, outcome_independent check_da0d7566ae59_11 e f⟩
example : tests check_da0d7566ae59_11 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南宁—东盟经济开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9a9851893
原文节选
第三十三条（节选）　开发区依法保障归侨侨眷使用的国有土地、山林等自然资源及其拥有的生产资料、产品不受任何组织和个人的侵占、损害。
地方行动与政策成效分开记录
-/
def check_da0d7566ae59_33 : Rule :=
  ⟨"开发区依法", ["保障"], "归侨侨眷使用的国有土地、山林等自然资源及其拥有的生产资料、产品不受任何组织和个人的侵占、损害"⟩
theorem rule_da0d7566ae59_33 (e : Evidence) (f : String → Fact) :
    ((review check_da0d7566ae59_33 e).1 = .recorded ↔
      check_da0d7566ae59_33.verbs ≠ [] ∧ e.scope check_da0d7566ae59_33.context = .yes ∧
      e.sameSubject check_da0d7566ae59_33.subject = .yes ∧
      ∀ v ∈ check_da0d7566ae59_33.verbs, e.measure v check_da0d7566ae59_33.subject = .yes) ∧
    review check_da0d7566ae59_33 {e with outcome := f} = ((review check_da0d7566ae59_33 e).1, f check_da0d7566ae59_33.subject) :=
  ⟨recorded_iff check_da0d7566ae59_33 e, outcome_independent check_da0d7566ae59_33 e f⟩
example : tests check_da0d7566ae59_33 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南宁市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e0900ffa4710e
原文节选
第二十八条（节选）　市人民政府建立中国—东盟博览会、中国—东盟商务与投资峰会城市服务保障机制，落实重大活动保障方案，加强安全保卫、交通、能源、通信等城市服务保障工作。
地方行动与政策成效分开记录
-/
def check_b283db976a91_28 : Rule :=
  ⟨"市人民政府", ["建立"], "中国—东盟博览会、中国—东盟商务与投资峰会城市服务保障机制，落实重大活动保障方案，加强安全保卫、交通、能源、通信等城市服务保障工作"⟩
theorem rule_b283db976a91_28 (e : Evidence) (f : String → Fact) :
    ((review check_b283db976a91_28 e).1 = .recorded ↔
      check_b283db976a91_28.verbs ≠ [] ∧ e.scope check_b283db976a91_28.context = .yes ∧
      e.sameSubject check_b283db976a91_28.subject = .yes ∧
      ∀ v ∈ check_b283db976a91_28.verbs, e.measure v check_b283db976a91_28.subject = .yes) ∧
    review check_b283db976a91_28 {e with outcome := f} = ((review check_b283db976a91_28 e).1, f check_b283db976a91_28.subject) :=
  ⟨recorded_iff check_b283db976a91_28 e, outcome_independent check_b283db976a91_28 e f⟩
example : tests check_b283db976a91_28 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南宁市居家社区养老服务规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2849f351e27
原文节选
第十八条（节选）　市人民政府推行长期护理保险制度，为符合条件的失能老年人的基本生活照料和与基本生活密切相关的医疗护理提供资金和服务保障。
地方行动与政策成效分开记录
-/
def check_ee41caa27c41_18 : Rule :=
  ⟨"市人民政府", ["推行"], "长期护理保险制度，为符合条件的失能老年人的基本生活照料和与基本生活密切相关的医疗护理提供资金和服务保障"⟩
theorem rule_ee41caa27c41_18 (e : Evidence) (f : String → Fact) :
    ((review check_ee41caa27c41_18 e).1 = .recorded ↔
      check_ee41caa27c41_18.verbs ≠ [] ∧ e.scope check_ee41caa27c41_18.context = .yes ∧
      e.sameSubject check_ee41caa27c41_18.subject = .yes ∧
      ∀ v ∈ check_ee41caa27c41_18.verbs, e.measure v check_ee41caa27c41_18.subject = .yes) ∧
    review check_ee41caa27c41_18 {e with outcome := f} = ((review check_ee41caa27c41_18 e).1, f check_ee41caa27c41_18.subject) :=
  ⟨recorded_iff check_ee41caa27c41_18 e, outcome_independent check_ee41caa27c41_18 e f⟩
example : tests check_ee41caa27c41_18 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

/- 《南宁经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f370a83365
原文节选
第五条（节选）　市人民政府设立南宁经济技术开发区管理委员会（以下简称管理委员会），管理委员会负责管理经济技术开发区事务。
地方行动与政策成效分开记录
-/
def check_be165f0c0486_5 : Rule :=
  ⟨"市人民政府", ["设立"], "南宁经济技术开发区管理委员会（以下简称管理委员会），管理委员会负责管理经济技术开发区事务"⟩
theorem rule_be165f0c0486_5 (e : Evidence) (f : String → Fact) :
    ((review check_be165f0c0486_5 e).1 = .recorded ↔
      check_be165f0c0486_5.verbs ≠ [] ∧ e.scope check_be165f0c0486_5.context = .yes ∧
      e.sameSubject check_be165f0c0486_5.subject = .yes ∧
      ∀ v ∈ check_be165f0c0486_5.verbs, e.measure v check_be165f0c0486_5.subject = .yes) ∧
    review check_be165f0c0486_5 {e with outcome := f} = ((review check_be165f0c0486_5 e).1, f check_be165f0c0486_5.subject) :=
  ⟨recorded_iff check_be165f0c0486_5 e, outcome_independent check_be165f0c0486_5 e f⟩
example : tests check_be165f0c0486_5 =
    [.outside, .pending, .unrelated, .pending, .recorded, .recorded, .recorded,
     .gap, .pending, .recorded, .gap, .recorded, .pending] := by rfl

end LocalLaw.Supplement

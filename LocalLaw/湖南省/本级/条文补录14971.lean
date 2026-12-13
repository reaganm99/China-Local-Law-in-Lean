import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《湖南省价格监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbe3797c45c8
原文节选
第一条（节选）　为了加强价格监督管理，规范价格行为，稳定市场价格总水平，维护消费者、经营者的合法权益和社会公共利益，根据《中华人民共和国价格法》、《价格违法行为行政处罚规定》等法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_44b241a4025d_1 : Rule :=
  ⟨["加强价格监督管理，规范价格行为，稳定市场价格总水平，维护消费者、经营者的合法权益和社会公共利益"], some "根据《中华人民共和国价格法》、《价格违法行为行政处罚规定》等法律、行政法规", some "结合本省实际"⟩
theorem rule_44b241a4025d_1 (e : Review) :
    linked check_44b241a4025d_1 e = true ↔ e.sameVersion = true ∧ check_44b241a4025d_1.goals ≠ [] ∧
      (∀ g ∈ check_44b241a4025d_1.goals, e.supported g = true) ∧
      (∀ s, check_44b241a4025d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_44b241a4025d_1.background = some s → e.identified s = true) :=
  linked_iff check_44b241a4025d_1 e
set_option maxRecDepth 4096 in
example : tests check_44b241a4025d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《湖南省散装水泥条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26410044c6e
原文节选
第一条（节选）　为发展散装水泥，节约资源，保护环境，根据本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_b23c350477b5_1 : Rule :=
  ⟨["发展散装水泥，节约资源，保护环境"], none, some "根据本省实际"⟩
theorem rule_b23c350477b5_1 (e : Review) :
    linked check_b23c350477b5_1 e = true ↔ e.sameVersion = true ∧ check_b23c350477b5_1.goals ≠ [] ∧
      (∀ g ∈ check_b23c350477b5_1.goals, e.supported g = true) ∧
      (∀ s, check_b23c350477b5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b23c350477b5_1.background = some s → e.identified s = true) :=
  linked_iff check_b23c350477b5_1 e
set_option maxRecDepth 4096 in
example : tests check_b23c350477b5_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《湖南省新型墙体材料推广应用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1b41adc31ca
原文节选
第一条（节选）　为推广应用新型墙体材料，保护土地资源和生态环境，节约能源，促进循环经济发展，根据本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_3c67da2c6372_1 : Rule :=
  ⟨["推广应用新型墙体材料，保护土地资源和生态环境，节约能源，促进循环经济发展"], none, some "根据本省实际"⟩
theorem rule_3c67da2c6372_1 (e : Review) :
    linked check_3c67da2c6372_1 e = true ↔ e.sameVersion = true ∧ check_3c67da2c6372_1.goals ≠ [] ∧
      (∀ g ∈ check_3c67da2c6372_1.goals, e.supported g = true) ∧
      (∀ s, check_3c67da2c6372_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3c67da2c6372_1.background = some s → e.identified s = true) :=
  linked_iff check_3c67da2c6372_1 e
set_option maxRecDepth 4096 in
example : tests check_3c67da2c6372_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《湖南省植物园条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176939ff72e1863
原文节选
第一条（节选）　为了加强植物园的规划、建设、保护和管理，推进资源节约型和环境友好型社会建设，根据本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_40bd4deff2af_1 : Rule :=
  ⟨["加强植物园的规划、建设、保护和管理，推进资源节约型和环境友好型社会建设"], none, some "根据本省实际"⟩
theorem rule_40bd4deff2af_1 (e : Review) :
    linked check_40bd4deff2af_1 e = true ↔ e.sameVersion = true ∧ check_40bd4deff2af_1.goals ≠ [] ∧
      (∀ g ∈ check_40bd4deff2af_1.goals, e.supported g = true) ∧
      (∀ s, check_40bd4deff2af_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_40bd4deff2af_1.background = some s → e.identified s = true) :=
  linked_iff check_40bd4deff2af_1 e
set_option maxRecDepth 4096 in
example : tests check_40bd4deff2af_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《湖南省武陵源世界自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176939a094e2582
原文节选
第一条（节选）　为了加强对武陵源世界自然遗产的保护，按照《保护世界文化和自然遗产公约》的要求，根据国家有关法律、法规的规定，制定本条例。
首条整组目的和明示背景核对
-/
def check_74947b0dd3d5_1 : Rule :=
  ⟨["加强对武陵源世界自然遗产的保护"], some "按照《保护世界文化和自然遗产公约》的要求，根据国家有关法律、法规的规定", none⟩
theorem rule_74947b0dd3d5_1 (e : Review) :
    linked check_74947b0dd3d5_1 e = true ↔ e.sameVersion = true ∧ check_74947b0dd3d5_1.goals ≠ [] ∧
      (∀ g ∈ check_74947b0dd3d5_1.goals, e.supported g = true) ∧
      (∀ s, check_74947b0dd3d5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_74947b0dd3d5_1.background = some s → e.identified s = true) :=
  linked_iff check_74947b0dd3d5_1 e
set_option maxRecDepth 4096 in
example : tests check_74947b0dd3d5_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《湖南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bbfc9f2017bc01de01c00b5
原文节选
第一条（节选）　为了规范燃气经营和使用行为，保障人民生命财产安全，维护燃气经营者和使用者的合法权益，根据本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_f34796336f02_1 : Rule :=
  ⟨["规范燃气经营和使用行为，保障人民生命财产安全，维护燃气经营者和使用者的合法权益"], none, some "根据本省实际"⟩
theorem rule_f34796336f02_1 (e : Review) :
    linked check_f34796336f02_1 e = true ↔ e.sameVersion = true ∧ check_f34796336f02_1.goals ≠ [] ∧
      (∀ g ∈ check_f34796336f02_1.goals, e.supported g = true) ∧
      (∀ s, check_f34796336f02_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f34796336f02_1.background = some s → e.identified s = true) :=
  linked_iff check_f34796336f02_1 e
set_option maxRecDepth 4096 in
example : tests check_f34796336f02_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《湖南省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017689132ef80918
原文节选
第一条（节选）　为维护社会治安秩序，保障改革开放和经济建设的顺利进行，根据全国人大常委会《关于加强社会治安综合治理的决定》和有关法律的规定，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_786122e6c2d3_1 : Rule :=
  ⟨["维护社会治安秩序，保障改革开放和经济建设的顺利进行"], some "根据全国人大常委会《关于加强社会治安综合治理的决定》和有关法律的规定", some "结合本省实际"⟩
theorem rule_786122e6c2d3_1 (e : Review) :
    linked check_786122e6c2d3_1 e = true ↔ e.sameVersion = true ∧ check_786122e6c2d3_1.goals ≠ [] ∧
      (∀ g ∈ check_786122e6c2d3_1.goals, e.supported g = true) ∧
      (∀ s, check_786122e6c2d3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_786122e6c2d3_1.background = some s → e.identified s = true) :=
  linked_iff check_786122e6c2d3_1 e
set_option maxRecDepth 4096 in
example : tests check_786122e6c2d3_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《湖南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2db3b63c2954
原文节选
第一条（节选）　为了贯彻新发展理念，推行绿色建造方式，规范绿色建筑活动，助力碳达峰碳中和，实现建筑领域节能减排目标，满足人民美好生活需要，根据法律、行政法规的相关规定，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_373c4c22b665_1 : Rule :=
  ⟨["贯彻新发展理念，推行绿色建造方式，规范绿色建筑活动，助力碳达峰碳中和，实现建筑领域节能减排目标，满足人民美好生活需要"], some "根据法律、行政法规的相关规定", some "结合本省实际"⟩
theorem rule_373c4c22b665_1 (e : Review) :
    linked check_373c4c22b665_1 e = true ↔ e.sameVersion = true ∧ check_373c4c22b665_1.goals ≠ [] ∧
      (∀ g ∈ check_373c4c22b665_1.goals, e.supported g = true) ∧
      (∀ s, check_373c4c22b665_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_373c4c22b665_1.background = some s → e.identified s = true) :=
  linked_iff check_373c4c22b665_1 e
set_option maxRecDepth 4096 in
example : tests check_373c4c22b665_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《湖南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b69034ea44e6
原文节选
第一条（节选）　为了规范公安机关警务辅助人员管理，维护警务辅助人员合法权益，保障和监督警务辅助人员依法履行职责，根据有关法律、行政法规，结合本省实际，制定本条例。
首条整组目的和明示背景核对
-/
def check_59148009aa74_1 : Rule :=
  ⟨["规范公安机关警务辅助人员管理，维护警务辅助人员合法权益，保障和监督警务辅助人员依法履行职责"], some "根据有关法律、行政法规", some "结合本省实际"⟩
theorem rule_59148009aa74_1 (e : Review) :
    linked check_59148009aa74_1 e = true ↔ e.sameVersion = true ∧ check_59148009aa74_1.goals ≠ [] ∧
      (∀ g ∈ check_59148009aa74_1.goals, e.supported g = true) ∧
      (∀ s, check_59148009aa74_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_59148009aa74_1.background = some s → e.identified s = true) :=
  linked_iff check_59148009aa74_1 e
set_option maxRecDepth 4096 in
example : tests check_59148009aa74_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement

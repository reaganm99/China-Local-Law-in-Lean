import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《中国（山东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301758be055d257d3
原文节选
第一条（节选）　为了推进和保障中国（山东）自由贸易试验区的建设和发展，根据有关法律、行政法规和国务院批准的《中国（山东）自由贸易试验区总体方案》，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_4568229a5cfb_1 : Rule :=
  ⟨["推进和保障中国（山东）自由贸易试验区的建设和发展"], some "根据有关法律、行政法规和国务院批准的《中国（山东）自由贸易试验区总体方案》", some "结合本省实际"⟩
theorem rule_4568229a5cfb_1 (e : Review) :
    linked check_4568229a5cfb_1 e = true ↔ e.sameVersion = true ∧ check_4568229a5cfb_1.goals ≠ [] ∧
      (∀ g ∈ check_4568229a5cfb_1.goals, e.supported g = true) ∧
      (∀ s, check_4568229a5cfb_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4568229a5cfb_1.background = some s → e.identified s = true) :=
  linked_iff check_4568229a5cfb_1 e
set_option maxRecDepth 4096 in
example : tests check_4568229a5cfb_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山东省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5b9810687
原文节选
第一条（节选）　为了加速农业科学技术的推广应用，保护农业技术推广者和应用者的合法权益，促进农业生产从传统农业向现代化农业的转变，根据国家有关规定，结合本省实际情况，制定本条例。
制定目的与依据及本地背景核对
-/
def check_207bebde888f_1 : Rule :=
  ⟨["加速农业科学技术的推广应用", "保护农业技术推广者和应用者的合法权益", "促进农业生产从传统农业向现代化农业的转变"], some "根据国家有关规定", some "结合本省实际情况"⟩
theorem rule_207bebde888f_1 (e : Review) :
    linked check_207bebde888f_1 e = true ↔ e.sameVersion = true ∧ check_207bebde888f_1.goals ≠ [] ∧
      (∀ g ∈ check_207bebde888f_1.goals, e.supported g = true) ∧
      (∀ s, check_207bebde888f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_207bebde888f_1.background = some s → e.identified s = true) :=
  linked_iff check_207bebde888f_1 e
set_option maxRecDepth 4096 in
example : tests check_207bebde888f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山东省商品房销售条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3cc9682fd0
原文节选
第一条（节选）　为了规范商品房销售行为，保障商品房买卖双方当事人的合法权益，根据《中华人民共和国城市房地产管理法》和国务院《城市房地产开发经营管理条例》等法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_7ee3cbba4920_1 : Rule :=
  ⟨["规范商品房销售行为", "保障商品房买卖双方当事人的合法权益"], some "根据《中华人民共和国城市房地产管理法》和国务院《城市房地产开发经营管理条例》等法律、行政法规", some "结合本省实际"⟩
theorem rule_7ee3cbba4920_1 (e : Review) :
    linked check_7ee3cbba4920_1 e = true ↔ e.sameVersion = true ∧ check_7ee3cbba4920_1.goals ≠ [] ∧
      (∀ g ∈ check_7ee3cbba4920_1.goals, e.supported g = true) ∧
      (∀ s, check_7ee3cbba4920_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7ee3cbba4920_1.background = some s → e.identified s = true) :=
  linked_iff check_7ee3cbba4920_1 e
set_option maxRecDepth 4096 in
example : tests check_7ee3cbba4920_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山东省地方史志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc10fa1adc
原文节选
第一条（节选）　为了继承和发扬中华民族优秀文化传统，客观记载区域地情，系统积累、保存地方史志文献，服务经济建设和社会发展，结合本省实际，制定本条例。
制定目的与本地前提核对
-/
def check_c0ce3d3cc229_1 : Rule :=
  ⟨["继承和发扬中华民族优秀文化传统", "客观记载区域地情", "系统积累、保存地方史志文献", "服务经济建设和社会发展"], none, some "结合本省实际"⟩
theorem rule_c0ce3d3cc229_1 (e : Review) :
    linked check_c0ce3d3cc229_1 e = true ↔ e.sameVersion = true ∧ check_c0ce3d3cc229_1.goals ≠ [] ∧
      (∀ g ∈ check_c0ce3d3cc229_1.goals, e.supported g = true) ∧
      (∀ s, check_c0ce3d3cc229_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c0ce3d3cc229_1.background = some s → e.identified s = true) :=
  linked_iff check_c0ce3d3cc229_1 e
set_option maxRecDepth 4096 in
example : tests check_c0ce3d3cc229_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《山东省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0ff52c202a5d
原文节选
第一条（节选）　为了保证本省各级人民代表大会代表依法行使代表的职权，履行代表的义务，发挥代表作用，根据《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》（以下简称代表法）《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和其他有关法律的规定，结合本省实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_23bea56af515_1 : Rule :=
  ⟨["保证本省各级人民代表大会代表依法行使代表的职权", "履行代表的义务", "发挥代表作用"], some "根据《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》（以下简称代表法）《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和其他有关法律的规定", some "结合本省实际"⟩
theorem rule_23bea56af515_1 (e : Review) :
    linked check_23bea56af515_1 e = true ↔ e.sameVersion = true ∧ check_23bea56af515_1.goals ≠ [] ∧
      (∀ g ∈ check_23bea56af515_1.goals, e.supported g = true) ∧
      (∀ s, check_23bea56af515_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_23bea56af515_1.background = some s → e.identified s = true) :=
  linked_iff check_23bea56af515_1 e
set_option maxRecDepth 4096 in
example : tests check_23bea56af515_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山东省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826e2d46987
原文节选
第一条（节选）　为了实施《中华人民共和国国家通用语言文字法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_2bb3173de388_1 : Rule :=
  ⟨["实施《中华人民共和国国家通用语言文字法》"], none, some "结合本省实际"⟩
theorem rule_2bb3173de388_1 (e : Review) :
    linked check_2bb3173de388_1 e = true ↔ e.sameVersion = true ∧ check_2bb3173de388_1.goals ≠ [] ∧
      (∀ g ∈ check_2bb3173de388_1.goals, e.supported g = true) ∧
      (∀ s, check_2bb3173de388_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2bb3173de388_1.background = some s → e.identified s = true) :=
  linked_iff check_2bb3173de388_1 e
set_option maxRecDepth 4096 in
example : tests check_2bb3173de388_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《山东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01e9601a73f86
原文节选
第一条（节选）　为了维护残疾人的合法权益，发展残疾人事业，保障残疾人平等地充分参与社会生活，共享社会物质文化成果，根据《中华人民共和国残疾人保障法》和其他有关法律、行政法规，结合本省实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_e6aa27b1e2a6_1 : Rule :=
  ⟨["维护残疾人的合法权益", "发展残疾人事业", "保障残疾人平等地充分参与社会生活", "共享社会物质文化成果"], some "根据《中华人民共和国残疾人保障法》和其他有关法律、行政法规", some "结合本省实际"⟩
theorem rule_e6aa27b1e2a6_1 (e : Review) :
    linked check_e6aa27b1e2a6_1 e = true ↔ e.sameVersion = true ∧ check_e6aa27b1e2a6_1.goals ≠ [] ∧
      (∀ g ∈ check_e6aa27b1e2a6_1.goals, e.supported g = true) ∧
      (∀ s, check_e6aa27b1e2a6_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e6aa27b1e2a6_1.background = some s → e.identified s = true) :=
  linked_iff check_e6aa27b1e2a6_1 e
set_option maxRecDepth 4096 in
example : tests check_e6aa27b1e2a6_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山东省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612829ea786ccc
原文节选
第一条（节选）　为了保证实施《中华人民共和国集会游行示威法》(以下简称《集会游行示威法》)，结合本省实际情况，制定本办法。
制定目的与本地前提核对
-/
def check_97c81e100efc_1 : Rule :=
  ⟨["保证实施《中华人民共和国集会游行示威法》(以下简称《集会游行示威法》)"], none, some "结合本省实际情况"⟩
theorem rule_97c81e100efc_1 (e : Review) :
    linked check_97c81e100efc_1 e = true ↔ e.sameVersion = true ∧ check_97c81e100efc_1.goals ≠ [] ∧
      (∀ g ∈ check_97c81e100efc_1.goals, e.supported g = true) ∧
      (∀ s, check_97c81e100efc_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_97c81e100efc_1.background = some s → e.identified s = true) :=
  linked_iff check_97c81e100efc_1 e
set_option maxRecDepth 4096 in
example : tests check_97c81e100efc_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《山东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbdb1d1aa5
原文节选
第一条（节选）　为了加强对档案的管理和收集、整理工作，发展档案事业，有效的保护和利用档案，为社会主义现代化建设服务，根据《中华人民共和国档案法》（以下简称档案法）和《中华人民共和国档案法实施办法》（以下简称档案法实施办法），结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_053f8eff7652_1 : Rule :=
  ⟨["加强对档案的管理和收集、整理工作", "发展档案事业", "有效的保护和利用档案", "为社会主义现代化建设服务"], some "根据《中华人民共和国档案法》（以下简称档案法）和《中华人民共和国档案法实施办法》（以下简称档案法实施办法）", some "结合本省实际"⟩
theorem rule_053f8eff7652_1 (e : Review) :
    linked check_053f8eff7652_1 e = true ↔ e.sameVersion = true ∧ check_053f8eff7652_1.goals ≠ [] ∧
      (∀ g ∈ check_053f8eff7652_1.goals, e.supported g = true) ∧
      (∀ s, check_053f8eff7652_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_053f8eff7652_1.background = some s → e.identified s = true) :=
  linked_iff check_053f8eff7652_1 e
set_option maxRecDepth 4096 in
example : tests check_053f8eff7652_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山东省残疾预防和残疾人康复条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ea0b225d797a
原文节选
第一条（节选）　为了预防残疾的发生、减轻残疾程度，帮助残疾人恢复或者补偿功能，促进残疾人平等、充分地参与社会生活，发展残疾预防和残疾人康复事业，根据《中华人民共和国残疾人保障法》《残疾预防和残疾人康复条例》等法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_3fb46c567450_1 : Rule :=
  ⟨["预防残疾的发生、减轻残疾程度", "帮助残疾人恢复或者补偿功能", "促进残疾人平等、充分地参与社会生活", "发展残疾预防和残疾人康复事业"], some "根据《中华人民共和国残疾人保障法》《残疾预防和残疾人康复条例》等法律、行政法规", some "结合本省实际"⟩
theorem rule_3fb46c567450_1 (e : Review) :
    linked check_3fb46c567450_1 e = true ↔ e.sameVersion = true ∧ check_3fb46c567450_1.goals ≠ [] ∧
      (∀ g ∈ check_3fb46c567450_1.goals, e.supported g = true) ∧
      (∀ s, check_3fb46c567450_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3fb46c567450_1.background = some s → e.identified s = true) :=
  linked_iff check_3fb46c567450_1 e
set_option maxRecDepth 4096 in
example : tests check_3fb46c567450_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《山东省种子条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a0ed82f00ae
原文节选
第一条（节选）　为了加强种质资源保护和利用，规范品种选育、种子生产经营和管理行为，维护种子生产经营者和使用者的合法权益，提高种子质量，促进农业和林业健康发展，推动乡村振兴战略实施,根据《中华人民共和国种子法》等法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_d9e5e12fe0d8_1 : Rule :=
  ⟨["加强种质资源保护和利用", "规范品种选育、种子生产经营和管理行为", "维护种子生产经营者和使用者的合法权益", "提高种子质量", "促进农业和林业健康发展", "推动乡村振兴战略实施"], some "根据《中华人民共和国种子法》等法律、行政法规", some "结合本省实际"⟩
theorem rule_d9e5e12fe0d8_1 (e : Review) :
    linked check_d9e5e12fe0d8_1 e = true ↔ e.sameVersion = true ∧ check_d9e5e12fe0d8_1.goals ≠ [] ∧
      (∀ g ∈ check_d9e5e12fe0d8_1.goals, e.supported g = true) ∧
      (∀ s, check_d9e5e12fe0d8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d9e5e12fe0d8_1.background = some s → e.identified s = true) :=
  linked_iff check_d9e5e12fe0d8_1 e
set_option maxRecDepth 4096 in
example : tests check_d9e5e12fe0d8_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement

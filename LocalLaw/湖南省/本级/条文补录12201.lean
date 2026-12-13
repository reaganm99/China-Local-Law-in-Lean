import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《中国（湖南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e767ffe7c311c
原文节选
第一条（节选）　为了推进和保障中国（湖南）自由贸易试验区建设发展，根据有关法律、行政法规和国务院批准的《中国（湖南）自由贸易试验区总体方案》，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_d2f6b02d9abf_1 : Rule :=
  ⟨["推进和保障中国（湖南）自由贸易试验区建设发展"], some "根据有关法律、行政法规和国务院批准的《中国（湖南）自由贸易试验区总体方案》", some "结合本省实际"⟩
theorem rule_d2f6b02d9abf_1 (e : Review) :
    linked check_d2f6b02d9abf_1 e = true ↔ e.sameVersion = true ∧ check_d2f6b02d9abf_1.goals ≠ [] ∧
      (∀ g ∈ check_d2f6b02d9abf_1.goals, e.supported g = true) ∧
      (∀ s, check_d2f6b02d9abf_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d2f6b02d9abf_1.background = some s → e.identified s = true) :=
  linked_iff check_d2f6b02d9abf_1 e
set_option maxRecDepth 4096 in
example : tests check_d2f6b02d9abf_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《湖南省乡村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f923e610b
原文节选
第一条（节选）　为了加强乡村公路的建设、养护和管理，根据《中华人民共和国公路法》和其他有关法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_d40ee9839b61_1 : Rule :=
  ⟨["加强乡村公路的建设、养护和管理"], some "根据《中华人民共和国公路法》和其他有关法律、行政法规", some "结合本省实际"⟩
theorem rule_d40ee9839b61_1 (e : Review) :
    linked check_d40ee9839b61_1 e = true ↔ e.sameVersion = true ∧ check_d40ee9839b61_1.goals ≠ [] ∧
      (∀ g ∈ check_d40ee9839b61_1.goals, e.supported g = true) ∧
      (∀ s, check_d40ee9839b61_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d40ee9839b61_1.background = some s → e.identified s = true) :=
  linked_iff check_d40ee9839b61_1 e
set_option maxRecDepth 4096 in
example : tests check_d40ee9839b61_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《湖南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26412794c91
原文节选
第一条（节选）　为了实施《中华人民共和国乡村振兴促进法》，结合本省实际，制定本条例。
制定目的与本地前提核对
-/
def check_6454d1955f5a_1 : Rule :=
  ⟨["实施《中华人民共和国乡村振兴促进法》"], none, some "结合本省实际"⟩
theorem rule_6454d1955f5a_1 (e : Review) :
    linked check_6454d1955f5a_1 e = true ↔ e.sameVersion = true ∧ check_6454d1955f5a_1.goals ≠ [] ∧
      (∀ g ∈ check_6454d1955f5a_1.goals, e.supported g = true) ∧
      (∀ s, check_6454d1955f5a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6454d1955f5a_1.background = some s → e.identified s = true) :=
  linked_iff check_6454d1955f5a_1 e
set_option maxRecDepth 4096 in
example : tests check_6454d1955f5a_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《湖南省乡镇财政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817d2f5586e
原文节选
第一条（节选）　为了规范乡、民族乡、镇（以下简称乡镇）财政行为，加强乡镇财政管理和监督，促进乡镇经济社会发展，根据有关法律和行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_a3165bd450e6_1 : Rule :=
  ⟨["规范乡、民族乡、镇（以下简称乡镇）财政行为", "加强乡镇财政管理和监督", "促进乡镇经济社会发展"], some "根据有关法律和行政法规", some "结合本省实际"⟩
theorem rule_a3165bd450e6_1 (e : Review) :
    linked check_a3165bd450e6_1 e = true ↔ e.sameVersion = true ∧ check_a3165bd450e6_1.goals ≠ [] ∧
      (∀ g ∈ check_a3165bd450e6_1.goals, e.supported g = true) ∧
      (∀ s, check_a3165bd450e6_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a3165bd450e6_1.background = some s → e.identified s = true) :=
  linked_iff check_a3165bd450e6_1 e
set_option maxRecDepth 4096 in
example : tests check_a3165bd450e6_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《湖南省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197e4229e5a35ac
原文节选
第一条（节选）　为了保障和规范省人民代表大会常务委员会（以下简称省人大常委会）依法行使讨论、决定本行政区域内重大事项的职权，根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》和其他法律的有关规定，结合本省实际，制定本规定。
制定目的与依据及本地背景核对
-/
def check_89b11d5aa2ba_1 : Rule :=
  ⟨["保障和规范省人民代表大会常务委员会（以下简称省人大常委会）依法行使讨论、决定本行政区域内重大事项的职权"], some "根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》和其他法律的有关规定", some "结合本省实际"⟩
theorem rule_89b11d5aa2ba_1 (e : Review) :
    linked check_89b11d5aa2ba_1 e = true ↔ e.sameVersion = true ∧ check_89b11d5aa2ba_1.goals ≠ [] ∧
      (∀ g ∈ check_89b11d5aa2ba_1.goals, e.supported g = true) ∧
      (∀ s, check_89b11d5aa2ba_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_89b11d5aa2ba_1.background = some s → e.identified s = true) :=
  linked_iff check_89b11d5aa2ba_1 e
set_option maxRecDepth 4096 in
example : tests check_89b11d5aa2ba_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《湖南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880e74f3a58
原文节选
第一条（节选）　为了对基本农田实行特殊保护，严格控制占用基本农田，稳定耕地面积，提高耕地质量，促进农业生产和社会经济的可持续发展，根据《中华人民共和国农业法》、《中华人民共和国土地管理法》和国务院《基本农田保护条例》的规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_4dcc74973216_1 : Rule :=
  ⟨["对基本农田实行特殊保护", "严格控制占用基本农田", "稳定耕地面积", "提高耕地质量", "促进农业生产和社会经济的可持续发展"], some "根据《中华人民共和国农业法》、《中华人民共和国土地管理法》和国务院《基本农田保护条例》的规定", some "结合本省实际"⟩
theorem rule_4dcc74973216_1 (e : Review) :
    linked check_4dcc74973216_1 e = true ↔ e.sameVersion = true ∧ check_4dcc74973216_1.goals ≠ [] ∧
      (∀ g ∈ check_4dcc74973216_1.goals, e.supported g = true) ∧
      (∀ s, check_4dcc74973216_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4dcc74973216_1.background = some s → e.identified s = true) :=
  linked_iff check_4dcc74973216_1 e
set_option maxRecDepth 4096 in
example : tests check_4dcc74973216_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《湖南省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bfd06de2265
原文节选
第一条（节选）　为了实施《中华人民共和国国家通用语言文字法》，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_113011d98c25_1 : Rule :=
  ⟨["实施《中华人民共和国国家通用语言文字法》"], none, some "结合本省实际"⟩
theorem rule_113011d98c25_1 (e : Review) :
    linked check_113011d98c25_1 e = true ↔ e.sameVersion = true ∧ check_113011d98c25_1.goals ≠ [] ∧
      (∀ g ∈ check_113011d98c25_1.goals, e.supported g = true) ∧
      (∀ s, check_113011d98c25_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_113011d98c25_1.background = some s → e.identified s = true) :=
  linked_iff check_113011d98c25_1 e
set_option maxRecDepth 4096 in
example : tests check_113011d98c25_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《湖南省社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff80818181d823c50181f6c410895ca3
原文节选
第一条（节选）　为了加强和规范社会科学普及工作,培养公民的社会主义核心价值观,提高公民的社会科学文化素养,根据《中华人民共和国科学技术普及法》和其他有关法律、行政法规,结合本省实际,制定本条例。
制定目的与依据及本地背景核对
-/
def check_2944a0f4e6bb_1 : Rule :=
  ⟨["加强和规范社会科学普及工作", "培养公民的社会主义核心价值观", "提高公民的社会科学文化素养"], some "根据《中华人民共和国科学技术普及法》和其他有关法律、行政法规", some "结合本省实际"⟩
theorem rule_2944a0f4e6bb_1 (e : Review) :
    linked check_2944a0f4e6bb_1 e = true ↔ e.sameVersion = true ∧ check_2944a0f4e6bb_1.goals ≠ [] ∧
      (∀ g ∈ check_2944a0f4e6bb_1.goals, e.supported g = true) ∧
      (∀ s, check_2944a0f4e6bb_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2944a0f4e6bb_1.background = some s → e.identified s = true) :=
  linked_iff check_2944a0f4e6bb_1 e
set_option maxRecDepth 4096 in
example : tests check_2944a0f4e6bb_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《湖南省社区居家养老助餐服务若干规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018519366cda145a
原文节选
第一条（节选）　为了给本省行政区域内依托社区服务养老的居家老年人提供就餐、送餐等方面帮助和便利，满足老年人生活需求，制定本规定。
制定目的中多项目标核对
-/
def check_444a93d7f56a_1 : Rule :=
  ⟨["给本省行政区域内依托社区服务养老的居家老年人提供就餐、送餐等方面帮助和便利", "满足老年人生活需求"], none, none⟩
theorem rule_444a93d7f56a_1 (e : Review) :
    linked check_444a93d7f56a_1 e = true ↔ e.sameVersion = true ∧ check_444a93d7f56a_1.goals ≠ [] ∧
      (∀ g ∈ check_444a93d7f56a_1.goals, e.supported g = true) ∧
      (∀ s, check_444a93d7f56a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_444a93d7f56a_1.background = some s → e.identified s = true) :=
  linked_iff check_444a93d7f56a_1 e
set_option maxRecDepth 4096 in
example : tests check_444a93d7f56a_1 =
    [true, false, false, false, false, true, true, false] := by rfl

/- 《湖南省紫鹊界梯田梅山龙宫风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017693a34cf4187b
原文节选
第一条（节选）　为了加强对紫鹊界梯田梅山龙宫风景名胜区（以下简称风景名胜区）的管理,有效保护和合理利用风景名胜资源,根据国务院《风景名胜区条例》和其他有关法律、行政法规的规定，制定本条例。
制定目的与明列依据核对
-/
def check_702541819ee8_1 : Rule :=
  ⟨["加强对紫鹊界梯田梅山龙宫风景名胜区（以下简称风景名胜区）的管理", "有效保护和合理利用风景名胜资源"], some "根据国务院《风景名胜区条例》和其他有关法律、行政法规的规定", none⟩
theorem rule_702541819ee8_1 (e : Review) :
    linked check_702541819ee8_1 e = true ↔ e.sameVersion = true ∧ check_702541819ee8_1.goals ≠ [] ∧
      (∀ g ∈ check_702541819ee8_1.goals, e.supported g = true) ∧
      (∀ s, check_702541819ee8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_702541819ee8_1.background = some s → e.identified s = true) :=
  linked_iff check_702541819ee8_1 e
set_option maxRecDepth 4096 in
example : tests check_702541819ee8_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《湖南省长株潭城市群区域规划条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1b8daf53fb2
原文节选
第一条（节选）　为科学编制和有效实施长株潭城市群区域规划，推进长株潭城市群资源节约型和环境友好型社会建设，促进长株潭城市群区域经济和社会协调、可持续发展，根据国家有关规定，结合长株潭城市群区域的实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_e14b7212c4f1_1 : Rule :=
  ⟨["科学编制和有效实施长株潭城市群区域规划", "推进长株潭城市群资源节约型和环境友好型社会建设", "促进长株潭城市群区域经济和社会协调、可持续发展"], some "根据国家有关规定", some "结合长株潭城市群区域的实际"⟩
theorem rule_e14b7212c4f1_1 (e : Review) :
    linked check_e14b7212c4f1_1 e = true ↔ e.sameVersion = true ∧ check_e14b7212c4f1_1.goals ≠ [] ∧
      (∀ g ∈ check_e14b7212c4f1_1.goals, e.supported g = true) ∧
      (∀ s, check_e14b7212c4f1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e14b7212c4f1_1.background = some s → e.identified s = true) :=
  linked_iff check_e14b7212c4f1_1 e
set_option maxRecDepth 4096 in
example : tests check_e14b7212c4f1_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《湖南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401829185952c16cf
原文节选
第一条（节选）　为了规范和加强县级以上人民代表大会及其常务委员会对政府预算的全口径审查和全过程监管，强化预算约束，提高财政资金使用绩效，保障和促进经济社会健康发展，根据《中华人民共和国预算法》《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_7f6c61f49d03_1 : Rule :=
  ⟨["规范和加强县级以上人民代表大会及其常务委员会对政府预算的全口径审查和全过程监管", "强化预算约束", "提高财政资金使用绩效", "保障和促进经济社会健康发展"], some "根据《中华人民共和国预算法》《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律、行政法规", some "结合本省实际"⟩
theorem rule_7f6c61f49d03_1 (e : Review) :
    linked check_7f6c61f49d03_1 e = true ↔ e.sameVersion = true ∧ check_7f6c61f49d03_1.goals ≠ [] ∧
      (∀ g ∈ check_7f6c61f49d03_1.goals, e.supported g = true) ∧
      (∀ s, check_7f6c61f49d03_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7f6c61f49d03_1.background = some s → e.identified s = true) :=
  linked_iff check_7f6c61f49d03_1 e
set_option maxRecDepth 4096 in
example : tests check_7f6c61f49d03_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《湖南省食品生产加工小作坊小餐饮和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f66d571265d
原文节选
第一条（节选）　为了规范食品生产加工小作坊（以下简称小作坊）、小餐饮和食品摊贩的食品生产经营行为，保证食品安全，保障公众身体健康和生命安全，根据《中华人民共和国食品安全法》和其他有关法律、行政法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_8f5076f2d086_1 : Rule :=
  ⟨["规范食品生产加工小作坊（以下简称小作坊）、小餐饮和食品摊贩的食品生产经营行为", "保证食品安全", "保障公众身体健康和生命安全"], some "根据《中华人民共和国食品安全法》和其他有关法律、行政法规", some "结合本省实际"⟩
theorem rule_8f5076f2d086_1 (e : Review) :
    linked check_8f5076f2d086_1 e = true ↔ e.sameVersion = true ∧ check_8f5076f2d086_1.goals ≠ [] ∧
      (∀ g ∈ check_8f5076f2d086_1.goals, e.supported g = true) ∧
      (∀ s, check_8f5076f2d086_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8f5076f2d086_1.background = some s → e.identified s = true) :=
  linked_iff check_8f5076f2d086_1 e
set_option maxRecDepth 4096 in
example : tests check_8f5076f2d086_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement

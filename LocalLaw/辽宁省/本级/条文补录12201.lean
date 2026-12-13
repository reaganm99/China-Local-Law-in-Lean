import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《辽宁沿海经济带发展促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8b35a3956
原文节选
第一条（节选）　为了促进和保障辽宁沿海经济带（以下简称沿海经济带）又好又快发展，根据国家有关规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_0021bdbda01c_1 : Rule :=
  ⟨["促进和保障辽宁沿海经济带（以下简称沿海经济带）又好又快发展"], some "根据国家有关规定", some "结合本省实际"⟩
theorem rule_0021bdbda01c_1 (e : Review) :
    linked check_0021bdbda01c_1 e = true ↔ e.sameVersion = true ∧ check_0021bdbda01c_1.goals ≠ [] ∧
      (∀ g ∈ check_0021bdbda01c_1.goals, e.supported g = true) ∧
      (∀ s, check_0021bdbda01c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0021bdbda01c_1.background = some s → e.identified s = true) :=
  linked_iff check_0021bdbda01c_1 e
set_option maxRecDepth 4096 in
example : tests check_0021bdbda01c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《辽宁省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802316243c6
原文节选
第一条（节选）　为了加强辽宁省人民代表大会常务委员会（以下简称常委会）组织制度建设，使常委会组成人员更好地履行职责，依据宪法和法律的有关规定，结合常委会工作的实际，制定本守则。
制定目的与依据及本地背景核对
-/
def check_bcef060551eb_1 : Rule :=
  ⟨["加强辽宁省人民代表大会常务委员会（以下简称常委会）组织制度建设", "使常委会组成人员更好地履行职责"], some "依据宪法和法律的有关规定", some "结合常委会工作的实际"⟩
theorem rule_bcef060551eb_1 (e : Review) :
    linked check_bcef060551eb_1 e = true ↔ e.sameVersion = true ∧ check_bcef060551eb_1.goals ≠ [] ∧
      (∀ g ∈ check_bcef060551eb_1.goals, e.supported g = true) ∧
      (∀ s, check_bcef060551eb_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_bcef060551eb_1.background = some s → e.identified s = true) :=
  linked_iff check_bcef060551eb_1 e
set_option maxRecDepth 4096 in
example : tests check_bcef060551eb_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《辽宁省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869056a27ab
原文节选
第一条（节选）　为了维护市场价格秩序，规范价格行为，保护国家利益和生产者、经营者、消费者的合法权益，促进经济发展，根据国家有关法律、法规，制定本条例。
制定目的与明列依据核对
-/
def check_74eb9f6ab263_1 : Rule :=
  ⟨["维护市场价格秩序", "规范价格行为", "保护国家利益和生产者、经营者、消费者的合法权益", "促进经济发展"], some "根据国家有关法律、法规", none⟩
theorem rule_74eb9f6ab263_1 (e : Review) :
    linked check_74eb9f6ab263_1 e = true ↔ e.sameVersion = true ∧ check_74eb9f6ab263_1.goals ≠ [] ∧
      (∀ g ∈ check_74eb9f6ab263_1.goals, e.supported g = true) ∧
      (∀ s, check_74eb9f6ab263_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_74eb9f6ab263_1.background = some s → e.identified s = true) :=
  linked_iff check_74eb9f6ab263_1 e
set_option maxRecDepth 4096 in
example : tests check_74eb9f6ab263_1 =
    [true, false, false, false, false, false, true, false] := by rfl

/- 《辽宁省会计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280214fb43a6
原文节选
第一条（节选）　为了规范会计行为，保证会计资料真实、完整，加强经济管理和财务管理，提高经济效益，发挥会计在维护社会主义市场经济秩序中的作用，根据《中华人民共和国会计法》（以下简称《会计法》）和有关法律、法规，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_b2252afcbf85_1 : Rule :=
  ⟨["规范会计行为", "保证会计资料真实、完整", "加强经济管理和财务管理", "提高经济效益", "发挥会计在维护社会主义市场经济秩序中的作用"], some "根据《中华人民共和国会计法》（以下简称《会计法》）和有关法律、法规", some "结合本省实际"⟩
theorem rule_b2252afcbf85_1 (e : Review) :
    linked check_b2252afcbf85_1 e = true ↔ e.sameVersion = true ∧ check_b2252afcbf85_1.goals ≠ [] ∧
      (∀ g ∈ check_b2252afcbf85_1.goals, e.supported g = true) ∧
      (∀ s, check_b2252afcbf85_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b2252afcbf85_1.background = some s → e.identified s = true) :=
  linked_iff check_b2252afcbf85_1 e
set_option maxRecDepth 4096 in
example : tests check_b2252afcbf85_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《辽宁省农业集体经济承包合同条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6335cef00b7
原文节选
第一条（节选）　为了稳定、完善以家庭承包经营为基础、统分结合的双层经营体制，加强农业集体经济承包合同（以下简称农业承包合同）管理，保护合同当事人的合法权益，促进农村社会主义市场经济的发展，根据国家有关法律、法规，结合我省实际，特制定本条例。
制定目的与依据及本地背景核对
-/
def check_77494c24e603_1 : Rule :=
  ⟨["稳定、完善以家庭承包经营为基础、统分结合的双层经营体制", "加强农业集体经济承包合同（以下简称农业承包合同）管理", "保护合同当事人的合法权益", "促进农村社会主义市场经济的发展"], some "根据国家有关法律、法规", some "结合我省实际"⟩
theorem rule_77494c24e603_1 (e : Review) :
    linked check_77494c24e603_1 e = true ↔ e.sameVersion = true ∧ check_77494c24e603_1.goals ≠ [] ∧
      (∀ g ∈ check_77494c24e603_1.goals, e.supported g = true) ∧
      (∀ s, check_77494c24e603_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_77494c24e603_1.background = some s → e.identified s = true) :=
  linked_iff check_77494c24e603_1 e
set_option maxRecDepth 4096 in
example : tests check_77494c24e603_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《辽宁省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75de75fd78ec
原文节选
第一条（节选）　为了加强和规范县、自治县、不设区的市、市辖区的人民代表大会常务委员会（以下简称县级人大常委会）街道工作委员会的工作，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_d6cbd0c27456_1 : Rule :=
  ⟨["加强和规范县、自治县、不设区的市、市辖区的人民代表大会常务委员会（以下简称县级人大常委会）街道工作委员会的工作"], some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律规定", some "结合本省实际"⟩
theorem rule_d6cbd0c27456_1 (e : Review) :
    linked check_d6cbd0c27456_1 e = true ↔ e.sameVersion = true ∧ check_d6cbd0c27456_1.goals ≠ [] ∧
      (∀ g ∈ check_d6cbd0c27456_1.goals, e.supported g = true) ∧
      (∀ s, check_d6cbd0c27456_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d6cbd0c27456_1.background = some s → e.identified s = true) :=
  linked_iff check_d6cbd0c27456_1 e
set_option maxRecDepth 4096 in
example : tests check_d6cbd0c27456_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《辽宁省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a44d81153f95
原文节选
第一条（节选）　为了充分挖掘数据资源，发挥数据效用，加快大数据发展，建设数字辽宁、智造强省，根据法律、行政法规和国家有关规定，结合本省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_7cf02a14d973_1 : Rule :=
  ⟨["充分挖掘数据资源", "发挥数据效用", "加快大数据发展", "建设数字辽宁、智造强省"], some "根据法律、行政法规和国家有关规定", some "结合本省实际"⟩
theorem rule_7cf02a14d973_1 (e : Review) :
    linked check_7cf02a14d973_1 e = true ↔ e.sameVersion = true ∧ check_7cf02a14d973_1.goals ≠ [] ∧
      (∀ g ∈ check_7cf02a14d973_1.goals, e.supported g = true) ∧
      (∀ s, check_7cf02a14d973_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7cf02a14d973_1.background = some s → e.identified s = true) :=
  linked_iff check_7cf02a14d973_1 e
set_option maxRecDepth 4096 in
example : tests check_7cf02a14d973_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《辽宁省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d659470000e3
原文节选
第一条（节选）　为了贯彻实施《中华人民共和国农村土地承包法》（以下简称《土地承包法》），依据有关法律法规，结合我省实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_06a8b8388e5b_1 : Rule :=
  ⟨["贯彻实施《中华人民共和国农村土地承包法》（以下简称《土地承包法》）"], some "依据有关法律法规", some "结合我省实际"⟩
theorem rule_06a8b8388e5b_1 (e : Review) :
    linked check_06a8b8388e5b_1 e = true ↔ e.sameVersion = true ∧ check_06a8b8388e5b_1.goals ≠ [] ∧
      (∀ g ∈ check_06a8b8388e5b_1.goals, e.supported g = true) ∧
      (∀ s, check_06a8b8388e5b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_06a8b8388e5b_1.background = some s → e.identified s = true) :=
  linked_iff check_06a8b8388e5b_1 e
set_option maxRecDepth 4096 in
example : tests check_06a8b8388e5b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《辽宁省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4d471932ce
原文节选
第一条（节选）　为了支持、引导农民专业合作社的发展，规范农民专业合作社的组织和行为，保护农民专业合作社及其成员的合法权益，促进农业和农村经济的发展，根据《中华人民共和国农民专业合作社法》（以下简称《农民专业合作社法》）和有关法律、法规，结合本省实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_7ce4974ab7a9_1 : Rule :=
  ⟨["支持、引导农民专业合作社的发展", "规范农民专业合作社的组织和行为", "保护农民专业合作社及其成员的合法权益", "促进农业和农村经济的发展"], some "根据《中华人民共和国农民专业合作社法》（以下简称《农民专业合作社法》）和有关法律、法规", some "结合本省实际"⟩
theorem rule_7ce4974ab7a9_1 (e : Review) :
    linked check_7ce4974ab7a9_1 e = true ↔ e.sameVersion = true ∧ check_7ce4974ab7a9_1.goals ≠ [] ∧
      (∀ g ∈ check_7ce4974ab7a9_1.goals, e.supported g = true) ∧
      (∀ s, check_7ce4974ab7a9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7ce4974ab7a9_1.background = some s → e.identified s = true) :=
  linked_iff check_7ce4974ab7a9_1 e
set_option maxRecDepth 4096 in
example : tests check_7ce4974ab7a9_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文节选
第一条（节选）　为了全面准确实施《中华人民共和国各级人民代表大会常务委员会监督法》（以下简称监督法），保障本省各级人民代表大会常务委员会（以下简称常务委员会）依法行使监督职权，根据监督法和有关法律的规定，结合本省实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_2f9819b82902_1 : Rule :=
  ⟨["全面准确实施《中华人民共和国各级人民代表大会常务委员会监督法》（以下简称监督法）", "保障本省各级人民代表大会常务委员会（以下简称常务委员会）依法行使监督职权"], some "根据监督法和有关法律的规定", some "结合本省实际"⟩
theorem rule_2f9819b82902_1 (e : Review) :
    linked check_2f9819b82902_1 e = true ↔ e.sameVersion = true ∧ check_2f9819b82902_1.goals ≠ [] ∧
      (∀ g ∈ check_2f9819b82902_1.goals, e.supported g = true) ∧
      (∀ s, check_2f9819b82902_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2f9819b82902_1.background = some s → e.identified s = true) :=
  linked_iff check_2f9819b82902_1 e
set_option maxRecDepth 4096 in
example : tests check_2f9819b82902_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《辽宁省实施《中华人民共和国国家通用语言文字法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810cd6f5136
原文节选
第一条（节选）　为贯彻实施《中华人民共和国国家通用语言文字法》，结合本省实际，制定本规定。
制定目的与本地前提核对
-/
def check_0473f72108c5_1 : Rule :=
  ⟨["贯彻实施《中华人民共和国国家通用语言文字法》"], none, some "结合本省实际"⟩
theorem rule_0473f72108c5_1 (e : Review) :
    linked check_0473f72108c5_1 e = true ↔ e.sameVersion = true ∧ check_0473f72108c5_1.goals ≠ [] ∧
      (∀ g ∈ check_0473f72108c5_1.goals, e.supported g = true) ∧
      (∀ s, check_0473f72108c5_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0473f72108c5_1.background = some s → e.identified s = true) :=
  linked_iff check_0473f72108c5_1 e
set_option maxRecDepth 4096 in
example : tests check_0473f72108c5_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《辽宁省实施《中华人民共和国工会法》规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b1376ce734f
原文节选
第一条（节选）　为贯彻实施《中华人民共和国工会法》（以下简称《工会法》），依据有关法律、法规，结合我省实际，制定本规定。
制定目的与依据及本地背景核对
-/
def check_d70e081f13f4_1 : Rule :=
  ⟨["贯彻实施《中华人民共和国工会法》（以下简称《工会法》）"], some "依据有关法律、法规", some "结合我省实际"⟩
theorem rule_d70e081f13f4_1 (e : Review) :
    linked check_d70e081f13f4_1 e = true ↔ e.sameVersion = true ∧ check_d70e081f13f4_1.goals ≠ [] ∧
      (∀ g ∈ check_d70e081f13f4_1.goals, e.supported g = true) ∧
      (∀ s, check_d70e081f13f4_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d70e081f13f4_1.background = some s → e.identified s = true) :=
  linked_iff check_d70e081f13f4_1 e
set_option maxRecDepth 4096 in
example : tests check_d70e081f13f4_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《辽宁省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807eb3249ce
原文节选
第一条（节选）　为实施《中华人民共和国民族区域自治法》（以下简称《民族区域自治法》）和有关法律、法规，保障自治县依法行使自治权，加快自治县发展，增进民族团结，促进各民族共同繁荣，结合本省实际，制定本办法。
制定目的与本地前提核对
-/
def check_4d8ffbd0de34_1 : Rule :=
  ⟨["实施《中华人民共和国民族区域自治法》（以下简称《民族区域自治法》）和有关法律、法规", "保障自治县依法行使自治权", "加快自治县发展", "增进民族团结", "促进各民族共同繁荣"], none, some "结合本省实际"⟩
theorem rule_4d8ffbd0de34_1 (e : Review) :
    linked check_4d8ffbd0de34_1 e = true ↔ e.sameVersion = true ∧ check_4d8ffbd0de34_1.goals ≠ [] ∧
      (∀ g ∈ check_4d8ffbd0de34_1.goals, e.supported g = true) ∧
      (∀ s, check_4d8ffbd0de34_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4d8ffbd0de34_1.background = some s → e.identified s = true) :=
  linked_iff check_4d8ffbd0de34_1 e
set_option maxRecDepth 4096 in
example : tests check_4d8ffbd0de34_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《辽宁省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a490319aa
原文节选
第一条（节选）　为了发展我省气象事业，根据《中华人民共和国气象法》（以下简称《气象法》），结合本省实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_65e28550e7d9_1 : Rule :=
  ⟨["发展我省气象事业"], some "根据《中华人民共和国气象法》（以下简称《气象法》）", some "结合本省实际"⟩
theorem rule_65e28550e7d9_1 (e : Review) :
    linked check_65e28550e7d9_1 e = true ↔ e.sameVersion = true ∧ check_65e28550e7d9_1.goals ≠ [] ∧
      (∀ g ∈ check_65e28550e7d9_1.goals, e.supported g = true) ∧
      (∀ s, check_65e28550e7d9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_65e28550e7d9_1.background = some s → e.identified s = true) :=
  linked_iff check_65e28550e7d9_1 e
set_option maxRecDepth 4096 in
example : tests check_65e28550e7d9_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《辽宁省实施资源税法授权事项的方案》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e50b04a0e50
原文节选
第一条（节选）　为加强和规范资源税减免税管理，根据《中华人民共和国资源税法》第七条规定，结合我省实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_b2a3ffcb0c1a_1 : Rule :=
  ⟨["加强和规范资源税减免税管理"], some "根据《中华人民共和国资源税法》第七条规定", some "结合我省实际"⟩
theorem rule_b2a3ffcb0c1a_1 (e : Review) :
    linked check_b2a3ffcb0c1a_1 e = true ↔ e.sameVersion = true ∧ check_b2a3ffcb0c1a_1.goals ≠ [] ∧
      (∀ g ∈ check_b2a3ffcb0c1a_1.goals, e.supported g = true) ∧
      (∀ s, check_b2a3ffcb0c1a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b2a3ffcb0c1a_1.background = some s → e.identified s = true) :=
  linked_iff check_b2a3ffcb0c1a_1 e
set_option maxRecDepth 4096 in
example : tests check_b2a3ffcb0c1a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《辽宁省惩戒严重失信行为规定》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e00eb5c2c2c
原文节选
第一条（节选）　为了惩戒严重失信行为，加快法治环境、信用环境建设，营造诚实守信的社会氛围，推动营商环境不断优化，根据法律、法规和国家有关规定，结合本省实际，制定本规定。
制定目的与依据及本地背景核对
-/
def check_57b5101e62f8_1 : Rule :=
  ⟨["惩戒严重失信行为", "加快法治环境、信用环境建设", "营造诚实守信的社会氛围", "推动营商环境不断优化"], some "根据法律、法规和国家有关规定", some "结合本省实际"⟩
theorem rule_57b5101e62f8_1 (e : Review) :
    linked check_57b5101e62f8_1 e = true ↔ e.sameVersion = true ∧ check_57b5101e62f8_1.goals ≠ [] ∧
      (∀ g ∈ check_57b5101e62f8_1.goals, e.supported g = true) ∧
      (∀ s, check_57b5101e62f8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_57b5101e62f8_1.background = some s → e.identified s = true) :=
  linked_iff check_57b5101e62f8_1 e
set_option maxRecDepth 4096 in
example : tests check_57b5101e62f8_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《辽宁省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701723a56c2571874
原文节选
第一条（节选）　为了保护和合理利用林木种质资源，规范林木品种选育和林木种子生产、经营、使用行为，维护林木品种选育者和林木种子生产者、经营者、使用者的合法权益，促进林业发展，根据《中华人民共和国种子法》（以下简称《种子法》），结合我省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_ad0f5e45c51b_1 : Rule :=
  ⟨["保护和合理利用林木种质资源", "规范林木品种选育和林木种子生产、经营、使用行为", "维护林木品种选育者和林木种子生产者、经营者、使用者的合法权益", "促进林业发展"], some "根据《中华人民共和国种子法》（以下简称《种子法》）", some "结合我省实际"⟩
theorem rule_ad0f5e45c51b_1 (e : Review) :
    linked check_ad0f5e45c51b_1 e = true ↔ e.sameVersion = true ∧ check_ad0f5e45c51b_1.goals ≠ [] ∧
      (∀ g ∈ check_ad0f5e45c51b_1.goals, e.supported g = true) ∧
      (∀ s, check_ad0f5e45c51b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ad0f5e45c51b_1.background = some s → e.identified s = true) :=
  linked_iff check_ad0f5e45c51b_1 e
set_option maxRecDepth 4096 in
example : tests check_ad0f5e45c51b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《辽宁省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ede4c219076d
原文节选
第一条（节选）　为了规范行政执法行为，保证法律、法规、规章的正确实施，维护公民、法人和其他组织的合法权益，根据法律、行政法规和国务院有关规定，结合我省实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_3c0159d4cd24_1 : Rule :=
  ⟨["规范行政执法行为", "保证法律、法规、规章的正确实施", "维护公民、法人和其他组织的合法权益"], some "根据法律、行政法规和国务院有关规定", some "结合我省实际"⟩
theorem rule_3c0159d4cd24_1 (e : Review) :
    linked check_3c0159d4cd24_1 e = true ↔ e.sameVersion = true ∧ check_3c0159d4cd24_1.goals ≠ [] ∧
      (∀ g ∈ check_3c0159d4cd24_1.goals, e.supported g = true) ∧
      (∀ s, check_3c0159d4cd24_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_3c0159d4cd24_1.background = some s → e.identified s = true) :=
  linked_iff check_3c0159d4cd24_1 e
set_option maxRecDepth 4096 in
example : tests check_3c0159d4cd24_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement

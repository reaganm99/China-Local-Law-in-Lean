import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《内蒙古自治区人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a467c95326
原文节选
第一条（节选）　为了保障和规范自治区人民代表大会常务委员会依法行使讨论决定重大事项的职权，根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》和国家有关法律、法规，结合自治区实际，制定本规定。
制定目的与依据及本地背景核对
-/
def check_6adf3da2e57b_1 : Rule :=
  ⟨["保障和规范自治区人民代表大会常务委员会依法行使讨论决定重大事项的职权"], some "根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》和国家有关法律、法规", some "结合自治区实际"⟩
theorem rule_6adf3da2e57b_1 (e : Review) :
    linked check_6adf3da2e57b_1 e = true ↔ e.sameVersion = true ∧ check_6adf3da2e57b_1.goals ≠ [] ∧
      (∀ g ∈ check_6adf3da2e57b_1.goals, e.supported g = true) ∧
      (∀ s, check_6adf3da2e57b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_6adf3da2e57b_1.background = some s → e.identified s = true) :=
  linked_iff check_6adf3da2e57b_1 e
set_option maxRecDepth 4096 in
example : tests check_6adf3da2e57b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45a1fa41530b
原文节选
第一条（节选）　为了更好地依法行使职权，使内蒙古自治区人民代表大会常务委员会的工作制度化、规范化，根据《中华人民共和国宪法》、《中华人民共和国民族区域自治法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《中华人民共和国立法法》的有关规定，结合常务委员会工作实际，制定本规则。
制定目的与依据及本地背景核对
-/
def check_b034799a37f9_1 : Rule :=
  ⟨["更好地依法行使职权", "使内蒙古自治区人民代表大会常务委员会的工作制度化、规范化"], some "根据《中华人民共和国宪法》、《中华人民共和国民族区域自治法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《中华人民共和国立法法》的有关规定", some "结合常务委员会工作实际"⟩
theorem rule_b034799a37f9_1 (e : Review) :
    linked check_b034799a37f9_1 e = true ↔ e.sameVersion = true ∧ check_b034799a37f9_1.goals ≠ [] ∧
      (∀ g ∈ check_b034799a37f9_1.goals, e.supported g = true) ∧
      (∀ s, check_b034799a37f9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b034799a37f9_1.background = some s → e.identified s = true) :=
  linked_iff check_b034799a37f9_1 e
set_option maxRecDepth 4096 in
example : tests check_b034799a37f9_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《内蒙古自治区人民代表大会常务委员会询问和质询的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e362e52267
原文节选
第一条（节选）　为了保障和规范自治区人民代表大会常务委员会依法开展询问和质询工作，根据《中华人民共和国各级人民代表大会常务委员会监督法》和国家有关法律，结合自治区实际，制定本规定。
制定目的与依据及本地背景核对
-/
def check_84ac6b8d23b8_1 : Rule :=
  ⟨["保障和规范自治区人民代表大会常务委员会依法开展询问和质询工作"], some "根据《中华人民共和国各级人民代表大会常务委员会监督法》和国家有关法律", some "结合自治区实际"⟩
theorem rule_84ac6b8d23b8_1 (e : Review) :
    linked check_84ac6b8d23b8_1 e = true ↔ e.sameVersion = true ∧ check_84ac6b8d23b8_1.goals ≠ [] ∧
      (∀ g ∈ check_84ac6b8d23b8_1.goals, e.supported g = true) ∧
      (∀ s, check_84ac6b8d23b8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_84ac6b8d23b8_1.background = some s → e.identified s = true) :=
  linked_iff check_84ac6b8d23b8_1 e
set_option maxRecDepth 4096 in
example : tests check_84ac6b8d23b8_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《内蒙古自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814ca07ace62c1
原文节选
第一条（节选）　为了保障内蒙古自治区人民代表大会依照法定程序行使职权，提高议事质量和效率，根据《中华人民共和国民族区域自治法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律规定，结合自治区人民代表大会的工作实际，制定本规则。
制定目的与依据及本地背景核对
-/
def check_f3c0ede61e6b_1 : Rule :=
  ⟨["保障内蒙古自治区人民代表大会依照法定程序行使职权", "提高议事质量和效率"], some "根据《中华人民共和国民族区域自治法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等法律规定", some "结合自治区人民代表大会的工作实际"⟩
theorem rule_f3c0ede61e6b_1 (e : Review) :
    linked check_f3c0ede61e6b_1 e = true ↔ e.sameVersion = true ∧ check_f3c0ede61e6b_1.goals ≠ [] ∧
      (∀ g ∈ check_f3c0ede61e6b_1.goals, e.supported g = true) ∧
      (∀ s, check_f3c0ede61e6b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f3c0ede61e6b_1.background = some s → e.identified s = true) :=
  linked_iff check_f3c0ede61e6b_1 e
set_option maxRecDepth 4096 in
example : tests check_f3c0ede61e6b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《内蒙古自治区价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f14f083115
原文节选
第一条（节选）　为了规范价格行为，维护市场价格秩序，保护消费者、经营者的合法权益，根据《中华人民共和国价格法》和国家有关法律、法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_b691a735d832_1 : Rule :=
  ⟨["规范价格行为", "维护市场价格秩序", "保护消费者、经营者的合法权益"], some "根据《中华人民共和国价格法》和国家有关法律、法规", some "结合自治区实际"⟩
theorem rule_b691a735d832_1 (e : Review) :
    linked check_b691a735d832_1 e = true ↔ e.sameVersion = true ∧ check_b691a735d832_1.goals ≠ [] ∧
      (∀ g ∈ check_b691a735d832_1.goals, e.supported g = true) ∧
      (∀ s, check_b691a735d832_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b691a735d832_1.background = some s → e.identified s = true) :=
  linked_iff check_b691a735d832_1 e
set_option maxRecDepth 4096 in
example : tests check_b691a735d832_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《内蒙古自治区促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76f7ccc225a8
原文节选
第一条（节选）　为了铸牢中华民族共同体意识，促进民族团结进步事业，巩固发展平等团结互助和谐的社会主义民族关系，根据宪法、民族区域自治法和国家有关法律、法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_097263a8fa0a_1 : Rule :=
  ⟨["铸牢中华民族共同体意识", "促进民族团结进步事业", "巩固发展平等团结互助和谐的社会主义民族关系"], some "根据宪法、民族区域自治法和国家有关法律、法规", some "结合自治区实际"⟩
theorem rule_097263a8fa0a_1 (e : Review) :
    linked check_097263a8fa0a_1 e = true ↔ e.sameVersion = true ∧ check_097263a8fa0a_1.goals ≠ [] ∧
      (∀ g ∈ check_097263a8fa0a_1.goals, e.supported g = true) ∧
      (∀ s, check_097263a8fa0a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_097263a8fa0a_1.background = some s → e.identified s = true) :=
  linked_iff check_097263a8fa0a_1 e
set_option maxRecDepth 4096 in
example : tests check_097263a8fa0a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《内蒙古自治区保障农民工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978cb844a3495e
原文节选
第一条（节选）　为了规范农民工工资支付行为，保障农民工按时足额获得工资，根据《中华人民共和国劳动法》、《保障农民工工资支付条例》等国家有关法律、法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_fc13c1e6f29c_1 : Rule :=
  ⟨["规范农民工工资支付行为", "保障农民工按时足额获得工资"], some "根据《中华人民共和国劳动法》、《保障农民工工资支付条例》等国家有关法律、法规", some "结合自治区实际"⟩
theorem rule_fc13c1e6f29c_1 (e : Review) :
    linked check_fc13c1e6f29c_1 e = true ↔ e.sameVersion = true ∧ check_fc13c1e6f29c_1.goals ≠ [] ∧
      (∀ g ∈ check_fc13c1e6f29c_1.goals, e.supported g = true) ∧
      (∀ s, check_fc13c1e6f29c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_fc13c1e6f29c_1.background = some s → e.identified s = true) :=
  linked_iff check_fc13c1e6f29c_1 e
set_option maxRecDepth 4096 in
example : tests check_fc13c1e6f29c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《内蒙古自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b707f741d4c
原文节选
第一条（节选）　为了规范公证活动，保障公证机构和公证员依法履行职责，预防和减少纠纷，保障自然人、法人或者非法人组织的合法权益，根据《中华人民共和国公证法》和国家有关法律、法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_72f411ea4910_1 : Rule :=
  ⟨["规范公证活动", "保障公证机构和公证员依法履行职责", "预防和减少纠纷", "保障自然人、法人或者非法人组织的合法权益"], some "根据《中华人民共和国公证法》和国家有关法律、法规", some "结合自治区实际"⟩
theorem rule_72f411ea4910_1 (e : Review) :
    linked check_72f411ea4910_1 e = true ↔ e.sameVersion = true ∧ check_72f411ea4910_1.goals ≠ [] ∧
      (∀ g ∈ check_72f411ea4910_1.goals, e.supported g = true) ∧
      (∀ s, check_72f411ea4910_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_72f411ea4910_1.background = some s → e.identified s = true) :=
  linked_iff check_72f411ea4910_1 e
set_option maxRecDepth 4096 in
example : tests check_72f411ea4910_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《内蒙古自治区公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f16bb54755f
原文节选
第一条（节选）　为了加强自治区的公路建设和管理，根据《中华人民共和国公路法》和国家有关法律、法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_4efbf2d4673e_1 : Rule :=
  ⟨["加强自治区的公路建设和管理"], some "根据《中华人民共和国公路法》和国家有关法律、法规", some "结合自治区实际"⟩
theorem rule_4efbf2d4673e_1 (e : Review) :
    linked check_4efbf2d4673e_1 e = true ↔ e.sameVersion = true ∧ check_4efbf2d4673e_1.goals ≠ [] ∧
      (∀ g ∈ check_4efbf2d4673e_1.goals, e.supported g = true) ∧
      (∀ s, check_4efbf2d4673e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_4efbf2d4673e_1.background = some s → e.identified s = true) :=
  linked_iff check_4efbf2d4673e_1 e
set_option maxRecDepth 4096 in
example : tests check_4efbf2d4673e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《内蒙古自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190912c3b6302ae
原文节选
第一条（节选）　为了规范和加强规范性文件备案审查工作，根据宪法、立法法、监督法等法律和《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_db7642a8880c_1 : Rule :=
  ⟨["规范和加强规范性文件备案审查工作"], some "根据宪法、立法法、监督法等法律和《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》", some "结合自治区实际"⟩
theorem rule_db7642a8880c_1 (e : Review) :
    linked check_db7642a8880c_1 e = true ↔ e.sameVersion = true ∧ check_db7642a8880c_1.goals ≠ [] ∧
      (∀ g ∈ check_db7642a8880c_1.goals, e.supported g = true) ∧
      (∀ s, check_db7642a8880c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_db7642a8880c_1.background = some s → e.identified s = true) :=
  linked_iff check_db7642a8880c_1 e
set_option maxRecDepth 4096 in
example : tests check_db7642a8880c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《内蒙古自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420b402a3231
原文节选
第一条（节选）　为了规范房地产开发经营行为，加强对城市房地产开发经营活动的监督管理，促进房地产业的健康发展，根据《中华人民共和国城市房地产管理法》及国家有关法律、法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_d7887108c40f_1 : Rule :=
  ⟨["规范房地产开发经营行为", "加强对城市房地产开发经营活动的监督管理", "促进房地产业的健康发展"], some "根据《中华人民共和国城市房地产管理法》及国家有关法律、法规", some "结合自治区实际"⟩
theorem rule_d7887108c40f_1 (e : Review) :
    linked check_d7887108c40f_1 e = true ↔ e.sameVersion = true ∧ check_d7887108c40f_1.goals ≠ [] ∧
      (∀ g ∈ check_d7887108c40f_1.goals, e.supported g = true) ∧
      (∀ s, check_d7887108c40f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_d7887108c40f_1.background = some s → e.identified s = true) :=
  linked_iff check_d7887108c40f_1 e
set_option maxRecDepth 4096 in
example : tests check_d7887108c40f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《内蒙古自治区实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c9780ae7902e4
原文节选
第一条（节选）　为了维护国家通用语言文字的主体地位，铸牢中华民族共同体意识，使国家通用语言文字更好地为经济社会发展服务，根据《中华人民共和国民族区域自治法》《中华人民共和国国家通用语言文字法》和国家有关法律、法规，结合自治区实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_8b478eeaee30_1 : Rule :=
  ⟨["维护国家通用语言文字的主体地位", "铸牢中华民族共同体意识", "使国家通用语言文字更好地为经济社会发展服务"], some "根据《中华人民共和国民族区域自治法》《中华人民共和国国家通用语言文字法》和国家有关法律、法规", some "结合自治区实际"⟩
theorem rule_8b478eeaee30_1 (e : Review) :
    linked check_8b478eeaee30_1 e = true ↔ e.sameVersion = true ∧ check_8b478eeaee30_1.goals ≠ [] ∧
      (∀ g ∈ check_8b478eeaee30_1.goals, e.supported g = true) ∧
      (∀ s, check_8b478eeaee30_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_8b478eeaee30_1.background = some s → e.identified s = true) :=
  linked_iff check_8b478eeaee30_1 e
set_option maxRecDepth 4096 in
example : tests check_8b478eeaee30_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《内蒙古自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056a7ed6a311c
原文节选
第一条（节选）　为了维护残疾人的合法权益，发展残疾人事业，保障残疾人平等地充分参与社会生活，共享社会物质文化成果，根据《中华人民共和国残疾人保障法》和国家有关法律、法规，结合自治区实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_19b0aed66228_1 : Rule :=
  ⟨["维护残疾人的合法权益", "发展残疾人事业", "保障残疾人平等地充分参与社会生活", "共享社会物质文化成果"], some "根据《中华人民共和国残疾人保障法》和国家有关法律、法规", some "结合自治区实际"⟩
theorem rule_19b0aed66228_1 (e : Review) :
    linked check_19b0aed66228_1 e = true ↔ e.sameVersion = true ∧ check_19b0aed66228_1.goals ≠ [] ∧
      (∀ g ∈ check_19b0aed66228_1.goals, e.supported g = true) ∧
      (∀ s, check_19b0aed66228_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_19b0aed66228_1.background = some s → e.identified s = true) :=
  linked_iff check_19b0aed66228_1 e
set_option maxRecDepth 4096 in
example : tests check_19b0aed66228_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文节选
第一条（节选）　为了保护消费者的合法权益，根据《中华人民共和国消费者权益保护法》和国家有关法律、法规，结合自治区实际，制定本办法。
制定目的与依据及本地背景核对
-/
def check_ea70e8b522a3_1 : Rule :=
  ⟨["保护消费者的合法权益"], some "根据《中华人民共和国消费者权益保护法》和国家有关法律、法规", some "结合自治区实际"⟩
theorem rule_ea70e8b522a3_1 (e : Review) :
    linked check_ea70e8b522a3_1 e = true ↔ e.sameVersion = true ∧ check_ea70e8b522a3_1.goals ≠ [] ∧
      (∀ g ∈ check_ea70e8b522a3_1.goals, e.supported g = true) ∧
      (∀ s, check_ea70e8b522a3_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_ea70e8b522a3_1.background = some s → e.identified s = true) :=
  linked_iff check_ea70e8b522a3_1 e
set_option maxRecDepth 4096 in
example : tests check_ea70e8b522a3_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《内蒙古自治区实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d90a6017ee
原文节选
第一条（节选）　为了实施《中华人民共和国集会游行示威法》(以下简称《集会游行示威法》)，结合自治区的实际情况，制定本办法。
制定目的与本地前提核对
-/
def check_c1c170cfee18_1 : Rule :=
  ⟨["实施《中华人民共和国集会游行示威法》(以下简称《集会游行示威法》)"], none, some "结合自治区的实际情况"⟩
theorem rule_c1c170cfee18_1 (e : Review) :
    linked check_c1c170cfee18_1 e = true ↔ e.sameVersion = true ∧ check_c1c170cfee18_1.goals ≠ [] ∧
      (∀ g ∈ check_c1c170cfee18_1.goals, e.supported g = true) ∧
      (∀ s, check_c1c170cfee18_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_c1c170cfee18_1.background = some s → e.identified s = true) :=
  linked_iff check_c1c170cfee18_1 e
set_option maxRecDepth 4096 in
example : tests check_c1c170cfee18_1 =
    [true, false, false, false, false, true, false, false] := by rfl

/- 《内蒙古自治区家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186008b29d62d86
原文节选
第一条（节选）　为了发扬中华民族重视家庭教育的优良传统,引导全社会注重家庭、家教、家风,增进家庭幸福与社会和谐,培养德智体美劳全面发展的社会主义建设者和接班人,根据《中华人民共和国家庭教育促进法》等国家有关法律、法规,结合自治区实际,制定本条例。
制定目的与依据及本地背景核对
-/
def check_96cd3e3aa08c_1 : Rule :=
  ⟨["发扬中华民族重视家庭教育的优良传统", "引导全社会注重家庭、家教、家风", "增进家庭幸福与社会和谐", "培养德智体美劳全面发展的社会主义建设者和接班人"], some "根据《中华人民共和国家庭教育促进法》等国家有关法律、法规", some "结合自治区实际"⟩
theorem rule_96cd3e3aa08c_1 (e : Review) :
    linked check_96cd3e3aa08c_1 e = true ↔ e.sameVersion = true ∧ check_96cd3e3aa08c_1.goals ≠ [] ∧
      (∀ g ∈ check_96cd3e3aa08c_1.goals, e.supported g = true) ∧
      (∀ s, check_96cd3e3aa08c_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_96cd3e3aa08c_1.background = some s → e.identified s = true) :=
  linked_iff check_96cd3e3aa08c_1 e
set_option maxRecDepth 4096 in
example : tests check_96cd3e3aa08c_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文节选
第一条（节选）　为了保障教育事业优先发展，办好人民满意的教育，根据《中华人民共和国民族区域自治法》《中华人民共和国教育法》《中华人民共和国义务教育法》《中华人民共和国高等教育法》《中华人民共和国职业教育法》《中华人民共和国民办教育促进法》和国家有关法律、法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_b3f9693070ff_1 : Rule :=
  ⟨["保障教育事业优先发展", "办好人民满意的教育"], some "根据《中华人民共和国民族区域自治法》《中华人民共和国教育法》《中华人民共和国义务教育法》《中华人民共和国高等教育法》《中华人民共和国职业教育法》《中华人民共和国民办教育促进法》和国家有关法律、法规", some "结合自治区实际"⟩
theorem rule_b3f9693070ff_1 (e : Review) :
    linked check_b3f9693070ff_1 e = true ↔ e.sameVersion = true ∧ check_b3f9693070ff_1.goals ≠ [] ∧
      (∀ g ∈ check_b3f9693070ff_1.goals, e.supported g = true) ∧
      (∀ s, check_b3f9693070ff_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_b3f9693070ff_1.background = some s → e.identified s = true) :=
  linked_iff check_b3f9693070ff_1 e
set_option maxRecDepth 4096 in
example : tests check_b3f9693070ff_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《内蒙古自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f091ab370e6
原文节选
第一条（节选）　为了加强对文物的保护，传承中华民族优秀历史文化遗产，促进科学研究工作，进行爱国主义和革命传统教育，增强历史自觉、坚定文化自信，建设社会主义精神文明和物质文明，根据《中华人民共和国文物保护法》、《中华人民共和国文物保护法实施条例》等国家有关法律、法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_7a8372014cb8_1 : Rule :=
  ⟨["加强对文物的保护", "传承中华民族优秀历史文化遗产", "促进科学研究工作", "进行爱国主义和革命传统教育", "增强历史自觉、坚定文化自信", "建设社会主义精神文明和物质文明"], some "根据《中华人民共和国文物保护法》、《中华人民共和国文物保护法实施条例》等国家有关法律、法规", some "结合自治区实际"⟩
theorem rule_7a8372014cb8_1 (e : Review) :
    linked check_7a8372014cb8_1 e = true ↔ e.sameVersion = true ∧ check_7a8372014cb8_1.goals ≠ [] ∧
      (∀ g ∈ check_7a8372014cb8_1.goals, e.supported g = true) ∧
      (∀ s, check_7a8372014cb8_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_7a8372014cb8_1.background = some s → e.identified s = true) :=
  linked_iff check_7a8372014cb8_1 e
set_option maxRecDepth 4096 in
example : tests check_7a8372014cb8_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《内蒙古自治区旗县级人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cae534d8d7849
原文节选
第一条（节选）　为保障内蒙古自治区各旗、自治旗、县、不设区的市、市辖区人民代表大会常务委员会（以下简称常务委员会）依法行使职权，提高议事效率，使工作制度化、规范化，根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的有关规定，结合自治区旗县级人民代表大会常务委员会的工作实际，制定本规则。
制定目的与依据及本地背景核对
-/
def check_875b7914b391_1 : Rule :=
  ⟨["保障内蒙古自治区各旗、自治旗、县、不设区的市、市辖区人民代表大会常务委员会（以下简称常务委员会）依法行使职权", "提高议事效率", "使工作制度化、规范化"], some "根据《中华人民共和国宪法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》的有关规定", some "结合自治区旗县级人民代表大会常务委员会的工作实际"⟩
theorem rule_875b7914b391_1 (e : Review) :
    linked check_875b7914b391_1 e = true ↔ e.sameVersion = true ∧ check_875b7914b391_1.goals ≠ [] ∧
      (∀ g ∈ check_875b7914b391_1.goals, e.supported g = true) ∧
      (∀ s, check_875b7914b391_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_875b7914b391_1.background = some s → e.identified s = true) :=
  linked_iff check_875b7914b391_1 e
set_option maxRecDepth 4096 in
example : tests check_875b7914b391_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《内蒙古自治区未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b35ad3873105c
原文节选
第一条（节选）　为了保护未成年人身心健康，保障未成年人合法权益，促进未成年人德智体美劳全面发展，培养有理想、有道德、有文化、有纪律的社会主义建设者和接班人，培养担当民族复兴大任的时代新人，根据《中华人民共和国未成年人保护法》和国家有关法律、法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_061993441a02_1 : Rule :=
  ⟨["保护未成年人身心健康", "保障未成年人合法权益", "促进未成年人德智体美劳全面发展", "培养有理想、有道德、有文化、有纪律的社会主义建设者和接班人", "培养担当民族复兴大任的时代新人"], some "根据《中华人民共和国未成年人保护法》和国家有关法律、法规", some "结合自治区实际"⟩
theorem rule_061993441a02_1 (e : Review) :
    linked check_061993441a02_1 e = true ↔ e.sameVersion = true ∧ check_061993441a02_1.goals ≠ [] ∧
      (∀ g ∈ check_061993441a02_1.goals, e.supported g = true) ∧
      (∀ s, check_061993441a02_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_061993441a02_1.background = some s → e.identified s = true) :=
  linked_iff check_061993441a02_1 e
set_option maxRecDepth 4096 in
example : tests check_061993441a02_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《内蒙古自治区林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d943d0cc63258
原文节选
第一条（节选）　为了保护和合理利用林木种质资源，规范林木种子生产、经营、使用行为，促进林木种子业的发展，根据《中华人民共和国种子法》和国家有关法律、法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_740fc5c5dd7d_1 : Rule :=
  ⟨["保护和合理利用林木种质资源", "规范林木种子生产、经营、使用行为", "促进林木种子业的发展"], some "根据《中华人民共和国种子法》和国家有关法律、法规", some "结合自治区实际"⟩
theorem rule_740fc5c5dd7d_1 (e : Review) :
    linked check_740fc5c5dd7d_1 e = true ↔ e.sameVersion = true ∧ check_740fc5c5dd7d_1.goals ≠ [] ∧
      (∀ g ∈ check_740fc5c5dd7d_1.goals, e.supported g = true) ∧
      (∀ s, check_740fc5c5dd7d_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_740fc5c5dd7d_1.background = some s → e.identified s = true) :=
  linked_iff check_740fc5c5dd7d_1 e
set_option maxRecDepth 4096 in
example : tests check_740fc5c5dd7d_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《内蒙古自治区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b0c83631f8
原文节选
第一条（节选）　为了保护生态环境，防治污染和其他公害，保障公众健康和生态环境权益，维护生态安全，推动绿色低碳发展，建设生态文明，全面推进美丽内蒙古建设，筑牢我国北方重要生态安全屏障，促进人与自然和谐共生，根据《中华人民共和国生态环境法典》和国家有关法律、法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_9dc84a2dd00b_1 : Rule :=
  ⟨["保护生态环境", "防治污染和其他公害", "保障公众健康和生态环境权益", "维护生态安全", "推动绿色低碳发展", "建设生态文明", "全面推进美丽内蒙古建设", "筑牢我国北方重要生态安全屏障", "促进人与自然和谐共生"], some "根据《中华人民共和国生态环境法典》和国家有关法律、法规", some "结合自治区实际"⟩
theorem rule_9dc84a2dd00b_1 (e : Review) :
    linked check_9dc84a2dd00b_1 e = true ↔ e.sameVersion = true ∧ check_9dc84a2dd00b_1.goals ≠ [] ∧
      (∀ g ∈ check_9dc84a2dd00b_1.goals, e.supported g = true) ∧
      (∀ s, check_9dc84a2dd00b_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_9dc84a2dd00b_1.background = some s → e.identified s = true) :=
  linked_iff check_9dc84a2dd00b_1 e
set_option maxRecDepth 4096 in
example : tests check_9dc84a2dd00b_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《内蒙古自治区矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2297a4270d5e
原文节选
第一条（节选）　为了促进和规范矛盾纠纷多元化解工作，保障人民群众合法权益，维护社会和谐稳定，推进社会治理体系和治理能力现代化，进一步筑牢祖国北疆安全稳定屏障，根据《中华人民共和国人民调解法》等国家有关法律、法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_e2f459ca545e_1 : Rule :=
  ⟨["促进和规范矛盾纠纷多元化解工作", "保障人民群众合法权益", "维护社会和谐稳定", "推进社会治理体系和治理能力现代化", "进一步筑牢祖国北疆安全稳定屏障"], some "根据《中华人民共和国人民调解法》等国家有关法律、法规", some "结合自治区实际"⟩
theorem rule_e2f459ca545e_1 (e : Review) :
    linked check_e2f459ca545e_1 e = true ↔ e.sameVersion = true ∧ check_e2f459ca545e_1.goals ≠ [] ∧
      (∀ g ∈ check_e2f459ca545e_1.goals, e.supported g = true) ∧
      (∀ s, check_e2f459ca545e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e2f459ca545e_1.background = some s → e.identified s = true) :=
  linked_iff check_e2f459ca545e_1 e
set_option maxRecDepth 4096 in
example : tests check_e2f459ca545e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《内蒙古自治区科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01854205e9a14d0e
原文节选
第一条（节选）　为了保障科学技术协会依法履行职责和开展活动,发挥科学技术工作者在科技自立自强中的作用,普及科学技术,促进科学技术进步,推动创新型内蒙古建设,根据《中华人民共和国科学技术普及法》《中华人民共和国科学技术进步法》等法律、法规,结合自治区实际,制定本条例。
制定目的与依据及本地背景核对
-/
def check_f5fc88e3f300_1 : Rule :=
  ⟨["保障科学技术协会依法履行职责和开展活动", "发挥科学技术工作者在科技自立自强中的作用", "普及科学技术", "促进科学技术进步", "推动创新型内蒙古建设"], some "根据《中华人民共和国科学技术普及法》《中华人民共和国科学技术进步法》等法律、法规", some "结合自治区实际"⟩
theorem rule_f5fc88e3f300_1 (e : Review) :
    linked check_f5fc88e3f300_1 e = true ↔ e.sameVersion = true ∧ check_f5fc88e3f300_1.goals ≠ [] ∧
      (∀ g ∈ check_f5fc88e3f300_1.goals, e.supported g = true) ∧
      (∀ s, check_f5fc88e3f300_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_f5fc88e3f300_1.background = some s → e.identified s = true) :=
  linked_iff check_f5fc88e3f300_1 e
set_option maxRecDepth 4096 in
example : tests check_f5fc88e3f300_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《内蒙古自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f05daaf751e
原文节选
第一条（节选）　为了全面促进科学技术进步，发挥科学技术第一生产力、创新第一动力、人才第一资源的作用，促进科技成果向现实生产力转化，推动科技创新支撑和引领经济社会发展，加快科技强区建设，因地制宜发展新质生产力，根据《中华人民共和国科学技术进步法》和国家有关法律、法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_455e1f8db19a_1 : Rule :=
  ⟨["全面促进科学技术进步", "发挥科学技术第一生产力、创新第一动力、人才第一资源的作用", "促进科技成果向现实生产力转化", "推动科技创新支撑和引领经济社会发展", "加快科技强区建设", "因地制宜发展新质生产力"], some "根据《中华人民共和国科学技术进步法》和国家有关法律、法规", some "结合自治区实际"⟩
theorem rule_455e1f8db19a_1 (e : Review) :
    linked check_455e1f8db19a_1 e = true ↔ e.sameVersion = true ∧ check_455e1f8db19a_1.goals ≠ [] ∧
      (∀ g ∈ check_455e1f8db19a_1.goals, e.supported g = true) ∧
      (∀ s, check_455e1f8db19a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_455e1f8db19a_1.background = some s → e.identified s = true) :=
  linked_iff check_455e1f8db19a_1 e
set_option maxRecDepth 4096 in
example : tests check_455e1f8db19a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《内蒙古自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a280ed4fa01c9
原文节选
第一条（节选）　为了加强边境管理，维护国家主权、安全和领土完整，筑牢祖国北疆安全稳定屏障，促进边境地区高质量发展，根据《中华人民共和国陆地国界法》、《中华人民共和国出境入境管理法》等国家有关法律、法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_bb974b80623e_1 : Rule :=
  ⟨["加强边境管理", "维护国家主权、安全和领土完整", "筑牢祖国北疆安全稳定屏障", "促进边境地区高质量发展"], some "根据《中华人民共和国陆地国界法》、《中华人民共和国出境入境管理法》等国家有关法律、法规", some "结合自治区实际"⟩
theorem rule_bb974b80623e_1 (e : Review) :
    linked check_bb974b80623e_1 e = true ↔ e.sameVersion = true ∧ check_bb974b80623e_1.goals ≠ [] ∧
      (∀ g ∈ check_bb974b80623e_1.goals, e.supported g = true) ∧
      (∀ s, check_bb974b80623e_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_bb974b80623e_1.background = some s → e.identified s = true) :=
  linked_iff check_bb974b80623e_1 e
set_option maxRecDepth 4096 in
example : tests check_bb974b80623e_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《内蒙古自治区预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168eefc8f0e11f8
原文节选
第一条（节选）　为了规范预算审查监督行为，强化对政府预算的审查监督，增强预算审查监督实效，促进提高财政资金使用效益，保障经济社会持续健康发展，根据《中华人民共和国预算法》《中华人民共和国各级人民代表大会常务委员会监督法》《中华人民共和国民族区域自治法》等国家有关法律、法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_2d1d29bf5950_1 : Rule :=
  ⟨["规范预算审查监督行为", "强化对政府预算的审查监督", "增强预算审查监督实效", "促进提高财政资金使用效益", "保障经济社会持续健康发展"], some "根据《中华人民共和国预算法》《中华人民共和国各级人民代表大会常务委员会监督法》《中华人民共和国民族区域自治法》等国家有关法律、法规", some "结合自治区实际"⟩
theorem rule_2d1d29bf5950_1 (e : Review) :
    linked check_2d1d29bf5950_1 e = true ↔ e.sameVersion = true ∧ check_2d1d29bf5950_1.goals ≠ [] ∧
      (∀ g ∈ check_2d1d29bf5950_1.goals, e.supported g = true) ∧
      (∀ s, check_2d1d29bf5950_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_2d1d29bf5950_1.background = some s → e.identified s = true) :=
  linked_iff check_2d1d29bf5950_1 e
set_option maxRecDepth 4096 in
example : tests check_2d1d29bf5950_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《内蒙古自治区预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846ab3005c6
原文节选
第一条（节选）　为预防和查处窃电行为，保障供电企业和电力用户的合法权益，维护供用电秩序和电力运行安全，根据《中华人民共和国电力法》和国家有关法律、法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_e2c2f9f0e4c1_1 : Rule :=
  ⟨["预防和查处窃电行为", "保障供电企业和电力用户的合法权益", "维护供用电秩序和电力运行安全"], some "根据《中华人民共和国电力法》和国家有关法律、法规", some "结合自治区实际"⟩
theorem rule_e2c2f9f0e4c1_1 (e : Review) :
    linked check_e2c2f9f0e4c1_1 e = true ↔ e.sameVersion = true ∧ check_e2c2f9f0e4c1_1.goals ≠ [] ∧
      (∀ g ∈ check_e2c2f9f0e4c1_1.goals, e.supported g = true) ∧
      (∀ s, check_e2c2f9f0e4c1_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e2c2f9f0e4c1_1.background = some s → e.identified s = true) :=
  linked_iff check_e2c2f9f0e4c1_1 e
set_option maxRecDepth 4096 in
example : tests check_e2c2f9f0e4c1_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《内蒙古自治区食品小作坊小餐饮店小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae4c184c24cb
原文节选
第一条（节选）　为了规范食品小作坊、小餐饮店、小食杂店和食品摊贩的生产经营行为，保证食品安全，保障公众身体健康和生命安全，根据《中华人民共和国食品安全法》等国家有关法律、法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_0c1b0e5c5225_1 : Rule :=
  ⟨["规范食品小作坊、小餐饮店、小食杂店和食品摊贩的生产经营行为", "保证食品安全", "保障公众身体健康和生命安全"], some "根据《中华人民共和国食品安全法》等国家有关法律、法规", some "结合自治区实际"⟩
theorem rule_0c1b0e5c5225_1 (e : Review) :
    linked check_0c1b0e5c5225_1 e = true ↔ e.sameVersion = true ∧ check_0c1b0e5c5225_1.goals ≠ [] ∧
      (∀ g ∈ check_0c1b0e5c5225_1.goals, e.supported g = true) ∧
      (∀ s, check_0c1b0e5c5225_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0c1b0e5c5225_1.background = some s → e.identified s = true) :=
  linked_iff check_0c1b0e5c5225_1 e
set_option maxRecDepth 4096 in
example : tests check_0c1b0e5c5225_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《内蒙古自治区黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928f1ea14e241a
原文节选
第一条（节选）　为了保护黑土地资源，防止黑土地数量减少、功能退化、质量下降，稳步恢复提升黑土地基础地力，促进资源可持续利用，维护生态平衡，保障国家粮食安全和生态安全，根据《中华人民共和国黑土地保护法》等国家有关法律、法规，结合自治区实际，制定本条例。
制定目的与依据及本地背景核对
-/
def check_25dcaf5699e7_1 : Rule :=
  ⟨["保护黑土地资源", "防止黑土地数量减少、功能退化、质量下降", "稳步恢复提升黑土地基础地力", "促进资源可持续利用", "维护生态平衡", "保障国家粮食安全和生态安全"], some "根据《中华人民共和国黑土地保护法》等国家有关法律、法规", some "结合自治区实际"⟩
theorem rule_25dcaf5699e7_1 (e : Review) :
    linked check_25dcaf5699e7_1 e = true ↔ e.sameVersion = true ∧ check_25dcaf5699e7_1.goals ≠ [] ∧
      (∀ g ∈ check_25dcaf5699e7_1.goals, e.supported g = true) ∧
      (∀ s, check_25dcaf5699e7_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_25dcaf5699e7_1.background = some s → e.identified s = true) :=
  linked_iff check_25dcaf5699e7_1 e
set_option maxRecDepth 4096 in
example : tests check_25dcaf5699e7_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement

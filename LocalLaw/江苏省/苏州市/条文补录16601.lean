import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《苏州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca9e950b17
原文节选
第一条（节选）　为了预防、处理中小学生人身伤害事故，保护中小学生和学校的合法权益，维护正常的教育教学秩序，根据《中华人民共和国教育法》、《中华人民共和国未成年人保护法》等有关法律、法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_a34320c337fa_1 : Rule :=
  ⟨["预防、处理中小学生人身伤害事故，保护中小学生和学校的合法权益，维护正常的教育教学秩序"], some "根据《中华人民共和国教育法》、《中华人民共和国未成年人保护法》等有关法律、法规", some "结合本市实际"⟩
theorem rule_a34320c337fa_1 (e : Review) :
    linked check_a34320c337fa_1 e = true ↔ e.sameVersion = true ∧ check_a34320c337fa_1.goals ≠ [] ∧
      (∀ g ∈ check_a34320c337fa_1.goals, e.supported g = true) ∧
      (∀ s, check_a34320c337fa_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_a34320c337fa_1.background = some s → e.identified s = true) :=
  linked_iff check_a34320c337fa_1 e
set_option maxRecDepth 4096 in
example : tests check_a34320c337fa_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《苏州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084004c7f1f7d
原文节选
第一条（节选）　为了加强河道管理，保障水安全、改善水环境、修复水生态、保护水资源、弘扬水文化，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国防洪法》、《江苏省河道管理条例》等法律、法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_11feb2690c8f_1 : Rule :=
  ⟨["加强河道管理，保障水安全、改善水环境、修复水生态、保护水资源、弘扬水文化"], some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《中华人民共和国防洪法》、《江苏省河道管理条例》等法律、法规", some "结合本市实际"⟩
theorem rule_11feb2690c8f_1 (e : Review) :
    linked check_11feb2690c8f_1 e = true ↔ e.sameVersion = true ∧ check_11feb2690c8f_1.goals ≠ [] ∧
      (∀ g ∈ check_11feb2690c8f_1.goals, e.supported g = true) ∧
      (∀ s, check_11feb2690c8f_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_11feb2690c8f_1.background = some s → e.identified s = true) :=
  linked_iff check_11feb2690c8f_1 e
set_option maxRecDepth 4096 in
example : tests check_11feb2690c8f_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《苏州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b733fa6a40814
原文节选
第一条（节选）　为了加强湿地保护，维护湿地生态功能及生物多样性，保障生态安全，建设人与自然和谐共生的美丽苏州，根据《中华人民共和国湿地保护法》、《江苏省湿地保护条例》等法律、法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_e1a12cb1528a_1 : Rule :=
  ⟨["加强湿地保护，维护湿地生态功能及生物多样性，保障生态安全，建设人与自然和谐共生的美丽苏州"], some "根据《中华人民共和国湿地保护法》、《江苏省湿地保护条例》等法律、法规", some "结合本市实际"⟩
theorem rule_e1a12cb1528a_1 (e : Review) :
    linked check_e1a12cb1528a_1 e = true ↔ e.sameVersion = true ∧ check_e1a12cb1528a_1.goals ≠ [] ∧
      (∀ g ∈ check_e1a12cb1528a_1.goals, e.supported g = true) ∧
      (∀ s, check_e1a12cb1528a_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_e1a12cb1528a_1.background = some s → e.identified s = true) :=
  linked_iff check_e1a12cb1528a_1 e
set_option maxRecDepth 4096 in
example : tests check_e1a12cb1528a_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《苏州市长江防洪工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a251c675b06c4
原文节选
第一条（节选）　为了加强长江防洪工程管理，保证工程完好和安全，维护人民生命和财产安全，保障社会主义现代化建设顺利进行，根据《中华人民共和国水法》《中华人民共和国防洪法》《江苏省水利工程管理条例》等法律、法规的规定，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_0f3546ea7ea9_1 : Rule :=
  ⟨["加强长江防洪工程管理，保证工程完好和安全，维护人民生命和财产安全，保障社会主义现代化建设顺利进行"], some "根据《中华人民共和国水法》《中华人民共和国防洪法》《江苏省水利工程管理条例》等法律、法规的规定", some "结合本市实际"⟩
theorem rule_0f3546ea7ea9_1 (e : Review) :
    linked check_0f3546ea7ea9_1 e = true ↔ e.sameVersion = true ∧ check_0f3546ea7ea9_1.goals ≠ [] ∧
      (∀ g ∈ check_0f3546ea7ea9_1.goals, e.supported g = true) ∧
      (∀ s, check_0f3546ea7ea9_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_0f3546ea7ea9_1.background = some s → e.identified s = true) :=
  linked_iff check_0f3546ea7ea9_1 e
set_option maxRecDepth 4096 in
example : tests check_0f3546ea7ea9_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement

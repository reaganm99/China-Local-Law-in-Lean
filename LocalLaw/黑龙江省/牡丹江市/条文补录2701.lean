import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文节选
第五十六条（节选）　向市人民代表大会常务委员会提出立法项目建议，应当采用书面形式，写明立法项目名称、立法的必要性、立法依据和拟规范的主要内容等。
明示途径核对
-/
def check_6a4070e826e5_56 : Rule := ⟨"向市人民代表大会常务委员会提出立法项目建议，", .means, "采用", "书面形式", "写明立法项目名称、立法的必要性、立法依据和拟规范的主要内容等"⟩
theorem rule_6a4070e826e5_56 (e : Evidence) :
    review check_6a4070e826e5_56 e = .met ↔ fulfilled check_6a4070e826e5_56 e :=
  met_iff check_6a4070e826e5_56 e
example : tests check_6a4070e826e5_56 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《牡丹江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3fbb34d29a3
原文节选
第二十一条（节选）　物业服务人应当按照法律、法规规定和物业服务合同约定，提供相应的服务，
遵照依据核对
-/
def check_e0f78c6b535f_21 : Rule := ⟨"物业服务人", .source, "按照", "法律、法规规定和物业服务合同约定", "提供相应的服务"⟩
theorem rule_e0f78c6b535f_21 (e : Evidence) :
    review check_e0f78c6b535f_21 e = .met ↔ fulfilled check_e0f78c6b535f_21 e :=
  met_iff check_e0f78c6b535f_21 e
example : tests check_e0f78c6b535f_21 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《牡丹江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143908c4511f4
原文节选
第三条（节选）　文明行为促进工作应当与本市创建全国文明城市工作要求相适应，
适应关系核对
-/
def check_dddb7f1c173c_3 : Rule := ⟨"文明行为促进工作", .relation, "与", "本市创建全国文明城市工作要求", "相适应"⟩
theorem rule_dddb7f1c173c_3 (e : Evidence) :
    review check_dddb7f1c173c_3 e = .met ↔ fulfilled check_dddb7f1c173c_3 e :=
  met_iff check_dddb7f1c173c_3 e
example : tests check_dddb7f1c173c_3 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《牡丹江市红色文化遗存保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017705110c751d0f
原文节选
第十六条（节选）　市、县级人民政府应当按照产权归属和管理需要，确定不可移动红色文化遗存的保护责任人。
遵照依据核对
-/
def check_a2f0d393d55a_16 : Rule := ⟨"市、县级人民政府", .source, "按照", "产权归属和管理需要", "确定不可移动红色文化遗存的保护责任人"⟩
theorem rule_a2f0d393d55a_16 (e : Evidence) :
    review check_a2f0d393d55a_16 e = .met ↔ fulfilled check_a2f0d393d55a_16 e :=
  met_iff check_a2f0d393d55a_16 e
example : tests check_a2f0d393d55a_16 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

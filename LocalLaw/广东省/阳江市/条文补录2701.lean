import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《阳江市公园绿地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd2f8b9d85f37
原文节选
第十二条（节选）　公厕、垃圾箱、座椅、游客服务中心、停车场等配套设施应当与公园绿地功能相适应，
适应关系核对
-/
def check_556298360920_12 : Rule := ⟨"公厕、垃圾箱、座椅、游客服务中心、停车场等配套设施", .relation, "与", "公园绿地功能", "相适应"⟩
theorem rule_556298360920_12 (e : Evidence) :
    review check_556298360920_12 e = .met ↔ fulfilled check_556298360920_12 e :=
  met_iff check_556298360920_12 e
example : tests check_556298360920_12 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《阳江市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a772eaf7e0a43
原文节选
第七条（节选）　畜禽养殖污染防治规划应当与畜牧业发展规划、国土空间规划相衔接，
衔接关系核对
-/
def check_7819ce498627_7 : Rule := ⟨"畜禽养殖污染防治规划", .relation, "与", "畜牧业发展规划、国土空间规划", "相衔接"⟩
theorem rule_7819ce498627_7 (e : Evidence) :
    review check_7819ce498627_7 e = .met ↔ fulfilled check_7819ce498627_7 e :=
  met_iff check_7819ce498627_7 e
example : tests check_7819ce498627_7 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《阳江市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a772eaf7e0a43
原文节选
第十二条（节选）　畜禽养殖场、养殖专业户、养殖散户在养殖过程中应当采取控制饲养密度、加强舍内通风、密闭粪污处理、及时清粪、采用除臭剂、集中收集处理、绿化等综合防控措施，有效减少恶臭气体污染。
明示途径核对
-/
def check_7819ce498627_12 : Rule := ⟨"畜禽养殖场、养殖专业户、养殖散户在养殖过程中", .means, "采取", "控制饲养密度、加强舍内通风、密闭粪污处理、及时清粪、采用除臭剂、集中收集处理、绿化等综合防控措施", "有效减少恶臭气体污染"⟩
theorem rule_7819ce498627_12 (e : Evidence) :
    review check_7819ce498627_12 e = .met ↔ fulfilled check_7819ce498627_12 e :=
  met_iff check_7819ce498627_12 e
example : tests check_7819ce498627_12 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《阳江市石望铸钱遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb72908aa1763
原文节选
第八条（节选）　在石望铸钱遗址建设控制地带内进行建设工程，其形式、高度、体量、色调等应当与石望铸钱遗址的历史风貌相协调，
协调关系核对
-/
def check_e518e128b07e_8 : Rule := ⟨"在石望铸钱遗址建设控制地带内进行建设工程，其形式、高度、体量、色调等", .relation, "与", "石望铸钱遗址的历史风貌", "相协调"⟩
theorem rule_e518e128b07e_8 (e : Evidence) :
    review check_e518e128b07e_8 e = .met ↔ fulfilled check_e518e128b07e_8 e :=
  met_iff check_e518e128b07e_8 e
example : tests check_e518e128b07e_8 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

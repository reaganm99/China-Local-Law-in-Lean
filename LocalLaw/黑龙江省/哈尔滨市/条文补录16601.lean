import LocalLaw.EnactmentPurpose

/- 仅核对本法规第一条列明的立法目的及相关依据和地方背景。按原文分段保留共同限定和列举内容。
外部确认同一版本，并分别判断各目的有无对应说明、明列依据是否可追溯、本地实际是否已经核实。
未写明的栏目不设材料要求。这里不推导具体义务、立法目的是否已实现或被引文件的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnactmentPurpose

/- 《哈尔滨市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9e2f4113664
原文节选
第一条（节选）　为加强河道管理，防治洪涝灾害，改善、保护城乡水环境，维护人民生命和财产安全，促进经济和社会事业发展，根据《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国河道管理条例》和《黑龙江省河道管理条例》等法律、法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_1011717703fe_1 : Rule :=
  ⟨["加强河道管理，防治洪涝灾害，改善、保护城乡水环境，维护人民生命和财产安全，促进经济和社会事业发展"], some "根据《中华人民共和国水法》、《中华人民共和国防洪法》、《中华人民共和国河道管理条例》和《黑龙江省河道管理条例》等法律、法规", some "结合本市实际"⟩
theorem rule_1011717703fe_1 (e : Review) :
    linked check_1011717703fe_1 e = true ↔ e.sameVersion = true ∧ check_1011717703fe_1.goals ≠ [] ∧
      (∀ g ∈ check_1011717703fe_1.goals, e.supported g = true) ∧
      (∀ s, check_1011717703fe_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1011717703fe_1.background = some s → e.identified s = true) :=
  linked_iff check_1011717703fe_1 e
set_option maxRecDepth 4096 in
example : tests check_1011717703fe_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《哈尔滨市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f1321a34e4
原文节选
第一条（节选）　为深入开展爱国卫生运动，推行文明健康、绿色环保生活方式，预防控制疾病，提升公众健康素养和健康水平，建设美丽、健康的哈尔滨，根据有关法律、法规，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_1f3345a79058_1 : Rule :=
  ⟨["深入开展爱国卫生运动，推行文明健康、绿色环保生活方式，预防控制疾病，提升公众健康素养和健康水平，建设美丽、健康的哈尔滨"], some "根据有关法律、法规", some "结合本市实际"⟩
theorem rule_1f3345a79058_1 (e : Review) :
    linked check_1f3345a79058_1 e = true ↔ e.sameVersion = true ∧ check_1f3345a79058_1.goals ≠ [] ∧
      (∀ g ∈ check_1f3345a79058_1.goals, e.supported g = true) ∧
      (∀ s, check_1f3345a79058_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_1f3345a79058_1.background = some s → e.identified s = true) :=
  linked_iff check_1f3345a79058_1 e
set_option maxRecDepth 4096 in
example : tests check_1f3345a79058_1 =
    [true, false, false, false, false, false, false, false] := by rfl

/- 《哈尔滨市磨盘山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887bccd3f13
原文节选
第一条（节选）　为加强磨盘山水库饮用水水源的保护，保障城市居民饮用水安全，根据《中华人民共和国水法》、《中华人民共和国水污染防治法》、《中华人民共和国防洪法》、《水库大坝安全管理条例》等有关法律、法规的规定，结合本市实际，制定本条例。
首条公共目的和立法依据分栏核对
-/
def check_11efe21df3fe_1 : Rule :=
  ⟨["加强磨盘山水库饮用水水源的保护，保障城市居民饮用水安全"], some "根据《中华人民共和国水法》、《中华人民共和国水污染防治法》、《中华人民共和国防洪法》、《水库大坝安全管理条例》等有关法律、法规的规定", some "结合本市实际"⟩
theorem rule_11efe21df3fe_1 (e : Review) :
    linked check_11efe21df3fe_1 e = true ↔ e.sameVersion = true ∧ check_11efe21df3fe_1.goals ≠ [] ∧
      (∀ g ∈ check_11efe21df3fe_1.goals, e.supported g = true) ∧
      (∀ s, check_11efe21df3fe_1.basis = some s → e.traced s = true) ∧
      (∀ s, check_11efe21df3fe_1.background = some s → e.identified s = true) :=
  linked_iff check_11efe21df3fe_1 e
set_option maxRecDepth 4096 in
example : tests check_11efe21df3fe_1 =
    [true, false, false, false, false, false, false, false] := by rfl

end LocalLaw.Supplement

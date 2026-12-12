import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《临汾市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239c4ac024cf
原文节选
第十条（节选）　建筑垃圾处置费收费标准依据国家有关规定执行。
单类引用要求核对
-/
def check_c74753939a5b_10 : Rule :=
  ⟨"建筑垃圾处置费收费标准", "依据国家有关规定", .national, none, "执行"⟩
theorem rule_c74753939a5b_10 (e : Evidence) :
    review check_c74753939a5b_10 e = .conforms ↔ aligned check_c74753939a5b_10 e :=
  aligned_iff check_c74753939a5b_10 e
example : tests check_c74753939a5b_10 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《临汾市旅游资源保护和开发办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f4d1d72c4
原文节选
第一条（节选）　为了加强旅游资源的保护和开发，促进旅游业健康发展，根据有关法律、法规的规定，结合本市实际，制定本办法。
两类引用要求核对
-/
def check_02a3183be6c9_1 : Rule :=
  ⟨"为了加强旅游资源的保护和开发，促进旅游业健康发展，", "根据有关法律、法规的规定", .laws, (some .regulations), "结合本市实际，制定本办法"⟩
theorem rule_02a3183be6c9_1 (e : Evidence) :
    review check_02a3183be6c9_1 e = .conforms ↔ aligned check_02a3183be6c9_1 e :=
  aligned_iff check_02a3183be6c9_1 e
example : tests check_02a3183be6c9_1 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《临汾市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d0f1b703e
原文节选
第一条（节选）　为了保障国家、集体财产和公民人身财产安全，减少环境污染，根据有关法律、法规的规定，结合本市实际，制定本规定。
两类引用要求核对
-/
def check_3aa56ace5c8f_1 : Rule :=
  ⟨"为了保障国家、集体财产和公民人身财产安全，减少环境污染，", "根据有关法律、法规的规定", .laws, (some .regulations), "结合本市实际，制定本规定"⟩
theorem rule_3aa56ace5c8f_1 (e : Evidence) :
    review check_3aa56ace5c8f_1 e = .conforms ↔ aligned check_3aa56ace5c8f_1 e :=
  aligned_iff check_3aa56ace5c8f_1 e
example : tests check_3aa56ace5c8f_1 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《临汾市非物质文化遗产保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d06e37032
原文节选
第一条（节选）　为了继承和弘扬中华民族优秀传统文化，加强非物质文化遗产保护、保存工作，促进文化强市建设，根据有关法律、法规的规定，结合本市实际，制定本办法。
两类引用要求核对
-/
def check_b15b918371c3_1 : Rule :=
  ⟨"为了继承和弘扬中华民族优秀传统文化，加强非物质文化遗产保护、保存工作，促进文化强市建设，", "根据有关法律、法规的规定", .laws, (some .regulations), "结合本市实际，制定本办法"⟩
theorem rule_b15b918371c3_1 (e : Evidence) :
    review check_b15b918371c3_1 e = .conforms ↔ aligned check_b15b918371c3_1 e :=
  aligned_iff check_b15b918371c3_1 e
example : tests check_b15b918371c3_1 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement

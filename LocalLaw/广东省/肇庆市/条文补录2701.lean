import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《肇庆市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd839b292543f
原文节选
第七条（节选）　保护规划中涉及自然资源、传统格局、历史风貌等方面的空间管控要求纳入同级国土空间规划，保护规划应当与其他专项规划相衔接。
衔接关系核对
-/
def check_89a2459f3a48_7 : Rule := ⟨"保护规划中涉及自然资源、传统格局、历史风貌等方面的空间管控要求纳入同级国土空间规划，保护规划", .relation, "与", "其他专项规划", "相衔接"⟩
theorem rule_89a2459f3a48_7 (e : Evidence) :
    review check_89a2459f3a48_7 e = .met ↔ fulfilled check_89a2459f3a48_7 e :=
  met_iff check_89a2459f3a48_7 e
example : tests check_89a2459f3a48_7 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《肇庆市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184365e7a091c66
原文节选
第二十三条（节选）　户外广告设施和招牌应当按照规定设置，
遵照依据核对
-/
def check_6d9a4a2ff15a_23 : Rule := ⟨"户外广告设施和招牌", .source, "按照", "规定", "设置"⟩
theorem rule_6d9a4a2ff15a_23 (e : Evidence) :
    review check_6d9a4a2ff15a_23 e = .met ↔ fulfilled check_6d9a4a2ff15a_23 e :=
  met_iff check_6d9a4a2ff15a_23 e
example : tests check_6d9a4a2ff15a_23 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《肇庆市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184365e7a091c66
原文节选
第二十四条（节选）　城市照明应当与被照明对象及周边环境相协调，
协调关系核对
-/
def check_6d9a4a2ff15a_24 : Rule := ⟨"城市照明", .relation, "与", "被照明对象及周边环境", "相协调"⟩
theorem rule_6d9a4a2ff15a_24 (e : Evidence) :
    review check_6d9a4a2ff15a_24 e = .met ↔ fulfilled check_6d9a4a2ff15a_24 e :=
  met_iff check_6d9a4a2ff15a_24 e
example : tests check_6d9a4a2ff15a_24 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

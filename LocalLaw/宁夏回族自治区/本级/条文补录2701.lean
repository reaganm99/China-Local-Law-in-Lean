import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第二十四条（节选）　议案应当采用书面形式，一事一案，
明示途径核对
-/
def check_86c365e18969_24 : Rule := ⟨"议案", .means, "采用", "书面形式", "一事一案"⟩
theorem rule_86c365e18969_24 (e : Evidence) :
    review check_86c365e18969_24 e = .met ↔ fulfilled check_86c365e18969_24 e :=
  met_iff check_86c365e18969_24 e
example : tests check_86c365e18969_24 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区建设黄河流域生态保护和高质量发展先行区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5bba017f1f6a28be73ca
原文节选
第十三条（节选）　生态环境分区管控方案和生态环境准入清单应当与国土空间规划相衔接。
衔接关系核对
-/
def check_14ccc0c73646_13 : Rule := ⟨"生态环境分区管控方案和生态环境准入清单", .relation, "与", "国土空间规划", "相衔接"⟩
theorem rule_14ccc0c73646_13 (e : Evidence) :
    review check_14ccc0c73646_13 e = .met ↔ fulfilled check_14ccc0c73646_13 e :=
  met_iff check_14ccc0c73646_13 e
example : tests check_14ccc0c73646_13 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区建设黄河流域生态保护和高质量发展先行区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5bba017f1f6a28be73ca
原文节选
第三十八条（节选）　水资源有偿使用标准应当与水资源条件和经济社会发展水平相适应。
适应关系核对
-/
def check_14ccc0c73646_38 : Rule := ⟨"水资源有偿使用标准", .relation, "与", "水资源条件和经济社会发展水平", "相适应"⟩
theorem rule_14ccc0c73646_38 (e : Evidence) :
    review check_14ccc0c73646_38 e = .met ↔ fulfilled check_14ccc0c73646_38 e :=
  met_iff check_14ccc0c73646_38 e
example : tests check_14ccc0c73646_38 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第十二条（节选）　对获得最低生活保障后生活仍有困难的未成年人、老年人、重度残疾人、重病患者等，县级以上人民政府及其有关部门应当采取必要措施给予生活保障，
明示途径核对
-/
def check_719fa6e5c2d3_12 : Rule := ⟨"对获得最低生活保障后生活仍有困难的未成年人、老年人、重度残疾人、重病患者等，县级以上人民政府及其有关部门", .means, "采取", "必要措施", "给予生活保障"⟩
theorem rule_719fa6e5c2d3_12 (e : Evidence) :
    review check_719fa6e5c2d3_12 e = .met ↔ fulfilled check_719fa6e5c2d3_12 e :=
  met_iff check_719fa6e5c2d3_12 e
example : tests check_719fa6e5c2d3_12 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第四十条（节选）　就业救助对象家庭中法定劳动年龄内有劳动能力的成员均处于失业状态的，县级以上人民政府及其有关部门应当采取有针对性的措施，确保该家庭至少有一人就业。
明示途径核对
-/
def check_719fa6e5c2d3_40 : Rule := ⟨"就业救助对象家庭中法定劳动年龄内有劳动能力的成员均处于失业状态的，县级以上人民政府及其有关部门", .means, "采取", "有针对性的措施", "确保该家庭至少有一人就业"⟩
theorem rule_719fa6e5c2d3_40 (e : Evidence) :
    review check_719fa6e5c2d3_40 e = .met ↔ fulfilled check_719fa6e5c2d3_40 e :=
  met_iff check_719fa6e5c2d3_40 e
example : tests check_719fa6e5c2d3_40 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

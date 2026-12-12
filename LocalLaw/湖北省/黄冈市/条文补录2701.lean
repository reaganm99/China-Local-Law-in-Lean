import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《黄冈市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f879f62711
原文节选
第二十一条（节选）　自然人、法人、非法人组织兴办的非营利性养老机构服务收费项目和标准应当与其公益性质和服务质量相适应；
适应关系核对
-/
def check_2fd93f15a258_21 : Rule := ⟨"自然人、法人、非法人组织兴办的非营利性养老机构服务收费项目和标准", .relation, "与", "其公益性质和服务质量", "相适应"⟩
theorem rule_2fd93f15a258_21 (e : Evidence) :
    review check_2fd93f15a258_21 e = .met ↔ fulfilled check_2fd93f15a258_21 e :=
  met_iff check_2fd93f15a258_21 e
example : tests check_2fd93f15a258_21 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黄冈市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c8f879f62711
原文节选
第四十六条（节选）　市和县（市、区）人民政府应当按照有关规定，对符合条件的养老服务组织给予相应的建设补贴和运营补贴，
遵照依据核对
-/
def check_2fd93f15a258_46 : Rule := ⟨"市和县（市、区）人民政府", .source, "按照", "有关规定", "对符合条件的养老服务组织给予相应的建设补贴和运营补贴"⟩
theorem rule_2fd93f15a258_46 (e : Evidence) :
    review check_2fd93f15a258_46 e = .met ↔ fulfilled check_2fd93f15a258_46 e :=
  met_iff check_2fd93f15a258_46 e
example : tests check_2fd93f15a258_46 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黄冈市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a0045eb2c29
原文节选
第二十条（节选）　新建、扩建的建筑物、构筑物，其风格、形态、高度、色彩等风貌要素，应当与古树名木承载的历史文化价值以及周边环境风貌相协调。
协调关系核对
-/
def check_0a9fe1ffa936_20 : Rule := ⟨"新建、扩建的建筑物、构筑物，其风格、形态、高度、色彩等风貌要素，", .relation, "与", "古树名木承载的历史文化价值以及周边环境风貌", "相协调"⟩
theorem rule_0a9fe1ffa936_20 (e : Evidence) :
    review check_0a9fe1ffa936_20 e = .met ↔ fulfilled check_0a9fe1ffa936_20 e :=
  met_iff check_0a9fe1ffa936_20 e
example : tests check_0a9fe1ffa936_20 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黄冈市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047521eaa3308
原文节选
第十条（节选）　畜禽养殖发展规划应当与国土空间规划、乡村振兴发展规划、生态环境保护规划等相衔接，
衔接关系核对
-/
def check_6d3924ce6023_10 : Rule := ⟨"畜禽养殖发展规划", .relation, "与", "国土空间规划、乡村振兴发展规划、生态环境保护规划等", "相衔接"⟩
theorem rule_6d3924ce6023_10 (e : Evidence) :
    review check_6d3924ce6023_10 e = .met ↔ fulfilled check_6d3924ce6023_10 e :=
  met_iff check_6d3924ce6023_10 e
example : tests check_6d3924ce6023_10 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《黄冈市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047521eaa3308
原文节选
第十三条（节选）　市和县（市、区）人民政府应当根据畜禽养殖规模，规划和组织建设畜禽养殖废弃物无害化处理中心以及田间储粪池、输送管网等设施，
遵照依据核对
-/
def check_6d3924ce6023_13 : Rule := ⟨"市和县（市、区）人民政府", .source, "根据", "畜禽养殖规模", "规划和组织建设畜禽养殖废弃物无害化处理中心以及田间储粪池、输送管网等设施"⟩
theorem rule_6d3924ce6023_13 (e : Evidence) :
    review check_6d3924ce6023_13 e = .met ↔ fulfilled check_6d3924ce6023_13 e :=
  met_iff check_6d3924ce6023_13 e
example : tests check_6d3924ce6023_13 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

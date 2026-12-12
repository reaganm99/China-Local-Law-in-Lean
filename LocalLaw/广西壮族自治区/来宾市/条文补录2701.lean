import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《来宾市公共文化体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fa0269820706
原文节选
第十一条（节选）　市、县（市、区）人民政府文化行政主管部门、体育行政主管部门应当根据权属情况并结合属地管理原则，确定公共文化体育设施的管理人。
遵照依据核对
-/
def check_95eacf9f6f5d_11 : Rule := ⟨"市、县（市、区）人民政府文化行政主管部门、体育行政主管部门", .source, "根据", "权属情况并结合属地管理原则", "确定公共文化体育设施的管理人"⟩
theorem rule_95eacf9f6f5d_11 (e : Evidence) :
    review check_95eacf9f6f5d_11 e = .met ↔ fulfilled check_95eacf9f6f5d_11 e :=
  met_iff check_95eacf9f6f5d_11 e
example : tests check_95eacf9f6f5d_11 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《来宾市北之江流域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07b5f6b72ef
原文节选
第十二条（节选）　北之江流域水资源保护规划应当与经济社会发展和资源开发利用相适应，
适应关系核对
-/
def check_657404751534_12 : Rule := ⟨"北之江流域水资源保护规划", .relation, "与", "经济社会发展和资源开发利用", "相适应"⟩
theorem rule_657404751534_12 (e : Evidence) :
    review check_657404751534_12 e = .met ↔ fulfilled check_657404751534_12 e :=
  met_iff check_657404751534_12 e
example : tests check_657404751534_12 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《来宾市北之江流域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07b5f6b72ef
原文节选
第十五条（节选）　市、北之江流域县（区）人民政府应当采取污染源防控、水生态保护与修复、监测和信息系统建设、应急处置与管理体系建设等多种措施，确保北之江流域水功能区水量、水生态环境状况达到水功能区管理目标要求。
明示途径核对
-/
def check_657404751534_15 : Rule := ⟨"市、北之江流域县（区）人民政府", .means, "采取", "污染源防控、水生态保护与修复、监测和信息系统建设、应急处置与管理体系建设等多种措施", "确保北之江流域水功能区水量、水生态环境状况达到水功能区管理目标要求"⟩
theorem rule_657404751534_15 (e : Evidence) :
    review check_657404751534_15 e = .met ↔ fulfilled check_657404751534_15 e :=
  met_iff check_657404751534_15 e
example : tests check_657404751534_15 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《来宾市北之江流域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07b5f6b72ef
原文节选
第二十二条（节选）　市、北之江流域县（区）、乡（镇）人民政府应当采取封山育林、退耕还林、植树种草、优化林种结构、预防火灾等措施，提高植被覆盖率，
明示途径核对
-/
def check_657404751534_22 : Rule := ⟨"市、北之江流域县（区）、乡（镇）人民政府", .means, "采取", "封山育林、退耕还林、植树种草、优化林种结构、预防火灾等措施", "提高植被覆盖率"⟩
theorem rule_657404751534_22 (e : Evidence) :
    review check_657404751534_22 e = .met ↔ fulfilled check_657404751534_22 e :=
  met_iff check_657404751534_22 e
example : tests check_657404751534_22 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文节选
第十九条（节选）　对涉及重大利益调整的法规草案，应当采取召开由公民、法人和其他组织参加的座谈会、听证会等形式，征求意见。
明示途径核对
-/
def check_7e25c278474b_19 : Rule := ⟨"对涉及重大利益调整的法规草案，", .means, "采取", "召开由公民、法人和其他组织参加的座谈会、听证会等形式", "征求意见"⟩
theorem rule_7e25c278474b_19 (e : Evidence) :
    review check_7e25c278474b_19 e = .met ↔ fulfilled check_7e25c278474b_19 e :=
  met_iff check_7e25c278474b_19 e
example : tests check_7e25c278474b_19 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文节选
第六十七条（节选）　对地方性法规、市人民政府规章和其他规范性文件，制定机关应当根据维护法制统一的原则和改革发展的需要进行清理。
遵照依据核对
-/
def check_7e25c278474b_67 : Rule := ⟨"对地方性法规、市人民政府规章和其他规范性文件，制定机关", .source, "根据", "维护法制统一的原则和改革发展的需要", "进行清理"⟩
theorem rule_7e25c278474b_67 (e : Evidence) :
    review check_7e25c278474b_67 e = .met ↔ fulfilled check_7e25c278474b_67 e :=
  met_iff check_7e25c278474b_67 e
example : tests check_7e25c278474b_67 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

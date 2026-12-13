import LocalLaw.NumberedReviews

/- 编号证据须与原文顺序一致，每项内部的并列、选择、前提及例外整体核实。
逐项要求填是否满足，禁止事项填行为是否发生，权利和许可填是否行使，择一事由填是否命中。
不适用单独标记，证据不足保留未知。仅核对所列各项，不判断条首其他要求、处理结果或责任。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.NumberedReviews

/- 《商丘市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d1697e0d22706
原文节选
第二十一条（节选）　中小学校、幼儿园建设应当践行绿色发展理念，制定整体规划设计方案，合理安排教学、运动、生活等功能分区，构建和谐景观，适应教育实际需求和长远办学需要，达到或者高于国家、省规定的设计规范和建设标准，并符合下列要求：（一）按照地震动参数区划图规定的当地基本烈度提高一度或者经审定的地震安全性评价报告进行抗震设防；（二）规划建设与办学规模相适应的避难场所；（三）按照国家规范配置无障碍设施，保障残疾学生、学龄前儿童的使用和安全；（四）充分考虑现代教育的发展趋势，预留足够的信息技术设施、设备升级和智能化建设所需的空间；（五）法律、法规规定的其他要求。
逐项履行和适用性核对
-/
def check_66a9bb86ca12_21 : Rule :=
  ⟨"中小学校、幼儿园建设应当践行绿色发展理念，制定整体规划设计方案，合理安排教学、运动、生活等功能分区，构建和谐景观，适应教育实际需求和长远办学需要，达到或者高于国家、省规定的设计规范和建设标准，并符合下列要求：", .joint, "按照地震动参数区划图规定的当地基本烈度提高一度或者经审定的地震安全性评价报告进行抗震设防", "规划建设与办学规模相适应的避难场所", ["按照国家规范配置无障碍设施，保障残疾学生、学龄前儿童的使用和安全",
   "充分考虑现代教育的发展趋势，预留足够的信息技术设施、设备升级和智能化建设所需的空间",
   "法律、法规规定的其他要求"]⟩
theorem rule_66a9bb86ca12_21 (s : LocalLaw.Conditional.Fact) (xs : List Item) :
    review check_66a9bb86ca12_21 s xs = hit check_66a9bb86ca12_21.mode ↔
      s = .yes ∧ xs.length = count check_66a9bb86ca12_21 ∧ witness check_66a9bb86ca12_21.mode ∈ xs :=
  hit_iff check_66a9bb86ca12_21 s xs
example : tests check_66a9bb86ca12_21 =
    [.outside, .pending, .wrongLength, .wrongLength, .noneApplicable, .pending,
     .fulfilled, .missing, .missing, .missing, .pending, .missing, .fulfilled, .missing] := by rfl

end LocalLaw.Supplement

import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《锦州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
原文节选
第十二条（节选）　市人民代表大会常务委员会通过立法规划和年度立法计划、专项立法计划等形式，加强对立法工作的统筹安排。
列明手段与对应事项核对
-/
def check_66e50e816a9c_12 : Rule :=
  ⟨"市人民代表大会常务委员会通过", ["立法规划和年度立法计划", "专项立法计划"], "形式", "加强对立法工作的统筹安排"⟩
theorem rule_66e50e816a9c_12 (e : Evidence) :
    review check_66e50e816a9c_12 e = .listed ↔ matched check_66e50e816a9c_12 e :=
  listed_iff check_66e50e816a9c_12 e
example : tests check_66e50e816a9c_12 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《锦州市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469e09da86dda
原文节选
第十四条（节选）　市、县（市、区）人民政府以及有关部门应当通过广播、电视、报刊、互联网等媒体，开展森林防火宣传教育，
办理要求中的列举方式核对
-/
def check_05dff3cf953a_14 : Rule :=
  ⟨"市、县（市、区）人民政府以及有关部门应当通过", ["广播", "电视", "报刊", "互联网"], "媒体", "开展森林防火宣传教育"⟩
theorem rule_05dff3cf953a_14 (e : Evidence) :
    review check_05dff3cf953a_14 e = .listed ↔ matched check_05dff3cf953a_14 e :=
  listed_iff check_05dff3cf953a_14 e
example : tests check_05dff3cf953a_14 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《锦州市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0bd9f08dd79dc
原文节选
第十一条（节选）　（三）采取场所密闭、喷洒除臭剂等措施，降低畜禽养殖噪声、恶臭气体对周边环境的影响；
列明手段与对应事项核对
-/
def check_8141e4b42705_11 : Rule :=
  ⟨"（三）采取", ["场所密闭", "喷洒除臭剂"], "措施", "降低畜禽养殖噪声、恶臭气体对周边环境的影响"⟩
theorem rule_8141e4b42705_11 (e : Evidence) :
    review check_8141e4b42705_11 e = .listed ↔ matched check_8141e4b42705_11 e :=
  listed_iff check_8141e4b42705_11 e
example : tests check_8141e4b42705_11 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement

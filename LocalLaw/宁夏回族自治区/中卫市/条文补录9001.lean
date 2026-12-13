import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《中卫市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036f894ea1d06
原文节选
第九条（节选）　常务委员会通过立法规划、年度立法计划、专项立法计划等形式加强对立法工作的统筹安排。
列明手段与对应事项核对
-/
def check_14fac2b78656_9 : Rule :=
  ⟨"常务委员会通过", ["立法规划", "年度立法计划", "专项立法计划"], "形式", "加强对立法工作的统筹安排"⟩
theorem rule_14fac2b78656_9 (e : Evidence) :
    review check_14fac2b78656_9 e = .listed ↔ matched check_14fac2b78656_9 e :=
  listed_iff check_14fac2b78656_9 e
example : tests check_14fac2b78656_9 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《中卫市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c81516d4330aa
原文节选
第十六条（节选）　市、县（区）人民政府自然资源主管部门采取湿地自然保护区、湿地公园等方式保护湿地。
列明手段与对应事项核对
-/
def check_cbccb66906a4_16 : Rule :=
  ⟨"市、县（区）人民政府自然资源主管部门采取", ["湿地自然保护区", "湿地公园"], "方式", "保护湿地"⟩
theorem rule_cbccb66906a4_16 (e : Evidence) :
    review check_cbccb66906a4_16 e = .listed ↔ matched check_cbccb66906a4_16 e :=
  listed_iff check_cbccb66906a4_16 e
example : tests check_cbccb66906a4_16 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement

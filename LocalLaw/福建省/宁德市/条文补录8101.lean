import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《宁德市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019667680e510dfd
原文节选
第四十六条（节选）　常务委员会法制工作委员会可以对具体问题的法规询问进行研究答复，
对字限定与同案行为核对
-/
def check_be098a8d2e5b_46 : Rule :=
  ⟨"常务委员会法制工作委员会", true, .regarding, "具体问题的法规询问", "进行", "研究答复"⟩
theorem rule_be098a8d2e5b_46 (e : Evidence) :
    review check_be098a8d2e5b_46 e = .matched ↔ confirmed check_be098a8d2e5b_46 e :=
  matched_iff check_be098a8d2e5b_46 e
example : tests check_be098a8d2e5b_46 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《宁德市幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b40a4f92f1da5
原文节选
第六条（节选）　市、县（区）人民政府应当将本条例执行情况纳入政府目标管理内容。
将字限定与同案行为核对
-/
def check_aa29410bbfca_6 : Rule :=
  ⟨"市、县（区）人民政府", false, .object, "本条例执行情况", "纳入", "政府目标管理内容"⟩
theorem rule_aa29410bbfca_6 (e : Evidence) :
    review check_aa29410bbfca_6 e = .matched ↔ confirmed check_aa29410bbfca_6 e :=
  matched_iff check_aa29410bbfca_6 e
example : tests check_aa29410bbfca_6 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《宁德市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19bab34a30cc4
原文节选
第四条（节选）　市、县、乡三级人民政府应当将饮用水水源地保护工作纳入河（湖）长制工作范畴。
将字限定与同案行为核对
-/
def check_d7fa16089cf9_4 : Rule :=
  ⟨"市、县、乡三级人民政府", false, .object, "饮用水水源地保护工作", "纳入", "河（湖）长制工作范畴"⟩
theorem rule_d7fa16089cf9_4 (e : Evidence) :
    review check_d7fa16089cf9_4 e = .matched ↔ confirmed check_d7fa16089cf9_4 e :=
  matched_iff check_d7fa16089cf9_4 e
example : tests check_d7fa16089cf9_4 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement

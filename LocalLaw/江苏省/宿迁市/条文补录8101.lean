import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文节选
第二十三条（节选）　主席团可以向市人民代表大会提出地方性法规案，
向字限定与同案行为核对
-/
def check_293e5007a7be_23 : Rule :=
  ⟨"主席团", true, .toward, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_293e5007a7be_23 (e : Evidence) :
    review check_293e5007a7be_23 e = .matched ↔ confirmed check_293e5007a7be_23 e :=
  matched_iff check_293e5007a7be_23 e
example : tests check_293e5007a7be_23 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《宿迁市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61f6bfea5ad9
原文节选
第七十四条（节选）　法制工作委员会可以对有关地方性法规具体问题的询问进行研究予以答复，
对字限定与同案行为核对
-/
def check_293e5007a7be_74 : Rule :=
  ⟨"法制工作委员会", true, .regarding, "有关地方性法规具体问题的询问", "进行", "研究予以答复"⟩
theorem rule_293e5007a7be_74 (e : Evidence) :
    review check_293e5007a7be_74 e = .matched ↔ confirmed check_293e5007a7be_74 e :=
  matched_iff check_293e5007a7be_74 e
example : tests check_293e5007a7be_74 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《宿迁市城市管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0ac6e9242abb
原文节选
第四十五条（节选）　管线工程竣工验收合格后三个月内，管线工程建设单位应当向城建档案管理机构移交项目档案资料。
向字限定与同案行为核对
-/
def check_2321b96cf4fd_45 : Rule :=
  ⟨"管线工程竣工验收合格后三个月内，管线工程建设单位", false, .toward, "城建档案管理机构", "移交", "项目档案资料"⟩
theorem rule_2321b96cf4fd_45 (e : Evidence) :
    review check_2321b96cf4fd_45 e = .matched ↔ confirmed check_2321b96cf4fd_45 e :=
  matched_iff check_2321b96cf4fd_45 e
example : tests check_2321b96cf4fd_45 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《宿迁市城市绿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593
原文节选
第四十五条（节选）　市、县（区）人民代表大会常务委员会应当对本条例的贯彻执行情况和城市绿地保护工作进行监督。
对字限定与同案行为核对
-/
def check_bd5ad874cf01_45 : Rule :=
  ⟨"市、县（区）人民代表大会常务委员会", false, .regarding, "本条例的贯彻执行情况和城市绿地保护工作", "进行", "监督"⟩
theorem rule_bd5ad874cf01_45 (e : Evidence) :
    review check_bd5ad874cf01_45 e = .matched ↔ confirmed check_bd5ad874cf01_45 e :=
  matched_iff check_bd5ad874cf01_45 e
example : tests check_bd5ad874cf01_45 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement

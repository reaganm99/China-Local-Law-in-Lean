import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《潮州市凤凰山区域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176930eae9f22eb
原文节选
第十五条（节选）　县（区）人民政府应在凤凰山区域统筹安排以小流域为单元的流域综合治理，开展水土流失治理、生态修复、河道整治等工作，采取工程、人工植被和保护性耕作等措施进行治理，
列明手段与对应事项核对
-/
def check_fcdadaa00a97_15 : Rule :=
  ⟨"县（区）人民政府应在凤凰山区域统筹安排以小流域为单元的流域综合治理，开展水土流失治理、生态修复、河道整治等工作，采取", ["工程", "人工植被和保护性耕作"], "措施", "进行治理"⟩
theorem rule_fcdadaa00a97_15 (e : Evidence) :
    review check_fcdadaa00a97_15 e = .listed ↔ matched check_fcdadaa00a97_15 e :=
  listed_iff check_fcdadaa00a97_15 e
example : tests check_fcdadaa00a97_15 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第九条（节选）　市人民代表大会及其常务委员会坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等形式，增强立法的系统性、整体性、协同性、时效性。
列明手段与对应事项核对
-/
def check_03071e0ac407_9 : Rule :=
  ⟨"市人民代表大会及其常务委员会坚持科学立法、民主立法、依法立法，通过", ["制定", "修改", "废止", "解释地方性法规"], "形式", "增强立法的系统性、整体性、协同性、时效性"⟩
theorem rule_03071e0ac407_9 (e : Evidence) :
    review check_03071e0ac407_9 e = .listed ↔ matched check_03071e0ac407_9 e :=
  listed_iff check_03071e0ac407_9 e
example : tests check_03071e0ac407_9 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第十条（节选）　市人民代表大会常务委员会通过立法规划、年度立法计划等形式，加强对立法工作的统筹安排，
列明手段与对应事项核对
-/
def check_03071e0ac407_10 : Rule :=
  ⟨"市人民代表大会常务委员会通过", ["立法规划", "年度立法计划"], "形式", "加强对立法工作的统筹安排"⟩
theorem rule_03071e0ac407_10 (e : Evidence) :
    review check_03071e0ac407_10 e = .listed ↔ matched check_03071e0ac407_10 e :=
  listed_iff check_03071e0ac407_10 e
example : tests check_03071e0ac407_10 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《潮州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21039c7b17ebb
原文节选
第四十二条（节选）　（四）采取租赁、托管等方式取得非国有不可移动文物、国有历史建筑的使用权，
列明手段与对应事项核对
-/
def check_c36883064121_42 : Rule :=
  ⟨"（四）采取", ["租赁", "托管"], "方式", "取得非国有不可移动文物、国有历史建筑的使用权"⟩
theorem rule_c36883064121_42 (e : Evidence) :
    review check_c36883064121_42 e = .listed ↔ matched check_c36883064121_42 e :=
  listed_iff check_c36883064121_42 e
example : tests check_c36883064121_42 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement

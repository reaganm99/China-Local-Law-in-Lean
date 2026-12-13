import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《扬州市产教融合促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c97b13824367e
原文节选
第二十四条（节选）　通过依法落实税收优惠政策、财政性资金资助等方式，支持企业增加产教融合方面的投入。
列明手段与对应事项核对
-/
def check_ff80da77009e_24 : Rule :=
  ⟨"通过", ["依法落实税收优惠政策", "财政性资金资助"], "方式", "支持企业增加产教融合方面的投入"⟩
theorem rule_ff80da77009e_24 (e : Evidence) :
    review check_ff80da77009e_24 e = .listed ↔ matched check_ff80da77009e_24 e :=
  listed_iff check_ff80da77009e_24 e
example : tests check_ff80da77009e_24 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第十一条（节选）　市人民代表大会及其常务委员会坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等形式，增强立法的系统性、整体性、协同性、时效性，
列明手段与对应事项核对
-/
def check_3416fc61315e_11 : Rule :=
  ⟨"市人民代表大会及其常务委员会坚持科学立法、民主立法、依法立法，通过", ["制定", "修改", "废止", "解释地方性法规"], "形式", "增强立法的系统性、整体性、协同性、时效性"⟩
theorem rule_3416fc61315e_11 (e : Evidence) :
    review check_3416fc61315e_11 e = .listed ↔ matched check_3416fc61315e_11 e :=
  listed_iff check_3416fc61315e_11 e
example : tests check_3416fc61315e_11 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《扬州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892a1332c25abb
原文节选
第三十三条（节选）　报刊杂志、广播电视、网络等新闻媒体应当坚持正确的舆论导向，通过开办文明行为宣传栏目、播出公益广告等形式，宣传文明行为促进工作。
列明手段与对应事项核对
-/
def check_8833c3937c2f_33 : Rule :=
  ⟨"报刊杂志、广播电视、网络等新闻媒体应当坚持正确的舆论导向，通过", ["开办文明行为宣传栏目", "播出公益广告"], "形式", "宣传文明行为促进工作"⟩
theorem rule_8833c3937c2f_33 (e : Evidence) :
    review check_8833c3937c2f_33 e = .listed ↔ matched check_8833c3937c2f_33 e :=
  listed_iff check_8833c3937c2f_33 e
example : tests check_8833c3937c2f_33 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《扬州市蜀冈-瘦西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738701800de0
原文节选
第二十一条（节选）　风景名胜区管委会应当会同生态环境、水利、住房和城乡建设等部门，做好风景名胜区内入河排污口的水污染物排放监督管理工作，对风景名胜区水系采取截污、清淤、生态修复、驳岸治理和生态用水调度等措施，提升水体自净能力，
列明手段与对应事项核对
-/
def check_d20a6d265fb1_21 : Rule :=
  ⟨"风景名胜区管委会应当会同生态环境、水利、住房和城乡建设等部门，做好风景名胜区内入河排污口的水污染物排放监督管理工作，对风景名胜区水系采取", ["截污", "清淤", "生态修复", "驳岸治理和生态用水调度"], "措施", "提升水体自净能力"⟩
theorem rule_d20a6d265fb1_21 (e : Evidence) :
    review check_d20a6d265fb1_21 e = .listed ↔ matched check_d20a6d265fb1_21 e :=
  listed_iff check_d20a6d265fb1_21 e
example : tests check_d20a6d265fb1_21 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement

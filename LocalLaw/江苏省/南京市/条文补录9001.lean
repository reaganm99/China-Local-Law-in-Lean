import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第十条（节选）　市人民代表大会及其常务委员会坚持科学立法、民主立法、依法立法，通过制定、修改、废止、解释地方性法规等形式，增强立法的系统性、整体性、协同性、时效性，
列明手段与对应事项核对
-/
def check_6e31a4b6b7a9_10 : Rule :=
  ⟨"市人民代表大会及其常务委员会坚持科学立法、民主立法、依法立法，通过", ["制定", "修改", "废止", "解释地方性法规"], "形式", "增强立法的系统性、整体性、协同性、时效性"⟩
theorem rule_6e31a4b6b7a9_10 (e : Evidence) :
    review check_6e31a4b6b7a9_10 e = .listed ↔ matched check_6e31a4b6b7a9_10 e :=
  listed_iff check_6e31a4b6b7a9_10 e
example : tests check_6e31a4b6b7a9_10 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《南京市夫子庙秦淮风光带风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a
原文节选
第七条（节选）　发挥风景名胜区内行业协会在权益保护、纠纷处理和信用建设等方面的作用，鼓励其根据相关法律、法规和标准，制定产品和服务行业标准，通过评奖、认证等方式促进行业健康发展。
列明手段与对应事项核对
-/
def check_76c6519fcf02_7 : Rule :=
  ⟨"发挥风景名胜区内行业协会在权益保护、纠纷处理和信用建设等方面的作用，鼓励其根据相关法律、法规和标准，制定产品和服务行业标准，通过", ["评奖", "认证"], "方式", "促进行业健康发展"⟩
theorem rule_76c6519fcf02_7 (e : Evidence) :
    review check_76c6519fcf02_7 e = .listed ↔ matched check_76c6519fcf02_7 e :=
  listed_iff check_76c6519fcf02_7 e
example : tests check_76c6519fcf02_7 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文节选
第十三条（节选）　有关行政主管部门会同残疾人联合会，可以在社区康复站设立心理咨询服务室，通过培训专兼职社会工作者和心理工作者、引入社会力量等方式，为残疾人及其家属提供心理辅导、情绪疏解等心理健康服务。
列明手段与对应事项核对
-/
def check_b6dd69a2af10_13 : Rule :=
  ⟨"有关行政主管部门会同残疾人联合会，可以在社区康复站设立心理咨询服务室，通过", ["培训专兼职社会工作者和心理工作者", "引入社会力量"], "方式", "为残疾人及其家属提供心理辅导、情绪疏解等心理健康服务"⟩
theorem rule_b6dd69a2af10_13 (e : Evidence) :
    review check_b6dd69a2af10_13 e = .listed ↔ matched check_b6dd69a2af10_13 e :=
  listed_iff check_b6dd69a2af10_13 e
example : tests check_b6dd69a2af10_13 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《南京市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f38646956767
原文节选
第三十七条（节选）　支持通过信息化、数字化等方式，加强传统文化中著作权、商标权等知识产权的保护，
列明手段与对应事项核对
-/
def check_719bc0378481_37 : Rule :=
  ⟨"支持通过", ["信息化", "数字化"], "方式", "加强传统文化中著作权、商标权等知识产权的保护"⟩
theorem rule_719bc0378481_37 (e : Evidence) :
    review check_719bc0378481_37 e = .listed ↔ matched check_719bc0378481_37 e :=
  listed_iff check_719bc0378481_37 e
example : tests check_719bc0378481_37 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《南京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2ce81120c
原文节选
第二十一条（节选）　城镇基层组织及社区应当利用所在地的科技、教育、文化、卫生等资源，发挥画廊、宣传栏和活动室（站）等作用，通过咨询、举办讲座等方式，开展科普活动。
列明手段与对应事项核对
-/
def check_f49981c16bb1_21 : Rule :=
  ⟨"城镇基层组织及社区应当利用所在地的科技、教育、文化、卫生等资源，发挥画廊、宣传栏和活动室（站）等作用，通过", ["咨询", "举办讲座"], "方式", "开展科普活动"⟩
theorem rule_f49981c16bb1_21 (e : Evidence) :
    review check_f49981c16bb1_21 e = .listed ↔ matched check_f49981c16bb1_21 e :=
  listed_iff check_f49981c16bb1_21 e
example : tests check_f49981c16bb1_21 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《南京市长江岸线保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018431fb83b31226
原文节选
第七条（节选）　建立政府主导、社会参与的长江岸线保护共治体系，通过政策扶持、市场运作等方式，组织引导和支持企事业单位、社会组织、志愿者依法参与长江岸线保护和修复工作。
列明手段与对应事项核对
-/
def check_44474dc3f795_7 : Rule :=
  ⟨"建立政府主导、社会参与的长江岸线保护共治体系，通过", ["政策扶持", "市场运作"], "方式", "组织引导和支持企事业单位、社会组织、志愿者依法参与长江岸线保护和修复工作"⟩
theorem rule_44474dc3f795_7 (e : Evidence) :
    review check_44474dc3f795_7 e = .listed ↔ matched check_44474dc3f795_7 e :=
  listed_iff check_44474dc3f795_7 e
example : tests check_44474dc3f795_7 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement

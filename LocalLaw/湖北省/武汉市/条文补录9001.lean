import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《武汉市人民代表大会代表议案和建议工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281256d952e8
原文节选
第二十九条（节选）　承办单位在办理建议时，应当采取座谈、走访、邀请代表视察等方式，加强与代表的联系，
办理要求中的列举方式核对
-/
def check_17f5b6d06518_29 : Rule :=
  ⟨"承办单位在办理建议时，应当采取", ["座谈", "走访", "邀请代表视察"], "方式", "加强与代表的联系"⟩
theorem rule_17f5b6d06518_29 (e : Evidence) :
    review check_17f5b6d06518_29 e = .listed ↔ matched check_17f5b6d06518_29 e :=
  listed_iff check_17f5b6d06518_29 e
example : tests check_17f5b6d06518_29 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《武汉市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b1c96771c9a
原文节选
第五十三条（节选）　市、区人民代表大会常务委员会通过听取和审议专项工作报告、组织执法检查等方式，加强对城市更新工作的监督。
列明手段与对应事项核对
-/
def check_88e8154fb0b1_53 : Rule :=
  ⟨"市、区人民代表大会常务委员会通过", ["听取和审议专项工作报告", "组织执法检查"], "方式", "加强对城市更新工作的监督"⟩
theorem rule_88e8154fb0b1_53 (e : Evidence) :
    review check_88e8154fb0b1_53 e = .listed ↔ matched check_88e8154fb0b1_53 e :=
  listed_iff check_88e8154fb0b1_53 e
example : tests check_88e8154fb0b1_53 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《武汉市托育服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191e96a31df4e95
原文节选
第十条（节选）　鼓励广播、电视、报刊、网络等媒体和通信运营商通过新闻报道、公益广告等方式开展托育服务公益性宣传，
列明手段与对应事项核对
-/
def check_a361da0f0272_10 : Rule :=
  ⟨"鼓励广播、电视、报刊、网络等媒体和通信运营商通过", ["新闻报道", "公益广告"], "方式", "开展托育服务公益性宣传"⟩
theorem rule_a361da0f0272_10 (e : Evidence) :
    review check_a361da0f0272_10 e = .listed ↔ matched check_a361da0f0272_10 e :=
  listed_iff check_a361da0f0272_10 e
example : tests check_a361da0f0272_10 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《武汉市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b239cac21bb
原文节选
第四十九条（节选）　市、区人民政府及其有关部门应当在科技专项、成果产业化、创新基金使用等方面支持具有自主知识产权的项目，并可以通过资金补助、风险补偿、创业投资引导等方式给予扶持。
可选手段及所属事项核对
-/
def check_be4e22bd5afe_49 : Rule :=
  ⟨"市、区人民政府及其有关部门应当在科技专项、成果产业化、创新基金使用等方面支持具有自主知识产权的项目，并可以通过", ["资金补助", "风险补偿", "创业投资引导"], "方式", "给予扶持"⟩
theorem rule_be4e22bd5afe_49 (e : Evidence) :
    review check_be4e22bd5afe_49 e = .listed ↔ matched check_be4e22bd5afe_49 e :=
  listed_iff check_be4e22bd5afe_49 e
example : tests check_be4e22bd5afe_49 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《武汉市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786233976d08c8
原文节选
第三十三条（节选）　建立促进科技与金融结合的扶持机制，通过引导、激励、风险分担等方式鼓励金融资源向科技创新领域聚集，
列明手段与对应事项核对
-/
def check_7255433f243b_33 : Rule :=
  ⟨"建立促进科技与金融结合的扶持机制，通过", ["引导", "激励", "风险分担"], "方式", "鼓励金融资源向科技创新领域聚集"⟩
theorem rule_7255433f243b_33 (e : Evidence) :
    review check_7255433f243b_33 e = .listed ↔ matched check_7255433f243b_33 e :=
  listed_iff check_7255433f243b_33 e
example : tests check_7255433f243b_33 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《武汉市终身学习促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93f25794719c
原文节选
第二十七条（节选）　图书馆、博物馆、美术馆、文化馆、科技馆、体育场馆、规划展示馆、工人文化宫、青少年活动中心、妇女儿童活动中心、残疾人文化活动中心等场所，应当根据市民需求，通过举办讲座、展览展示、科普研学等方式开展终身学习活动。
列明手段与对应事项核对
-/
def check_f4d256f462ea_27 : Rule :=
  ⟨"图书馆、博物馆、美术馆、文化馆、科技馆、体育场馆、规划展示馆、工人文化宫、青少年活动中心、妇女儿童活动中心、残疾人文化活动中心等场所，应当根据市民需求，通过", ["举办讲座", "展览展示", "科普研学"], "方式", "开展终身学习活动"⟩
theorem rule_f4d256f462ea_27 (e : Evidence) :
    review check_f4d256f462ea_27 e = .listed ↔ matched check_f4d256f462ea_27 e :=
  listed_iff check_f4d256f462ea_27 e
example : tests check_f4d256f462ea_27 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《武汉市鼓励和保护台湾同胞投资办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804915c4630
原文节选
第二十五条（节选）　市、区人民政府鼓励通过建立融资平台、创办担保机构等形式，为台湾同胞投资企业开展金融和投资服务；
列明手段与对应事项核对
-/
def check_22888001b60e_25 : Rule :=
  ⟨"市、区人民政府鼓励通过", ["建立融资平台", "创办担保机构"], "形式", "为台湾同胞投资企业开展金融和投资服务"⟩
theorem rule_22888001b60e_25 (e : Evidence) :
    review check_22888001b60e_25 e = .listed ↔ matched check_22888001b60e_25 e :=
  listed_iff check_22888001b60e_25 e
example : tests check_22888001b60e_25 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement

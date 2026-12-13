import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《抚顺市水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc2105f0d
原文节选
第十六条（节选）　（五）坡面经果林应当采取果树池台田、径流排导等措施防治水土流失；
办理要求中的列举方式核对
-/
def check_6a6006ead327_16 : Rule :=
  ⟨"（五）坡面经果林应当采取", ["果树池台田", "径流排导"], "措施", "防治水土流失"⟩
theorem rule_6a6006ead327_16 (e : Evidence) :
    review check_6a6006ead327_16 e = .listed ↔ matched check_6a6006ead327_16 e :=
  listed_iff check_6a6006ead327_16 e
example : tests check_6a6006ead327_16 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《抚顺市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5d3c017f205f67746612
原文节选
第三十一条（节选）　其他垃圾焚烧产生的热能可通过发电、供热等方式进行利用。
可选手段及所属事项核对
-/
def check_5bd3e7a2b4f3_31 : Rule :=
  ⟨"其他垃圾焚烧产生的热能可通过", ["发电", "供热"], "方式", "进行利用"⟩
theorem rule_5bd3e7a2b4f3_31 (e : Evidence) :
    review check_5bd3e7a2b4f3_31 e = .listed ↔ matched check_5bd3e7a2b4f3_31 e :=
  listed_iff check_5bd3e7a2b4f3_31 e
example : tests check_5bd3e7a2b4f3_31 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《抚顺市自主创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128190ec159dc
原文节选
第二十九条（节选）　建立促进科技与金融结合的扶持机制，通过引导、激励、风险分担等方式鼓励金融资源向科技创新领域聚集，
列明手段与对应事项核对
-/
def check_a3d245287a44_29 : Rule :=
  ⟨"建立促进科技与金融结合的扶持机制，通过", ["引导", "激励", "风险分担"], "方式", "鼓励金融资源向科技创新领域聚集"⟩
theorem rule_a3d245287a44_29 (e : Evidence) :
    review check_a3d245287a44_29 e = .listed ↔ matched check_a3d245287a44_29 e :=
  listed_iff check_a3d245287a44_29 e
example : tests check_a3d245287a44_29 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《抚顺市自主创新促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128190ec159dc
原文节选
第三十四条（节选）　改革财政科学技术经费的使用方式，市人民政府拨付的科技专项资金，采取无偿资助、贷款贴息、以奖代补、股权投资、后补助、风险补贴等方式，支持知识产权创造、科学技术成果转化及产业化等自主创新活动。
列明手段与对应事项核对
-/
def check_a3d245287a44_34 : Rule :=
  ⟨"改革财政科学技术经费的使用方式，市人民政府拨付的科技专项资金，采取", ["无偿资助", "贷款贴息", "以奖代补", "股权投资", "后补助", "风险补贴"], "方式", "支持知识产权创造、科学技术成果转化及产业化等自主创新活动"⟩
theorem rule_a3d245287a44_34 (e : Evidence) :
    review check_a3d245287a44_34 e = .listed ↔ matched check_a3d245287a44_34 e :=
  listed_iff check_a3d245287a44_34 e
example : tests check_a3d245287a44_34 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement

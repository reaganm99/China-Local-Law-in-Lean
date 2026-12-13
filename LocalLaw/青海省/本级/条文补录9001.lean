import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《青海省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018584d60d0b0fe8
原文节选
第十一条（节选）　中小企业发展专项资金通过资助、购买服务、奖励等方式，重点用于支持中小企业公共服务体系、融资服务体系建设等。
列明手段与对应事项核对
-/
def check_a8c0584e3717_11 : Rule :=
  ⟨"中小企业发展专项资金通过", ["资助", "购买服务", "奖励"], "方式", "重点用于支持中小企业公共服务体系、融资服务体系建设等"⟩
theorem rule_a8c0584e3717_11 (e : Evidence) :
    review check_a8c0584e3717_11 e = .listed ↔ matched check_a8c0584e3717_11 e :=
  listed_iff check_a8c0584e3717_11 e
example : tests check_a8c0584e3717_11 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《青海省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741079709d5e04
原文节选
第五十条（节选）　鼓励和引导金融机构通过贴息、知识产权质押等措施，加大对重大科学技术研究、成果转化与应用推广、引进技术的消化、吸收和再创新、高新技术出口等项目的信贷支持。
列明手段与对应事项核对
-/
def check_522700cae99f_50 : Rule :=
  ⟨"鼓励和引导金融机构通过", ["贴息", "知识产权质押"], "措施", "加大对重大科学技术研究、成果转化与应用推广、引进技术的消化、吸收和再创新、高新技术出口等项目的信贷支持"⟩
theorem rule_522700cae99f_50 (e : Evidence) :
    review check_522700cae99f_50 e = .listed ↔ matched check_522700cae99f_50 e :=
  listed_iff check_522700cae99f_50 e
example : tests check_522700cae99f_50 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《青海省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9c8e5207aa
原文节选
第三十九条（节选）　文化馆、图书馆、博物馆、美术馆、科技馆、体育场馆等公共文化服务场所，可以通过设立展厅、陈列室、橱窗、宣传栏、举办专题讲座等方式，开展非物质文化遗产培训、研究、学术交流和代表性项目的宣传、展示活动。
可选手段及所属事项核对
-/
def check_5c83bb455641_39 : Rule :=
  ⟨"文化馆、图书馆、博物馆、美术馆、科技馆、体育场馆等公共文化服务场所，可以通过", ["设立展厅", "陈列室", "橱窗", "宣传栏", "举办专题讲座"], "方式", "开展非物质文化遗产培训、研究、学术交流和代表性项目的宣传、展示活动"⟩
theorem rule_5c83bb455641_39 (e : Evidence) :
    review check_5c83bb455641_39 e = .listed ↔ matched check_5c83bb455641_39 e :=
  listed_iff check_5c83bb455641_39 e
example : tests check_5c83bb455641_39 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement

import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《徐州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61aee0f55cc3
原文节选
第十一条（节选）　市人民代表大会及其常务委员会坚持科学立法、民主立法、依法立法，通过制定、修改、废止和解释地方性法规等形式，发挥地方性法规的实施性、补充性、探索性作用，
列明手段与对应事项核对
-/
def check_c2deb917b3d7_11 : Rule :=
  ⟨"市人民代表大会及其常务委员会坚持科学立法、民主立法、依法立法，通过", ["制定", "修改", "废止和解释地方性法规"], "形式", "发挥地方性法规的实施性、补充性、探索性作用"⟩
theorem rule_c2deb917b3d7_11 (e : Evidence) :
    review check_c2deb917b3d7_11 e = .listed ↔ matched check_c2deb917b3d7_11 e :=
  listed_iff check_c2deb917b3d7_11 e
example : tests check_c2deb917b3d7_11 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《徐州市基础教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804affc5f44d88
原文节选
第二十八条（节选）　幼儿园应当树立科学保教理念，以游戏为基本活动，鼓励支持幼儿通过亲近自然、直接感知、实际操作、亲身体验等方式学习探索，
列明手段与对应事项核对
-/
def check_66676db82969_28 : Rule :=
  ⟨"幼儿园应当树立科学保教理念，以游戏为基本活动，鼓励支持幼儿通过", ["亲近自然", "直接感知", "实际操作", "亲身体验"], "方式", "学习探索"⟩
theorem rule_66676db82969_28 (e : Evidence) :
    review check_66676db82969_28 e = .listed ↔ matched check_66676db82969_28 e :=
  listed_iff check_66676db82969_28 e
example : tests check_66676db82969_28 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《徐州市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db85ef4be779a
原文节选
第三十三条（节选）　市人民政府依法设立数据产业发展相关引导基金，鼓励社会资本通过股权投资、风险投资、创业投资等方式投入数据产业，
列明手段与对应事项核对
-/
def check_bbd1aecc70a7_33 : Rule :=
  ⟨"市人民政府依法设立数据产业发展相关引导基金，鼓励社会资本通过", ["股权投资", "风险投资", "创业投资"], "方式", "投入数据产业"⟩
theorem rule_bbd1aecc70a7_33 (e : Evidence) :
    review check_bbd1aecc70a7_33 e = .listed ↔ matched check_bbd1aecc70a7_33 e :=
  listed_iff check_bbd1aecc70a7_33 e
example : tests check_bbd1aecc70a7_33 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《徐州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7
原文节选
第二十八条（节选）　广播、电视、报刊、网络等媒体应当坚持正确舆论导向，通过新闻报道、专题宣传、发布公益广告等方式，讲好淮海战役红色故事，
列明手段与对应事项核对
-/
def check_735915ceab09_28 : Rule :=
  ⟨"广播、电视、报刊、网络等媒体应当坚持正确舆论导向，通过", ["新闻报道", "专题宣传", "发布公益广告"], "方式", "讲好淮海战役红色故事"⟩
theorem rule_735915ceab09_28 (e : Evidence) :
    review check_735915ceab09_28 e = .listed ↔ matched check_735915ceab09_28 e :=
  listed_iff check_735915ceab09_28 e
example : tests check_735915ceab09_28 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《徐州市青年发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a0831587ba8
原文节选
第二十三条（节选）　支持举办青年创新创业赛事，为青年创新创业成果展示提供平台，对成长性好、带动就业能力强的青年创新创业项目，采取定点联系、专家指导、融资支持、协助商业推广等方式，加强跟踪支持。
列明手段与对应事项核对
-/
def check_2dc5c7b23265_23 : Rule :=
  ⟨"支持举办青年创新创业赛事，为青年创新创业成果展示提供平台，对成长性好、带动就业能力强的青年创新创业项目，采取", ["定点联系", "专家指导", "融资支持", "协助商业推广"], "方式", "加强跟踪支持"⟩
theorem rule_2dc5c7b23265_23 (e : Evidence) :
    review check_2dc5c7b23265_23 e = .listed ↔ matched check_2dc5c7b23265_23 e :=
  listed_iff check_2dc5c7b23265_23 e
example : tests check_2dc5c7b23265_23 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement

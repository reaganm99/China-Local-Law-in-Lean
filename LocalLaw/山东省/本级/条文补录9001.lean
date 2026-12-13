import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《山东省企业技术改造条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af07a6de2
原文节选
第二十九条（节选）　鼓励和支持保险机构根据企业技术改造的需要开发保险品种，并通过债权投资、股权投资、股债结合等方式，支持企业技术改造项目建设。
列明手段与对应事项核对
-/
def check_c5d6378a7c8d_29 : Rule :=
  ⟨"鼓励和支持保险机构根据企业技术改造的需要开发保险品种，并通过", ["债权投资", "股权投资", "股债结合"], "方式", "支持企业技术改造项目建设"⟩
theorem rule_c5d6378a7c8d_29 (e : Evidence) :
    review check_c5d6378a7c8d_29 e = .listed ↔ matched check_c5d6378a7c8d_29 e :=
  listed_iff check_c5d6378a7c8d_29 e
example : tests check_c5d6378a7c8d_29 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《山东省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017578869bd14a58
原文节选
第三十二条（节选）　鼓励和引导社会资本通过捐赠、设立基金会等方式依法支持公共法律服务体系建设。
列明手段与对应事项核对
-/
def check_ff516fa19743_32 : Rule :=
  ⟨"鼓励和引导社会资本通过", ["捐赠", "设立基金会"], "方式", "依法支持公共法律服务体系建设"⟩
theorem rule_ff516fa19743_32 (e : Evidence) :
    review check_ff516fa19743_32 e = .listed ↔ matched check_ff516fa19743_32 e :=
  listed_iff check_ff516fa19743_32 e
example : tests check_ff516fa19743_32 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文节选
第五十一条（节选）　文物收藏单位应当在确保馆藏文物安全的前提下，加强馆藏文物数字化建设，运用大数据模型、人工智能等科技手段，通过举办展览、科学研究、参与教育教学、开发文化创意产品等方式，促进馆藏文物活化利用，
列明手段与对应事项核对
-/
def check_bf4fbe9dcf81_51 : Rule :=
  ⟨"文物收藏单位应当在确保馆藏文物安全的前提下，加强馆藏文物数字化建设，运用大数据模型、人工智能等科技手段，通过", ["举办展览", "科学研究", "参与教育教学", "开发文化创意产品"], "方式", "促进馆藏文物活化利用"⟩
theorem rule_bf4fbe9dcf81_51 (e : Evidence) :
    review check_bf4fbe9dcf81_51 e = .listed ↔ matched check_bf4fbe9dcf81_51 e :=
  listed_iff check_bf4fbe9dcf81_51 e
example : tests check_bf4fbe9dcf81_51 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《山东省齐长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea13c3580fd3
原文节选
第六条（节选）　齐长城所在地的村民委员会、居民委员会通过制定村规民约、居民公约等方式，组织开展齐长城保护活动。
列明手段与对应事项核对
-/
def check_9b110b0239be_6 : Rule :=
  ⟨"齐长城所在地的村民委员会、居民委员会通过", ["制定村规民约", "居民公约"], "方式", "组织开展齐长城保护活动"⟩
theorem rule_9b110b0239be_6 (e : Evidence) :
    review check_9b110b0239be_6 e = .listed ↔ matched check_9b110b0239be_6 e :=
  listed_iff check_9b110b0239be_6 e
example : tests check_9b110b0239be_6 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《山东省齐长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea13c3580fd3
原文节选
第九条（节选）　鼓励公民、法人和其他组织通过捐赠、设立保护基金、志愿服务等方式，依法开展齐长城保护公益活动，
列明手段与对应事项核对
-/
def check_9b110b0239be_9 : Rule :=
  ⟨"鼓励公民、法人和其他组织通过", ["捐赠", "设立保护基金", "志愿服务"], "方式", "依法开展齐长城保护公益活动"⟩
theorem rule_9b110b0239be_9 (e : Evidence) :
    review check_9b110b0239be_9 e = .listed ↔ matched check_9b110b0239be_9 e :=
  listed_iff check_9b110b0239be_9 e
example : tests check_9b110b0239be_9 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement

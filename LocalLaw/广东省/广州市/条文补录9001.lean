import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《广州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178436ccb0f5fef
原文节选
第五十四条（节选）　（二）建立有效的社会动员机制，鼓励市场主体开展互助，采取调整薪酬、弹性工时、轮岗轮休等方式，稳定劳动关系，
列明手段与对应事项核对
-/
def check_0b518ae15e59_54 : Rule :=
  ⟨"（二）建立有效的社会动员机制，鼓励市场主体开展互助，采取", ["调整薪酬", "弹性工时", "轮岗轮休"], "方式", "稳定劳动关系"⟩
theorem rule_0b518ae15e59_54 (e : Evidence) :
    review check_0b518ae15e59_54 e = .listed ↔ matched check_0b518ae15e59_54 e :=
  listed_iff check_0b518ae15e59_54 e
example : tests check_0b518ae15e59_54 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《广州市劳动关系三方协商规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128587b7e17cf
原文节选
第二十三条（节选）　调停员应当在当事人自愿、平等的基础上通过说服、疏导等方法进行调停，
列明手段与对应事项核对
-/
def check_a711f98c7327_23 : Rule :=
  ⟨"调停员应当在当事人自愿、平等的基础上通过", ["说服", "疏导"], "方法", "进行调停"⟩
theorem rule_a711f98c7327_23 (e : Evidence) :
    review check_a711f98c7327_23 e = .listed ↔ matched check_a711f98c7327_23 e :=
  listed_iff check_a711f98c7327_23 e
example : tests check_a711f98c7327_23 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文节选
第五十四条（节选）　新闻、出版、广播、电视、网络等单位可以采用专栏、专题、公益广告等形式，广泛开展公益性安全生产宣传教育，
可选手段及所属事项核对
-/
def check_bf01e52da037_54 : Rule :=
  ⟨"新闻、出版、广播、电视、网络等单位可以采用", ["专栏", "专题", "公益广告"], "形式", "广泛开展公益性安全生产宣传教育"⟩
theorem rule_bf01e52da037_54 (e : Evidence) :
    review check_bf01e52da037_54 e = .listed ↔ matched check_bf01e52da037_54 e :=
  listed_iff check_bf01e52da037_54 e
example : tests check_bf01e52da037_54 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《广州经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193046351d30e94
原文节选
第十四条（节选）　管委会应当创新留用地和低效工业用地的开发利用机制，通过调整容积率、厂房分割转让、收储合理补偿、引资二次开发、土地置换、土地整合开发等方式，拓展产业发展空间，
列明手段与对应事项核对
-/
def check_fcb849798720_14 : Rule :=
  ⟨"管委会应当创新留用地和低效工业用地的开发利用机制，通过", ["调整容积率", "厂房分割转让", "收储合理补偿", "引资二次开发", "土地置换", "土地整合开发"], "方式", "拓展产业发展空间"⟩
theorem rule_fcb849798720_14 (e : Evidence) :
    review check_fcb849798720_14 e = .listed ↔ matched check_fcb849798720_14 e :=
  listed_iff check_fcb849798720_14 e
example : tests check_fcb849798720_14 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement

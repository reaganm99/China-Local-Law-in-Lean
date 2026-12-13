import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《云南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a7fe979f9
原文节选
第十条（节选）　（三）经济活动中有关产品质量的条款和以产品说明书、质量保证书、标签、实物样品等方式表明的产品质量状况；
列明手段与对应事项核对
-/
def check_a038fca6cae9_10 : Rule :=
  ⟨"（三）经济活动中有关产品质量的条款和以", ["产品说明书", "质量保证书", "标签", "实物样品"], "方式", "表明的产品质量状况"⟩
theorem rule_a038fca6cae9_10 (e : Evidence) :
    review check_a038fca6cae9_10 e = .listed ↔ matched check_a038fca6cae9_10 e :=
  listed_iff check_a038fca6cae9_10 e
example : tests check_a038fca6cae9_10 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第十四条（节选）　常务委员会通过立法规划和年度立法计划、专项立法计划等形式，加强对立法工作的统筹安排，
列明手段与对应事项核对
-/
def check_97c3cc85b930_14 : Rule :=
  ⟨"常务委员会通过", ["立法规划和年度立法计划", "专项立法计划"], "形式", "加强对立法工作的统筹安排"⟩
theorem rule_97c3cc85b930_14 (e : Evidence) :
    review check_97c3cc85b930_14 e = .listed ↔ matched check_97c3cc85b930_14 e :=
  listed_iff check_97c3cc85b930_14 e
example : tests check_97c3cc85b930_14 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《云南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9616f242e08
原文节选
第八条（节选）　人民法院、人民检察院发挥职能作用，通过司法建议、法庭教育、检察建议、以案释法、公益诉讼等方式，配合教育行政部门、妇女联合会等部门和单位，
列明手段与对应事项核对
-/
def check_d0a85bb772f3_8 : Rule :=
  ⟨"人民法院、人民检察院发挥职能作用，通过", ["司法建议", "法庭教育", "检察建议", "以案释法", "公益诉讼"], "方式", "配合教育行政部门、妇女联合会等部门和单位"⟩
theorem rule_d0a85bb772f3_8 (e : Evidence) :
    review check_d0a85bb772f3_8 e = .listed ↔ matched check_d0a85bb772f3_8 e :=
  listed_iff check_d0a85bb772f3_8 e
example : tests check_d0a85bb772f3_8 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文节选
第四十九条（节选）　玉溪市人民政府、江川区人民政府应当制定并组织实施星云湖流域河湖岸线修复计划，采取驳岸生态改造、滨岸带生态建设等措施，保障自然岸线比例，
列明手段与对应事项核对
-/
def check_ca9129c41251_49 : Rule :=
  ⟨"玉溪市人民政府、江川区人民政府应当制定并组织实施星云湖流域河湖岸线修复计划，采取", ["驳岸生态改造", "滨岸带生态建设"], "措施", "保障自然岸线比例"⟩
theorem rule_ca9129c41251_49 (e : Evidence) :
    review check_ca9129c41251_49 e = .listed ↔ matched check_ca9129c41251_49 e :=
  listed_iff check_ca9129c41251_49 e
example : tests check_ca9129c41251_49 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第六十条（节选）　昆明市人民政府、有关县级人民政府制定并组织实施滇池流域河湖岸线修复计划，采取驳岸生态改造、滨岸带生态建设等措施，保障自然岸线比例，
列明手段与对应事项核对
-/
def check_d6c95ee6fdca_60 : Rule :=
  ⟨"昆明市人民政府、有关县级人民政府制定并组织实施滇池流域河湖岸线修复计划，采取", ["驳岸生态改造", "滨岸带生态建设"], "措施", "保障自然岸线比例"⟩
theorem rule_d6c95ee6fdca_60 (e : Evidence) :
    review check_d6c95ee6fdca_60 e = .listed ↔ matched check_d6c95ee6fdca_60 e :=
  listed_iff check_d6c95ee6fdca_60 e
example : tests check_d6c95ee6fdca_60 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement

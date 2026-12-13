import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《深圳市人民代表大会常务委员会联系代表和保障代表执行职务的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612848e23307e4
原文节选
第十五条（节选）　常务委员会、专门委员会和工作机构，根据常务委员会年度工作要点和常务委员会会议的议题，通过组织代表开展视察、执法检查、专题调查、评议、接访、立法、调研等活动，加强同代表的联系。
列明手段与对应事项核对
-/
def check_a6ad4f9b4303_15 : Rule :=
  ⟨"常务委员会、专门委员会和工作机构，根据常务委员会年度工作要点和常务委员会会议的议题，通过", ["组织代表开展视察", "执法检查", "专题调查", "评议", "接访", "立法", "调研"], "活动", "加强同代表的联系"⟩
theorem rule_a6ad4f9b4303_15 (e : Evidence) :
    review check_a6ad4f9b4303_15 e = .listed ↔ matched check_a6ad4f9b4303_15 e :=
  listed_iff check_a6ad4f9b4303_15 e
example : tests check_a6ad4f9b4303_15 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第十三条（节选）　市人民代表大会常务委员会通过立法规划和年度立法计划、专项立法计划等形式，加强对立法工作的统筹安排。
列明手段与对应事项核对
-/
def check_eed50226ea34_13 : Rule :=
  ⟨"市人民代表大会常务委员会通过", ["立法规划和年度立法计划", "专项立法计划"], "形式", "加强对立法工作的统筹安排"⟩
theorem rule_eed50226ea34_13 (e : Evidence) :
    review check_eed50226ea34_13 e = .listed ↔ matched check_eed50226ea34_13 e :=
  listed_iff check_eed50226ea34_13 e
example : tests check_eed50226ea34_13 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement

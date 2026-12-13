import LocalLaw.ListedMethods

/- 只核对含“等”的列举。保留原文各短语，分别核对具体事项和手段是否出现在同一记录。
未列出的手段另核。命中列举不等于履行全部义务。主体、上下文、例外等须另查。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ListedMethods

/- 《西安市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448dbf65d6c78
原文节选
第六十条（节选）　境外资本在本市通过公建民营、政府购买服务、政府和社会资本合作等方式参与发展养老服务，
列明手段与对应事项核对
-/
def check_9d9c457ca49c_60 : Rule :=
  ⟨"境外资本在本市通过", ["公建民营", "政府购买服务", "政府和社会资本合作"], "方式", "参与发展养老服务"⟩
theorem rule_9d9c457ca49c_60 (e : Evidence) :
    review check_9d9c457ca49c_60 e = .listed ↔ matched check_9d9c457ca49c_60 e :=
  listed_iff check_9d9c457ca49c_60 e
example : tests check_9d9c457ca49c_60 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《西安市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d019193468ba31c1c
原文节选
第二十二条（节选）　在确保业主意思表示真实、有效的前提下，也可以采用手机信息、电子邮件等方式实名投票。
可选手段及所属事项核对
-/
def check_299bd6a0a564_22 : Rule :=
  ⟨"在确保业主意思表示真实、有效的前提下，也可以采用", ["手机信息", "电子邮件"], "方式", "实名投票"⟩
theorem rule_299bd6a0a564_22 (e : Evidence) :
    review check_299bd6a0a564_22 e = .listed ↔ matched check_299bd6a0a564_22 e :=
  listed_iff check_299bd6a0a564_22 e
example : tests check_299bd6a0a564_22 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第九条（节选）　涉及秦岭生态环境保护的重大行政决策，作出决策的人民政府应当依法通过听证、论证、专家咨询、社会公开、风险评估等方式，广泛听取意见，
列明手段与对应事项核对
-/
def check_d3c2dd0ec7f5_9 : Rule :=
  ⟨"涉及秦岭生态环境保护的重大行政决策，作出决策的人民政府应当依法通过", ["听证", "论证", "专家咨询", "社会公开", "风险评估"], "方式", "广泛听取意见"⟩
theorem rule_d3c2dd0ec7f5_9 (e : Evidence) :
    review check_d3c2dd0ec7f5_9 e = .listed ↔ matched check_d3c2dd0ec7f5_9 e :=
  listed_iff check_d3c2dd0ec7f5_9 e
example : tests check_d3c2dd0ec7f5_9 =
    [.listed, .outside, .pending, .otherMatter, .pending, .separate, .pending,
     .otherNeedsReview, .pending, .pending, .listed, .listed] := by rfl

end LocalLaw.Supplement

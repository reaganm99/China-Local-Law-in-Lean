import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第五十条（节选）　经大会全体会议决定，不足名额的另行选举可以在本次人民代表大会会议上进行，也可以在下次人民代表大会会议上进行。
两条可选路径核对
-/
def check_84590a6880d3_50 : Rule := ⟨"经大会全体会议决定，不足名额的另行选举", "在本次人民代表大会会议上进行", "在下次人民代表大会会议上进行"⟩
theorem rule_84590a6880d3_50 (e : Evidence) (choice : Selection) :
    review check_84590a6880d3_50 e choice = .available ↔ fitsOption check_84590a6880d3_50 e choice :=
  review_iff check_84590a6880d3_50 e choice
example : tests check_84590a6880d3_50 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《湖北省企业工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1b28b54c8
原文节选
第十条（节选）　会员在二百人以上的企业可以召开会员大会，也可以召开会员代表大会。
两条可选路径核对
-/
def check_a5e0560f81e7_10 : Rule := ⟨"会员在二百人以上的企业", "召开会员大会", "召开会员代表大会"⟩
theorem rule_a5e0560f81e7_10 (e : Evidence) (choice : Selection) :
    review check_a5e0560f81e7_10 e choice = .available ↔ fitsOption check_a5e0560f81e7_10 e choice :=
  review_iff check_a5e0560f81e7_10 e choice
example : tests check_a5e0560f81e7_10 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《湖北省农村五保供养条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb28079900b09
原文节选
第十四条（节选）　供养对象有权选择供养形式，可以选择当地供养服务机构集中供养，也可以选择在家分散供养。
两条可选路径核对
-/
def check_d1ef06c1e5ea_14 : Rule := ⟨"供养对象有权选择供养形式，", "选择当地供养服务机构集中供养", "选择在家分散供养"⟩
theorem rule_d1ef06c1e5ea_14 (e : Evidence) (choice : Selection) :
    review check_d1ef06c1e5ea_14 e choice = .available ↔ fitsOption check_d1ef06c1e5ea_14 e choice :=
  review_iff check_d1ef06c1e5ea_14 e choice
example : tests check_d1ef06c1e5ea_14 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文节选
第十九条（节选）　选区可以按居住状况划分，也可以按生产单位、事业单位、工作单位划分。
两条可选路径核对
-/
def check_1baae04b3e56_19 : Rule := ⟨"选区", "按居住状况划分", "按生产单位、事业单位、工作单位划分"⟩
theorem rule_1baae04b3e56_19 (e : Evidence) (choice : Selection) :
    review check_1baae04b3e56_19 e choice = .available ↔ fitsOption check_1baae04b3e56_19 e choice :=
  review_iff check_1baae04b3e56_19 e choice
example : tests check_1baae04b3e56_19 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《湖北省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03295694b1087
原文节选
第二十二条（节选）　十名以上选民联合提名推荐候选人的，可以提名全部居民委员会成员候选人，也可以提名部分居民委员会成员候选人。
两条可选路径核对
-/
def check_a588f2b4c5d3_22 : Rule := ⟨"十名以上选民联合提名推荐候选人的，", "提名全部居民委员会成员候选人", "提名部分居民委员会成员候选人"⟩
theorem rule_a588f2b4c5d3_22 (e : Evidence) (choice : Selection) :
    review check_a588f2b4c5d3_22 e choice = .available ↔ fitsOption check_a588f2b4c5d3_22 e choice :=
  review_iff check_a588f2b4c5d3_22 e choice
example : tests check_a588f2b4c5d3_22 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《湖北省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a64c0d4f9329d
原文节选
第二十四条（节选）　慈善组织开展慈善服务，可以自行提供或者招募志愿者提供，也可以委托有服务专长的其他组织提供。
两条可选路径核对
-/
def check_43035e93b678_24 : Rule := ⟨"慈善组织开展慈善服务，", "自行提供或者招募志愿者提供", "委托有服务专长的其他组织提供"⟩
theorem rule_43035e93b678_24 (e : Evidence) (choice : Selection) :
    review check_43035e93b678_24 e choice = .available ↔ fitsOption check_43035e93b678_24 e choice :=
  review_iff check_43035e93b678_24 e choice
example : tests check_43035e93b678_24 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《湖北省流动人口服务和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e1b584475
原文节选
第十六条（节选）　流动人口中的农村进城务工人员在户籍地承包的土地，可以继续耕种，也可以依法流转。
两条可选路径核对
-/
def check_176346ce7c47_16 : Rule := ⟨"流动人口中的农村进城务工人员在户籍地承包的土地，", "继续耕种", "依法流转"⟩
theorem rule_176346ce7c47_16 (e : Evidence) (choice : Selection) :
    review check_176346ce7c47_16 e choice = .available ↔ fitsOption check_176346ce7c47_16 e choice :=
  review_iff check_176346ce7c47_16 e choice
example : tests check_176346ce7c47_16 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《湖北省种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019058f87a5c136d
原文节选
第四十五条（节选）　种子使用者因种子质量问题或者因种子的标签和使用说明标注的内容不真实，遭受损失的，可以向出售种子的经营者要求赔偿，也可以向种子生产者或者其他经营者要求赔偿。
两条可选路径核对
-/
def check_359a14a5b043_45 : Rule := ⟨"种子使用者因种子质量问题或者因种子的标签和使用说明标注的内容不真实，遭受损失的，", "向出售种子的经营者要求赔偿", "向种子生产者或者其他经营者要求赔偿"⟩
theorem rule_359a14a5b043_45 (e : Evidence) (choice : Selection) :
    review check_359a14a5b043_45 e choice = .available ↔ fitsOption check_359a14a5b043_45 e choice :=
  review_iff check_359a14a5b043_45 e choice
example : tests check_359a14a5b043_45 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

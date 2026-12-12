import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《海南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018411be090d549c
原文节选
第二十条（节选）　常务委员会全体会议听取议案说明后，可以分组对议案进行审议，也可以召开联组会议或者全体会议审议。
两条可选路径核对
-/
def check_03894ebd38e9_20 : Rule := ⟨"常务委员会全体会议听取议案说明后，", "分组对议案进行审议", "召开联组会议或者全体会议审议"⟩
theorem rule_03894ebd38e9_20 (e : Evidence) (choice : Selection) :
    review check_03894ebd38e9_20 e choice = .available ↔ fitsOption check_03894ebd38e9_20 e choice :=
  review_iff check_03894ebd38e9_20 e choice
example : tests check_03894ebd38e9_20 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《海南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018411be090d549c
原文节选
第三十九条（节选）　会议简报可以为纸质版，也可以为电子版。
两条可选路径核对
-/
def check_03894ebd38e9_39 : Rule := ⟨"会议简报", "为纸质版", "为电子版"⟩
theorem rule_03894ebd38e9_39 (e : Evidence) (choice : Selection) :
    review check_03894ebd38e9_39 e choice = .available ↔ fitsOption check_03894ebd38e9_39 e choice :=
  review_iff check_03894ebd38e9_39 e choice
example : tests check_03894ebd38e9_39 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第五十五条（节选）　会议简报、发言记录或者摘要可以为纸质版，也可以为电子版。
两条可选路径核对
-/
def check_0b5ffb63b6d9_55 : Rule := ⟨"会议简报、发言记录或者摘要", "为纸质版", "为电子版"⟩
theorem rule_0b5ffb63b6d9_55 (e : Evidence) (choice : Selection) :
    review check_0b5ffb63b6d9_55 e choice = .available ↔ fitsOption check_0b5ffb63b6d9_55 e choice :=
  review_iff check_0b5ffb63b6d9_55 e choice
example : tests check_0b5ffb63b6d9_55 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第四十条（节选）　省人大常委会会议审议地方性法规案时，可以分组审议，也可以根据需要召开联组会议或者全体会议审议。
两条可选路径核对
-/
def check_f96c7ddec92d_40 : Rule := ⟨"省人大常委会会议审议地方性法规案时，", "分组审议", "根据需要召开联组会议或者全体会议审议"⟩
theorem rule_f96c7ddec92d_40 (e : Evidence) (choice : Selection) :
    review check_f96c7ddec92d_40 e choice = .available ↔ fitsOption check_f96c7ddec92d_40 e choice :=
  review_iff check_f96c7ddec92d_40 e choice
example : tests check_f96c7ddec92d_40 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《海南省劳动保障监察若干规定》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881ed638c43b42
原文节选
第十二条（节选）　上级劳动保障行政部门根据工作需要，可以调查处理下级劳动保障行政部门管辖的案件，也可以指定下级劳动保障行政部门调查处理其他下级劳动保障行政部门管辖的案件。
两条可选路径核对
-/
def check_5222498be841_12 : Rule := ⟨"上级劳动保障行政部门根据工作需要，", "调查处理下级劳动保障行政部门管辖的案件", "指定下级劳动保障行政部门调查处理其他下级劳动保障行政部门管辖的案件"⟩
theorem rule_5222498be841_12 (e : Evidence) (choice : Selection) :
    review check_5222498be841_12 e choice = .available ↔ fitsOption check_5222498be841_12 e choice :=
  review_iff check_5222498be841_12 e choice
example : tests check_5222498be841_12 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《海南省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764b9ba21e6ccb
原文节选
第十五条（节选）　华侨出国定居前已经参加基本养老保险的，可以选择继续保留基本养老保险个人账户，也可以申请一次性清退；
两条可选路径核对
-/
def check_ce186ae79d0c_15 : Rule := ⟨"华侨出国定居前已经参加基本养老保险的，", "选择继续保留基本养老保险个人账户", "申请一次性清退"⟩
theorem rule_ce186ae79d0c_15 (e : Evidence) (choice : Selection) :
    review check_ce186ae79d0c_15 e choice = .available ↔ fitsOption check_ce186ae79d0c_15 e choice :=
  review_iff check_ce186ae79d0c_15 e choice
example : tests check_ce186ae79d0c_15 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《海南省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee20c92dea
原文节选
第二十九条（节选）　消费者和经营者对商品或者服务质量有争议的，可以由双方约定的法定鉴定机构鉴定，也可以由受理申诉的管理部门或者受理投诉的消费者组织指定的法定鉴定机构鉴定。
两条可选路径核对
-/
def check_f748abf5ed92_29 : Rule := ⟨"消费者和经营者对商品或者服务质量有争议的，", "由双方约定的法定鉴定机构鉴定", "由受理申诉的管理部门或者受理投诉的消费者组织指定的法定鉴定机构鉴定"⟩
theorem rule_f748abf5ed92_29 (e : Evidence) (choice : Selection) :
    review check_f748abf5ed92_29 e choice = .available ↔ fitsOption check_f748abf5ed92_29 e choice :=
  review_iff check_f748abf5ed92_29 e choice
example : tests check_f748abf5ed92_29 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《海南省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b73a9d5560fdb
原文节选
第二十六条（节选）　选举村民委员会可以由选民一次投票选举主任、副主任和委员，也可以分次投票选举主任、副主任和委员。
两条可选路径核对
-/
def check_95be9d924bec_26 : Rule := ⟨"选举村民委员会", "由选民一次投票选举主任、副主任和委员", "分次投票选举主任、副主任和委员"⟩
theorem rule_95be9d924bec_26 (e : Evidence) (choice : Selection) :
    review check_95be9d924bec_26 e choice = .available ↔ fitsOption check_95be9d924bec_26 e choice :=
  review_iff check_95be9d924bec_26 e choice
example : tests check_95be9d924bec_26 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

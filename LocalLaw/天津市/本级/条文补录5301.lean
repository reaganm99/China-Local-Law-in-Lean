import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《天津市人民代表大会代表议案条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e351aca
原文节选
第十一条（节选）　大会秘书处对不符合议案基本要求的，可以建议修改完善或者撤回，也可以建议以代表建议、批评和意见形式提出。
两条可选路径核对
-/
def check_8b7fb74b7800_11 : Rule := ⟨"大会秘书处对不符合议案基本要求的，", "建议修改完善或者撤回", "建议以代表建议、批评和意见形式提出"⟩
theorem rule_8b7fb74b7800_11 (e : Evidence) (choice : Selection) :
    review check_8b7fb74b7800_11 e choice = .available ↔ fitsOption check_8b7fb74b7800_11 e choice :=
  review_iff check_8b7fb74b7800_11 e choice
example : tests check_8b7fb74b7800_11 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《天津市人民代表大会代表议案条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e351aca
原文节选
第十二条（节选）　市人民代表大会常务委员会代表工作机构对不符合议案基本要求的，可以建议提议案代表修改完善或者撤回，也可以建议提议案代表以代表建议、批评和意见形式提出。
两条可选路径核对
-/
def check_8b7fb74b7800_12 : Rule := ⟨"市人民代表大会常务委员会代表工作机构对不符合议案基本要求的，", "建议提议案代表修改完善或者撤回", "建议提议案代表以代表建议、批评和意见形式提出"⟩
theorem rule_8b7fb74b7800_12 (e : Evidence) (choice : Selection) :
    review check_8b7fb74b7800_12 e choice = .available ↔ fitsOption check_8b7fb74b7800_12 e choice :=
  review_iff check_8b7fb74b7800_12 e choice
example : tests check_8b7fb74b7800_12 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《天津市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7cbadb628c
原文节选
第二十四条（节选）　政府兴建的养老机构可以自行运营管理，也可以通过招标等方式委托社会组织运营管理。
两条可选路径核对
-/
def check_c1f051990a50_24 : Rule := ⟨"政府兴建的养老机构", "自行运营管理", "通过招标等方式委托社会组织运营管理"⟩
theorem rule_c1f051990a50_24 (e : Evidence) (choice : Selection) :
    review check_c1f051990a50_24 e choice = .available ↔ fitsOption check_c1f051990a50_24 e choice :=
  review_iff check_c1f051990a50_24 e choice
example : tests check_c1f051990a50_24 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《天津市农民专业合作社促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c407a404ee
原文节选
第十条（节选）　农民可以跨区域加入农民专业合作社，也可以加入多个农民专业合作社。
两条可选路径核对
-/
def check_d0155772349b_10 : Rule := ⟨"农民", "跨区域加入农民专业合作社", "加入多个农民专业合作社"⟩
theorem rule_d0155772349b_10 (e : Evidence) (choice : Selection) :
    review check_d0155772349b_10 e choice = .available ↔ fitsOption check_d0155772349b_10 e choice :=
  review_iff check_d0155772349b_10 e choice
example : tests check_d0155772349b_10 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《天津市区级以下人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d
原文节选
第二十一条（节选）　选区可以按居住状况划分，也可以按生产单位、事业单位、工作单位划分。
两条可选路径核对
-/
def check_6c08b68ed8d9_21 : Rule := ⟨"选区", "按居住状况划分", "按生产单位、事业单位、工作单位划分"⟩
theorem rule_6c08b68ed8d9_21 (e : Evidence) (choice : Selection) :
    review check_6c08b68ed8d9_21 e choice = .available ↔ fitsOption check_6c08b68ed8d9_21 e choice :=
  review_iff check_6c08b68ed8d9_21 e choice
example : tests check_6c08b68ed8d9_21 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《天津市区级以下人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d
原文节选
第五十八条（节选）　补选代表，代表候选人的名额可以多于应选代表的名额，也可以同应选代表的名额相等。
两条可选路径核对
-/
def check_6c08b68ed8d9_58 : Rule := ⟨"补选代表，代表候选人的名额", "多于应选代表的名额", "同应选代表的名额相等"⟩
theorem rule_6c08b68ed8d9_58 (e : Evidence) (choice : Selection) :
    review check_6c08b68ed8d9_58 e choice = .available ↔ fitsOption check_6c08b68ed8d9_58 e choice :=
  review_iff check_6c08b68ed8d9_58 e choice
example : tests check_6c08b68ed8d9_58 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《天津市实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7f1afaf0076
原文节选
第六条（节选）　台湾同胞投资，可以举办全部或者部分由台湾同胞投资者投资的企业（以下简称台湾同胞投资企业），也可以采用法律、行政法规或者国务院规定的其他投资形式。
两条可选路径核对
-/
def check_4b8fd15e81d3_6 : Rule := ⟨"台湾同胞投资，", "举办全部或者部分由台湾同胞投资者投资的企业（以下简称台湾同胞投资企业）", "采用法律、行政法规或者国务院规定的其他投资形式"⟩
theorem rule_4b8fd15e81d3_6 (e : Evidence) (choice : Selection) :
    review check_4b8fd15e81d3_6 e choice = .available ↔ fitsOption check_4b8fd15e81d3_6 e choice :=
  review_iff check_4b8fd15e81d3_6 e choice
example : tests check_4b8fd15e81d3_6 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《天津市实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd22a70d59
原文节选
第七条（节选）　协商不成的，可以由人民调解组织和有关单位调解，也可以请求人民法院依法处理。
两条可选路径核对
-/
def check_cfb3ec064d78_7 : Rule := ⟨"协商不成的，", "由人民调解组织和有关单位调解", "请求人民法院依法处理"⟩
theorem rule_cfb3ec064d78_7 (e : Evidence) (choice : Selection) :
    review check_cfb3ec064d78_7 e choice = .available ↔ fitsOption check_cfb3ec064d78_7 e choice :=
  review_iff check_cfb3ec064d78_7 e choice
example : tests check_cfb3ec064d78_7 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《天津市市场主体登记管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6c10eaea0429
原文节选
第八条（节选）　市场主体可以自行下载电子营业执照，也可以领取纸质营业执照。
两条可选路径核对
-/
def check_7ca75783b055_8 : Rule := ⟨"市场主体", "自行下载电子营业执照", "领取纸质营业执照"⟩
theorem rule_7ca75783b055_8 (e : Evidence) (choice : Selection) :
    review check_7ca75783b055_8 e choice = .available ↔ fitsOption check_7ca75783b055_8 e choice :=
  review_iff check_7ca75783b055_8 e choice
example : tests check_7ca75783b055_8 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《天津市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02fdc8770c0
原文节选
第十四条（节选）　专业承包单位可以承包施工总承包单位分包的专业工程，也可以承包建设单位按照规定发包的专业工程。
两条可选路径核对
-/
def check_11269947277d_14 : Rule := ⟨"专业承包单位", "承包施工总承包单位分包的专业工程", "承包建设单位按照规定发包的专业工程"⟩
theorem rule_11269947277d_14 (e : Evidence) (choice : Selection) :
    review check_11269947277d_14 e choice = .available ↔ fitsOption check_11269947277d_14 e choice :=
  review_iff check_11269947277d_14 e choice
example : tests check_11269947277d_14 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《天津市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cfff600fcd
原文节选
第九条（节选）　招标人招标可以采用公开招标方式，也可以采用邀请招标方式。
两条可选路径核对
-/
def check_ace1addfd1ec_9 : Rule := ⟨"招标人招标", "采用公开招标方式", "采用邀请招标方式"⟩
theorem rule_ace1addfd1ec_9 (e : Evidence) (choice : Selection) :
    review check_ace1addfd1ec_9 e choice = .available ↔ fitsOption check_ace1addfd1ec_9 e choice :=
  review_iff check_ace1addfd1ec_9 e choice
example : tests check_ace1addfd1ec_9 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《天津市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebab3414c69b6
原文节选
第十八条（节选）　村民委员会的选举，可以采取确定候选人的选举方式，也可以采取不确定候选人的选举方式。
两条可选路径核对
-/
def check_86e101a0c174_18 : Rule := ⟨"村民委员会的选举，", "采取确定候选人的选举方式", "采取不确定候选人的选举方式"⟩
theorem rule_86e101a0c174_18 (e : Evidence) (choice : Selection) :
    review check_86e101a0c174_18 e choice = .available ↔ fitsOption check_86e101a0c174_18 e choice :=
  review_iff check_86e101a0c174_18 e choice
example : tests check_86e101a0c174_18 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《天津市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebab3414c69b6
原文节选
第二十五条（节选）　选举村民委员会主任、副主任和委员，可以一次投票选举，也可以分次投票选举。
两条可选路径核对
-/
def check_86e101a0c174_25 : Rule := ⟨"选举村民委员会主任、副主任和委员，", "一次投票选举", "分次投票选举"⟩
theorem rule_86e101a0c174_25 (e : Evidence) (choice : Selection) :
    review check_86e101a0c174_25 e choice = .available ↔ fitsOption check_86e101a0c174_25 e choice :=
  review_iff check_86e101a0c174_25 e choice
example : tests check_86e101a0c174_25 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文节选
第四十四条（节选）　消费者和经营者发生消费争议的，可以协商和解，也可以向消费者协会或者依法成立的其他调解组织申请调解、向有关行政部门投诉、向仲裁机构申请仲裁或者向人民法院起诉。
两条可选路径核对
-/
def check_25aa9dd86caf_44 : Rule := ⟨"消费者和经营者发生消费争议的，", "协商和解", "向消费者协会或者依法成立的其他调解组织申请调解、向有关行政部门投诉、向仲裁机构申请仲裁或者向人民法院起诉"⟩
theorem rule_25aa9dd86caf_44 (e : Evidence) (choice : Selection) :
    review check_25aa9dd86caf_44 e choice = .available ↔ fitsOption check_25aa9dd86caf_44 e choice :=
  review_iff check_25aa9dd86caf_44 e choice
example : tests check_25aa9dd86caf_44 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

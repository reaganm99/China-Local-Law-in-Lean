import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《海东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d2f96c63583
原文节选
第十条（节选）　市人民政府及其有关部门、市人大各专门委员会、市监察委员会、市中级人民法院、市人民检察院、市人大代表以及有关方面可以提出立法建议项目。
可选申请及提议
-/
def check_64a97f9c26ef_10 : Rule := ⟨"市人民政府及其有关部门、市人大各专门委员会、市监察委员会、市中级人民法院、市人民检察院、市人大代表以及有关方面", none, none, .request, "提出", "立法建议项目"⟩
theorem rule_64a97f9c26ef_10 (e : Evidence) (c : Claim) :
    review check_64a97f9c26ef_10 e c = .supported ↔ supported check_64a97f9c26ef_10 e c :=
  supported_iff check_64a97f9c26ef_10 e c
example : tests check_64a97f9c26ef_10 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d2f96c63583
原文节选
第十五条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_64a97f9c26ef_15 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_64a97f9c26ef_15 (e : Evidence) (c : Claim) :
    review check_64a97f9c26ef_15 e c = .supported ↔ supported check_64a97f9c26ef_15 e c :=
  supported_iff check_64a97f9c26ef_15 e c
example : tests check_64a97f9c26ef_15 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d2f96c63583
原文节选
第二十条（节选）　市人民代表大会审议地方性法规案过程中，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_64a97f9c26ef_20 : Rule := ⟨"市人民代表大会审议地方性法规案过程中，主席团常务主席", none, none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_64a97f9c26ef_20 (e : Evidence) (c : Claim) :
    review check_64a97f9c26ef_20 e c = .supported ↔ supported check_64a97f9c26ef_20 e c :=
  supported_iff check_64a97f9c26ef_20 e c
example : tests check_64a97f9c26ef_20 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d2f96c63583
原文节选
第二十一条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_64a97f9c26ef_21 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_64a97f9c26ef_21 (e : Evidence) (c : Claim) :
    review check_64a97f9c26ef_21 e c = .supported ↔ supported check_64a97f9c26ef_21 e c :=
  supported_iff check_64a97f9c26ef_21 e c
example : tests check_64a97f9c26ef_21 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d2f96c63583
原文节选
第三十八条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_64a97f9c26ef_38 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_64a97f9c26ef_38 (e : Evidence) (c : Claim) :
    review check_64a97f9c26ef_38 e c = .supported ↔ supported check_64a97f9c26ef_38 e c :=
  supported_iff check_64a97f9c26ef_38 e c
example : tests check_64a97f9c26ef_38 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d2f96c63583
原文节选
第三十九条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_64a97f9c26ef_39 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_64a97f9c26ef_39 (e : Evidence) (c : Claim) :
    review check_64a97f9c26ef_39 e c = .supported ↔ supported check_64a97f9c26ef_39 e c :=
  supported_iff check_64a97f9c26ef_39 e c
example : tests check_64a97f9c26ef_39 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海东市河湟文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d
原文节选
第四十七条（节选）　对列入河湟文化保护名录的个人、集体所有的建筑物、场所等，市、县（区）人民政府可以通过政策引导、资金资助等方式促进其合理利用。
可选办理方式
-/
def check_1d37096abfea_47 : Rule := ⟨"对列入河湟文化保护名录的个人、集体所有的建筑物、场所等，市、县（区）人民政府", none, none, .method, "通过", "政策引导、资金资助等方式促进其合理利用"⟩
theorem rule_1d37096abfea_47 (e : Evidence) (c : Claim) :
    review check_1d37096abfea_47 e c = .supported ↔ supported check_1d37096abfea_47 e c :=
  supported_iff check_1d37096abfea_47 e c
example : tests check_1d37096abfea_47 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海东市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bae52c9c438ed
原文节选
第三十一条（节选）　爱卫会可以聘请人大代表、政协委员、卫生专业人员、志愿者等担任爱国卫生义务监督员，
可选委托、授权及邀请
-/
def check_872408d1a3ee_31 : Rule := ⟨"爱卫会", none, none, .entrust, "聘请", "人大代表、政协委员、卫生专业人员、志愿者等担任爱国卫生义务监督员"⟩
theorem rule_872408d1a3ee_31 (e : Evidence) (c : Claim) :
    review check_872408d1a3ee_31 e c = .supported ↔ supported check_872408d1a3ee_31 e c :=
  supported_iff check_872408d1a3ee_31 e c
example : tests check_872408d1a3ee_31 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《海东市高原特色农作物种质资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199f11bac6c2383
原文节选
第二十二条（节选）　从事农作物种质资源研究的单位和个人，可以依法申请植物新品种权，
可选申请及提议
-/
def check_edde271e7cee_22 : Rule := ⟨"从事农作物种质资源研究的单位和个人，", none, some "依法", .request, "申请", "植物新品种权"⟩
theorem rule_edde271e7cee_22 (e : Evidence) (c : Claim) :
    review check_edde271e7cee_22 e c = .supported ↔ supported check_edde271e7cee_22 e c :=
  supported_iff check_edde271e7cee_22 e c
example : tests check_edde271e7cee_22 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

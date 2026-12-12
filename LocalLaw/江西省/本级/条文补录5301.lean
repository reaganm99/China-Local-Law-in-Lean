import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《江西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369ab06791091
原文节选
第十五条（节选）　另行选举时，可以根据在第一次投票时得票多少的顺序确定候选人，也可以依照本条例第十二条规定的程序另行提名、确定候选人。
两条可选路径核对
-/
def check_7056a9596333_15 : Rule := ⟨"另行选举时，", "根据在第一次投票时得票多少的顺序确定候选人", "依照本条例第十二条规定的程序另行提名、确定候选人"⟩
theorem rule_7056a9596333_15 (e : Evidence) (choice : Selection) :
    review check_7056a9596333_15 e choice = .available ↔ fitsOption check_7056a9596333_15 e choice :=
  review_iff check_7056a9596333_15 e choice
example : tests check_7056a9596333_15 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第四十七条（节选）　另行选举时，可以根据在第一次投票时得票多少的顺序确定候选人，也可以依照法定程序另行提名、确定候选人。
两条可选路径核对
-/
def check_c00bf9c04d49_47 : Rule := ⟨"另行选举时，", "根据在第一次投票时得票多少的顺序确定候选人", "依照法定程序另行提名、确定候选人"⟩
theorem rule_c00bf9c04d49_47 (e : Evidence) (choice : Selection) :
    review check_c00bf9c04d49_47 e choice = .available ↔ fitsOption check_c00bf9c04d49_47 e choice :=
  review_iff check_c00bf9c04d49_47 e choice
example : tests check_c00bf9c04d49_47 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《江西省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a1ac4a08c7
原文节选
第八条（节选）　筹资筹劳事项可以由村民委员会提出，也可以由十分之一以上的村民联名或者五分之一以上的村民代表联名提出。
两条可选路径核对
-/
def check_56059db365a8_8 : Rule := ⟨"筹资筹劳事项", "由村民委员会提出", "由十分之一以上的村民联名或者五分之一以上的村民代表联名提出"⟩
theorem rule_56059db365a8_8 (e : Evidence) (choice : Selection) :
    review check_56059db365a8_8 e choice = .available ↔ fitsOption check_56059db365a8_8 e choice :=
  review_iff check_56059db365a8_8 e choice
example : tests check_56059db365a8_8 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第四十条（节选）　本实施细则第二十二条所列的选民就地参加选举，选举方式由选举委员会同执行机关协商决定，可以在流动票箱投票，也可以由其本人委托其他选民代为投票。
两条可选路径核对
-/
def check_a29e12877af3_40 : Rule := ⟨"本实施细则第二十二条所列的选民就地参加选举，选举方式由选举委员会同执行机关协商决定，", "在流动票箱投票", "由其本人委托其他选民代为投票"⟩
theorem rule_a29e12877af3_40 (e : Evidence) (choice : Selection) :
    review check_a29e12877af3_40 e choice = .available ↔ fitsOption check_a29e12877af3_40 e choice :=
  review_iff check_a29e12877af3_40 e choice
example : tests check_a29e12877af3_40 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第六十四条（节选）　补选出缺的代表时，代表候选人的名额可以多于应选代表的名额，也可以同应选代表的名额相等。
两条可选路径核对
-/
def check_a29e12877af3_64 : Rule := ⟨"补选出缺的代表时，代表候选人的名额", "多于应选代表的名额", "同应选代表的名额相等"⟩
theorem rule_a29e12877af3_64 (e : Evidence) (choice : Selection) :
    review check_a29e12877af3_64 e choice = .available ↔ fitsOption check_a29e12877af3_64 e choice :=
  review_iff check_a29e12877af3_64 e choice
example : tests check_a29e12877af3_64 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第六十七条（节选）　对于选举中的违法行为，公民可以向本级、上一级选举委员会或者人民代表大会常务委员会检举、控告，也可以直接向司法机关检举控告。
两条可选路径核对
-/
def check_a29e12877af3_67 : Rule := ⟨"对于选举中的违法行为，公民", "向本级、上一级选举委员会或者人民代表大会常务委员会检举、控告", "直接向司法机关检举控告"⟩
theorem rule_a29e12877af3_67 (e : Evidence) (choice : Selection) :
    review check_a29e12877af3_67 e choice = .available ↔ fitsOption check_a29e12877af3_67 e choice :=
  review_iff check_a29e12877af3_67 e choice
example : tests check_a29e12877af3_67 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《江西省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199eaad349206ba
原文节选
第三条（节选）　台湾同胞投资，可以举办全部或者部分由台湾同胞投资者投资的企业（以下简称台湾同胞投资企业），也可以采用法律、行政法规或者国务院规定的其他投资形式。
两条可选路径核对
-/
def check_287fae14f6aa_3 : Rule := ⟨"台湾同胞投资，", "举办全部或者部分由台湾同胞投资者投资的企业（以下简称台湾同胞投资企业）", "采用法律、行政法规或者国务院规定的其他投资形式"⟩
theorem rule_287fae14f6aa_3 (e : Evidence) (choice : Selection) :
    review check_287fae14f6aa_3 e choice = .available ↔ fitsOption check_287fae14f6aa_3 e choice :=
  review_iff check_287fae14f6aa_3 e choice
example : tests check_287fae14f6aa_3 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文节选
第四条（节选）　本条规定的监督方式，常务委员会根据实际需要，可以单独运用，也可以综合运用。
两条可选路径核对
-/
def check_269aa5382a83_4 : Rule := ⟨"本条规定的监督方式，常务委员会根据实际需要，", "单独运用", "综合运用"⟩
theorem rule_269aa5382a83_4 (e : Evidence) (choice : Selection) :
    review check_269aa5382a83_4 e choice = .available ↔ fitsOption check_269aa5382a83_4 e choice :=
  review_iff check_269aa5382a83_4 e choice
example : tests check_269aa5382a83_4 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《江西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbf1b5d9020e
原文节选
第二十九条（节选）　志愿者、志愿服务组织、志愿服务对象在志愿服务活动中发生争议的，可以通过协商、调解、仲裁等途径解决，也可以依法向人民法院提起诉讼。
两条可选路径核对
-/
def check_d543a621503f_29 : Rule := ⟨"志愿者、志愿服务组织、志愿服务对象在志愿服务活动中发生争议的，", "通过协商、调解、仲裁等途径解决", "依法向人民法院提起诉讼"⟩
theorem rule_d543a621503f_29 (e : Evidence) (choice : Selection) :
    review check_d543a621503f_29 e choice = .available ↔ fitsOption check_d543a621503f_29 e choice :=
  review_iff check_d543a621503f_29 e choice
example : tests check_d543a621503f_29 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《江西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4d6b7f1365f
原文节选
第六十一条（节选）　未成年人合法权益受到侵犯，相关组织和个人未代为提起诉讼的，人民检察院可以督促、支持其提起诉讼，也可以通过帮助申请法律援助、提供咨询服务、提交书面意见、协助调查取证等方式支持其提起诉讼；
两条可选路径核对
-/
def check_83579ad42747_61 : Rule := ⟨"未成年人合法权益受到侵犯，相关组织和个人未代为提起诉讼的，人民检察院", "督促、支持其提起诉讼", "通过帮助申请法律援助、提供咨询服务、提交书面意见、协助调查取证等方式支持其提起诉讼"⟩
theorem rule_83579ad42747_61 (e : Evidence) (choice : Selection) :
    review check_83579ad42747_61 e choice = .available ↔ fitsOption check_83579ad42747_61 e choice :=
  review_iff check_83579ad42747_61 e choice
example : tests check_83579ad42747_61 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《江西省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad794f93bfe
原文节选
第四十一条（节选）　县级以上人民政府有关主管部门未按照湖长的督促履行处理湖泊违法行为的职责，或者未按照规定履行湖泊保护其他职责的，同级湖长可以约谈该部门负责人，也可以提请本级人民政府约谈该部门负责人。
两条可选路径核对
-/
def check_9fd83f97aa05_41 : Rule := ⟨"县级以上人民政府有关主管部门未按照湖长的督促履行处理湖泊违法行为的职责，或者未按照规定履行湖泊保护其他职责的，同级湖长", "约谈该部门负责人", "提请本级人民政府约谈该部门负责人"⟩
theorem rule_9fd83f97aa05_41 (e : Evidence) (choice : Selection) :
    review check_9fd83f97aa05_41 e choice = .available ↔ fitsOption check_9fd83f97aa05_41 e choice :=
  review_iff check_9fd83f97aa05_41 e choice
example : tests check_9fd83f97aa05_41 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《江西省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a186e86e727b57
原文节选
第十八条（节选）　重点监督可以由本级人民政府行政执法监督机构实施，也可以由上级人民政府行政执法监督机构会同有关部门采取挂牌督办、提级监督等方式实施。
两条可选路径核对
-/
def check_a6f93a69e05a_18 : Rule := ⟨"重点监督", "由本级人民政府行政执法监督机构实施", "由上级人民政府行政执法监督机构会同有关部门采取挂牌督办、提级监督等方式实施"⟩
theorem rule_a6f93a69e05a_18 (e : Evidence) (choice : Selection) :
    review check_a6f93a69e05a_18 e choice = .available ↔ fitsOption check_a6f93a69e05a_18 e choice :=
  review_iff check_a6f93a69e05a_18 e choice
example : tests check_a6f93a69e05a_18 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

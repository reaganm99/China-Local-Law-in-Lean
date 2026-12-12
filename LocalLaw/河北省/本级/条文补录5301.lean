import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《河北省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0490b0847087
原文节选
第二十四条（节选）　不愿协商或者协商不成的，专利权人或者利害关系人可以向人民法院起诉，也可以请求管理专利工作的部门处理。
两条可选路径核对
-/
def check_d0d27f7af7c3_24 : Rule := ⟨"不愿协商或者协商不成的，专利权人或者利害关系人", "向人民法院起诉", "请求管理专利工作的部门处理"⟩
theorem rule_d0d27f7af7c3_24 (e : Evidence) (choice : Selection) :
    review check_d0d27f7af7c3_24 e choice = .available ↔ fitsOption check_d0d27f7af7c3_24 e choice :=
  review_iff check_d0d27f7af7c3_24 e choice
example : tests check_d0d27f7af7c3_24 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《河北省农村土地承包条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a90cd5b91
原文节选
第四十二条（节选）　当事人和解、调解不成或者不愿意和解、调解的，可以向当地农村土地承包仲裁委员会申请仲裁，也可以直接向人民法院起诉。
两条可选路径核对
-/
def check_178af47c225c_42 : Rule := ⟨"当事人和解、调解不成或者不愿意和解、调解的，", "向当地农村土地承包仲裁委员会申请仲裁", "直接向人民法院起诉"⟩
theorem rule_178af47c225c_42 (e : Evidence) (choice : Selection) :
    review check_178af47c225c_42 e choice = .available ↔ fitsOption check_178af47c225c_42 e choice :=
  review_iff check_178af47c225c_42 e choice
example : tests check_178af47c225c_42 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《河北省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02
原文节选
第四十九条（节选）　另行选举时，可以根据在第一次投票时得票多少的顺序确定候选人，也可以依照本细则规定的程序另行提名、确定候选人。
两条可选路径核对
-/
def check_8cc259167bfe_49 : Rule := ⟨"另行选举时，", "根据在第一次投票时得票多少的顺序确定候选人", "依照本细则规定的程序另行提名、确定候选人"⟩
theorem rule_8cc259167bfe_49 (e : Evidence) (choice : Selection) :
    review check_8cc259167bfe_49 e choice = .available ↔ fitsOption check_8cc259167bfe_49 e choice :=
  review_iff check_8cc259167bfe_49 e choice
example : tests check_8cc259167bfe_49 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《河北省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02
原文节选
第五十一条（节选）　补选出缺的代表时，代表候选人的名额可以多于应选代表的名额，也可以同应选代表的名额相等。
两条可选路径核对
-/
def check_8cc259167bfe_51 : Rule := ⟨"补选出缺的代表时，代表候选人的名额", "多于应选代表的名额", "同应选代表的名额相等"⟩
theorem rule_8cc259167bfe_51 (e : Evidence) (choice : Selection) :
    review check_8cc259167bfe_51 e choice = .available ↔ fitsOption check_8cc259167bfe_51 e choice :=
  review_iff check_8cc259167bfe_51 e choice
example : tests check_8cc259167bfe_51 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《河北省居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280578ce471b
原文节选
第二十二条（节选）　居家养老服务机构从事居家养老服务可以低价或者无偿使用政府提供的场所、设施，也可以自行建设居家养老服务设施。
两条可选路径核对
-/
def check_4a5cec0e75f6_22 : Rule := ⟨"居家养老服务机构从事居家养老服务", "低价或者无偿使用政府提供的场所、设施", "自行建设居家养老服务设施"⟩
theorem rule_4a5cec0e75f6_22 (e : Evidence) (choice : Selection) :
    review check_4a5cec0e75f6_22 e choice = .available ↔ fitsOption check_4a5cec0e75f6_22 e choice :=
  review_iff check_4a5cec0e75f6_22 e choice
example : tests check_4a5cec0e75f6_22 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《河北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb284b015b64
原文节选
第四十八条（节选）　志愿者、志愿服务组织和志愿服务对象在志愿服务活动中发生的纠纷，可以通过协商、调解、仲裁等方式解决，也可以依法向人民法院提起诉讼。
两条可选路径核对
-/
def check_7e0768fe959d_48 : Rule := ⟨"志愿者、志愿服务组织和志愿服务对象在志愿服务活动中发生的纠纷，", "通过协商、调解、仲裁等方式解决", "依法向人民法院提起诉讼"⟩
theorem rule_7e0768fe959d_48 (e : Evidence) (choice : Selection) :
    review check_7e0768fe959d_48 e choice = .available ↔ fitsOption check_7e0768fe959d_48 e choice :=
  review_iff check_7e0768fe959d_48 e choice
example : tests check_7e0768fe959d_48 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《河北省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb0541834ea7
原文节选
第九条（节选）　技术交易当事人可以直接交易，也可以通过中介方交易。
两条可选路径核对
-/
def check_e3ca36c8df5f_9 : Rule := ⟨"技术交易当事人", "直接交易", "通过中介方交易"⟩
theorem rule_e3ca36c8df5f_9 (e : Evidence) (choice : Selection) :
    review check_e3ca36c8df5f_9 e choice = .available ↔ fitsOption check_e3ca36c8df5f_9 e choice :=
  review_iff check_e3ca36c8df5f_9 e choice
example : tests check_e3ca36c8df5f_9 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement

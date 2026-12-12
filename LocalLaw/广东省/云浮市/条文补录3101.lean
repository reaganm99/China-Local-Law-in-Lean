import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
原文节选
第二十五条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_2a8025cadf57_25 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "市人民代表大会代表参加"⟩
theorem rule_2a8025cadf57_25 (e : Evidence) (c : Claim) :
    review check_2a8025cadf57_25 e c = .supported ↔ supported check_2a8025cadf57_25 e c :=
  supported_iff check_2a8025cadf57_25 e c
example : tests check_2a8025cadf57_25 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
原文节选
第三十一条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_2a8025cadf57_31 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_2a8025cadf57_31 (e : Evidence) (c : Claim) :
    review check_2a8025cadf57_31 e c = .supported ↔ supported check_2a8025cadf57_31 e c :=
  supported_iff check_2a8025cadf57_31 e c
example : tests check_2a8025cadf57_31 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
原文节选
第三十三条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_2a8025cadf57_33 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_2a8025cadf57_33 (e : Evidence) (c : Claim) :
    review check_2a8025cadf57_33 e c = .supported ↔ supported check_2a8025cadf57_33 e c :=
  supported_iff check_2a8025cadf57_33 e c
example : tests check_2a8025cadf57_33 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
原文节选
第三十七条（节选）　有关的专门委员会审议或者常务委员会有关工作机构审查时，根据需要，可以要求有关机关、组织派有关负责人说明情况，
可选申请及提议
-/
def check_2a8025cadf57_37 : Rule := ⟨"有关的专门委员会审议或者常务委员会有关工作机构审查时，根据需要，", some "根据需要", none, .request, "要求", "有关机关、组织派有关负责人说明情况"⟩
theorem rule_2a8025cadf57_37 (e : Evidence) (c : Claim) :
    review check_2a8025cadf57_37 e c = .supported ↔ supported check_2a8025cadf57_37 e c :=
  supported_iff check_2a8025cadf57_37 e c
example : tests check_2a8025cadf57_37 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
原文节选
第四十条（节选）　常务委员会审议地方性法规案时，根据需要，可以召开联组会议或者全体会议对地方性法规草案中的主要问题进行讨论。
可选议事与提交程序
-/
def check_2a8025cadf57_40 : Rule := ⟨"常务委员会审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议对地方性法规草案中的主要问题进行讨论"⟩
theorem rule_2a8025cadf57_40 (e : Evidence) (c : Claim) :
    review check_2a8025cadf57_40 e c = .supported ↔ supported check_2a8025cadf57_40 e c :=
  supported_iff check_2a8025cadf57_40 e c
example : tests check_2a8025cadf57_40 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
原文节选
第五十条（节选）　地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选决策程序
-/
def check_2a8025cadf57_50 : Rule := ⟨"地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_2a8025cadf57_50 (e : Evidence) (c : Claim) :
    review check_2a8025cadf57_50 e c = .supported ↔ supported check_2a8025cadf57_50 e c :=
  supported_iff check_2a8025cadf57_50 e c
example : tests check_2a8025cadf57_50 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
原文节选
第五十一条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_2a8025cadf57_51 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_2a8025cadf57_51 (e : Evidence) (c : Claim) :
    review check_2a8025cadf57_51 e c = .supported ↔ supported check_2a8025cadf57_51 e c :=
  supported_iff check_2a8025cadf57_51 e c
example : tests check_2a8025cadf57_51 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
原文节选
第五十二条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性和合法性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程的，主任会议可以决定终止审议，
可选决策程序
-/
def check_2a8025cadf57_52 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性和合法性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_2a8025cadf57_52 (e : Evidence) (c : Claim) :
    review check_2a8025cadf57_52 e c = .supported ↔ supported check_2a8025cadf57_52 e c :=
  supported_iff check_2a8025cadf57_52 e c
example : tests check_2a8025cadf57_52 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
原文节选
第六十九条（节选）　地方性法规案的论证、评估和地方性法规的立法后评估，可以根据实际需要，委托有关专家、教学科研单位、社会组织等进行，
可选委托、授权及邀请
-/
def check_2a8025cadf57_69 : Rule := ⟨"地方性法规案的论证、评估和地方性法规的立法后评估，", none, some "根据实际需要", .entrust, "委托", "有关专家、教学科研单位、社会组织等进行"⟩
theorem rule_2a8025cadf57_69 (e : Evidence) (c : Claim) :
    review check_2a8025cadf57_69 e c = .supported ↔ supported check_2a8025cadf57_69 e c :=
  supported_iff check_2a8025cadf57_69 e c
example : tests check_2a8025cadf57_69 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
原文节选
第七十一条（节选）　市人民代表大会及其常务委员会可以根据改革发展的需要，决定就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用本市地方性法规的部分规定。
可选决策程序
-/
def check_2a8025cadf57_71 : Rule := ⟨"市人民代表大会及其常务委员会", none, some "根据改革发展的需要", .decision, "决定", "就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用本市地方性法规的部分规定"⟩
theorem rule_2a8025cadf57_71 (e : Evidence) (c : Claim) :
    review check_2a8025cadf57_71 e c = .supported ↔ supported check_2a8025cadf57_71 e c :=
  supported_iff check_2a8025cadf57_71 e c
example : tests check_2a8025cadf57_71 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云浮市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01930478241d0ff6
原文节选
第七十三条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以建立区域协同立法工作机制，
可选组织及规划
-/
def check_2a8025cadf57_73 : Rule := ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", none, none, .organization, "建立", "区域协同立法工作机制"⟩
theorem rule_2a8025cadf57_73 (e : Evidence) (c : Claim) :
    review check_2a8025cadf57_73 e c = .supported ↔ supported check_2a8025cadf57_73 e c :=
  supported_iff check_2a8025cadf57_73 e c
example : tests check_2a8025cadf57_73 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云浮市工业园区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d2a4f37087c
原文节选
第十九条（节选）　对土地利用效率高、集约用地成效显著的工业园区，可以给予用地方面的倾斜支持。
可选办理方式
-/
def check_116f64bd05ae_19 : Rule := ⟨"对土地利用效率高、集约用地成效显著的工业园区，", none, none, .method, "给予", "用地方面的倾斜支持"⟩
theorem rule_116f64bd05ae_19 (e : Evidence) (c : Claim) :
    review check_116f64bd05ae_19 e c = .supported ↔ supported check_116f64bd05ae_19 e c :=
  supported_iff check_116f64bd05ae_19 e c
example : tests check_116f64bd05ae_19 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《云浮市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2107d03c80423
原文节选
第四十三条（节选）　人口聚集程度较高的村庄或村庄片区可以根据本地实际选择建设生活污水集中处理设施，
可选办理方式
-/
def check_a17d194bf51c_43 : Rule := ⟨"人口聚集程度较高的村庄或村庄片区", none, some "根据本地实际", .method, "选择", "建设生活污水集中处理设施"⟩
theorem rule_a17d194bf51c_43 (e : Evidence) (c : Claim) :
    review check_a17d194bf51c_43 e c = .supported ↔ supported check_a17d194bf51c_43 e c :=
  supported_iff check_a17d194bf51c_43 e c
example : tests check_a17d194bf51c_43 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

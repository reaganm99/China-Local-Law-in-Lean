import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《肇庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce284495380
原文节选
第十三条（节选）　乡镇人民政府、街道办事处可以依法通过委托管理、购买服务等方式将养老服务设施提供给具备相应资质的服务组织、机构运营使用，
可选办理方式
-/
def check_f491f052fffd_13 : Rule := ⟨"乡镇人民政府、街道办事处", none, some "依法", .method, "通过", "委托管理、购买服务等方式将养老服务设施提供给具备相应资质的服务组织、机构运营使用"⟩
theorem rule_f491f052fffd_13 (e : Evidence) (c : Claim) :
    review check_f491f052fffd_13 e c = .supported ↔ supported check_f491f052fffd_13 e c :=
  supported_iff check_f491f052fffd_13 e c
example : tests check_f491f052fffd_13 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文节选
第二十一条（节选）　重要立法项目，可以组建起草专班，
可选组织及规划
-/
def check_b2c79f8cedf7_21 : Rule := ⟨"重要立法项目，", none, none, .organization, "组建", "起草专班"⟩
theorem rule_b2c79f8cedf7_21 (e : Evidence) (c : Claim) :
    review check_b2c79f8cedf7_21 e c = .supported ↔ supported check_b2c79f8cedf7_21 e c :=
  supported_iff check_b2c79f8cedf7_21 e c
example : tests check_b2c79f8cedf7_21 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文节选
第二十五条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_b2c79f8cedf7_25 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_b2c79f8cedf7_25 (e : Evidence) (c : Claim) :
    review check_b2c79f8cedf7_25 e c = .supported ↔ supported check_b2c79f8cedf7_25 e c :=
  supported_iff check_b2c79f8cedf7_25 e c
example : tests check_b2c79f8cedf7_25 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文节选
第三十二条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_b2c79f8cedf7_32 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_b2c79f8cedf7_32 (e : Evidence) (c : Claim) :
    review check_b2c79f8cedf7_32 e c = .supported ↔ supported check_b2c79f8cedf7_32 e c :=
  supported_iff check_b2c79f8cedf7_32 e c
example : tests check_b2c79f8cedf7_32 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文节选
第三十四条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_b2c79f8cedf7_34 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_b2c79f8cedf7_34 (e : Evidence) (c : Claim) :
    review check_b2c79f8cedf7_34 e c = .supported ↔ supported check_b2c79f8cedf7_34 e c :=
  supported_iff check_b2c79f8cedf7_34 e c
example : tests check_b2c79f8cedf7_34 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文节选
第四十条（节选）　有关的专门委员会审议或者常务委员会有关的工作机构审查地方性法规案时，可以邀请其他专门委员会或者常务委员会其他工作机构的成员列席会议，
可选委托、授权及邀请
-/
def check_b2c79f8cedf7_40 : Rule := ⟨"有关的专门委员会审议或者常务委员会有关的工作机构审查地方性法规案时，", none, none, .entrust, "邀请", "其他专门委员会或者常务委员会其他工作机构的成员列席会议"⟩
theorem rule_b2c79f8cedf7_40 (e : Evidence) (c : Claim) :
    review check_b2c79f8cedf7_40 e c = .supported ↔ supported check_b2c79f8cedf7_40 e c :=
  supported_iff check_b2c79f8cedf7_40 e c
example : tests check_b2c79f8cedf7_40 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文节选
第四十六条（节选）　常务委员会会议审议地方性法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_b2c79f8cedf7_46 : Rule := ⟨"常务委员会会议审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_b2c79f8cedf7_46 (e : Evidence) (c : Claim) :
    review check_b2c79f8cedf7_46 e c = .supported ↔ supported check_b2c79f8cedf7_46 e c :=
  supported_iff check_b2c79f8cedf7_46 e c
example : tests check_b2c79f8cedf7_46 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文节选
第五十六条（节选）　地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选决策程序
-/
def check_b2c79f8cedf7_56 : Rule := ⟨"地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_b2c79f8cedf7_56 (e : Evidence) (c : Claim) :
    review check_b2c79f8cedf7_56 e c = .supported ↔ supported check_b2c79f8cedf7_56 e c :=
  supported_iff check_b2c79f8cedf7_56 e c
example : tests check_b2c79f8cedf7_56 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文节选
第五十七条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_b2c79f8cedf7_57 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_b2c79f8cedf7_57 (e : Evidence) (c : Claim) :
    review check_b2c79f8cedf7_57 e c = .supported ↔ supported check_b2c79f8cedf7_57 e c :=
  supported_iff check_b2c79f8cedf7_57 e c
example : tests check_b2c79f8cedf7_57 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文节选
第五十八条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对该法规草案的必要性、可行性和合法性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不交付表决经过两年没有再次列入常务委员会会议议程的，主任会议可以决定终止审议，
可选决策程序
-/
def check_b2c79f8cedf7_58 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对该法规草案的必要性、可行性和合法性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不交付表决经过两年没有再次列入常务委员会会议议程的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_b2c79f8cedf7_58 (e : Evidence) (c : Claim) :
    review check_b2c79f8cedf7_58 e c = .supported ↔ supported check_b2c79f8cedf7_58 e c :=
  supported_iff check_b2c79f8cedf7_58 e c
example : tests check_b2c79f8cedf7_58 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《肇庆市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c810def493f
原文节选
第七十五条（节选）　地方性法规案的论证、评估和地方性法规的立法后评估，可以根据实际需要，委托有关专家、教学科研单位、社会组织等进行，
可选委托、授权及邀请
-/
def check_b2c79f8cedf7_75 : Rule := ⟨"地方性法规案的论证、评估和地方性法规的立法后评估，", none, some "根据实际需要", .entrust, "委托", "有关专家、教学科研单位、社会组织等进行"⟩
theorem rule_b2c79f8cedf7_75 (e : Evidence) (c : Claim) :
    review check_b2c79f8cedf7_75 e c = .supported ↔ supported check_b2c79f8cedf7_75 e c :=
  supported_iff check_b2c79f8cedf7_75 e c
example : tests check_b2c79f8cedf7_75 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

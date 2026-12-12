import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文节选
第十七条（节选）　期限届满十五日前，业主大会筹备组申请延长筹备期限的，经县（市、区）人民政府住房城乡建设主管部门和乡镇人民政府（街道办事处）同意，可以延长六个月。
可选决策程序
-/
def check_a0526a89e243_17 : Rule := ⟨"期限届满十五日前，业主大会筹备组申请延长筹备期限的，经县（市、区）人民政府住房城乡建设主管部门和乡镇人民政府（街道办事处）同意，", some "经县（市、区）人民政府住房城乡建设主管部门和乡镇人民政府（街道办事处）同意", none, .decision, "延长", "六个月"⟩
theorem rule_a0526a89e243_17 (e : Evidence) (c : Claim) :
    review check_a0526a89e243_17 e c = .supported ↔ supported check_a0526a89e243_17 e c :=
  supported_iff check_a0526a89e243_17 e c
example : tests check_a0526a89e243_17 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《揭阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ec2f25e72bd
原文节选
第十八条（节选）　业主大会可以决定《中华人民共和国民法典》《物业管理条例》等法律、法规规定和管理规约确定的事项，
可选决策程序
-/
def check_a0526a89e243_18 : Rule := ⟨"业主大会", none, none, .decision, "决定", "《中华人民共和国民法典》《物业管理条例》等法律、法规规定和管理规约确定的事项"⟩
theorem rule_a0526a89e243_18 (e : Evidence) (c : Claim) :
    review check_a0526a89e243_18 e c = .supported ↔ supported check_a0526a89e243_18 e c :=
  supported_iff check_a0526a89e243_18 e c
example : tests check_a0526a89e243_18 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《揭阳市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7a8325195e
原文节选
第四条（节选）　公民履行植树义务，可以选择栽植树木等造林绿化的尽责方式，
可选办理方式
-/
def check_1c6400d2e016_4 : Rule := ⟨"公民履行植树义务，", none, none, .method, "选择", "栽植树木等造林绿化的尽责方式"⟩
theorem rule_1c6400d2e016_4 (e : Evidence) (c : Claim) :
    review check_1c6400d2e016_4 e c = .supported ↔ supported check_1c6400d2e016_4 e c :=
  supported_iff check_1c6400d2e016_4 e c
example : tests check_1c6400d2e016_4 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《揭阳市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7a8325195e
原文节选
第十九条（节选）　公民参加全民义务植树活动的，经市、县（市、区）绿化委员会审核后可以获得义务植树荣誉证书。
可选办理方式
-/
def check_1c6400d2e016_19 : Rule := ⟨"公民参加全民义务植树活动的，经市、县（市、区）绿化委员会审核后", none, none, .method, "获得", "义务植树荣誉证书"⟩
theorem rule_1c6400d2e016_19 (e : Evidence) (c : Claim) :
    review check_1c6400d2e016_19 e c = .supported ↔ supported check_1c6400d2e016_19 e c :=
  supported_iff check_1c6400d2e016_19 e c
example : tests check_1c6400d2e016_19 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《揭阳市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944911c5f4040b
原文节选
第十二条（节选）　国家机关、企业事业单位、群团组织和其他社会组织可以根据自身条件和职工需求，设立服务本单位职工的阅读服务设施，
可选组织及规划
-/
def check_83cae6f57241_12 : Rule := ⟨"国家机关、企业事业单位、群团组织和其他社会组织", none, some "根据自身条件和职工需求", .organization, "设立", "服务本单位职工的阅读服务设施"⟩
theorem rule_83cae6f57241_12 (e : Evidence) (c : Claim) :
    review check_83cae6f57241_12 e c = .supported ↔ supported check_83cae6f57241_12 e c :=
  supported_iff check_83cae6f57241_12 e c
example : tests check_83cae6f57241_12 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第十条（节选）　市人民代表大会及其常务委员会根据区域协调发展的需要，可以建立区域协同立法工作机制，
可选组织及规划
-/
def check_7c8889f3aa24_10 : Rule := ⟨"市人民代表大会及其常务委员会根据区域协调发展的需要，", none, none, .organization, "建立", "区域协同立法工作机制"⟩
theorem rule_7c8889f3aa24_10 (e : Evidence) (c : Claim) :
    review check_7c8889f3aa24_10 e c = .supported ↔ supported check_7c8889f3aa24_10 e c :=
  supported_iff check_7c8889f3aa24_10 e c
example : tests check_7c8889f3aa24_10 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第十五条（节选）　立法建议项目的论证可以邀请相关领域的专家学者、实务工作者、市人民代表大会代表和有关单位负责人参加。
可选委托、授权及邀请
-/
def check_7c8889f3aa24_15 : Rule := ⟨"立法建议项目的论证", none, none, .entrust, "邀请", "相关领域的专家学者、实务工作者、市人民代表大会代表和有关单位负责人参加"⟩
theorem rule_7c8889f3aa24_15 (e : Evidence) (c : Claim) :
    review check_7c8889f3aa24_15 e c = .supported ↔ supported check_7c8889f3aa24_15 e c :=
  supported_iff check_7c8889f3aa24_15 e c
example : tests check_7c8889f3aa24_15 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第二十六条（节选）　市人民代表大会有关专门委员会和常务委员会有关工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_7c8889f3aa24_26 : Rule := ⟨"市人民代表大会有关专门委员会和常务委员会有关工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_7c8889f3aa24_26 (e : Evidence) (c : Claim) :
    review check_7c8889f3aa24_26 e c = .supported ↔ supported check_7c8889f3aa24_26 e c :=
  supported_iff check_7c8889f3aa24_26 e c
example : tests check_7c8889f3aa24_26 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第三十三条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_7c8889f3aa24_33 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_7c8889f3aa24_33 (e : Evidence) (c : Claim) :
    review check_7c8889f3aa24_33 e c = .supported ↔ supported check_7c8889f3aa24_33 e c :=
  supported_iff check_7c8889f3aa24_33 e c
example : tests check_7c8889f3aa24_33 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第三十五条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权市人民代表大会常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_7c8889f3aa24_35 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "市人民代表大会常务委员会根据代表的意见进一步审议"⟩
theorem rule_7c8889f3aa24_35 (e : Evidence) (c : Claim) :
    review check_7c8889f3aa24_35 e c = .supported ↔ supported check_7c8889f3aa24_35 e c :=
  supported_iff check_7c8889f3aa24_35 e c
example : tests check_7c8889f3aa24_35 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第五十一条（节选）　市人民代表大会常务委员会审议地方性法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_7c8889f3aa24_51 : Rule := ⟨"市人民代表大会常务委员会审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_7c8889f3aa24_51 (e : Evidence) (c : Claim) :
    review check_7c8889f3aa24_51 e c = .supported ↔ supported check_7c8889f3aa24_51 e c :=
  supported_iff check_7c8889f3aa24_51 e c
example : tests check_7c8889f3aa24_51 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第六十二条（节选）　地方性法规草案表决稿交付市人民代表大会常务委员会会议表决前，主任会议根据市人民代表大会常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请市人民代表大会常务委员会会议单独表决。
可选决策程序
-/
def check_7c8889f3aa24_62 : Rule := ⟨"地方性法规草案表决稿交付市人民代表大会常务委员会会议表决前，主任会议根据市人民代表大会常务委员会会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请市人民代表大会常务委员会会议单独表决"⟩
theorem rule_7c8889f3aa24_62 (e : Evidence) (c : Claim) :
    review check_7c8889f3aa24_62 e c = .supported ↔ supported check_7c8889f3aa24_62 e c :=
  supported_iff check_7c8889f3aa24_62 e c
example : tests check_7c8889f3aa24_62 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《揭阳市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd74d31bd404d
原文节选
第七十六条（节选）　地方性法规案的论证、评估和地方性法规的立法后评估，可以根据实际需要，委托有关专家、教学科研单位、社会组织等第三方进行，
可选委托、授权及邀请
-/
def check_7c8889f3aa24_76 : Rule := ⟨"地方性法规案的论证、评估和地方性法规的立法后评估，", none, some "根据实际需要", .entrust, "委托", "有关专家、教学科研单位、社会组织等第三方进行"⟩
theorem rule_7c8889f3aa24_76 (e : Evidence) (c : Claim) :
    review check_7c8889f3aa24_76 e c = .supported ↔ supported check_7c8889f3aa24_76 e c :=
  supported_iff check_7c8889f3aa24_76 e c
example : tests check_7c8889f3aa24_76 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

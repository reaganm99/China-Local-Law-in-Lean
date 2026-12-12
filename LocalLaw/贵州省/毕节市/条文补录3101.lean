import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《毕节市体育设施建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf44313c16ec
原文节选
第二十一条（节选）　向社会开放的体育设施确有服务成本开支的，依照法律、法规和国家有关规定，可以收取必要的费用。
可选办理方式
-/
def check_00e1b4ab477f_21 : Rule := ⟨"向社会开放的体育设施确有服务成本开支的，依照法律、法规和国家有关规定，", none, none, .method, "收取", "必要的费用"⟩
theorem rule_00e1b4ab477f_21 (e : Evidence) (c : Claim) :
    review check_00e1b4ab477f_21 e c = .supported ↔ supported check_00e1b4ab477f_21 e c :=
  supported_iff check_00e1b4ab477f_21 e c
example : tests check_00e1b4ab477f_21 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文节选
第二十条（节选）　市人民代表大会专门委员会和工作机构进行立法调研，可以邀请有关市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_637dda4ef60e_20 : Rule := ⟨"市人民代表大会专门委员会和工作机构进行立法调研，", none, none, .entrust, "邀请", "有关市人民代表大会代表参加"⟩
theorem rule_637dda4ef60e_20 (e : Evidence) (c : Claim) :
    review check_637dda4ef60e_20 e c = .supported ↔ supported check_637dda4ef60e_20 e c :=
  supported_iff check_637dda4ef60e_20 e c
example : tests check_637dda4ef60e_20 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文节选
第二十六条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见作进一步审议，
可选委托、授权及邀请
-/
def check_637dda4ef60e_26 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见作进一步审议"⟩
theorem rule_637dda4ef60e_26 (e : Evidence) (c : Claim) :
    review check_637dda4ef60e_26 e c = .supported ↔ supported check_637dda4ef60e_26 e c :=
  supported_iff check_637dda4ef60e_26 e c
example : tests check_637dda4ef60e_26 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文节选
第四十四条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出修正案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_637dda4ef60e_44 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出修正案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_637dda4ef60e_44 (e : Evidence) (c : Claim) :
    review check_637dda4ef60e_44 e c = .supported ↔ supported check_637dda4ef60e_44 e c :=
  supported_iff check_637dda4ef60e_44 e c
example : tests check_637dda4ef60e_44 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《毕节市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b49319d1527
原文节选
第四十七条（节选）　主任会议决定不提请常务委员会会议审议的，或者因暂不付表决经过两年没有再次列入常务委员会会议审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_637dda4ef60e_47 : Rule := ⟨"主任会议决定不提请常务委员会会议审议的，或者因暂不付表决经过两年没有再次列入常务委员会会议审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_637dda4ef60e_47 (e : Evidence) (c : Claim) :
    review check_637dda4ef60e_47 e c = .supported ↔ supported check_637dda4ef60e_47 e c :=
  supported_iff check_637dda4ef60e_47 e c
example : tests check_637dda4ef60e_47 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《毕节市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c0f0de3858d8
原文节选
第四条（节选）　市级建立中心血站，县级可以依法建立中心血库。
可选组织及规划
-/
def check_05b12bb88ba2_4 : Rule := ⟨"市级建立中心血站，县级", none, some "依法", .organization, "建立", "中心血库"⟩
theorem rule_05b12bb88ba2_4 (e : Evidence) (c : Claim) :
    review check_05b12bb88ba2_4 e c = .supported ↔ supported check_05b12bb88ba2_4 e c :=
  supported_iff check_05b12bb88ba2_4 e c
example : tests check_05b12bb88ba2_4 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

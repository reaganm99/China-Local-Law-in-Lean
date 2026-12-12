import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《黔南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db496c70334b5
原文节选
第八条（节选）　有关专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的人大代表参加。
可选委托、授权及邀请
-/
def check_e6983cc7edef_8 : Rule := ⟨"有关专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的人大代表参加"⟩
theorem rule_e6983cc7edef_8 (e : Evidence) (c : Claim) :
    review check_e6983cc7edef_8 e c = .supported ↔ supported check_e6983cc7edef_8 e c :=
  supported_iff check_e6983cc7edef_8 e c
example : tests check_e6983cc7edef_8 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黔南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db496c70334b5
原文节选
第三十条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出修正案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_e6983cc7edef_30 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出修正案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_e6983cc7edef_30 (e : Evidence) (c : Claim) :
    review check_e6983cc7edef_30 e c = .supported ↔ supported check_e6983cc7edef_30 e c :=
  supported_iff check_e6983cc7edef_30 e c
example : tests check_e6983cc7edef_30 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黔南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db496c70334b5
原文节选
第三十二条（节选）　主任会议决定不提请常务委员会会议审议的，或者因暂不付表决经过两年没有再次列入常务委员会会议审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_e6983cc7edef_32 : Rule := ⟨"主任会议决定不提请常务委员会会议审议的，或者因暂不付表决经过两年没有再次列入常务委员会会议审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_e6983cc7edef_32 (e : Evidence) (c : Claim) :
    review check_e6983cc7edef_32 e c = .supported ↔ supported check_e6983cc7edef_32 e c :=
  supported_iff check_e6983cc7edef_32 e c
example : tests check_e6983cc7edef_32 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

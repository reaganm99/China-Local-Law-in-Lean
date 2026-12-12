import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《黔西南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f7e66e060dd
原文节选
第八条（节选）　有关专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的人大代表参加。
可选委托、授权及邀请
-/
def check_236d998a8ac7_8 : Rule := ⟨"有关专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的人大代表参加"⟩
theorem rule_236d998a8ac7_8 (e : Evidence) (c : Claim) :
    review check_236d998a8ac7_8 e c = .supported ↔ supported check_236d998a8ac7_8 e c :=
  supported_iff check_236d998a8ac7_8 e c
example : tests check_236d998a8ac7_8 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黔西南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f7e66e060dd
原文节选
第三十条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出修正案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_236d998a8ac7_30 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出修正案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_236d998a8ac7_30 (e : Evidence) (c : Claim) :
    review check_236d998a8ac7_30 e c = .supported ↔ supported check_236d998a8ac7_30 e c :=
  supported_iff check_236d998a8ac7_30 e c
example : tests check_236d998a8ac7_30 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黔西南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f7e66e060dd
原文节选
第三十二条（节选）　列入常务委员会会议议程的地方性法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不交付表决经过两年没有再次列入常务委员会会议审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_236d998a8ac7_32 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不交付表决经过两年没有再次列入常务委员会会议审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_236d998a8ac7_32 (e : Evidence) (c : Claim) :
    review check_236d998a8ac7_32 e c = .supported ↔ supported check_236d998a8ac7_32 e c :=
  supported_iff check_236d998a8ac7_32 e c
example : tests check_236d998a8ac7_32 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黔西南布依族苗族自治州立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f7e66e060dd
原文节选
第三十五条（节选）　自治州可以建立区域协同立法工作机制。
可选组织及规划
-/
def check_236d998a8ac7_35 : Rule := ⟨"自治州", none, none, .organization, "建立", "区域协同立法工作机制"⟩
theorem rule_236d998a8ac7_35 (e : Evidence) (c : Claim) :
    review check_236d998a8ac7_35 e c = .supported ↔ supported check_236d998a8ac7_35 e c :=
  supported_iff check_236d998a8ac7_35 e c
example : tests check_236d998a8ac7_35 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

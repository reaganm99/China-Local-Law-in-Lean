import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《桂林市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814820aac43a6e
原文节选
第六条（节选）　居民委员会、村民委员会、业主委员会、物业服务企业等可以组织居民、村民制定养犬管理公约。
可选组织及规划
-/
def check_01e2342ef382_6 : Rule := ⟨"居民委员会、村民委员会、业主委员会、物业服务企业等", none, none, .organization, "组织", "居民、村民制定养犬管理公约"⟩
theorem rule_01e2342ef382_6 (e : Evidence) (c : Claim) :
    review check_01e2342ef382_6 e c = .supported ↔ supported check_01e2342ef382_6 e c :=
  supported_iff check_01e2342ef382_6 e c
example : tests check_01e2342ef382_6 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《桂林市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502
原文节选
第二十一条（节选）　专门委员会和常务委员会法制工作委员会进行立法调研，可以邀请有关的市人大代表和驻本市的自治区以及全国人大代表参加。
可选委托、授权及邀请
-/
def check_fdd75db03942_21 : Rule := ⟨"专门委员会和常务委员会法制工作委员会进行立法调研，", none, none, .entrust, "邀请", "有关的市人大代表和驻本市的自治区以及全国人大代表参加"⟩
theorem rule_fdd75db03942_21 (e : Evidence) (c : Claim) :
    review check_fdd75db03942_21 e c = .supported ↔ supported check_fdd75db03942_21 e c :=
  supported_iff check_fdd75db03942_21 e c
example : tests check_fdd75db03942_21 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《桂林市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502
原文节选
第二十六条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_fdd75db03942_26 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_fdd75db03942_26 (e : Evidence) (c : Claim) :
    review check_fdd75db03942_26 e c = .supported ↔ supported check_fdd75db03942_26 e c :=
  supported_iff check_fdd75db03942_26 e c
example : tests check_fdd75db03942_26 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《桂林市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502
原文节选
第二十八条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据市人大代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_fdd75db03942_28 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据市人大代表的意见进一步审议"⟩
theorem rule_fdd75db03942_28 (e : Evidence) (c : Claim) :
    review check_fdd75db03942_28 e c = .supported ↔ supported check_fdd75db03942_28 e c :=
  supported_iff check_fdd75db03942_28 e c
example : tests check_fdd75db03942_28 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《桂林市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502
原文节选
第三十三条（节选）　常务委员会审议地方性法规案时，根据情况需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_fdd75db03942_33 : Rule := ⟨"常务委员会审议地方性法规案时，根据情况需要，", none, none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_fdd75db03942_33 (e : Evidence) (c : Claim) :
    review check_fdd75db03942_33 e c = .supported ↔ supported check_fdd75db03942_33 e c :=
  supported_iff check_fdd75db03942_33 e c
example : tests check_fdd75db03942_33 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《桂林市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502
原文节选
第四十条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_fdd75db03942_40 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_fdd75db03942_40 (e : Evidence) (c : Claim) :
    review check_fdd75db03942_40 e c = .supported ↔ supported check_fdd75db03942_40 e c :=
  supported_iff check_fdd75db03942_40 e c
example : tests check_fdd75db03942_40 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《桂林市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502
原文节选
第四十七条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_fdd75db03942_47 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_fdd75db03942_47 (e : Evidence) (c : Claim) :
    review check_fdd75db03942_47 e c = .supported ↔ supported check_fdd75db03942_47 e c :=
  supported_iff check_fdd75db03942_47 e c
example : tests check_fdd75db03942_47 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《赤峰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909538ab4b0b22
原文节选
第十八条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_68191288a642_18 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_68191288a642_18 (e : Evidence) (c : Claim) :
    review check_68191288a642_18 e c = .supported ↔ supported check_68191288a642_18 e c :=
  supported_iff check_68191288a642_18 e c
example : tests check_68191288a642_18 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《赤峰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909538ab4b0b22
原文节选
第二十条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_68191288a642_20 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_68191288a642_20 (e : Evidence) (c : Claim) :
    review check_68191288a642_20 e c = .supported ↔ supported check_68191288a642_20 e c :=
  supported_iff check_68191288a642_20 e c
example : tests check_68191288a642_20 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《赤峰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909538ab4b0b22
原文节选
第二十二条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_68191288a642_22 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_68191288a642_22 (e : Evidence) (c : Claim) :
    review check_68191288a642_22 e c = .supported ↔ supported check_68191288a642_22 e c :=
  supported_iff check_68191288a642_22 e c
example : tests check_68191288a642_22 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《赤峰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909538ab4b0b22
原文节选
第二十七条（节选）　常务委员会会议审议地方性法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_68191288a642_27 : Rule := ⟨"常务委员会会议审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_68191288a642_27 (e : Evidence) (c : Claim) :
    review check_68191288a642_27 e c = .supported ↔ supported check_68191288a642_27 e c :=
  supported_iff check_68191288a642_27 e c
example : tests check_68191288a642_27 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《赤峰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909538ab4b0b22
原文节选
第三十九条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，常务委员会主任会议可以决定终止审议，
可选决策程序
-/
def check_68191288a642_39 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，常务委员会主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_68191288a642_39 (e : Evidence) (c : Claim) :
    review check_68191288a642_39 e c = .supported ↔ supported check_68191288a642_39 e c :=
  supported_iff check_68191288a642_39 e c
example : tests check_68191288a642_39 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《赤峰市城镇供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5105eae01e57
原文节选
第十九条（节选）　热用户室内供热设施出现漏水等情况，可以报请供热企业维修，
可选申请及提议
-/
def check_8cfeb20a30c7_19 : Rule := ⟨"热用户室内供热设施出现漏水等情况，", none, none, .request, "报请", "供热企业维修"⟩
theorem rule_8cfeb20a30c7_19 (e : Evidence) (c : Claim) :
    review check_8cfeb20a30c7_19 e c = .supported ↔ supported check_8cfeb20a30c7_19 e c :=
  supported_iff check_8cfeb20a30c7_19 e c
example : tests check_8cfeb20a30c7_19 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《赤峰市野外防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0570e7b0738b6
原文节选
第十二条（节选）　具备条件的嘎查村民委员会、居民委员会和村民小组，可以设置符合防火要求的公共祭祀点，
可选组织及规划
-/
def check_467676a4929c_12 : Rule := ⟨"具备条件的嘎查村民委员会、居民委员会和村民小组，", none, none, .organization, "设置", "符合防火要求的公共祭祀点"⟩
theorem rule_467676a4929c_12 (e : Evidence) (c : Claim) :
    review check_467676a4929c_12 e c = .supported ↔ supported check_467676a4929c_12 e c :=
  supported_iff check_467676a4929c_12 e c
example : tests check_467676a4929c_12 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《赤峰市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196619d44f61f3d
原文节选
第十六条（节选）　地处偏远、没有利用单位的长城点段，所在地旗县区人民政府或者其文物主管部门可以聘请长城保护员，
可选委托、授权及邀请
-/
def check_f87695877851_16 : Rule := ⟨"地处偏远、没有利用单位的长城点段，所在地旗县区人民政府或者其文物主管部门", none, none, .entrust, "聘请", "长城保护员"⟩
theorem rule_f87695877851_16 (e : Evidence) (c : Claim) :
    review check_f87695877851_16 e c = .supported ↔ supported check_f87695877851_16 e c :=
  supported_iff check_f87695877851_16 e c
example : tests check_f87695877851_16 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

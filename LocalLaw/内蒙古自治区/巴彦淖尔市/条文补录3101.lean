import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《巴彦淖尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190957d7f5e10bf
原文节选
第十八条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_d40e41838301_18 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_d40e41838301_18 (e : Evidence) (c : Claim) :
    review check_d40e41838301_18 e c = .supported ↔ supported check_d40e41838301_18 e c :=
  supported_iff check_d40e41838301_18 e c
example : tests check_d40e41838301_18 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《巴彦淖尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190957d7f5e10bf
原文节选
第二十二条（节选）　主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_d40e41838301_22 : Rule := ⟨"主席团常务主席", none, none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_d40e41838301_22 (e : Evidence) (c : Claim) :
    review check_d40e41838301_22 e c = .supported ↔ supported check_d40e41838301_22 e c :=
  supported_iff check_d40e41838301_22 e c
example : tests check_d40e41838301_22 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《巴彦淖尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190957d7f5e10bf
原文节选
第二十四条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_d40e41838301_24 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_d40e41838301_24 (e : Evidence) (c : Claim) :
    review check_d40e41838301_24 e c = .supported ↔ supported check_d40e41838301_24 e c :=
  supported_iff check_d40e41838301_24 e c
example : tests check_d40e41838301_24 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《巴彦淖尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190957d7f5e10bf
原文节选
第四十五条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，常务委员会主任会议可以决定终止审议，
可选决策程序
-/
def check_d40e41838301_45 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，常务委员会主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_d40e41838301_45 (e : Evidence) (c : Claim) :
    review check_d40e41838301_45 e c = .supported ↔ supported check_d40e41838301_45 e c :=
  supported_iff check_d40e41838301_45 e c
example : tests check_d40e41838301_45 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《巴彦淖尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190957d7f5e10bf
原文节选
第四十六条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经常务委员会主任会议决定，可以合并表决，
可选办理方式
-/
def check_d40e41838301_46 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经常务委员会主任会议决定，", some "经常务委员会主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_d40e41838301_46 (e : Evidence) (c : Claim) :
    review check_d40e41838301_46 e c = .supported ↔ supported check_d40e41838301_46 e c :=
  supported_iff check_d40e41838301_46 e c
example : tests check_d40e41838301_46 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《巴彦淖尔市农田灌溉用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf6135634e59
原文节选
第十五条（节选）　市、旗县区人民政府依照国家有关规定推进用水权改革，对符合条件的用水权，可以依法进行有偿转让。
可选办理方式
-/
def check_9230279037de_15 : Rule := ⟨"市、旗县区人民政府依照国家有关规定推进用水权改革，对符合条件的用水权，", none, some "依法", .method, "进行", "有偿转让"⟩
theorem rule_9230279037de_15 (e : Evidence) (c : Claim) :
    review check_9230279037de_15 e c = .supported ↔ supported check_9230279037de_15 e c :=
  supported_iff check_9230279037de_15 e c
example : tests check_9230279037de_15 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

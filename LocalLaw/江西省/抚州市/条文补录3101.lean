import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《抚州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019101b141f95746
原文节选
第四十条（节选）　在不影响消防安全、道路通行的前提下，经业主大会或者其授权的业主委员会决定，可以利用住宅区内业主共有的道路等场地施划停车泊位，
可选办理方式
-/
def check_2b54dc849111_40 : Rule := ⟨"在不影响消防安全、道路通行的前提下，经业主大会或者其授权的业主委员会决定，", none, none, .method, "利用", "住宅区内业主共有的道路等场地施划停车泊位"⟩
theorem rule_2b54dc849111_40 (e : Evidence) (c : Claim) :
    review check_2b54dc849111_40 e c = .supported ↔ supported check_2b54dc849111_40 e c :=
  supported_iff check_2b54dc849111_40 e c
example : tests check_2b54dc849111_40 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《抚州市住宅电梯安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29a412c4748f
原文节选
第十二条（节选）　加装人协商分摊的资金，可以依法使用住房公积金和住宅专项维修资金。
可选办理方式
-/
def check_7de882cb0b8e_12 : Rule := ⟨"加装人协商分摊的资金，", none, some "依法", .method, "使用", "住房公积金和住宅专项维修资金"⟩
theorem rule_7de882cb0b8e_12 (e : Evidence) (c : Claim) :
    review check_7de882cb0b8e_12 e c = .supported ↔ supported check_7de882cb0b8e_12 e c :=
  supported_iff check_7de882cb0b8e_12 e c
example : tests check_7de882cb0b8e_12 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《抚州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d
原文节选
第十八条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_69034bfeb53f_18 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_69034bfeb53f_18 (e : Evidence) (c : Claim) :
    review check_69034bfeb53f_18 e c = .supported ↔ supported check_69034bfeb53f_18 e c :=
  supported_iff check_69034bfeb53f_18 e c
example : tests check_69034bfeb53f_18 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《抚州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d
原文节选
第二十三条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_69034bfeb53f_23 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_69034bfeb53f_23 (e : Evidence) (c : Claim) :
    review check_69034bfeb53f_23 e c = .supported ↔ supported check_69034bfeb53f_23 e c :=
  supported_iff check_69034bfeb53f_23 e c
example : tests check_69034bfeb53f_23 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《抚州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d
原文节选
第二十四条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见作进一步审议，
可选委托、授权及邀请
-/
def check_69034bfeb53f_24 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见作进一步审议"⟩
theorem rule_69034bfeb53f_24 (e : Evidence) (c : Claim) :
    review check_69034bfeb53f_24 e c = .supported ↔ supported check_69034bfeb53f_24 e c :=
  supported_iff check_69034bfeb53f_24 e c
example : tests check_69034bfeb53f_24 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《抚州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebed102b9d
原文节选
第四十一条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_69034bfeb53f_41 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_69034bfeb53f_41 (e : Evidence) (c : Claim) :
    review check_69034bfeb53f_41 e c = .supported ↔ supported check_69034bfeb53f_41 e c :=
  supported_iff check_69034bfeb53f_41 e c
example : tests check_69034bfeb53f_41 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

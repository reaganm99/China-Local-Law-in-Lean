import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《乌海市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909a3e70271834
原文节选
第十三条（节选）　必要时，可以成立起草领导小组。
可选组织及规划
-/
def check_41f2a22450c3_13 : Rule := ⟨"必要时，", some "必要时", none, .organization, "成立", "起草领导小组"⟩
theorem rule_41f2a22450c3_13 (e : Evidence) (c : Claim) :
    review check_41f2a22450c3_13 e c = .supported ↔ supported check_41f2a22450c3_13 e c :=
  supported_iff check_41f2a22450c3_13 e c
example : tests check_41f2a22450c3_13 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《乌海市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909a3e70271834
原文节选
第十八条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_41f2a22450c3_18 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_41f2a22450c3_18 (e : Evidence) (c : Claim) :
    review check_41f2a22450c3_18 e c = .supported ↔ supported check_41f2a22450c3_18 e c :=
  supported_iff check_41f2a22450c3_18 e c
example : tests check_41f2a22450c3_18 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《乌海市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909a3e70271834
原文节选
第二十二条（节选）　主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_41f2a22450c3_22 : Rule := ⟨"主席团常务主席", none, none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_41f2a22450c3_22 (e : Evidence) (c : Claim) :
    review check_41f2a22450c3_22 e c = .supported ↔ supported check_41f2a22450c3_22 e c :=
  supported_iff check_41f2a22450c3_22 e c
example : tests check_41f2a22450c3_22 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《乌海市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909a3e70271834
原文节选
第二十四条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_41f2a22450c3_24 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_41f2a22450c3_24 (e : Evidence) (c : Claim) :
    review check_41f2a22450c3_24 e c = .supported ↔ supported check_41f2a22450c3_24 e c :=
  supported_iff check_41f2a22450c3_24 e c
example : tests check_41f2a22450c3_24 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《乌海市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909a3e70271834
原文节选
第四十五条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，常务委员会主任会议可以决定终止审议，
可选决策程序
-/
def check_41f2a22450c3_45 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，常务委员会主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_41f2a22450c3_45 (e : Evidence) (c : Claim) :
    review check_41f2a22450c3_45 e c = .supported ↔ supported check_41f2a22450c3_45 e c :=
  supported_iff check_41f2a22450c3_45 e c
example : tests check_41f2a22450c3_45 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《乌海市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909a3e70271834
原文节选
第四十六条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经常务委员会主任会议决定，可以合并表决，
可选办理方式
-/
def check_41f2a22450c3_46 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经常务委员会主任会议决定，", some "经常务委员会主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_41f2a22450c3_46 (e : Evidence) (c : Claim) :
    review check_41f2a22450c3_46 e c = .supported ↔ supported check_41f2a22450c3_46 e c :=
  supported_iff check_41f2a22450c3_46 e c
example : tests check_41f2a22450c3_46 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《乌海市促进可降解材料产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45d0bab258a7
原文节选
第十三条（节选）　可降解材料企业在当年提取并实际使用的职工教育经费，可以按照国家有关规定享受税收优惠政策。
可选办理方式
-/
def check_e23b1d2ad508_13 : Rule := ⟨"可降解材料企业在当年提取并实际使用的职工教育经费，", none, some "按照国家有关规定", .method, "享受", "税收优惠政策"⟩
theorem rule_e23b1d2ad508_13 (e : Evidence) (c : Claim) :
    review check_e23b1d2ad508_13 e c = .supported ↔ supported check_e23b1d2ad508_13 e c :=
  supported_iff check_e23b1d2ad508_13 e c
example : tests check_e23b1d2ad508_13 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《乌海市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194009c94800eb5
原文节选
第三十六条（节选）　城市管理综合执法部门根据城市综合管理工作需要，可以采取公开考录或者劳务派遣等形式配置城市管理综合执法协管人员。
可选办理方式
-/
def check_86381279d0c8_36 : Rule := ⟨"城市管理综合执法部门根据城市综合管理工作需要，", none, none, .method, "采取", "公开考录或者劳务派遣等形式配置城市管理综合执法协管人员"⟩
theorem rule_86381279d0c8_36 (e : Evidence) (c : Claim) :
    review check_86381279d0c8_36 e c = .supported ↔ supported check_86381279d0c8_36 e c :=
  supported_iff check_86381279d0c8_36 e c
example : tests check_86381279d0c8_36 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

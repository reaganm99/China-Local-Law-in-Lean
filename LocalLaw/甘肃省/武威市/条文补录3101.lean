import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第十五条（节选）　市人民代表大会专门委员会、市人民代表大会常务委员会工作机构可以组织起草法规草案的有关调研论证活动，
可选组织及规划
-/
def check_2655412843ea_15 : Rule := ⟨"市人民代表大会专门委员会、市人民代表大会常务委员会工作机构", none, none, .organization, "组织", "起草法规草案的有关调研论证活动"⟩
theorem rule_2655412843ea_15 (e : Evidence) (c : Claim) :
    review check_2655412843ea_15 e c = .supported ↔ supported check_2655412843ea_15 e c :=
  supported_iff check_2655412843ea_15 e c
example : tests check_2655412843ea_15 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第二十二条（节选）　专门委员会和常务委员会法制工作机构进行立法调研，可以邀请有关省、市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_2655412843ea_22 : Rule := ⟨"专门委员会和常务委员会法制工作机构进行立法调研，", none, none, .entrust, "邀请", "有关省、市人民代表大会代表参加"⟩
theorem rule_2655412843ea_22 (e : Evidence) (c : Claim) :
    review check_2655412843ea_22 e c = .supported ↔ supported check_2655412843ea_22 e c :=
  supported_iff check_2655412843ea_22 e c
example : tests check_2655412843ea_22 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第二十八条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_2655412843ea_28 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_2655412843ea_28 (e : Evidence) (c : Claim) :
    review check_2655412843ea_28 e c = .supported ↔ supported check_2655412843ea_28 e c :=
  supported_iff check_2655412843ea_28 e c
example : tests check_2655412843ea_28 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第三十条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_2655412843ea_30 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_2655412843ea_30 (e : Evidence) (c : Claim) :
    review check_2655412843ea_30 e c = .supported ↔ supported check_2655412843ea_30 e c :=
  supported_iff check_2655412843ea_30 e c
example : tests check_2655412843ea_30 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《武威市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a501909a4cf2cb2295
原文节选
第五十二条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_2655412843ea_52 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_2655412843ea_52 (e : Evidence) (c : Claim) :
    review check_2655412843ea_52 e c = .supported ↔ supported check_2655412843ea_52 e c :=
  supported_iff check_2655412843ea_52 e c
example : tests check_2655412843ea_52 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《武威市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a066992d3f2947
原文节选
第二十一条（节选）　市人民政府生态环境主管部门及其派出机构和其他负有大气环境保护监督管理职责的部门，可以聘请社会监督员和动员志愿者，
可选委托、授权及邀请
-/
def check_ded606e038a1_21 : Rule := ⟨"市人民政府生态环境主管部门及其派出机构和其他负有大气环境保护监督管理职责的部门，", none, none, .entrust, "聘请", "社会监督员和动员志愿者"⟩
theorem rule_ded606e038a1_21 (e : Evidence) (c : Claim) :
    review check_ded606e038a1_21 e c = .supported ↔ supported check_ded606e038a1_21 e c :=
  supported_iff check_ded606e038a1_21 e c
example : tests check_ded606e038a1_21 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《武威市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905db7809d5399
原文节选
第四条（节选）　既往无献血反应、符合健康检查要求的多次献血者主动要求继续献血的，年龄可以延长至六十周岁。
可选决策程序
-/
def check_cffd34ff9a46_4 : Rule := ⟨"既往无献血反应、符合健康检查要求的多次献血者主动要求继续献血的，年龄", none, none, .decision, "延长", "至六十周岁"⟩
theorem rule_cffd34ff9a46_4 (e : Evidence) (c : Claim) :
    review check_cffd34ff9a46_4 e c = .supported ↔ supported check_cffd34ff9a46_4 e c :=
  supported_iff check_cffd34ff9a46_4 e c
example : tests check_cffd34ff9a46_4 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《武威市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905db7809d5399
原文节选
第十九条（节选）　对捐献全血或者成分血液的献血者可以给予一天的休假。
可选办理方式
-/
def check_cffd34ff9a46_19 : Rule := ⟨"对捐献全血或者成分血液的献血者", none, none, .method, "给予", "一天的休假"⟩
theorem rule_cffd34ff9a46_19 (e : Evidence) (c : Claim) :
    review check_cffd34ff9a46_19 e c = .supported ↔ supported check_cffd34ff9a46_19 e c :=
  supported_iff check_cffd34ff9a46_19 e c
example : tests check_cffd34ff9a46_19 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

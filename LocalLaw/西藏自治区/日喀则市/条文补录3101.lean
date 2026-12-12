import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《日喀则市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cf67cb264bb
原文节选
第十五条（节选）　执法检查组对执法检查中发现的问题，可以提出建议、批评和意见。
可选申请及提议
-/
def check_a497df2b440f_15 : Rule := ⟨"执法检查组对执法检查中发现的问题，", none, none, .request, "提出", "建议、批评和意见"⟩
theorem rule_a497df2b440f_15 (e : Evidence) (c : Claim) :
    review check_a497df2b440f_15 e c = .supported ↔ supported check_a497df2b440f_15 e c :=
  supported_iff check_a497df2b440f_15 e c
example : tests check_a497df2b440f_15 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《日喀则市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cf67cb264bb
原文节选
第十八条（节选）　执法检查涉及专业性较强的检查事项，检查组可以委托有关机构进行社会调查或者检验、检测。
可选委托、授权及邀请
-/
def check_a497df2b440f_18 : Rule := ⟨"执法检查涉及专业性较强的检查事项，检查组", none, none, .entrust, "委托", "有关机构进行社会调查或者检验、检测"⟩
theorem rule_a497df2b440f_18 (e : Evidence) (c : Claim) :
    review check_a497df2b440f_18 e c = .supported ↔ supported check_a497df2b440f_18 e c :=
  supported_iff check_a497df2b440f_18 e c
example : tests check_a497df2b440f_18 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《日喀则市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018904c9477a353f
原文节选
第十条（节选）　遇有特殊情况，经主任会议决定，可以调整列席人员的范围。
可选决策程序
-/
def check_f515d6b96ae2_10 : Rule := ⟨"遇有特殊情况，经主任会议决定，", some "经主任会议决定", none, .decision, "调整", "列席人员的范围"⟩
theorem rule_f515d6b96ae2_10 (e : Evidence) (c : Claim) :
    review check_f515d6b96ae2_10 e c = .supported ↔ supported check_f515d6b96ae2_10 e c :=
  supported_iff check_f515d6b96ae2_10 e c
example : tests check_f515d6b96ae2_10 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《日喀则市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018904c9477a353f
原文节选
第十一条（节选）　主任会议认为必要时，可以邀请公民或者社会组织代表旁听常务委员会全体会议。
可选委托、授权及邀请
-/
def check_f515d6b96ae2_11 : Rule := ⟨"主任会议认为必要时，", none, none, .entrust, "邀请", "公民或者社会组织代表旁听常务委员会全体会议"⟩
theorem rule_f515d6b96ae2_11 (e : Evidence) (c : Claim) :
    review check_f515d6b96ae2_11 e c = .supported ↔ supported check_f515d6b96ae2_11 e c :=
  supported_iff check_f515d6b96ae2_11 e c
example : tests check_f515d6b96ae2_11 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《日喀则市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018904c9477a353f
原文节选
第十二条（节选）　常务委员会会议期间，常务委员会主任或者副主任可以召集列席会议的市人民代表大会代表、县（区）人民代表大会常务委员会负责人、乡（镇）人大主席、街道办事处人大工委负责人进行座谈。
可选议事与提交程序
-/
def check_f515d6b96ae2_12 : Rule := ⟨"常务委员会会议期间，常务委员会主任或者副主任", none, none, .convene, "召集", "列席会议的市人民代表大会代表、县（区）人民代表大会常务委员会负责人、乡（镇）人大主席、街道办事处人大工委负责人进行座谈"⟩
theorem rule_f515d6b96ae2_12 (e : Evidence) (c : Claim) :
    review check_f515d6b96ae2_12 e c = .supported ↔ supported check_f515d6b96ae2_12 e c :=
  supported_iff check_f515d6b96ae2_12 e c
example : tests check_f515d6b96ae2_12 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《日喀则市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018904c9477a353f
原文节选
第三十六条（节选）　常务委员会会议对审议的议案，可以作出决议、决定。
可选决策程序
-/
def check_f515d6b96ae2_36 : Rule := ⟨"常务委员会会议对审议的议案，", none, none, .decision, "作出", "决议、决定"⟩
theorem rule_f515d6b96ae2_36 (e : Evidence) (c : Claim) :
    review check_f515d6b96ae2_36 e c = .supported ↔ supported check_f515d6b96ae2_36 e c :=
  supported_iff check_f515d6b96ae2_36 e c
example : tests check_f515d6b96ae2_36 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文节选
第二十五条（节选）　专门委员会审议的时候，可以邀请提案人列席会议、发表意见。
可选委托、授权及邀请
-/
def check_64f67de40245_25 : Rule := ⟨"专门委员会审议的时候，", none, none, .entrust, "邀请", "提案人列席会议、发表意见"⟩
theorem rule_64f67de40245_25 (e : Evidence) (c : Claim) :
    review check_64f67de40245_25 e c = .supported ↔ supported check_64f67de40245_25 e c :=
  supported_iff check_64f67de40245_25 e c
example : tests check_64f67de40245_25 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《日喀则市犬只管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a679092d0b31
原文节选
第十三条（节选）　各级人民政府及其相关部门可以采取奖励措施，
可选办理方式
-/
def check_9595ac088bfd_13 : Rule := ⟨"各级人民政府及其相关部门", none, none, .method, "采取", "奖励措施"⟩
theorem rule_9595ac088bfd_13 (e : Evidence) (c : Claim) :
    review check_9595ac088bfd_13 e c = .supported ↔ supported check_9595ac088bfd_13 e c :=
  supported_iff check_9595ac088bfd_13 e c
example : tests check_9595ac088bfd_13 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《日喀则市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765b781060f2e
原文节选
第十七条（节选）　根据非物质文化遗产项目的特点和现状，可以采取抢救性保护、记忆性保护、传承性保护、生产性保护和区域性整体保护等方法实行分类保护。
可选办理方式
-/
def check_42c965811658_17 : Rule := ⟨"根据非物质文化遗产项目的特点和现状，", none, none, .method, "采取", "抢救性保护、记忆性保护、传承性保护、生产性保护和区域性整体保护等方法实行分类保护"⟩
theorem rule_42c965811658_17 (e : Evidence) (c : Claim) :
    review check_42c965811658_17 e c = .supported ↔ supported check_42c965811658_17 e c :=
  supported_iff check_42c965811658_17 e c
example : tests check_42c965811658_17 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《双鸭山市中心城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f40449f22a38
原文节选
第十二条（节选）　人行道上未施划停车泊位的路段可以通过安装道钉、隔离栏等方式防止车辆进入。
可选办理方式
-/
def check_f8e95ad0b481_12 : Rule := ⟨"人行道上未施划停车泊位的路段", none, none, .method, "通过", "安装道钉、隔离栏等方式防止车辆进入"⟩
theorem rule_f8e95ad0b481_12 (e : Evidence) (c : Claim) :
    review check_f8e95ad0b481_12 e c = .supported ↔ supported check_f8e95ad0b481_12 e c :=
  supported_iff check_f8e95ad0b481_12 e c
example : tests check_f8e95ad0b481_12 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《双鸭山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d
原文节选
第二十五条（节选）　起草地方性法规草案，可以根据需要征求基层立法联系点、立法咨询专家、民主党派、工商联、人民团体、社会组织、政协委员和无党派人士的意见。
可选办理方式
-/
def check_51f6c3c38542_25 : Rule := ⟨"起草地方性法规草案，", none, some "根据需要", .method, "征求", "基层立法联系点、立法咨询专家、民主党派、工商联、人民团体、社会组织、政协委员和无党派人士的意见"⟩
theorem rule_51f6c3c38542_25 (e : Evidence) (c : Claim) :
    review check_51f6c3c38542_25 e c = .supported ↔ supported check_51f6c3c38542_25 e c :=
  supported_iff check_51f6c3c38542_25 e c
example : tests check_51f6c3c38542_25 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《双鸭山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d
原文节选
第二十八条（节选）　市人民代表大会各专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_51f6c3c38542_28 : Rule := ⟨"市人民代表大会各专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_51f6c3c38542_28 (e : Evidence) (c : Claim) :
    review check_51f6c3c38542_28 e c = .supported ↔ supported check_51f6c3c38542_28 e c :=
  supported_iff check_51f6c3c38542_28 e c
example : tests check_51f6c3c38542_28 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《双鸭山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d
原文节选
第三十三条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_51f6c3c38542_33 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_51f6c3c38542_33 (e : Evidence) (c : Claim) :
    review check_51f6c3c38542_33 e c = .supported ↔ supported check_51f6c3c38542_33 e c :=
  supported_iff check_51f6c3c38542_33 e c
example : tests check_51f6c3c38542_33 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《双鸭山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d
原文节选
第三十四条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_51f6c3c38542_34 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_51f6c3c38542_34 (e : Evidence) (c : Claim) :
    review check_51f6c3c38542_34 e c = .supported ↔ supported check_51f6c3c38542_34 e c :=
  supported_iff check_51f6c3c38542_34 e c
example : tests check_51f6c3c38542_34 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《双鸭山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d
原文节选
第三十七条（节选）　如果主任会议认为地方性法规案有重大问题需要进一步研究，可以建议提案人修改完善后再向常务委员会提出。
可选申请及提议
-/
def check_51f6c3c38542_37 : Rule := ⟨"如果主任会议认为地方性法规案有重大问题需要进一步研究，", none, none, .request, "建议", "提案人修改完善后再向常务委员会提出"⟩
theorem rule_51f6c3c38542_37 (e : Evidence) (c : Claim) :
    review check_51f6c3c38542_37 e c = .supported ↔ supported check_51f6c3c38542_37 e c :=
  supported_iff check_51f6c3c38542_37 e c
example : tests check_51f6c3c38542_37 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《双鸭山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d
原文节选
第五十三条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出修正案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_51f6c3c38542_53 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出修正案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_51f6c3c38542_53 (e : Evidence) (c : Claim) :
    review check_51f6c3c38542_53 e c = .supported ↔ supported check_51f6c3c38542_53 e c :=
  supported_iff check_51f6c3c38542_53 e c
example : tests check_51f6c3c38542_53 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《双鸭山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d
原文节选
第五十四条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规案的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不交付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_51f6c3c38542_54 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规案的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不交付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_51f6c3c38542_54 (e : Evidence) (c : Claim) :
    review check_51f6c3c38542_54 e c = .supported ↔ supported check_51f6c3c38542_54 e c :=
  supported_iff check_51f6c3c38542_54 e c
example : tests check_51f6c3c38542_54 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《双鸭山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017be2cf84613831
原文节选
第二十六条（节选）　业主大会可以选聘物业服务人为本物业管理区域提供物业服务，
可选委托、授权及邀请
-/
def check_a18a1f7e6601_26 : Rule := ⟨"业主大会", none, none, .entrust, "选聘", "物业服务人为本物业管理区域提供物业服务"⟩
theorem rule_a18a1f7e6601_26 (e : Evidence) (c : Claim) :
    review check_a18a1f7e6601_26 e c = .supported ↔ supported check_a18a1f7e6601_26 e c :=
  supported_iff check_a18a1f7e6601_26 e c
example : tests check_a18a1f7e6601_26 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

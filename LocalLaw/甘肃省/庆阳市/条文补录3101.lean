import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文节选
第十四条（节选）　市人民代表大会各专门委员会、市人民代表大会常务委员会各工作机构可以组织法规草案起草的有关调研论证活动，
可选组织及规划
-/
def check_ccda66aa0b63_14 : Rule := ⟨"市人民代表大会各专门委员会、市人民代表大会常务委员会各工作机构", none, none, .organization, "组织", "法规草案起草的有关调研论证活动"⟩
theorem rule_ccda66aa0b63_14 (e : Evidence) (c : Claim) :
    review check_ccda66aa0b63_14 e c = .supported ↔ supported check_ccda66aa0b63_14 e c :=
  supported_iff check_ccda66aa0b63_14 e c
example : tests check_ccda66aa0b63_14 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文节选
第十七条（节选）　开展立法调研，可以邀请有关省和市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_ccda66aa0b63_17 : Rule := ⟨"开展立法调研，", none, none, .entrust, "邀请", "有关省和市人民代表大会代表参加"⟩
theorem rule_ccda66aa0b63_17 (e : Evidence) (c : Claim) :
    review check_ccda66aa0b63_17 e c = .supported ↔ supported check_ccda66aa0b63_17 e c :=
  supported_iff check_ccda66aa0b63_17 e c
example : tests check_ccda66aa0b63_17 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文节选
第二十三条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_ccda66aa0b63_23 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_ccda66aa0b63_23 (e : Evidence) (c : Claim) :
    review check_ccda66aa0b63_23 e c = .supported ↔ supported check_ccda66aa0b63_23 e c :=
  supported_iff check_ccda66aa0b63_23 e c
example : tests check_ccda66aa0b63_23 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文节选
第二十五条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权市人民代表大会常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_ccda66aa0b63_25 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "市人民代表大会常务委员会根据代表的意见进一步审议"⟩
theorem rule_ccda66aa0b63_25 (e : Evidence) (c : Claim) :
    review check_ccda66aa0b63_25 e c = .supported ↔ supported check_ccda66aa0b63_25 e c :=
  supported_iff check_ccda66aa0b63_25 e c
example : tests check_ccda66aa0b63_25 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文节选
第三十二条（节选）　常务委员会会议审议法规案时，根据需要，可以召开联组会议或者全体会议进行审议，
可选议事与提交程序
-/
def check_ccda66aa0b63_32 : Rule := ⟨"常务委员会会议审议法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议进行审议"⟩
theorem rule_ccda66aa0b63_32 (e : Evidence) (c : Claim) :
    review check_ccda66aa0b63_32 e c = .supported ↔ supported check_ccda66aa0b63_32 e c :=
  supported_iff check_ccda66aa0b63_32 e c
example : tests check_ccda66aa0b63_32 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《庆阳市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bbd9aa1069d8
原文节选
第四十五条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经市人民代表大会常务委员会主任会议决定，可以合并表决，
可选办理方式
-/
def check_ccda66aa0b63_45 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经市人民代表大会常务委员会主任会议决定，", some "经市人民代表大会常务委员会主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_ccda66aa0b63_45 (e : Evidence) (c : Claim) :
    review check_ccda66aa0b63_45 e c = .supported ↔ supported check_ccda66aa0b63_45 e c :=
  supported_iff check_ccda66aa0b63_45 e c
example : tests check_ccda66aa0b63_45 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《庆阳市机动车停车设施规划建设和停放管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a193913751907
原文节选
第二十六条（节选）　住宅小区在居民委员会、村民委员会的指导和协助下，可以成立停车自治组织，
可选组织及规划
-/
def check_75c11ec3df8f_26 : Rule := ⟨"住宅小区在居民委员会、村民委员会的指导和协助下，", none, none, .organization, "成立", "停车自治组织"⟩
theorem rule_75c11ec3df8f_26 (e : Evidence) (c : Claim) :
    review check_75c11ec3df8f_26 e c = .supported ↔ supported check_75c11ec3df8f_26 e c :=
  supported_iff check_75c11ec3df8f_26 e c
example : tests check_75c11ec3df8f_26 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

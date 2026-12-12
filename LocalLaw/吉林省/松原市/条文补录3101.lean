import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《松原市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163713dc6794566
原文节选
第十七条（节选）　专门委员会和常务委员会法制工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_d308f6e77b95_17 : Rule := ⟨"专门委员会和常务委员会法制工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_d308f6e77b95_17 (e : Evidence) (c : Claim) :
    review check_d308f6e77b95_17 e c = .supported ↔ supported check_d308f6e77b95_17 e c :=
  supported_iff check_d308f6e77b95_17 e c
example : tests check_d308f6e77b95_17 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《松原市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163713dc6794566
原文节选
第三十八条（节选）　单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，可以决定将法规草案表决稿交付表决，
可选决策程序
-/
def check_d308f6e77b95_38 : Rule := ⟨"单独表决的条款经常务委员会会议表决后，主任会议根据单独表决的情况，", none, none, .decision, "决定", "将法规草案表决稿交付表决"⟩
theorem rule_d308f6e77b95_38 (e : Evidence) (c : Claim) :
    review check_d308f6e77b95_38 e c = .supported ↔ supported check_d308f6e77b95_38 e c :=
  supported_iff check_d308f6e77b95_38 e c
example : tests check_d308f6e77b95_38 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《松原市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163713dc6794566
原文节选
第三十九条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_d308f6e77b95_39 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_d308f6e77b95_39 (e : Evidence) (c : Claim) :
    review check_d308f6e77b95_39 e c = .supported ↔ supported check_d308f6e77b95_39 e c :=
  supported_iff check_d308f6e77b95_39 e c
example : tests check_d308f6e77b95_39 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《松原市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adafbdc504b3
原文节选
第二十九条（节选）　热用户可以申请停止或者恢复用热。
可选申请及提议
-/
def check_940757cafb8c_29 : Rule := ⟨"热用户", none, none, .request, "申请", "停止或者恢复用热"⟩
theorem rule_940757cafb8c_29 (e : Evidence) (c : Claim) :
    review check_940757cafb8c_29 e c = .supported ↔ supported check_940757cafb8c_29 e c :=
  supported_iff check_940757cafb8c_29 e c
example : tests check_940757cafb8c_29 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

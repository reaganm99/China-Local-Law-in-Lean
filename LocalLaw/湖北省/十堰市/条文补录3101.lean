import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《十堰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a76044bc3
原文节选
第十八条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长或者代表团推选的代表的会议，
可选议事与提交程序
-/
def check_e85621a53e60_18 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长或者代表团推选的代表的会议"⟩
theorem rule_e85621a53e60_18 (e : Evidence) (c : Claim) :
    review check_e85621a53e60_18 e c = .supported ↔ supported check_e85621a53e60_18 e c :=
  supported_iff check_e85621a53e60_18 e c
example : tests check_e85621a53e60_18 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《十堰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a76044bc3
原文节选
第二十条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_e85621a53e60_20 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_e85621a53e60_20 (e : Evidence) (c : Claim) :
    review check_e85621a53e60_20 e c = .supported ↔ supported check_e85621a53e60_20 e c :=
  supported_iff check_e85621a53e60_20 e c
example : tests check_e85621a53e60_20 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《十堰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a76044bc3
原文节选
第三十八条（节选）　拟提请常务委员会会议表决的法规案，常务委员会工作机构可以组织对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
可选组织及规划
-/
def check_e85621a53e60_38 : Rule := ⟨"拟提请常务委员会会议表决的法规案，常务委员会工作机构", none, none, .organization, "组织", "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_e85621a53e60_38 (e : Evidence) (c : Claim) :
    review check_e85621a53e60_38 e c = .supported ↔ supported check_e85621a53e60_38 e c :=
  supported_iff check_e85621a53e60_38 e c
example : tests check_e85621a53e60_38 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《十堰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a76044bc3
原文节选
第四十一条（节选）　法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将意见分歧较大的重要条款提请常务委员会会议单独表决；
可选决策程序
-/
def check_e85621a53e60_41 : Rule := ⟨"法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_e85621a53e60_41 (e : Evidence) (c : Claim) :
    review check_e85621a53e60_41 e c = .supported ↔ supported check_e85621a53e60_41 e c :=
  supported_iff check_e85621a53e60_41 e c
example : tests check_e85621a53e60_41 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《十堰市农业面源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35181d6591
原文节选
第十七条（节选）　畜禽养殖专业户、养殖散户自行建设综合利用和无害化处理设施，采取措施减少污染物排放的，可以依照《畜禽规模养殖污染防治条例》的规定享受税收、用电以及生态环境保护资金支持等相关激励和扶持政策。
可选办理方式
-/
def check_2fa121d39c19_17 : Rule := ⟨"畜禽养殖专业户、养殖散户自行建设综合利用和无害化处理设施，采取措施减少污染物排放的，", none, some "依照《畜禽规模养殖污染防治条例》的规定", .method, "享受", "税收、用电以及生态环境保护资金支持等相关激励和扶持政策"⟩
theorem rule_2fa121d39c19_17 (e : Evidence) (c : Claim) :
    review check_2fa121d39c19_17 e c = .supported ↔ supported check_2fa121d39c19_17 e c :=
  supported_iff check_2fa121d39c19_17 e c
example : tests check_2fa121d39c19_17 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

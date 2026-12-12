import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《襄阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a858a4bcd
原文节选
第十八条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长或者代表团推选的代表的会议，
可选议事与提交程序
-/
def check_4fa823215d34_18 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长或者代表团推选的代表的会议"⟩
theorem rule_4fa823215d34_18 (e : Evidence) (c : Claim) :
    review check_4fa823215d34_18 e c = .supported ↔ supported check_4fa823215d34_18 e c :=
  supported_iff check_4fa823215d34_18 e c
example : tests check_4fa823215d34_18 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《襄阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a858a4bcd
原文节选
第二十条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_4fa823215d34_20 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_4fa823215d34_20 (e : Evidence) (c : Claim) :
    review check_4fa823215d34_20 e c = .supported ↔ supported check_4fa823215d34_20 e c :=
  supported_iff check_4fa823215d34_20 e c
example : tests check_4fa823215d34_20 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《襄阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a858a4bcd
原文节选
第三十八条（节选）　拟提请常务委员会会议表决的法规案，常务委员会工作机构可以组织对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
可选组织及规划
-/
def check_4fa823215d34_38 : Rule := ⟨"拟提请常务委员会会议表决的法规案，常务委员会工作机构", none, none, .organization, "组织", "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_4fa823215d34_38 (e : Evidence) (c : Claim) :
    review check_4fa823215d34_38 e c = .supported ↔ supported check_4fa823215d34_38 e c :=
  supported_iff check_4fa823215d34_38 e c
example : tests check_4fa823215d34_38 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《襄阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a858a4bcd
原文节选
第四十一条（节选）　法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将意见分歧较大的重要条款提请常务委员会会议单独表决；
可选决策程序
-/
def check_4fa823215d34_41 : Rule := ⟨"法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_4fa823215d34_41 (e : Evidence) (c : Claim) :
    review check_4fa823215d34_41 e c = .supported ↔ supported check_4fa823215d34_41 e c :=
  supported_iff check_4fa823215d34_41 e c
example : tests check_4fa823215d34_41 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《襄阳市古山寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf73440cf2d51
原文节选
第十五条（节选）　乡镇人民政府、街道办事处为辖区内古山寨保护管理责任人，可以聘请保护员开展古山寨巡查、看护等工作，
可选委托、授权及邀请
-/
def check_16098b8f2cf0_15 : Rule := ⟨"乡镇人民政府、街道办事处为辖区内古山寨保护管理责任人，", none, none, .entrust, "聘请", "保护员开展古山寨巡查、看护等工作"⟩
theorem rule_16098b8f2cf0_15 (e : Evidence) (c : Claim) :
    review check_16098b8f2cf0_15 e c = .supported ↔ supported check_16098b8f2cf0_15 e c :=
  supported_iff check_16098b8f2cf0_15 e c
example : tests check_16098b8f2cf0_15 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《襄阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3aab785ad7
原文节选
第三十三条（节选）　市、县（市、区）人民政府及有关部门和单位，可以依法通过购买服务等方式招募社会监督员、文明引导员，
可选办理方式
-/
def check_67eb48eeb82e_33 : Rule := ⟨"市、县（市、区）人民政府及有关部门和单位，", none, some "依法", .method, "通过", "购买服务等方式招募社会监督员、文明引导员"⟩
theorem rule_67eb48eeb82e_33 (e : Evidence) (c : Claim) :
    review check_67eb48eeb82e_33 e c = .supported ↔ supported check_67eb48eeb82e_33 e c :=
  supported_iff check_67eb48eeb82e_33 e c
example : tests check_67eb48eeb82e_33 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第二十七条（节选）　市人民代表大会各专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_90be3d8a3bbb_27 : Rule := ⟨"市人民代表大会各专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_90be3d8a3bbb_27 (e : Evidence) (c : Claim) :
    review check_90be3d8a3bbb_27 e c = .supported ↔ supported check_90be3d8a3bbb_27 e c :=
  supported_iff check_90be3d8a3bbb_27 e c
example : tests check_90be3d8a3bbb_27 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第三十二条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_90be3d8a3bbb_32 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_90be3d8a3bbb_32 (e : Evidence) (c : Claim) :
    review check_90be3d8a3bbb_32 e c = .supported ↔ supported check_90be3d8a3bbb_32 e c :=
  supported_iff check_90be3d8a3bbb_32 e c
example : tests check_90be3d8a3bbb_32 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第三十三条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_90be3d8a3bbb_33 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_90be3d8a3bbb_33 (e : Evidence) (c : Claim) :
    review check_90be3d8a3bbb_33 e c = .supported ↔ supported check_90be3d8a3bbb_33 e c :=
  supported_iff check_90be3d8a3bbb_33 e c
example : tests check_90be3d8a3bbb_33 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《佳木斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a34a240c497d
原文节选
第五十一条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出修正案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_90be3d8a3bbb_51 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出修正案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_90be3d8a3bbb_51 (e : Evidence) (c : Claim) :
    review check_90be3d8a3bbb_51 e c = .supported ↔ supported check_90be3d8a3bbb_51 e c :=
  supported_iff check_90be3d8a3bbb_51 e c
example : tests check_90be3d8a3bbb_51 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文节选
第十七条（节选）　划分为一个物业管理区域的分期开发建设项目，先期开发部分符合条件的，可以成立业主大会，
可选组织及规划
-/
def check_1e496df3e292_17 : Rule := ⟨"划分为一个物业管理区域的分期开发建设项目，先期开发部分符合条件的，", none, none, .organization, "成立", "业主大会"⟩
theorem rule_1e496df3e292_17 (e : Evidence) (c : Claim) :
    review check_1e496df3e292_17 e c = .supported ↔ supported check_1e496df3e292_17 e c :=
  supported_iff check_1e496df3e292_17 e c
example : tests check_1e496df3e292_17 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《佳木斯市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b93f8dc40c2f
原文节选
第六十条（节选）　改造老旧小区时，经有利害关系的业主同意，并按照法定程序批准，可以建设物业管理用房和停车场等经营设施。
可选组织及规划
-/
def check_1e496df3e292_60 : Rule := ⟨"改造老旧小区时，经有利害关系的业主同意，并按照法定程序批准，", some "经有利害关系的业主同意", none, .organization, "建设", "物业管理用房和停车场等经营设施"⟩
theorem rule_1e496df3e292_60 (e : Evidence) (c : Claim) :
    review check_1e496df3e292_60 e c = .supported ↔ supported check_1e496df3e292_60 e c :=
  supported_iff check_1e496df3e292_60 e c
example : tests check_1e496df3e292_60 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

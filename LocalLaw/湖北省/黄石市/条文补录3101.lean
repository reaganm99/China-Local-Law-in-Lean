import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《黄石市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384
原文节选
第二十二条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长或者代表团推选的代表的会议，
可选议事与提交程序
-/
def check_f063caa8ad81_22 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长或者代表团推选的代表的会议"⟩
theorem rule_f063caa8ad81_22 (e : Evidence) (c : Claim) :
    review check_f063caa8ad81_22 e c = .supported ↔ supported check_f063caa8ad81_22 e c :=
  supported_iff check_f063caa8ad81_22 e c
example : tests check_f063caa8ad81_22 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黄石市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384
原文节选
第二十四条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_f063caa8ad81_24 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_f063caa8ad81_24 (e : Evidence) (c : Claim) :
    review check_f063caa8ad81_24 e c = .supported ↔ supported check_f063caa8ad81_24 e c :=
  supported_iff check_f063caa8ad81_24 e c
example : tests check_f063caa8ad81_24 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黄石市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384
原文节选
第四十条（节选）　法规案经常务委员会会议第三次审议后，仍有重大问题需要进一步研究的，主任会议可以决定暂不付表决，
可选决策程序
-/
def check_f063caa8ad81_40 : Rule := ⟨"法规案经常务委员会会议第三次审议后，仍有重大问题需要进一步研究的，主任会议", none, none, .decision, "决定", "暂不付表决"⟩
theorem rule_f063caa8ad81_40 (e : Evidence) (c : Claim) :
    review check_f063caa8ad81_40 e c = .supported ↔ supported check_f063caa8ad81_40 e c :=
  supported_iff check_f063caa8ad81_40 e c
example : tests check_f063caa8ad81_40 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黄石市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384
原文节选
第四十五条（节选）　法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将意见分歧较大的重要条款提请常务委员会会议单独表决；
可选决策程序
-/
def check_f063caa8ad81_45 : Rule := ⟨"法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_f063caa8ad81_45 (e : Evidence) (c : Claim) :
    review check_f063caa8ad81_45 e c = .supported ↔ supported check_f063caa8ad81_45 e c :=
  supported_iff check_f063caa8ad81_45 e c
example : tests check_f063caa8ad81_45 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黄石市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04646a03d2384
原文节选
第四十六条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_f063caa8ad81_46 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_f063caa8ad81_46 (e : Evidence) (c : Claim) :
    review check_f063caa8ad81_46 e c = .supported ↔ supported check_f063caa8ad81_46 e c :=
  supported_iff check_f063caa8ad81_46 e c
example : tests check_f063caa8ad81_46 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黄石市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019936aed1467acd
原文节选
第十二条（节选）　公共交通设施用地的地上、地下空间，在符合规划且不影响公共交通功能和规模的前提下，可以按照国家有关规定实施综合开发，
可选办理方式
-/
def check_80299e21f8eb_12 : Rule := ⟨"公共交通设施用地的地上、地下空间，在符合规划且不影响公共交通功能和规模的前提下，", none, some "按照国家有关规定", .method, "实施", "综合开发"⟩
theorem rule_80299e21f8eb_12 (e : Evidence) (c : Claim) :
    review check_80299e21f8eb_12 e c = .supported ↔ supported check_80299e21f8eb_12 e c :=
  supported_iff check_80299e21f8eb_12 e c
example : tests check_80299e21f8eb_12 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黄石市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0464666ca2374
原文节选
第三十二条（节选）　符合规定的，对危险房屋可以采取重建的方式进行解危，
可选办理方式
-/
def check_706422380809_32 : Rule := ⟨"符合规定的，对危险房屋", none, none, .method, "采取", "重建的方式进行解危"⟩
theorem rule_706422380809_32 (e : Evidence) (c : Claim) :
    review check_706422380809_32 e c = .supported ↔ supported check_706422380809_32 e c :=
  supported_iff check_706422380809_32 e c
example : tests check_706422380809_32 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黄石市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04646fb5b671f
原文节选
第二十三条（节选）　鼓励开展扶贫、济困、助残、助学、医疗救助等慈善公益活动，依法保护慈善公益活动参与人员的合法权益，当其本人或者家庭遇到困难时，慈善组织可以优先给予帮助。
可选办理方式
-/
def check_c5c7a528b6c9_23 : Rule := ⟨"鼓励开展扶贫、济困、助残、助学、医疗救助等慈善公益活动，依法保护慈善公益活动参与人员的合法权益，当其本人或者家庭遇到困难时，慈善组织", none, some "优先", .method, "给予", "帮助"⟩
theorem rule_c5c7a528b6c9_23 (e : Evidence) (c : Claim) :
    review check_c5c7a528b6c9_23 e c = .supported ↔ supported check_c5c7a528b6c9_23 e c :=
  supported_iff check_c5c7a528b6c9_23 e c
example : tests check_c5c7a528b6c9_23 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黄石市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf7367fb813c0
原文节选
第十一条（节选）　加装人协商分摊的资金，可以使用符合规定的住房公积金、住宅专项维修资金。
可选办理方式
-/
def check_5f2d3d3fe0f5_11 : Rule := ⟨"加装人协商分摊的资金，", none, none, .method, "使用", "符合规定的住房公积金、住宅专项维修资金"⟩
theorem rule_5f2d3d3fe0f5_11 (e : Evidence) (c : Claim) :
    review check_5f2d3d3fe0f5_11 e c = .supported ↔ supported check_5f2d3d3fe0f5_11 e c :=
  supported_iff check_5f2d3d3fe0f5_11 e c
example : tests check_5f2d3d3fe0f5_11 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《黄石市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095832af01e5f
原文节选
第八条（节选）　市、县（市、区）人民政府对在海绵城市建设管理工作中作出突出贡献的单位或者个人，可以按照国家和省有关规定给予奖励。
可选办理方式
-/
def check_1dc2b558c1ff_8 : Rule := ⟨"市、县（市、区）人民政府对在海绵城市建设管理工作中作出突出贡献的单位或者个人，", none, some "按照国家和省有关规定", .method, "给予", "奖励"⟩
theorem rule_1dc2b558c1ff_8 (e : Evidence) (c : Claim) :
    review check_1dc2b558c1ff_8 e c = .supported ↔ supported check_1dc2b558c1ff_8 e c :=
  supported_iff check_1dc2b558c1ff_8 e c
example : tests check_1dc2b558c1ff_8 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《晋城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ad6086dc7
原文节选
第十七条（节选）　新建公共交通设施用地的地上地下空间，可以按照市场化原则实施土地综合开发利用；
可选办理方式
-/
def check_efc1c5e5ae5d_17 : Rule := ⟨"新建公共交通设施用地的地上地下空间，", none, some "按照市场化原则", .method, "实施", "土地综合开发利用"⟩
theorem rule_efc1c5e5ae5d_17 (e : Evidence) (c : Claim) :
    review check_efc1c5e5ae5d_17 e c = .supported ↔ supported check_efc1c5e5ae5d_17 e c :=
  supported_iff check_efc1c5e5ae5d_17 e c
example : tests check_efc1c5e5ae5d_17 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第三十四条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_a4984693d1e8_34 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_a4984693d1e8_34 (e : Evidence) (c : Claim) :
    review check_a4984693d1e8_34 e c = .supported ↔ supported check_a4984693d1e8_34 e c :=
  supported_iff check_a4984693d1e8_34 e c
example : tests check_a4984693d1e8_34 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第四十二条（节选）　专门委员会审议或者常务委员会工作机构研究时，可以邀请其他有关专门委员会的成员、常务委员会有关工作机构的负责人列席会议，
可选委托、授权及邀请
-/
def check_a4984693d1e8_42 : Rule := ⟨"专门委员会审议或者常务委员会工作机构研究时，", none, none, .entrust, "邀请", "其他有关专门委员会的成员、常务委员会有关工作机构的负责人列席会议"⟩
theorem rule_a4984693d1e8_42 (e : Evidence) (c : Claim) :
    review check_a4984693d1e8_42 e c = .supported ↔ supported check_a4984693d1e8_42 e c :=
  supported_iff check_a4984693d1e8_42 e c
example : tests check_a4984693d1e8_42 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第五十一条（节选）　常务委员会在审议法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_a4984693d1e8_51 : Rule := ⟨"常务委员会在审议法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_a4984693d1e8_51 (e : Evidence) (c : Claim) :
    review check_a4984693d1e8_51 e c = .supported ↔ supported check_a4984693d1e8_51 e c :=
  supported_iff check_a4984693d1e8_51 e c
example : tests check_a4984693d1e8_51 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第五十八条（节选）　列入常务委员会会议审议的法规案，因各方面意见分歧较大搁置满两年的，或者因暂不交付表决经过两年没有再次列入常务委员会会议议程的，主任会议可以决定终止审议，
可选决策程序
-/
def check_a4984693d1e8_58 : Rule := ⟨"列入常务委员会会议审议的法规案，因各方面意见分歧较大搁置满两年的，或者因暂不交付表决经过两年没有再次列入常务委员会会议议程的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_a4984693d1e8_58 (e : Evidence) (c : Claim) :
    review check_a4984693d1e8_58 e c = .supported ↔ supported check_a4984693d1e8_58 e c :=
  supported_iff check_a4984693d1e8_58 e c
example : tests check_a4984693d1e8_58 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《晋城市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191a24e619107c6
原文节选
第六十一条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出修正案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_a4984693d1e8_61 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出修正案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_a4984693d1e8_61 (e : Evidence) (c : Claim) :
    review check_a4984693d1e8_61 e c = .supported ↔ supported check_a4984693d1e8_61 e c :=
  supported_iff check_a4984693d1e8_61 e c
example : tests check_a4984693d1e8_61 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

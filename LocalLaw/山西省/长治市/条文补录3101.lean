import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文节选
第二十七条（节选）　专门委员会审议或者常务委员会工作机构研究时，可以邀请其他有关专门委员会的成员、常务委员会有关工作机构的负责人列席会议，
可选委托、授权及邀请
-/
def check_ff67299ea24b_27 : Rule := ⟨"专门委员会审议或者常务委员会工作机构研究时，", none, none, .entrust, "邀请", "其他有关专门委员会的成员、常务委员会有关工作机构的负责人列席会议"⟩
theorem rule_ff67299ea24b_27 (e : Evidence) (c : Claim) :
    review check_ff67299ea24b_27 e c = .supported ↔ supported check_ff67299ea24b_27 e c :=
  supported_iff check_ff67299ea24b_27 e c
example : tests check_ff67299ea24b_27 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《长治市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a83aae2d3724f
原文节选
第四十二条（节选）　法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选决策程序
-/
def check_ff67299ea24b_42 : Rule := ⟨"法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_ff67299ea24b_42 (e : Evidence) (c : Claim) :
    review check_ff67299ea24b_42 e c = .supported ↔ supported check_ff67299ea24b_42 e c :=
  supported_iff check_ff67299ea24b_42 e c
example : tests check_ff67299ea24b_42 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《长治市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aa3fcc9f7339e
原文节选
第五十五条（节选）　对不文明行为引起的纠纷，乡（镇）人民政府、街道办事处或者人民调解委员会可以依法进行调解。
可选办理方式
-/
def check_44829883b391_55 : Rule := ⟨"对不文明行为引起的纠纷，乡（镇）人民政府、街道办事处或者人民调解委员会", none, some "依法", .method, "进行", "调解"⟩
theorem rule_44829883b391_55 (e : Evidence) (c : Claim) :
    review check_44829883b391_55 e c = .supported ↔ supported check_44829883b391_55 e c :=
  supported_iff check_44829883b391_55 e c
example : tests check_44829883b391_55 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《长治市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f53b930c21dce
原文节选
第四十八条（节选）　市人民政府可以根据本条例规定制定实施细则。
可选组织及规划
-/
def check_f3ddab4cf500_48 : Rule := ⟨"市人民政府", none, some "根据本条例规定", .organization, "制定", "实施细则"⟩
theorem rule_f3ddab4cf500_48 (e : Evidence) (c : Claim) :
    review check_f3ddab4cf500_48 e c = .supported ↔ supported check_f3ddab4cf500_48 e c :=
  supported_iff check_f3ddab4cf500_48 e c
example : tests check_f3ddab4cf500_48 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《长治市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd4eb066547d9
原文节选
第十三条（节选）　必要时，主管机构可以组织协调有关部门进行调查核实，
可选组织及规划
-/
def check_510a1c28f8af_13 : Rule := ⟨"必要时，主管机构", some "必要时", none, .organization, "组织", "协调有关部门进行调查核实"⟩
theorem rule_510a1c28f8af_13 (e : Evidence) (c : Claim) :
    review check_510a1c28f8af_13 e c = .supported ↔ supported check_510a1c28f8af_13 e c :=
  supported_iff check_510a1c28f8af_13 e c
example : tests check_510a1c28f8af_13 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

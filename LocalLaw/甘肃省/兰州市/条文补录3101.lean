import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《兰州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4ea110935b0
原文节选
第八条（节选）　限制吸烟场所可以设置固定的吸烟室或者划定固定的吸烟区，
可选组织及规划
-/
def check_0910a5af7287_8 : Rule := ⟨"限制吸烟场所", none, none, .organization, "设置", "固定的吸烟室或者划定固定的吸烟区"⟩
theorem rule_0910a5af7287_8 (e : Evidence) (c : Claim) :
    review check_0910a5af7287_8 e c = .supported ↔ supported check_0910a5af7287_8 e c :=
  supported_iff check_0910a5af7287_8 e c
example : tests check_0910a5af7287_8 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第五十四条（节选）　自主创办养老服务企业，符合条件的，可以享受相关优惠政策。
可选办理方式
-/
def check_e0f019f0edb5_54 : Rule := ⟨"自主创办养老服务企业，符合条件的，", none, none, .method, "享受", "相关优惠政策"⟩
theorem rule_e0f019f0edb5_54 (e : Evidence) (c : Claim) :
    review check_e0f019f0edb5_54 e c = .supported ↔ supported check_e0f019f0edb5_54 e c :=
  supported_iff check_e0f019f0edb5_54 e c
example : tests check_e0f019f0edb5_54 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第十二条（节选）　机关、组织和公民都可以提出制定地方性法规的建议。
可选申请及提议
-/
def check_e40e3e9871ba_12 : Rule := ⟨"机关、组织和公民都", none, none, .request, "提出", "制定地方性法规的建议"⟩
theorem rule_e40e3e9871ba_12 (e : Evidence) (c : Claim) :
    review check_e40e3e9871ba_12 e c = .supported ↔ supported check_e40e3e9871ba_12 e c :=
  supported_iff check_e40e3e9871ba_12 e c
example : tests check_e40e3e9871ba_12 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第三十三条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_e40e3e9871ba_33 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_e40e3e9871ba_33 (e : Evidence) (c : Claim) :
    review check_e40e3e9871ba_33 e c = .supported ↔ supported check_e40e3e9871ba_33 e c :=
  supported_iff check_e40e3e9871ba_33 e c
example : tests check_e40e3e9871ba_33 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第三十五条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议作出决定，
可选委托、授权及邀请
-/
def check_e40e3e9871ba_35 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议作出决定"⟩
theorem rule_e40e3e9871ba_35 (e : Evidence) (c : Claim) :
    review check_e40e3e9871ba_35 e c = .supported ↔ supported check_e40e3e9871ba_35 e c :=
  supported_iff check_e40e3e9871ba_35 e c
example : tests check_e40e3e9871ba_35 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第五十四条（节选）　法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选决策程序
-/
def check_e40e3e9871ba_54 : Rule := ⟨"法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_e40e3e9871ba_54 (e : Evidence) (c : Claim) :
    review check_e40e3e9871ba_54 e c = .supported ↔ supported check_e40e3e9871ba_54 e c :=
  supported_iff check_e40e3e9871ba_54 e c
example : tests check_e40e3e9871ba_54 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第五十五条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_e40e3e9871ba_55 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_e40e3e9871ba_55 (e : Evidence) (c : Claim) :
    review check_e40e3e9871ba_55 e c = .supported ↔ supported check_e40e3e9871ba_55 e c :=
  supported_iff check_e40e3e9871ba_55 e c
example : tests check_e40e3e9871ba_55 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《兰州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c25920da4c34
原文节选
第三十八条（节选）　网约车运价实行市场调节价，因维护市场公平竞争秩序和公共利益需要，可以按照有关规定实行政府指导价。
可选办理方式
-/
def check_b5f79c8eeb78_38 : Rule := ⟨"网约车运价实行市场调节价，因维护市场公平竞争秩序和公共利益需要，", none, some "按照有关规定", .method, "实行", "政府指导价"⟩
theorem rule_b5f79c8eeb78_38 (e : Evidence) (c : Claim) :
    review check_b5f79c8eeb78_38 e c = .supported ↔ supported check_b5f79c8eeb78_38 e c :=
  supported_iff check_b5f79c8eeb78_38 e c
example : tests check_b5f79c8eeb78_38 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《兰州市田字型基层治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f25ea93e86082
原文节选
第七条（节选）　统筹整合相关部门在村（社区）设立的各类服务活动阵地，具备条件的可以实行设施共用、资源共享。
可选办理方式
-/
def check_a6cc13ee45bf_7 : Rule := ⟨"统筹整合相关部门在村（社区）设立的各类服务活动阵地，具备条件的", none, none, .method, "实行", "设施共用、资源共享"⟩
theorem rule_a6cc13ee45bf_7 (e : Evidence) (c : Claim) :
    review check_a6cc13ee45bf_7 e c = .supported ↔ supported check_a6cc13ee45bf_7 e c :=
  supported_iff check_a6cc13ee45bf_7 e c
example : tests check_a6cc13ee45bf_7 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

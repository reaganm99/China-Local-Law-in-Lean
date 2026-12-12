import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《湛江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e7bf77f010f
原文节选
第十九条（节选）　政府投资项目实施全过程咨询项目管理，市住房城乡建设部门确定范围内的社会投资低风险工程建设项目建设单位，可以聘请建筑师、工程师等专业技术人员负责内部技术检查，
可选委托、授权及邀请
-/
def check_5f37970b3d5d_19 : Rule := ⟨"政府投资项目实施全过程咨询项目管理，市住房城乡建设部门确定范围内的社会投资低风险工程建设项目建设单位，", none, none, .entrust, "聘请", "建筑师、工程师等专业技术人员负责内部技术检查"⟩
theorem rule_5f37970b3d5d_19 (e : Evidence) (c : Claim) :
    review check_5f37970b3d5d_19 e c = .supported ↔ supported check_5f37970b3d5d_19 e c :=
  supported_iff check_5f37970b3d5d_19 e c
example : tests check_5f37970b3d5d_19 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第三十一条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_8f14e4ea4198_31 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_8f14e4ea4198_31 (e : Evidence) (c : Claim) :
    review check_8f14e4ea4198_31 e c = .supported ↔ supported check_8f14e4ea4198_31 e c :=
  supported_iff check_8f14e4ea4198_31 e c
example : tests check_8f14e4ea4198_31 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第三十八条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_8f14e4ea4198_38 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_8f14e4ea4198_38 (e : Evidence) (c : Claim) :
    review check_8f14e4ea4198_38 e c = .supported ↔ supported check_8f14e4ea4198_38 e c :=
  supported_iff check_8f14e4ea4198_38 e c
example : tests check_8f14e4ea4198_38 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第四十条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_8f14e4ea4198_40 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_8f14e4ea4198_40 (e : Evidence) (c : Claim) :
    review check_8f14e4ea4198_40 e c = .supported ↔ supported check_8f14e4ea4198_40 e c :=
  supported_iff check_8f14e4ea4198_40 e c
example : tests check_8f14e4ea4198_40 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第六十六条（节选）　地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选决策程序
-/
def check_8f14e4ea4198_66 : Rule := ⟨"地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_8f14e4ea4198_66 (e : Evidence) (c : Claim) :
    review check_8f14e4ea4198_66 e c = .supported ↔ supported check_8f14e4ea4198_66 e c :=
  supported_iff check_8f14e4ea4198_66 e c
example : tests check_8f14e4ea4198_66 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第六十七条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_8f14e4ea4198_67 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_8f14e4ea4198_67 (e : Evidence) (c : Claim) :
    review check_8f14e4ea4198_67 e c = .supported ↔ supported check_8f14e4ea4198_67 e c :=
  supported_iff check_8f14e4ea4198_67 e c
example : tests check_8f14e4ea4198_67 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《湛江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193044f014f0d2a
原文节选
第八十七条（节选）　地方性法规案的论证、评估和地方性法规的立法后评估，可以根据实际需要，委托教学科研单位、社会组织等进行，
可选委托、授权及邀请
-/
def check_8f14e4ea4198_87 : Rule := ⟨"地方性法规案的论证、评估和地方性法规的立法后评估，", none, some "根据实际需要", .entrust, "委托", "教学科研单位、社会组织等进行"⟩
theorem rule_8f14e4ea4198_87 (e : Evidence) (c : Claim) :
    review check_8f14e4ea4198_87 e c = .supported ↔ supported check_8f14e4ea4198_87 e c :=
  supported_iff check_8f14e4ea4198_87 e c
example : tests check_8f14e4ea4198_87 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

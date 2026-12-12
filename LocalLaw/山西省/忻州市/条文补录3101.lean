import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《忻州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5b7500d62c8
原文节选
第十六条（节选）　遇有特殊情况，经主任会议决定，可以调整列席人员范围。
可选决策程序
-/
def check_8c9aadab148a_16 : Rule := ⟨"遇有特殊情况，经主任会议决定，", some "经主任会议决定", none, .decision, "调整", "列席人员范围"⟩
theorem rule_8c9aadab148a_16 (e : Evidence) (c : Claim) :
    review check_8c9aadab148a_16 e c = .supported ↔ supported check_8c9aadab148a_16 e c :=
  supported_iff check_8c9aadab148a_16 e c
example : tests check_8c9aadab148a_16 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《忻州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5b7500d62c8
原文节选
第十七条（节选）　常务委员会举行会议时，经主任会议同意，可以邀请有关方面的人士旁听会议。
可选委托、授权及邀请
-/
def check_8c9aadab148a_17 : Rule := ⟨"常务委员会举行会议时，经主任会议同意，", some "经主任会议同意", none, .entrust, "邀请", "有关方面的人士旁听会议"⟩
theorem rule_8c9aadab148a_17 (e : Evidence) (c : Claim) :
    review check_8c9aadab148a_17 e c = .supported ↔ supported check_8c9aadab148a_17 e c :=
  supported_iff check_8c9aadab148a_17 e c
example : tests check_8c9aadab148a_17 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《忻州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5b7500d62c8
原文节选
第二十四条（节选）　主任会议根据工作需要，可以委托专门委员会或者常务委员会工作机构起草议案草案。
可选委托、授权及邀请
-/
def check_8c9aadab148a_24 : Rule := ⟨"主任会议根据工作需要，", none, none, .entrust, "委托", "专门委员会或者常务委员会工作机构起草议案草案"⟩
theorem rule_8c9aadab148a_24 (e : Evidence) (c : Claim) :
    review check_8c9aadab148a_24 e c = .supported ↔ supported check_8c9aadab148a_24 e c :=
  supported_iff check_8c9aadab148a_24 e c
example : tests check_8c9aadab148a_24 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《忻州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5b7500d62c8
原文节选
第二十六条（节选）　内容相关联的议案可以合并说明。
可选办理方式
-/
def check_8c9aadab148a_26 : Rule := ⟨"内容相关联的议案", none, none, .method, "合并", "说明"⟩
theorem rule_8c9aadab148a_26 (e : Evidence) (c : Claim) :
    review check_8c9aadab148a_26 e c = .supported ↔ supported check_8c9aadab148a_26 e c :=
  supported_iff check_8c9aadab148a_26 e c
example : tests check_8c9aadab148a_26 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《忻州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5b7500d62c8
原文节选
第三十四条（节选）　常务委员会听取和审议专项工作报告前，可以组织常务委员会组成人员和市人民代表大会代表，
可选组织及规划
-/
def check_8c9aadab148a_34 : Rule := ⟨"常务委员会听取和审议专项工作报告前，", none, none, .organization, "组织", "常务委员会组成人员和市人民代表大会代表"⟩
theorem rule_8c9aadab148a_34 (e : Evidence) (c : Claim) :
    review check_8c9aadab148a_34 e c = .supported ↔ supported check_8c9aadab148a_34 e c :=
  supported_iff check_8c9aadab148a_34 e c
example : tests check_8c9aadab148a_34 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《忻州市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc5b7500d62c8
原文节选
第四十一条（节选）　常务委员会围绕关系改革发展稳定大局和人民切身利益、社会普遍关注的重大问题，可以召开联组会议，
可选议事与提交程序
-/
def check_8c9aadab148a_41 : Rule := ⟨"常务委员会围绕关系改革发展稳定大局和人民切身利益、社会普遍关注的重大问题，", none, none, .convene, "召开", "联组会议"⟩
theorem rule_8c9aadab148a_41 (e : Evidence) (c : Claim) :
    review check_8c9aadab148a_41 e c = .supported ↔ supported check_8c9aadab148a_41 e c :=
  supported_iff check_8c9aadab148a_41 e c
example : tests check_8c9aadab148a_41 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第六条（节选）　遇有特殊情况，常务委员会可以决定提前或者推迟召开会议。
可选决策程序
-/
def check_7984eee300de_6 : Rule := ⟨"遇有特殊情况，常务委员会", none, none, .decision, "决定", "提前或者推迟召开会议"⟩
theorem rule_7984eee300de_6 (e : Evidence) (c : Claim) :
    review check_7984eee300de_6 e c = .supported ↔ supported check_7984eee300de_6 e c :=
  supported_iff check_7984eee300de_6 e c
example : tests check_7984eee300de_6 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《忻州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f898a76e290b
原文节选
第十九条（节选）　秘书处可以设立若干工作机构。
可选组织及规划
-/
def check_7984eee300de_19 : Rule := ⟨"秘书处", none, none, .organization, "设立", "若干工作机构"⟩
theorem rule_7984eee300de_19 (e : Evidence) (c : Claim) :
    review check_7984eee300de_19 e c = .supported ↔ supported check_7984eee300de_19 e c :=
  supported_iff check_7984eee300de_19 e c
example : tests check_7984eee300de_19 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《忻州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9
原文节选
第二十七条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_d7404f1a78c8_27 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_d7404f1a78c8_27 (e : Evidence) (c : Claim) :
    review check_d7404f1a78c8_27 e c = .supported ↔ supported check_d7404f1a78c8_27 e c :=
  supported_iff check_d7404f1a78c8_27 e c
example : tests check_d7404f1a78c8_27 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《忻州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9
原文节选
第三十六条（节选）　专门委员会审议或者常务委员会工作机构研究时，可以邀请其他有关专门委员会的成员、常务委员会有关工作机构的负责人列席会议，
可选委托、授权及邀请
-/
def check_d7404f1a78c8_36 : Rule := ⟨"专门委员会审议或者常务委员会工作机构研究时，", none, none, .entrust, "邀请", "其他有关专门委员会的成员、常务委员会有关工作机构的负责人列席会议"⟩
theorem rule_d7404f1a78c8_36 (e : Evidence) (c : Claim) :
    review check_d7404f1a78c8_36 e c = .supported ↔ supported check_d7404f1a78c8_36 e c :=
  supported_iff check_d7404f1a78c8_36 e c
example : tests check_d7404f1a78c8_36 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《忻州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920454bec423c9
原文节选
第四十五条（节选）　常务委员会在审议法规案时，根据需要可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_d7404f1a78c8_45 : Rule := ⟨"常务委员会在审议法规案时，根据需要", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_d7404f1a78c8_45 (e : Evidence) (c : Claim) :
    review check_d7404f1a78c8_45 e c = .supported ↔ supported check_d7404f1a78c8_45 e c :=
  supported_iff check_d7404f1a78c8_45 e c
example : tests check_d7404f1a78c8_45 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《忻州市家政服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cce56e75f646c
原文节选
第十一条（节选）　家政服务人员有休息和取得报酬的权利，休息时间、休息补偿方式和报酬数额可以依法协商确定，
可选办理方式
-/
def check_bbe16b5affee_11 : Rule := ⟨"家政服务人员有休息和取得报酬的权利，休息时间、休息补偿方式和报酬数额", none, some "依法", .method, "协商", "确定"⟩
theorem rule_bbe16b5affee_11 (e : Evidence) (c : Claim) :
    review check_bbe16b5affee_11 e c = .supported ↔ supported check_bbe16b5affee_11 e c :=
  supported_iff check_bbe16b5affee_11 e c
example : tests check_bbe16b5affee_11 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

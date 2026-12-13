import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《长春市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841896792b3267
原文节选
第六十二条（节选）　违反本条例规定的行为，法律法规已有规定的,从其规定。
另有规定援引核对
-/
def check_fd0676113048_62 : Rule :=
  ⟨"违反本条例规定的行为，", "法律法规已有规定", "的,从其规定", .law, [.regulation], true⟩
theorem rule_fd0676113048_62 (e : Evidence) :
    review check_fd0676113048_62 e = branch check_fd0676113048_62 ↔ matched check_fd0676113048_62 e :=
  branch_iff check_fd0676113048_62 e
example : tests check_fd0676113048_62 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《长春市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f059244a01d5
原文节选
第三十七条（节选）　当事人另有约定的，按照其约定。
另有约定援引核对
-/
def check_264a0976f5e9_37 : Rule :=
  ⟨"", "当事人另有约定", "的，按照其约定", .agreement, [], true⟩
theorem rule_264a0976f5e9_37 (e : Evidence) :
    review check_264a0976f5e9_37 e = branch check_264a0976f5e9_37 ↔ matched check_264a0976f5e9_37 e :=
  branch_iff check_264a0976f5e9_37 e
example : tests check_264a0976f5e9_37 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered, .notTriggered] := by rfl

/- 《长春市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e1133d02137
原文节选
第二十七条（节选）　除国家另有规定外，用人单位不得以性别、婚育状况等为由拒绝录（聘）用妇女或者差别化地提高妇女录（聘）用标准。
另有规定例外核对
-/
def check_9f45e7c83c59_27 : Rule :=
  ⟨"除", "国家另有规定", "外，用人单位不得以性别、婚育状况等为由拒绝录（聘）用妇女或者差别化地提高妇女录（聘）用标准", .state, [], false⟩
theorem rule_9f45e7c83c59_27 (e : Evidence) :
    review check_9f45e7c83c59_27 e = branch check_9f45e7c83c59_27 ↔ matched check_9f45e7c83c59_27 e :=
  branch_iff check_9f45e7c83c59_27 e
example : tests check_9f45e7c83c59_27 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《长春市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
原文节选
第六十八条（节选）　有关法律、法规对行政处罚的决定机关另有规定的，依照其规定。
另有规定援引核对
-/
def check_df78ac8642fc_68 : Rule :=
  ⟨"", "有关法律、法规对行政处罚的决定机关另有规定", "的，依照其规定", .law, [.regulation], true⟩
theorem rule_df78ac8642fc_68 (e : Evidence) :
    review check_df78ac8642fc_68 e = branch check_df78ac8642fc_68 ↔ matched check_df78ac8642fc_68 e :=
  branch_iff check_df78ac8642fc_68 e
example : tests check_df78ac8642fc_68 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《长春市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e051de6b70bb3
原文节选
第六十六条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的从其规定。
另有规定援引核对
-/
def check_232aed0c9b24_66 : Rule :=
  ⟨"违反本条例规定的行为，", "法律法规已有法律责任规定", "的从其规定", .law, [.regulation], true⟩
theorem rule_232aed0c9b24_66 (e : Evidence) :
    review check_232aed0c9b24_66 e = branch check_232aed0c9b24_66 ↔ matched check_232aed0c9b24_66 e :=
  branch_iff check_232aed0c9b24_66 e
example : tests check_232aed0c9b24_66 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《长春市档案征集条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128249bbf66e0
原文节选
第二条（节选）　法律、法规另有规定的除外。
另有规定例外核对
-/
def check_7edb59493f97_2 : Rule :=
  ⟨"", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_7edb59493f97_2 (e : Evidence) :
    review check_7edb59493f97_2 e = branch check_7edb59493f97_2 ↔ matched check_7edb59493f97_2 e :=
  branch_iff check_7edb59493f97_2 e
example : tests check_7edb59493f97_2 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《长春市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200188298650b17fa1
原文节选
第十四条（节选）　法律、法规另有规定的除外。
另有规定例外核对
-/
def check_16ca5008cc00_14 : Rule :=
  ⟨"", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_16ca5008cc00_14 (e : Evidence) :
    review check_16ca5008cc00_14 e = branch check_16ca5008cc00_14 ↔ matched check_16ca5008cc00_14 e :=
  branch_iff check_16ca5008cc00_14 e
example : tests check_16ca5008cc00_14 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《长春市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101812380c6742232
原文节选
第七十八条（节选）　违反本条例的行为，法律法规已有法律责任规定的,从其规定。
另有规定援引核对
-/
def check_61cff7ee9619_78 : Rule :=
  ⟨"违反本条例的行为，", "法律法规已有法律责任规定", "的,从其规定", .law, [.regulation], true⟩
theorem rule_61cff7ee9619_78 (e : Evidence) :
    review check_61cff7ee9619_78 e = branch check_61cff7ee9619_78 ↔ matched check_61cff7ee9619_78 e :=
  branch_iff check_61cff7ee9619_78 e
example : tests check_61cff7ee9619_78 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《长春市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f458cbb0a2722
原文节选
第二十八条（节选）　除法律另有规定外，邮政企业、快递企业及其从业人员不得向任何单位或者个人泄露用户使用邮政服务、快递服务的信息。
另有规定例外核对
-/
def check_ecc38452e79c_28 : Rule :=
  ⟨"除", "法律另有规定", "外，邮政企业、快递企业及其从业人员不得向任何单位或者个人泄露用户使用邮政服务、快递服务的信息", .law, [], false⟩
theorem rule_ecc38452e79c_28 (e : Evidence) :
    review check_ecc38452e79c_28 e = branch check_ecc38452e79c_28 ↔ matched check_ecc38452e79c_28 e :=
  branch_iff check_ecc38452e79c_28 e
example : tests check_ecc38452e79c_28 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement

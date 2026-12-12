import LocalLaw.Clearances

/- 仅核对节选所指手续是否有效取得。原文的机关、共同审查、程序和其他限定不拆开，
交由同一事项的外部证据逐项核实。前文、适用对象、例外及其他步骤须另核。
“未经…不得…”“经…方可…”同时要求核对先后，序号相同或顺序不明则待核。
“应当经”等独立分句只核对取得手续这一要件。满足该要件不能推出完整许可。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Clearances

/- 《吉林市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e07a2201e5
原文节选
第五条（节选）　房屋征收实施单位经市房屋征收部门审核同意后，方可以受委托从事房屋征收与补偿业务。
事前手续条件分支
-/
def check_8504fb5c92d5_5 : Rule := ⟨"房屋征收实施单位", .prerequisite, "市房屋征收部门审核同意", .reviewConsent, "以受委托从事房屋征收与补偿业务"⟩
theorem rule_8504fb5c92d5_5 (e : Evidence) :
    review check_8504fb5c92d5_5 e = .satisfied ↔ completed check_8504fb5c92d5_5 e :=
  completed_iff check_8504fb5c92d5_5 e
example : tests check_8504fb5c92d5_5 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林市城市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ccacb4334
原文节选
第八条（节选）　经营者所取得的客运出租汽车经营权，在正式营运半年后，经客运出租汽车管理机构批准，方可有偿转让。
事前手续条件分支
-/
def check_0c7313950453_8 : Rule := ⟨"经营者所取得的客运出租汽车经营权，在正式营运半年后，", .prerequisite, "客运出租汽车管理机构批准", .approval, "有偿转让"⟩
theorem rule_0c7313950453_8 (e : Evidence) :
    review check_0c7313950453_8 e = .satisfied ↔ completed check_0c7313950453_8 e :=
  completed_iff check_0c7313950453_8 e
example : tests check_0c7313950453_8 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《吉林市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e3c97d4f59
原文节选
第四十六条（节选）　铺设、迁移、改建户外排水设施的，必须由具有相应资质的单位施工，经市政设施行政主管部门验收合格后，方可使用。
事前手续条件分支
-/
def check_0ecadfda04d0_46 : Rule := ⟨"铺设、迁移、改建户外排水设施的，必须由具有相应资质的单位施工，", .prerequisite, "市政设施行政主管部门验收合格", .acceptance, "使用"⟩
theorem rule_0ecadfda04d0_46 (e : Evidence) :
    review check_0ecadfda04d0_46 e = .satisfied ↔ completed check_0ecadfda04d0_46 e :=
  completed_iff check_0ecadfda04d0_46 e
example : tests check_0ecadfda04d0_46 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .satisfied, .pending] := by rfl

/- 《吉林市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666de455301a1
原文节选
第十二条（节选）　开垦五度以上二十度以下农村集体经济组织所有的荒坡地，必须经县级水行政主管部门批准。
必经手续要求
-/
def check_68580fe61262_12 : Rule := ⟨"开垦五度以上二十度以下农村集体经济组织所有的荒坡地，", .duty, "县级水行政主管部门批准", .approval, ""⟩
theorem rule_68580fe61262_12 (e : Evidence) :
    review check_68580fe61262_12 e = .satisfied ↔ completed check_68580fe61262_12 e :=
  completed_iff check_68580fe61262_12 e
example : tests check_68580fe61262_12 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

/- 《吉林市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666de455301a1
原文节选
第二十一条（节选）　跨县（市、区）修建工程涉及水土保持的须经市水行政主管部门审查同意。
必经手续要求
-/
def check_68580fe61262_21 : Rule := ⟨"跨县（市、区）修建工程涉及水土保持的", .duty, "市水行政主管部门审查同意", .examinationConsent, ""⟩
theorem rule_68580fe61262_21 (e : Evidence) :
    review check_68580fe61262_21 e = .satisfied ↔ completed check_68580fe61262_21 e :=
  completed_iff check_68580fe61262_21 e
example : tests check_68580fe61262_21 =
    [.satisfied, .satisfied, .satisfied, .satisfied, .absent, .pending, .outside, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林市防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c1c0b2c42f7
原文节选
第十五条（节选）　未经批准不得在河道管理范围内修建建（构）筑物，
未办手续禁止分支
-/
def check_79a6d7b4b86b_15 : Rule := ⟨"", .prohibition, "批准", .approval, "在河道管理范围内修建建（构）筑物"⟩
theorem rule_79a6d7b4b86b_15 (e : Evidence) :
    review check_79a6d7b4b86b_15 e = .satisfied ↔ completed check_79a6d7b4b86b_15 e :=
  completed_iff check_79a6d7b4b86b_15 e
example : tests check_79a6d7b4b86b_15 =
    [.satisfied, .pending, .late, .pending, .absent, .pending, .outside, .pending,
     .pending, .satisfied, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

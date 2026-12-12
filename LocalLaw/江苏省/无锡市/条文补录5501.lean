import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《无锡市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc60e47a93b07
原文节选
第三十一条（节选）　供水企业应当依法取得供水特许经营权。
依法履行事项核对
-/
def check_6c0c2b241c1d_31 : Rule := ⟨"", "供水企业", .duty, "取得供水特许经营权"⟩
theorem rule_6c0c2b241c1d_31 (e : Evidence) :
    review check_6c0c2b241c1d_31 e = .confirmed ↔ verified check_6c0c2b241c1d_31 e :=
  verified_iff check_6c0c2b241c1d_31 e
example : tests check_6c0c2b241c1d_31 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文节选
第四十三条（节选）　市、县级市、区人民政府以及有关部门应当依法免征、减征公共交通经营企业车辆购置税、车船税、城镇土地使用税、城市基础设施配套费等税费，落实国家成品油价格补贴、电价优惠等政策。
依法履行事项核对
-/
def check_2d1b19d5a5cd_43 : Rule := ⟨"", "市、县级市、区人民政府以及有关部门", .duty, "免征、减征公共交通经营企业车辆购置税、车船税、城镇土地使用税、城市基础设施配套费等税费，落实国家成品油价格补贴、电价优惠等政策"⟩
theorem rule_2d1b19d5a5cd_43 (e : Evidence) :
    review check_2d1b19d5a5cd_43 e = .confirmed ↔ verified check_2d1b19d5a5cd_43 e :=
  verified_iff check_2d1b19d5a5cd_43 e
example : tests check_2d1b19d5a5cd_43 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《无锡市城市照明条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6b3c30783
原文节选
第十四条（节选）　相关专业技术人员应当依法取得相应的资格。
依法履行事项核对
-/
def check_40e31bcb6950_14 : Rule := ⟨"", "相关专业技术人员", .duty, "取得相应的资格"⟩
theorem rule_40e31bcb6950_14 (e : Evidence) :
    review check_40e31bcb6950_14 e = .confirmed ↔ verified check_40e31bcb6950_14 e :=
  verified_iff check_40e31bcb6950_14 e
example : tests check_40e31bcb6950_14 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《无锡市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ac1775150a05
原文节选
第四十四条（节选）　见义勇为人员人身或者财产权益因见义勇为受到损害的，由加害人、责任人依法赔偿；
依法办理主体核对
-/
def check_58f8394d5e5b_44 : Rule := ⟨"见义勇为人员人身或者财产权益因见义勇为受到损害的，", "加害人、责任人", .assigned, "赔偿"⟩
theorem rule_58f8394d5e5b_44 (e : Evidence) :
    review check_58f8394d5e5b_44 e = .confirmed ↔ verified check_58f8394d5e5b_44 e :=
  verified_iff check_58f8394d5e5b_44 e
example : tests check_58f8394d5e5b_44 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《无锡市开发区人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6168a35df4
原文节选
第五条（节选）　市、县级市、区人民代表大会开发区委员会由本级人民代表大会依法设立。
依法办理主体核对
-/
def check_c940665d0840_5 : Rule := ⟨"市、县级市、区人民代表大会开发区委员会", "本级人民代表大会", .assigned, "设立"⟩
theorem rule_c940665d0840_5 (e : Evidence) :
    review check_c940665d0840_5 e = .confirmed ↔ verified check_c940665d0840_5 e :=
  verified_iff check_c940665d0840_5 e
example : tests check_c940665d0840_5 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《无锡市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3fbd8cb6adc
原文节选
第二十一条（节选）　评标由招标人依法组建的评标委员会负责。
依法办理主体核对
-/
def check_e4502911af3b_21 : Rule := ⟨"评标", "招标人", .assigned, "组建的评标委员会负责"⟩
theorem rule_e4502911af3b_21 (e : Evidence) :
    review check_e4502911af3b_21 e = .confirmed ↔ verified check_e4502911af3b_21 e :=
  verified_iff check_e4502911af3b_21 e
example : tests check_e4502911af3b_21 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《无锡市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
原文节选
第二十六条（节选）　有害垃圾、厨余垃圾和其他垃圾的收集、运输单位应当依法取得相应许可。
依法履行事项核对
-/
def check_9e42d22ba14c_26 : Rule := ⟨"", "有害垃圾、厨余垃圾和其他垃圾的收集、运输单位", .duty, "取得相应许可"⟩
theorem rule_9e42d22ba14c_26 (e : Evidence) :
    review check_9e42d22ba14c_26 e = .confirmed ↔ verified check_9e42d22ba14c_26 e :=
  verified_iff check_9e42d22ba14c_26 e
example : tests check_9e42d22ba14c_26 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

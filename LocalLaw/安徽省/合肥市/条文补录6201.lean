import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《合肥市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d962071847
原文节选
第四十六条（节选）　有关行政主管部门在日常管理中，发现属于其他部门职责范围内的违法行为，应当及时移送，
履行时间限定核对
-/
def check_c30e87c6a164_46 : Rule :=
  ⟨"有关行政主管部门在日常管理中，发现属于其他部门职责范围内的违法行为，应当", "移送", .timely, none⟩
theorem rule_c30e87c6a164_46 (e : Evidence) :
    review check_c30e87c6a164_46 e = .met ↔ fulfilled check_c30e87c6a164_46 e :=
  met_iff check_c30e87c6a164_46 e
example : tests check_c30e87c6a164_46 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文节选
第三十三条（节选）　清掏窨井的渣土、淤泥，应当及时清运。
履行时间限定核对
-/
def check_de04d8fbddfd_33 : Rule :=
  ⟨"清掏窨井的渣土、淤泥，应当", "清运", .timely, none⟩
theorem rule_de04d8fbddfd_33 (e : Evidence) :
    review check_de04d8fbddfd_33 e = .met ↔ fulfilled check_de04d8fbddfd_33 e :=
  met_iff check_de04d8fbddfd_33 e
example : tests check_de04d8fbddfd_33 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《合肥市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084f95c802a38
原文节选
第四十二条（节选）　物业服务企业或者社区居民委员会应当及时清运。
履行时间限定核对
-/
def check_de04d8fbddfd_42 : Rule :=
  ⟨"物业服务企业或者社区居民委员会应当", "清运", .timely, none⟩
theorem rule_de04d8fbddfd_42 (e : Evidence) :
    review check_de04d8fbddfd_42 e = .met ↔ fulfilled check_de04d8fbddfd_42 e :=
  met_iff check_de04d8fbddfd_42 e
example : tests check_de04d8fbddfd_42 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《合肥市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9
原文节选
第四十三条（节选）　市、县（市）区人民政府以及消防组织的组建单位，在聘用符合条件的人员承担防火、灭火和应急救援等工作时，应当优先聘用具有消防专业技能和消防工作经验的人员。
履行方式限定核对
-/
def check_d236f17a97c9_43 : Rule :=
  ⟨"市、县（市）区人民政府以及消防组织的组建单位，在聘用符合条件的人员承担防火、灭火和应急救援等工作时，应当", "聘用具有消防专业技能和消防工作经验的人员", .priority, none⟩
theorem rule_d236f17a97c9_43 (e : Evidence) :
    review check_d236f17a97c9_43 e = .met ↔ fulfilled check_d236f17a97c9_43 e :=
  met_iff check_d236f17a97c9_43 e
example : tests check_d236f17a97c9_43 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《合肥市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9
原文节选
第四十九条（节选）　火灾现场总指挥依法作出的相关决定，有关单位和个人应当立即执行。
履行时间限定核对
-/
def check_d236f17a97c9_49 : Rule :=
  ⟨"火灾现场总指挥依法作出的相关决定，有关单位和个人应当", "执行", .immediate, none⟩
theorem rule_d236f17a97c9_49 (e : Evidence) :
    review check_d236f17a97c9_49 e = .met ↔ fulfilled check_d236f17a97c9_49 e :=
  met_iff check_d236f17a97c9_49 e
example : tests check_d236f17a97c9_49 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《合肥市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283825ae779e
原文节选
第十一条（节选）　市、县（区）人民政府财政部门应当及时向本级人大常委会财经（预算）工委通报预算草案编制情况，
履行时间限定核对
-/
def check_b0a200cd1d0b_11 : Rule :=
  ⟨"市、县（区）人民政府财政部门应当", "向本级人大常委会财经（预算）工委通报预算草案编制情况", .timely, none⟩
theorem rule_b0a200cd1d0b_11 (e : Evidence) :
    review check_b0a200cd1d0b_11 e = .met ↔ fulfilled check_b0a200cd1d0b_11 e :=
  met_iff check_b0a200cd1d0b_11 e
example : tests check_b0a200cd1d0b_11 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

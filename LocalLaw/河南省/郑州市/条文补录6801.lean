import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《郑州市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd7a868af48b1
原文节选
第十八条（节选）　市大数据行政主管部门负责建设全市统一的停车信息管理和服务系统，
分工和事项分别核对
-/
def check_35b11c7e1a24_18 : Rule :=
  ⟨"市大数据行政主管部门", "", .responsible, none, "建设全市统一的停车信息管理和服务系统"⟩
theorem rule_35b11c7e1a24_18 (e : Evidence) :
    review check_35b11c7e1a24_18 e = .matched ↔ confirmed check_35b11c7e1a24_18 e :=
  matched_iff check_35b11c7e1a24_18 e
example : tests check_35b11c7e1a24_18 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《郑州市农业投资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb1791a84
原文节选
第二十七条（节选）　审计部门负责对农业投资预算执行情况和重要投资项目资金的筹集、管理和使用情况进行审计监督，
分工和事项分别核对
-/
def check_d4abce5eb44e_27 : Rule :=
  ⟨"审计部门", "", .responsible, none, "对农业投资预算执行情况和重要投资项目资金的筹集、管理和使用情况进行审计监督"⟩
theorem rule_d4abce5eb44e_27 (e : Evidence) :
    review check_d4abce5eb44e_27 e = .matched ↔ confirmed check_d4abce5eb44e_27 e :=
  matched_iff check_d4abce5eb44e_27 e
example : tests check_d4abce5eb44e_27 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《郑州市市区滨河公园建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ae062e75a5
原文节选
第五条（节选）　市滨河公园行政主管部门主管本市滨河公园的建设和监督管理工作。
分工和事项分别核对
-/
def check_2e5743afd033_5 : Rule :=
  ⟨"市滨河公园行政主管部门", "", .inCharge, none, "本市滨河公园的建设和监督管理工作"⟩
theorem rule_2e5743afd033_5 (e : Evidence) :
    review check_2e5743afd033_5 e = .matched ↔ confirmed check_2e5743afd033_5 e :=
  matched_iff check_2e5743afd033_5 e
example : tests check_2e5743afd033_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
原文节选
第四条（节选）　市市政行政主管部门主管本市市政工程设施的管理工作。
分工和事项分别核对
-/
def check_dacd27a390c5_4 : Rule :=
  ⟨"市市政行政主管部门", "", .inCharge, none, "本市市政工程设施的管理工作"⟩
theorem rule_dacd27a390c5_4 (e : Evidence) :
    review check_dacd27a390c5_4 e = .matched ↔ confirmed check_dacd27a390c5_4 e :=
  matched_iff check_dacd27a390c5_4 e
example : tests check_dacd27a390c5_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《郑州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1a958a149a5
原文节选
第三条（节选）　各级人民政府负责本行政区域内的消防工作，
分工和明示地域核对
-/
def check_7c90de807578_3 : Rule :=
  ⟨"各级人民政府", "", .responsible, (some "本行政区域内的"), "消防工作"⟩
theorem rule_7c90de807578_3 (e : Evidence) :
    review check_7c90de807578_3 e = .matched ↔ confirmed check_7c90de807578_3 e :=
  matched_iff check_7c90de807578_3 e
example : tests check_7c90de807578_3 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement

import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《河南省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c823564b08
原文节选
第二十八条（节选）　违反土地管理法律、法规的行为，由土地管理部门依法给予行政处罚。
依法办理主体核对
-/
def check_da4667a964d0_28 : Rule := ⟨"违反土地管理法律、法规的行为，", "土地管理部门", .assigned, "给予行政处罚"⟩
theorem rule_da4667a964d0_28 (e : Evidence) :
    review check_da4667a964d0_28 e = .confirmed ↔ verified check_da4667a964d0_28 e :=
  verified_iff check_da4667a964d0_28 e
example : tests check_da4667a964d0_28 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文节选
第九条（节选）　（三）由县级以上人民政府依法收回使用权的国有土地。
依法办理主体核对
-/
def check_169e13b00238_9 : Rule := ⟨"（三）", "县级以上人民政府", .assigned, "收回使用权的国有土地"⟩
theorem rule_169e13b00238_9 (e : Evidence) :
    review check_169e13b00238_9 e = .confirmed ↔ verified check_169e13b00238_9 e :=
  verified_iff check_169e13b00238_9 e
example : tests check_169e13b00238_9 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《河南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cfc5d7c72
原文节选
第七条（节选）　残疾人联合会可以依法募集资金。
依法许可事项核对
-/
def check_69a281abd2c7_7 : Rule := ⟨"", "残疾人联合会", .permission, "募集资金"⟩
theorem rule_69a281abd2c7_7 (e : Evidence) :
    review check_69a281abd2c7_7 e = .confirmed ↔ verified check_69a281abd2c7_7 e :=
  verified_iff check_69a281abd2c7_7 e
example : tests check_69a281abd2c7_7 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文节选
第五十四条（节选）　在广播电视活动中，违反其他法律、法规规定的，由有关行政机关或司法机关依法予以处理。
依法办理主体核对
-/
def check_ea0cb3dc4372_54 : Rule := ⟨"在广播电视活动中，违反其他法律、法规规定的，", "有关行政机关或司法机关", .assigned, "予以处理"⟩
theorem rule_ea0cb3dc4372_54 (e : Evidence) :
    review check_ea0cb3dc4372_54 e = .confirmed ↔ verified check_ea0cb3dc4372_54 e :=
  verified_iff check_ea0cb3dc4372_54 e
example : tests check_ea0cb3dc4372_54 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文节选
第五十五条（节选）　经营者对商品或者服务作虚假的或者引人误解的宣传的，由工商行政管理部门依法查处。
依法办理主体核对
-/
def check_c45a9b0f604d_55 : Rule := ⟨"经营者对商品或者服务作虚假的或者引人误解的宣传的，", "工商行政管理部门", .assigned, "查处"⟩
theorem rule_c45a9b0f604d_55 (e : Evidence) :
    review check_c45a9b0f604d_55 e = .confirmed ↔ verified check_c45a9b0f604d_55 e :=
  verified_iff check_c45a9b0f604d_55 e
example : tests check_c45a9b0f604d_55 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《河南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba68882524016903a8f16c13dc
原文节选
第十一条（节选）　各级人民政府应当依法将所有政府收入、支出列入预算，严禁虚列收入和支出以及其他预算弄虚作假行为。
依法履行事项核对
-/
def check_cf2a0aa1c7dd_11 : Rule := ⟨"", "各级人民政府", .duty, "将所有政府收入、支出列入预算，严禁虚列收入和支出以及其他预算弄虚作假行为"⟩
theorem rule_cf2a0aa1c7dd_11 (e : Evidence) :
    review check_cf2a0aa1c7dd_11 e = .confirmed ↔ verified check_cf2a0aa1c7dd_11 e :=
  verified_iff check_cf2a0aa1c7dd_11 e
example : tests check_cf2a0aa1c7dd_11 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《河南省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba68882524016903a8f16c13dc
原文节选
第三十一条（节选）　各部门、各单位应当依法严格控制不同预算科目、预算级次或者项目间的预算资金的调剂。
依法履行事项核对
-/
def check_cf2a0aa1c7dd_31 : Rule := ⟨"", "各部门、各单位", .duty, "严格控制不同预算科目、预算级次或者项目间的预算资金的调剂"⟩
theorem rule_cf2a0aa1c7dd_31 (e : Evidence) :
    review check_cf2a0aa1c7dd_31 e = .confirmed ↔ verified check_cf2a0aa1c7dd_31 e :=
  verified_iff check_cf2a0aa1c7dd_31 e
example : tests check_cf2a0aa1c7dd_31 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《河南省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5f564a614e8
原文节选
第三条（节选）　河道的具体管理范围由黄河流域管理机构和有关县级以上人民政府依法科学划定并公布。
依法办理主体核对
-/
def check_af5bc69ebd3e_3 : Rule := ⟨"河道的具体管理范围", "黄河流域管理机构和有关县级以上人民政府", .assigned, "科学划定并公布"⟩
theorem rule_af5bc69ebd3e_3 (e : Evidence) :
    review check_af5bc69ebd3e_3 e = .confirmed ↔ verified check_af5bc69ebd3e_3 e :=
  verified_iff check_af5bc69ebd3e_3 e
example : tests check_af5bc69ebd3e_3 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

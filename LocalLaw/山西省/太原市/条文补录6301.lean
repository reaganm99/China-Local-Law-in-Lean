import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《太原市医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177f73d9ced0ee6
原文节选
第三十二条（节选）　急救中心（站）应当按照规定标准收取费用，
明示办理依据核对
-/
def check_02613bc8e383_32 : Rule :=
  ⟨"急救中心（站）应当", false, "按照规定标准", "收取费用", .standard, false⟩
theorem rule_02613bc8e383_32 (e : Evidence) :
    review check_02613bc8e383_32 e = .met ↔ observed check_02613bc8e383_32 e :=
  met_iff check_02613bc8e383_32 e
example : tests check_02613bc8e383_32 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending, .met] := by rfl

/- 《太原市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a56baafcb2cfc
原文节选
第十一条（节选）　新建、改建、扩建城市供水工程应当按规定权限，经市、县（市）城市供水主管部门以及有关部门审核批准。
明示办理依据核对
-/
def check_ab59f7882512_11 : Rule :=
  ⟨"新建、改建、扩建城市供水工程应当", false, "按规定权限", "经市、县（市）城市供水主管部门以及有关部门审核批准", .power, false⟩
theorem rule_ab59f7882512_11 (e : Evidence) :
    review check_ab59f7882512_11 e = .met ↔ observed check_ab59f7882512_11 e :=
  met_iff check_ab59f7882512_11 e
example : tests check_ab59f7882512_11 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .pending, .pending, .met, .pending] := by rfl

/- 《太原市城市规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870c3202edb
原文节选
第三十条（节选）　临城市规划道路、河道、绿化带、高压供电走廊等建设用地的建设项目，建设单位应当按照规定代征公共用地。
明示办理依据核对
-/
def check_177735afc76c_30 : Rule :=
  ⟨"临城市规划道路、河道、绿化带、高压供电走廊等建设用地的建设项目，建设单位应当", false, "按照规定", "代征公共用地", .rules, false⟩
theorem rule_177735afc76c_30 (e : Evidence) :
    review check_177735afc76c_30 e = .met ↔ observed check_177735afc76c_30 e :=
  met_iff check_177735afc76c_30 e
example : tests check_177735afc76c_30 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

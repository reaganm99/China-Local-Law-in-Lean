import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《郑州市农业投资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb1791a84
原文节选
第十五条（节选）　使用财政拨付农业资金或者农业信贷资金的农业项目承担单位和个人，应当按规定足额投入自筹资金。
明示办理依据核对
-/
def check_d4abce5eb44e_15 : Rule :=
  ⟨"使用财政拨付农业资金或者农业信贷资金的农业项目承担单位和个人，应当", false, "按规定", "足额投入自筹资金", .rules, false⟩
theorem rule_d4abce5eb44e_15 (e : Evidence) :
    review check_d4abce5eb44e_15 e = .met ↔ observed check_d4abce5eb44e_15 e :=
  met_iff check_d4abce5eb44e_15 e
example : tests check_d4abce5eb44e_15 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《郑州市城市公有房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a81afe135191c
原文节选
第二十五条（节选）　公有房屋所有权人可以按照有关规定进行买卖、抵押、典当和产权交换等交易活动。
可选办理依据核对
-/
def check_412aa4014a8c_25 : Rule :=
  ⟨"公有房屋所有权人可以", true, "按照有关规定", "进行买卖、抵押、典当和产权交换等交易活动", .rules, false⟩
theorem rule_412aa4014a8c_25 (e : Evidence) :
    review check_412aa4014a8c_25 e = .met ↔ observed check_412aa4014a8c_25 e :=
  met_iff check_412aa4014a8c_25 e
example : tests check_412aa4014a8c_25 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《郑州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193094e14ee1fe7
原文节选
第十五条（节选）　客运出租汽车企业兼并、合并、分立，必须按规定到客运出租汽车管理机构办理有关手续。
明示办理依据核对
-/
def check_ab3eb89e0c19_15 : Rule :=
  ⟨"客运出租汽车企业兼并、合并、分立，必须", false, "按规定", "到客运出租汽车管理机构办理有关手续", .rules, false⟩
theorem rule_ab3eb89e0c19_15 (e : Evidence) :
    review check_ab3eb89e0c19_15 e = .met ↔ observed check_ab3eb89e0c19_15 e :=
  met_iff check_ab3eb89e0c19_15 e
example : tests check_ab3eb89e0c19_15 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《郑州市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ac8cae1ff5
原文节选
第三十五条（节选）　向城市排水设施内排放污水的用户，应当按规定向市市政工程管理机构缴纳排水设施使用费。
明示办理依据核对
-/
def check_dacd27a390c5_35 : Rule :=
  ⟨"向城市排水设施内排放污水的用户，应当", false, "按规定", "向市市政工程管理机构缴纳排水设施使用费", .rules, false⟩
theorem rule_dacd27a390c5_35 (e : Evidence) :
    review check_dacd27a390c5_35 e = .met ↔ observed check_dacd27a390c5_35 e :=
  met_iff check_dacd27a390c5_35 e
example : tests check_dacd27a390c5_35 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《郑州市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c38ea10702a9
原文节选
第八条（节选）　探矿权人在本市行政区域内勘查矿产资源，应当按规定向勘查项目所在地的县（市）、区矿产资源主管部门报告。
明示办理依据核对
-/
def check_6360480652f7_8 : Rule :=
  ⟨"探矿权人在本市行政区域内勘查矿产资源，应当", false, "按规定", "向勘查项目所在地的县（市）、区矿产资源主管部门报告", .rules, false⟩
theorem rule_6360480652f7_8 (e : Evidence) :
    review check_6360480652f7_8 e = .met ↔ observed check_6360480652f7_8 e :=
  met_iff check_6360480652f7_8 e
example : tests check_6360480652f7_8 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

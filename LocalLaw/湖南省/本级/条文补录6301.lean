import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《湖南省渔业条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0477feb0b3711
原文节选
第十五条（节选）　建设单位征用和个人经批准占用精养鱼池，必须按规定向县级以上人民政府渔业渔政主管部门缴纳新鱼池开发建设基金。
明示办理依据核对
-/
def check_120c656d809b_15 : Rule :=
  ⟨"建设单位征用和个人经批准占用精养鱼池，必须", false, "按规定", "向县级以上人民政府渔业渔政主管部门缴纳新鱼池开发建设基金", .rules, false⟩
theorem rule_120c656d809b_15 (e : Evidence) :
    review check_120c656d809b_15 e = .met ↔ observed check_120c656d809b_15 e :=
  met_iff check_120c656d809b_15 e
example : tests check_120c656d809b_15 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d74cc483f3b45
原文节选
第十一条（节选）　依法履行国有资源（资产）管理职能、代行国有资源（资产）管理权的单位应当按照相关规定，通过自用、共享、调剂、出租、处置等方式盘活国有资源（资产），
明示办理依据核对
-/
def check_a3755dbfc8d0_11 : Rule :=
  ⟨"依法履行国有资源（资产）管理职能、代行国有资源（资产）管理权的单位应当", false, "按照相关规定", "通过自用、共享、调剂、出租、处置等方式盘活国有资源（资产）", .rules, false⟩
theorem rule_a3755dbfc8d0_11 (e : Evidence) :
    review check_a3755dbfc8d0_11 e = .met ↔ observed check_a3755dbfc8d0_11 e :=
  met_iff check_a3755dbfc8d0_11 e
example : tests check_a3755dbfc8d0_11 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《湖南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d74cc483f3b45
原文节选
第二十六条（节选）　执收单位征收非税收入，应当按照规定向缴纳义务人开具非税收入票据。
明示办理依据核对
-/
def check_a3755dbfc8d0_26 : Rule :=
  ⟨"执收单位征收非税收入，应当", false, "按照规定", "向缴纳义务人开具非税收入票据", .rules, false⟩
theorem rule_a3755dbfc8d0_26 (e : Evidence) :
    review check_a3755dbfc8d0_26 e = .met ↔ observed check_a3755dbfc8d0_26 e :=
  met_iff check_a3755dbfc8d0_26 e
example : tests check_a3755dbfc8d0_26 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

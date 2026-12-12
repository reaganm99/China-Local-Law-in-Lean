import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《海口市万绿园保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbd81d4122142
原文节选
第六条（节选）　为完善总体规划确需变更的，应当依照法定程序，报经原批准部门审批，
明示办理依据核对
-/
def check_3e6b904af512_6 : Rule :=
  ⟨"为完善总体规划确需变更的，应当", false, "依照法定程序", "报经原批准部门审批", .process, false⟩
theorem rule_3e6b904af512_6 (e : Evidence) :
    review check_3e6b904af512_6 e = .met ↔ observed check_3e6b904af512_6 e :=
  met_iff check_3e6b904af512_6 e
example : tests check_3e6b904af512_6 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

/- 《海口市城市黄线管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c660a6f80
原文节选
第十五条（节选）　市规划、市政等行政主管部门应当按照职责分工对城市黄线的实施情况进行监督检查，
明示办理依据核对
-/
def check_4d59b310d134_15 : Rule :=
  ⟨"市规划、市政等行政主管部门应当", false, "按照职责分工", "对城市黄线的实施情况进行监督检查", .division, false⟩
theorem rule_4d59b310d134_15 (e : Evidence) :
    review check_4d59b310d134_15 e = .met ↔ observed check_4d59b310d134_15 e :=
  met_iff check_4d59b310d134_15 e
example : tests check_4d59b310d134_15 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《海口市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3e18d271ebb
原文节选
第二十二条（节选）　消防控制室值班操作人员应当按照规定取得相应等级的职业资格证书，
明示办理依据核对
-/
def check_bb1b3e249e94_22 : Rule :=
  ⟨"消防控制室值班操作人员应当", false, "按照规定", "取得相应等级的职业资格证书", .rules, false⟩
theorem rule_bb1b3e249e94_22 (e : Evidence) :
    review check_bb1b3e249e94_22 e = .met ↔ observed check_bb1b3e249e94_22 e :=
  met_iff check_bb1b3e249e94_22 e
example : tests check_bb1b3e249e94_22 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

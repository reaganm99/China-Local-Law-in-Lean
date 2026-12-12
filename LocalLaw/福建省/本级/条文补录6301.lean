import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《福建省农业投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841d5240155
原文节选
第二十七条（节选）　财政预算内、预算外农业资金应当按规定实行有偿使用或无偿使用；
明示办理依据核对
-/
def check_f9c95c2d7e41_27 : Rule :=
  ⟨"财政预算内、预算外农业资金应当", false, "按规定", "实行有偿使用或无偿使用", .rules, false⟩
theorem rule_f9c95c2d7e41_27 (e : Evidence) :
    review check_f9c95c2d7e41_27 e = .met ↔ observed check_f9c95c2d7e41_27 e :=
  met_iff check_f9c95c2d7e41_27 e
example : tests check_f9c95c2d7e41_27 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966639b9c174a6
原文节选
第十六条（节选）　取得牌、证的农业机械和持有操作（驾驶）证的人员，应当按照规定参加检验或者审验。
明示办理依据核对
-/
def check_258f51bbffcd_16 : Rule :=
  ⟨"取得牌、证的农业机械和持有操作（驾驶）证的人员，应当", false, "按照规定", "参加检验或者审验", .rules, false⟩
theorem rule_258f51bbffcd_16 (e : Evidence) :
    review check_258f51bbffcd_16 e = .met ↔ observed check_258f51bbffcd_16 e :=
  met_iff check_258f51bbffcd_16 e
example : tests check_258f51bbffcd_16 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282843616b17
原文节选
第三十九条（节选）　省人民政府及沿海设区的市、县（市、区）人民政府有关部门应当按照法定权限和程序对海岸带的保护与利用进行监督检查。
明示办理权限和程序核对
-/
def check_f2574a4b8563_39 : Rule :=
  ⟨"省人民政府及沿海设区的市、县（市、区）人民政府有关部门应当", false, "按照法定权限和程序", "对海岸带的保护与利用进行监督检查", .power, true⟩
theorem rule_f2574a4b8563_39 (e : Evidence) :
    review check_f2574a4b8563_39 e = .met ↔ observed check_f2574a4b8563_39 e :=
  met_iff check_f2574a4b8563_39 e
example : tests check_f2574a4b8563_39 =
    [.met, .deviation, .pending, .processIssue, .pending, .bothIssues, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bb53d06acd
原文节选
第二十二条（节选）　海岸工程建设项目环境影响报告书或者海洋工程建设项目海洋环境影响报告书经批准后，因工程建设项目的性质、规模、地点、生产工艺等发生变化或者防治污染、防止生态破坏的措施发生重大变动的，建设单位应当按照规定程序报批。
明示办理依据核对
-/
def check_827a225daf50_22 : Rule :=
  ⟨"海岸工程建设项目环境影响报告书或者海洋工程建设项目海洋环境影响报告书经批准后，因工程建设项目的性质、规模、地点、生产工艺等发生变化或者防治污染、防止生态破坏的措施发生重大变动的，建设单位应当", false, "按照规定程序", "报批", .process, false⟩
theorem rule_827a225daf50_22 (e : Evidence) :
    review check_827a225daf50_22 e = .met ↔ observed check_827a225daf50_22 e :=
  met_iff check_827a225daf50_22 e
example : tests check_827a225daf50_22 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

/- 《福建省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b42299b045e97
原文节选
第十九条（节选）　县级以上地方人民政府报送本级人民代表大会的预算草案应当按照规定细化，
明示办理依据核对
-/
def check_d4eef2272051_19 : Rule :=
  ⟨"县级以上地方人民政府报送本级人民代表大会的预算草案应当", false, "按照规定", "细化", .rules, false⟩
theorem rule_d4eef2272051_19 (e : Evidence) :
    review check_d4eef2272051_19 e = .met ↔ observed check_d4eef2272051_19 e :=
  met_iff check_d4eef2272051_19 e
example : tests check_d4eef2272051_19 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第十四条（节选）　食品、食品添加剂、食品相关产品经食品安全风险评估，得出不安全结论的，省人民政府食品安全监督管理部门等行政部门应当依据各自职责立即采取相应措施，
明示办理依据核对
-/
def check_13c31f72871c_14 : Rule :=
  ⟨"食品、食品添加剂、食品相关产品经食品安全风险评估，得出不安全结论的，省人民政府食品安全监督管理部门等行政部门应当", false, "依据各自职责", "立即采取相应措施", .division, false⟩
theorem rule_13c31f72871c_14 (e : Evidence) :
    review check_13c31f72871c_14 e = .met ↔ observed check_13c31f72871c_14 e :=
  met_iff check_13c31f72871c_14 e
example : tests check_13c31f72871c_14 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

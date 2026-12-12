import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《天津市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752add86eb049a
原文节选
第三十六条（节选）　燃气、电力、通信、供热、供水排水等单位，应当按照职责负责学校周边地下管线井盖的检修、检查，
明示办理依据核对
-/
def check_3812ede41d41_36 : Rule :=
  ⟨"燃气、电力、通信、供热、供水排水等单位，应当", false, "按照职责", "负责学校周边地下管线井盖的检修、检查", .division, false⟩
theorem rule_3812ede41d41_36 (e : Evidence) :
    review check_3812ede41d41_36 e = .met ↔ observed check_3812ede41d41_36 e :=
  met_iff check_3812ede41d41_36 e
example : tests check_3812ede41d41_36 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c78834096c
原文节选
第三十六条（节选）　财政拨款的机关、事业单位，应当按照规定将工会经费列入预算，
明示办理依据核对
-/
def check_e3ecc4fc9aeb_36 : Rule :=
  ⟨"财政拨款的机关、事业单位，应当", false, "按照规定", "将工会经费列入预算", .rules, false⟩
theorem rule_e3ecc4fc9aeb_36 (e : Evidence) :
    review check_e3ecc4fc9aeb_36 e = .met ↔ observed check_e3ecc4fc9aeb_36 e :=
  met_iff check_e3ecc4fc9aeb_36 e
example : tests check_e3ecc4fc9aeb_36 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01849e38d1302340
原文节选
第三十五条（节选）　标准化行政主管部门和有关行政主管部门应当依照法定职责，对团体标准和企业标准的制定和实施进行监管，
明示办理依据核对
-/
def check_59b6e4cc1dc8_35 : Rule :=
  ⟨"标准化行政主管部门和有关行政主管部门应当", false, "依照法定职责", "对团体标准和企业标准的制定和实施进行监管", .division, false⟩
theorem rule_59b6e4cc1dc8_35 (e : Evidence) :
    review check_59b6e4cc1dc8_35 e = .met ↔ observed check_59b6e4cc1dc8_35 e :=
  met_iff check_59b6e4cc1dc8_35 e
example : tests check_59b6e4cc1dc8_35 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《天津市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cabda10b2f
原文节选
第四十一条（节选）　机动车公共停车场应当按照规定在方便残疾人通行的区域设置残疾人专用停车位。
明示办理依据核对
-/
def check_f1feda06fcc4_41 : Rule :=
  ⟨"机动车公共停车场应当", false, "按照规定", "在方便残疾人通行的区域设置残疾人专用停车位", .rules, false⟩
theorem rule_f1feda06fcc4_41 (e : Evidence) :
    review check_f1feda06fcc4_41 e = .met ↔ observed check_f1feda06fcc4_41 e :=
  met_iff check_f1feda06fcc4_41 e
example : tests check_f1feda06fcc4_41 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0ca7953bfe
原文节选
第二十一条（节选）　从事制造计量器具新产品的，应当按照有关规定取得型式批准或者样机试验合格证书后，
明示办理依据核对
-/
def check_7a93d9ae69e7_21 : Rule :=
  ⟨"从事制造计量器具新产品的，应当", false, "按照有关规定", "取得型式批准或者样机试验合格证书后", .rules, false⟩
theorem rule_7a93d9ae69e7_21 (e : Evidence) :
    review check_7a93d9ae69e7_21 e = .met ↔ observed check_7a93d9ae69e7_21 e :=
  met_iff check_7a93d9ae69e7_21 e
example : tests check_7a93d9ae69e7_21 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72f66b0e0e7d
原文节选
第十条（节选）　道路运输以及道路运输相关业务经营者需要终止经营的，应当按照规定告知原许可或者备案机关，
明示办理依据核对
-/
def check_b31ded5f9ff3_10 : Rule :=
  ⟨"道路运输以及道路运输相关业务经营者需要终止经营的，应当", false, "按照规定", "告知原许可或者备案机关", .rules, false⟩
theorem rule_b31ded5f9ff3_10 (e : Evidence) :
    review check_b31ded5f9ff3_10 e = .met ↔ observed check_b31ded5f9ff3_10 e :=
  met_iff check_b31ded5f9ff3_10 e
example : tests check_b31ded5f9ff3_10 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

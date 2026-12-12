import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《固原古城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a036e7919225bb
原文节选
第十五条（节选）　发现文物的，应当立即停止施工，
立即办理
-/
def check_0f3af937d1a9_15 : Rule := ⟨.time, "发现文物的，", "立即", "停止施工"⟩
theorem rule_0f3af937d1a9_15 (e : Evidence) :
    review check_0f3af937d1a9_15 e = .complete ↔ fulfilled check_0f3af937d1a9_15 e :=
  complete_iff check_0f3af937d1a9_15 e
example : tests check_0f3af937d1a9_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《固原市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a931052a3cf6
原文节选
第二十四条（节选）　建设工程竣工后，应当及时拆除工地围挡等临时设施，
及时办理
-/
def check_dca5e18cc380_24 : Rule := ⟨.time, "建设工程竣工后，", "及时", "拆除工地围挡等临时设施"⟩
theorem rule_dca5e18cc380_24 (e : Evidence) :
    review check_dca5e18cc380_24 e = .complete ↔ fulfilled check_dca5e18cc380_24 e :=
  complete_iff check_dca5e18cc380_24 e
example : tests check_dca5e18cc380_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《固原市城市环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f6d288108bc
原文节选
第十一条（节选）　遇有降雪结冰，市、县（区）人民政府、城市管理部门、街道办事处、村（居）委会应当及时组织单位和个人清除公共区域内的积雪积冰。
及时办理
-/
def check_e7fe43f9acce_11 : Rule := ⟨.time, "遇有降雪结冰，市、县（区）人民政府、城市管理部门、街道办事处、村（居）委会", "及时", "组织单位和个人清除公共区域内的积雪积冰"⟩
theorem rule_e7fe43f9acce_11 (e : Evidence) :
    review check_e7fe43f9acce_11 e = .complete ↔ fulfilled check_e7fe43f9acce_11 e :=
  complete_iff check_e7fe43f9acce_11 e
example : tests check_e7fe43f9acce_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《固原市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a0263fc4a613a
原文节选
第十八条（节选）　市、县（区）人民政府应当定期向本级人大常委会报告文明行为促进工作开展情况。
周期办理
-/
def check_17f1a77338db_18 : Rule := ⟨.period, "市、县（区）人民政府", "定期", "向本级人大常委会报告文明行为促进工作开展情况"⟩
theorem rule_17f1a77338db_18 (e : Evidence) :
    review check_17f1a77338db_18 e = .complete ↔ fulfilled check_17f1a77338db_18 e :=
  complete_iff check_17f1a77338db_18 e
example : tests check_17f1a77338db_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《固原市河道管理保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b225e0b113aa
原文节选
第十条（节选）　市、县（区）人民政府水行政主管部门应当会同有关部门按照河道管理权限编制本级河道管理保护规划，
会同办理
-/
def check_ffc351d45fd7_10 : Rule := ⟨.joint, "市、县（区）人民政府水行政主管部门", "会同有关部门", "按照河道管理权限编制本级河道管理保护规划"⟩
theorem rule_ffc351d45fd7_10 (e : Evidence) :
    review check_ffc351d45fd7_10 e = .complete ↔ fulfilled check_ffc351d45fd7_10 e :=
  complete_iff check_ffc351d45fd7_10 e
example : tests check_ffc351d45fd7_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《固原市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652f0a96d02bc
原文节选
第十二条（节选）　接到举报的部门应当及时查处并答复举报人。
及时办理
-/
def check_a9c585dd134f_12 : Rule := ⟨.time, "接到举报的部门", "及时", "查处并答复举报人"⟩
theorem rule_a9c585dd134f_12 (e : Evidence) :
    review check_a9c585dd134f_12 e = .complete ↔ fulfilled check_a9c585dd134f_12 e :=
  complete_iff check_a9c585dd134f_12 e
example : tests check_a9c585dd134f_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《固原市移风易俗促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3c471886c81
原文节选
第十八条（节选）　市、县（区）人民政府应当按照有关规定对在推进移风易俗促进工作中作出显著成绩的单位、集体、家庭和个人进行表彰、奖励。
依指定依据办理
-/
def check_52b903b3ab1c_18 : Rule := ⟨.basis, "市、县（区）人民政府", "按照有关规定", "对在推进移风易俗促进工作中作出显著成绩的单位、集体、家庭和个人进行表彰、奖励"⟩
theorem rule_52b903b3ab1c_18 (e : Evidence) :
    review check_52b903b3ab1c_18 e = .complete ↔ fulfilled check_52b903b3ab1c_18 e :=
  complete_iff check_52b903b3ab1c_18 e
example : tests check_52b903b3ab1c_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

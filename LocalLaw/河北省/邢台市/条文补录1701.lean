import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《邢台市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e3abce54023
原文节选
第六条（节选）　市、县级人民政府应当加强对养犬管理工作的领导，
加强工作
-/
def check_b4d157941a6c_6 : Rule := ⟨"市、县级人民政府", .strengthen, "对养犬管理工作的领导"⟩
theorem rule_b4d157941a6c_6 (e : Evidence) :
    review check_b4d157941a6c_6 e = .missing ↔ gap check_b4d157941a6c_6 e :=
  gap_iff check_b4d157941a6c_6 e
example : tests check_b4d157941a6c_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邢台市古树名木保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3366a73e98
原文节选
第五条（节选）　市、县级人民政府应当加强对古树名木保护管理工作的组织领导，
加强工作
-/
def check_5a1d8e80f35b_5 : Rule := ⟨"市、县级人民政府", .strengthen, "对古树名木保护管理工作的组织领导"⟩
theorem rule_5a1d8e80f35b_5 (e : Evidence) :
    review check_5a1d8e80f35b_5 e = .missing ↔ gap check_5a1d8e80f35b_5 e :=
  gap_iff check_5a1d8e80f35b_5 e
example : tests check_5a1d8e80f35b_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邢台市城乡生活垃圾处理一体化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688352e3d11988
原文节选
第七条（节选）　市、县级人民政府应当加强生活垃圾处理的宣传教育，
加强工作
-/
def check_46c7c08395e7_7 : Rule := ⟨"市、县级人民政府", .strengthen, "生活垃圾处理的宣传教育"⟩
theorem rule_46c7c08395e7_7 (e : Evidence) :
    review check_46c7c08395e7_7 e = .missing ↔ gap check_46c7c08395e7_7 e :=
  gap_iff check_46c7c08395e7_7 e
example : tests check_46c7c08395e7_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邢台市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b736cc582548
原文节选
第十一条（节选）　城市市容和环境卫生行政主管部门和街道办事处、乡（镇）人民政府应当加强对城市市容和环境卫生责任区的监督管理，
加强工作
-/
def check_b29cbe1416e3_11 : Rule := ⟨"城市市容和环境卫生行政主管部门和街道办事处、乡（镇）人民政府", .strengthen, "对城市市容和环境卫生责任区的监督管理"⟩
theorem rule_b29cbe1416e3_11 (e : Evidence) :
    review check_b29cbe1416e3_11 e = .missing ↔ gap check_b29cbe1416e3_11 e :=
  gap_iff check_b29cbe1416e3_11 e
example : tests check_b29cbe1416e3_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邢台市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174670a67017467cf9922034a
原文节选
第七条（节选）　市、县级人民政府应当加强城镇公共供水水源和应急备用水源建设。
加强工作
-/
def check_70730fdfe497_7 : Rule := ⟨"市、县级人民政府", .strengthen, "城镇公共供水水源和应急备用水源建设"⟩
theorem rule_70730fdfe497_7 (e : Evidence) :
    review check_70730fdfe497_7 e = .missing ↔ gap check_70730fdfe497_7 e :=
  gap_iff check_70730fdfe497_7 e
example : tests check_70730fdfe497_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邢台市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a64f9a30aab
原文节选
第四条（节选）　市、县级人民政府应当加强对管辖区内河道采砂管理工作的领导，
加强工作
-/
def check_f451e0e16617_4 : Rule := ⟨"市、县级人民政府", .strengthen, "对管辖区内河道采砂管理工作的领导"⟩
theorem rule_f451e0e16617_4 (e : Evidence) :
    review check_f451e0e16617_4 e = .missing ↔ gap check_f451e0e16617_4 e :=
  gap_iff check_f451e0e16617_4 e
example : tests check_f451e0e16617_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

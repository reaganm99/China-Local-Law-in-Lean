import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《邢台市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a61162c782b73
原文节选
第五条（节选）　市、县级人民政府应当将传统村落保护纳入国民经济和社会发展规划。
纳入或列入事项
-/
def check_4c5890a747ac_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县级人民政府", "传统村落保护"⟩
theorem rule_4c5890a747ac_5 (e : Evidence) :
    review check_4c5890a747ac_5 e = .missing ↔ gap check_4c5890a747ac_5 e :=
  gap_iff check_4c5890a747ac_5 e
example : tests check_4c5890a747ac_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邢台市古树名木保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3366a73e98
原文节选
第十二条（节选）　市、县级人民政府古树名木主管部门应当建立古树名木档案，
建立或设立事项
-/
def check_5a1d8e80f35b_12 : Rule := ⟨.establish, "市、县级人民政府古树名木主管部门", "古树名木档案"⟩
theorem rule_5a1d8e80f35b_12 (e : Evidence) :
    review check_5a1d8e80f35b_12 e = .missing ↔ gap check_5a1d8e80f35b_12 e :=
  gap_iff check_5a1d8e80f35b_12 e
example : tests check_5a1d8e80f35b_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《邢台市城乡生活垃圾处理一体化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688352e3d11988
原文节选
第四条（节选）　市、县级人民政府应当将城乡生活垃圾处理工作纳入国民经济与社会发展规划，
纳入或列入事项
-/
def check_46c7c08395e7_4 : Rule := ⟨.includeIn "国民经济与社会发展规划", "市、县级人民政府", "城乡生活垃圾处理工作"⟩
theorem rule_46c7c08395e7_4 (e : Evidence) :
    review check_46c7c08395e7_4 e = .missing ↔ gap check_46c7c08395e7_4 e :=
  gap_iff check_46c7c08395e7_4 e
example : tests check_46c7c08395e7_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邢台市城乡生活垃圾处理一体化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688352e3d11988
原文节选
第二十六条（节选）　市、县、乡人民政府应当建立健全监督管理制度，
建立与健全事项
-/
def check_46c7c08395e7_26 : Rule := ⟨.both, "市、县、乡人民政府", "监督管理制度"⟩
theorem rule_46c7c08395e7_26 (e : Evidence) :
    review check_46c7c08395e7_26 e = .missing ↔ gap check_46c7c08395e7_26 e :=
  gap_iff check_46c7c08395e7_26 e
example : tests check_46c7c08395e7_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邢台市城乡生活垃圾处理一体化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688352e3d11988
原文节选
第二十九条（节选）　市、县级人民政府应当建立生活垃圾处理信息公开制度，
建立或设立事项
-/
def check_46c7c08395e7_29 : Rule := ⟨.establish, "市、县级人民政府", "生活垃圾处理信息公开制度"⟩
theorem rule_46c7c08395e7_29 (e : Evidence) :
    review check_46c7c08395e7_29 e = .missing ↔ gap check_46c7c08395e7_29 e :=
  gap_iff check_46c7c08395e7_29 e
example : tests check_46c7c08395e7_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《邢台市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f405b3a117f
原文节选
第四条（节选）　市、县级人民政府应当将供热事业纳入国土空间规划体系、国民经济和社会发展规划。
纳入或列入事项
-/
def check_80c65d310abd_4 : Rule := ⟨.includeIn "国土空间规划体系、国民经济和社会发展规划", "市、县级人民政府", "供热事业"⟩
theorem rule_80c65d310abd_4 (e : Evidence) :
    review check_80c65d310abd_4 e = .missing ↔ gap check_80c65d310abd_4 e :=
  gap_iff check_80c65d310abd_4 e
example : tests check_80c65d310abd_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邢台市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f405b3a117f
原文节选
第二十九条（节选）　市、县级人民政府应当建立健全供热应急保障制度，
建立与健全事项
-/
def check_80c65d310abd_29 : Rule := ⟨.both, "市、县级人民政府", "供热应急保障制度"⟩
theorem rule_80c65d310abd_29 (e : Evidence) :
    review check_80c65d310abd_29 e = .missing ↔ gap check_80c65d310abd_29 e :=
  gap_iff check_80c65d310abd_29 e
example : tests check_80c65d310abd_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邢台市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b736cc582548
原文节选
第四条（节选）　市、县级人民政府应当将城市市容和环境卫生事业纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_b29cbe1416e3_4 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县级人民政府", "城市市容和环境卫生事业"⟩
theorem rule_b29cbe1416e3_4 (e : Evidence) :
    review check_b29cbe1416e3_4 e = .missing ↔ gap check_b29cbe1416e3_4 e :=
  gap_iff check_b29cbe1416e3_4 e
example : tests check_b29cbe1416e3_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邢台市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174670a67017467cf9922034a
原文节选
第六条（节选）　市、县级人民政府应当将城镇供水事业纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_70730fdfe497_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县级人民政府", "城镇供水事业"⟩
theorem rule_70730fdfe497_6 (e : Evidence) :
    review check_70730fdfe497_6 e = .missing ↔ gap check_70730fdfe497_6 e :=
  gap_iff check_70730fdfe497_6 e
example : tests check_70730fdfe497_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邢台市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174670a67017467cf9922034a
原文节选
第三十九条（节选）　市、县级人民政府应当建立城镇供水应急管理制度，
建立或设立事项
-/
def check_70730fdfe497_39 : Rule := ⟨.establish, "市、县级人民政府", "城镇供水应急管理制度"⟩
theorem rule_70730fdfe497_39 (e : Evidence) :
    review check_70730fdfe497_39 e = .missing ↔ gap check_70730fdfe497_39 e :=
  gap_iff check_70730fdfe497_39 e
example : tests check_70730fdfe497_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《邢台市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3f66a03f70
原文节选
第四条（节选）　促进家庭教育发展，应当建立家庭实施、政府推动、学校指导、社会协同的工作机制。
建立或设立事项
-/
def check_bae0cf870a55_4 : Rule := ⟨.establish, "促进家庭教育发展，", "家庭实施、政府推动、学校指导、社会协同的工作机制"⟩
theorem rule_bae0cf870a55_4 (e : Evidence) :
    review check_bae0cf870a55_4 e = .missing ↔ gap check_bae0cf870a55_4 e :=
  gap_iff check_bae0cf870a55_4 e
example : tests check_bae0cf870a55_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《邢台市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3f66a03f70
原文节选
第五条（节选）　市、县级人民政府应当制定家庭教育工作专项规划，
制定文件
-/
def check_bae0cf870a55_5 : Rule := ⟨.formulate, "市、县级人民政府", "家庭教育工作专项规划"⟩
theorem rule_bae0cf870a55_5 (e : Evidence) :
    review check_bae0cf870a55_5 e = .missing ↔ gap check_bae0cf870a55_5 e :=
  gap_iff check_bae0cf870a55_5 e
example : tests check_bae0cf870a55_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《邢台市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3f66a03f70
原文节选
第三十二条（节选）　中小学校、幼儿园应当建立健全家庭教育指导服务工作制度，
建立与健全事项
-/
def check_bae0cf870a55_32 : Rule := ⟨.both, "中小学校、幼儿园", "家庭教育指导服务工作制度"⟩
theorem rule_bae0cf870a55_32 (e : Evidence) :
    review check_bae0cf870a55_32 e = .missing ↔ gap check_bae0cf870a55_32 e :=
  gap_iff check_bae0cf870a55_32 e
example : tests check_bae0cf870a55_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邢台市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172da4d1a7511de
原文节选
第八条（节选）　市、县级人民政府应当将工业遗产保护经费列入本级财政预算，
纳入或列入事项
-/
def check_fe9b8ebaac3c_8 : Rule := ⟨.includeIn "本级财政预算", "市、县级人民政府", "工业遗产保护经费"⟩
theorem rule_fe9b8ebaac3c_8 (e : Evidence) :
    review check_fe9b8ebaac3c_8 e = .missing ↔ gap check_fe9b8ebaac3c_8 e :=
  gap_iff check_fe9b8ebaac3c_8 e
example : tests check_fe9b8ebaac3c_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邢台市快递业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018edfc69dce4e85
原文节选
第八条（节选）　市、县级人民政府应当建立快递业与制造业、农业、商贸服务业以及电子商务等关联产业和业态的协同发展机制。
建立或设立事项
-/
def check_34e1cbc683f0_8 : Rule := ⟨.establish, "市、县级人民政府", "快递业与制造业、农业、商贸服务业以及电子商务等关联产业和业态的协同发展机制"⟩
theorem rule_34e1cbc683f0_8 (e : Evidence) :
    review check_34e1cbc683f0_8 e = .missing ↔ gap check_34e1cbc683f0_8 e :=
  gap_iff check_34e1cbc683f0_8 e
example : tests check_34e1cbc683f0_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《邢台市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02cc727f43b5
原文节选
第五条（节选）　市、县级人民政府领导本行政区域内的政务服务工作，应当将政务服务建设纳入本行政区域国民经济和社会发展规划，
纳入或列入事项
-/
def check_f181d0377f91_5 : Rule := ⟨.includeIn "本行政区域国民经济和社会发展规划", "市、县级人民政府领导本行政区域内的政务服务工作，", "政务服务建设"⟩
theorem rule_f181d0377f91_5 (e : Evidence) :
    review check_f181d0377f91_5 e = .missing ↔ gap check_f181d0377f91_5 e :=
  gap_iff check_f181d0377f91_5 e
example : tests check_f181d0377f91_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邢台市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02cc727f43b5
原文节选
第三十三条（节选）　市、县级人民政府应当健全完善政务服务事项容缺受理制度，
健全或完善事项
-/
def check_f181d0377f91_33 : Rule := ⟨.improve, "市、县级人民政府", "完善政务服务事项容缺受理制度"⟩
theorem rule_f181d0377f91_33 (e : Evidence) :
    review check_f181d0377f91_33 e = .missing ↔ gap check_f181d0377f91_33 e :=
  gap_iff check_f181d0377f91_33 e
example : tests check_f181d0377f91_33 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《邢台市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02cc727f43b5
原文节选
第四十九条（节选）　市、县级政务服务中心应当建立完善政务服务监测系统，
建立与健全事项
-/
def check_f181d0377f91_49 : Rule := ⟨.both, "市、县级政务服务中心", "政务服务监测系统"⟩
theorem rule_f181d0377f91_49 (e : Evidence) :
    review check_f181d0377f91_49 e = .missing ↔ gap check_f181d0377f91_49 e :=
  gap_iff check_f181d0377f91_49 e
example : tests check_f181d0377f91_49 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邢台市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02cc727f43b5
原文节选
第五十条（节选）　市、县级政务服务中心应当建立政务服务特约监督员制度，
建立或设立事项
-/
def check_f181d0377f91_50 : Rule := ⟨.establish, "市、县级政务服务中心", "政务服务特约监督员制度"⟩
theorem rule_f181d0377f91_50 (e : Evidence) :
    review check_f181d0377f91_50 e = .missing ↔ gap check_f181d0377f91_50 e :=
  gap_iff check_f181d0377f91_50 e
example : tests check_f181d0377f91_50 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《邢台市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02cc727f43b5
原文节选
第五十一条（节选）　市、县级人民政府政务服务管理部门应当建立政务服务好差评制度、第三方评估、明查暗访等多元化监督评价体系，
建立或设立事项
-/
def check_f181d0377f91_51 : Rule := ⟨.establish, "市、县级人民政府政务服务管理部门", "政务服务好差评制度、第三方评估、明查暗访等多元化监督评价体系"⟩
theorem rule_f181d0377f91_51 (e : Evidence) :
    review check_f181d0377f91_51 e = .missing ↔ gap check_f181d0377f91_51 e :=
  gap_iff check_f181d0377f91_51 e
example : tests check_f181d0377f91_51 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《邢台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056117db0e48
原文节选
第十九条（节选）　市、县级人民政府及有关部门、精神文明建设委员会及其办事机构，应当建立健全文明行为促进与保障工作长效机制，
建立与健全事项
-/
def check_21bfd8a7fbb4_19 : Rule := ⟨.both, "市、县级人民政府及有关部门、精神文明建设委员会及其办事机构，", "文明行为促进与保障工作长效机制"⟩
theorem rule_21bfd8a7fbb4_19 (e : Evidence) :
    review check_21bfd8a7fbb4_19 e = .missing ↔ gap check_21bfd8a7fbb4_19 e :=
  gap_iff check_21bfd8a7fbb4_19 e
example : tests check_21bfd8a7fbb4_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邢台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056117db0e48
原文节选
第二十九条（节选）　市、县级人民政府应当建立志愿服务、慈善公益、医学捐献、见义勇为等文明行为的激励机制，
建立或设立事项
-/
def check_21bfd8a7fbb4_29 : Rule := ⟨.establish, "市、县级人民政府", "志愿服务、慈善公益、医学捐献、见义勇为等文明行为的激励机制"⟩
theorem rule_21bfd8a7fbb4_29 (e : Evidence) :
    review check_21bfd8a7fbb4_29 e = .missing ↔ gap check_21bfd8a7fbb4_29 e :=
  gap_iff check_21bfd8a7fbb4_29 e
example : tests check_21bfd8a7fbb4_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《邢台市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a64f9a30aab
原文节选
第二十二条（节选）　市、县级人民政府应当建立联合执法机制，
建立或设立事项
-/
def check_f451e0e16617_22 : Rule := ⟨.establish, "市、县级人民政府", "联合执法机制"⟩
theorem rule_f451e0e16617_22 (e : Evidence) :
    review check_f451e0e16617_22 e = .missing ↔ gap check_f451e0e16617_22 e :=
  gap_iff check_f451e0e16617_22 e
example : tests check_f451e0e16617_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《邢台市百泉泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f1bfad0f96
原文节选
第三十七条（节选）　在百泉泉域保护范围内，市和有关县级人民政府应当建立耗水量大的产业项目限制机制。
建立或设立事项
-/
def check_256c269c871b_37 : Rule := ⟨.establish, "在百泉泉域保护范围内，市和有关县级人民政府", "耗水量大的产业项目限制机制"⟩
theorem rule_256c269c871b_37 (e : Evidence) :
    review check_256c269c871b_37 e = .missing ↔ gap check_256c269c871b_37 e :=
  gap_iff check_256c269c871b_37 e
example : tests check_256c269c871b_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《邢台市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818aa15b876041
原文节选
第五条（节选）　市、县级人民政府应当将社会信用体系建设纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_14e16e130e0d_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县级人民政府", "社会信用体系建设"⟩
theorem rule_14e16e130e0d_5 (e : Evidence) :
    review check_14e16e130e0d_5 e = .missing ↔ gap check_14e16e130e0d_5 e :=
  gap_iff check_14e16e130e0d_5 e
example : tests check_14e16e130e0d_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《邢台市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818aa15b876041
原文节选
第二十九条（节选）　市、县级人民政府应当建立健全信用承诺制度，
建立与健全事项
-/
def check_14e16e130e0d_29 : Rule := ⟨.both, "市、县级人民政府", "信用承诺制度"⟩
theorem rule_14e16e130e0d_29 (e : Evidence) :
    review check_14e16e130e0d_29 e = .missing ↔ gap check_14e16e130e0d_29 e :=
  gap_iff check_14e16e130e0d_29 e
example : tests check_14e16e130e0d_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

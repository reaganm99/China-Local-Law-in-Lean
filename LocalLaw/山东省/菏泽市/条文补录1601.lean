import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《菏泽市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc77d2465502
原文节选
第五条（节选）　市、县（区）人民政府应当将热线工作所需经费列入同级财政预算。
纳入或列入事项
-/
def check_53de64e33115_5 : Rule := ⟨.includeIn "同级财政预算", "市、县（区）人民政府", "热线工作所需经费"⟩
theorem rule_53de64e33115_5 (e : Evidence) :
    review check_53de64e33115_5 e = .missing ↔ gap check_53de64e33115_5 e :=
  gap_iff check_53de64e33115_5 e
example : tests check_53de64e33115_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《菏泽市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc77d2465502
原文节选
第二十条（节选）　承担公共服务职责的企业事业单位应当建立完善公共服务保障和应急处置等工作机制，
建立与健全事项
-/
def check_53de64e33115_20 : Rule := ⟨.both, "承担公共服务职责的企业事业单位", "公共服务保障和应急处置等工作机制"⟩
theorem rule_53de64e33115_20 (e : Evidence) :
    review check_53de64e33115_20 e = .missing ↔ gap check_53de64e33115_20 e :=
  gap_iff check_53de64e33115_20 e
example : tests check_53de64e33115_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《菏泽市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192bc77d2465502
原文节选
第二十七条（节选）　市、县（区）热线工作机构应当建立诉求事项办理综合分析制度，
建立或设立事项
-/
def check_53de64e33115_27 : Rule := ⟨.establish, "市、县（区）热线工作机构", "诉求事项办理综合分析制度"⟩
theorem rule_53de64e33115_27 (e : Evidence) :
    review check_53de64e33115_27 e = .missing ↔ gap check_53de64e33115_27 e :=
  gap_iff check_53de64e33115_27 e
example : tests check_53de64e33115_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《菏泽市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f052fd1fd2a9f
原文节选
第四条（节选）　市、县（区）人民政府应当将优化营商环境评价纳入经济社会高质量发展综合考核，
纳入或列入事项
-/
def check_0a599f01b7f1_4 : Rule := ⟨.includeIn "经济社会高质量发展综合考核", "市、县（区）人民政府", "优化营商环境评价"⟩
theorem rule_0a599f01b7f1_4 (e : Evidence) :
    review check_0a599f01b7f1_4 e = .missing ↔ gap check_0a599f01b7f1_4 e :=
  gap_iff check_0a599f01b7f1_4 e
example : tests check_0a599f01b7f1_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《菏泽市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f052fd1fd2a9f
原文节选
第十条（节选）　市、县（区）人民政府及其有关部门应当建立惠企政策服务平台，
建立或设立事项
-/
def check_0a599f01b7f1_10 : Rule := ⟨.establish, "市、县（区）人民政府及其有关部门", "惠企政策服务平台"⟩
theorem rule_0a599f01b7f1_10 (e : Evidence) :
    review check_0a599f01b7f1_10 e = .missing ↔ gap check_0a599f01b7f1_10 e :=
  gap_iff check_0a599f01b7f1_10 e
example : tests check_0a599f01b7f1_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《菏泽市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f052fd1fd2a9f
原文节选
第十八条（节选）　市、县（区）人民政府及其有关部门应当制定政务服务事项清单以及办理指南，
制定文件
-/
def check_0a599f01b7f1_18 : Rule := ⟨.formulate, "市、县（区）人民政府及其有关部门", "政务服务事项清单以及办理指南"⟩
theorem rule_0a599f01b7f1_18 (e : Evidence) :
    review check_0a599f01b7f1_18 e = .missing ↔ gap check_0a599f01b7f1_18 e :=
  gap_iff check_0a599f01b7f1_18 e
example : tests check_0a599f01b7f1_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《菏泽市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f052fd1fd2a9f
原文节选
第二十二条（节选）　市、县（区）人民政府及其有关部门应当建立政务数据资源管理和信息共享工作机制，
建立或设立事项
-/
def check_0a599f01b7f1_22 : Rule := ⟨.establish, "市、县（区）人民政府及其有关部门", "政务数据资源管理和信息共享工作机制"⟩
theorem rule_0a599f01b7f1_22 (e : Evidence) :
    review check_0a599f01b7f1_22 e = .missing ↔ gap check_0a599f01b7f1_22 e :=
  gap_iff check_0a599f01b7f1_22 e
example : tests check_0a599f01b7f1_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《菏泽市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f052fd1fd2a9f
原文节选
第三十九条（节选）　人民法院应当完善综合诉讼服务平台，
健全或完善事项
-/
def check_0a599f01b7f1_39 : Rule := ⟨.improve, "人民法院", "综合诉讼服务平台"⟩
theorem rule_0a599f01b7f1_39 (e : Evidence) :
    review check_0a599f01b7f1_39 e = .missing ↔ gap check_0a599f01b7f1_39 e :=
  gap_iff check_0a599f01b7f1_39 e
example : tests check_0a599f01b7f1_39 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《菏泽市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352026301dc8
原文节选
第六条（节选）　市、县（区）人民政府及有关部门应当将儿童友好城市建设纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_6fca230784dc_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府及有关部门", "儿童友好城市建设"⟩
theorem rule_6fca230784dc_6 (e : Evidence) :
    review check_6fca230784dc_6 e = .missing ↔ gap check_6fca230784dc_6 e :=
  gap_iff check_6fca230784dc_6 e
example : tests check_6fca230784dc_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《菏泽市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352026301dc8
原文节选
第十一条（节选）　市、县（区）人民政府应当建立健全儿童交通、溺水、跌落、烧烫伤等重点易发意外事故的预防和处置机制。
建立与健全事项
-/
def check_6fca230784dc_11 : Rule := ⟨.both, "市、县（区）人民政府", "儿童交通、溺水、跌落、烧烫伤等重点易发意外事故的预防和处置机制"⟩
theorem rule_6fca230784dc_11 (e : Evidence) :
    review check_6fca230784dc_11 e = .missing ↔ gap check_6fca230784dc_11 e :=
  gap_iff check_6fca230784dc_11 e
example : tests check_6fca230784dc_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《菏泽市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352026301dc8
原文节选
第十七条（节选）　市、县（区）人民政府应当将学前教育纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_6fca230784dc_17 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "学前教育"⟩
theorem rule_6fca230784dc_17 (e : Evidence) :
    review check_6fca230784dc_17 e = .missing ↔ gap check_6fca230784dc_17 e :=
  gap_iff check_6fca230784dc_17 e
example : tests check_6fca230784dc_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《菏泽市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352026301dc8
原文节选
第三十二条（节选）　市、县（区）人民政府承担妇女儿童工作的机构应当制定实施儿童友好城市宣传计划，
制定文件
-/
def check_6fca230784dc_32 : Rule := ⟨.formulate, "市、县（区）人民政府承担妇女儿童工作的机构", "实施儿童友好城市宣传计划"⟩
theorem rule_6fca230784dc_32 (e : Evidence) :
    review check_6fca230784dc_32 e = .missing ↔ gap check_6fca230784dc_32 e :=
  gap_iff check_6fca230784dc_32 e
example : tests check_6fca230784dc_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《菏泽市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf7c03692f5c
原文节选
第六条（节选）　市、县（区）人民政府应当将地下管线建设纳入年度城建计划，
纳入或列入事项
-/
def check_8097b877f607_6 : Rule := ⟨.includeIn "年度城建计划", "市、县（区）人民政府", "地下管线建设"⟩
theorem rule_8097b877f607_6 (e : Evidence) :
    review check_8097b877f607_6 e = .missing ↔ gap check_8097b877f607_6 e :=
  gap_iff check_8097b877f607_6 e
example : tests check_8097b877f607_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《菏泽市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016860090429131e
原文节选
第八条（节选）　市、县人民政府及其城乡规划主管部门应当建立统一的城乡规划信息公开平台，
建立或设立事项
-/
def check_9565b474d907_8 : Rule := ⟨.establish, "市、县人民政府及其城乡规划主管部门", "统一的城乡规划信息公开平台"⟩
theorem rule_9565b474d907_8 (e : Evidence) :
    review check_9565b474d907_8 e = .missing ↔ gap check_9565b474d907_8 e :=
  gap_iff check_9565b474d907_8 e
example : tests check_9565b474d907_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《菏泽市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a5a21c591a
原文节选
第四条（节选）　市、县（区）人民政府应当将城市绿化工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_599dd72c644a_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "城市绿化工作"⟩
theorem rule_599dd72c644a_4 (e : Evidence) :
    review check_599dd72c644a_4 e = .missing ↔ gap check_599dd72c644a_4 e :=
  gap_iff check_599dd72c644a_4 e
example : tests check_599dd72c644a_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《菏泽市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c54a5a21c591a
原文节选
第八条（节选）　城市绿化行政主管部门应当完善投诉举报制度，
健全或完善事项
-/
def check_599dd72c644a_8 : Rule := ⟨.improve, "城市绿化行政主管部门", "投诉举报制度"⟩
theorem rule_599dd72c644a_8 (e : Evidence) :
    review check_599dd72c644a_8 e = .missing ↔ gap check_599dd72c644a_8 e :=
  gap_iff check_599dd72c644a_8 e
example : tests check_599dd72c644a_8 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《菏泽市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246a22446b60
原文节选
第五条（节选）　市、县（区）人民政府应当将城镇容貌和环境卫生工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_8a8b041c14cb_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "城镇容貌和环境卫生工作"⟩
theorem rule_8a8b041c14cb_5 (e : Evidence) :
    review check_8a8b041c14cb_5 e = .missing ↔ gap check_8a8b041c14cb_5 e :=
  gap_iff check_8a8b041c14cb_5 e
example : tests check_8a8b041c14cb_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《菏泽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246b3d076b67
原文节选
第二十六条（节选）　市、县（区）人民政府应当制定本行政区域锅炉整治计划，
制定文件
-/
def check_27cc98f88101_26 : Rule := ⟨.formulate, "市、县（区）人民政府", "本行政区域锅炉整治计划"⟩
theorem rule_27cc98f88101_26 (e : Evidence) :
    review check_27cc98f88101_26 e = .missing ↔ gap check_27cc98f88101_26 e :=
  gap_iff check_27cc98f88101_26 e
example : tests check_27cc98f88101_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《菏泽市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246b3d076b67
原文节选
第二十七条（节选）　市、县（区）人民政府应当制定实施产业结构调整规划，
制定文件
-/
def check_27cc98f88101_27 : Rule := ⟨.formulate, "市、县（区）人民政府", "实施产业结构调整规划"⟩
theorem rule_27cc98f88101_27 (e : Evidence) :
    review check_27cc98f88101_27 e = .missing ↔ gap check_27cc98f88101_27 e :=
  gap_iff check_27cc98f88101_27 e
example : tests check_27cc98f88101_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《菏泽市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101702df653e54a12
原文节选
第十四条（节选）　市、县（区）人民政府应当将文明行为促进工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_a34fb5399ec2_14 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（区）人民政府", "文明行为促进工作"⟩
theorem rule_a34fb5399ec2_14 (e : Evidence) :
    review check_a34fb5399ec2_14 e = .missing ↔ gap check_a34fb5399ec2_14 e :=
  gap_iff check_a34fb5399ec2_14 e
example : tests check_a34fb5399ec2_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《菏泽市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246bf2106b69
原文节选
第六条（节选）　市、县（区）人民政府应当建立水环境综合整治工作机制、应急处置机制和联席会议制度，
建立或设立事项
-/
def check_0556c9396557_6 : Rule := ⟨.establish, "市、县（区）人民政府", "水环境综合整治工作机制、应急处置机制和联席会议制度"⟩
theorem rule_0556c9396557_6 (e : Evidence) :
    review check_0556c9396557_6 e = .missing ↔ gap check_0556c9396557_6 e :=
  gap_iff check_0556c9396557_6 e
example : tests check_0556c9396557_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《菏泽市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246bf2106b69
原文节选
第七条（节选）　市、县（区）、镇（乡）人民政府应当将水污染防治工作所需经费纳入本级财政预算。
纳入或列入事项
-/
def check_0556c9396557_7 : Rule := ⟨.includeIn "本级财政预算", "市、县（区）、镇（乡）人民政府", "水污染防治工作所需经费"⟩
theorem rule_0556c9396557_7 (e : Evidence) :
    review check_0556c9396557_7 e = .missing ↔ gap check_0556c9396557_7 e :=
  gap_iff check_0556c9396557_7 e
example : tests check_0556c9396557_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《菏泽市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0246bf2106b69
原文节选
第二十五条（节选）　市、县（区）、镇（乡）人民政府应当将污水处理费纳入财政预算管理，
纳入或列入事项
-/
def check_0556c9396557_25 : Rule := ⟨.includeIn "财政预算管理", "市、县（区）、镇（乡）人民政府", "污水处理费"⟩
theorem rule_0556c9396557_25 (e : Evidence) :
    review check_0556c9396557_25 e = .missing ↔ gap check_0556c9396557_25 e :=
  gap_iff check_0556c9396557_25 e
example : tests check_0556c9396557_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《菏泽市黄河水资源节约集约利用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11904934fd5
原文节选
第十四条（节选）　市、县（区）人民政府应当建立完善再生水利用的体制机制，
建立与健全事项
-/
def check_dcde4a77fc55_14 : Rule := ⟨.both, "市、县（区）人民政府", "再生水利用的体制机制"⟩
theorem rule_dcde4a77fc55_14 (e : Evidence) :
    review check_dcde4a77fc55_14 e = .missing ↔ gap check_dcde4a77fc55_14 e :=
  gap_iff check_dcde4a77fc55_14 e
example : tests check_dcde4a77fc55_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《菏泽市黄河水资源节约集约利用促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11904934fd5
原文节选
第十五条（节选）　市、县（区）人民政府水行政主管部门、黄河河务部门和其他有关部门应当建立执法协调机制，
建立或设立事项
-/
def check_dcde4a77fc55_15 : Rule := ⟨.establish, "市、县（区）人民政府水行政主管部门、黄河河务部门和其他有关部门", "执法协调机制"⟩
theorem rule_dcde4a77fc55_15 (e : Evidence) :
    review check_dcde4a77fc55_15 e = .missing ↔ gap check_dcde4a77fc55_15 e :=
  gap_iff check_dcde4a77fc55_15 e
example : tests check_dcde4a77fc55_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

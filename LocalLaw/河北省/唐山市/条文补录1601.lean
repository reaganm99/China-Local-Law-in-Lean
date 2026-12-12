import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《唐山市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04a598856185
原文节选
第三十六条（节选）　市12345热线主管机关应当建立领导干部现场办公制度，
建立或设立事项
-/
def check_1880feb9a82f_36 : Rule := ⟨.establish, "市12345热线主管机关", "领导干部现场办公制度"⟩
theorem rule_1880feb9a82f_36 (e : Evidence) :
    review check_1880feb9a82f_36 e = .missing ↔ gap check_1880feb9a82f_36 e :=
  gap_iff check_1880feb9a82f_36 e
example : tests check_1880feb9a82f_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04a598856185
原文节选
第四十二条（节选）　市12345热线工作机构应当建立健全数据分析制度，
建立与健全事项
-/
def check_1880feb9a82f_42 : Rule := ⟨.both, "市12345热线工作机构", "数据分析制度"⟩
theorem rule_1880feb9a82f_42 (e : Evidence) :
    review check_1880feb9a82f_42 e = .missing ↔ gap check_1880feb9a82f_42 e :=
  gap_iff check_1880feb9a82f_42 e
example : tests check_1880feb9a82f_42 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市中国北方瓷都振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae053c9d75eb
原文节选
第十一条（节选）　列入名录的不可移动陶瓷文化资源仍在生产、使用的，所有人、管理人和使用人应当建立生产、使用档案，
建立或设立事项
-/
def check_138f7bc1137a_11 : Rule := ⟨.establish, "列入名录的不可移动陶瓷文化资源仍在生产、使用的，所有人、管理人和使用人", "生产、使用档案"⟩
theorem rule_138f7bc1137a_11 (e : Evidence) :
    review check_138f7bc1137a_11 e = .missing ↔ gap check_138f7bc1137a_11 e :=
  gap_iff check_138f7bc1137a_11 e
example : tests check_138f7bc1137a_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b4636c6c3754
原文节选
第十三条（节选）　海航、海关、商务、海事、边检等部门应当建立跨部门、跨区域的口岸管理协调机制，
建立或设立事项
-/
def check_e0e297951f33_13 : Rule := ⟨.establish, "海航、海关、商务、海事、边检等部门", "跨部门、跨区域的口岸管理协调机制"⟩
theorem rule_e0e297951f33_13 (e : Evidence) :
    review check_e0e297951f33_13 e = .missing ↔ gap check_e0e297951f33_13 e :=
  gap_iff check_e0e297951f33_13 e
example : tests check_e0e297951f33_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b4636c6c3754
原文节选
第二十二条（节选）　市、县级人民政府和有关部门应当健全完善公共法律服务体系，
健全或完善事项
-/
def check_e0e297951f33_22 : Rule := ⟨.improve, "市、县级人民政府和有关部门", "完善公共法律服务体系"⟩
theorem rule_e0e297951f33_22 (e : Evidence) :
    review check_e0e297951f33_22 e = .missing ↔ gap check_e0e297951f33_22 e :=
  gap_iff check_e0e297951f33_22 e
example : tests check_e0e297951f33_22 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文节选
第六条（节选）　市、县级人民政府应当将全域旅游发展纳入目标考核体系，
纳入或列入事项
-/
def check_7d91180beef9_6 : Rule := ⟨.includeIn "目标考核体系", "市、县级人民政府", "全域旅游发展"⟩
theorem rule_7d91180beef9_6 (e : Evidence) :
    review check_7d91180beef9_6 e = .missing ↔ gap check_7d91180beef9_6 e :=
  gap_iff check_7d91180beef9_6 e
example : tests check_7d91180beef9_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8d9f5a10ed0
原文节选
第四条（节选）　市、县级人民政府应当将出租汽车行业纳入综合交通运输体系，
纳入或列入事项
-/
def check_339beb2e424b_4 : Rule := ⟨.includeIn "综合交通运输体系", "市、县级人民政府", "出租汽车行业"⟩
theorem rule_339beb2e424b_4 (e : Evidence) :
    review check_339beb2e424b_4 e = .missing ↔ gap check_339beb2e424b_4 e :=
  gap_iff check_339beb2e424b_4 e
example : tests check_339beb2e424b_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第六条（节选）　制定城乡规划应当编制各类专项规划，
编制文件
-/
def check_67ab0d795a1d_6 : Rule := ⟨.compile, "制定城乡规划", "各类专项规划"⟩
theorem rule_67ab0d795a1d_6 (e : Evidence) :
    review check_67ab0d795a1d_6 e = .missing ↔ gap check_67ab0d795a1d_6 e :=
  gap_iff check_67ab0d795a1d_6 e
example : tests check_67ab0d795a1d_6 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《唐山市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024ec4d71788
原文节选
第四条（节选）　市、县级人民政府应当将城市市容和环境卫生事业纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_2c9bd2872cb0_4 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县级人民政府", "城市市容和环境卫生事业"⟩
theorem rule_2c9bd2872cb0_4 (e : Evidence) :
    review check_2c9bd2872cb0_4 e = .missing ↔ gap check_2c9bd2872cb0_4 e :=
  gap_iff check_2c9bd2872cb0_4 e
example : tests check_2c9bd2872cb0_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b024ec4d71788
原文节选
第二十四条（节选）　市、县级人民政府应当建立健全城市生活垃圾分类制度，
建立与健全事项
-/
def check_2c9bd2872cb0_24 : Rule := ⟨.both, "市、县级人民政府", "城市生活垃圾分类制度"⟩
theorem rule_2c9bd2872cb0_24 (e : Evidence) :
    review check_2c9bd2872cb0_24 e = .missing ↔ gap check_2c9bd2872cb0_24 e :=
  gap_iff check_2c9bd2872cb0_24 e
example : tests check_2c9bd2872cb0_24 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2e1bea3fee
原文节选
第六条（节选）　市、县级人民政府应当将工业遗产保护经费列入本级财政预算。
纳入或列入事项
-/
def check_ea45c1d5c9d0_6 : Rule := ⟨.includeIn "本级财政预算", "市、县级人民政府", "工业遗产保护经费"⟩
theorem rule_ea45c1d5c9d0_6 (e : Evidence) :
    review check_ea45c1d5c9d0_6 e = .missing ↔ gap check_ea45c1d5c9d0_6 e :=
  gap_iff check_ea45c1d5c9d0_6 e
example : tests check_ea45c1d5c9d0_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2e1bea3fee
原文节选
第十八条（节选）　工业遗产保护责任人应当建立完备的工业遗产档案，
建立或设立事项
-/
def check_ea45c1d5c9d0_18 : Rule := ⟨.establish, "工业遗产保护责任人", "完备的工业遗产档案"⟩
theorem rule_ea45c1d5c9d0_18 (e : Evidence) :
    review check_ea45c1d5c9d0_18 e = .missing ↔ gap check_ea45c1d5c9d0_18 e :=
  gap_iff check_ea45c1d5c9d0_18 e
example : tests check_ea45c1d5c9d0_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c593f5d7f
原文节选
第五条（节选）　市及各县（市）区应当设立志愿服务指导委员会，
建立或设立事项
-/
def check_871dc37d252a_5 : Rule := ⟨.establish, "市及各县（市）区", "志愿服务指导委员会"⟩
theorem rule_871dc37d252a_5 (e : Evidence) :
    review check_871dc37d252a_5 e = .missing ↔ gap check_871dc37d252a_5 e :=
  gap_iff check_871dc37d252a_5 e
example : tests check_871dc37d252a_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
原文节选
第四十一条（节选）　房地产、公安、市场监管、税务等部门应当建立房屋租赁管理协作和信息共享机制，
建立或设立事项
-/
def check_988c0010ec3c_41 : Rule := ⟨.establish, "房地产、公安、市场监管、税务等部门", "房屋租赁管理协作和信息共享机制"⟩
theorem rule_988c0010ec3c_41 (e : Evidence) :
    review check_988c0010ec3c_41 e = .missing ↔ gap check_988c0010ec3c_41 e :=
  gap_iff check_988c0010ec3c_41 e
example : tests check_988c0010ec3c_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c109907ee24e9
原文节选
第八条（节选）　市、县级人民政府应当将文明行为促进工作纳入国民经济和社会发展规划及年度计划，
纳入或列入事项
-/
def check_0630051f09c8_8 : Rule := ⟨.includeIn "国民经济和社会发展规划及年度计划", "市、县级人民政府", "文明行为促进工作"⟩
theorem rule_0630051f09c8_8 (e : Evidence) :
    review check_0630051f09c8_8 e = .missing ↔ gap check_0630051f09c8_8 e :=
  gap_iff check_0630051f09c8_8 e
example : tests check_0630051f09c8_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c109907ee24e9
原文节选
第十五条（节选）　住房和城乡建设、自然资源和规划、生态环境、水利等部门应当将文明行为促进工作纳入各自管理职责范围，
纳入或列入事项
-/
def check_0630051f09c8_15 : Rule := ⟨.includeIn "各自管理职责范围", "住房和城乡建设、自然资源和规划、生态环境、水利等部门", "文明行为促进工作"⟩
theorem rule_0630051f09c8_15 (e : Evidence) :
    review check_0630051f09c8_15 e = .missing ↔ gap check_0630051f09c8_15 e :=
  gap_iff check_0630051f09c8_15 e
example : tests check_0630051f09c8_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c109907ee24e9
原文节选
第十九条（节选）　行政审批、公共资源交易、公用事业以及金融、邮政、通信、医院、交通、宾馆、商业零售等窗口服务行业应当制定优质服务标准和行业规范，
制定文件
-/
def check_0630051f09c8_19 : Rule := ⟨.formulate, "行政审批、公共资源交易、公用事业以及金融、邮政、通信、医院、交通、宾馆、商业零售等窗口服务行业", "优质服务标准和行业规范"⟩
theorem rule_0630051f09c8_19 (e : Evidence) :
    review check_0630051f09c8_19 e = .missing ↔ gap check_0630051f09c8_19 e :=
  gap_iff check_0630051f09c8_19 e
example : tests check_0630051f09c8_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c109907ee24e9
原文节选
第二十一条（节选）　报刊杂志、广播电视、网络等公共媒体应当建立媒体监督机制，
建立或设立事项
-/
def check_0630051f09c8_21 : Rule := ⟨.establish, "报刊杂志、广播电视、网络等公共媒体", "媒体监督机制"⟩
theorem rule_0630051f09c8_21 (e : Evidence) :
    review check_0630051f09c8_21 e = .missing ↔ gap check_0630051f09c8_21 e :=
  gap_iff check_0630051f09c8_21 e
example : tests check_0630051f09c8_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c109907ee24e9
原文节选
第三十五条（节选）　市、县级人民政府应当建立健全文明行为促进工作目标责任制和考评制度，
建立与健全事项
-/
def check_0630051f09c8_35 : Rule := ⟨.both, "市、县级人民政府", "文明行为促进工作目标责任制和考评制度"⟩
theorem rule_0630051f09c8_35 (e : Evidence) :
    review check_0630051f09c8_35 e = .missing ↔ gap check_0630051f09c8_35 e :=
  gap_iff check_0630051f09c8_35 e
example : tests check_0630051f09c8_35 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c109907ee24e9
原文节选
第三十六条（节选）　市、县级精神文明建设委员会的办事机构、各有关行政主管部门及单位应当建立健全本地区、本系统文明行为评估体系，
建立与健全事项
-/
def check_0630051f09c8_36 : Rule := ⟨.both, "市、县级精神文明建设委员会的办事机构、各有关行政主管部门及单位", "本地区、本系统文明行为评估体系"⟩
theorem rule_0630051f09c8_36 (e : Evidence) :
    review check_0630051f09c8_36 e = .missing ↔ gap check_0630051f09c8_36 e :=
  gap_iff check_0630051f09c8_36 e
example : tests check_0630051f09c8_36 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c109907ee24e9
原文节选
第三十八条（节选）　市、县级人民政府以及有关部门应当建立健全文明行为先进人物褒奖制度及其困难帮扶制度。
建立与健全事项
-/
def check_0630051f09c8_38 : Rule := ⟨.both, "市、县级人民政府以及有关部门", "文明行为先进人物褒奖制度及其困难帮扶制度"⟩
theorem rule_0630051f09c8_38 (e : Evidence) :
    review check_0630051f09c8_38 e = .missing ↔ gap check_0630051f09c8_38 e :=
  gap_iff check_0630051f09c8_38 e
example : tests check_0630051f09c8_38 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874aa3c3294
原文节选
第四条（节选）　市、县（市）区人民政府应当将文物的保护管理、修缮维护、收购、奖励等项文物事业经费和文物基本建设投资列入本级财政预算。
纳入或列入事项
-/
def check_c63d367dcba8_4 : Rule := ⟨.includeIn "本级财政预算", "市、县（市）区人民政府", "文物的保护管理、修缮维护、收购、奖励等项文物事业经费和文物基本建设投资"⟩
theorem rule_c63d367dcba8_4 (e : Evidence) :
    review check_c63d367dcba8_4 e = .missing ↔ gap check_c63d367dcba8_4 e :=
  gap_iff check_c63d367dcba8_4 e
example : tests check_c63d367dcba8_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市档案工作管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b06285c18
原文节选
第四条（节选）　市、县（市、区）人民政府应当将档案事业列入国民经济和社会发展计划，
纳入或列入事项
-/
def check_1ee9238dac74_4 : Rule := ⟨.includeIn "国民经济和社会发展计划", "市、县（市、区）人民政府", "档案事业"⟩
theorem rule_1ee9238dac74_4 (e : Evidence) :
    review check_1ee9238dac74_4 e = .missing ↔ gap check_1ee9238dac74_4 e :=
  gap_iff check_1ee9238dac74_4 e
example : tests check_1ee9238dac74_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市港口条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc5a5b21b0cce
原文节选
第三十三条（节选）　港口设施所在地县、区人民政府（开发区管理委员会）应当制定生产安全事故应急救援预案，
制定文件
-/
def check_931d96bd138a_33 : Rule := ⟨.formulate, "港口设施所在地县、区人民政府（开发区管理委员会）", "生产安全事故应急救援预案"⟩
theorem rule_931d96bd138a_33 (e : Evidence) :
    review check_931d96bd138a_33 e = .missing ↔ gap check_931d96bd138a_33 e :=
  gap_iff check_931d96bd138a_33 e
example : tests check_931d96bd138a_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文节选
第四条（节选）　县级人民政府应当建立保障机制，
建立或设立事项
-/
def check_25c00395baee_4 : Rule := ⟨.establish, "县级人民政府", "保障机制"⟩
theorem rule_25c00395baee_4 (e : Evidence) :
    review check_25c00395baee_4 e = .missing ↔ gap check_25c00395baee_4 e :=
  gap_iff check_25c00395baee_4 e
example : tests check_25c00395baee_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763f26d15d3d
原文节选
第十六条（节选）　发展改革、生态环境等有关部门应当制定绿色发展和绿色生活行动指南，
制定文件
-/
def check_f9474c35c808_16 : Rule := ⟨.formulate, "发展改革、生态环境等有关部门", "绿色发展和绿色生活行动指南"⟩
theorem rule_f9474c35c808_16 (e : Evidence) :
    review check_f9474c35c808_16 e = .missing ↔ gap check_f9474c35c808_16 e :=
  gap_iff check_f9474c35c808_16 e
example : tests check_f9474c35c808_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763f26d15d3d
原文节选
第四十二条（节选）　市、县级人民政府及其有关部门应当建立生态环境新闻发布机制，
建立或设立事项
-/
def check_f9474c35c808_42 : Rule := ⟨.establish, "市、县级人民政府及其有关部门", "生态环境新闻发布机制"⟩
theorem rule_f9474c35c808_42 (e : Evidence) :
    review check_f9474c35c808_42 e = .missing ↔ gap check_f9474c35c808_42 e :=
  gap_iff check_f9474c35c808_42 e
example : tests check_f9474c35c808_42 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市社会信用建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca51f37746b74
原文节选
第十四条（节选）　市、县级人民政府应当建立健全公共信用信息平台，
建立与健全事项
-/
def check_a34b40b41280_14 : Rule := ⟨.both, "市、县级人民政府", "公共信用信息平台"⟩
theorem rule_a34b40b41280_14 (e : Evidence) :
    review check_a34b40b41280_14 e = .missing ↔ gap check_a34b40b41280_14 e :=
  gap_iff check_a34b40b41280_14 e
example : tests check_a34b40b41280_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市社会信用建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca51f37746b74
原文节选
第三十七条（节选）　公共信用信息提供主体应当建立失信风险预判预警机制，
建立或设立事项
-/
def check_a34b40b41280_37 : Rule := ⟨.establish, "公共信用信息提供主体", "失信风险预判预警机制"⟩
theorem rule_a34b40b41280_37 (e : Evidence) :
    review check_a34b40b41280_37 e = .missing ↔ gap check_a34b40b41280_37 e :=
  gap_iff check_a34b40b41280_37 e
example : tests check_a34b40b41280_37 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市职工工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408117609674d
原文节选
第五条（节选）　市、县（市）区人民政府应当把建立工资集体协商制度和促进职工工资正常增长纳入本地经济社会发展总体规划，
纳入或列入事项
-/
def check_eebbfd0624f9_5 : Rule := ⟨.includeIn "本地经济社会发展总体规划", "市、县（市）区人民政府", "建立工资集体协商制度和促进职工工资正常增长"⟩
theorem rule_eebbfd0624f9_5 (e : Evidence) :
    review check_eebbfd0624f9_5 e = .missing ↔ gap check_eebbfd0624f9_5 e :=
  gap_iff check_eebbfd0624f9_5 e
example : tests check_eebbfd0624f9_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市节约用水若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00698ae5214
原文节选
第十三条（节选）　机关、学校、医院、宾馆、车站、机场、文化场馆、高速公路服务区等公共机构和场所应当建立健全节水管理制度，
建立与健全事项
-/
def check_70c5c3eef338_13 : Rule := ⟨.both, "机关、学校、医院、宾馆、车站、机场、文化场馆、高速公路服务区等公共机构和场所", "节水管理制度"⟩
theorem rule_70c5c3eef338_13 (e : Evidence) :
    review check_70c5c3eef338_13 e = .missing ↔ gap check_70c5c3eef338_13 e :=
  gap_iff check_70c5c3eef338_13 e
example : tests check_70c5c3eef338_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01979abcace43d40
原文节选
第四条（节选）　市、县（市、区）人民政府应当将邮政业发展纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_6489091798a8_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "邮政业发展"⟩
theorem rule_6489091798a8_4 (e : Evidence) :
    review check_6489091798a8_4 e = .missing ↔ gap check_6489091798a8_4 e :=
  gap_iff check_6489091798a8_4 e
example : tests check_6489091798a8_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市防灾减灾救灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179072293905d31
原文节选
第五条（节选）　市、县级人民政府应当将防灾减灾救灾工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_bd806be771ec_5 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县级人民政府", "防灾减灾救灾工作"⟩
theorem rule_bd806be771ec_5 (e : Evidence) :
    review check_bd806be771ec_5 e = .missing ↔ gap check_bd806be771ec_5 e :=
  gap_iff check_bd806be771ec_5 e
example : tests check_bd806be771ec_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市防灾减灾救灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179072293905d31
原文节选
第八条（节选）　学校、幼儿园应当将防灾减灾救灾知识和避险逃生、自救互救技能纳入公共安全教学内容，
纳入或列入事项
-/
def check_bd806be771ec_8 : Rule := ⟨.includeIn "公共安全教学内容", "学校、幼儿园", "防灾减灾救灾知识和避险逃生、自救互救技能"⟩
theorem rule_bd806be771ec_8 (e : Evidence) :
    review check_bd806be771ec_8 e = .missing ↔ gap check_bd806be771ec_8 e :=
  gap_iff check_bd806be771ec_8 e
example : tests check_bd806be771ec_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市防灾减灾救灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179072293905d31
原文节选
第二十一条（节选）　各级人民政府及其有关部门、村（居）民委员会以及相关企事业单位应当建立应急值班制度，
建立或设立事项
-/
def check_bd806be771ec_21 : Rule := ⟨.establish, "各级人民政府及其有关部门、村（居）民委员会以及相关企事业单位", "应急值班制度"⟩
theorem rule_bd806be771ec_21 (e : Evidence) :
    review check_bd806be771ec_21 e = .missing ↔ gap check_bd806be771ec_21 e :=
  gap_iff check_bd806be771ec_21 e
example : tests check_bd806be771ec_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市防灾减灾救灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179072293905d31
原文节选
第三十九条（节选）　市、县级人民政府应当建立健全重大自然灾害新闻发布制度，
建立与健全事项
-/
def check_bd806be771ec_39 : Rule := ⟨.both, "市、县级人民政府", "重大自然灾害新闻发布制度"⟩
theorem rule_bd806be771ec_39 (e : Evidence) :
    review check_bd806be771ec_39 e = .missing ↔ gap check_bd806be771ec_39 e :=
  gap_iff check_bd806be771ec_39 e
example : tests check_bd806be771ec_39 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abd17a36917
原文节选
第四条（节选）　市、县（市、区）人民政府应当将防震减灾工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_514c960d3cd1_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "防震减灾工作"⟩
theorem rule_514c960d3cd1_4 (e : Evidence) :
    review check_514c960d3cd1_4 e = .missing ↔ gap check_514c960d3cd1_4 e :=
  gap_iff check_514c960d3cd1_4 e
example : tests check_514c960d3cd1_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abd17a36917
原文节选
第四十三条（节选）　市、县（市、区）人民政府有关部门应当建立健全防震减灾宣传教育长效机制，
建立与健全事项
-/
def check_514c960d3cd1_43 : Rule := ⟨.both, "市、县（市、区）人民政府有关部门", "防震减灾宣传教育长效机制"⟩
theorem rule_514c960d3cd1_43 (e : Evidence) :
    review check_514c960d3cd1_43 e = .missing ↔ gap check_514c960d3cd1_43 e :=
  gap_iff check_514c960d3cd1_43 e
example : tests check_514c960d3cd1_43 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abd17a36917
原文节选
第四十六条（节选）　市、县（市、区）人民政府应当将科普教育基地、地震遗址、遗迹日常维护、运行资金纳入本级年度防震减灾工作预算。
纳入或列入事项
-/
def check_514c960d3cd1_46 : Rule := ⟨.includeIn "本级年度防震减灾工作预算", "市、县（市、区）人民政府", "科普教育基地、地震遗址、遗迹日常维护、运行资金"⟩
theorem rule_514c960d3cd1_46 (e : Evidence) :
    review check_514c960d3cd1_46 e = .missing ↔ gap check_514c960d3cd1_46 e :=
  gap_iff check_514c960d3cd1_46 e
example : tests check_514c960d3cd1_46 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市集中式饮用水水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abbfde36903
原文节选
第六条（节选）　市、县级人民政府应当建立健全饮用水水源生态保护补偿机制，
建立与健全事项
-/
def check_481b91635ff2_6 : Rule := ⟨.both, "市、县级人民政府", "饮用水水源生态保护补偿机制"⟩
theorem rule_481b91635ff2_6 (e : Evidence) :
    review check_481b91635ff2_6 e = .missing ↔ gap check_481b91635ff2_6 e :=
  gap_iff check_481b91635ff2_6 e
example : tests check_481b91635ff2_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c18a2e181f
原文节选
第四条（节选）　市、县级应当建立健全预防未成年人犯罪工作协调机制，
建立与健全事项
-/
def check_81ba530044de_4 : Rule := ⟨.both, "市、县级", "预防未成年人犯罪工作协调机制"⟩
theorem rule_81ba530044de_4 (e : Evidence) :
    review check_81ba530044de_4 e = .missing ↔ gap check_81ba530044de_4 e :=
  gap_iff check_81ba530044de_4 e
example : tests check_81ba530044de_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

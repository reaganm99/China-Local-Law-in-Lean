import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《唐山市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04a598856185
原文节选
第四十条（节选）　市、县级人民政府应当加强12345热线工作机构队伍建设，
加强工作
-/
def check_1880feb9a82f_40 : Rule := ⟨"市、县级人民政府", .strengthen, "12345热线工作机构队伍建设"⟩
theorem rule_1880feb9a82f_40 (e : Evidence) :
    review check_1880feb9a82f_40 e = .missing ↔ gap check_1880feb9a82f_40 e :=
  gap_iff check_1880feb9a82f_40 e
example : tests check_1880feb9a82f_40 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04a598856185
原文节选
第四十一条（节选）　市12345热线工作机构应当加强智能化建设，
加强工作
-/
def check_1880feb9a82f_41 : Rule := ⟨"市12345热线工作机构", .strengthen, "智能化建设"⟩
theorem rule_1880feb9a82f_41 (e : Evidence) :
    review check_1880feb9a82f_41 e = .missing ↔ gap check_1880feb9a82f_41 e :=
  gap_iff check_1880feb9a82f_41 e
example : tests check_1880feb9a82f_41 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市中国北方瓷都振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae053c9d75eb
原文节选
第四条（节选）　市、县级人民政府应当加强对中国北方瓷都振兴工作的组织领导，
加强工作
-/
def check_138f7bc1137a_4 : Rule := ⟨"市、县级人民政府", .strengthen, "对中国北方瓷都振兴工作的组织领导"⟩
theorem rule_138f7bc1137a_4 (e : Evidence) :
    review check_138f7bc1137a_4 e = .missing ↔ gap check_138f7bc1137a_4 e :=
  gap_iff check_138f7bc1137a_4 e
example : tests check_138f7bc1137a_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b4636c6c3754
原文节选
第十四条（节选）　市、县级人民政府应当加强政银企合作，
加强工作
-/
def check_e0e297951f33_14 : Rule := ⟨"市、县级人民政府", .strengthen, "政银企合作"⟩
theorem rule_e0e297951f33_14 (e : Evidence) :
    review check_e0e297951f33_14 e = .missing ↔ gap check_e0e297951f33_14 e :=
  gap_iff check_e0e297951f33_14 e
example : tests check_e0e297951f33_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文节选
第七条（节选）　市、县级人民政府旅游主管部门应当加强域内旅游业与北京、天津旅游业的协同发展，
加强工作
-/
def check_7d91180beef9_7 : Rule := ⟨"市、县级人民政府旅游主管部门", .strengthen, "域内旅游业与北京、天津旅游业的协同发展"⟩
theorem rule_7d91180beef9_7 (e : Evidence) :
    review check_7d91180beef9_7 e = .missing ↔ gap check_7d91180beef9_7 e :=
  gap_iff check_7d91180beef9_7 e
example : tests check_7d91180beef9_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd244c7cb4a1b
原文节选
第二十四条（节选）　市、县级旅游主管部门应当加强旅游信息网络建设，
加强工作
-/
def check_7d91180beef9_24 : Rule := ⟨"市、县级旅游主管部门", .strengthen, "旅游信息网络建设"⟩
theorem rule_7d91180beef9_24 (e : Evidence) :
    review check_7d91180beef9_24 e = .missing ↔ gap check_7d91180beef9_24 e :=
  gap_iff check_7d91180beef9_24 e
example : tests check_7d91180beef9_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca27cbf87232
原文节选
第二十一条（节选）　市、县级人民政府应当加强地名文化遗产保护，
加强工作
-/
def check_314aa3062457_21 : Rule := ⟨"市、县级人民政府", .strengthen, "地名文化遗产保护"⟩
theorem rule_314aa3062457_21 (e : Evidence) :
    review check_314aa3062457_21 e = .missing ↔ gap check_314aa3062457_21 e :=
  gap_iff check_314aa3062457_21 e
example : tests check_314aa3062457_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca52536ad6bc1
原文节选
第二十九条（节选）　市、县级人民政府应当加强对城市绿地系统规划、城市绿线划定以及实施情况的监督检查。
加强工作
-/
def check_5a6112abb562_29 : Rule := ⟨"市、县级人民政府", .strengthen, "对城市绿地系统规划、城市绿线划定以及实施情况的监督检查"⟩
theorem rule_5a6112abb562_29 (e : Evidence) :
    review check_5a6112abb562_29 e = .missing ↔ gap check_5a6112abb562_29 e :=
  gap_iff check_5a6112abb562_29 e
example : tests check_5a6112abb562_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2e1bea3fee
原文节选
第二十二条（节选）　市、县级人民政府应当加强对工业遗产的宣传报道和传播推广，
加强工作
-/
def check_ea45c1d5c9d0_22 : Rule := ⟨"市、县级人民政府", .strengthen, "对工业遗产的宣传报道和传播推广"⟩
theorem rule_ea45c1d5c9d0_22 (e : Evidence) :
    review check_ea45c1d5c9d0_22 e = .missing ↔ gap check_ea45c1d5c9d0_22 e :=
  gap_iff check_ea45c1d5c9d0_22 e
example : tests check_ea45c1d5c9d0_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市截瘫疗养院保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4f164e1001
原文节选
第十一条（节选）　路南区人民政府应当加强对截瘫疗养院的属地保护，
加强工作
-/
def check_b49eaeb42fd1_11 : Rule := ⟨"路南区人民政府", .strengthen, "对截瘫疗养院的属地保护"⟩
theorem rule_b49eaeb42fd1_11 (e : Evidence) :
    review check_b49eaeb42fd1_11 e = .missing ↔ gap check_b49eaeb42fd1_11 e :=
  gap_iff check_b49eaeb42fd1_11 e
example : tests check_b49eaeb42fd1_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
原文节选
第六条（节选）　房地产交易管理机构应当加强信息服务与监管平台建设，
加强工作
-/
def check_988c0010ec3c_6 : Rule := ⟨"房地产交易管理机构", .strengthen, "信息服务与监管平台建设"⟩
theorem rule_988c0010ec3c_6 (e : Evidence) :
    review check_988c0010ec3c_6 e = .missing ↔ gap check_988c0010ec3c_6 e :=
  gap_iff check_988c0010ec3c_6 e
example : tests check_988c0010ec3c_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c109907ee24e9
原文节选
第十一条（节选）　文化和旅游、体育行政主管部门应当加强文化馆、图书馆、美术馆、影剧院、博物馆、纪念馆、景区、体育场馆等公共文化体育设施建设、服务与管理，
加强工作
-/
def check_0630051f09c8_11 : Rule := ⟨"文化和旅游、体育行政主管部门", .strengthen, "文化馆、图书馆、美术馆、影剧院、博物馆、纪念馆、景区、体育场馆等公共文化体育设施建设、服务与管理"⟩
theorem rule_0630051f09c8_11 (e : Evidence) :
    review check_0630051f09c8_11 e = .missing ↔ gap check_0630051f09c8_11 e :=
  gap_iff check_0630051f09c8_11 e
example : tests check_0630051f09c8_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874aa3c3294
原文节选
第十四条（节选）　市、县（市）区文物收藏单位应当加强文物库房建设。
加强工作
-/
def check_c63d367dcba8_14 : Rule := ⟨"市、县（市）区文物收藏单位", .strengthen, "文物库房建设"⟩
theorem rule_c63d367dcba8_14 (e : Evidence) :
    review check_c63d367dcba8_14 e = .missing ↔ gap check_c63d367dcba8_14 e :=
  gap_iff check_c63d367dcba8_14 e
example : tests check_c63d367dcba8_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市港口条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc5a5b21b0cce
原文节选
第二十五条（节选）　市人民政府应当加强对口岸工作的统筹协调，
加强工作
-/
def check_931d96bd138a_25 : Rule := ⟨"市人民政府", .strengthen, "对口岸工作的统筹协调"⟩
theorem rule_931d96bd138a_25 (e : Evidence) :
    review check_931d96bd138a_25 e = .missing ↔ gap check_931d96bd138a_25 e :=
  gap_iff check_931d96bd138a_25 e
example : tests check_931d96bd138a_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191692378853070
原文节选
第二十三条（节选）　卫生健康主管部门应当加强健康教育与健康促进的培训和监测评价，
加强工作
-/
def check_7a147b275d23_23 : Rule := ⟨"卫生健康主管部门", .strengthen, "健康教育与健康促进的培训和监测评价"⟩
theorem rule_7a147b275d23_23 (e : Evidence) :
    review check_7a147b275d23_23 e = .missing ↔ gap check_7a147b275d23_23 e :=
  gap_iff check_7a147b275d23_23 e
example : tests check_7a147b275d23_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0242909812c4
原文节选
第十三条（节选）　市住房城乡建设主管部门应当加强物业服务企业培育引导，
加强工作
-/
def check_25c00395baee_13 : Rule := ⟨"市住房城乡建设主管部门", .strengthen, "物业服务企业培育引导"⟩
theorem rule_25c00395baee_13 (e : Evidence) :
    review check_25c00395baee_13 e = .missing ↔ gap check_25c00395baee_13 e :=
  gap_iff check_25c00395baee_13 e
example : tests check_25c00395baee_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185763f26d15d3d
原文节选
第十八条（节选）　农业农村部门应当加强对农业清洁生产的指导、推动和监督，
加强工作
-/
def check_f9474c35c808_18 : Rule := ⟨"农业农村部门", .strengthen, "对农业清洁生产的指导、推动和监督"⟩
theorem rule_f9474c35c808_18 (e : Evidence) :
    review check_f9474c35c808_18 e = .missing ↔ gap check_f9474c35c808_18 e :=
  gap_iff check_f9474c35c808_18 e
example : tests check_f9474c35c808_18 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市社会信用建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca51f37746b74
原文节选
第四条（节选）　市、县级人民政府应当加强对社会信用建设工作的领导，
加强工作
-/
def check_a34b40b41280_4 : Rule := ⟨"市、县级人民政府", .strengthen, "对社会信用建设工作的领导"⟩
theorem rule_a34b40b41280_4 (e : Evidence) :
    review check_a34b40b41280_4 e = .missing ↔ gap check_a34b40b41280_4 e :=
  gap_iff check_a34b40b41280_4 e
example : tests check_a34b40b41280_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市节约用水若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00698ae5214
原文节选
第三条（节选）　市、县级人民政府应当加强对节约用水工作的领导，
加强工作
-/
def check_70c5c3eef338_3 : Rule := ⟨"市、县级人民政府", .strengthen, "对节约用水工作的领导"⟩
theorem rule_70c5c3eef338_3 (e : Evidence) :
    review check_70c5c3eef338_3 e = .missing ↔ gap check_70c5c3eef338_3 e :=
  gap_iff check_70c5c3eef338_3 e
example : tests check_70c5c3eef338_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市节约用水若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00698ae5214
原文节选
第十条（节选）　各级人民政府应当加强农田水利基础设施建设，
加强工作
-/
def check_70c5c3eef338_10 : Rule := ⟨"各级人民政府", .strengthen, "农田水利基础设施建设"⟩
theorem rule_70c5c3eef338_10 (e : Evidence) :
    review check_70c5c3eef338_10 e = .missing ↔ gap check_70c5c3eef338_10 e :=
  gap_iff check_70c5c3eef338_10 e
example : tests check_70c5c3eef338_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市节约用水若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ed00698ae5214
原文节选
第十四条（节选）　物业服务人应当加强绿化节水，
加强工作
-/
def check_70c5c3eef338_14 : Rule := ⟨"物业服务人", .strengthen, "绿化节水"⟩
theorem rule_70c5c3eef338_14 (e : Evidence) :
    review check_70c5c3eef338_14 e = .missing ↔ gap check_70c5c3eef338_14 e :=
  gap_iff check_70c5c3eef338_14 e
example : tests check_70c5c3eef338_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市防灾减灾救灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179072293905d31
原文节选
第十条（节选）　市、县级人民政府防灾减灾救灾委员会应当组织成员单位编制本行政区域综合防灾减灾救灾规划，
组织活动
-/
def check_bd806be771ec_10 : Rule := ⟨"市、县级人民政府防灾减灾救灾委员会", .organize, "成员单位编制本行政区域综合防灾减灾救灾规划"⟩
theorem rule_bd806be771ec_10 (e : Evidence) :
    review check_bd806be771ec_10 e = .missing ↔ gap check_bd806be771ec_10 e :=
  gap_iff check_bd806be771ec_10 e
example : tests check_bd806be771ec_10 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《唐山市防灾减灾救灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179072293905d31
原文节选
第三十六条（节选）　市、县级人民政府应当组织应急管理、电力、通信、石油、供水、交通运输、公安、水利、卫生健康等部门和单位启动抢险救灾应急联动机制和应急保障机制，
组织活动
-/
def check_bd806be771ec_36 : Rule := ⟨"市、县级人民政府", .organize, "应急管理、电力、通信、石油、供水、交通运输、公安、水利、卫生健康等部门和单位启动抢险救灾应急联动机制和应急保障机制"⟩
theorem rule_bd806be771ec_36 (e : Evidence) :
    review check_bd806be771ec_36 e = .missing ↔ gap check_bd806be771ec_36 e :=
  gap_iff check_bd806be771ec_36 e
example : tests check_bd806be771ec_36 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《唐山市防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abd17a36917
原文节选
第四十四条（节选）　市、县（市、区）人民政府应当加强防震减灾文化建设，
加强工作
-/
def check_514c960d3cd1_44 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "防震减灾文化建设"⟩
theorem rule_514c960d3cd1_44 (e : Evidence) :
    review check_514c960d3cd1_44 e = .missing ↔ gap check_514c960d3cd1_44 e :=
  gap_iff check_514c960d3cd1_44 e
example : tests check_514c960d3cd1_44 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《唐山市集中式饮用水水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abbfde36903
原文节选
第二十六条（节选）　市、县级人民政府应当加强饮用水水源污染事故应急处置工作，
加强工作
-/
def check_481b91635ff2_26 : Rule := ⟨"市、县级人民政府", .strengthen, "饮用水水源污染事故应急处置工作"⟩
theorem rule_481b91635ff2_26 (e : Evidence) :
    review check_481b91635ff2_26 e = .missing ↔ gap check_481b91635ff2_26 e :=
  gap_iff check_481b91635ff2_26 e
example : tests check_481b91635ff2_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

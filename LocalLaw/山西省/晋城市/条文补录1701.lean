import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《晋城市全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f6030b7dd4ae0
原文节选
第三十八条（节选）　市、县（市、区）人民政府应当加强旅游公路、旅游村镇、旅游景区周边环境美化、污水垃圾处理、服务管理等工作，
加强工作
-/
def check_97b272618250_38 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "旅游公路、旅游村镇、旅游景区周边环境美化、污水垃圾处理、服务管理等工作"⟩
theorem rule_97b272618250_38 (e : Evidence) :
    review check_97b272618250_38 e = .missing ↔ gap check_97b272618250_38 e :=
  gap_iff check_97b272618250_38 e
example : tests check_97b272618250_38 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《晋城市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd3fe11fc5d47
原文节选
第六条（节选）　市、县（市、区）人民政府及其相关部门、供水单位应当组织开展供用水安全和节约用水宣传教育，
组织开展活动
-/
def check_5800c291cb21_6 : Rule := ⟨"市、县（市、区）人民政府及其相关部门、供水单位", .organizeConduct, "供用水安全和节约用水宣传教育"⟩
theorem rule_5800c291cb21_6 (e : Evidence) :
    review check_5800c291cb21_6 e = .missing ↔ gap check_5800c291cb21_6 e :=
  gap_iff check_5800c291cb21_6 e
example : tests check_5800c291cb21_6 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《晋城市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd3fe11fc5d47
原文节选
第三十二条（节选）　市、县（市、区）人民政府应当组织编制饮用水安全突发事件应急预案。
组织活动
-/
def check_5800c291cb21_32 : Rule := ⟨"市、县（市、区）人民政府", .organize, "编制饮用水安全突发事件应急预案"⟩
theorem rule_5800c291cb21_32 (e : Evidence) :
    review check_5800c291cb21_32 e = .missing ↔ gap check_5800c291cb21_32 e :=
  gap_iff check_5800c291cb21_32 e
example : tests check_5800c291cb21_32 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《晋城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171066187cb777a
原文节选
第八条（节选）　市、县（市、区）人民政府应当组织城乡规划主管部门、城市绿化主管部门共同编制城市绿化规划，
组织活动
-/
def check_2d6f0502d85c_8 : Rule := ⟨"市、县（市、区）人民政府", .organize, "城乡规划主管部门、城市绿化主管部门共同编制城市绿化规划"⟩
theorem rule_2d6f0502d85c_8 (e : Evidence) :
    review check_2d6f0502d85c_8 e = .missing ↔ gap check_2d6f0502d85c_8 e :=
  gap_iff check_2d6f0502d85c_8 e
example : tests check_2d6f0502d85c_8 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《晋城市基层医疗卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a510063219eb
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对基层医疗卫生服务事业的领导，
加强工作
-/
def check_e566fd6e885a_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对基层医疗卫生服务事业的领导"⟩
theorem rule_e566fd6e885a_4 (e : Evidence) :
    review check_e566fd6e885a_4 e = .missing ↔ gap check_e566fd6e885a_4 e :=
  gap_iff check_e566fd6e885a_4 e
example : tests check_e566fd6e885a_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《晋城市基层医疗卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a510063219eb
原文节选
第二十条（节选）　市、县（市、区）人民政府应当加强乡镇卫生院住院服务能力建设，
加强工作
-/
def check_e566fd6e885a_20 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "乡镇卫生院住院服务能力建设"⟩
theorem rule_e566fd6e885a_20 (e : Evidence) :
    review check_e566fd6e885a_20 e = .missing ↔ gap check_e566fd6e885a_20 e :=
  gap_iff check_e566fd6e885a_20 e
example : tests check_e566fd6e885a_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《晋城市基层医疗卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a510063219eb
原文节选
第四十一条（节选）　市、县（市、区）人民政府卫生健康主管部门应当加强对基层医疗卫生机构及其从业人员的监督管理，
加强工作
-/
def check_e566fd6e885a_41 : Rule := ⟨"市、县（市、区）人民政府卫生健康主管部门", .strengthen, "对基层医疗卫生机构及其从业人员的监督管理"⟩
theorem rule_e566fd6e885a_41 (e : Evidence) :
    review check_e566fd6e885a_41 e = .missing ↔ gap check_e566fd6e885a_41 e :=
  gap_iff check_e566fd6e885a_41 e
example : tests check_e566fd6e885a_41 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《晋城市基层医疗卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a510063219eb
原文节选
第四十二条（节选）　市、县（市、区）人民政府医疗保障主管部门应当加强对基本医疗保险基金的监督管理，
加强工作
-/
def check_e566fd6e885a_42 : Rule := ⟨"市、县（市、区）人民政府医疗保障主管部门", .strengthen, "对基本医疗保险基金的监督管理"⟩
theorem rule_e566fd6e885a_42 (e : Evidence) :
    review check_e566fd6e885a_42 e = .missing ↔ gap check_e566fd6e885a_42 e :=
  gap_iff check_e566fd6e885a_42 e
example : tests check_e566fd6e885a_42 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《晋城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a948df60337
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当加强商品煤和成品油管理，
加强工作
-/
def check_4a6dbf91c731_21 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "商品煤和成品油管理"⟩
theorem rule_4a6dbf91c731_21 (e : Evidence) :
    review check_4a6dbf91c731_21 e = .missing ↔ gap check_4a6dbf91c731_21 e :=
  gap_iff check_4a6dbf91c731_21 e
example : tests check_4a6dbf91c731_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《晋城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748a948df60337
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当加强城中村、城乡结合部和农村地区散煤治理，
加强工作
-/
def check_4a6dbf91c731_26 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "城中村、城乡结合部和农村地区散煤治理"⟩
theorem rule_4a6dbf91c731_26 (e : Evidence) :
    review check_4a6dbf91c731_26 e = .missing ↔ gap check_4a6dbf91c731_26 e :=
  gap_iff check_4a6dbf91c731_26 e
example : tests check_4a6dbf91c731_26 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《晋城市太行古堡群保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e825301694bc332f01e33
原文节选
第七条（节选）　市、县（市、区）人民政府及其相关部门应当加强古堡保护的宣传教育工作，
加强工作
-/
def check_ac4325271650_7 : Rule := ⟨"市、县（市、区）人民政府及其相关部门", .strengthen, "古堡保护的宣传教育工作"⟩
theorem rule_ac4325271650_7 (e : Evidence) :
    review check_ac4325271650_7 e = .missing ↔ gap check_ac4325271650_7 e :=
  gap_iff check_ac4325271650_7 e
example : tests check_ac4325271650_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《晋城市延河泉域和三姑泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860acdab7335f0
原文节选
第六条（节选）　市、县（市、区）人民政府应当加强对延河泉域、三姑泉域水资源保护工作的领导，
加强工作
-/
def check_9391715c42a3_6 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对延河泉域、三姑泉域水资源保护工作的领导"⟩
theorem rule_9391715c42a3_6 (e : Evidence) :
    review check_9391715c42a3_6 e = .missing ↔ gap check_9391715c42a3_6 e :=
  gap_iff check_9391715c42a3_6 e
example : tests check_9391715c42a3_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《晋城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018518dffcb355c4
原文节选
第八条（节选）　市、县（市）人民政府应当组织建设城市智慧停车管理信息系统，
组织活动
-/
def check_75f9b2eea2da_8 : Rule := ⟨"市、县（市）人民政府", .organize, "建设城市智慧停车管理信息系统"⟩
theorem rule_75f9b2eea2da_8 (e : Evidence) :
    review check_75f9b2eea2da_8 e = .missing ↔ gap check_75f9b2eea2da_8 e :=
  gap_iff check_75f9b2eea2da_8 e
example : tests check_75f9b2eea2da_8 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《晋城市沁河流域生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305955d3c7780
原文节选
第三十九条（节选）　市、县（市、区）人民政府应当加强沁河流域内的水源涵养林、人工湿地、沿河植被缓冲带和隔离带等生态保护与修复工程建设。
加强工作
-/
def check_597826c4111f_39 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "沁河流域内的水源涵养林、人工湿地、沿河植被缓冲带和隔离带等生态保护与修复工程建设"⟩
theorem rule_597826c4111f_39 (e : Evidence) :
    review check_597826c4111f_39 e = .missing ↔ gap check_597826c4111f_39 e :=
  gap_iff check_597826c4111f_39 e
example : tests check_597826c4111f_39 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《晋城市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186058093f80739
原文节选
第五十五条（节选）　街道办事处、乡（镇）人民政府应当组织居（村）民委员会、业主委员会、业主代表等对辖区内物业服务人进行满意度测评和服务质量考核，
组织活动
-/
def check_c1de956f4ed7_55 : Rule := ⟨"街道办事处、乡（镇）人民政府", .organize, "居（村）民委员会、业主委员会、业主代表等对辖区内物业服务人进行满意度测评和服务质量考核"⟩
theorem rule_c1de956f4ed7_55 (e : Evidence) :
    review check_c1de956f4ed7_55 e = .missing ↔ gap check_c1de956f4ed7_55 e :=
  gap_iff check_c1de956f4ed7_55 e
example : tests check_c1de956f4ed7_55 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《晋城市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693b10c1825e6
原文节选
第三十六条（节选）　市、县(市、区)人民政府应当组织交通运输、住房和城乡建设、公安机关交通管理等部门，
组织活动
-/
def check_148d9875ddd9_36 : Rule := ⟨"市、县(市、区)人民政府", .organize, "交通运输、住房和城乡建设、公安机关交通管理等部门"⟩
theorem rule_148d9875ddd9_36 (e : Evidence) :
    review check_148d9875ddd9_36 e = .missing ↔ gap check_148d9875ddd9_36 e :=
  gap_iff check_148d9875ddd9_36 e
example : tests check_148d9875ddd9_36 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《晋城市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693b10c1825e6
原文节选
第三十八条（节选）　市、县（市、区）人民政府和有关部门应当组织开展电动车道路交通安全、消防安全法律、法规的宣传，
组织开展活动
-/
def check_148d9875ddd9_38 : Rule := ⟨"市、县（市、区）人民政府和有关部门", .organizeConduct, "电动车道路交通安全、消防安全法律、法规的宣传"⟩
theorem rule_148d9875ddd9_38 (e : Evidence) :
    review check_148d9875ddd9_38 e = .missing ↔ gap check_148d9875ddd9_38 e :=
  gap_iff check_148d9875ddd9_38 e
example : tests check_148d9875ddd9_38 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement

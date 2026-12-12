import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《宁波市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e8d192cc5
原文节选
第二十八条（节选）　违反本条例规定，有关法律、法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_459260f1d5f9_28 : Rule := ⟨"违反本条例规定，", "有关法律、法规", "已有处罚规定", .penalty⟩
theorem rule_459260f1d5f9_28 (e : Evidence) :
    review check_459260f1d5f9_28 e = .refer ↔ directs check_459260f1d5f9_28 e :=
  refer_iff check_459260f1d5f9_28 e
example : tests check_459260f1d5f9_28 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第八十六条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_b4d71d310d83_86 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_b4d71d310d83_86 (e : Evidence) :
    review check_b4d71d310d83_86 e = .refer ↔ directs check_b4d71d310d83_86 e :=
  refer_iff check_b4d71d310d83_86 e
example : tests check_b4d71d310d83_86 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市余姚江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905e181b32358a
原文节选
第二十九条（节选）　违反本条例规定，法律、行政法规和省的地方性法规已有规定的，从其规定。
已有规定转致核对
-/
def check_9ffaadf3ac04_29 : Rule := ⟨"违反本条例规定，", "法律、行政法规和省的地方性法规", "已有规定", .existing⟩
theorem rule_9ffaadf3ac04_29 (e : Evidence) :
    review check_9ffaadf3ac04_29 e = .refer ↔ directs check_9ffaadf3ac04_29 e :=
  refer_iff check_9ffaadf3ac04_29 e
example : tests check_9ffaadf3ac04_29 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市供水和节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e597a590569b
原文节选
第四十二条（节选）　违反本条例规定的行为，相关法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_6a34b440c0dd_42 : Rule := ⟨"违反本条例规定的行为，", "相关法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_6a34b440c0dd_42 (e : Evidence) :
    review check_6a34b440c0dd_42 e = .refer ↔ directs check_6a34b440c0dd_42 e :=
  refer_iff check_6a34b440c0dd_42 e
example : tests check_6a34b440c0dd_42 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aae224b6e7d76
原文节选
第四十一条（节选）　违反本条例规定，相关法律、行政法规、省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_9278970dc434_41 : Rule := ⟨"违反本条例规定，", "相关法律、行政法规、省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_9278970dc434_41 (e : Evidence) :
    review check_9278970dc434_41 e = .refer ↔ directs check_9278970dc434_41 e :=
  refer_iff check_9278970dc434_41 e
example : tests check_9278970dc434_41 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101804ef8f5bf71f5
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_d560f8826a40_33 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_d560f8826a40_33 (e : Evidence) :
    review check_d560f8826a40_33 e = .refer ↔ directs check_d560f8826a40_33 e :=
  refer_iff check_d560f8826a40_33 e
example : tests check_d560f8826a40_33 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a6b9dc45ff
原文节选
第四十条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_51ede8742c23_40 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_51ede8742c23_40 (e : Evidence) :
    review check_51ede8742c23_40 e = .refer ↔ directs check_51ede8742c23_40 e :=
  refer_iff check_51ede8742c23_40 e
example : tests check_51ede8742c23_40 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文节选
第二条（节选）　在历史文化名城、街区、名镇、名村以及历史建筑保护和管理中涉及文物保护单位、文物保护点、世界文化遗产、非物质文化遗产、古树名木等的保护，法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_584f3ba643b1_2 : Rule := ⟨"在历史文化名城、街区、名镇、名村以及历史建筑保护和管理中涉及文物保护单位、文物保护点、世界文化遗产、非物质文化遗产、古树名木等的保护，", "法律、法规", "另有规定", .alternative⟩
theorem rule_584f3ba643b1_2 (e : Evidence) :
    review check_584f3ba643b1_2 e = .refer ↔ directs check_584f3ba643b1_2 e :=
  refer_iff check_584f3ba643b1_2 e
example : tests check_584f3ba643b1_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文节选
第五十六条（节选）　违反本条例规定，相关法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_584f3ba643b1_56 : Rule := ⟨"违反本条例规定，", "相关法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_584f3ba643b1_56 (e : Evidence) :
    review check_584f3ba643b1_56 e = .refer ↔ directs check_584f3ba643b1_56 e :=
  refer_iff check_584f3ba643b1_56 e
example : tests check_584f3ba643b1_56 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市古树名木保护规定》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a75e5313874
原文节选
第二十五条（节选）　违反本规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_e3bf2e6c2ac3_25 : Rule := ⟨"违反本规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_e3bf2e6c2ac3_25 (e : Evidence) :
    review check_e3bf2e6c2ac3_25 e = .refer ↔ directs check_e3bf2e6c2ac3_25 e :=
  refer_iff check_e3bf2e6c2ac3_25 e
example : tests check_e3bf2e6c2ac3_25 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文节选
第十七条（节选）　国家和省对总体规划、详细规划和相关专项规划编制与审批另有规定的，从其规定。
另有规定转致核对
-/
def check_b3a1bd18e58b_17 : Rule := ⟨"", "国家和省对总体规划、详细规划和相关专项规划编制与审批", "另有规定", .alternative⟩
theorem rule_b3a1bd18e58b_17 (e : Evidence) :
    review check_b3a1bd18e58b_17 e = .refer ↔ directs check_b3a1bd18e58b_17 e :=
  refer_iff check_b3a1bd18e58b_17 e
example : tests check_b3a1bd18e58b_17 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0439b772792
原文节选
第二条（节选）　国家和省对海域等地名管理另有规定的，从其规定。
另有规定转致核对
-/
def check_f0863ea7d5ca_2 : Rule := ⟨"", "国家和省对海域等地名管理", "另有规定", .alternative⟩
theorem rule_f0863ea7d5ca_2 (e : Evidence) :
    review check_f0863ea7d5ca_2 e = .refer ↔ directs check_f0863ea7d5ca_2 e :=
  refer_iff check_f0863ea7d5ca_2 e
example : tests check_f0863ea7d5ca_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0439b772792
原文节选
第四十一条（节选）　违反本条例规定，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_f0863ea7d5ca_41 : Rule := ⟨"违反本条例规定，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_f0863ea7d5ca_41 (e : Evidence) :
    review check_f0863ea7d5ca_41 e = .refer ↔ directs check_f0863ea7d5ca_41 e :=
  refer_iff check_f0863ea7d5ca_41 e
example : tests check_f0863ea7d5ca_41 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a1ea9245ce
原文节选
第二十五条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_17b46ae77474_25 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_17b46ae77474_25 (e : Evidence) :
    review check_17b46ae77474_25 e = .refer ↔ directs check_17b46ae77474_25 e :=
  refer_iff check_17b46ae77474_25 e
example : tests check_17b46ae77474_25 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cb95d233f37
原文节选
第四十三条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_13ec7d6d111d_43 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_13ec7d6d111d_43 (e : Evidence) :
    review check_13ec7d6d111d_43 e = .refer ↔ directs check_13ec7d6d111d_43 e :=
  refer_iff check_13ec7d6d111d_43 e
example : tests check_13ec7d6d111d_43 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市宗教活动场所管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017bbdfe9b225aef
原文节选
第二十五条（节选）　违反本办法规定，有关法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_674c77bc9eb8_25 : Rule := ⟨"违反本办法规定，", "有关法律、法规", "已有法律责任规定", .liability⟩
theorem rule_674c77bc9eb8_25 (e : Evidence) :
    review check_674c77bc9eb8_25 e = .refer ↔ directs check_674c77bc9eb8_25 e :=
  refer_iff check_674c77bc9eb8_25 e
example : tests check_674c77bc9eb8_25 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e1bf32c5e
原文节选
第二条（节选）　城市道路停车泊位、排水设施和河道设施等设施管理，相关法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_d9814042bbfa_2 : Rule := ⟨"城市道路停车泊位、排水设施和河道设施等设施管理，", "相关法律、法规", "另有规定", .alternative⟩
theorem rule_d9814042bbfa_2 (e : Evidence) :
    review check_d9814042bbfa_2 e = .refer ↔ directs check_d9814042bbfa_2 e :=
  refer_iff check_d9814042bbfa_2 e
example : tests check_d9814042bbfa_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804adfea7a3fdd
原文节选
第四十四条（节选）　违反本条例规定，相关法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_4308aac2db1e_44 : Rule := ⟨"违反本条例规定，", "相关法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_4308aac2db1e_44 (e : Evidence) :
    review check_4308aac2db1e_44 e = .refer ↔ directs check_4308aac2db1e_44 e :=
  refer_iff check_4308aac2db1e_44 e
example : tests check_4308aac2db1e_44 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d
原文节选
第四十九条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_1c9aab94460e_49 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_1c9aab94460e_49 (e : Evidence) :
    review check_1c9aab94460e_49 e = .refer ↔ directs check_1c9aab94460e_49 e :=
  refer_iff check_1c9aab94460e_49 e
example : tests check_1c9aab94460e_49 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f4b76ec2bff
原文节选
第三十四条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_f432637d663b_34 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_f432637d663b_34 (e : Evidence) :
    review check_f432637d663b_34 e = .refer ↔ directs check_f432637d663b_34 e :=
  refer_iff check_f432637d663b_34 e
example : tests check_f432637d663b_34 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de170062d0f0d
原文节选
第二十三条（节选）　违反本条例规定，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_d3bba3643b31_23 : Rule := ⟨"违反本条例规定，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_d3bba3643b31_23 (e : Evidence) :
    review check_d3bba3643b31_23 e = .refer ↔ directs check_d3bba3643b31_23 e :=
  refer_iff check_d3bba3643b31_23 e
example : tests check_d3bba3643b31_23 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市数据应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdcafb132b95
原文节选
第十五条（节选）　法律、法规和国家另有规定的，从其规定。
另有规定转致核对
-/
def check_17a0f069791d_15 : Rule := ⟨"", "法律、法规和国家", "另有规定", .alternative⟩
theorem rule_17a0f069791d_15 (e : Evidence) :
    review check_17a0f069791d_15 e = .refer ↔ directs check_17a0f069791d_15 e :=
  refer_iff check_17a0f069791d_15 e
example : tests check_17a0f069791d_15 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900b6a73b396b
原文节选
第三十二条（节选）　违反本条例规定实施不文明行为，其他法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_c76c2ac3b521_32 : Rule := ⟨"违反本条例规定实施不文明行为，", "其他法律、法规", "已有法律责任规定", .liability⟩
theorem rule_c76c2ac3b521_32 (e : Evidence) :
    review check_c76c2ac3b521_32 e = .refer ↔ directs check_c76c2ac3b521_32 e :=
  refer_iff check_c76c2ac3b521_32 e
example : tests check_c76c2ac3b521_32 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市旅游景区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e532e4eba
原文节选
第二条（节选）　风景名胜区、旅游度假区的规划、建设和管理，法律、法规另有规定的，从其规定。
另有规定转致核对
-/
def check_3973bc4a6843_2 : Rule := ⟨"风景名胜区、旅游度假区的规划、建设和管理，", "法律、法规", "另有规定", .alternative⟩
theorem rule_3973bc4a6843_2 (e : Evidence) :
    review check_3973bc4a6843_2 e = .refer ↔ directs check_3973bc4a6843_2 e :=
  refer_iff check_3973bc4a6843_2 e
example : tests check_3973bc4a6843_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市河道管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1e327f3224fe
原文节选
第二条（节选）　《宁波市甬江奉化江余姚江河道管理条例》对甬江、奉化江、余姚江河道管理已有规定的，从其规定。
已有规定转致核对
-/
def check_4b613b7f200e_2 : Rule := ⟨"", "《宁波市甬江奉化江余姚江河道管理条例》对甬江、奉化江、余姚江河道管理", "已有规定", .existing⟩
theorem rule_4b613b7f200e_2 (e : Evidence) :
    review check_4b613b7f200e_2 e = .refer ↔ directs check_4b613b7f200e_2 e :=
  refer_iff check_4b613b7f200e_2 e
example : tests check_4b613b7f200e_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市献血条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801731383ea5829d1
原文节选
第二十九条（节选）　违反本条例规定的行为，有关法律、法规已有行政处罚规定的，从其规定。
处罚转致核对
-/
def check_34e2718ac47e_29 : Rule := ⟨"违反本条例规定的行为，", "有关法律、法规", "已有行政处罚规定", .penalty⟩
theorem rule_34e2718ac47e_29 (e : Evidence) :
    review check_34e2718ac47e_29 e = .refer ↔ directs check_34e2718ac47e_29 e :=
  refer_iff check_34e2718ac47e_29 e
example : tests check_34e2718ac47e_29 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市生产经营单位安全生产主体责任规定》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fca67be44a98
原文节选
第二十七条（节选）　违反本规定的行为，相关法律、行政法规、省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_5502998de470_27 : Rule := ⟨"违反本规定的行为，", "相关法律、行政法规、省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_5502998de470_27 (e : Evidence) :
    review check_5502998de470_27 e = .refer ↔ directs check_5502998de470_27 e :=
  refer_iff check_5502998de470_27 e
example : tests check_5502998de470_27 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c238d565e351f
原文节选
第四十九条（节选）　违反本条例规定的行为，其他法律、法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_1532cc55f251_49 : Rule := ⟨"违反本条例规定的行为，", "其他法律、法规", "已有法律责任规定", .liability⟩
theorem rule_1532cc55f251_49 (e : Evidence) :
    review check_1532cc55f251_49 e = .refer ↔ directs check_1532cc55f251_49 e :=
  refer_iff check_1532cc55f251_49 e
example : tests check_1532cc55f251_49 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964828f46c199c
原文节选
第四十条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_0e4e72e7324c_40 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_0e4e72e7324c_40 (e : Evidence) :
    review check_0e4e72e7324c_40 e = .refer ↔ directs check_0e4e72e7324c_40 e :=
  refer_iff check_0e4e72e7324c_40 e
example : tests check_0e4e72e7324c_40 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e5a326ec56f4
原文节选
第二条（节选）　法律、行政法规和省的地方性法规另有规定的，从其规定。
另有规定转致核对
-/
def check_ad1ef6f1b9bd_2 : Rule := ⟨"", "法律、行政法规和省的地方性法规", "另有规定", .alternative⟩
theorem rule_ad1ef6f1b9bd_2 (e : Evidence) :
    review check_ad1ef6f1b9bd_2 e = .refer ↔ directs check_ad1ef6f1b9bd_2 e :=
  refer_iff check_ad1ef6f1b9bd_2 e
example : tests check_ad1ef6f1b9bd_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e5a326ec56f4
原文节选
第四十一条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_ad1ef6f1b9bd_41 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_ad1ef6f1b9bd_41 (e : Evidence) :
    review check_ad1ef6f1b9bd_41 e = .refer ↔ directs check_ad1ef6f1b9bd_41 e :=
  refer_iff check_ad1ef6f1b9bd_41 e
example : tests check_ad1ef6f1b9bd_41 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第六十二条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_934c12544aa9_62 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_934c12544aa9_62 (e : Evidence) :
    review check_934c12544aa9_62 e = .refer ↔ directs check_934c12544aa9_62 e :=
  refer_iff check_934c12544aa9_62 e
example : tests check_934c12544aa9_62 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市终身教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b5c044c44
原文节选
第二条（节选）　《宁波市职工教育条例》对职工教育另有规定的，从其规定。
另有规定转致核对
-/
def check_c6d7483ef278_2 : Rule := ⟨"", "《宁波市职工教育条例》对职工教育", "另有规定", .alternative⟩
theorem rule_c6d7483ef278_2 (e : Evidence) :
    review check_c6d7483ef278_2 e = .refer ↔ directs check_c6d7483ef278_2 e :=
  refer_iff check_c6d7483ef278_2 e
example : tests check_c6d7483ef278_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市职业技能培训条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be4a9df5e2275
原文节选
第三十八条（节选）　违反本条例规定，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_f6abd23a9fe9_38 : Rule := ⟨"违反本条例规定，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_f6abd23a9fe9_38 (e : Evidence) :
    review check_f6abd23a9fe9_38 e = .refer ↔ directs check_f6abd23a9fe9_38 e :=
  refer_iff check_f6abd23a9fe9_38 e
example : tests check_f6abd23a9fe9_38 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a835d1b09f0
原文节选
第四十二条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_459dbc8a5f25_42 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_459dbc8a5f25_42 (e : Evidence) :
    review check_459dbc8a5f25_42 e = .refer ↔ directs check_459dbc8a5f25_42 e :=
  refer_iff check_459dbc8a5f25_42 e
example : tests check_459dbc8a5f25_42 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c23883ae63515
原文节选
第九条（节选）　国家和省对注册登记另有规定的，从其规定。
另有规定转致核对
-/
def check_019cb12078a6_9 : Rule := ⟨"", "国家和省对注册登记", "另有规定", .alternative⟩
theorem rule_019cb12078a6_9 (e : Evidence) :
    review check_019cb12078a6_9 e = .refer ↔ directs check_019cb12078a6_9 e :=
  refer_iff check_019cb12078a6_9 e
example : tests check_019cb12078a6_9 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804ae93097625b
原文节选
第二十三条（节选）　违反本条例规定的行为，法律、行政法规和省的地方性法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_518174251823_23 : Rule := ⟨"违反本条例规定的行为，", "法律、行政法规和省的地方性法规", "已有法律责任规定", .liability⟩
theorem rule_518174251823_23 (e : Evidence) :
    review check_518174251823_23 e = .refer ↔ directs check_518174251823_23 e :=
  refer_iff check_518174251823_23 e
example : tests check_518174251823_23 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《银川市中小学校幼儿园用地规划和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a2d7b28bc
原文节选
第十二条（节选）　现有中小学校、幼儿园用地，经依法申请土地登记，由国土资源主管部门核发证书。
办理管理主体
-/
def check_913ff38b5243_12 : Rule := ⟨"现有中小学校、幼儿园用地，经依法申请土地登记，", "国土资源主管部门", .administer, "核发证书", false, false⟩
theorem rule_913ff38b5243_12 (e : Evidence) :
    review check_913ff38b5243_12 e = .missing ↔ gap check_913ff38b5243_12 e :=
  gap_iff check_913ff38b5243_12 e
example : tests check_913ff38b5243_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《银川市人民代表大会及其常务委员会立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fbea60f8e
原文节选
第二十二条（节选）　经自治区人民代表大会常务委员会批准的地方性法规，由常务委员会发布公告，
公告发布主体
-/
def check_008ac7551bd8_22 : Rule := ⟨"经自治区人民代表大会常务委员会批准的地方性法规，", "常务委员会", .publish, "发布公告", false, false⟩
theorem rule_008ac7551bd8_22 (e : Evidence) :
    review check_008ac7551bd8_22 e = .missing ↔ gap check_008ac7551bd8_22 e :=
  gap_iff check_008ac7551bd8_22 e
example : tests check_008ac7551bd8_22 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《银川市人民代表大会常务委员会讨论决定重大事项条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a0162b79b3e8c3804
原文节选
第八条（节选）　未列入市人大常委会会议议题计划的重大事项，确需列入的，由市人大常委会主任会议决定列入市人大常委会会议议程。
决定审批主体
-/
def check_65b9e3a65d68_8 : Rule := ⟨"未列入市人大常委会会议议题计划的重大事项，确需列入的，", "市人大常委会主任会议", .decide, "决定列入市人大常委会会议议程", false, false⟩
theorem rule_65b9e3a65d68_8 (e : Evidence) :
    review check_65b9e3a65d68_8 e = .missing ↔ gap check_65b9e3a65d68_8 e :=
  gap_iff check_65b9e3a65d68_8 e
example : tests check_65b9e3a65d68_8 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《银川市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c814c7f18300d
原文节选
第十九条（节选）　无法确定保护责任人的，由历史建筑所在地县（市）区人民政府负责。
办理管理主体
-/
def check_c0619fd4103b_19 : Rule := ⟨"无法确定保护责任人的，", "历史建筑所在地县（市）区人民政府", .administer, "负责", false, false⟩
theorem rule_c0619fd4103b_19 (e : Evidence) :
    review check_c0619fd4103b_19 e = .missing ↔ gap check_c0619fd4103b_19 e :=
  gap_iff check_c0619fd4103b_19 e
example : tests check_c0619fd4103b_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《银川市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2c0fa21b7
原文节选
第五条（节选）　古树名木由银川市人民政府公布。
公告发布主体
-/
def check_43ae04c9d50b_5 : Rule := ⟨"古树名木", "银川市人民政府", .publish, "公布", false, false⟩
theorem rule_43ae04c9d50b_5 (e : Evidence) :
    review check_43ae04c9d50b_5 e = .missing ↔ gap check_43ae04c9d50b_5 e :=
  gap_iff check_43ae04c9d50b_5 e
example : tests check_43ae04c9d50b_5 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《银川市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037c251812d4a
原文节选
第四十一条（节选）　已建成使用的居民住宅区电梯、水泵、变压器等共用设施设备由专业运营单位负责维护管理，
办理管理主体
-/
def check_7ce56fcc2d7c_41 : Rule := ⟨"已建成使用的居民住宅区电梯、水泵、变压器等共用设施设备", "专业运营单位", .administer, "负责维护管理", false, false⟩
theorem rule_7ce56fcc2d7c_41 (e : Evidence) :
    review check_7ce56fcc2d7c_41 e = .missing ↔ gap check_7ce56fcc2d7c_41 e :=
  gap_iff check_7ce56fcc2d7c_41 e
example : tests check_7ce56fcc2d7c_41 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《银川市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6e2ef3426f2c
原文节选
第十条（节选）　永宁县、贺兰县、灵武市人民政府所在地镇的总体规划由县（市）人民政府组织编制，
组织实施主体
-/
def check_1b8f1ea5abd0_10 : Rule := ⟨"永宁县、贺兰县、灵武市人民政府所在地镇的总体规划", "县（市）人民政府", .organize, "组织编制", false, false⟩
theorem rule_1b8f1ea5abd0_10 (e : Evidence) :
    review check_1b8f1ea5abd0_10 e = .missing ↔ gap check_1b8f1ea5abd0_10 e :=
  gap_iff check_1b8f1ea5abd0_10 e
example : tests check_1b8f1ea5abd0_10 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《银川市城市供水节水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d7339cb1354c
原文节选
第十五条（节选）　二次供水设施的管理办法由市人民政府制定。
制定编制主体
-/
def check_148f56f02fb0_15 : Rule := ⟨"二次供水设施的管理办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_148f56f02fb0_15 (e : Evidence) :
    review check_148f56f02fb0_15 e = .missing ↔ gap check_148f56f02fb0_15 e :=
  gap_iff check_148f56f02fb0_15 e
example : tests check_148f56f02fb0_15 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《银川市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638fe39e3b3ae3
原文节选
第十六条（节选）　因气候原因需提前或延长采暖期的，由市人民政府决定。
决定审批主体
-/
def check_7643bc850a98_16 : Rule := ⟨"因气候原因需提前或延长采暖期的，", "市人民政府", .decide, "决定", false, false⟩
theorem rule_7643bc850a98_16 (e : Evidence) :
    review check_7643bc850a98_16 e = .missing ↔ gap check_7643bc850a98_16 e :=
  gap_iff check_7643bc850a98_16 e
example : tests check_7643bc850a98_16 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《银川市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638fe39e3b3ae3
原文节选
第三十条（节选）　保修期内的维修责任入网协议中未约定的，由开发建设单位负责维修并承担费用。
办理管理主体
-/
def check_7643bc850a98_30 : Rule := ⟨"保修期内的维修责任入网协议中未约定的，", "开发建设单位", .administer, "负责维修并承担费用", false, false⟩
theorem rule_7643bc850a98_30 (e : Evidence) :
    review check_7643bc850a98_30 e = .missing ↔ gap check_7643bc850a98_30 e :=
  gap_iff check_7643bc850a98_30 e
example : tests check_7643bc850a98_30 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《银川市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f90eb2282cc9
原文节选
第九条（节选）　未确定责任区的城市市容和环境卫生，由市容环境卫生行政主管部门负责。
办理管理主体
-/
def check_0375b653bad7_9 : Rule := ⟨"未确定责任区的城市市容和环境卫生，", "市容环境卫生行政主管部门", .administer, "负责", false, false⟩
theorem rule_0375b653bad7_9 (e : Evidence) :
    review check_0375b653bad7_9 e = .missing ↔ gap check_0375b653bad7_9 e :=
  gap_iff check_0375b653bad7_9 e
example : tests check_0375b653bad7_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《银川市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f90eb2282cc9
原文节选
第二十六条（节选）　未接入污水处理系统的公共厕所和居民公用厕所的粪便，由城市市容和环境卫生作业单位组织清运；
组织实施主体
-/
def check_0375b653bad7_26 : Rule := ⟨"未接入污水处理系统的公共厕所和居民公用厕所的粪便，", "城市市容和环境卫生作业单位", .organize, "组织清运", false, false⟩
theorem rule_0375b653bad7_26 (e : Evidence) :
    review check_0375b653bad7_26 e = .missing ↔ gap check_0375b653bad7_26 e :=
  gap_iff check_0375b653bad7_26 e
example : tests check_0375b653bad7_26 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《银川市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072170bc25be
原文节选
第二十条（节选）　房地产开发项目的工程质量责任由房地产开发企业承担。
办理管理主体
-/
def check_1b968d79ad37_20 : Rule := ⟨"房地产开发项目的工程质量责任", "房地产开发企业", .administer, "承担", false, false⟩
theorem rule_1b968d79ad37_20 (e : Evidence) :
    review check_1b968d79ad37_20 e = .missing ↔ gap check_1b968d79ad37_20 e :=
  gap_iff check_1b968d79ad37_20 e
example : tests check_1b968d79ad37_20 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《银川市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d5dc2ca4af6
原文节选
第十九条（节选）　占用城市道路设立集贸市场的，由市、县（市）人民政府批准。
决定审批主体
-/
def check_bf4c1a855f11_19 : Rule := ⟨"占用城市道路设立集贸市场的，", "市、县（市）人民政府", .decide, "批准", false, false⟩
theorem rule_bf4c1a855f11_19 (e : Evidence) :
    review check_bf4c1a855f11_19 e = .missing ↔ gap check_bf4c1a855f11_19 e :=
  gap_iff check_bf4c1a855f11_19 e
example : tests check_bf4c1a855f11_19 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《银川市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d5dc2ca4af6
原文节选
第三十八条（节选）　3.占用城市道路的，由占用单位负责。
办理管理主体
-/
def check_bf4c1a855f11_38 : Rule := ⟨"3.占用城市道路的，", "占用单位", .administer, "负责", false, false⟩
theorem rule_bf4c1a855f11_38 (e : Evidence) :
    review check_bf4c1a855f11_38 e = .missing ↔ gap check_bf4c1a855f11_38 e :=
  gap_iff check_bf4c1a855f11_38 e
example : tests check_bf4c1a855f11_38 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《银川市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820f21b629c
原文节选
第八条（节选）　具体实施办法由市人民政府制定。
制定编制主体
-/
def check_8ceb8cde86d1_8 : Rule := ⟨"具体实施办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_8ceb8cde86d1_8 (e : Evidence) :
    review check_8ceb8cde86d1_8 e = .missing ↔ gap check_8ceb8cde86d1_8 e :=
  gap_iff check_8ceb8cde86d1_8 e
example : tests check_8ceb8cde86d1_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《银川市智慧城市建设促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816a76a574f
原文节选
第三十九条（节选）　智慧城市建设和管理的实施细则，由市人民政府制定。
制定编制主体
-/
def check_92b08fe211a7_39 : Rule := ⟨"智慧城市建设和管理的实施细则，", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_92b08fe211a7_39 (e : Evidence) :
    review check_92b08fe211a7_39 e = .missing ↔ gap check_92b08fe211a7_39 e :=
  gap_iff check_92b08fe211a7_39 e
example : tests check_92b08fe211a7_39 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《银川市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037fc261826b3
原文节选
第八条（节选）　水资源保护和节约用水等专业规划由市、县（市、区）人民政府水行政主管部门编制，
制定编制主体
-/
def check_7a952116babf_8 : Rule := ⟨"水资源保护和节约用水等专业规划", "市、县（市、区）人民政府水行政主管部门", .prepare, "编制", false, false⟩
theorem rule_7a952116babf_8 (e : Evidence) :
    review check_7a952116babf_8 e = .missing ↔ gap check_7a952116babf_8 e :=
  gap_iff check_7a952116babf_8 e
example : tests check_7a952116babf_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《银川市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192d731a668352a
原文节选
第十三条（节选）　物业交付使用前发生的前期物业服务费用，由建设单位承担；
办理管理主体
-/
def check_c722dd296872_13 : Rule := ⟨"物业交付使用前发生的前期物业服务费用，", "建设单位", .administer, "承担", false, false⟩
theorem rule_c722dd296872_13 (e : Evidence) :
    review check_c722dd296872_13 e = .missing ↔ gap check_c722dd296872_13 e :=
  gap_iff check_c722dd296872_13 e
example : tests check_c722dd296872_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《银川市行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281ec7c86028
原文节选
第二十二条（节选）　行政执法主体实行行政执法责任制不力的，由本级人民政府通报批评并责令改正，
公告发布主体
-/
def check_2ce60144cea6_22 : Rule := ⟨"行政执法主体实行行政执法责任制不力的，", "本级人民政府", .publish, "通报批评并责令改正", false, false⟩
theorem rule_2ce60144cea6_22 (e : Evidence) :
    review check_2ce60144cea6_22 e = .missing ↔ gap check_2ce60144cea6_22 e :=
  gap_iff check_2ce60144cea6_22 e
example : tests check_2ce60144cea6_22 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《银川市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037cc43d32434
原文节选
第二十四条（节选）　餐厨垃圾的收集、运输、处置实行联单制度，具体办法由市餐厨垃圾主管部门另行制定。
制定编制主体
-/
def check_9ae426393193_24 : Rule := ⟨"餐厨垃圾的收集、运输、处置实行联单制度，具体办法", "市餐厨垃圾主管部门", .prepare, "制定", false, true⟩
theorem rule_9ae426393193_24 (e : Evidence) :
    review check_9ae426393193_24 e = .missing ↔ gap check_9ae426393193_24 e :=
  gap_iff check_9ae426393193_24 e
example : tests check_9ae426393193_24 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

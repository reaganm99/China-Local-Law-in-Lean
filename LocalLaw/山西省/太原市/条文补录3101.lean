import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《太原市促进科技服务业发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281979e45a52
原文节选
第十七条（节选）　对从事技术转移和科技成果推广、转化的科技服务机构和组织，符合条件的可以享受非盈利科研机构的优惠政策。
可选办理方式
-/
def check_c37173d4ef99_17 : Rule := ⟨"对从事技术转移和科技成果推广、转化的科技服务机构和组织，符合条件的", none, none, .method, "享受", "非盈利科研机构的优惠政策"⟩
theorem rule_c37173d4ef99_17 (e : Evidence) (c : Claim) :
    review check_c37173d4ef99_17 e c = .supported ↔ supported check_c37173d4ef99_17 e c :=
  supported_iff check_c37173d4ef99_17 e c
example : tests check_c37173d4ef99_17 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《太原市博物馆促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689cd36a21a7d
原文节选
第十一条（节选）　市、县（市、区）人民政府可以利用文物保护单位中属于国家所有的纪念建筑、古建筑等辟建专题博物馆，
可选办理方式
-/
def check_d61fdf7a08d0_11 : Rule := ⟨"市、县（市、区）人民政府", none, none, .method, "利用", "文物保护单位中属于国家所有的纪念建筑、古建筑等辟建专题博物馆"⟩
theorem rule_d61fdf7a08d0_11 (e : Evidence) (c : Claim) :
    review check_d61fdf7a08d0_11 e c = .supported ↔ supported check_d61fdf7a08d0_11 e c :=
  supported_iff check_d61fdf7a08d0_11 e c
example : tests check_d61fdf7a08d0_11 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《太原市博物馆促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017689cd36a21a7d
原文节选
第十五条（节选）　符合条件的非国有博物馆可以享受国家规定的土地、税收、规费等优惠，
可选办理方式
-/
def check_d61fdf7a08d0_15 : Rule := ⟨"符合条件的非国有博物馆", none, none, .method, "享受", "国家规定的土地、税收、规费等优惠"⟩
theorem rule_d61fdf7a08d0_15 (e : Evidence) (c : Claim) :
    review check_d61fdf7a08d0_15 e c = .supported ↔ supported check_d61fdf7a08d0_15 e c :=
  supported_iff check_d61fdf7a08d0_15 e c
example : tests check_d61fdf7a08d0_15 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《太原市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870802d2e9b
原文节选
第三十七条（节选）　登记机关在办理抵押登记时，发现申请登记事项需要进一步核实的，可以委托有关机构到房地产坐落地对登记标的物状况进行查看，
可选委托、授权及邀请
-/
def check_e25811167d23_37 : Rule := ⟨"登记机关在办理抵押登记时，发现申请登记事项需要进一步核实的，", none, none, .entrust, "委托", "有关机构到房地产坐落地对登记标的物状况进行查看"⟩
theorem rule_e25811167d23_37 (e : Evidence) (c : Claim) :
    review check_e25811167d23_37 e c = .supported ↔ supported check_e25811167d23_37 e c :=
  supported_iff check_e25811167d23_37 e c
example : tests check_e25811167d23_37 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《太原市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128197cd25a56
原文节选
第十七条（节选）　市城市排水主管部门根据市人民政府的授权，可以采取招标、有偿转让、委托的方式选择特许经营者，
可选办理方式
-/
def check_67c417e9b154_17 : Rule := ⟨"市城市排水主管部门根据市人民政府的授权，", none, none, .method, "采取", "招标、有偿转让、委托的方式选择特许经营者"⟩
theorem rule_67c417e9b154_17 (e : Evidence) (c : Claim) :
    review check_67c417e9b154_17 e c = .supported ↔ supported check_67c417e9b154_17 e c :=
  supported_iff check_67c417e9b154_17 e c
example : tests check_67c417e9b154_17 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《太原市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871ea872ff8
原文节选
第八条（节选）　对见义勇为表现突出、有特殊贡献的,市人民政府可以提请市人大常委会决定授予地方荣誉称号。
可选议事与提交程序
-/
def check_86a89776543f_8 : Rule := ⟨"对见义勇为表现突出、有特殊贡献的,市人民政府", none, none, .convene, "提请", "市人大常委会决定授予地方荣誉称号"⟩
theorem rule_86a89776543f_8 (e : Evidence) (c : Claim) :
    review check_86a89776543f_8 e c = .supported ↔ supported check_86a89776543f_8 e c :=
  supported_iff check_86a89776543f_8 e c
example : tests check_86a89776543f_8 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《太原市森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c89235bc
原文节选
第十条（节选）　森林防火重点期，市、县（市、区）人民政府可以根据需要发布封山禁火令或者通告，
可选办理方式
-/
def check_79e935a19015_10 : Rule := ⟨"森林防火重点期，市、县（市、区）人民政府", none, some "根据需要", .method, "发布", "封山禁火令或者通告"⟩
theorem rule_79e935a19015_10 (e : Evidence) (c : Claim) :
    review check_79e935a19015_10 e c = .supported ↔ supported check_79e935a19015_10 e c :=
  supported_iff check_79e935a19015_10 e c
example : tests check_79e935a19015_10 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《太原市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32
原文节选
第三十二条（节选）　参加企业职工基本养老保险的残疾人，经市劳动能力鉴定委员会确认完全丧失劳动能力的，可以按照国家规定领取病残津贴。
可选办理方式
-/
def check_5adcd3d18e69_32 : Rule := ⟨"参加企业职工基本养老保险的残疾人，经市劳动能力鉴定委员会确认完全丧失劳动能力的，", none, some "按照国家规定", .method, "领取", "病残津贴"⟩
theorem rule_5adcd3d18e69_32 (e : Evidence) (c : Claim) :
    review check_5adcd3d18e69_32 e c = .supported ↔ supported check_5adcd3d18e69_32 e c :=
  supported_iff check_5adcd3d18e69_32 e c
example : tests check_5adcd3d18e69_32 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《太原市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56b9578e1d32
原文节选
第四十一条（节选）　符合国家和省规定条件的成年重度残疾人，可以单独提出最低生活保障申请。
可选申请及提议
-/
def check_5adcd3d18e69_41 : Rule := ⟨"符合国家和省规定条件的成年重度残疾人，", none, some "单独", .request, "提出", "最低生活保障申请"⟩
theorem rule_5adcd3d18e69_41 (e : Evidence) (c : Claim) :
    review check_5adcd3d18e69_41 e c = .supported ↔ supported check_5adcd3d18e69_41 e c :=
  supported_iff check_5adcd3d18e69_41 e c
example : tests check_5adcd3d18e69_41 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《太原市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56bc5b092f57
原文节选
第二十六条（节选）　业主大会可以根据工作需要设立业主监事委员会，
可选组织及规划
-/
def check_a9475638fdb3_26 : Rule := ⟨"业主大会", none, some "根据工作需要", .organization, "设立", "业主监事委员会"⟩
theorem rule_a9475638fdb3_26 (e : Evidence) (c : Claim) :
    review check_a9475638fdb3_26 e c = .supported ↔ supported check_a9475638fdb3_26 e c :=
  supported_iff check_a9475638fdb3_26 e c
example : tests check_a9475638fdb3_26 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《太原市献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c31d05d52
原文节选
第三条（节选）　既往无献血反应、符合健康检查要求的多次献血者主动要求再次献血的，年龄可以延长至六十周岁。
可选决策程序
-/
def check_0d1e46b165a9_3 : Rule := ⟨"既往无献血反应、符合健康检查要求的多次献血者主动要求再次献血的，年龄", none, none, .decision, "延长", "至六十周岁"⟩
theorem rule_0d1e46b165a9_3 (e : Evidence) (c : Claim) :
    review check_0d1e46b165a9_3 e c = .supported ↔ supported check_0d1e46b165a9_3 e c :=
  supported_iff check_0d1e46b165a9_3 e c
example : tests check_0d1e46b165a9_3 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第二十二条（节选）　有关专门委员会审议的时候，可以邀请提案人列席会议，
可选委托、授权及邀请
-/
def check_ed9f88aacf0d_22 : Rule := ⟨"有关专门委员会审议的时候，", none, none, .entrust, "邀请", "提案人列席会议"⟩
theorem rule_ed9f88aacf0d_22 (e : Evidence) (c : Claim) :
    review check_ed9f88aacf0d_22 e c = .supported ↔ supported check_ed9f88aacf0d_22 e c :=
  supported_iff check_ed9f88aacf0d_22 e c
example : tests check_ed9f88aacf0d_22 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第二十三条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_ed9f88aacf0d_23 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_ed9f88aacf0d_23 (e : Evidence) (c : Claim) :
    review check_ed9f88aacf0d_23 e c = .supported ↔ supported check_ed9f88aacf0d_23 e c :=
  supported_iff check_ed9f88aacf0d_23 e c
example : tests check_ed9f88aacf0d_23 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第二十八条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_ed9f88aacf0d_28 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_ed9f88aacf0d_28 (e : Evidence) (c : Claim) :
    review check_ed9f88aacf0d_28 e c = .supported ↔ supported check_ed9f88aacf0d_28 e c :=
  supported_iff check_ed9f88aacf0d_28 e c
example : tests check_ed9f88aacf0d_28 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第三十条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_ed9f88aacf0d_30 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_ed9f88aacf0d_30 (e : Evidence) (c : Claim) :
    review check_ed9f88aacf0d_30 e c = .supported ↔ supported check_ed9f88aacf0d_30 e c :=
  supported_iff check_ed9f88aacf0d_30 e c
example : tests check_ed9f88aacf0d_30 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第三十五条（节选）　列入常务委员会会议议程的法规案，可以实行隔次审议。
可选办理方式
-/
def check_ed9f88aacf0d_35 : Rule := ⟨"列入常务委员会会议议程的法规案，", none, none, .method, "实行", "隔次审议"⟩
theorem rule_ed9f88aacf0d_35 (e : Evidence) (c : Claim) :
    review check_ed9f88aacf0d_35 e c = .supported ↔ supported check_ed9f88aacf0d_35 e c :=
  supported_iff check_ed9f88aacf0d_35 e c
example : tests check_ed9f88aacf0d_35 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第三十六条（节选）　有关专门委员会审议或者常务委员会工作机构研究法规案时，可以邀请其他专门委员会或者常务委员会工作机构的成员列席会议，
可选委托、授权及邀请
-/
def check_ed9f88aacf0d_36 : Rule := ⟨"有关专门委员会审议或者常务委员会工作机构研究法规案时，", none, none, .entrust, "邀请", "其他专门委员会或者常务委员会工作机构的成员列席会议"⟩
theorem rule_ed9f88aacf0d_36 (e : Evidence) (c : Claim) :
    review check_ed9f88aacf0d_36 e c = .supported ↔ supported check_ed9f88aacf0d_36 e c :=
  supported_iff check_ed9f88aacf0d_36 e c
example : tests check_ed9f88aacf0d_36 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第三十九条（节选）　常务委员会会议审议法规案时，根据需要，主任会议可以决定召开联组会议或者全体会议，
可选决策程序
-/
def check_ed9f88aacf0d_39 : Rule := ⟨"常务委员会会议审议法规案时，根据需要，主任会议", some "根据需要", none, .decision, "决定", "召开联组会议或者全体会议"⟩
theorem rule_ed9f88aacf0d_39 (e : Evidence) (c : Claim) :
    review check_ed9f88aacf0d_39 e c = .supported ↔ supported check_ed9f88aacf0d_39 e c :=
  supported_iff check_ed9f88aacf0d_39 e c
example : tests check_ed9f88aacf0d_39 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第四十八条（节选）　列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_ed9f88aacf0d_48 : Rule := ⟨"列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_ed9f88aacf0d_48 (e : Evidence) (c : Claim) :
    review check_ed9f88aacf0d_48 e c = .supported ↔ supported check_ed9f88aacf0d_48 e c :=
  supported_iff check_ed9f88aacf0d_48 e c
example : tests check_ed9f88aacf0d_48 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《太原市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819223a4100192273f3b810b01
原文节选
第五十一条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_ed9f88aacf0d_51 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_ed9f88aacf0d_51 (e : Evidence) (c : Claim) :
    review check_ed9f88aacf0d_51 e c = .supported ↔ supported check_ed9f88aacf0d_51 e c :=
  supported_iff check_ed9f88aacf0d_51 e c
example : tests check_ed9f88aacf0d_51 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《太原市老年人权益保障办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e815501695b22d53b3853
原文节选
第三十六条（节选）　老年人与家庭成员因赡养、扶养或者住房、财产等发生纠纷，可以申请人民调解委员会或者其他有关组织进行调解，
可选申请及提议
-/
def check_8a3ff8ccc4bd_36 : Rule := ⟨"老年人与家庭成员因赡养、扶养或者住房、财产等发生纠纷，", none, none, .request, "申请", "人民调解委员会或者其他有关组织进行调解"⟩
theorem rule_8a3ff8ccc4bd_36 (e : Evidence) (c : Claim) :
    review check_8a3ff8ccc4bd_36 e c = .supported ↔ supported check_8a3ff8ccc4bd_36 e c :=
  supported_iff check_8a3ff8ccc4bd_36 e c
example : tests check_8a3ff8ccc4bd_36 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement

import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《西藏自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a5d3c0942
原文节选
第六条（节选）　代表资格审查委员会的组成人员应从常委会组成人员中提名。
单字义务词与主语或事项与履行记录
-/
def check_6075cdd2f89f_6 : Rule :=
  ⟨"代表资格审查委员会的组成人员", .subject, "应从常委会组成人员中提名"⟩
theorem rule_6075cdd2f89f_6 (e : Evidence) :
    review check_6075cdd2f89f_6 e = .supports ↔ e.scope check_6075cdd2f89f_6.lead = .yes ∧
      e.subject check_6075cdd2f89f_6.lead = .yes ∧ frameMatches check_6075cdd2f89f_6 e = .yes ∧ e.excepted = .no ∧
      found check_6075cdd2f89f_6 e true = true ∧ found check_6075cdd2f89f_6 e false = false :=
  support_iff check_6075cdd2f89f_6 e
example : tests check_6075cdd2f89f_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区各级人民代表大会代表补选办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802349643ca
原文节选
第二条（节选）　西藏自治区各级人民代表大会的代表在任期内因故出缺，应由原选区或者原选举单位补选。
单字义务词与主语或事项与履行记录
-/
def check_41dd7a62095c_2 : Rule :=
  ⟨"西藏自治区各级人民代表大会的代表在任期内因故出缺，", .subject, "应由原选区或者原选举单位补选"⟩
theorem rule_41dd7a62095c_2 (e : Evidence) :
    review check_41dd7a62095c_2 e = .supports ↔ e.scope check_41dd7a62095c_2.lead = .yes ∧
      e.subject check_41dd7a62095c_2.lead = .yes ∧ frameMatches check_41dd7a62095c_2 e = .yes ∧ e.excepted = .no ∧
      found check_41dd7a62095c_2 e true = true ∧ found check_41dd7a62095c_2 e false = false :=
  support_iff check_41dd7a62095c_2 e
example : tests check_41dd7a62095c_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区各级人民代表大会代表补选办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802349643ca
原文节选
第十条（节选）　补选县级和乡(镇)人民代表大会代表，应在选举日五日以前公布正式代表候选人名单。
单字义务词与主语或事项与履行记录
-/
def check_41dd7a62095c_10 : Rule :=
  ⟨"补选县级和乡(镇)人民代表大会代表，", .subject, "应在选举日五日以前公布正式代表候选人名单"⟩
theorem rule_41dd7a62095c_10 (e : Evidence) :
    review check_41dd7a62095c_10 e = .supports ↔ e.scope check_41dd7a62095c_10.lead = .yes ∧
      e.subject check_41dd7a62095c_10.lead = .yes ∧ frameMatches check_41dd7a62095c_10 e = .yes ∧ e.excepted = .no ∧
      found check_41dd7a62095c_10 e true = true ∧ found check_41dd7a62095c_10 e false = false :=
  support_iff check_41dd7a62095c_10 e
example : tests check_41dd7a62095c_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文节选
第二十条（节选）　固体矿物的地下开采，应分别严格执行《冶金矿山安全规程（井下部分）》《建材矿山安全规程》《煤矿安全规程》《化学矿山安全规程》等。
单字义务词与主语或事项与履行记录
-/
def check_6dd67b2d6b66_20 : Rule :=
  ⟨"固体矿物的地下开采，", .subject, "应分别严格执行《冶金矿山安全规程（井下部分）》《建材矿山安全规程》《煤矿安全规程》《化学矿山安全规程》等"⟩
theorem rule_6dd67b2d6b66_20 (e : Evidence) :
    review check_6dd67b2d6b66_20 e = .supports ↔ e.scope check_6dd67b2d6b66_20.lead = .yes ∧
      e.subject check_6dd67b2d6b66_20.lead = .yes ∧ frameMatches check_6dd67b2d6b66_20 e = .yes ∧ e.excepted = .no ∧
      found check_6dd67b2d6b66_20 e true = true ∧ found check_6dd67b2d6b66_20 e false = false :=
  support_iff check_6dd67b2d6b66_20 e
example : tests check_6dd67b2d6b66_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文节选
第二十三条（节选）　采掘生活区应设医务所（室）并备有通讯设施、常用急救药品和救护设备。
单字义务词与主语或事项与履行记录
-/
def check_6dd67b2d6b66_23 : Rule :=
  ⟨"采掘生活区", .subject, "应设医务所（室）并备有通讯设施、常用急救药品和救护设备"⟩
theorem rule_6dd67b2d6b66_23 (e : Evidence) :
    review check_6dd67b2d6b66_23 e = .supports ↔ e.scope check_6dd67b2d6b66_23.lead = .yes ∧
      e.subject check_6dd67b2d6b66_23.lead = .yes ∧ frameMatches check_6dd67b2d6b66_23 e = .yes ∧ e.excepted = .no ∧
      found check_6dd67b2d6b66_23 e true = true ∧ found check_6dd67b2d6b66_23 e false = false :=
  support_iff check_6dd67b2d6b66_23 e
example : tests check_6dd67b2d6b66_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e985d7a15362
原文节选
第四十六条（节选）　事故调查组的成员应具备分析、鉴定处理矿山事故的能力，并符合回避制度要求。
单字义务词与主语或事项与履行记录
-/
def check_6dd67b2d6b66_46 : Rule :=
  ⟨"事故调查组的成员", .subject, "应具备分析、鉴定处理矿山事故的能力，并符合回避制度要求"⟩
theorem rule_6dd67b2d6b66_46 (e : Evidence) :
    review check_6dd67b2d6b66_46 e = .supports ↔ e.scope check_6dd67b2d6b66_46.lead = .yes ∧
      e.subject check_6dd67b2d6b66_46.lead = .yes ∧ frameMatches check_6dd67b2d6b66_46 e = .yes ∧ e.excepted = .no ∧
      found check_6dd67b2d6b66_46 e true = true ∧ found check_6dd67b2d6b66_46 e false = false :=
  support_iff check_6dd67b2d6b66_46 e
example : tests check_6dd67b2d6b66_46 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf019752ef4b8d3a6c
原文节选
第三十三条（节选）　自治区人民政府地质矿产主管部门应依照法律、法规规定的权限负责审批本行政区域内的探矿权、采矿权流转工作。
单字义务词与主语或事项与履行记录
-/
def check_94352a7cabee_33 : Rule :=
  ⟨"自治区人民政府地质矿产主管部门", .subject, "应依照法律、法规规定的权限负责审批本行政区域内的探矿权、采矿权流转工作"⟩
theorem rule_94352a7cabee_33 (e : Evidence) :
    review check_94352a7cabee_33 e = .supports ↔ e.scope check_94352a7cabee_33.lead = .yes ∧
      e.subject check_94352a7cabee_33.lead = .yes ∧ frameMatches check_94352a7cabee_33 e = .yes ∧ e.excepted = .no ∧
      found check_94352a7cabee_33 e true = true ∧ found check_94352a7cabee_33 e false = false :=
  support_iff check_94352a7cabee_33 e
example : tests check_94352a7cabee_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801f1614380
原文节选
第十七条（节选）　职工代表调离原单位、离退休或被解除劳动关系的，其代表资格自行终止，缺额应由原选举单位按规定补选。
单字义务词与前件与履行记录
-/
def check_573444d651a1_17 : Rule :=
  ⟨"职工代表调离原单位、离退休或被解除劳动关系的，其代表资格自行终止，缺额", .condition, "应由原选举单位按规定补选"⟩
theorem rule_573444d651a1_17 (e : Evidence) :
    review check_573444d651a1_17 e = .supports ↔ e.scope check_573444d651a1_17.lead = .yes ∧
      e.subject check_573444d651a1_17.lead = .yes ∧ frameMatches check_573444d651a1_17 e = .yes ∧ e.excepted = .no ∧
      found check_573444d651a1_17 e true = true ∧ found check_573444d651a1_17 e false = false :=
  support_iff check_573444d651a1_17 e
example : tests check_573444d651a1_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第五条（节选）　邮电通信部门应为社会提供迅速、准确、安全、方便的通信服务。
单字义务词与主语或事项与履行记录
-/
def check_c351da1cef2c_5 : Rule :=
  ⟨"邮电通信部门", .subject, "应为社会提供迅速、准确、安全、方便的通信服务"⟩
theorem rule_c351da1cef2c_5 (e : Evidence) :
    review check_c351da1cef2c_5 e = .supports ↔ e.scope check_c351da1cef2c_5.lead = .yes ∧
      e.subject check_c351da1cef2c_5.lead = .yes ∧ frameMatches check_c351da1cef2c_5 e = .yes ∧ e.excepted = .no ∧
      found check_c351da1cef2c_5 e true = true ∧ found check_c351da1cef2c_5 e false = false :=
  support_iff check_c351da1cef2c_5 e
example : tests check_c351da1cef2c_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第十一条（节选）　已有的办公楼、住宅楼未设收发室、信报箱等设施，或未设接受邮件、电报的指定场所，应予以补设。
单字义务词与主语或事项与履行记录
-/
def check_c351da1cef2c_11 : Rule :=
  ⟨"已有的办公楼、住宅楼未设收发室、信报箱等设施，或未设接受邮件、电报的指定场所，", .subject, "应予以补设"⟩
theorem rule_c351da1cef2c_11 (e : Evidence) :
    review check_c351da1cef2c_11 e = .supports ↔ e.scope check_c351da1cef2c_11.lead = .yes ∧
      e.subject check_c351da1cef2c_11.lead = .yes ∧ frameMatches check_c351da1cef2c_11 e = .yes ∧ e.excepted = .no ∧
      found check_c351da1cef2c_11 e true = true ∧ found check_c351da1cef2c_11 e false = false :=
  support_iff check_c351da1cef2c_11 e
example : tests check_c351da1cef2c_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第十二条（节选）　城镇在改建、扩建或新建住宅区、开发区、机场、车站时，应将邮电局(所)和电信管线等邮电通信设施，统一纳入配套建设范围，并与主体工程同时设计、同步施工、同时验收。
单字义务词与办理场合与履行记录
-/
def check_c351da1cef2c_12 : Rule :=
  ⟨"城镇在改建、扩建或新建住宅区、开发区、机场、车站时，", .event, "应将邮电局(所)和电信管线等邮电通信设施，统一纳入配套建设范围，并与主体工程同时设计、同步施工、同时验收"⟩
theorem rule_c351da1cef2c_12 (e : Evidence) :
    review check_c351da1cef2c_12 e = .supports ↔ e.scope check_c351da1cef2c_12.lead = .yes ∧
      e.subject check_c351da1cef2c_12.lead = .yes ∧ frameMatches check_c351da1cef2c_12 e = .yes ∧ e.excepted = .no ∧
      found check_c351da1cef2c_12 e true = true ∧ found check_c351da1cef2c_12 e false = false :=
  support_iff check_c351da1cef2c_12 e
example : tests check_c351da1cef2c_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第二十条（节选）　专用通信网进入公用通信网，应符合国家邮电通信主管部门的有关标准和进网规定，并经自治区邮电通信主管部门审查批准。
单字义务词与主语或事项与履行记录
-/
def check_c351da1cef2c_20 : Rule :=
  ⟨"专用通信网进入公用通信网，", .subject, "应符合国家邮电通信主管部门的有关标准和进网规定，并经自治区邮电通信主管部门审查批准"⟩
theorem rule_c351da1cef2c_20 (e : Evidence) :
    review check_c351da1cef2c_20 e = .supports ↔ e.scope check_c351da1cef2c_20.lead = .yes ∧
      e.subject check_c351da1cef2c_20.lead = .yes ∧ frameMatches check_c351da1cef2c_20 e = .yes ∧ e.excepted = .no ∧
      found check_c351da1cef2c_20 e true = true ∧ found check_c351da1cef2c_20 e false = false :=
  support_iff check_c351da1cef2c_20 e
example : tests check_c351da1cef2c_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第二十一条（节选）　进入公用通信网使用的电话机等通信终端设备，应符合国家技术标准，并有国家邮电通信主管部门颁发的进网许可证或标志。
单字义务词与主语或事项与履行记录
-/
def check_c351da1cef2c_21 : Rule :=
  ⟨"进入公用通信网使用的电话机等通信终端设备，", .subject, "应符合国家技术标准，并有国家邮电通信主管部门颁发的进网许可证或标志"⟩
theorem rule_c351da1cef2c_21 (e : Evidence) :
    review check_c351da1cef2c_21 e = .supports ↔ e.scope check_c351da1cef2c_21.lead = .yes ∧
      e.subject check_c351da1cef2c_21.lead = .yes ∧ frameMatches check_c351da1cef2c_21 e = .yes ∧ e.excepted = .no ∧
      found check_c351da1cef2c_21 e true = true ∧ found check_c351da1cef2c_21 e false = false :=
  support_iff check_c351da1cef2c_21 e
example : tests check_c351da1cef2c_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第二十七条（节选）　邮电通信企业应为获得并持有电信业务经营许可证的单位，提供开办业务所需的基本的中继设备、线路等。
单字义务词与主语或事项与履行记录
-/
def check_c351da1cef2c_27 : Rule :=
  ⟨"邮电通信企业", .subject, "应为获得并持有电信业务经营许可证的单位，提供开办业务所需的基本的中继设备、线路等"⟩
theorem rule_c351da1cef2c_27 (e : Evidence) :
    review check_c351da1cef2c_27 e = .supports ↔ e.scope check_c351da1cef2c_27.lead = .yes ∧
      e.subject check_c351da1cef2c_27.lead = .yes ∧ frameMatches check_c351da1cef2c_27 e = .yes ∧ e.excepted = .no ∧
      found check_c351da1cef2c_27 e true = true ∧ found check_c351da1cef2c_27 e false = false :=
  support_iff check_c351da1cef2c_27 e
example : tests check_c351da1cef2c_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第四十一条（节选）　违章人员事后应主动到公安交通管理部门接受处理。
单字义务词与主语或事项与履行记录
-/
def check_c351da1cef2c_41 : Rule :=
  ⟨"违章人员事后", .subject, "应主动到公安交通管理部门接受处理"⟩
theorem rule_c351da1cef2c_41 (e : Evidence) :
    review check_c351da1cef2c_41 e = .supports ↔ e.scope check_c351da1cef2c_41.lead = .yes ∧
      e.subject check_c351da1cef2c_41.lead = .yes ∧ frameMatches check_c351da1cef2c_41 e = .yes ∧ e.excepted = .no ∧
      found check_c351da1cef2c_41 e true = true ∧ found check_c351da1cef2c_41 e false = false :=
  support_iff check_c351da1cef2c_41 e
example : tests check_c351da1cef2c_41 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第四十三条（节选）　供电部门对邮电通信机房、营业和邮件处理部门的生产用电，应按重要用户优先安排。
单字义务词与主语或事项与履行记录
-/
def check_c351da1cef2c_43 : Rule :=
  ⟨"供电部门对邮电通信机房、营业和邮件处理部门的生产用电，", .subject, "应按重要用户优先安排"⟩
theorem rule_c351da1cef2c_43 (e : Evidence) :
    review check_c351da1cef2c_43 e = .supports ↔ e.scope check_c351da1cef2c_43.lead = .yes ∧
      e.subject check_c351da1cef2c_43.lead = .yes ∧ frameMatches check_c351da1cef2c_43 e = .yes ∧ e.excepted = .no ∧
      found check_c351da1cef2c_43 e true = true ∧ found check_c351da1cef2c_43 e false = false :=
  support_iff check_c351da1cef2c_43 e
example : tests check_c351da1cef2c_43 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第四十六条（节选）　邮电局(所)应在明显位置公告营业时间和经办的业务种类。
单字义务词与主语或事项与履行记录
-/
def check_c351da1cef2c_46 : Rule :=
  ⟨"邮电局(所)", .subject, "应在明显位置公告营业时间和经办的业务种类"⟩
theorem rule_c351da1cef2c_46 (e : Evidence) :
    review check_c351da1cef2c_46 e = .supports ↔ e.scope check_c351da1cef2c_46.lead = .yes ∧
      e.subject check_c351da1cef2c_46.lead = .yes ∧ frameMatches check_c351da1cef2c_46 e = .yes ∧ e.excepted = .no ∧
      found check_c351da1cef2c_46 e true = true ∧ found check_c351da1cef2c_46 e false = false :=
  support_iff check_c351da1cef2c_46 e
example : tests check_c351da1cef2c_46 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第五十条（节选）　任何单位、组织和个人使用邮政、电信邮政、电信业务，应按时足额缴纳邮电资费。
单字义务词与主语或事项与履行记录
-/
def check_c351da1cef2c_50 : Rule :=
  ⟨"任何单位、组织和个人使用邮政、电信邮政、电信业务，", .subject, "应按时足额缴纳邮电资费"⟩
theorem rule_c351da1cef2c_50 (e : Evidence) :
    review check_c351da1cef2c_50 e = .supports ↔ e.scope check_c351da1cef2c_50.lead = .yes ∧
      e.subject check_c351da1cef2c_50.lead = .yes ∧ frameMatches check_c351da1cef2c_50 e = .yes ∧ e.excepted = .no ∧
      found check_c351da1cef2c_50 e true = true ∧ found check_c351da1cef2c_50 e false = false :=
  support_iff check_c351da1cef2c_50 e
example : tests check_c351da1cef2c_50 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第五十二条（节选）　邮电部门应设置用户监督信箱和监督电话，接待用户来信来访，受理举报和投诉，接受社会对邮电通信质量与服务工作的监督，并及时调查处理，答复用户和举报人、投诉人。
单字义务词与主语或事项与履行记录
-/
def check_c351da1cef2c_52 : Rule :=
  ⟨"邮电部门", .subject, "应设置用户监督信箱和监督电话，接待用户来信来访，受理举报和投诉，接受社会对邮电通信质量与服务工作的监督，并及时调查处理，答复用户和举报人、投诉人"⟩
theorem rule_c351da1cef2c_52 (e : Evidence) :
    review check_c351da1cef2c_52 e = .supports ↔ e.scope check_c351da1cef2c_52.lead = .yes ∧
      e.subject check_c351da1cef2c_52.lead = .yes ∧ frameMatches check_c351da1cef2c_52 e = .yes ∧ e.excepted = .no ∧
      found check_c351da1cef2c_52 e true = true ∧ found check_c351da1cef2c_52 e false = false :=
  support_iff check_c351da1cef2c_52 e
example : tests check_c351da1cef2c_52 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement

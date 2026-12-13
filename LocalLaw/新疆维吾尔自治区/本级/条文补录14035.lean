import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《新疆维吾尔自治区历史文化名城街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a7b39f32f3300
原文节选
第二十九条（节选）　违反本条例第十七条、第十九条第二款、第二十条第一、二款规定的，由城市、县人民政府住房城乡建设主管部门责令改正，
责令改正事项核对
-/
def check_db524b3a98be_29 : Rule :=
  ⟨"违反本条例第十七条、第十九条第二款、第二十条第一、二款规定的", "城市、县人民政府住房城乡建设主管部门", "改正", .unspecified⟩
theorem rule_db524b3a98be_29 (e : Evidence) :
    review check_db524b3a98be_29 e = .matched ↔ confirmed check_db524b3a98be_29 e :=
  matched_iff check_db524b3a98be_29 e
example : tests check_db524b3a98be_29 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《新疆维吾尔自治区司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a696797c6dc5
原文节选
第五十八条（节选）　个人、法人或者其他组织未经登记，从事司法鉴定业务的，由自治区人民政府司法行政部门责令停止违法活动，
责令停止事项核对
-/
def check_4a59f2d6ac94_58 : Rule :=
  ⟨"个人、法人或者其他组织未经登记，从事司法鉴定业务的", "自治区人民政府司法行政部门", "停止违法活动", .unspecified⟩
theorem rule_4a59f2d6ac94_58 (e : Evidence) :
    review check_4a59f2d6ac94_58 e = .matched ↔ confirmed check_4a59f2d6ac94_58 e :=
  matched_iff check_4a59f2d6ac94_58 e
example : tests check_4a59f2d6ac94_58 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《新疆维吾尔自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
原文节选
第六十三条（节选）　违反本条例规定，新建储油罐、储气库、加油加气站以及新登记油罐车、气罐车未按照国家有关规定安装油气回收装置并正常使用的，或者已建储油罐、储气库、加油加气站以及在用油罐车、气罐车不符合国家规定，限期内未完成回收治理的，由县级以上人民政府生态环境主管部门责令改正，
责令改正事项核对
-/
def check_651d17aa03ad_63 : Rule :=
  ⟨"违反本条例规定，新建储油罐、储气库、加油加气站以及新登记油罐车、气罐车未按照国家有关规定安装油气回收装置并正常使用的，或者已建储油罐、储气库、加油加气站以及在用油罐车、气罐车不符合国家规定，限期内未完成回收治理的", "县级以上人民政府生态环境主管部门", "改正", .unspecified⟩
theorem rule_651d17aa03ad_63 (e : Evidence) :
    review check_651d17aa03ad_63 e = .matched ↔ confirmed check_651d17aa03ad_63 e :=
  matched_iff check_651d17aa03ad_63 e
example : tests check_651d17aa03ad_63 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887859d3ee5
原文节选
第五十九条（节选）　未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的，由县级以上人民政府城乡规划行政主管部门责令停止建设；
责令停止事项核对
-/
def check_751548831eca_59 : Rule :=
  ⟨"未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的", "县级以上人民政府城乡规划行政主管部门", "停止建设", .unspecified⟩
theorem rule_751548831eca_59 (e : Evidence) :
    review check_751548831eca_59 e = .matched ↔ confirmed check_751548831eca_59 e :=
  matched_iff check_751548831eca_59 e
example : tests check_751548831eca_59 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《新疆维吾尔自治区气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10175113b20dd29a3
原文节选
第三十六条（节选）　违反本条例规定，开展气候资源探测活动未向自治区气象主管机构备案的，由县级以上气象主管机构责令限期改正，
责令限期改正事项核对
-/
def check_23e9330b4222_36 : Rule :=
  ⟨"违反本条例规定，开展气候资源探测活动未向自治区气象主管机构备案的", "县级以上气象主管机构", "改正", .deadline⟩
theorem rule_23e9330b4222_36 (e : Evidence) :
    review check_23e9330b4222_36 e = .matched ↔ confirmed check_23e9330b4222_36 e :=
  matched_iff check_23e9330b4222_36 e
example : tests check_23e9330b4222_36 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《新疆维吾尔自治区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e91cbccbe16f5
原文节选
第八十五条（节选）　物业服务人违反本条例规定，解除、终止物业服务合同后拒不办理退出手续、擅自撤离或者停止物业服务的，由县级以上人民政府住房城乡建设主管部门责令限期改正，
责令限期改正事项核对
-/
def check_4ff48313a194_85 : Rule :=
  ⟨"物业服务人违反本条例规定，解除、终止物业服务合同后拒不办理退出手续、擅自撤离或者停止物业服务的", "县级以上人民政府住房城乡建设主管部门", "改正", .deadline⟩
theorem rule_4ff48313a194_85 (e : Evidence) :
    review check_4ff48313a194_85 e = .matched ↔ confirmed check_4ff48313a194_85 e :=
  matched_iff check_4ff48313a194_85 e
example : tests check_4ff48313a194_85 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《新疆维吾尔自治区网络文明建设条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6de5e5ce75e0
原文节选
第三十条（节选）　违反本条例第二十条第二款规定的，由网信部门责令改正；
责令改正事项核对
-/
def check_d5b18d4c8fee_30 : Rule :=
  ⟨"违反本条例第二十条第二款规定的", "网信部门", "改正", .unspecified⟩
theorem rule_d5b18d4c8fee_30 (e : Evidence) :
    review check_d5b18d4c8fee_30 e = .matched ↔ confirmed check_d5b18d4c8fee_30 e :=
  matched_iff check_d5b18d4c8fee_30 e
example : tests check_d5b18d4c8fee_30 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《新疆维吾尔自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39f0b12ba4
原文节选
第四十二条（节选）　违反本条例第十四条规定的，不按照规定配置巡游出租汽车相关设备的，由县级以上交通运输主管部门责令改正，
责令改正事项核对
-/
def check_cf90d061170f_42 : Rule :=
  ⟨"违反本条例第十四条规定的，不按照规定配置巡游出租汽车相关设备的", "县级以上交通运输主管部门", "改正", .unspecified⟩
theorem rule_cf90d061170f_42 (e : Evidence) :
    review check_cf90d061170f_42 e = .matched ↔ confirmed check_cf90d061170f_42 e :=
  matched_iff check_cf90d061170f_42 e
example : tests check_cf90d061170f_42 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《新疆维吾尔自治区铁路安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6dec569861a4
原文节选
第四十条（节选）　违反本条例第十六条规定，在铁路线路安全保护区内焚烧草木、垃圾、祭品等容易产生烟雾、粉尘、火焰的物质，实施危及铁路安全的开垦土地行为，由铁路监管部门责令改正；
责令改正事项核对
-/
def check_4dbc59060259_40 : Rule :=
  ⟨"违反本条例第十六条规定，在铁路线路安全保护区内焚烧草木、垃圾、祭品等容易产生烟雾、粉尘、火焰的物质，实施危及铁路安全的开垦土地行为", "铁路监管部门", "改正", .unspecified⟩
theorem rule_4dbc59060259_40 (e : Evidence) :
    review check_4dbc59060259_40 e = .matched ↔ confirmed check_4dbc59060259_40 e :=
  matched_iff check_4dbc59060259_40 e
example : tests check_4dbc59060259_40 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《新疆维吾尔自治区防范和惩治网络传播虚假信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282664f268ed
原文节选
第十八条（节选）　信息网络服务提供者对法律、行政法规禁止发布或者传输的信息未停止传输、采取消除等处置措施、保存有关记录的，由自治区网信等主管部门责令改正，
责令改正事项核对
-/
def check_9f36dea8153e_18 : Rule :=
  ⟨"信息网络服务提供者对法律、行政法规禁止发布或者传输的信息未停止传输、采取消除等处置措施、保存有关记录的", "自治区网信等主管部门", "改正", .unspecified⟩
theorem rule_9f36dea8153e_18 (e : Evidence) :
    review check_9f36dea8153e_18 e = .matched ↔ confirmed check_9f36dea8153e_18 e :=
  matched_iff check_9f36dea8153e_18 e
example : tests check_9f36dea8153e_18 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d
原文节选
第四十六条（节选）　违反本条例第二十五条规定，食品小作坊违反包装要求的，由县级以上人民政府市场监督管理部门责令限期改正，
责令限期改正事项核对
-/
def check_60dd0b435128_46 : Rule :=
  ⟨"违反本条例第二十五条规定，食品小作坊违反包装要求的", "县级以上人民政府市场监督管理部门", "改正", .deadline⟩
theorem rule_60dd0b435128_46 (e : Evidence) :
    review check_60dd0b435128_46 e = .matched ↔ confirmed check_60dd0b435128_46 e :=
  matched_iff check_60dd0b435128_46 e
example : tests check_60dd0b435128_46 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《新疆维吾尔自治区食品小作坊、小餐饮店、小食杂店和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d3016811ec9ad2015d
原文节选
第四十八条（节选）　违反本条例第三十九条第一款规定，由县级以上人民政府市场监督管理等部门责令限期改正，
责令限期改正事项核对
-/
def check_60dd0b435128_48 : Rule :=
  ⟨"违反本条例第三十九条第一款规定", "县级以上人民政府市场监督管理等部门", "改正", .deadline⟩
theorem rule_60dd0b435128_48 (e : Evidence) :
    review check_60dd0b435128_48 e = .matched ↔ confirmed check_60dd0b435128_48 e :=
  matched_iff check_60dd0b435128_48 e
example : tests check_60dd0b435128_48 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

end LocalLaw.Supplement

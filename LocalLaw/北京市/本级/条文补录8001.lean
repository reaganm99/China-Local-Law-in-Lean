import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第十四条（节选）　同意适用电子送达方式的，在北京市企业登记服务平台中填写的电子邮箱、传真号、移动即时通讯账号等视为电子法律文书送达地址，但法律法规另有规定的除外。
另有规定例外核对
-/
def check_00d0640f5c72_14 : Rule :=
  ⟨"同意适用电子送达方式的，在北京市企业登记服务平台中填写的电子邮箱、传真号、移动即时通讯账号等视为电子法律文书送达地址，但", "法律法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_00d0640f5c72_14 (e : Evidence) :
    review check_00d0640f5c72_14 e = branch check_00d0640f5c72_14 ↔ matched check_00d0640f5c72_14 e :=
  branch_iff check_00d0640f5c72_14 e
example : tests check_00d0640f5c72_14 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第三十七条（节选）　电子证照与纸质证照具有同等法律效力，但法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_00d0640f5c72_37 : Rule :=
  ⟨"电子证照与纸质证照具有同等法律效力，但", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_00d0640f5c72_37 (e : Evidence) :
    review check_00d0640f5c72_37 e = branch check_00d0640f5c72_37 ↔ matched check_00d0640f5c72_37 e :=
  branch_iff check_00d0640f5c72_37 e
example : tests check_00d0640f5c72_37 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《北京市促进私营个体经济发展条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d4637b795d34
原文节选
第三十六条（节选）　违反本条例应当追究法律责任的，法律、法规已有规定的，从其规定；
另有规定援引核对
-/
def check_30c186e41709_36 : Rule :=
  ⟨"违反本条例应当追究法律责任的，", "法律、法规已有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_30c186e41709_36 (e : Evidence) :
    review check_30c186e41709_36 e = branch check_30c186e41709_36 ↔ matched check_30c186e41709_36 e :=
  branch_iff check_30c186e41709_36 e
example : tests check_30c186e41709_36 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《北京市农村股份合作企业暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7
原文节选
第十四条（节选）　以工业产权、非专利技术作价入股的金额不得超过企业注册资本总额的百分之二十，国家另有规定的从其规定。
另有规定援引核对
-/
def check_60370634f57d_14 : Rule :=
  ⟨"以工业产权、非专利技术作价入股的金额不得超过企业注册资本总额的百分之二十，", "国家另有规定", "的从其规定", .state, [], true⟩
theorem rule_60370634f57d_14 (e : Evidence) :
    review check_60370634f57d_14 e = branch check_60370634f57d_14 ↔ matched check_60370634f57d_14 e :=
  branch_iff check_60370634f57d_14 e
example : tests check_60370634f57d_14 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered] := by rfl

/- 《北京市实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128041e3545bc
原文节选
第二条（节选）　法律、法规另有规定的除外。
另有规定例外核对
-/
def check_27499f068498_2 : Rule :=
  ⟨"", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_27499f068498_2 (e : Evidence) :
    review check_27499f068498_2 e = branch check_27499f068498_2 ↔ matched check_27499f068498_2 e :=
  branch_iff check_27499f068498_2 e
example : tests check_27499f068498_2 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《北京市实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eedf0294f061e
原文节选
第二十一条（节选）　堤路结合的大坝、堤防、闸桥限制超重车辆通行，非堤路结合的大坝、堤防、闸桥禁止机动车辆通行，主管部门应当设立标志，但法律、法规另有规定的除外。
另有规定例外核对
-/
def check_48a8b1488034_21 : Rule :=
  ⟨"堤路结合的大坝、堤防、闸桥限制超重车辆通行，非堤路结合的大坝、堤防、闸桥禁止机动车辆通行，主管部门应当设立标志，但", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_48a8b1488034_21 (e : Evidence) :
    review check_48a8b1488034_21 e = branch check_48a8b1488034_21 ↔ matched check_48a8b1488034_21 e :=
  branch_iff check_48a8b1488034_21 e
example : tests check_48a8b1488034_21 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《北京市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d45e30655ceb
原文节选
第十五条（节选）　技术交易中介服务机构应当依法注册或者登记，国家对资质另有规定的，从其规定。
另有规定援引核对
-/
def check_c045ca4c6261_15 : Rule :=
  ⟨"技术交易中介服务机构应当依法注册或者登记，", "国家对资质另有规定", "的，从其规定", .state, [], true⟩
theorem rule_c045ca4c6261_15 (e : Evidence) :
    review check_c045ca4c6261_15 e = branch check_c045ca4c6261_15 ↔ matched check_c045ca4c6261_15 e :=
  branch_iff check_c045ca4c6261_15 e
example : tests check_c045ca4c6261_15 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered] := by rfl

/- 《北京市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197d45e30655ceb
原文节选
第二十四条（节选）　但法律或者行政法规另有规定的，从其规定。
另有规定援引核对
-/
def check_c045ca4c6261_24 : Rule :=
  ⟨"但", "法律或者行政法规另有规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_c045ca4c6261_24 (e : Evidence) :
    review check_c045ca4c6261_24 e = branch check_c045ca4c6261_24 ↔ matched check_c045ca4c6261_24 e :=
  branch_iff check_c045ca4c6261_24 e
example : tests check_c045ca4c6261_24 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《北京市推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181922891870192794e44700f05
原文节选
第九条（节选）　社会保障卡依法具有在京津冀办理社会保障及其他公共服务事项的身份凭证功能，法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_45d8995b8dcc_9 : Rule :=
  ⟨"社会保障卡依法具有在京津冀办理社会保障及其他公共服务事项的身份凭证功能，", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_45d8995b8dcc_9 (e : Evidence) :
    review check_45d8995b8dcc_9 e = branch check_45d8995b8dcc_9 ↔ matched check_45d8995b8dcc_9 e :=
  branch_iff check_45d8995b8dcc_9 e
example : tests check_45d8995b8dcc_9 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《北京市数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018634fb58021e67
原文节选
第二十条（节选）　除法律、行政法规另有规定外，在确保安全的前提下，单位和个人可以对城市基础设施、建筑物、构筑物、物品等进行数字化仿真，并对所形成的数字化产品持有相关权益，但需经相关权利人和有关部门同意的，应当经其同意。
另有规定例外核对
-/
def check_38d40b066a52_20 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，在确保安全的前提下，单位和个人可以对城市基础设施、建筑物、构筑物、物品等进行数字化仿真，并对所形成的数字化产品持有相关权益，但需经相关权利人和有关部门同意的，应当经其同意", .law, [.administrative], false⟩
theorem rule_38d40b066a52_20 (e : Evidence) :
    review check_38d40b066a52_20 e = branch check_38d40b066a52_20 ↔ matched check_38d40b066a52_20 e :=
  branch_iff check_38d40b066a52_20 e
example : tests check_38d40b066a52_20 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《北京市统计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc40e33d3d
原文节选
第二十三条（节选）　市和区、县人民政府统计机构及有关部门在本市组织开展统计调查取得的统计资料应当共享，国家另有规定的除外。
另有规定例外核对
-/
def check_a87a2afb3323_23 : Rule :=
  ⟨"市和区、县人民政府统计机构及有关部门在本市组织开展统计调查取得的统计资料应当共享，", "国家另有规定", "的除外", .state, [], false⟩
theorem rule_a87a2afb3323_23 (e : Evidence) :
    review check_a87a2afb3323_23 e = branch check_a87a2afb3323_23 ↔ matched check_a87a2afb3323_23 e :=
  branch_iff check_a87a2afb3323_23 e
example : tests check_a87a2afb3323_23 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第二条（节选）　法律、法规对森林、古树名木、公园、自然保护区、风景名胜区有规定的，适用其规定。
另有规定援引核对
-/
def check_0073d439641f_2 : Rule :=
  ⟨"", "法律、法规对森林、古树名木、公园、自然保护区、风景名胜区有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_0073d439641f_2 (e : Evidence) :
    review check_0073d439641f_2 e = branch check_0073d439641f_2 ↔ matched check_0073d439641f_2 e :=
  branch_iff check_0073d439641f_2 e
example : tests check_0073d439641f_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement

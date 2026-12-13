import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《西安城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601956014ec65531b
原文节选
第十二条（节选）　西安城墙的修缮依照国家文物保护工程管理有关规定执行。
明列依据与办理记录核对
-/
def check_277ff1d04d15_12 : Rule :=
  ⟨"西安城墙的修缮", .record, .rule, "依照国家文物保护工程管理有关规定", "执行"⟩
theorem rule_277ff1d04d15_12 (e : Evidence) :
    review check_277ff1d04d15_12 e = .matched ↔ confirmed check_277ff1d04d15_12 e :=
  matched_iff check_277ff1d04d15_12 e
example : tests check_277ff1d04d15_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《西安城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601956014ec65531b
原文节选
第十六条（节选）　建设控制地带内建筑物的高度和形式应当按照《西安历史文化名城保护条例》的规定执行。
明列依据与办理记录核对
-/
def check_277ff1d04d15_16 : Rule :=
  ⟨"建设控制地带内建筑物的高度和形式", .duty, .rule, "按照《西安历史文化名城保护条例》的规定", "执行"⟩
theorem rule_277ff1d04d15_16 (e : Evidence) :
    review check_277ff1d04d15_16 e = .matched ↔ confirmed check_277ff1d04d15_16 e :=
  matched_iff check_277ff1d04d15_16 e
example : tests check_277ff1d04d15_16 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《西安市中等职业技术教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f1cf4092a00
原文节选
第十九条（节选）　经人力资源和社会保障行政部门认定的中等职业教育机构开展失业人员再就业培训按规定享受补贴。
明列依据与办理记录核对
-/
def check_ab9b3469abc2_19 : Rule :=
  ⟨"经人力资源和社会保障行政部门认定的中等职业教育机构开展失业人员再就业培训", .record, .rule, "按规定", "享受补贴"⟩
theorem rule_ab9b3469abc2_19 (e : Evidence) :
    review check_ab9b3469abc2_19 e = .matched ↔ confirmed check_ab9b3469abc2_19 e :=
  matched_iff check_ab9b3469abc2_19 e
example : tests check_ab9b3469abc2_19 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《西安市中等职业技术教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f1cf4092a00
原文节选
第三十二条（节选）　在条件艰苦地区工作的教师，按规定享受补贴和优惠待遇。
明列依据与办理记录核对
-/
def check_ab9b3469abc2_32 : Rule :=
  ⟨"在条件艰苦地区工作的教师，", .record, .rule, "按规定", "享受补贴和优惠待遇"⟩
theorem rule_ab9b3469abc2_32 (e : Evidence) :
    review check_ab9b3469abc2_32 e = .matched ↔ confirmed check_ab9b3469abc2_32 e :=
  matched_iff check_ab9b3469abc2_32 e
example : tests check_ab9b3469abc2_32 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《西安市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195601158c91b05
原文节选
第七条（节选）　市、区县人民政府根据经济社会发展需要，推进城乡公共汽车客运一体化发展，
实际情况和需要核对
-/
def check_deb1de553f84_7 : Rule :=
  ⟨"市、区县人民政府", .record, .need, "根据经济社会发展需要", "推进城乡公共汽车客运一体化发展"⟩
theorem rule_deb1de553f84_7 (e : Evidence) :
    review check_deb1de553f84_7 e = .matched ↔ confirmed check_deb1de553f84_7 e :=
  matched_iff check_deb1de553f84_7 e
example : tests check_deb1de553f84_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文节选
第十九条（节选）　公园建设项目的勘察、设计、施工、监理等，应当按照国家、省、市有关规定执行。
明列依据与办理记录核对
-/
def check_429505fb179b_19 : Rule :=
  ⟨"公园建设项目的勘察、设计、施工、监理等，", .duty, .rule, "按照国家、省、市有关规定", "执行"⟩
theorem rule_429505fb179b_19 (e : Evidence) :
    review check_429505fb179b_19 e = .matched ↔ confirmed check_429505fb179b_19 e :=
  matched_iff check_429505fb179b_19 e
example : tests check_429505fb179b_19 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《西安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd4019913a7eb30025f
原文节选
第二条（节选）　市人民政府规章的制定、修改、废止和解释，依照有关法律法规以及本条例的相关规定执行。
明列依据与办理记录核对
-/
def check_3c64ec771c33_2 : Rule :=
  ⟨"市人民政府规章的制定、修改、废止和解释，", .record, .rule, "依照有关法律法规以及本条例的相关规定", "执行"⟩
theorem rule_3c64ec771c33_2 (e : Evidence) :
    review check_3c64ec771c33_2 e = .matched ↔ confirmed check_3c64ec771c33_2 e :=
  matched_iff check_3c64ec771c33_2 e
example : tests check_3c64ec771c33_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《西安市城市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79d566f8545c
原文节选
第十四条（节选）　市住房建设行政主管部门根据综合管廊专项规划，编制综合管廊中长期建设计划和年度实施计划，
明列依据与办理记录核对
-/
def check_917b78c19c03_14 : Rule :=
  ⟨"市住房建设行政主管部门", .record, .plan, "根据综合管廊专项规划", "编制综合管廊中长期建设计划和年度实施计划"⟩
theorem rule_917b78c19c03_14 (e : Evidence) :
    review check_917b78c19c03_14 e = .matched ↔ confirmed check_917b78c19c03_14 e :=
  matched_iff check_917b78c19c03_14 e
example : tests check_917b78c19c03_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文节选
第十二条（节选）　采取本条例第十一条规定措施需要使用住宅专项维修资金的，依照有关规定办理。
明列依据与办理记录核对
-/
def check_6308d9e71cf0_12 : Rule :=
  ⟨"采取本条例第十一条规定措施需要使用住宅专项维修资金的，", .record, .rule, "依照有关规定", "办理"⟩
theorem rule_6308d9e71cf0_12 (e : Evidence) :
    review check_6308d9e71cf0_12 e = .matched ↔ confirmed check_6308d9e71cf0_12 e :=
  matched_iff check_6308d9e71cf0_12 e
example : tests check_6308d9e71cf0_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文节选
第十五条（节选）　房屋及其搁置物、悬挂物发生倒塌、脱落、坠落造成他人损害的赔偿责任，依照《中华人民共和国民法典》等法律、法规的规定确定。
明列依据与办理记录核对
-/
def check_6308d9e71cf0_15 : Rule :=
  ⟨"房屋及其搁置物、悬挂物发生倒塌、脱落、坠落造成他人损害的赔偿责任，", .record, .rule, "依照《中华人民共和国民法典》等法律、法规的规定", "确定"⟩
theorem rule_6308d9e71cf0_15 (e : Evidence) :
    review check_6308d9e71cf0_15 e = .matched ↔ confirmed check_6308d9e71cf0_15 e :=
  matched_iff check_6308d9e71cf0_15 e
example : tests check_6308d9e71cf0_15 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《西安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a66735300db
原文节选
第五十一条（节选）　古树名木的保护和管理按照《西安市古树名木保护条例》的规定执行。
明列依据与办理记录核对
-/
def check_b6800c02fabb_51 : Rule :=
  ⟨"古树名木的保护和管理", .record, .rule, "按照《西安市古树名木保护条例》的规定", "执行"⟩
theorem rule_b6800c02fabb_51 (e : Evidence) :
    review check_b6800c02fabb_51 e = .matched ↔ confirmed check_b6800c02fabb_51 e :=
  matched_iff check_b6800c02fabb_51 e
example : tests check_b6800c02fabb_51 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《西安市城市饮用水源污染防治管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970646cb240b
原文节选
第二十二条（节选）　规划行政管理部门对城市饮用水源保护区内及其周围建设的项目依照有关法律法规和本条例规定进行审批，
明列依据与办理记录核对
-/
def check_db0e6432d667_22 : Rule :=
  ⟨"规划行政管理部门对城市饮用水源保护区内及其周围建设的项目", .record, .rule, "依照有关法律法规和本条例规定", "进行审批"⟩
theorem rule_db0e6432d667_22 (e : Evidence) :
    review check_db0e6432d667_22 e = .matched ↔ confirmed check_db0e6432d667_22 e :=
  matched_iff check_db0e6432d667_22 e
example : tests check_db0e6432d667_22 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《西安市外商投资企业和私人投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ae6e21a1
原文节选
第二十九条（节选）　中外合资经营企业、中外合作经营企业专职工会主席待遇，按照相关规定执行。
明列依据与办理记录核对
-/
def check_8c883f548e4a_29 : Rule :=
  ⟨"中外合资经营企业、中外合作经营企业专职工会主席待遇，", .record, .rule, "按照相关规定", "执行"⟩
theorem rule_8c883f548e4a_29 (e : Evidence) :
    review check_8c883f548e4a_29 e = .matched ↔ confirmed check_8c883f548e4a_29 e :=
  matched_iff check_8c883f548e4a_29 e
example : tests check_8c883f548e4a_29 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文节选
第三十四条（节选）　规划道路红线或者现状道路边线与合法建筑物、构筑物外缘之间的开放式场地，其相应的产权单位应当按照市政工程设施的标准建设、养护，
明列依据与办理记录核对
-/
def check_138cc67b1861_34 : Rule :=
  ⟨"规划道路红线或者现状道路边线与合法建筑物、构筑物外缘之间的开放式场地，其相应的产权单位", .duty, .standard, "按照市政工程设施的标准", "建设、养护"⟩
theorem rule_138cc67b1861_34 (e : Evidence) :
    review check_138cc67b1861_34 e = .matched ↔ confirmed check_138cc67b1861_34 e :=
  matched_iff check_138cc67b1861_34 e
example : tests check_138cc67b1861_34 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《西安市开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fda6f0e4c2395
原文节选
第十七条（节选）　开发区内的企业和其他经济组织或者个人应遵守国家税收、物价、统计、会计等法律、法规，按规定向开发区管理委员会及市人民政府相关部门报送有关报表，
明列依据与办理记录核对
-/
def check_55d766e71e23_17 : Rule :=
  ⟨"开发区内的企业和其他经济组织或者个人应遵守国家税收、物价、统计、会计等法律、法规，", .record, .rule, "按规定", "向开发区管理委员会及市人民政府相关部门报送有关报表"⟩
theorem rule_55d766e71e23_17 (e : Evidence) :
    review check_55d766e71e23_17 e = .matched ↔ confirmed check_55d766e71e23_17 e :=
  matched_iff check_55d766e71e23_17 e
example : tests check_55d766e71e23_17 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文节选
第十五条（节选）　门头牌匾附带商业广告内容或者在单位、个体工商户经营地、办公地以外设置的，按照户外广告设置相关规定管理。
明列依据与办理记录核对
-/
def check_99a294d7202d_15 : Rule :=
  ⟨"门头牌匾附带商业广告内容或者在单位、个体工商户经营地、办公地以外设置的，", .record, .rule, "按照户外广告设置相关规定", "管理"⟩
theorem rule_99a294d7202d_15 (e : Evidence) :
    review check_99a294d7202d_15 e = .matched ↔ confirmed check_99a294d7202d_15 e :=
  matched_iff check_99a294d7202d_15 e
example : tests check_99a294d7202d_15 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《西安市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a00d68d98e6bbf
原文节选
第十六条（节选）　建筑垃圾、渣土的清运按照《西安市建筑垃圾管理条例》的规定执行。
明列依据与办理记录核对
-/
def check_725e4391ea74_16 : Rule :=
  ⟨"建筑垃圾、渣土的清运", .record, .rule, "按照《西安市建筑垃圾管理条例》的规定", "执行"⟩
theorem rule_725e4391ea74_16 (e : Evidence) :
    review check_725e4391ea74_16 e = .matched ↔ confirmed check_725e4391ea74_16 e :=
  matched_iff check_725e4391ea74_16 e
example : tests check_725e4391ea74_16 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《西安市敬老优待规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ec85e8346faa
原文节选
第六条（节选）　计划生育特殊家庭老年人按照有关规定享受特别扶助金。
明列依据与办理记录核对
-/
def check_6506d34250ff_6 : Rule :=
  ⟨"计划生育特殊家庭老年人", .record, .rule, "按照有关规定", "享受特别扶助金"⟩
theorem rule_6506d34250ff_6 (e : Evidence) :
    review check_6506d34250ff_6 e = .matched ↔ confirmed check_6506d34250ff_6 e :=
  matched_iff check_6506d34250ff_6 e
example : tests check_6506d34250ff_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第三十一条（节选）　市、区县人民政府和开发区管理委员会应当根据旅游观光的需要，在历史文化街区、建筑物设置统一的说明标牌，
实际情况和需要核对
-/
def check_14146639e4df_31 : Rule :=
  ⟨"市、区县人民政府和开发区管理委员会", .duty, .need, "根据旅游观光的需要", "在历史文化街区、建筑物设置统一的说明标牌"⟩
theorem rule_14146639e4df_31 (e : Evidence) :
    review check_14146639e4df_31 e = .matched ↔ confirmed check_14146639e4df_31 e :=
  matched_iff check_14146639e4df_31 e
example : tests check_14146639e4df_31 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《西安市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d6650922c9e
原文节选
第四十条（节选）　被国家或者省确定为绿色城区或者绿色建筑的，按照国家、省及本市有关规定给予补贴奖励。
明列依据与办理记录核对
-/
def check_954c46650cc6_40 : Rule :=
  ⟨"被国家或者省确定为绿色城区或者绿色建筑的，", .record, .rule, "按照国家、省及本市有关规定", "给予补贴奖励"⟩
theorem rule_954c46650cc6_40 (e : Evidence) :
    review check_954c46650cc6_40 e = .matched ↔ confirmed check_954c46650cc6_40 e :=
  matched_iff check_954c46650cc6_40 e
example : tests check_954c46650cc6_40 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《西安市流动人口计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6fa847231a
原文节选
第二十七条（节选）　流动人口申请再生育的，依照女方户籍所在地有关规定办理。
明列依据与办理记录核对
-/
def check_4c967de3368c_27 : Rule :=
  ⟨"流动人口申请再生育的，", .record, .rule, "依照女方户籍所在地有关规定", "办理"⟩
theorem rule_4c967de3368c_27 (e : Evidence) :
    review check_4c967de3368c_27 e = .matched ↔ confirmed check_4c967de3368c_27 e :=
  matched_iff check_4c967de3368c_27 e
example : tests check_4c967de3368c_27 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《西安市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79a53ee8521e
原文节选
第十二条（节选）　价格认证中心根据价格鉴证需要，可要求委托人提供涉案物品的有关资料、账目、文件，
实际情况和需要核对
-/
def check_c82fa09f88f7_12 : Rule :=
  ⟨"价格认证中心", .record, .need, "根据价格鉴证需要", "可要求委托人提供涉案物品的有关资料、账目、文件"⟩
theorem rule_c82fa09f88f7_12 (e : Evidence) :
    review check_c82fa09f88f7_12 e = .matched ↔ confirmed check_c82fa09f88f7_12 e :=
  matched_iff check_c82fa09f88f7_12 e
example : tests check_c82fa09f88f7_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《西安市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79a53ee8521e
原文节选
第十九条（节选）　收费标准按国家和省有关规定执行。
明列依据与办理记录核对
-/
def check_c82fa09f88f7_19 : Rule :=
  ⟨"收费标准", .record, .rule, "按国家和省有关规定", "执行"⟩
theorem rule_c82fa09f88f7_19 (e : Evidence) :
    review check_c82fa09f88f7_19 e = .matched ↔ confirmed check_c82fa09f88f7_19 e :=
  matched_iff check_c82fa09f88f7_19 e
example : tests check_c82fa09f88f7_19 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《西安市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79affda20685
原文节选
第二十八条（节选）　在统计法律、法规和统计制度规定的统计调查项目之外提供的统计信息咨询和委托调查，按国家的有关规定执行，
明列依据与办理记录核对
-/
def check_96b0e35bfeda_28 : Rule :=
  ⟨"在统计法律、法规和统计制度规定的统计调查项目之外提供的统计信息咨询和委托调查，", .record, .rule, "按国家的有关规定", "执行"⟩
theorem rule_96b0e35bfeda_28 (e : Evidence) :
    review check_96b0e35bfeda_28 e = .matched ↔ confirmed check_96b0e35bfeda_28 e :=
  matched_iff check_96b0e35bfeda_28 e
example : tests check_96b0e35bfeda_28 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《西安市股份合作制企业条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fdf1c9c
原文节选
第九条（节选）　承担市场主体登记工作的部门对申请登记股份合作制企业的，应当根据国家法律法规和本条例的有关规定进行审查，
明列依据与办理记录核对
-/
def check_76c98eb6d021_9 : Rule :=
  ⟨"承担市场主体登记工作的部门对申请登记股份合作制企业的，", .duty, .rule, "根据国家法律法规和本条例的有关规定", "进行审查"⟩
theorem rule_76c98eb6d021_9 (e : Evidence) :
    review check_76c98eb6d021_9 e = .matched ↔ confirmed check_76c98eb6d021_9 e :=
  matched_iff check_76c98eb6d021_9 e
example : tests check_76c98eb6d021_9 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《西安市股份合作制企业条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fdf1c9c
原文节选
第三十四条（节选）　股份合作制企业年度亏损的弥补，依照国家有关法律法规的规定办理。
明列依据与办理记录核对
-/
def check_76c98eb6d021_34 : Rule :=
  ⟨"股份合作制企业年度亏损的弥补，", .record, .rule, "依照国家有关法律法规的规定", "办理"⟩
theorem rule_76c98eb6d021_34 (e : Evidence) :
    review check_76c98eb6d021_34 e = .matched ↔ confirmed check_76c98eb6d021_34 e :=
  matched_iff check_76c98eb6d021_34 e
example : tests check_76c98eb6d021_34 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《西安市蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019448ca43766b58
原文节选
第八条（节选）　本市蔬菜基地面积，按城市人口人均0.04亩的标准实行总量控制，
明列依据与办理记录核对
-/
def check_3b62a3db8c7f_8 : Rule :=
  ⟨"本市蔬菜基地面积，", .record, .standard, "按城市人口人均0.04亩的标准", "实行总量控制"⟩
theorem rule_3b62a3db8c7f_8 (e : Evidence) :
    review check_3b62a3db8c7f_8 e = .matched ↔ confirmed check_3b62a3db8c7f_8 e :=
  matched_iff check_3b62a3db8c7f_8 e
example : tests check_3b62a3db8c7f_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《西安市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173c33d7af9289a
原文节选
第六十六条（节选）　国家电动自行车新标准实施前的过渡期内，超标电动自行车的管理按有关规定执行。
明列依据与办理记录核对
-/
def check_7a974c3dd5b4_66 : Rule :=
  ⟨"国家电动自行车新标准实施前的过渡期内，超标电动自行车的管理", .record, .rule, "按有关规定", "执行"⟩
theorem rule_7a974c3dd5b4_66 (e : Evidence) :
    review check_7a974c3dd5b4_66 e = .matched ↔ confirmed check_7a974c3dd5b4_66 e :=
  matched_iff check_7a974c3dd5b4_66 e
example : tests check_7a974c3dd5b4_66 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《西安市黑河引水系统保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019193468c0a42d6
原文节选
第二十二条（节选）　跨行政区域的黑河引水系统水源的保护管理，按照《陕西省城市饮用水水源保护区环境保护条例》的规定执行。
明列依据与办理记录核对
-/
def check_f1c3fa3435d7_22 : Rule :=
  ⟨"跨行政区域的黑河引水系统水源的保护管理，", .record, .rule, "按照《陕西省城市饮用水水源保护区环境保护条例》的规定", "执行"⟩
theorem rule_f1c3fa3435d7_22 (e : Evidence) :
    review check_f1c3fa3435d7_22 e = .matched ↔ confirmed check_f1c3fa3435d7_22 e :=
  matched_iff check_f1c3fa3435d7_22 e
example : tests check_f1c3fa3435d7_22 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

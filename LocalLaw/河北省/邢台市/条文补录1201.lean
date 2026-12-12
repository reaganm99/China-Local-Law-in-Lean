import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《邢台市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019034b81ca01508
原文节选
第十八条（节选）　市、县级人民政府应当定期组织有关部门和专家对历史文化名城、名镇、名村、街区保护规划的实施情况进行检查和评估，
周期办理
-/
def check_30d470be526d_18 : Rule := ⟨.period, "市、县级人民政府", "定期", "组织有关部门和专家对历史文化名城、名镇、名村、街区保护规划的实施情况进行检查和评估"⟩
theorem rule_30d470be526d_18 (e : Evidence) :
    review check_30d470be526d_18 e = .complete ↔ fulfilled check_30d470be526d_18 e :=
  complete_iff check_30d470be526d_18 e
example : tests check_30d470be526d_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《邢台市古树名木保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3366a73e98
原文节选
第十四条（节选）　县级人民政府古树名木主管部门应当按照本省有关规定设置古树名木保护标牌，
依指定依据办理
-/
def check_5a1d8e80f35b_14 : Rule := ⟨.basis, "县级人民政府古树名木主管部门", "按照本省有关规定", "设置古树名木保护标牌"⟩
theorem rule_5a1d8e80f35b_14 (e : Evidence) :
    review check_5a1d8e80f35b_14 e = .complete ↔ fulfilled check_5a1d8e80f35b_14 e :=
  complete_iff check_5a1d8e80f35b_14 e
example : tests check_5a1d8e80f35b_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《邢台市古树名木保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3366a73e98
原文节选
第二十六条（节选）　市、县级人民政府古树名木主管部门应当及时将本行政区域内的古树名木数据信息归集至国家古树名木保护管理信息平台。
及时办理
-/
def check_5a1d8e80f35b_26 : Rule := ⟨.time, "市、县级人民政府古树名木主管部门", "及时", "将本行政区域内的古树名木数据信息归集至国家古树名木保护管理信息平台"⟩
theorem rule_5a1d8e80f35b_26 (e : Evidence) :
    review check_5a1d8e80f35b_26 e = .complete ↔ fulfilled check_5a1d8e80f35b_26 e :=
  complete_iff check_5a1d8e80f35b_26 e
example : tests check_5a1d8e80f35b_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《邢台市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f445150fcc
原文节选
第九条（节选）　市人民政府法制工作主管部门应当及时跟踪了解政府各部门落实市人民代表大会常务委员会立法规划和立法计划的情况，
及时办理
-/
def check_fa1053320658_9 : Rule := ⟨.time, "市人民政府法制工作主管部门", "及时", "跟踪了解政府各部门落实市人民代表大会常务委员会立法规划和立法计划的情况"⟩
theorem rule_fa1053320658_9 (e : Evidence) :
    review check_fa1053320658_9 e = .complete ↔ fulfilled check_fa1053320658_9 e :=
  complete_iff check_fa1053320658_9 e
example : tests check_fa1053320658_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《邢台市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f445150fcc
原文节选
第四十五条（节选）　地方性法规公告公布后，法规文本以及法规草案的说明、审议结果报告等，应当及时在市人民代表大会常务委员会公报和邢台人大网站以及本市范围内发行的报纸上刊载。
及时办理
-/
def check_fa1053320658_45 : Rule := ⟨.time, "地方性法规公告公布后，法规文本以及法规草案的说明、审议结果报告等，", "及时", "在市人民代表大会常务委员会公报和邢台人大网站以及本市范围内发行的报纸上刊载"⟩
theorem rule_fa1053320658_45 (e : Evidence) :
    review check_fa1053320658_45 e = .complete ↔ fulfilled check_fa1053320658_45 e :=
  complete_iff check_fa1053320658_45 e
example : tests check_fa1053320658_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《邢台市城乡生活垃圾处理一体化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688352e3d11988
原文节选
第二十八条（节选）　市、县级人民政府环境卫生行政主管部门应当会同有关部门制定城乡生活垃圾清扫、收集、运输和处置应急预案，
会同办理
-/
def check_46c7c08395e7_28 : Rule := ⟨.joint, "市、县级人民政府环境卫生行政主管部门", "会同有关部门", "制定城乡生活垃圾清扫、收集、运输和处置应急预案"⟩
theorem rule_46c7c08395e7_28 (e : Evidence) :
    review check_46c7c08395e7_28 e = .complete ↔ fulfilled check_46c7c08395e7_28 e :=
  complete_iff check_46c7c08395e7_28 e
example : tests check_46c7c08395e7_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《邢台市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b736cc582548
原文节选
第三十三条（节选）　城市市容和环境卫生责任人应当及时清扫、清运责任区内的垃圾、粪便，
及时办理
-/
def check_b29cbe1416e3_33 : Rule := ⟨.time, "城市市容和环境卫生责任人", "及时", "清扫、清运责任区内的垃圾、粪便"⟩
theorem rule_b29cbe1416e3_33 (e : Evidence) :
    review check_b29cbe1416e3_33 e = .complete ↔ fulfilled check_b29cbe1416e3_33 e :=
  complete_iff check_b29cbe1416e3_33 e
example : tests check_b29cbe1416e3_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《邢台市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b736cc582548
原文节选
第三十七条（节选）　产生生活垃圾的单位和个人应当依照有关规定缴纳生活垃圾处理费，
依指定依据办理
-/
def check_b29cbe1416e3_37 : Rule := ⟨.basis, "产生生活垃圾的单位和个人", "依照有关规定", "缴纳生活垃圾处理费"⟩
theorem rule_b29cbe1416e3_37 (e : Evidence) :
    review check_b29cbe1416e3_37 e = .complete ↔ fulfilled check_b29cbe1416e3_37 e :=
  complete_iff check_b29cbe1416e3_37 e
example : tests check_b29cbe1416e3_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《邢台市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174670a67017467cf9922034a
原文节选
第二十条（节选）　在城镇公共供水设施安全保护范围内，或安全保护范围外可能影响公共供水设施安全的工程项目开工前，建设单位应当会同供水单位制定相应的保护措施并组织实施。
会同办理
-/
def check_70730fdfe497_20 : Rule := ⟨.joint, "在城镇公共供水设施安全保护范围内，或安全保护范围外可能影响公共供水设施安全的工程项目开工前，建设单位", "会同供水单位", "制定相应的保护措施并组织实施"⟩
theorem rule_70730fdfe497_20 (e : Evidence) :
    review check_70730fdfe497_20 e = .complete ↔ fulfilled check_70730fdfe497_20 e :=
  complete_iff check_70730fdfe497_20 e
example : tests check_70730fdfe497_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《邢台市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3f66a03f70
原文节选
第十四条（节选）　未成年人的父母或者其他监护人发现未成年人有心理或者行为异常的，应当及时了解情况，
及时办理
-/
def check_bae0cf870a55_14 : Rule := ⟨.time, "未成年人的父母或者其他监护人发现未成年人有心理或者行为异常的，", "及时", "了解情况"⟩
theorem rule_bae0cf870a55_14 (e : Evidence) :
    review check_bae0cf870a55_14 e = .complete ↔ fulfilled check_bae0cf870a55_14 e :=
  complete_iff check_bae0cf870a55_14 e
example : tests check_bae0cf870a55_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《邢台市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3f66a03f70
原文节选
第三十六条（节选）　中小学校发现未成年学生严重违反校规校纪的，应当及时制止、管教，
及时办理
-/
def check_bae0cf870a55_36 : Rule := ⟨.time, "中小学校发现未成年学生严重违反校规校纪的，", "及时", "制止、管教"⟩
theorem rule_bae0cf870a55_36 (e : Evidence) :
    review check_bae0cf870a55_36 e = .complete ↔ fulfilled check_bae0cf870a55_36 e :=
  complete_iff check_bae0cf870a55_36 e
example : tests check_bae0cf870a55_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《邢台市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3f66a03f70
原文节选
第四十二条（节选）　图书馆、博物馆、文化馆、纪念馆、美术馆、科技馆、体育场馆、青少年宫、儿童活动中心等公共文化服务机构和爱国主义教育基地每年应当定期开展公益性家庭教育宣传、指导服务，
周期办理
-/
def check_bae0cf870a55_42 : Rule := ⟨.period, "图书馆、博物馆、文化馆、纪念馆、美术馆、科技馆、体育场馆、青少年宫、儿童活动中心等公共文化服务机构和爱国主义教育基地每年", "定期", "开展公益性家庭教育宣传、指导服务"⟩
theorem rule_bae0cf870a55_42 (e : Evidence) :
    review check_bae0cf870a55_42 e = .complete ↔ fulfilled check_bae0cf870a55_42 e :=
  complete_iff check_bae0cf870a55_42 e
example : tests check_bae0cf870a55_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《邢台市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172da4d1a7511de
原文节选
第七条（节选）　工业遗产所在地的市、县级人民政府工业和信息化行政主管部门应当会同自然资源和规划、国资、文化广电和旅游等部门组织编制工业遗产保护与利用专项规划，
会同办理
-/
def check_fe9b8ebaac3c_7 : Rule := ⟨.joint, "工业遗产所在地的市、县级人民政府工业和信息化行政主管部门", "会同自然资源和规划、国资、文化广电和旅游等部门", "组织编制工业遗产保护与利用专项规划"⟩
theorem rule_fe9b8ebaac3c_7 (e : Evidence) :
    review check_fe9b8ebaac3c_7 e = .complete ↔ fulfilled check_fe9b8ebaac3c_7 e :=
  complete_iff check_fe9b8ebaac3c_7 e
example : tests check_fe9b8ebaac3c_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《邢台市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02cc727f43b5
原文节选
第四十七条（节选）　供水、供电、供气、供热、邮政等公用企事业单位，应当向社会公开服务范围、服务条件、服务标准、服务流程、收费项目及标准、办理时限等信息，
社会公开
-/
def check_f181d0377f91_47 : Rule := ⟨.publicNotice, "供水、供电、供气、供热、邮政等公用企事业单位，", "向社会", "公开服务范围、服务条件、服务标准、服务流程、收费项目及标准、办理时限等信息"⟩
theorem rule_f181d0377f91_47 (e : Evidence) :
    review check_f181d0377f91_47 e = .complete ↔ fulfilled check_f181d0377f91_47 e :=
  complete_iff check_f181d0377f91_47 e
example : tests check_f181d0377f91_47 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《邢台市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a64f9a30aab
原文节选
第五条（节选）　市、县级人民政府水行政主管部门应当会同国土部门对辖区内河道划定河道管理范围，
会同办理
-/
def check_f451e0e16617_5 : Rule := ⟨.joint, "市、县级人民政府水行政主管部门", "会同国土部门", "对辖区内河道划定河道管理范围"⟩
theorem rule_f451e0e16617_5 (e : Evidence) :
    review check_f451e0e16617_5 e = .complete ↔ fulfilled check_f451e0e16617_5 e :=
  complete_iff check_f451e0e16617_5 e
example : tests check_f451e0e16617_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《邢台市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601657a64f9a30aab
原文节选
第九条（节选）　市、县级人民政府水行政主管部门，应当按照国家、省相关规定确定河道采砂禁采区、禁采期。
依指定依据办理
-/
def check_f451e0e16617_9 : Rule := ⟨.basis, "市、县级人民政府水行政主管部门，", "按照国家、省相关规定", "确定河道采砂禁采区、禁采期"⟩
theorem rule_f451e0e16617_9 (e : Evidence) :
    review check_f451e0e16617_9 e = .complete ↔ fulfilled check_f451e0e16617_9 e :=
  complete_iff check_f451e0e16617_9 e
example : tests check_f451e0e16617_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《邢台市百泉泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f1bfad0f96
原文节选
第九条（节选）　对在百泉泉域水资源保护工作中作出显著成绩的单位和个人，应当按照国家和省的有关规定给予表彰和奖励。
依指定依据办理
-/
def check_256c269c871b_9 : Rule := ⟨.basis, "对在百泉泉域水资源保护工作中作出显著成绩的单位和个人，", "按照国家和省的有关规定", "给予表彰和奖励"⟩
theorem rule_256c269c871b_9 (e : Evidence) :
    review check_256c269c871b_9 e = .complete ↔ fulfilled check_256c269c871b_9 e :=
  complete_iff check_256c269c871b_9 e
example : tests check_256c269c871b_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《邢台市百泉泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f1bfad0f96
原文节选
第十四条（节选）　市人民政府水行政主管部门应当会同有关部门编制历史名泉保护名录，
会同办理
-/
def check_256c269c871b_14 : Rule := ⟨.joint, "市人民政府水行政主管部门", "会同有关部门", "编制历史名泉保护名录"⟩
theorem rule_256c269c871b_14 (e : Evidence) :
    review check_256c269c871b_14 e = .complete ↔ fulfilled check_256c269c871b_14 e :=
  complete_iff check_256c269c871b_14 e
example : tests check_256c269c871b_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《邢台市百泉泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f1bfad0f96
原文节选
第三十八条（节选）　市、县、乡镇、村等各级河长应当按照相关规定加强对责任泉域的日常监管巡查，
依指定依据办理
-/
def check_256c269c871b_38 : Rule := ⟨.basis, "市、县、乡镇、村等各级河长", "按照相关规定", "加强对责任泉域的日常监管巡查"⟩
theorem rule_256c269c871b_38 (e : Evidence) :
    review check_256c269c871b_38 e = .complete ↔ fulfilled check_256c269c871b_38 e :=
  complete_iff check_256c269c871b_38 e
example : tests check_256c269c871b_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《邢台市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818aa15b876041
原文节选
第二十二条（节选）　市认定标准应当及时向社会公布。
及时办理
-/
def check_14e16e130e0d_22 : Rule := ⟨.time, "市认定标准", "及时", "向社会公布"⟩
theorem rule_14e16e130e0d_22 (e : Evidence) :
    review check_14e16e130e0d_22 e = .complete ↔ fulfilled check_14e16e130e0d_22 e :=
  complete_iff check_14e16e130e0d_22 e
example : tests check_14e16e130e0d_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

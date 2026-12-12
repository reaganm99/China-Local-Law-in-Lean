import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文节选
第三十条（节选）　有关专门委员会的审议意见，应当及时印发会议。
及时办理
-/
def check_b6a7b4277352_30 : Rule := ⟨.time, "有关专门委员会的审议意见，", "及时", "印发会议"⟩
theorem rule_b6a7b4277352_30 (e : Evidence) :
    review check_b6a7b4277352_30 e = .complete ↔ fulfilled check_b6a7b4277352_30 e :=
  complete_iff check_b6a7b4277352_30 e
example : tests check_b6a7b4277352_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文节选
第三十八条（节选）　有关专门委员会的审查意见应当及时印发会议。
及时办理
-/
def check_b6a7b4277352_38 : Rule := ⟨.time, "有关专门委员会的审查意见", "及时", "印发会议"⟩
theorem rule_b6a7b4277352_38 (e : Evidence) :
    review check_b6a7b4277352_38 e = .complete ↔ fulfilled check_b6a7b4277352_38 e :=
  complete_iff check_b6a7b4277352_38 e
example : tests check_b6a7b4277352_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《临汾市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190953cc9a80be9
原文节选
第六十六条（节选）　市人民代表大会通过的决议、决定和主席团发布的公告，应当及时在市主要新闻媒体、常务委员会公报和临汾人大网刊载。
及时办理
-/
def check_b6a7b4277352_66 : Rule := ⟨.time, "市人民代表大会通过的决议、决定和主席团发布的公告，", "及时", "在市主要新闻媒体、常务委员会公报和临汾人大网刊载"⟩
theorem rule_b6a7b4277352_66 (e : Evidence) :
    review check_b6a7b4277352_66 e = .complete ↔ fulfilled check_b6a7b4277352_66 e :=
  complete_iff check_b6a7b4277352_66 e
example : tests check_b6a7b4277352_66 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《临汾市体育设施建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178017bab1d1de8
原文节选
第七条（节选）　市、县（市、区）人民政府体育主管部门应当会同同级规划和自然资源等部门根据国土空间规划编制公共体育设施专项规划，
会同办理
-/
def check_b331c9de7f92_7 : Rule := ⟨.joint, "市、县（市、区）人民政府体育主管部门", "会同同级规划和自然资源等部门", "根据国土空间规划编制公共体育设施专项规划"⟩
theorem rule_b331c9de7f92_7 (e : Evidence) :
    review check_b331c9de7f92_7 e = .complete ↔ fulfilled check_b331c9de7f92_7 e :=
  complete_iff check_b331c9de7f92_7 e
example : tests check_b331c9de7f92_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《临汾市国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f53b35ea46337
原文节选
第六条（节选）　市、县（市、区）人民政府应当定期对国家湿地公园保护管理工作进行监督检查。
周期办理
-/
def check_0cf21354c052_6 : Rule := ⟨.period, "市、县（市、区）人民政府", "定期", "对国家湿地公园保护管理工作进行监督检查"⟩
theorem rule_0cf21354c052_6 (e : Evidence) :
    review check_0cf21354c052_6 e = .complete ↔ fulfilled check_0cf21354c052_6 e :=
  complete_iff check_0cf21354c052_6 e
example : tests check_0cf21354c052_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《临汾市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e80ee91fb1f2d
原文节选
第十条（节选）　公安机关应当向社会公布养犬登记办理场所。
社会公开
-/
def check_35e55a0b33be_10 : Rule := ⟨.publicNotice, "公安机关", "向社会", "公布养犬登记办理场所"⟩
theorem rule_35e55a0b33be_10 (e : Evidence) :
    review check_35e55a0b33be_10 e = .complete ↔ fulfilled check_35e55a0b33be_10 e :=
  complete_iff check_35e55a0b33be_10 e
example : tests check_35e55a0b33be_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《临汾市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e80ee91fb1f2d
原文节选
第二十三条（节选）　犬只伤害他人的，养犬人应当立即将被伤害者送至医疗卫生机构诊治，
立即办理
-/
def check_35e55a0b33be_23 : Rule := ⟨.time, "犬只伤害他人的，养犬人", "立即", "将被伤害者送至医疗卫生机构诊治"⟩
theorem rule_35e55a0b33be_23 (e : Evidence) :
    review check_35e55a0b33be_23 e = .complete ↔ fulfilled check_35e55a0b33be_23 e :=
  complete_iff check_35e55a0b33be_23 e
example : tests check_35e55a0b33be_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《临汾市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e6ddb2b4238c9
原文节选
第二十七条（节选）　市、县（市、区）人民政府环境卫生主管部门应当会同相关主管部门编制城市生活垃圾管理应急预案，
会同办理
-/
def check_fd6de7a768f1_27 : Rule := ⟨.joint, "市、县（市、区）人民政府环境卫生主管部门", "会同相关主管部门", "编制城市生活垃圾管理应急预案"⟩
theorem rule_fd6de7a768f1_27 (e : Evidence) :
    review check_fd6de7a768f1_27 e = .complete ↔ fulfilled check_fd6de7a768f1_27 e :=
  complete_iff check_fd6de7a768f1_27 e
example : tests check_fd6de7a768f1_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第四十八条（节选）　畜禽养殖场、养殖小区、屠宰场、畜产品加工厂、畜禽交易市场等场所的经营者应当及时对污水、畜禽粪便和尸体等进行收集、贮存、清运和无害化处理，
及时办理
-/
def check_d442be7e0010_48 : Rule := ⟨.time, "畜禽养殖场、养殖小区、屠宰场、畜产品加工厂、畜禽交易市场等场所的经营者", "及时", "对污水、畜禽粪便和尸体等进行收集、贮存、清运和无害化处理"⟩
theorem rule_d442be7e0010_48 (e : Evidence) :
    review check_d442be7e0010_48 e = .complete ↔ fulfilled check_d442be7e0010_48 e :=
  complete_iff check_d442be7e0010_48 e
example : tests check_d442be7e0010_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《临汾市岩溶泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d01899be846d35afa
原文节选
第八条（节选）　市、县（市、区）人民政府对岩溶泉域水资源保护工作中做出突出贡献的单位和个人，应当按照国家和省有关规定给予表彰或者奖励。
依指定依据办理
-/
def check_d0f08edf5771_8 : Rule := ⟨.basis, "市、县（市、区）人民政府对岩溶泉域水资源保护工作中做出突出贡献的单位和个人，", "按照国家和省有关规定", "给予表彰或者奖励"⟩
theorem rule_d0f08edf5771_8 (e : Evidence) :
    review check_d0f08edf5771_8 e = .complete ↔ fulfilled check_d0f08edf5771_8 e :=
  complete_iff check_d0f08edf5771_8 e
example : tests check_d0f08edf5771_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《临汾市文物建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fc8e30c018fe15b95685328
原文节选
第七条（节选）　市、县（市、区）人民政府及其有关部门对在文物建筑消防安全工作中有突出贡献或者成绩显著的单位和个人，应当根据相关规定给予表彰、奖励。
依指定依据办理
-/
def check_ba257292c685_7 : Rule := ⟨.basis, "市、县（市、区）人民政府及其有关部门对在文物建筑消防安全工作中有突出贡献或者成绩显著的单位和个人，", "根据相关规定", "给予表彰、奖励"⟩
theorem rule_ba257292c685_7 (e : Evidence) :
    review check_ba257292c685_7 e = .complete ↔ fulfilled check_ba257292c685_7 e :=
  complete_iff check_ba257292c685_7 e
example : tests check_ba257292c685_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《临汾市文物建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fc8e30c018fe15b95685328
原文节选
第八条（节选）　市、县（市、区）人民政府应当向社会公布举报投诉的方式，
社会公开
-/
def check_ba257292c685_8 : Rule := ⟨.publicNotice, "市、县（市、区）人民政府", "向社会", "公布举报投诉的方式"⟩
theorem rule_ba257292c685_8 (e : Evidence) :
    review check_ba257292c685_8 e = .complete ↔ fulfilled check_ba257292c685_8 e :=
  complete_iff check_ba257292c685_8 e
example : tests check_ba257292c685_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《临汾市晋西太德塬生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dd407ecac5e15
原文节选
第四十三条（节选）　市、区域内县级人民政府应当定期向本级人民代表大会或者其常务委员会报告晋西太德塬生态保护工作情况。
周期办理
-/
def check_0653bb47e2a6_43 : Rule := ⟨.period, "市、区域内县级人民政府", "定期", "向本级人民代表大会或者其常务委员会报告晋西太德塬生态保护工作情况"⟩
theorem rule_0653bb47e2a6_43 (e : Evidence) :
    review check_0653bb47e2a6_43 e = .complete ↔ fulfilled check_0653bb47e2a6_43 e :=
  complete_iff check_0653bb47e2a6_43 e
example : tests check_0653bb47e2a6_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《临汾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12223054077f
原文节选
第八条（节选）　市、县（市、区）人民政府应当向社会公布投诉举报的方式，
社会公开
-/
def check_b2dfcd624314_8 : Rule := ⟨.publicNotice, "市、县（市、区）人民政府", "向社会", "公布投诉举报的方式"⟩
theorem rule_b2dfcd624314_8 (e : Evidence) :
    review check_b2dfcd624314_8 e = .complete ↔ fulfilled check_b2dfcd624314_8 e :=
  complete_iff check_b2dfcd624314_8 e
example : tests check_b2dfcd624314_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

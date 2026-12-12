import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《铜川市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194e49809b73d66
原文节选
第三条（节选）　县（区）人民政府应当定期组织开展本辖区内流浪犬集中收容行动。
周期办理
-/
def check_2ce4053916b3_3 : Rule := ⟨.period, "县（区）人民政府", "定期", "组织开展本辖区内流浪犬集中收容行动"⟩
theorem rule_2ce4053916b3_3 (e : Evidence) :
    review check_2ce4053916b3_3 e = .complete ↔ fulfilled check_2ce4053916b3_3 e :=
  complete_iff check_2ce4053916b3_3 e
example : tests check_2ce4053916b3_3 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文节选
第四十条（节选）　修改情况应当及时向常务委员会会议报告。
及时办理
-/
def check_75f8636c416e_40 : Rule := ⟨.time, "修改情况", "及时", "向常务委员会会议报告"⟩
theorem rule_75f8636c416e_40 (e : Evidence) :
    review check_75f8636c416e_40 e = .complete ↔ fulfilled check_75f8636c416e_40 e :=
  complete_iff check_75f8636c416e_40 e
example : tests check_75f8636c416e_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《铜川市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919713659a1a8e
原文节选
第四十一条（节选）　市地方性法规公布后，法规文本以及法规草案的说明、审议结果报告等，应当及时在市人民代表大会常务委员会公报和中国人大网、陕西人大网、铜川人大网以及铜川日报等全市范围内发行的报纸上刊载。
及时办理
-/
def check_75f8636c416e_41 : Rule := ⟨.time, "市地方性法规公布后，法规文本以及法规草案的说明、审议结果报告等，", "及时", "在市人民代表大会常务委员会公报和中国人大网、陕西人大网、铜川人大网以及铜川日报等全市范围内发行的报纸上刊载"⟩
theorem rule_75f8636c416e_41 (e : Evidence) :
    review check_75f8636c416e_41 e = .complete ↔ fulfilled check_75f8636c416e_41 e :=
  complete_iff check_75f8636c416e_41 e
example : tests check_75f8636c416e_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《铜川市城市生活饮用水二次供水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01684f532ed70bde
原文节选
第六条（节选）　城市供水、卫生等主管部门应当向社会公布投诉、举报电话，
社会公开
-/
def check_08fe3243240e_6 : Rule := ⟨.publicNotice, "城市供水、卫生等主管部门", "向社会", "公布投诉、举报电话"⟩
theorem rule_08fe3243240e_6 (e : Evidence) :
    review check_08fe3243240e_6 e = .complete ↔ fulfilled check_08fe3243240e_6 e :=
  complete_iff check_08fe3243240e_6 e
example : tests check_08fe3243240e_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《铜川市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd656c2a13830
原文节选
第六条（节选）　未达到国家大气环境质量标准的，市、县（区）人民政府应当及时编制大气环境质量限期达标规划，
及时办理
-/
def check_4b13ea9cd0e2_6 : Rule := ⟨.time, "未达到国家大气环境质量标准的，市、县（区）人民政府", "及时", "编制大气环境质量限期达标规划"⟩
theorem rule_4b13ea9cd0e2_6 (e : Evidence) :
    review check_4b13ea9cd0e2_6 e = .complete ↔ fulfilled check_4b13ea9cd0e2_6 e :=
  complete_iff check_4b13ea9cd0e2_6 e
example : tests check_4b13ea9cd0e2_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《铜川市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348e3feb67dab
原文节选
第二十六条（节选）　河道管理范围内依法修建的建筑物、构筑物及其他设施，其产权单位或者管理单位应当定期检查、维护，
周期办理
-/
def check_a8855950f0cf_26 : Rule := ⟨.period, "河道管理范围内依法修建的建筑物、构筑物及其他设施，其产权单位或者管理单位", "定期", "检查、维护"⟩
theorem rule_a8855950f0cf_26 (e : Evidence) :
    review check_a8855950f0cf_26 e = .complete ↔ fulfilled check_a8855950f0cf_26 e :=
  complete_iff check_a8855950f0cf_26 e
example : tests check_a8855950f0cf_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《铜川市耀州窑陶瓷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a16154000d23ad
原文节选
第九条（节选）　市文化和旅游主管部门应当会同有关部门建立耀州窑陶瓷文化资源数据库和数字化保护系统平台，
会同办理
-/
def check_5f837c21fe33_9 : Rule := ⟨.joint, "市文化和旅游主管部门", "会同有关部门", "建立耀州窑陶瓷文化资源数据库和数字化保护系统平台"⟩
theorem rule_5f837c21fe33_9 (e : Evidence) :
    review check_5f837c21fe33_9 e = .complete ↔ fulfilled check_5f837c21fe33_9 e :=
  complete_iff check_5f837c21fe33_9 e
example : tests check_5f837c21fe33_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《铜川市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28ea00490d39
原文节选
第九条（节选）　组织和指导村民委员会、居民委员会开展饮用水水源地保护巡查工作，发现问题，应当及时采取措施并向有关主管部门报告。
及时办理
-/
def check_7cbd50ff406f_9 : Rule := ⟨.time, "组织和指导村民委员会、居民委员会开展饮用水水源地保护巡查工作，发现问题，", "及时", "采取措施并向有关主管部门报告"⟩
theorem rule_7cbd50ff406f_9 (e : Evidence) :
    review check_7cbd50ff406f_9 e = .complete ↔ fulfilled check_7cbd50ff406f_9 e :=
  complete_iff check_7cbd50ff406f_9 e
example : tests check_7cbd50ff406f_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《汉中市住宅小区物业服务监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e93a0986207e
原文节选
第十八条（节选）　对物业服务区域内违反有关治安、环保、消防、公共卫生、动物管理以及物业装饰装修和使用等法律法规的行为，物业服务人应当及时采取合理措施制止和向有关部门报告，
及时办理
-/
def check_6e1c84881818_18 : Rule := ⟨.time, "对物业服务区域内违反有关治安、环保、消防、公共卫生、动物管理以及物业装饰装修和使用等法律法规的行为，物业服务人", "及时", "采取合理措施制止和向有关部门报告"⟩
theorem rule_6e1c84881818_18 (e : Evidence) :
    review check_6e1c84881818_18 e = .complete ↔ fulfilled check_6e1c84881818_18 e :=
  complete_iff check_6e1c84881818_18 e
example : tests check_6e1c84881818_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《汉中市住宅小区物业服务监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e93a0986207e
原文节选
第三十五条（节选）　对于业主提出的合理意见，物业服务人应当及时予以解决；
及时办理
-/
def check_6e1c84881818_35 : Rule := ⟨.time, "对于业主提出的合理意见，物业服务人", "及时", "予以解决"⟩
theorem rule_6e1c84881818_35 (e : Evidence) :
    review check_6e1c84881818_35 e = .complete ↔ fulfilled check_6e1c84881818_35 e :=
  complete_iff check_6e1c84881818_35 e
example : tests check_6e1c84881818_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《汉中市住宅小区物业服务监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197e93a0986207e
原文节选
第四十条（节选）　市、县（区）住房和城乡建设主管部门应当会同有关部门建立健全物业矛盾纠纷多元化解机制，
会同办理
-/
def check_6e1c84881818_40 : Rule := ⟨.joint, "市、县（区）住房和城乡建设主管部门", "会同有关部门", "建立健全物业矛盾纠纷多元化解机制"⟩
theorem rule_6e1c84881818_40 (e : Evidence) :
    review check_6e1c84881818_40 e = .complete ↔ fulfilled check_6e1c84881818_40 e :=
  complete_iff check_6e1c84881818_40 e
example : tests check_6e1c84881818_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《汉中市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd681af453914
原文节选
第三十二条（节选）　因环境污染或者其他突发事件造成水质污染的，供水单位应当立即停止供水，
立即办理
-/
def check_30ee02ec2b22_32 : Rule := ⟨.time, "因环境污染或者其他突发事件造成水质污染的，供水单位", "立即", "停止供水"⟩
theorem rule_30ee02ec2b22_32 (e : Evidence) :
    review check_30ee02ec2b22_32 e = .complete ↔ fulfilled check_30ee02ec2b22_32 e :=
  complete_iff check_30ee02ec2b22_32 e
example : tests check_30ee02ec2b22_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文节选
第四十八条（节选）　修改情况应当及时向常务委员会会议报告。
及时办理
-/
def check_38e1a8e9af7a_48 : Rule := ⟨.time, "修改情况", "及时", "向常务委员会会议报告"⟩
theorem rule_38e1a8e9af7a_48 (e : Evidence) :
    review check_38e1a8e9af7a_48 e = .complete ↔ fulfilled check_38e1a8e9af7a_48 e :=
  complete_iff check_38e1a8e9af7a_48 e
example : tests check_38e1a8e9af7a_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文节选
第四十九条（节选）　市地方性法规公布后，法规文本以及法规草案的说明、审议结果的报告等，应当及时在汉中市人民代表大会常务委员会公报和中国人大网、陕西人大网、汉中人大网以及汉中日报上刊载。
及时办理
-/
def check_38e1a8e9af7a_49 : Rule := ⟨.time, "市地方性法规公布后，法规文本以及法规草案的说明、审议结果的报告等，", "及时", "在汉中市人民代表大会常务委员会公报和中国人大网、陕西人大网、汉中人大网以及汉中日报上刊载"⟩
theorem rule_38e1a8e9af7a_49 (e : Evidence) :
    review check_38e1a8e9af7a_49 e = .complete ↔ fulfilled check_38e1a8e9af7a_49 e :=
  complete_iff check_38e1a8e9af7a_49 e
example : tests check_38e1a8e9af7a_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文节选
第六十九条（节选）　市人民政府法制机构应当及时跟踪了解市人民政府各部门落实立法计划的情况，
及时办理
-/
def check_38e1a8e9af7a_69 : Rule := ⟨.time, "市人民政府法制机构", "及时", "跟踪了解市人民政府各部门落实立法计划的情况"⟩
theorem rule_38e1a8e9af7a_69 (e : Evidence) :
    review check_38e1a8e9af7a_69 e = .complete ↔ fulfilled check_38e1a8e9af7a_69 e :=
  complete_iff check_38e1a8e9af7a_69 e
example : tests check_38e1a8e9af7a_69 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《汉中市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be
原文节选
第四条（节选）　考核结果应当向社会公开并予以奖惩。
社会公开
-/
def check_dec71b6852e1_4 : Rule := ⟨.publicNotice, "考核结果", "向社会", "公开并予以奖惩"⟩
theorem rule_dec71b6852e1_4 (e : Evidence) :
    review check_dec71b6852e1_4 e = .complete ↔ fulfilled check_dec71b6852e1_4 e :=
  complete_iff check_dec71b6852e1_4 e
example : tests check_dec71b6852e1_4 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《汉中市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be
原文节选
第五条（节选）　未达到国家大气环境质量标准的地区所在市、县（区）人民政府，应当及时编制大气环境质量限期达标规划，
及时办理
-/
def check_dec71b6852e1_5 : Rule := ⟨.time, "未达到国家大气环境质量标准的地区所在市、县（区）人民政府，", "及时", "编制大气环境质量限期达标规划"⟩
theorem rule_dec71b6852e1_5 (e : Evidence) :
    review check_dec71b6852e1_5 e = .complete ↔ fulfilled check_dec71b6852e1_5 e :=
  complete_iff check_dec71b6852e1_5 e
example : tests check_dec71b6852e1_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《汉中市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be
原文节选
第六条（节选）　市、县（区）人民政府应当每年向本级人民代表大会或者人民代表大会常务委员会报告生态环境状况和生态环境保护目标完成情况，
逐年办理
-/
def check_dec71b6852e1_6 : Rule := ⟨.period, "市、县（区）人民政府", "每年", "向本级人民代表大会或者人民代表大会常务委员会报告生态环境状况和生态环境保护目标完成情况"⟩
theorem rule_dec71b6852e1_6 (e : Evidence) :
    review check_dec71b6852e1_6 e = .complete ↔ fulfilled check_dec71b6852e1_6 e :=
  complete_iff check_dec71b6852e1_6 e
example : tests check_dec71b6852e1_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《汉中市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be
原文节选
第十四条（节选）　实行排污许可重点管理的企业事业单位和其他生产经营者发现大气污染物排放自动监测设备传输数据异常，应当及时报告生态环境主管部门，
及时办理
-/
def check_dec71b6852e1_14 : Rule := ⟨.time, "实行排污许可重点管理的企业事业单位和其他生产经营者发现大气污染物排放自动监测设备传输数据异常，", "及时", "报告生态环境主管部门"⟩
theorem rule_dec71b6852e1_14 (e : Evidence) :
    review check_dec71b6852e1_14 e = .complete ↔ fulfilled check_dec71b6852e1_14 e :=
  complete_iff check_dec71b6852e1_14 e
example : tests check_dec71b6852e1_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《汉中市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a021b8ca656057
原文节选
第二十九条（节选）　城镇污水集中处理设施运营单位或者相关污泥处理处置单位，应当依照国家标准和相关规定对污泥进行处置，
依指定依据办理
-/
def check_119ab8d99c60_29 : Rule := ⟨.basis, "城镇污水集中处理设施运营单位或者相关污泥处理处置单位，", "依照国家标准和相关规定", "对污泥进行处置"⟩
theorem rule_119ab8d99c60_29 (e : Evidence) :
    review check_119ab8d99c60_29 e = .complete ↔ fulfilled check_119ab8d99c60_29 e :=
  complete_iff check_119ab8d99c60_29 e
example : tests check_119ab8d99c60_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《汉中市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a021b8ca656057
原文节选
第三十条（节选）　农业投入品生产者、销售者、使用者应当及时回收农药、肥料等农业投入品的包装废弃物或者农用薄膜，
及时办理
-/
def check_119ab8d99c60_30 : Rule := ⟨.time, "农业投入品生产者、销售者、使用者", "及时", "回收农药、肥料等农业投入品的包装废弃物或者农用薄膜"⟩
theorem rule_119ab8d99c60_30 (e : Evidence) :
    review check_119ab8d99c60_30 e = .complete ↔ fulfilled check_119ab8d99c60_30 e :=
  complete_iff check_119ab8d99c60_30 e
example : tests check_119ab8d99c60_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

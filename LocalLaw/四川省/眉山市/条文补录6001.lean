import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《眉山市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820a6be624c
原文节选
第三十二条（节选）　提请市人民代表大会常务委员会审议的地方性法规案，应当于常务委员会会议举行十五日前报送市人民代表大会常务委员会，并附法规草案文本和说明及有关资料。
同案两步履行核对
-/
def check_6fd0924362eb_32 : Rule :=
  ⟨"提请市人民代表大会常务委员会审议的地方性法规案，应当", "于常务委员会会议举行十五日前报送市人民代表大会常务委员会", "并", "附法规草案文本和说明及有关资料", .must⟩
theorem rule_6fd0924362eb_32 (e : Evidence) :
    review check_6fd0924362eb_32 e = .met ↔ complete check_6fd0924362eb_32 e :=
  met_iff check_6fd0924362eb_32 e
example : tests check_6fd0924362eb_32 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《眉山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04787aa5506e1
原文节选
第二十条（节选）　机动车船、非道路移动机械应当达标排放，不得排放黑烟或者其他明显可视污染物。
同案履行及禁止核对
-/
def check_5ab7482024a3_20 : Rule :=
  ⟨"机动车船、非道路移动机械应当", "达标排放", "不得", "排放黑烟或者其他明显可视污染物", .mustNot⟩
theorem rule_5ab7482024a3_20 (e : Evidence) :
    review check_5ab7482024a3_20 e = .met ↔ complete check_5ab7482024a3_20 e :=
  met_iff check_5ab7482024a3_20 e
example : tests check_5ab7482024a3_20 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文节选
第三十六条（节选）　餐饮服务业发展及空间布局规划应当符合环境功能区划和污染防治要求，不得在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目。
同案履行及禁止核对
-/
def check_97d3876da6a5_36 : Rule :=
  ⟨"餐饮服务业发展及空间布局规划应当", "符合环境功能区划和污染防治要求", "不得", "在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目", .mustNot⟩
theorem rule_97d3876da6a5_36 (e : Evidence) :
    review check_97d3876da6a5_36 e = .met ↔ complete check_97d3876da6a5_36 e :=
  met_iff check_97d3876da6a5_36 e
example : tests check_97d3876da6a5_36 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文节选
第四十八条（节选）　物业服务区域内，供水、供电、供燃气、通讯、有线电视等单位应当向终端用户收取有关费用，不得违规转嫁、分摊户外管线或者其他设施设备的损耗。
同案履行及禁止核对
-/
def check_f8d46ccd85fa_48 : Rule :=
  ⟨"物业服务区域内，供水、供电、供燃气、通讯、有线电视等单位应当", "向终端用户收取有关费用", "不得", "违规转嫁、分摊户外管线或者其他设施设备的损耗", .mustNot⟩
theorem rule_f8d46ccd85fa_48 (e : Evidence) :
    review check_f8d46ccd85fa_48 e = .met ↔ complete check_f8d46ccd85fa_48 e :=
  met_iff check_f8d46ccd85fa_48 e
example : tests check_f8d46ccd85fa_48 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文节选
第六十七条（节选）　改造提升标准、内容清单、实施方案应当公示，并经相关行政主管部门审核同意。
同案两步履行核对
-/
def check_f8d46ccd85fa_67 : Rule :=
  ⟨"改造提升标准、内容清单、实施方案应当", "公示", "并", "经相关行政主管部门审核同意", .must⟩
theorem rule_f8d46ccd85fa_67 (e : Evidence) :
    review check_f8d46ccd85fa_67 e = .met ↔ complete check_f8d46ccd85fa_67 e :=
  met_iff check_f8d46ccd85fa_67 e
example : tests check_f8d46ccd85fa_67 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement

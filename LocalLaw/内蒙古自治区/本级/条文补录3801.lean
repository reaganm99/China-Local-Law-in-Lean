import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《内蒙古自治区中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b75248a1d6d
原文节选
第二条（节选）　在自治区行政区域内从事中医药活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_ee63266b09b3_2 : Rule := ⟨"在自治区行政区域内从事中医药活动的单位和个人，", some "自治区行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_ee63266b09b3_2 (e : Evidence) :
    review check_ee63266b09b3_2 e = .unmet ↔ gap check_ee63266b09b3_2 e :=
  gap_iff check_ee63266b09b3_2 e
example : tests check_ee63266b09b3_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《内蒙古自治区义务植树条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6d0fe07a1
原文节选
第八条（节选）　各地应当根据当地自然条件集中组织义务植树。
办理依据核对
-/
def check_8070c128766c_8 : Rule := ⟨"各地", none, .basedOn, "当地自然条件",
    "当地自然条件", [], some "集中组织义务植树"⟩
theorem rule_8070c128766c_8 (e : Evidence) :
    review check_8070c128766c_8 e = .unmet ↔ gap check_8070c128766c_8 e :=
  gap_iff check_8070c128766c_8 e
example : tests check_8070c128766c_8 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《内蒙古自治区人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a9bd1a514b0
原文节选
第二条（节选）　在自治区行政区域内从事人工影响天气活动，应当遵守本条例。
遵守执行核对
-/
def check_7472505594c4_2 : Rule := ⟨"在自治区行政区域内从事人工影响天气活动，", some "自治区行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_7472505594c4_2 (e : Evidence) :
    review check_7472505594c4_2 e = .unmet ↔ gap check_7472505594c4_2 e :=
  gap_iff check_7472505594c4_2 e
example : tests check_7472505594c4_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《内蒙古自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816b707f741d4c
原文节选
第二十条（节选）　出具的公证书应当符合公证文书制作规范。
符合要求核对
-/
def check_72f411ea4910_20 : Rule := ⟨"出具的公证书", none, .matchRule, "公证文书制作规范",
    "公证文书制作规范", [], none⟩
theorem rule_72f411ea4910_20 (e : Evidence) :
    review check_72f411ea4910_20 e = .unmet ↔ gap check_72f411ea4910_20 e :=
  gap_iff check_72f411ea4910_20 e
example : tests check_72f411ea4910_20 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《内蒙古自治区公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a10f16bb54755f
原文节选
第三十九条（节选）　在收费公路上通行的车辆，应当按照国家和自治区规定交纳车辆通行费。
依规办理核对
-/
def check_4efbf2d4673e_39 : Rule := ⟨"在收费公路上通行的车辆，", none, .applyRule, "国家和自治区规定",
    "国家和自治区规定", [], some "交纳车辆通行费"⟩
theorem rule_4efbf2d4673e_39 (e : Evidence) :
    review check_4efbf2d4673e_39 e = .unmet ↔ gap check_4efbf2d4673e_39 e :=
  gap_iff check_4efbf2d4673e_39 e
example : tests check_4efbf2d4673e_39 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《内蒙古自治区农牧业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed59216b957f7
原文节选
第三条（节选）　在自治区行政区域内从事农牧业机械化相关活动的单位和个人应当遵守本条例。
遵守执行核对
-/
def check_f030eb92fbd2_3 : Rule := ⟨"在自治区行政区域内从事农牧业机械化相关活动的单位和个人", some "自治区行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_f030eb92fbd2_3 (e : Evidence) :
    review check_f030eb92fbd2_3 e = .unmet ↔ gap check_f030eb92fbd2_3 e :=
  gap_iff check_f030eb92fbd2_3 e
example : tests check_f030eb92fbd2_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《内蒙古自治区呼伦湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b814a888272ae
原文节选
第三条（节选）　在保护区内从事规划、保护、建设、利用、管理等活动，应当遵守本条例。
遵守执行核对
-/
def check_67ce7b90eb86_3 : Rule := ⟨"在保护区内从事规划、保护、建设、利用、管理等活动，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_67ce7b90eb86_3 (e : Evidence) :
    review check_67ce7b90eb86_3 e = .unmet ↔ gap check_67ce7b90eb86_3 e :=
  gap_iff check_67ce7b90eb86_3 e
example : tests check_67ce7b90eb86_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《内蒙古自治区呼伦湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b814a888272ae
原文节选
第三十二条（节选）　保护区内水域中的船舶，应当按照保护区总体规划实行总量控制。
依规办理核对
-/
def check_67ce7b90eb86_32 : Rule := ⟨"保护区内水域中的船舶，", none, .applyRule, "保护区总体规划",
    "保护区总体规划", [], some "实行总量控制"⟩
theorem rule_67ce7b90eb86_32 (e : Evidence) :
    review check_67ce7b90eb86_32 e = .unmet ↔ gap check_67ce7b90eb86_32 e :=
  gap_iff check_67ce7b90eb86_32 e
example : tests check_67ce7b90eb86_32 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《内蒙古自治区地下水保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21046772b33aa
原文节选
第三十一条（节选）　实施封井或者回填，应当符合国家有关技术标准。
符合要求核对
-/
def check_68fb8c479f28_31 : Rule := ⟨"实施封井或者回填，", none, .matchRule, "国家有关技术标准",
    "国家有关技术标准", [], none⟩
theorem rule_68fb8c479f28_31 (e : Evidence) :
    review check_68fb8c479f28_31 e = .unmet ↔ gap check_68fb8c479f28_31 e :=
  gap_iff check_68fb8c479f28_31 e
example : tests check_68fb8c479f28_31 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《内蒙古自治区城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6
原文节选
第二条（节选）　自治区行政区域内制定、实施、修改城乡规划，在规划区内进行建设活动，应当遵守本条例。
遵守执行核对
-/
def check_cb61adabdd67_2 : Rule := ⟨"自治区行政区域内制定、实施、修改城乡规划，在规划区内进行建设活动，", some "自治区行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_cb61adabdd67_2 (e : Evidence) :
    review check_cb61adabdd67_2 e = .unmet ↔ gap check_cb61adabdd67_2 e :=
  gap_iff check_cb61adabdd67_2 e
example : tests check_cb61adabdd67_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《内蒙古自治区城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eed9d99dc02c6
原文节选
第二十六条（节选）　特定地区、城市或者镇新区的设立，应当符合城镇体系规划和城市总体规划、镇总体规划。
符合要求核对
-/
def check_cb61adabdd67_26 : Rule := ⟨"特定地区、城市或者镇新区的设立，", none, .matchRule, "城镇体系规划和城市总体规划、镇总体规划",
    "城镇体系规划和城市总体规划、镇总体规划", [], none⟩
theorem rule_cb61adabdd67_26 (e : Evidence) :
    review check_cb61adabdd67_26 e = .unmet ↔ gap check_cb61adabdd67_26 e :=
  gap_iff check_cb61adabdd67_26 e
example : tests check_cb61adabdd67_26 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《内蒙古自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420b402a3231
原文节选
第二条（节选）　在自治区城市规划区内国有土地上从事房地产开发经营，对房地产开发经营活动实施监督管理，应当遵守本条例。
遵守执行核对
-/
def check_d7887108c40f_2 : Rule := ⟨"在自治区城市规划区内国有土地上从事房地产开发经营，对房地产开发经营活动实施监督管理，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_d7887108c40f_2 (e : Evidence) :
    review check_d7887108c40f_2 e = .unmet ↔ gap check_d7887108c40f_2 e :=
  gap_iff check_d7887108c40f_2 e
example : tests check_d7887108c40f_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《内蒙古自治区大青山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8c4c7c82207
原文节选
第三条（节选）　在保护区内从事规划、保护、建设、利用和管理等活动，应当遵守本条例。
遵守执行核对
-/
def check_f312c8f03281_3 : Rule := ⟨"在保护区内从事规划、保护、建设、利用和管理等活动，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_f312c8f03281_3 (e : Evidence) :
    review check_f312c8f03281_3 e = .unmet ↔ gap check_f312c8f03281_3 e :=
  gap_iff check_f312c8f03281_3 e
example : tests check_f312c8f03281_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《内蒙古自治区实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a28144a0e01e8
原文节选
第二条（节选）　自治区行政区域内开展体育活动、从事体育事业，应当遵守本办法。
遵守执行核对
-/
def check_35eaa63dfc74_2 : Rule := ⟨"自治区行政区域内开展体育活动、从事体育事业，", some "自治区行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_35eaa63dfc74_2 (e : Evidence) :
    review check_35eaa63dfc74_2 e = .unmet ↔ gap check_35eaa63dfc74_2 e :=
  gap_iff check_35eaa63dfc74_2 e
example : tests check_35eaa63dfc74_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819073506301913606664b5e98
原文节选
第二条（节选）　自治区行政区域内的任何组织和个人，应当遵守本办法。
遵守执行核对
-/
def check_f4b089e6a679_2 : Rule := ⟨"自治区行政区域内的任何组织和个人，", some "自治区行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_f4b089e6a679_2 (e : Evidence) :
    review check_f4b089e6a679_2 e = .unmet ↔ gap check_f4b089e6a679_2 e :=
  gap_iff check_f4b089e6a679_2 e
example : tests check_f4b089e6a679_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019136090fa97733
原文节选
第二条（节选）　自治区行政区域内的企业、事业单位、机关、社会组织和工会，应当遵守本办法。
遵守执行核对
-/
def check_f543a1a9dfc6_2 : Rule := ⟨"自治区行政区域内的企业、事业单位、机关、社会组织和工会，", some "自治区行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_f543a1a9dfc6_2 (e : Evidence) :
    review check_f543a1a9dfc6_2 e = .unmet ↔ gap check_f543a1a9dfc6_2 e :=
  gap_iff check_f543a1a9dfc6_2 e
example : tests check_f543a1a9dfc6_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019136090fa97733
原文节选
第二十四条（节选）　企业、事业单位、社会组织或者主管部门应当依照国家规定，通知相关工会参与设计审查、竣工验收工作。
依规办理核对
-/
def check_f543a1a9dfc6_24 : Rule := ⟨"企业、事业单位、社会组织或者主管部门", none, .applyRule, "国家规定",
    "国家规定", [], some "通知相关工会参与设计审查、竣工验收工作"⟩
theorem rule_f543a1a9dfc6_24 (e : Evidence) :
    review check_f543a1a9dfc6_24 e = .unmet ↔ gap check_f543a1a9dfc6_24 e :=
  gap_iff check_f543a1a9dfc6_24 e
example : tests check_f543a1a9dfc6_24 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《内蒙古自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816b85ef202050
原文节选
第二条（节选）　经营者向消费者销售商品或者提供服务，应当遵守本办法。
遵守执行核对
-/
def check_ea70e8b522a3_2 : Rule := ⟨"经营者向消费者销售商品或者提供服务，", none, .observe, "本办法",
    "本办法", [], none⟩
theorem rule_ea70e8b522a3_2 (e : Evidence) :
    review check_ea70e8b522a3_2 e = .unmet ↔ gap check_ea70e8b522a3_2 e :=
  gap_iff check_ea70e8b522a3_2 e
example : tests check_ea70e8b522a3_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《内蒙古自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed599152c5869
原文节选
第二条（节选）　在自治区行政区域内从事能源开发、利用、加工、转换、消费、管理等活动，应当遵守本办法。
遵守执行核对
-/
def check_bba3928a378a_2 : Rule := ⟨"在自治区行政区域内从事能源开发、利用、加工、转换、消费、管理等活动，", some "自治区行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_bba3928a378a_2 (e : Evidence) :
    review check_bba3928a378a_2 e = .unmet ↔ gap check_bba3928a378a_2 e :=
  gap_iff check_bba3928a378a_2 e
example : tests check_bba3928a378a_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《内蒙古自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed558eed7561e
原文节选
第二条（节选）　自治区行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，应当遵守本办法。
遵守执行核对
-/
def check_01492ff1935c_2 : Rule := ⟨"自治区行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，", some "自治区行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_01492ff1935c_2 (e : Evidence) :
    review check_01492ff1935c_2 e = .unmet ↔ gap check_01492ff1935c_2 e :=
  gap_iff check_01492ff1935c_2 e
example : tests check_01492ff1935c_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《内蒙古自治区教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017c977b5d5473c9
原文节选
第十七条（节选）　新建居住社区、老城区及棚户区改造、易地搬迁等应当按照国家和自治区的相关标准配套建设公办幼儿园或者委托办成普惠性幼儿园。
依规办理核对
-/
def check_b3f9693070ff_17 : Rule := ⟨"新建居住社区、老城区及棚户区改造、易地搬迁等", none, .applyRule, "国家和自治区的相关标准",
    "国家和自治区的相关标准", [], some "配套建设公办幼儿园或者委托办成普惠性幼儿园"⟩
theorem rule_b3f9693070ff_17 (e : Evidence) :
    review check_b3f9693070ff_17 e = .unmet ↔ gap check_b3f9693070ff_17 e :=
  gap_iff check_b3f9693070ff_17 e
example : tests check_b3f9693070ff_17 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《内蒙古自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a10f091ab370e6
原文节选
第十九条（节选）　编制国土空间、生态环境保护、能源发展以及历史文化名城和历史文化街区、村镇保护等有关规划，应当符合文物保护的要求。
符合要求核对
-/
def check_7a8372014cb8_19 : Rule := ⟨"编制国土空间、生态环境保护、能源发展以及历史文化名城和历史文化街区、村镇保护等有关规划，", none, .matchRule, "文物保护的要求",
    "文物保护的要求", [], none⟩
theorem rule_7a8372014cb8_19 (e : Evidence) :
    review check_7a8372014cb8_19 e = .unmet ↔ gap check_7a8372014cb8_19 e :=
  gap_iff check_7a8372014cb8_19 e
example : tests check_7a8372014cb8_19 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《内蒙古自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f22bd989f0eb7
原文节选
第二条（节选）　在自治区行政区域内从事气象活动的单位和个人，必须遵守本条例。
遵守执行核对
-/
def check_eb56db333575_2 : Rule := ⟨"在自治区行政区域内从事气象活动的单位和个人，", some "自治区行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_eb56db333575_2 (e : Evidence) :
    review check_eb56db333575_2 e = .unmet ↔ gap check_eb56db333575_2 e :=
  gap_iff check_eb56db333575_2 e
example : tests check_eb56db333575_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《内蒙古自治区气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f22beee531285
原文节选
第二条（节选）　在自治区行政区域内从事气象灾害防御活动，应当遵守本条例。
遵守执行核对
-/
def check_4fe28eddcb00_2 : Rule := ⟨"在自治区行政区域内从事气象灾害防御活动，", some "自治区行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_4fe28eddcb00_2 (e : Evidence) :
    review check_4fe28eddcb00_2 e = .unmet ↔ gap check_4fe28eddcb00_2 e :=
  gap_iff check_4fe28eddcb00_2 e
example : tests check_4fe28eddcb00_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《内蒙古自治区测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b62c7c4660b65
原文节选
第二条（节选）　在自治区行政区域内从事测绘活动，应当遵守本条例。
遵守执行核对
-/
def check_4b2772e0d3f8_2 : Rule := ⟨"在自治区行政区域内从事测绘活动，", some "自治区行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_4b2772e0d3f8_2 (e : Evidence) :
    review check_4b2772e0d3f8_2 e = .unmet ↔ gap check_4b2772e0d3f8_2 e :=
  gap_iff check_4b2772e0d3f8_2 e
example : tests check_4b2772e0d3f8_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《内蒙古自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420aa4713230
原文节选
第二十七条（节选）　架空电力线路和树木之间距离应当符合安全要求。
符合要求核对
-/
def check_cf1ce8b61574_27 : Rule := ⟨"架空电力线路和树木之间距离", none, .matchRule, "安全要求",
    "安全要求", [], none⟩
theorem rule_cf1ce8b61574_27 (e : Evidence) :
    review check_cf1ce8b61574_27 e = .unmet ↔ gap check_cf1ce8b61574_27 e :=
  gap_iff check_cf1ce8b61574_27 e
example : tests check_cf1ce8b61574_27 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《内蒙古自治区红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732c5e34ea376c
原文节选
第二条（节选）　在自治区行政区域内从事红十字会工作及其相关活动，应当遵守本条例。
遵守执行核对
-/
def check_6d56e5c5938b_2 : Rule := ⟨"在自治区行政区域内从事红十字会工作及其相关活动，", some "自治区行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_6d56e5c5938b_2 (e : Evidence) :
    review check_6d56e5c5938b_2 e = .unmet ↔ gap check_6d56e5c5938b_2 e :=
  gap_iff check_6d56e5c5938b_2 e
example : tests check_6d56e5c5938b_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《内蒙古自治区草畜平衡和禁牧休牧条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978cc2bbc63df4
原文节选
第二条（节选）　在自治区行政区域内利用草原从事畜牧业生产经营活动，开展相关监督管理工作，应当遵守本条例。
遵守执行核对
-/
def check_f8399a4da9b8_2 : Rule := ⟨"在自治区行政区域内利用草原从事畜牧业生产经营活动，开展相关监督管理工作，", some "自治区行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_f8399a4da9b8_2 (e : Evidence) :
    review check_f8399a4da9b8_2 e = .unmet ↔ gap check_f8399a4da9b8_2 e :=
  gap_iff check_f8399a4da9b8_2 e
example : tests check_f8399a4da9b8_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《内蒙古自治区计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d94439bb4454a
原文节选
第二条（节选）　在自治区行政区域内从事计量活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_67c8054eef66_2 : Rule := ⟨"在自治区行政区域内从事计量活动的单位和个人，", some "自治区行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_67c8054eef66_2 (e : Evidence) :
    review check_67c8054eef66_2 e = .unmet ↔ gap check_67c8054eef66_2 e :=
  gap_iff check_67c8054eef66_2 e
example : tests check_67c8054eef66_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《内蒙古自治区边境管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a280ed4fa01c9
原文节选
第二条（节选）　在自治区行政区域内边境地区居住、通行、生产以及从事其他活动的组织和个人，应当遵守本条例。
遵守执行核对
-/
def check_bb974b80623e_2 : Rule := ⟨"在自治区行政区域内边境地区居住、通行、生产以及从事其他活动的组织和个人，", some "自治区行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_bb974b80623e_2 (e : Evidence) :
    review check_bb974b80623e_2 e = .unmet ↔ gap check_bb974b80623e_2 e :=
  gap_iff check_bb974b80623e_2 e
example : tests check_bb974b80623e_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《内蒙古自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420bb137323a
原文节选
第二条（节选）　在自治区行政区域内从事邮政业规划、建设、服务、经营和监督管理等活动，应当遵守本条例。
遵守执行核对
-/
def check_af706742a885_2 : Rule := ⟨"在自治区行政区域内从事邮政业规划、建设、服务、经营和监督管理等活动，", some "自治区行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_af706742a885_2 (e : Evidence) :
    review check_af706742a885_2 e = .unmet ↔ gap check_af706742a885_2 e :=
  gap_iff check_af706742a885_2 e
example : tests check_af706742a885_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《内蒙古自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185420bb137323a
原文节选
第十条（节选）　建设城市新区、独立工矿区、开发区、住宅区和商业区或者对旧城区进行改造，应当按照城市总体规划建设配套的提供邮政普遍服务的邮政设施。
依规办理核对
-/
def check_af706742a885_10 : Rule := ⟨"建设城市新区、独立工矿区、开发区、住宅区和商业区或者对旧城区进行改造，", none, .applyRule, "城市总体规划",
    "城市总体规划", [], some "建设配套的提供邮政普遍服务的邮政设施"⟩
theorem rule_af706742a885_10 (e : Evidence) :
    review check_af706742a885_10 e = .unmet ↔ gap check_af706742a885_10 e :=
  gap_iff check_af706742a885_10 e
example : tests check_af706742a885_10 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement

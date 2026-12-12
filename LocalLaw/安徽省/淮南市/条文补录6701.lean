import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《淮南市产品质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07605d44c7b
原文节选
第六条（节选）　企业应当落实产品质量主体责任，
同一记录办理事项核对
-/
def check_59c390957df4_6 : Rule :=
  ⟨"企业应当", false, .actImplement, "产品质量主体责任"⟩
theorem rule_59c390957df4_6 (e : Evidence) :
    review check_59c390957df4_6 e = .matched ↔ backed check_59c390957df4_6 e :=
  matched_iff check_59c390957df4_6 e
example : tests check_59c390957df4_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《淮南市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285696fa15f0
原文节选
第三条（节选）　地方立法应当遵循《中华人民共和国立法法》规定的各项基本原则，
同一记录办理事项核对
-/
def check_d12bfe2853d5_3 : Rule :=
  ⟨"地方立法应当", false, .actFollow, "《中华人民共和国立法法》规定的各项基本原则"⟩
theorem rule_d12bfe2853d5_3 (e : Evidence) :
    review check_d12bfe2853d5_3 e = .matched ↔ backed check_d12bfe2853d5_3 e :=
  matched_iff check_d12bfe2853d5_3 e
example : tests check_d12bfe2853d5_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《淮南市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285696fa15f0
原文节选
第三十三条（节选）　对涉及利益关系重大调整或者社会普遍关注的重要法规草案，应当开展立法协商，
同一记录办理事项核对
-/
def check_d12bfe2853d5_33 : Rule :=
  ⟨"对涉及利益关系重大调整或者社会普遍关注的重要法规草案，应当", false, .actCarryOut, "立法协商"⟩
theorem rule_d12bfe2853d5_33 (e : Evidence) :
    review check_d12bfe2853d5_33 e = .matched ↔ backed check_d12bfe2853d5_33 e :=
  matched_iff check_d12bfe2853d5_33 e
example : tests check_d12bfe2853d5_33 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《淮南市公园管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282dfc9a7152
原文节选
第十四条（节选）　在公园的主要出入口、主要园路、建筑物出入口、公共厕所等场所，应当设置无障碍设施。
同一记录办理事项核对
-/
def check_418d09fd4e43_14 : Rule :=
  ⟨"在公园的主要出入口、主要园路、建筑物出入口、公共厕所等场所，应当", false, .actSetUp, "无障碍设施"⟩
theorem rule_418d09fd4e43_14 (e : Evidence) :
    review check_418d09fd4e43_14 e = .matched ↔ backed check_418d09fd4e43_14 e :=
  matched_iff check_418d09fd4e43_14 e
example : tests check_418d09fd4e43_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《淮南市反餐饮浪费条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b84855953404d
原文节选
第十五条（节选）　个人应当遵守反餐饮浪费行为规范，
同一记录办理事项核对
-/
def check_6d7eafdbf981_15 : Rule :=
  ⟨"个人应当", false, .actObserve, "反餐饮浪费行为规范"⟩
theorem rule_6d7eafdbf981_15 (e : Evidence) :
    review check_6d7eafdbf981_15 e = .matched ↔ backed check_6d7eafdbf981_15 e :=
  matched_iff check_6d7eafdbf981_15 e
example : tests check_6d7eafdbf981_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《淮南市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca6e600af7
原文节选
第十条（节选）　申请住宅区、城镇道路、高层建筑物或者综合性大型建筑群命名的，还应当提交建设项目批准文件和法律、法规规定的其他材料。
同一记录办理事项核对
-/
def check_d817c29c4d9b_10 : Rule :=
  ⟨"申请住宅区、城镇道路、高层建筑物或者综合性大型建筑群命名的，还应当", false, .actSubmit, "建设项目批准文件和法律、法规规定的其他材料"⟩
theorem rule_d817c29c4d9b_10 (e : Evidence) :
    review check_d817c29c4d9b_10 e = .matched ↔ backed check_d817c29c4d9b_10 e :=
  matched_iff check_d817c29c4d9b_10 e
example : tests check_d817c29c4d9b_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .matched, .noRecord, .noRecord, .noRecord] := by rfl

/- 《淮南市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a66de08050675
原文节选
第八条（节选）　市和县、区人民政府应当建立健全城市管理行政执法协调机制，
同一记录办理事项核对
-/
def check_d5683fd7101c_8 : Rule :=
  ⟨"市和县、区人民政府应当", false, .actBuildAndImprove, "城市管理行政执法协调机制"⟩
theorem rule_d5683fd7101c_8 (e : Evidence) :
    review check_d5683fd7101c_8 e = .matched ↔ backed check_d5683fd7101c_8 e :=
  matched_iff check_d5683fd7101c_8 e
example : tests check_d5683fd7101c_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《淮南市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da20e166752c
原文节选
第十条（节选）　工程建设项目应当安排配套绿化用地，
同一记录办理事项核对
-/
def check_108a9d5d5014_10 : Rule :=
  ⟨"工程建设项目应当", false, .actArrange, "配套绿化用地"⟩
theorem rule_108a9d5d5014_10 (e : Evidence) :
    review check_108a9d5d5014_10 e = .matched ↔ backed check_108a9d5d5014_10 e :=
  matched_iff check_108a9d5d5014_10 e
example : tests check_108a9d5d5014_10 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《淮南市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4177c231d
原文节选
第三条（节选）　学前教育应当遵循公益性和普惠性原则，
同一记录办理事项核对
-/
def check_ce006ee71984_3 : Rule :=
  ⟨"学前教育应当", false, .actFollow, "公益性和普惠性原则"⟩
theorem rule_ce006ee71984_3 (e : Evidence) :
    review check_ce006ee71984_3 e = .matched ↔ backed check_ce006ee71984_3 e :=
  matched_iff check_ce006ee71984_3 e
example : tests check_ce006ee71984_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《淮南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a
原文节选
第二十二条（节选）　市政设施的养护车辆和设备应当设置明显标志；
同一记录办理事项核对
-/
def check_060a05c4725d_22 : Rule :=
  ⟨"市政设施的养护车辆和设备应当", false, .actSetUp, "明显标志"⟩
theorem rule_060a05c4725d_22 (e : Evidence) :
    review check_060a05c4725d_22 e = .matched ↔ backed check_060a05c4725d_22 e :=
  matched_iff check_060a05c4725d_22 e
example : tests check_060a05c4725d_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《淮南市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855b8e9e2ecd
原文节选
第十四条（节选）　临时维修、维护、抢修、抢建工程应当设置临时围挡；
同一记录办理事项核对
-/
def check_a2f3a4273e43_14 : Rule :=
  ⟨"临时维修、维护、抢修、抢建工程应当", false, .actSetUp, "临时围挡"⟩
theorem rule_a2f3a4273e43_14 (e : Evidence) :
    review check_a2f3a4273e43_14 e = .matched ↔ backed check_a2f3a4273e43_14 e :=
  matched_iff check_a2f3a4273e43_14 e
example : tests check_a2f3a4273e43_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《淮南市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e061710066
原文节选
第六条（节选）　国家机关、企业事业单位、社会团体和新闻媒体等应当开展科普工作，
同一记录办理事项核对
-/
def check_f6f7d46389e4_6 : Rule :=
  ⟨"国家机关、企业事业单位、社会团体和新闻媒体等应当", false, .actCarryOut, "科普工作"⟩
theorem rule_f6f7d46389e4_6 (e : Evidence) :
    review check_f6f7d46389e4_6 e = .matched ↔ backed check_f6f7d46389e4_6 e :=
  matched_iff check_f6f7d46389e4_6 e
example : tests check_f6f7d46389e4_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement

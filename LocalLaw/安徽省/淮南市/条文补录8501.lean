import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《淮南市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e96a6d28c9
原文节选
第二条（节选）　本市中小学校、幼儿园的规划建设适用本条例。
直接适用与事项核对
-/
def check_1ac784f9fbd1_2 : Rule :=
  ⟨none, "本市中小学校、幼儿园的规划建设", .direct, "本条例", false⟩
theorem rule_1ac784f9fbd1_2 (e : Evidence) :
    review check_1ac784f9fbd1_2 e = expected check_1ac784f9fbd1_2 ↔ applies check_1ac784f9fbd1_2 e :=
  conclusion_iff check_1ac784f9fbd1_2 e
example : tests check_1ac784f9fbd1_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《淮南市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074862f42122f
原文节选
第四十六条（节选）　国家、省未有规定的，参照本条例有关规定执行。
参照执行与事项核对
-/
def check_07db8bafcc31_46 : Rule :=
  ⟨none, "国家、省未有规定的", .byReference, "本条例有关规定执行", true⟩
theorem rule_07db8bafcc31_46 (e : Evidence) :
    review check_07db8bafcc31_46 e = expected check_07db8bafcc31_46 ↔ applies check_07db8bafcc31_46 e :=
  conclusion_iff check_07db8bafcc31_46 e
example : tests check_07db8bafcc31_46 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

/- 《淮南市保护和奖励见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284072c77ff4
原文节选
第二条（节选）　本条例适用于本市行政区域内见义勇为人员的保护和奖励。
直接适用与事项核对
-/
def check_9043f43d9c55_2 : Rule :=
  ⟨some "本市行政区域内", "见义勇为人员的保护和奖励", .direct, "本条例", false⟩
theorem rule_9043f43d9c55_2 (e : Evidence) :
    review check_9043f43d9c55_2 e = expected check_9043f43d9c55_2 ↔ applies check_9043f43d9c55_2 e :=
  conclusion_iff check_9043f43d9c55_2 e
example : tests check_9043f43d9c55_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《淮南市城市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed020fa7f2d7d
原文节选
第二条（节选）　本条例适用于本市城市保障性住房的规划、建设、分配和管理。
直接适用与事项核对
-/
def check_9e2aeb89dcff_2 : Rule :=
  ⟨none, "本市城市保障性住房的规划、建设、分配和管理", .direct, "本条例", false⟩
theorem rule_9e2aeb89dcff_2 (e : Evidence) :
    review check_9e2aeb89dcff_2 e = expected check_9e2aeb89dcff_2 ↔ applies check_9e2aeb89dcff_2 e :=
  conclusion_iff check_9e2aeb89dcff_2 e
example : tests check_9e2aeb89dcff_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《淮南市城市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed020fa7f2d7d
原文节选
第四十条（节选）　寿县、凤台县保障性住房工作参照本条例执行。
参照执行与事项核对
-/
def check_9e2aeb89dcff_40 : Rule :=
  ⟨none, "寿县、凤台县保障性住房工作", .byReference, "本条例执行", false⟩
theorem rule_9e2aeb89dcff_40 (e : Evidence) :
    review check_9e2aeb89dcff_40 e = expected check_9e2aeb89dcff_40 ↔ applies check_9e2aeb89dcff_40 e :=
  conclusion_iff check_9e2aeb89dcff_40 e
example : tests check_9e2aeb89dcff_40 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《淮南市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855a339b2eb0
原文节选
第二条（节选）　本条例适用于本市城区、建制镇、独立工矿区、经济技术开发区以及纳入城市化管理的其他地区。
直接适用与事项核对
-/
def check_8c9f6a70c9f2_2 : Rule :=
  ⟨none, "本市城区、建制镇、独立工矿区、经济技术开发区以及纳入城市化管理的其他地区", .direct, "本条例", false⟩
theorem rule_8c9f6a70c9f2_2 (e : Evidence) :
    review check_8c9f6a70c9f2_2 e = expected check_8c9f6a70c9f2_2 ↔ applies check_8c9f6a70c9f2_2 e :=
  conclusion_iff check_8c9f6a70c9f2_2 e
example : tests check_8c9f6a70c9f2_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《淮南市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df558a1e31
原文节选
第二条（节选）　本条例适用于本市城市规划区内城市建设档案的收集、整理、移交、接收、保护、利用等活动。
直接适用与事项核对
-/
def check_55060b2510ec_2 : Rule :=
  ⟨some "本市城市规划区内", "城市建设档案的收集、整理、移交、接收、保护、利用等活动", .direct, "本条例", false⟩
theorem rule_55060b2510ec_2 (e : Evidence) :
    review check_55060b2510ec_2 e = expected check_55060b2510ec_2 ↔ applies check_55060b2510ec_2 e :=
  conclusion_iff check_55060b2510ec_2 e
example : tests check_55060b2510ec_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《淮南市城市建设档案管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df558a1e31
原文节选
第三十六条（节选）　寿县、凤台县的城市建设档案管理参照本条例规定执行。
参照执行与事项核对
-/
def check_55060b2510ec_36 : Rule :=
  ⟨none, "寿县、凤台县的城市建设档案管理", .byReference, "本条例规定执行", false⟩
theorem rule_55060b2510ec_36 (e : Evidence) :
    review check_55060b2510ec_36 e = expected check_55060b2510ec_36 ↔ applies check_55060b2510ec_36 e :=
  conclusion_iff check_55060b2510ec_36 e
example : tests check_55060b2510ec_36 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《淮南市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0
原文节选
第二条（节选）　本条例适用于本市城市规划区内的城市管理活动。
直接适用与事项核对
-/
def check_46977e581c83_2 : Rule :=
  ⟨some "本市城市规划区内", "的城市管理活动", .direct, "本条例", false⟩
theorem rule_46977e581c83_2 (e : Evidence) :
    review check_46977e581c83_2 e = expected check_46977e581c83_2 ↔ applies check_46977e581c83_2 e :=
  conclusion_iff check_46977e581c83_2 e
example : tests check_46977e581c83_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《淮南市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0855bc80c2ed0
原文节选
第六十二条（节选）　寿县、凤台县、毛集社会发展综合实验区的城市管理活动参照本条例执行。
参照执行与事项核对
-/
def check_46977e581c83_62 : Rule :=
  ⟨none, "寿县、凤台县、毛集社会发展综合实验区的城市管理活动", .byReference, "本条例执行", false⟩
theorem rule_46977e581c83_62 (e : Evidence) :
    review check_46977e581c83_62 e = expected check_46977e581c83_62 ↔ applies check_46977e581c83_62 e :=
  conclusion_iff check_46977e581c83_62 e
example : tests check_46977e581c83_62 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《淮南市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da20e166752c
原文节选
第二条（节选）　本条例适用于本市行政区域城镇开发边界内城市绿化的规划、建设、保护和管理。
直接适用与事项核对
-/
def check_108a9d5d5014_2 : Rule :=
  ⟨none, "本市行政区域城镇开发边界内城市绿化的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_108a9d5d5014_2 (e : Evidence) :
    review check_108a9d5d5014_2 e = expected check_108a9d5d5014_2 ↔ applies check_108a9d5d5014_2 e :=
  conclusion_iff check_108a9d5d5014_2 e
example : tests check_108a9d5d5014_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《淮南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02778422e39
原文节选
第二条（节选）　本条例适用于本市城市规划区内城市集中供热的规划、建设、经营、使用和管理活动。
直接适用与事项核对
-/
def check_3915041743a0_2 : Rule :=
  ⟨some "本市城市规划区内", "城市集中供热的规划、建设、经营、使用和管理活动", .direct, "本条例", false⟩
theorem rule_3915041743a0_2 (e : Evidence) :
    review check_3915041743a0_2 e = expected check_3915041743a0_2 ↔ applies check_3915041743a0_2 e :=
  conclusion_iff check_3915041743a0_2 e
example : tests check_3915041743a0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《淮南市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed02778422e39
原文节选
第三十五条（节选）　寿县、凤台县集中供热管理参照本条例执行。
参照执行与事项核对
-/
def check_3915041743a0_35 : Rule :=
  ⟨none, "寿县、凤台县集中供热管理", .byReference, "本条例执行", false⟩
theorem rule_3915041743a0_35 (e : Evidence) :
    review check_3915041743a0_35 e = expected check_3915041743a0_35 ↔ applies check_3915041743a0_35 e :=
  conclusion_iff check_3915041743a0_35 e
example : tests check_3915041743a0_35 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《淮南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a
原文节选
第二条（节选）　本条例适用于本市城市规划区内市政设施的规划、建设、养护、维修、使用和管理。
直接适用与事项核对
-/
def check_060a05c4725d_2 : Rule :=
  ⟨some "本市城市规划区内", "市政设施的规划、建设、养护、维修、使用和管理", .direct, "本条例", false⟩
theorem rule_060a05c4725d_2 (e : Evidence) :
    review check_060a05c4725d_2 e = expected check_060a05c4725d_2 ↔ applies check_060a05c4725d_2 e :=
  conclusion_iff check_060a05c4725d_2 e
example : tests check_060a05c4725d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《淮南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a
原文节选
第五十四条（节选）　寿县、凤台县市政设施管理参照本条例执行。
参照执行与事项核对
-/
def check_060a05c4725d_54 : Rule :=
  ⟨none, "寿县、凤台县市政设施管理", .byReference, "本条例执行", false⟩
theorem rule_060a05c4725d_54 (e : Evidence) :
    review check_060a05c4725d_54 e = expected check_060a05c4725d_54 ↔ applies check_060a05c4725d_54 e :=
  conclusion_iff check_060a05c4725d_54 e
example : tests check_060a05c4725d_54 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement

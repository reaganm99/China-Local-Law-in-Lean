import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《武汉住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621986b30712
原文节选
第二条（节选）　本条例适用于武汉地区住房公积金的缴存、提取、使用、管理和监督。
直接适用与事项核对
-/
def check_e181b4e11718_2 : Rule :=
  ⟨none, "武汉地区住房公积金的缴存、提取、使用、管理和监督", .direct, "本条例", false⟩
theorem rule_e181b4e11718_2 (e : Evidence) :
    review check_e181b4e11718_2 e = expected check_e181b4e11718_2 ↔ applies check_e181b4e11718_2 e :=
  conclusion_iff check_e181b4e11718_2 e
example : tests check_e181b4e11718_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《武汉市人民代表大会代表议案和建议工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281256d952e8
原文节选
第四十一条（节选）　市人民代表大会会议通过的其他议案参照本条例执行。
参照执行与事项核对
-/
def check_17f5b6d06518_41 : Rule :=
  ⟨none, "市人民代表大会会议通过的其他议案", .byReference, "本条例执行", false⟩
theorem rule_17f5b6d06518_41 (e : Evidence) :
    review check_17f5b6d06518_41 e = expected check_17f5b6d06518_41 ↔ applies check_17f5b6d06518_41 e :=
  conclusion_iff check_17f5b6d06518_41 e
example : tests check_17f5b6d06518_41 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《武汉市人民代表大会及其常务委员会制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e4f984eb6
原文节选
第四十七条（节选）　地方性法规的修改和废止，适用本办法的有关规定。
直接适用与事项核对
-/
def check_e5f148387d01_47 : Rule :=
  ⟨none, "地方性法规的修改和废止", .direct, "本办法的有关规定", true⟩
theorem rule_e5f148387d01_47 (e : Evidence) :
    review check_e5f148387d01_47 e = expected check_e5f148387d01_47 ↔ applies check_e5f148387d01_47 e :=
  conclusion_iff check_e5f148387d01_47 e
example : tests check_e5f148387d01_47 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《武汉市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095876f1f1ebf
原文节选
第二条（节选）　本条例适用于本市行政区域内的住房租赁及其监督管理活动。
直接适用与事项核对
-/
def check_6d3113ccfabc_2 : Rule :=
  ⟨some "本市行政区域内", "的住房租赁及其监督管理活动", .direct, "本条例", false⟩
theorem rule_6d3113ccfabc_2 (e : Evidence) :
    review check_6d3113ccfabc_2 e = expected check_6d3113ccfabc_2 ↔ applies check_6d3113ccfabc_2 e :=
  conclusion_iff check_6d3113ccfabc_2 e
example : tests check_6d3113ccfabc_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《武汉市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a2f70949a0106
原文节选
第十三条（节选）　开发区（功能区）的代表工作机构职能设置、人员配备参照本条例执行。
参照执行与事项核对
-/
def check_e756dbbe1a81_13 : Rule :=
  ⟨none, "开发区（功能区）的代表工作机构职能设置、人员配备", .byReference, "本条例执行", false⟩
theorem rule_e756dbbe1a81_13 (e : Evidence) :
    review check_e756dbbe1a81_13 e = expected check_e756dbbe1a81_13 ↔ applies check_e756dbbe1a81_13 e :=
  conclusion_iff check_e756dbbe1a81_13 e
example : tests check_e756dbbe1a81_13 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《武汉市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478f141a0780
原文节选
第三条（节选）　本市城市规划区内公园的规划、建设和管理适用本条例。
直接适用与事项核对
-/
def check_2312fd1bb6b7_3 : Rule :=
  ⟨some "本市城市规划区内", "公园的规划、建设和管理", .direct, "本条例", false⟩
theorem rule_2312fd1bb6b7_3 (e : Evidence) :
    review check_2312fd1bb6b7_3 e = expected check_2312fd1bb6b7_3 ↔ applies check_2312fd1bb6b7_3 e :=
  conclusion_iff check_2312fd1bb6b7_3 e
example : tests check_2312fd1bb6b7_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第二条（节选）　本条例适用于本市市区和市人民政府确定实行城市化管理的其他地区。
直接适用与事项核对
-/
def check_3af3303b7a9b_2 : Rule :=
  ⟨none, "本市市区和市人民政府确定实行城市化管理的其他地区", .direct, "本条例", false⟩
theorem rule_3af3303b7a9b_2 (e : Evidence) :
    review check_3af3303b7a9b_2 e = expected check_3af3303b7a9b_2 ↔ applies check_3af3303b7a9b_2 e :=
  conclusion_iff check_3af3303b7a9b_2 e
example : tests check_3af3303b7a9b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文节选
第二条（节选）　本条例适用于本市市区和市人民政府确定实行城市化管理的其他地区。
直接适用与事项核对
-/
def check_9ac0f760eb03_2 : Rule :=
  ⟨none, "本市市区和市人民政府确定实行城市化管理的其他地区", .direct, "本条例", false⟩
theorem rule_9ac0f760eb03_2 (e : Evidence) :
    review check_9ac0f760eb03_2 e = expected check_9ac0f760eb03_2 ↔ applies check_9ac0f760eb03_2 e :=
  conclusion_iff check_9ac0f760eb03_2 e
example : tests check_9ac0f760eb03_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《武汉市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806a4ea485e
原文节选
第二条（节选）　本条例适用于本市行政区域内燃气的规划与建设、供应与使用、安全与应急处置、设施保护以及相关管理和服务活动。
直接适用与事项核对
-/
def check_6d4f35d209c5_2 : Rule :=
  ⟨some "本市行政区域内", "燃气的规划与建设、供应与使用、安全与应急处置、设施保护以及相关管理和服务活动", .direct, "本条例", false⟩
theorem rule_6d4f35d209c5_2 (e : Evidence) :
    review check_6d4f35d209c5_2 e = expected check_6d4f35d209c5_2 ↔ applies check_6d4f35d209c5_2 e :=
  conclusion_iff check_6d4f35d209c5_2 e
example : tests check_6d4f35d209c5_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《武汉市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff174d5082
原文节选
第二条（节选）　本市居民在本市行政区域外见义勇为的，可以参照本条例执行。
可选参照与事项核对
-/
def check_1de8a7f27c28_2 : Rule :=
  ⟨none, "本市居民在本市行政区域外见义勇为的", .optional, "本条例执行", false⟩
theorem rule_1de8a7f27c28_2 (e : Evidence) :
    review check_1de8a7f27c28_2 e = expected check_1de8a7f27c28_2 ↔ applies check_1de8a7f27c28_2 e :=
  conclusion_iff check_1de8a7f27c28_2 e
example : tests check_1de8a7f27c28_2 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《武汉市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a8118a4e5120
原文节选
第二条（节选）　本条例适用于市人民代表大会及其常务委员会审查和批准预算、预算调整方案、决算，监督预算执行及相关活动。
直接适用与事项核对
-/
def check_335eeeeaddca_2 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会审查和批准预算、预算调整方案、决算，监督预算执行及相关活动", .direct, "本条例", false⟩
theorem rule_335eeeeaddca_2 (e : Evidence) :
    review check_335eeeeaddca_2 e = expected check_335eeeeaddca_2 ↔ applies check_335eeeeaddca_2 e :=
  conclusion_iff check_335eeeeaddca_2 e
example : tests check_335eeeeaddca_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《武汉市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a8118a4e5120
原文节选
第五十四条（节选）　本市各区预算审查监督可以参照本条例执行。
可选参照与事项核对
-/
def check_335eeeeaddca_54 : Rule :=
  ⟨none, "本市各区预算审查监督", .optional, "本条例执行", false⟩
theorem rule_335eeeeaddca_54 (e : Evidence) :
    review check_335eeeeaddca_54 e = expected check_335eeeeaddca_54 ↔ applies check_335eeeeaddca_54 e :=
  conclusion_iff check_335eeeeaddca_54 e
example : tests check_335eeeeaddca_54 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《武汉市鼓励和保护台湾同胞投资办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804915c4630
原文节选
第二条（节选）　台湾同胞以其在台湾地区或者台湾地区以外设立的公司、企业、其他经济组织或者个人名义来本市投资的，适用本办法。
直接适用与事项核对
-/
def check_22888001b60e_2 : Rule :=
  ⟨none, "台湾同胞以其在台湾地区或者台湾地区以外设立的公司、企业、其他经济组织或者个人名义来本市投资的", .direct, "本办法", false⟩
theorem rule_22888001b60e_2 (e : Evidence) :
    review check_22888001b60e_2 e = expected check_22888001b60e_2 ↔ applies check_22888001b60e_2 e :=
  conclusion_iff check_22888001b60e_2 e
example : tests check_22888001b60e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement

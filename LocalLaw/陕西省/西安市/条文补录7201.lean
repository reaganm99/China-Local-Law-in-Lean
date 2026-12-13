import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文节选
第八条（节选）　公园实行名录和分类、分级管理。
制度运行与推行核对
-/
def check_429505fb179b_8 : Rule :=
  ⟨"公园", .stated, "", .operate, none, "名录和分类、分级管理"⟩
theorem rule_429505fb179b_8 (e : Evidence) :
    review check_429505fb179b_8 e = .matched ↔ confirmed check_429505fb179b_8 e :=
  matched_iff check_429505fb179b_8 e
example : tests check_429505fb179b_8 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《西安市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283
原文节选
第十条（节选）　出租汽车经营权实行无偿、有期限使用制度。
制度运行与推行核对
-/
def check_64a2967834fa_10 : Rule :=
  ⟨"出租汽车经营权", .stated, "", .operate, none, "无偿、有期限使用制度"⟩
theorem rule_64a2967834fa_10 (e : Evidence) :
    review check_64a2967834fa_10 e = .matched ↔ confirmed check_64a2967834fa_10 e :=
  matched_iff check_64a2967834fa_10 e
example : tests check_64a2967834fa_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《西安市地下水条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8d40d5fa282b
原文节选
第三十一条（节选）　取用地下水实行取用水领域信用管理制度，
制度运行与推行核对
-/
def check_c565a1d273ee_31 : Rule :=
  ⟨"取用地下水", .stated, "", .operate, none, "取用水领域信用管理制度"⟩
theorem rule_c565a1d273ee_31 (e : Evidence) :
    review check_c565a1d273ee_31 e = .matched ↔ confirmed check_c565a1d273ee_31 e :=
  matched_iff check_c565a1d273ee_31 e
example : tests check_c565a1d273ee_31 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《西安市城市地下综合管廊条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79d566f8545c
原文节选
第二十四条（节选）　综合管廊实行有偿使用制度。
制度运行与推行核对
-/
def check_917b78c19c03_24 : Rule :=
  ⟨"综合管廊", .stated, "", .operate, none, "有偿使用制度"⟩
theorem rule_917b78c19c03_24 (e : Evidence) :
    review check_917b78c19c03_24 e = .matched ↔ confirmed check_917b78c19c03_24 e :=
  matched_iff check_917b78c19c03_24 e
example : tests check_917b78c19c03_24 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《西安市工业节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb92018359fee54f40f6
原文节选
第十八条（节选）　本市对重点用能工业企业实行名录管理。
制度运行与推行核对
-/
def check_a705fd01a9b7_18 : Rule :=
  ⟨"本市对重点用能工业企业", .stated, "", .operate, none, "名录管理"⟩
theorem rule_a705fd01a9b7_18 (e : Evidence) :
    review check_a705fd01a9b7_18 e = .matched ↔ confirmed check_a705fd01a9b7_18 e :=
  matched_iff check_a705fd01a9b7_18 e
example : tests check_a705fd01a9b7_18 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文节选
第十六条（节选）　建筑垃圾运输实行许可制度。
制度运行与推行核对
-/
def check_d115a318d2bd_16 : Rule :=
  ⟨"建筑垃圾运输", .stated, "", .operate, none, "许可制度"⟩
theorem rule_d115a318d2bd_16 (e : Evidence) :
    review check_d115a318d2bd_16 e = .matched ↔ confirmed check_d115a318d2bd_16 e :=
  matched_iff check_d115a318d2bd_16 e
example : tests check_d115a318d2bd_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《西安市开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fda6f0e4c2395
原文节选
第二十六条（节选）　开发区建立健全知识产权保护和服务体系；
制度建立和完善分项核对
-/
def check_55d766e71e23_26 : Rule :=
  ⟨"开发区", .stated, "", .establish, (some .strengthen), "知识产权保护和服务体系"⟩
theorem rule_55d766e71e23_26 (e : Evidence) :
    review check_55d766e71e23_26 e = .matched ↔ confirmed check_55d766e71e23_26 e :=
  matched_iff check_55d766e71e23_26 e
example : tests check_55d766e71e23_26 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文节选
第十八条（节选）　设置户外广告实行行政许可制度。
制度运行与推行核对
-/
def check_99a294d7202d_18 : Rule :=
  ⟨"设置户外广告", .stated, "", .operate, none, "行政许可制度"⟩
theorem rule_99a294d7202d_18 (e : Evidence) :
    review check_99a294d7202d_18 e = .matched ↔ confirmed check_99a294d7202d_18 e :=
  matched_iff check_99a294d7202d_18 e
example : tests check_99a294d7202d_18 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《西安市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1ed82ab2f19fb
原文节选
第三十八条（节选）　本市对旅行社组织团队旅游活动实行电子行程单管理。
制度运行与推行核对
-/
def check_14146639e4df_38 : Rule :=
  ⟨"本市对旅行社组织团队旅游活动", .stated, "", .operate, none, "电子行程单管理"⟩
theorem rule_14146639e4df_38 (e : Evidence) :
    review check_14146639e4df_38 e = .matched ↔ confirmed check_14146639e4df_38 e :=
  matched_iff check_14146639e4df_38 e
example : tests check_14146639e4df_38 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第六条（节选）　市人民政府实行水环境保护目标责任制和考核评价制度，
制度运行与推行核对
-/
def check_13c7196527c7_6 : Rule :=
  ⟨"市人民政府", .stated, "", .operate, none, "水环境保护目标责任制和考核评价制度"⟩
theorem rule_13c7196527c7_6 (e : Evidence) :
    review check_13c7196527c7_6 e = .matched ↔ confirmed check_13c7196527c7_6 e :=
  matched_iff check_13c7196527c7_6 e
example : tests check_13c7196527c7_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第七条（节选）　市、区县生态环境主管部门对本辖区的水环境保护实施统一监督管理。
制度运行与推行核对
-/
def check_13c7196527c7_7 : Rule :=
  ⟨"市、区县生态环境主管部门对本辖区的水环境保护", .stated, "", .implement, none, "统一监督管理"⟩
theorem rule_13c7196527c7_7 (e : Evidence) :
    review check_13c7196527c7_7 e = .matched ↔ confirmed check_13c7196527c7_7 e :=
  matched_iff check_13c7196527c7_7 e
example : tests check_13c7196527c7_7 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第五十八条（节选）　市人民政府建立水环境生态保护补偿机制，
制度建设动作核对
-/
def check_13c7196527c7_58 : Rule :=
  ⟨"市人民政府", .stated, "", .establish, none, "水环境生态保护补偿机制"⟩
theorem rule_13c7196527c7_58 (e : Evidence) :
    review check_13c7196527c7_58 e = .matched ↔ confirmed check_13c7196527c7_58 e :=
  matched_iff check_13c7196527c7_58 e
example : tests check_13c7196527c7_58 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《西安市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f24ab182a8c
原文节选
第十五条（节选）　燃气经营实行许可证制度。
制度运行与推行核对
-/
def check_4e370f67cd8c_15 : Rule :=
  ⟨"燃气经营", .stated, "", .operate, none, "许可证制度"⟩
theorem rule_4e370f67cd8c_15 (e : Evidence) :
    review check_4e370f67cd8c_15 e = .matched ↔ confirmed check_4e370f67cd8c_15 e :=
  matched_iff check_4e370f67cd8c_15 e
example : tests check_4e370f67cd8c_15 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《西安市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
原文节选
第四十七条（节选）　市人民政府建立健全科技企业多层次资本市场培育机制，
制度建立和完善分项核对
-/
def check_545fe7bb1520_47 : Rule :=
  ⟨"市人民政府", .stated, "", .establish, (some .strengthen), "科技企业多层次资本市场培育机制"⟩
theorem rule_545fe7bb1520_47 (e : Evidence) :
    review check_545fe7bb1520_47 e = .matched ↔ confirmed check_545fe7bb1520_47 e :=
  matched_iff check_545fe7bb1520_47 e
example : tests check_545fe7bb1520_47 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《西安市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cecd5359c9
原文节选
第五十八条（节选）　市、区县人民政府建立健全科技安全风险监测预警和应对机制，
制度建立和完善分项核对
-/
def check_545fe7bb1520_58 : Rule :=
  ⟨"市、区县人民政府", .stated, "", .establish, (some .strengthen), "科技安全风险监测预警和应对机制"⟩
theorem rule_545fe7bb1520_58 (e : Evidence) :
    review check_545fe7bb1520_58 e = .matched ↔ confirmed check_545fe7bb1520_58 e :=
  matched_iff check_545fe7bb1520_58 e
example : tests check_545fe7bb1520_58 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第六条（节选）　市秦岭生态环境保护管理部门对本市秦岭生态环境保护工作实施综合监督管理。
制度运行与推行核对
-/
def check_d3c2dd0ec7f5_6 : Rule :=
  ⟨"市秦岭生态环境保护管理部门对本市秦岭生态环境保护工作", .stated, "", .implement, none, "综合监督管理"⟩
theorem rule_d3c2dd0ec7f5_6 (e : Evidence) :
    review check_d3c2dd0ec7f5_6 e = .matched ↔ confirmed check_d3c2dd0ec7f5_6 e :=
  matched_iff check_d3c2dd0ec7f5_6 e
example : tests check_d3c2dd0ec7f5_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .notMatched, .matched] := by rfl

/- 《西安市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a29bb7836129e
原文节选
第四条（节选）　本市实行水资源刚性约束制度，
制度运行与推行核对
-/
def check_4cd559c5f47e_4 : Rule :=
  ⟨"本市", .stated, "", .operate, none, "水资源刚性约束制度"⟩
theorem rule_4cd559c5f47e_4 (e : Evidence) :
    review check_4cd559c5f47e_4 e = .matched ↔ confirmed check_4cd559c5f47e_4 e :=
  matched_iff check_4cd559c5f47e_4 e
example : tests check_4cd559c5f47e_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《西安市行政审批中介服务规定》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba01900c0c797972cd
原文节选
第十四条（节选）　行政审批服务部门对入驻网上中介服务平台的中介服务机构实行动态管理，
制度运行与推行核对
-/
def check_9e51e4e5653c_14 : Rule :=
  ⟨"行政审批服务部门对入驻网上中介服务平台的中介服务机构", .stated, "", .operate, none, "动态管理"⟩
theorem rule_9e51e4e5653c_14 (e : Evidence) :
    review check_9e51e4e5653c_14 e = .matched ↔ confirmed check_9e51e4e5653c_14 e :=
  matched_iff check_9e51e4e5653c_14 e
example : tests check_9e51e4e5653c_14 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文节选
第二十一条（节选）　本市集中供热实行经营许可制度。
制度运行与推行核对
-/
def check_e4c0864c3966_21 : Rule :=
  ⟨"本市集中供热", .stated, "", .operate, none, "经营许可制度"⟩
theorem rule_e4c0864c3966_21 (e : Evidence) :
    review check_e4c0864c3966_21 e = .matched ↔ confirmed check_e4c0864c3966_21 e :=
  matched_iff check_e4c0864c3966_21 e
example : tests check_e4c0864c3966_21 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement

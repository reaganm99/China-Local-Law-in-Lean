import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《厦门市人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfd4d1650350
原文节选
第十二条（节选）　在市人民代表大会闭会期间向市人大常委会提出，由市人大常委会代表工作机构受理。
办理管理主体
-/
def check_f8b6c7fc22d6_12 : Rule := ⟨"在市人民代表大会闭会期间向市人大常委会提出，", "市人大常委会代表工作机构", .administer, "受理", false, false⟩
theorem rule_f8b6c7fc22d6_12 (e : Evidence) :
    review check_f8b6c7fc22d6_12 e = .missing ↔ gap check_f8b6c7fc22d6_12 e :=
  gap_iff check_f8b6c7fc22d6_12 e
example : tests check_f8b6c7fc22d6_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第四十九条（节选）　常务委员会会议通过的经济特区法规，由常务委员会发布公告予以公布。
公告发布主体
-/
def check_1da5582e4105_49 : Rule := ⟨"常务委员会会议通过的经济特区法规，", "常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_1da5582e4105_49 (e : Evidence) :
    review check_1da5582e4105_49 e = .missing ↔ gap check_1da5582e4105_49 e :=
  gap_iff check_1da5582e4105_49 e
example : tests check_1da5582e4105_49 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第五十一条（节选）　省人民代表大会常务委员会审查认为报请批准的设区的市的地方性法规需要修改的，由法制委员会提出修改意见，
制定编制主体
-/
def check_1da5582e4105_51 : Rule := ⟨"省人民代表大会常务委员会审查认为报请批准的设区的市的地方性法规需要修改的，", "法制委员会", .prepare, "提出修改意见", false, false⟩
theorem rule_1da5582e4105_51 (e : Evidence) :
    review check_1da5582e4105_51 e = .missing ↔ gap check_1da5582e4105_51 e :=
  gap_iff check_1da5582e4105_51 e
example : tests check_1da5582e4105_51 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《厦门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a04614555b40
原文节选
第六十三条（节选）　常务委员会对规章作出的撤销决定，由常务委员会发布公告予以公布。
公告发布主体
-/
def check_1da5582e4105_63 : Rule := ⟨"常务委员会对规章作出的撤销决定，", "常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_1da5582e4105_63 (e : Evidence) :
    review check_1da5582e4105_63 e = .missing ↔ gap check_1da5582e4105_63 e :=
  gap_iff check_1da5582e4105_63 e
example : tests check_1da5582e4105_63 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《厦门市企业工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128037d53452f
原文节选
第三十条（节选）　具体办法由市人民政府制定。
制定编制主体
-/
def check_6a04c9e59538_30 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_6a04c9e59538_30 (e : Evidence) :
    review check_6a04c9e59538_30 e = .missing ↔ gap check_6a04c9e59538_30 e :=
  gap_iff check_6a04c9e59538_30 e
example : tests check_6a04c9e59538_30 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《厦门市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
原文节选
第十二条（节选）　城市规划区内重要地块需要编制修建性详细规划的，由市城乡规划主管部门组织编制，
组织实施主体
-/
def check_480b70ef33e5_12 : Rule := ⟨"城市规划区内重要地块需要编制修建性详细规划的，", "市城乡规划主管部门", .organize, "组织编制", false, false⟩
theorem rule_480b70ef33e5_12 (e : Evidence) :
    review check_480b70ef33e5_12 e = .missing ↔ gap check_480b70ef33e5_12 e :=
  gap_iff check_480b70ef33e5_12 e
example : tests check_480b70ef33e5_12 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《厦门市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
原文节选
第十四条（节选）　专项规划由相关行政主管部门和市城乡规划主管部门联合组织编制。
制定编制主体
-/
def check_480b70ef33e5_14 : Rule := ⟨"专项规划", "相关行政主管部门和市城乡规划主管部门联合组织", .prepare, "编制", false, false⟩
theorem rule_480b70ef33e5_14 (e : Evidence) :
    review check_480b70ef33e5_14 e = .missing ↔ gap check_480b70ef33e5_14 e :=
  gap_iff check_480b70ef33e5_14 e
example : tests check_480b70ef33e5_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《厦门市城乡规划条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ab05d199d0d07
原文节选
第二十条（节选）　本市城乡规划编制工作由市城乡规划主管部门统筹安排，
组织实施主体
-/
def check_480b70ef33e5_20 : Rule := ⟨"本市城乡规划编制工作", "市城乡规划主管部门", .organize, "统筹安排", false, false⟩
theorem rule_480b70ef33e5_20 (e : Evidence) :
    review check_480b70ef33e5_20 e = .missing ↔ gap check_480b70ef33e5_20 e :=
  gap_iff check_480b70ef33e5_20 e
example : tests check_480b70ef33e5_20 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《厦门市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b45e6720d3
原文节选
第十一条（节选）　跨区的，由市市容环境卫生行政主管部门确定。
决定审批主体
-/
def check_d60bbb56fa37_11 : Rule := ⟨"跨区的，", "市市容环境卫生行政主管部门", .decide, "确定", false, false⟩
theorem rule_d60bbb56fa37_11 (e : Evidence) :
    review check_d60bbb56fa37_11 e = .missing ↔ gap check_d60bbb56fa37_11 e :=
  gap_iff check_d60bbb56fa37_11 e
example : tests check_d60bbb56fa37_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《厦门市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc8cb6c59bc
原文节选
第十九条（节选）　因城市道路上各类管线的井(孔)塌陷、井盖缺损等原因造成道路不畅通、人身伤亡、财产损失等事故由管线管理单位承担责任。
办理管理主体
-/
def check_18b1a9e58074_19 : Rule := ⟨"因城市道路上各类管线的井(孔)塌陷、井盖缺损等原因造成道路不畅通、人身伤亡、财产损失等事故", "管线管理单位", .administer, "承担责任", false, false⟩
theorem rule_18b1a9e58074_19 (e : Evidence) :
    review check_18b1a9e58074_19 e = .missing ↔ gap check_18b1a9e58074_19 e :=
  gap_iff check_18b1a9e58074_19 e
example : tests check_18b1a9e58074_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《厦门市归侨侨眷权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286803f126b5
原文节选
第四条（节选）　归侨、侨眷身份由区人民政府侨务部门依法认定，
决定审批主体
-/
def check_7d9ddf058f06_4 : Rule := ⟨"归侨、侨眷身份", "区人民政府侨务部门", .decide, "认定", true, false⟩
theorem rule_7d9ddf058f06_4 (e : Evidence) :
    review check_7d9ddf058f06_4 e = .missing ↔ gap check_7d9ddf058f06_4 e :=
  gap_iff check_7d9ddf058f06_4 e
example : tests check_7d9ddf058f06_4 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《厦门市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f44e313465
原文节选
第八条（节选）　督学由本级人民政府颁发督学证。
办理管理主体
-/
def check_1a50c49f72fd_8 : Rule := ⟨"督学", "本级人民政府", .administer, "颁发督学证", false, false⟩
theorem rule_1a50c49f72fd_8 (e : Evidence) :
    review check_1a50c49f72fd_8 e = .missing ↔ gap check_1a50c49f72fd_8 e :=
  gap_iff check_1a50c49f72fd_8 e
example : tests check_1a50c49f72fd_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《厦门市无居民海岛保护与利用管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfec4acf6338
原文节选
第二条（节选）　岛屿和岩礁名录由市人民政府公布。
公告发布主体
-/
def check_43da844c8fe7_2 : Rule := ⟨"岛屿和岩礁名录", "市人民政府", .publish, "公布", false, false⟩
theorem rule_43da844c8fe7_2 (e : Evidence) :
    review check_43da844c8fe7_2 e = .missing ↔ gap check_43da844c8fe7_2 e :=
  gap_iff check_43da844c8fe7_2 e
example : tests check_43da844c8fe7_2 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《厦门市海域使用管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe6fb2661db
原文节选
第二十八条（节选）　本规定的具体应用问题由厦门市人民政府负责解释。
办理管理主体
-/
def check_f2cb1e6fbf80_28 : Rule := ⟨"本规定的具体应用问题", "厦门市人民政府", .administer, "负责解释", false, false⟩
theorem rule_f2cb1e6fbf80_28 (e : Evidence) :
    review check_f2cb1e6fbf80_28 e = .missing ↔ gap check_f2cb1e6fbf80_28 e :=
  gap_iff check_f2cb1e6fbf80_28 e
example : tests check_f2cb1e6fbf80_28 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《厦门市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a181b2b38720be
原文节选
第二十六条（节选）　排污权有偿使用和交易的具体办法由市人民政府制定。
制定编制主体
-/
def check_993539fdd7ec_26 : Rule := ⟨"排污权有偿使用和交易的具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_993539fdd7ec_26 (e : Evidence) :
    review check_993539fdd7ec_26 e = .missing ↔ gap check_993539fdd7ec_26 e :=
  gap_iff check_993539fdd7ec_26 e
example : tests check_993539fdd7ec_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《厦门市砂、石、土资源管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301757337d966447e
原文节选
第二十四条（节选）　本规定的具体应用问题由厦门市人民政府负责解释。
办理管理主体
-/
def check_ec0c86a69adf_24 : Rule := ⟨"本规定的具体应用问题", "厦门市人民政府", .administer, "负责解释", false, false⟩
theorem rule_ec0c86a69adf_24 (e : Evidence) :
    review check_ec0c86a69adf_24 e = .missing ↔ gap check_ec0c86a69adf_24 e :=
  gap_iff check_ec0c86a69adf_24 e
example : tests check_ec0c86a69adf_24 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《厦门市社会保障性住房管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867b857266f
原文节选
第十四条（节选）　住房困难标准、住房保障面积标准、家庭收入（资产）标准以及具体的住房保障方式，由市住房保障行政管理部门制定，
制定编制主体
-/
def check_8714938a5e45_14 : Rule := ⟨"住房困难标准、住房保障面积标准、家庭收入（资产）标准以及具体的住房保障方式，", "市住房保障行政管理部门", .prepare, "制定", false, false⟩
theorem rule_8714938a5e45_14 (e : Evidence) :
    review check_8714938a5e45_14 e = .missing ↔ gap check_8714938a5e45_14 e :=
  gap_iff check_8714938a5e45_14 e
example : tests check_8714938a5e45_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《厦门市社会保障性住房管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867b857266f
原文节选
第二十五条（节选）　在本市稳定就业的非本市户籍人员申请社会保障性住房的，申请条件与分配程序由市人民政府另行规定。
制定编制主体
-/
def check_8714938a5e45_25 : Rule := ⟨"在本市稳定就业的非本市户籍人员申请社会保障性住房的，申请条件与分配程序", "市人民政府", .prepare, "规定", false, true⟩
theorem rule_8714938a5e45_25 (e : Evidence) :
    review check_8714938a5e45_25 e = .missing ↔ gap check_8714938a5e45_25 e :=
  gap_iff check_8714938a5e45_25 e
example : tests check_8714938a5e45_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《厦门老字号保护发展办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802b5104454
原文节选
第十一条（节选）　对被认定为厦门老字号的，由市商务主管部门颁发证书、牌匾，
办理管理主体
-/
def check_43d34c56fa59_11 : Rule := ⟨"对被认定为厦门老字号的，", "市商务主管部门", .administer, "颁发证书、牌匾", false, false⟩
theorem rule_43d34c56fa59_11 (e : Evidence) :
    review check_43d34c56fa59_11 e = .missing ↔ gap check_43d34c56fa59_11 e :=
  gap_iff check_43d34c56fa59_11 e
example : tests check_43d34c56fa59_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

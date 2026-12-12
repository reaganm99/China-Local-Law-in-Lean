import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《青岛市个体工商户和私营企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284682eb05a0
原文节选
第十三条（节选）　人事或劳动部门对已通过有关资格考试、鉴定或评审的,应当按规定颁发相应的证书。
明示办理依据核对
-/
def check_f5bed2c6b44f_13 : Rule :=
  ⟨"人事或劳动部门对已通过有关资格考试、鉴定或评审的,应当", false, "按规定", "颁发相应的证书", .rules, false⟩
theorem rule_f5bed2c6b44f_13 (e : Evidence) :
    review check_f5bed2c6b44f_13 e = .met ↔ observed check_f5bed2c6b44f_13 e :=
  met_iff check_f5bed2c6b44f_13 e
example : tests check_f5bed2c6b44f_13 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市价格监测条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c75b870836
原文节选
第二十五条（节选）　当引发价格异常波动因素消失，价格持续十五日保持平稳，价格主管部门应当按照有关规定停止应急监测。
明示办理依据核对
-/
def check_daec50664faf_25 : Rule :=
  ⟨"当引发价格异常波动因素消失，价格持续十五日保持平稳，价格主管部门应当", false, "按照有关规定", "停止应急监测", .rules, false⟩
theorem rule_daec50664faf_25 (e : Evidence) :
    review check_daec50664faf_25 e = .met ↔ observed check_daec50664faf_25 e :=
  met_iff check_daec50664faf_25 e
example : tests check_daec50664faf_25 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837d4047759
原文节选
第十一条（节选）　因抢险、防汛需要在第九条、第十条规定范围内修筑堤坝、压缩或者拓宽河床的,应当按照规定报经交通主管部门、水行政主管部门批准,并采取有效的保护公路、公路桥梁、公路隧道安全的措施。
明示办理依据核对
-/
def check_f40cfcc2e551_11 : Rule :=
  ⟨"因抢险、防汛需要在第九条、第十条规定范围内修筑堤坝、压缩或者拓宽河床的,应当", false, "按照规定", "报经交通主管部门、水行政主管部门批准,并采取有效的保护公路、公路桥梁、公路隧道安全的措施", .rules, false⟩
theorem rule_f40cfcc2e551_11 (e : Evidence) :
    review check_f40cfcc2e551_11 e = .met ↔ observed check_f40cfcc2e551_11 e :=
  met_iff check_f40cfcc2e551_11 e
example : tests check_f40cfcc2e551_11 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2d2c01210
原文节选
第七条（节选）　市、区(市)农业行政管理部门和乡级人民政府应当按照有关规定,组织对农村集体资产进行清查、产权界定和资产评估等项工作。
明示办理依据核对
-/
def check_1673aa77b109_7 : Rule :=
  ⟨"市、区(市)农业行政管理部门和乡级人民政府应当", false, "按照有关规定", ",组织对农村集体资产进行清查、产权界定和资产评估等项工作", .rules, false⟩
theorem rule_1673aa77b109_7 (e : Evidence) :
    review check_1673aa77b109_7 e = .met ↔ observed check_1673aa77b109_7 e :=
  met_iff check_1673aa77b109_7 e
example : tests check_1673aa77b109_7 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d6b5be83a27
原文节选
第三十三条（节选）　为了公共利益的需要，政府可以依照法定的权限和程序征收、征用地下空间，
可选办理权限和程序核对
-/
def check_6ec6308781b3_33 : Rule :=
  ⟨"为了公共利益的需要，政府可以", true, "依照法定的权限和程序", "征收、征用地下空间", .power, true⟩
theorem rule_6ec6308781b3_33 (e : Evidence) :
    review check_6ec6308781b3_33 e = .met ↔ observed check_6ec6308781b3_33 e :=
  met_iff check_6ec6308781b3_33 e
example : tests check_6ec6308781b3_33 =
    [.met, .deviation, .pending, .processIssue, .pending, .bothIssues, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cafa18f8e2b6d
原文节选
第十二条（节选）　有关行政管理部门应当按照规定继续履行政策制定、行业规划、审查审批、行业监管等行政管理职责。
明示办理依据核对
-/
def check_606dcbaa7d03_12 : Rule :=
  ⟨"有关行政管理部门应当", false, "按照规定", "继续履行政策制定、行业规划、审查审批、行业监管等行政管理职责", .rules, false⟩
theorem rule_606dcbaa7d03_12 (e : Evidence) :
    review check_606dcbaa7d03_12 e = .met ↔ observed check_606dcbaa7d03_12 e :=
  met_iff check_606dcbaa7d03_12 e
example : tests check_606dcbaa7d03_12 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5
原文节选
第五十二条（节选）　幼儿园应当按照规定管理使用经费，
明示办理依据核对
-/
def check_a2ace94286c2_52 : Rule :=
  ⟨"幼儿园应当", false, "按照规定", "管理使用经费", .rules, false⟩
theorem rule_a2ace94286c2_52 (e : Evidence) :
    review check_a2ace94286c2_52 e = .met ↔ observed check_a2ace94286c2_52 e :=
  met_iff check_a2ace94286c2_52 e
example : tests check_a2ace94286c2_52 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaf8ddf272c4
原文节选
第二十八条（节选）　区(市)综合档案馆应当按规定向市档案馆报送档案目录。
明示办理依据核对
-/
def check_51c366a4ef51_28 : Rule :=
  ⟨"区(市)综合档案馆应当", false, "按规定", "向市档案馆报送档案目录", .rules, false⟩
theorem rule_51c366a4ef51_28 (e : Evidence) :
    review check_51c366a4ef51_28 e = .met ↔ observed check_51c366a4ef51_28 e :=
  met_iff check_51c366a4ef51_28 e
example : tests check_51c366a4ef51_28 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市浮山森林公园和太平山中央公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b3558620a0742
原文节选
第七条（节选）　市人民政府和市南区、市北区、崂山区人民政府应当按照规定将浮山森林公园保护管理所需经费列入本级财政预算。
明示办理依据核对
-/
def check_a10912f5ae98_7 : Rule :=
  ⟨"市人民政府和市南区、市北区、崂山区人民政府应当", false, "按照规定", "将浮山森林公园保护管理所需经费列入本级财政预算", .rules, false⟩
theorem rule_a10912f5ae98_7 (e : Evidence) :
    review check_a10912f5ae98_7 e = .met ↔ observed check_a10912f5ae98_7 e :=
  met_iff check_a10912f5ae98_7 e
example : tests check_a10912f5ae98_7 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《青岛市种业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f79cdf936007
原文节选
第二十九条（节选）　取得种业重大基础研究和前沿技术突破、解决重大技术难题，在种业发展事业中作出重大贡献的专业技术人才，可以按照有关规定直接申报高级职称评审。
可选办理依据核对
-/
def check_1136f1144e33_29 : Rule :=
  ⟨"取得种业重大基础研究和前沿技术突破、解决重大技术难题，在种业发展事业中作出重大贡献的专业技术人才，可以", true, "按照有关规定", "直接申报高级职称评审", .rules, false⟩
theorem rule_1136f1144e33_29 (e : Evidence) :
    review check_1136f1144e33_29 e = .met ↔ observed check_1136f1144e33_29 e :=
  met_iff check_1136f1144e33_29 e
example : tests check_1136f1144e33_29 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

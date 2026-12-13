import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《北京市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d45c36740e25
原文节选
第三十一条（节选）　学前教育机构中的学龄前儿童，少年宫、少年儿童活动中心、少年科技中心、少年业余体校等校外教育机构中的中小学生的事故预防和处理参照本条例执行。
独立分句的参照执行与事项核对
-/
def check_d83eea7a6cd1_31 : Rule :=
  ⟨none, "学前教育机构中的学龄前儿童，少年宫、少年儿童活动中心、少年科技中心、少年业余体校等校外教育机构中的中小学生的事故预防和处理", .byReference, "本条例执行", false⟩
theorem rule_d83eea7a6cd1_31 (e : Evidence) :
    review check_d83eea7a6cd1_31 e = expected check_d83eea7a6cd1_31 ↔ applies check_d83eea7a6cd1_31 e :=
  conclusion_iff check_d83eea7a6cd1_31 e
example : tests check_d83eea7a6cd1_31 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《北京市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128747d013265
原文节选
第二条（节选）　本条例适用于本市乡（镇）合作经济联合社和村经济合作社（以下简称乡联社、村合作社）集体所有的资产的管理。
独立分句的直接适用与事项核对
-/
def check_e89f1cef2b5d_2 : Rule :=
  ⟨none, "本市乡（镇）合作经济联合社和村经济合作社（以下简称乡联社、村合作社）集体所有的资产的管理", .direct, "本条例", false⟩
theorem rule_e89f1cef2b5d_2 (e : Evidence) :
    review check_e89f1cef2b5d_2 e = expected check_e89f1cef2b5d_2 ↔ applies check_e89f1cef2b5d_2 e :=
  conclusion_iff check_e89f1cef2b5d_2 e
example : tests check_e89f1cef2b5d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第二条（节选）　本条例适用于本市地方性法规的制定、修改、废止、解释及其相关活动。
独立分句的直接适用与事项核对
-/
def check_8d2ac0144783_2 : Rule :=
  ⟨none, "本市地方性法规的制定、修改、废止、解释及其相关活动", .direct, "本条例", false⟩
theorem rule_8d2ac0144783_2 (e : Evidence) :
    review check_8d2ac0144783_2 e = expected check_8d2ac0144783_2 ↔ applies check_8d2ac0144783_2 e :=
  conclusion_iff check_8d2ac0144783_2 e
example : tests check_8d2ac0144783_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《北京市医院安全秩序管理规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172e54ed30719cc
原文节选
第三十条（节选）　其他医疗卫生机构的安全秩序管理工作，参照本规定执行。
独立分句的参照执行与事项核对
-/
def check_407049c81aa3_30 : Rule :=
  ⟨none, "其他医疗卫生机构的安全秩序管理工作", .byReference, "本规定执行", false⟩
theorem rule_407049c81aa3_30 (e : Evidence) :
    review check_407049c81aa3_30 e = expected check_407049c81aa3_30 ↔ applies check_407049c81aa3_30 e :=
  conclusion_iff check_407049c81aa3_30 e
example : tests check_407049c81aa3_30 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《北京市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e55ed1d51955
原文节选
第五十一条（节选）　液态危险废物的污染防治，适用本条例；
独立分句的直接适用与事项核对
-/
def check_e7a45bffd17e_51 : Rule :=
  ⟨none, "液态危险废物的污染防治", .direct, "本条例", false⟩
theorem rule_e7a45bffd17e_51 (e : Evidence) :
    review check_e7a45bffd17e_51 e = expected check_e7a45bffd17e_51 ↔ applies check_e7a45bffd17e_51 e :=
  conclusion_iff check_e7a45bffd17e_51 e
example : tests check_e7a45bffd17e_51 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第二条（节选）　本条例适用于本市城乡规划的制定、实施、修改、监督检查和相关城乡建设活动。
独立分句的直接适用与事项核对
-/
def check_6265f046b122_2 : Rule :=
  ⟨none, "本市城乡规划的制定、实施、修改、监督检查和相关城乡建设活动", .direct, "本条例", false⟩
theorem rule_6265f046b122_2 (e : Evidence) :
    review check_6265f046b122_2 e = expected check_6265f046b122_2 ↔ applies check_6265f046b122_2 e :=
  conclusion_iff check_6265f046b122_2 e
example : tests check_6265f046b122_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《北京市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ccd862b2e
原文节选
第二条（节选）　本条例适用于在本市行政区域内举办大型群众性活动的安全管理。
独立分句的直接适用与事项核对
-/
def check_6975d7e377d9_2 : Rule :=
  ⟨some "在本市行政区域内", "举办大型群众性活动的安全管理", .direct, "本条例", false⟩
theorem rule_6975d7e377d9_2 (e : Evidence) :
    review check_6975d7e377d9_2 e = expected check_6975d7e377d9_2 ↔ applies check_6975d7e377d9_2 e :=
  conclusion_iff check_6975d7e377d9_2 e
example : tests check_6975d7e377d9_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《北京市野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978c3f2987380c
原文节选
第二条（节选）　本市行政区域内野生动物及其栖息地保护、野生动物危害预防，及其监督管理等相关活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_57c160480a31_2 : Rule :=
  ⟨some "本市行政区域内", "野生动物及其栖息地保护、野生动物危害预防，及其监督管理等相关活动", .direct, "本条例", false⟩
theorem rule_57c160480a31_2 (e : Evidence) :
    review check_57c160480a31_2 e = expected check_57c160480a31_2 ↔ applies check_57c160480a31_2 e :=
  conclusion_iff check_57c160480a31_2 e
example : tests check_57c160480a31_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《北京市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f8ce9aea01c8
原文节选
第二条（节选）　本市行政区域内的院前医疗急救服务及其监督管理适用本条例。
独立分句的直接适用与事项核对
-/
def check_07bdbb0617bb_2 : Rule :=
  ⟨some "本市行政区域内", "的院前医疗急救服务及其监督管理", .direct, "本条例", false⟩
theorem rule_07bdbb0617bb_2 (e : Evidence) :
    review check_07bdbb0617bb_2 e = expected check_07bdbb0617bb_2 ↔ applies check_07bdbb0617bb_2 e :=
  conclusion_iff check_07bdbb0617bb_2 e
example : tests check_07bdbb0617bb_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement

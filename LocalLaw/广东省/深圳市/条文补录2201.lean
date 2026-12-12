import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《深圳市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e70a70262f
原文节选
第五条（节选）　涉及国有企业、驻深圳的其他有关机关的，由本市有关机关协调并负责办理答复。
组织实施主体
-/
def check_abd9cb42a643_5 : Rule := ⟨"涉及国有企业、驻深圳的其他有关机关的，", "本市有关机关", .organize, "协调并负责办理答复", false, false⟩
theorem rule_abd9cb42a643_5 (e : Evidence) :
    review check_abd9cb42a643_5 e = .missing ↔ gap check_abd9cb42a643_5 e :=
  gap_iff check_abd9cb42a643_5 e
example : tests check_abd9cb42a643_5 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《深圳市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855667b6736bba
原文节选
第二十二条（节选）　市人大常委会任命国家机关工作人员，由市人大常委会颁发任命书。
办理管理主体
-/
def check_35651e14deb9_22 : Rule := ⟨"市人大常委会任命国家机关工作人员，", "市人大常委会", .administer, "颁发任命书", false, false⟩
theorem rule_35651e14deb9_22 (e : Evidence) :
    review check_35651e14deb9_22 e = .missing ↔ gap check_35651e14deb9_22 e :=
  gap_iff check_35651e14deb9_22 e
example : tests check_35651e14deb9_22 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《深圳市人民代表大会常务委员会听证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5484e2451
原文节选
第十八条（节选）　旁听人员的人数及产生方式由听证机构确定。
决定审批主体
-/
def check_4c4d338f2d56_18 : Rule := ⟨"旁听人员的人数及产生方式", "听证机构", .decide, "确定", false, false⟩
theorem rule_4c4d338f2d56_18 (e : Evidence) :
    review check_4c4d338f2d56_18 e = .missing ↔ gap check_4c4d338f2d56_18 e :=
  gap_iff check_4c4d338f2d56_18 e
example : tests check_4c4d338f2d56_18 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《深圳市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e
原文节选
第四条（节选）　具体办法由市人民政府另行制定。
制定编制主体
-/
def check_7257f4aa1490_4 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_7257f4aa1490_4 (e : Evidence) :
    review check_7257f4aa1490_4 e = .missing ↔ gap check_7257f4aa1490_4 e :=
  gap_iff check_7257f4aa1490_4 e
example : tests check_7257f4aa1490_4 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《深圳市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e
原文节选
第十条（节选）　具体办法由市人民政府另行制定。
制定编制主体
-/
def check_7257f4aa1490_10 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_7257f4aa1490_10 (e : Evidence) :
    review check_7257f4aa1490_10 e = .missing ↔ gap check_7257f4aa1490_10 e :=
  gap_iff check_7257f4aa1490_10 e
example : tests check_7257f4aa1490_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《深圳市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e
原文节选
第五十八条（节选）　住房困难标准、安居型商品房建设和管理办法由市人民政府另行制定。
制定编制主体
-/
def check_7257f4aa1490_58 : Rule := ⟨"住房困难标准、安居型商品房建设和管理办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_7257f4aa1490_58 (e : Evidence) :
    review check_7257f4aa1490_58 e = .missing ↔ gap check_7257f4aa1490_58 e :=
  gap_iff check_7257f4aa1490_58 e
example : tests check_7257f4aa1490_58 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《深圳市停车场规划建设和机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455
原文节选
第二十二条（节选）　停放服务费收费管理办法由市发展改革部门制定。
制定编制主体
-/
def check_e77d893e5646_22 : Rule := ⟨"停放服务费收费管理办法", "市发展改革部门", .prepare, "制定", false, false⟩
theorem rule_e77d893e5646_22 (e : Evidence) :
    review check_e77d893e5646_22 e = .missing ↔ gap check_e77d893e5646_22 e :=
  gap_iff check_e77d893e5646_22 e
example : tests check_e77d893e5646_22 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《深圳市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d5e754e337a8e
原文节选
第十六条（节选）　立法规划和立法计划由常务委员会法制工作机构、市人民政府司法行政部门分别组织实施，
组织实施主体
-/
def check_eed50226ea34_16 : Rule := ⟨"立法规划和立法计划", "常务委员会法制工作机构、市人民政府司法行政部门分别组织", .organize, "实施", false, false⟩
theorem rule_eed50226ea34_16 (e : Evidence) :
    review check_eed50226ea34_16 e = .missing ↔ gap check_eed50226ea34_16 e :=
  gap_iff check_eed50226ea34_16 e
example : tests check_eed50226ea34_16 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《深圳市实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eebd682e8b
原文节选
第二条（节选）　具体办法由市政府另行制定。
制定编制主体
-/
def check_121760d8b423_2 : Rule := ⟨"具体办法", "市政府", .prepare, "制定", false, true⟩
theorem rule_121760d8b423_2 (e : Evidence) :
    review check_121760d8b423_2 e = .missing ↔ gap check_121760d8b423_2 e :=
  gap_iff check_121760d8b423_2 e
example : tests check_121760d8b423_2 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《深圳市实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eebd682e8b
原文节选
第七条（节选）　人民调解工作专家库的建立和管理的具体办法由市司法行政部门另行制定。
制定编制主体
-/
def check_121760d8b423_7 : Rule := ⟨"人民调解工作专家库的建立和管理的具体办法", "市司法行政部门", .prepare, "制定", false, true⟩
theorem rule_121760d8b423_7 (e : Evidence) :
    review check_121760d8b423_7 e = .missing ↔ gap check_121760d8b423_7 e :=
  gap_iff check_121760d8b423_7 e
example : tests check_121760d8b423_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《深圳市实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e953f077a32a2
原文节选
第二十一条（节选）　易地建设费收取、使用和管理具体办法由市人民政府另行制定。
制定编制主体
-/
def check_e0607738a13c_21 : Rule := ⟨"易地建设费收取、使用和管理具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_e0607738a13c_21 (e : Evidence) :
    review check_e0607738a13c_21 e = .missing ↔ gap check_e0607738a13c_21 e :=
  gap_iff check_e0607738a13c_21 e
example : tests check_e0607738a13c_21 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《深圳市建筑废弃物减排与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018e88e7bf9707fd
原文节选
第三十五条（节选）　专业检测机构的名单由市主管部门公布。
公告发布主体
-/
def check_520bbccb31f3_35 : Rule := ⟨"专业检测机构的名单", "市主管部门", .publish, "公布", false, false⟩
theorem rule_520bbccb31f3_35 (e : Evidence) :
    review check_520bbccb31f3_35 e = .missing ↔ gap check_520bbccb31f3_35 e :=
  gap_iff check_520bbccb31f3_35 e
example : tests check_520bbccb31f3_35 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《深圳市建筑废弃物减排与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018e88e7bf9707fd
原文节选
第三十七条（节选）　具体使用比例由市主管部门规定。
制定编制主体
-/
def check_520bbccb31f3_37 : Rule := ⟨"具体使用比例", "市主管部门", .prepare, "规定", false, false⟩
theorem rule_520bbccb31f3_37 (e : Evidence) :
    review check_520bbccb31f3_37 e = .missing ↔ gap check_520bbccb31f3_37 e :=
  gap_iff check_520bbccb31f3_37 e
example : tests check_520bbccb31f3_37 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文节选
第二十五条（节选）　具体办法由市人民政府制定。
制定编制主体
-/
def check_0fff5969e256_25 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_0fff5969e256_25 (e : Evidence) :
    review check_0fff5969e256_25 e = .missing ↔ gap check_0fff5969e256_25 e :=
  gap_iff check_0fff5969e256_25 e
example : tests check_0fff5969e256_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文节选
第六十三条（节选）　具体办法由市人民政府制定。
制定编制主体
-/
def check_0fff5969e256_63 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_0fff5969e256_63 (e : Evidence) :
    review check_0fff5969e256_63 e = .missing ↔ gap check_0fff5969e256_63 e :=
  gap_iff check_0fff5969e256_63 e
example : tests check_0fff5969e256_63 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《深圳市法律援助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e38b822293
原文节选
第十九条（节选）　申请人向两个以上的法律援助机构提出法律援助申请的，由最先收到申请的法律援助机构受理。
办理管理主体
-/
def check_f5ff2b8418a7_19 : Rule := ⟨"申请人向两个以上的法律援助机构提出法律援助申请的，", "最先收到申请的法律援助机构", .administer, "受理", false, false⟩
theorem rule_f5ff2b8418a7_19 (e : Evidence) :
    review check_f5ff2b8418a7_19 e = .missing ↔ gap check_f5ff2b8418a7_19 e :=
  gap_iff check_f5ff2b8418a7_19 e
example : tests check_f5ff2b8418a7_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《深圳市生态公益林条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdbe62fa53112
原文节选
第九条（节选）　生态公益林由各级林业主管部门负责组织建设，
办理管理主体
-/
def check_19e478816fca_9 : Rule := ⟨"生态公益林", "各级林业主管部门", .administer, "负责组织建设", false, false⟩
theorem rule_19e478816fca_9 (e : Evidence) :
    review check_19e478816fca_9 e = .missing ↔ gap check_19e478816fca_9 e :=
  gap_iff check_19e478816fca_9 e
example : tests check_19e478816fca_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《深圳市生态公益林条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdbe62fa53112
原文节选
第十二条（节选）　具体登记管理办法由市林业主管部门制定。
制定编制主体
-/
def check_19e478816fca_12 : Rule := ⟨"具体登记管理办法", "市林业主管部门", .prepare, "制定", false, false⟩
theorem rule_19e478816fca_12 (e : Evidence) :
    review check_19e478816fca_12 e = .missing ↔ gap check_19e478816fca_12 e :=
  gap_iff check_19e478816fca_12 e
example : tests check_19e478816fca_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《深圳市生态公益林条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdbe62fa53112
原文节选
第十四条（节选）　具体补偿办法由市人民政府另行规定。
制定编制主体
-/
def check_19e478816fca_14 : Rule := ⟨"具体补偿办法", "市人民政府", .prepare, "规定", false, true⟩
theorem rule_19e478816fca_14 (e : Evidence) :
    review check_19e478816fca_14 e = .missing ↔ gap check_19e478816fca_14 e :=
  gap_iff check_19e478816fca_14 e
example : tests check_19e478816fca_14 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《深圳市畜禽屠宰与检疫检验管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740acd5e7252b7
原文节选
第十条（节选）　具体办法由市人民政府另行制定。
制定编制主体
-/
def check_202d958cc967_10 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_202d958cc967_10 (e : Evidence) :
    review check_202d958cc967_10 e = .missing ↔ gap check_202d958cc967_10 e :=
  gap_iff check_202d958cc967_10 e
example : tests check_202d958cc967_10 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《深圳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cce5fc526e4
原文节选
第十四条（节选）　年用水量计划在十万立方米以上的重点单位用户的用水计划由市水务主管部门核定，
决定审批主体
-/
def check_cbe905faf8ac_14 : Rule := ⟨"年用水量计划在十万立方米以上的重点单位用户的用水计划", "市水务主管部门", .decide, "核定", false, false⟩
theorem rule_cbe905faf8ac_14 (e : Evidence) :
    review check_cbe905faf8ac_14 e = .missing ↔ gap check_cbe905faf8ac_14 e :=
  gap_iff check_cbe905faf8ac_14 e
example : tests check_cbe905faf8ac_14 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《深圳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cce5fc526e4
原文节选
第二十三条（节选）　加价收费的具体标准由市人民政府制定。
制定编制主体
-/
def check_cbe905faf8ac_23 : Rule := ⟨"加价收费的具体标准", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_cbe905faf8ac_23 (e : Evidence) :
    review check_cbe905faf8ac_23 e = .missing ↔ gap check_cbe905faf8ac_23 e :=
  gap_iff check_cbe905faf8ac_23 e
example : tests check_cbe905faf8ac_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《深圳市食用农产品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cd015484ea5
原文节选
第十三条（节选）　推广实施农产品质量认证制度，具体办法由市人民政府另行制定。
制定编制主体
-/
def check_cff8faa8eba1_13 : Rule := ⟨"推广实施农产品质量认证制度，具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_cff8faa8eba1_13 (e : Evidence) :
    review check_cff8faa8eba1_13 e = .missing ↔ gap check_cff8faa8eba1_13 e :=
  gap_iff check_cff8faa8eba1_13 e
example : tests check_cff8faa8eba1_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

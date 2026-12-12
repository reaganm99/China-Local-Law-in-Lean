import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《郑州市企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8b6b9007ec9
原文节选
第十六条（节选）　基本养老保险基金由社会保险经办机构负责管理。
办理管理主体
-/
def check_4f0a86bc985c_16 : Rule := ⟨"基本养老保险基金", "社会保险经办机构", .administer, "负责管理", false, false⟩
theorem rule_4f0a86bc985c_16 (e : Evidence) :
    review check_4f0a86bc985c_16 e = .missing ↔ gap check_4f0a86bc985c_16 e :=
  gap_iff check_4f0a86bc985c_16 e
example : tests check_4f0a86bc985c_16 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《郑州市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd7a868af48b1
原文节选
第十九条（节选）　鼓励社会资本投资建设公共停车场的具体办法，由市、区人民政府另行制定。
制定编制主体
-/
def check_35b11c7e1a24_19 : Rule := ⟨"鼓励社会资本投资建设公共停车场的具体办法，", "市、区人民政府", .prepare, "制定", false, true⟩
theorem rule_35b11c7e1a24_19 (e : Evidence) :
    review check_35b11c7e1a24_19 e = .missing ↔ gap check_35b11c7e1a24_19 e :=
  gap_iff check_35b11c7e1a24_19 e
example : tests check_35b11c7e1a24_19 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《郑州市公共场所禁止吸烟条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019309500ce003fa
原文节选
第九条（节选）　检查员由市卫生健康行政主管部门统一管理，
办理管理主体
-/
def check_c7120acc21f7_9 : Rule := ⟨"检查员", "市卫生健康行政主管部门", .administer, "统一管理", false, false⟩
theorem rule_c7120acc21f7_9 (e : Evidence) :
    review check_c7120acc21f7_9 e = .missing ↔ gap check_c7120acc21f7_9 e :=
  gap_iff check_c7120acc21f7_9 e
example : tests check_c7120acc21f7_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《郑州市农业投资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb1791a84
原文节选
第十七条（节选）　具体办法由市人民政府制定。
制定编制主体
-/
def check_d4abce5eb44e_17 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_d4abce5eb44e_17 (e : Evidence) :
    review check_d4abce5eb44e_17 e = .missing ↔ gap check_d4abce5eb44e_17 e :=
  gap_iff check_d4abce5eb44e_17 e
example : tests check_d4abce5eb44e_17 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《郑州市农业投资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb1791a84
原文节选
第三十条（节选）　农业投资项目由单位或个人向项目主管部门提出申请，
制定编制主体
-/
def check_d4abce5eb44e_30 : Rule := ⟨"农业投资项目", "单位或个人向项目主管部门", .prepare, "提出申请", false, false⟩
theorem rule_d4abce5eb44e_30 (e : Evidence) :
    review check_d4abce5eb44e_30 e = .missing ↔ gap check_d4abce5eb44e_30 e :=
  gap_iff check_d4abce5eb44e_30 e
example : tests check_d4abce5eb44e_30 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《郑州市农村财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838d9737856
原文节选
第三条（节选）　乡（镇）人民政府主管本乡（镇）的农村财务管理工作，日常工作由乡（镇）农业经济管理机构负责。
办理管理主体
-/
def check_ca8aee5d1914_3 : Rule := ⟨"乡（镇）人民政府主管本乡（镇）的农村财务管理工作，日常工作", "乡（镇）农业经济管理机构", .administer, "负责", false, false⟩
theorem rule_ca8aee5d1914_3 (e : Evidence) :
    review check_ca8aee5d1914_3 e = .missing ↔ gap check_ca8aee5d1914_3 e :=
  gap_iff check_ca8aee5d1914_3 e
example : tests check_ca8aee5d1914_3 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《郑州市古树名木及古树后备资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d5065a76f0a87
原文节选
第十五条（节选）　古树名木的标识牌由市人民政府组织设置。
组织实施主体
-/
def check_c7ab1e3d7b23_15 : Rule := ⟨"古树名木的标识牌", "市人民政府", .organize, "组织设置", false, false⟩
theorem rule_c7ab1e3d7b23_15 (e : Evidence) :
    review check_c7ab1e3d7b23_15 e = .missing ↔ gap check_c7ab1e3d7b23_15 e :=
  gap_iff check_c7ab1e3d7b23_15 e
example : tests check_c7ab1e3d7b23_15 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文节选
第十五条（节选）　市人民政府提出的地方性法规案，由有关部门负责起草；
办理管理主体
-/
def check_c00845561029_15 : Rule := ⟨"市人民政府提出的地方性法规案，", "有关部门", .administer, "负责起草", false, false⟩
theorem rule_c00845561029_15 (e : Evidence) :
    review check_c00845561029_15 e = .missing ↔ gap check_c00845561029_15 e :=
  gap_iff check_c00845561029_15 e
example : tests check_c00845561029_15 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文节选
第五十条（节选）　常务委员会法制工作机构研究拟订地方性法规解释草案，由主任会议决定列入常务委员会会议议程。
决定审批主体
-/
def check_c00845561029_50 : Rule := ⟨"常务委员会法制工作机构研究拟订地方性法规解释草案，", "主任会议", .decide, "决定列入常务委员会会议议程", false, false⟩
theorem rule_c00845561029_50 (e : Evidence) :
    review check_c00845561029_50 e = .missing ↔ gap check_c00845561029_50 e :=
  gap_iff check_c00845561029_50 e
example : tests check_c00845561029_50 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第十条（节选）　市区镇的总体规划由镇人民政府组织编制，
组织实施主体
-/
def check_61601bbe5521_10 : Rule := ⟨"市区镇的总体规划", "镇人民政府", .organize, "组织编制", false, false⟩
theorem rule_61601bbe5521_10 (e : Evidence) :
    review check_61601bbe5521_10 e = .missing ↔ gap check_61601bbe5521_10 e :=
  gap_iff check_61601bbe5521_10 e
example : tests check_61601bbe5521_10 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第二十九条（节选）　市、县（市）、上街区批准、核准的建设工程，由市、县（市）、上街区城乡规划主管部门核发选址意见书。
办理管理主体
-/
def check_61601bbe5521_29 : Rule := ⟨"市、县（市）、上街区批准、核准的建设工程，", "市、县（市）、上街区城乡规划主管部门", .administer, "核发选址意见书", false, false⟩
theorem rule_61601bbe5521_29 (e : Evidence) :
    review check_61601bbe5521_29 e = .missing ↔ gap check_61601bbe5521_29 e :=
  gap_iff check_61601bbe5521_29 e
example : tests check_61601bbe5521_29 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第四十九条（节选）　具体办法由市人民政府制定。
制定编制主体
-/
def check_61601bbe5521_49 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_61601bbe5521_49 (e : Evidence) :
    review check_61601bbe5521_49 e = .missing ↔ gap check_61601bbe5521_49 e :=
  gap_iff check_61601bbe5521_49 e
example : tests check_61601bbe5521_49 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《郑州市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c34a4fcb014a
原文节选
第十九条（节选）　擅自变更经批准的中小学校、幼儿园布局专项规划的，由市或县（市）、区人民政府责令限期改正，
责令改正主体
-/
def check_8967444abba4_19 : Rule := ⟨"擅自变更经批准的中小学校、幼儿园布局专项规划的，", "市或县（市）、区人民政府", .orderCorrection, "责令限期改正", false, false⟩
theorem rule_8967444abba4_19 (e : Evidence) :
    review check_8967444abba4_19 e = .missing ↔ gap check_8967444abba4_19 e :=
  gap_iff check_8967444abba4_19 e
example : tests check_8967444abba4_19 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《郑州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f96baa762bbd
原文节选
第三十八条（节选）　具体办法由市人民政府另行制定。
制定编制主体
-/
def check_30f08d120002_38 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_30f08d120002_38 (e : Evidence) :
    review check_30f08d120002_38 e = .missing ↔ gap check_30f08d120002_38 e :=
  gap_iff check_30f08d120002_38 e
example : tests check_30f08d120002_38 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《郑州市城市公有房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a81afe135191c
原文节选
第三十二条（节选）　公有房屋价值评估行业管理工作，由房产管理部门负责。
办理管理主体
-/
def check_412aa4014a8c_32 : Rule := ⟨"公有房屋价值评估行业管理工作，", "房产管理部门", .administer, "负责", false, false⟩
theorem rule_412aa4014a8c_32 (e : Evidence) :
    review check_412aa4014a8c_32 e = .missing ↔ gap check_412aa4014a8c_32 e :=
  gap_iff check_412aa4014a8c_32 e
example : tests check_412aa4014a8c_32 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《郑州市城市公有房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a81afe135191c
原文节选
第四十二条（节选）　公有房屋的修缮标准，由市房产管理部门制定。
制定编制主体
-/
def check_412aa4014a8c_42 : Rule := ⟨"公有房屋的修缮标准，", "市房产管理部门", .prepare, "制定", false, false⟩
theorem rule_412aa4014a8c_42 (e : Evidence) :
    review check_412aa4014a8c_42 e = .missing ↔ gap check_412aa4014a8c_42 e :=
  gap_iff check_412aa4014a8c_42 e
example : tests check_412aa4014a8c_42 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《郑州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6
原文节选
第十一条（节选）　待建工地，由建设单位负责；
办理管理主体
-/
def check_6c397e3ba8c3_11 : Rule := ⟨"待建工地，", "建设单位", .administer, "负责", false, false⟩
theorem rule_6c397e3ba8c3_11 (e : Evidence) :
    review check_6c397e3ba8c3_11 e = .missing ↔ gap check_6c397e3ba8c3_11 e :=
  gap_iff check_6c397e3ba8c3_11 e
example : tests check_6c397e3ba8c3_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《郑州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6
原文节选
第三十六条（节选）　单位及其生活区的垃圾，由本单位负责清运。
办理管理主体
-/
def check_6c397e3ba8c3_36 : Rule := ⟨"单位及其生活区的垃圾，", "本单位", .administer, "负责清运", false, false⟩
theorem rule_6c397e3ba8c3_36 (e : Evidence) :
    review check_6c397e3ba8c3_36 e = .missing ↔ gap check_6c397e3ba8c3_36 e :=
  gap_iff check_6c397e3ba8c3_36 e
example : tests check_6c397e3ba8c3_36 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《郑州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6
原文节选
第三十八条（节选）　具体办法由市人民政府另行制定。
制定编制主体
-/
def check_6c397e3ba8c3_38 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_6c397e3ba8c3_38 (e : Evidence) :
    review check_6c397e3ba8c3_38 e = .missing ↔ gap check_6c397e3ba8c3_38 e :=
  gap_iff check_6c397e3ba8c3_38 e
example : tests check_6c397e3ba8c3_38 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《郑州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6
原文节选
第三十九条（节选）　收费标准由市、县（市）、上街区人民政府制定。
制定编制主体
-/
def check_6c397e3ba8c3_39 : Rule := ⟨"收费标准", "市、县（市）、上街区人民政府", .prepare, "制定", false, false⟩
theorem rule_6c397e3ba8c3_39 (e : Evidence) :
    review check_6c397e3ba8c3_39 e = .missing ↔ gap check_6c397e3ba8c3_39 e :=
  gap_iff check_6c397e3ba8c3_39 e
example : tests check_6c397e3ba8c3_39 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《郑州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6
原文节选
第五十四条（节选）　本市生活垃圾分类收集、运输、处置以及资源化利用，由市人民政府另行制定管理办法。
制定编制主体
-/
def check_6c397e3ba8c3_54 : Rule := ⟨"本市生活垃圾分类收集、运输、处置以及资源化利用，", "市人民政府", .prepare, "制定管理办法", false, true⟩
theorem rule_6c397e3ba8c3_54 (e : Evidence) :
    review check_6c397e3ba8c3_54 e = .missing ↔ gap check_6c397e3ba8c3_54 e :=
  gap_iff check_6c397e3ba8c3_54 e
example : tests check_6c397e3ba8c3_54 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《郑州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a63e028091a
原文节选
第二十八条（节选）　具体转换办法由市人民政府另行制定。
制定编制主体
-/
def check_acfc08276f16_28 : Rule := ⟨"具体转换办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_acfc08276f16_28 (e : Evidence) :
    review check_acfc08276f16_28 e = .missing ↔ gap check_acfc08276f16_28 e :=
  gap_iff check_acfc08276f16_28 e
example : tests check_acfc08276f16_28 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《郑州市城市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8c881971f2c
原文节选
第十一条（节选）　对电动自行车、残疾人机动轮椅车实行登记制度，具体办法由市人民政府制定。
制定编制主体
-/
def check_aa2dbb1b1725_11 : Rule := ⟨"对电动自行车、残疾人机动轮椅车实行登记制度，具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_aa2dbb1b1725_11 (e : Evidence) :
    review check_aa2dbb1b1725_11 e = .missing ↔ gap check_aa2dbb1b1725_11 e :=
  gap_iff check_aa2dbb1b1725_11 e
example : tests check_aa2dbb1b1725_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《郑州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193094e14ee1fe7
原文节选
第五条（节选）　具体办法由市人民政府制定。
制定编制主体
-/
def check_ab3eb89e0c19_5 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, false⟩
theorem rule_ab3eb89e0c19_5 (e : Evidence) :
    review check_ab3eb89e0c19_5 e = .missing ↔ gap check_ab3eb89e0c19_5 e :=
  gap_iff check_ab3eb89e0c19_5 e
example : tests check_ab3eb89e0c19_5 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《郑州市市区滨河公园建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ae062e75a5
原文节选
第二条（节选）　滨河公园的界限范围，由市人民政府依法确定。
决定审批主体
-/
def check_2e5743afd033_2 : Rule := ⟨"滨河公园的界限范围，", "市人民政府", .decide, "确定", true, false⟩
theorem rule_2e5743afd033_2 (e : Evidence) :
    review check_2e5743afd033_2 e = .missing ↔ gap check_2e5743afd033_2 e :=
  gap_iff check_2e5743afd033_2 e
example : tests check_2e5743afd033_2 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《郑州市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128283edf6b13
原文节选
第十六条（节选）　具体办法由市人民政府另行制定。
制定编制主体
-/
def check_f317c6cba3f7_16 : Rule := ⟨"具体办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_f317c6cba3f7_16 (e : Evidence) :
    review check_f317c6cba3f7_16 e = .missing ↔ gap check_f317c6cba3f7_16 e :=
  gap_iff check_f317c6cba3f7_16 e
example : tests check_f317c6cba3f7_16 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《郑州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185815157280ade
原文节选
第二条（节选）　违法建筑的处置办法，由市人民政府另行制定。
制定编制主体
-/
def check_46296775661d_2 : Rule := ⟨"违法建筑的处置办法，", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_46296775661d_2 (e : Evidence) :
    review check_46296775661d_2 e = .missing ↔ gap check_46296775661d_2 e :=
  gap_iff check_46296775661d_2 e
example : tests check_46296775661d_2 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《郑州市教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f13917d6
原文节选
第十二条（节选）　督学由本级人民政府颁发证书，
办理管理主体
-/
def check_e4da6c259e93_12 : Rule := ⟨"督学", "本级人民政府", .administer, "颁发证书", false, false⟩
theorem rule_e4da6c259e93_12 (e : Evidence) :
    review check_e4da6c259e93_12 e = .missing ↔ gap check_e4da6c259e93_12 e :=
  gap_iff check_e4da6c259e93_12 e
example : tests check_e4da6c259e93_12 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《郑州市机动车维修市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f5cb17da
原文节选
第四十条（节选）　机动车辆大修、发动机总成修理、二级维护和尾气专项治理后，检测不合格交付使用的，由市、县（市）、上街区机动车维修管理机构责令改正，
责令改正主体
-/
def check_cb80a7714523_40 : Rule := ⟨"机动车辆大修、发动机总成修理、二级维护和尾气专项治理后，检测不合格交付使用的，", "市、县（市）、上街区机动车维修管理机构", .orderCorrection, "责令改正", false, false⟩
theorem rule_cb80a7714523_40 (e : Evidence) :
    review check_cb80a7714523_40 e = .missing ↔ gap check_cb80a7714523_40 e :=
  gap_iff check_cb80a7714523_40 e
example : tests check_cb80a7714523_40 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《郑州市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81af99581696
原文节选
第二十四条（节选）　合法建造的坟墓的迁移费用由用地单位承担。
办理管理主体
-/
def check_4793a41b5594_24 : Rule := ⟨"合法建造的坟墓的迁移费用", "用地单位", .administer, "承担", false, false⟩
theorem rule_4793a41b5594_24 (e : Evidence) :
    review check_4793a41b5594_24 e = .missing ↔ gap check_4793a41b5594_24 e :=
  gap_iff check_4793a41b5594_24 e
example : tests check_4793a41b5594_24 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《郑州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb1a958a149a5
原文节选
第二十五条（节选）　发生较大火灾事故的，由市人民政府负责组织调查处理；
办理管理主体
-/
def check_7c90de807578_25 : Rule := ⟨"发生较大火灾事故的，", "市人民政府", .administer, "负责组织调查处理", false, false⟩
theorem rule_7c90de807578_25 (e : Evidence) :
    review check_7c90de807578_25 e = .missing ↔ gap check_7c90de807578_25 e :=
  gap_iff check_7c90de807578_25 e
example : tests check_7c90de807578_25 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《郑州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193095199f12019
原文节选
第八条（节选）　改动燃气设施所发生的费用由建设单位承担。
办理管理主体
-/
def check_c436ee3d9097_8 : Rule := ⟨"改动燃气设施所发生的费用", "建设单位", .administer, "承担", false, false⟩
theorem rule_c436ee3d9097_8 (e : Evidence) :
    review check_c436ee3d9097_8 e = .missing ↔ gap check_c436ee3d9097_8 e :=
  gap_iff check_c436ee3d9097_8 e
example : tests check_c436ee3d9097_8 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《郑州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193095199f12019
原文节选
第三十三条（节选）　阀门和阀门之前的管道及设施由燃气企业负责维护管理，
办理管理主体
-/
def check_c436ee3d9097_33 : Rule := ⟨"阀门和阀门之前的管道及设施", "燃气企业", .administer, "负责维护管理", false, false⟩
theorem rule_c436ee3d9097_33 (e : Evidence) :
    review check_c436ee3d9097_33 e = .missing ↔ gap check_c436ee3d9097_33 e :=
  gap_iff check_c436ee3d9097_33 e
example : tests check_c436ee3d9097_33 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《郑州市生态林管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ad234f759b
原文节选
第十条（节选）　生态林建设用地用途需要调整的，由市、县（市）、区人民政府依法办理土地变更登记手续。
办理管理主体
-/
def check_ffd240a1b87f_10 : Rule := ⟨"生态林建设用地用途需要调整的，", "市、县（市）、区人民政府", .administer, "办理土地变更登记手续", true, false⟩
theorem rule_ffd240a1b87f_10 (e : Evidence) :
    review check_ffd240a1b87f_10 e = .missing ↔ gap check_ffd240a1b87f_10 e :=
  gap_iff check_ffd240a1b87f_10 e
example : tests check_ffd240a1b87f_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《郑州市生态林管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ad234f759b
原文节选
第十一条（节选）　协商不成的，由村民委员会协调解决。
组织实施主体
-/
def check_ffd240a1b87f_11 : Rule := ⟨"协商不成的，", "村民委员会", .organize, "协调解决", false, false⟩
theorem rule_ffd240a1b87f_11 (e : Evidence) :
    review check_ffd240a1b87f_11 e = .missing ↔ gap check_ffd240a1b87f_11 e :=
  gap_iff check_ffd240a1b87f_11 e
example : tests check_ffd240a1b87f_11 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《郑州市生态林管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ad234f759b
原文节选
第三十一条（节选）　进行旅游开发、休闲娱乐等经营活动的，由市林业行政主管部门出具审查意见后报市人民政府批准。
决定审批主体
-/
def check_ffd240a1b87f_31 : Rule := ⟨"进行旅游开发、休闲娱乐等经营活动的，", "市林业行政主管部门出具审查意见后报市人民政府", .decide, "批准", false, false⟩
theorem rule_ffd240a1b87f_31 (e : Evidence) :
    review check_ffd240a1b87f_31 e = .missing ↔ gap check_ffd240a1b87f_31 e :=
  gap_iff check_ffd240a1b87f_31 e
example : tests check_ffd240a1b87f_31 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《郑州市确定土地权属条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284884950791
原文节选
第三条（节选）　具体工作由同级人民政府土地管理部门负责。
办理管理主体
-/
def check_3a24525bf72e_3 : Rule := ⟨"具体工作", "同级人民政府土地管理部门", .administer, "负责", false, false⟩
theorem rule_3a24525bf72e_3 (e : Evidence) :
    review check_3a24525bf72e_3 e = .missing ↔ gap check_3a24525bf72e_3 e :=
  gap_iff check_3a24525bf72e_3 e
example : tests check_3a24525bf72e_3 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《郑州市确定土地权属条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284884950791
原文节选
第四条（节选）　个人之间、个人与单位之间的土地使用权争议，由乡（镇）人民政府或县（市）人民政府处理。
办理管理主体
-/
def check_3a24525bf72e_4 : Rule := ⟨"个人之间、个人与单位之间的土地使用权争议，", "乡（镇）人民政府或县（市）人民政府", .administer, "处理", false, false⟩
theorem rule_3a24525bf72e_4 (e : Evidence) :
    review check_3a24525bf72e_4 e = .missing ↔ gap check_3a24525bf72e_4 e :=
  gap_iff check_3a24525bf72e_4 e
example : tests check_3a24525bf72e_4 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《郑州市确定土地权属条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284884950791
原文节选
第二十三条（节选）　国有土地暂时无法确认土地使用权的，由市、县（市）人民政府统一管理。
办理管理主体
-/
def check_3a24525bf72e_23 : Rule := ⟨"国有土地暂时无法确认土地使用权的，", "市、县（市）人民政府", .administer, "统一管理", false, false⟩
theorem rule_3a24525bf72e_23 (e : Evidence) :
    review check_3a24525bf72e_23 e = .missing ↔ gap check_3a24525bf72e_23 e :=
  gap_iff check_3a24525bf72e_23 e
example : tests check_3a24525bf72e_23 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《郑州市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f86209cf
原文节选
第七条（节选）　对科技捐赠数额较大的组织和个人，由市、县（市）、区人民政府颁发荣誉证书或授予荣誉称号。
办理管理主体
-/
def check_f1bcee1d83e9_7 : Rule := ⟨"对科技捐赠数额较大的组织和个人，", "市、县（市）、区人民政府", .administer, "颁发荣誉证书或授予荣誉称号", false, false⟩
theorem rule_f1bcee1d83e9_7 (e : Evidence) :
    review check_f1bcee1d83e9_7 e = .missing ↔ gap check_f1bcee1d83e9_7 e :=
  gap_iff check_f1bcee1d83e9_7 e
example : tests check_f1bcee1d83e9_7 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《郑州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851aade1165
原文节选
第四条（节选）　科普工作联席会议由科学技术行政主管部门负责召集。
办理管理主体
-/
def check_0ed205d25778_4 : Rule := ⟨"科普工作联席会议", "科学技术行政主管部门", .administer, "负责召集", false, false⟩
theorem rule_0ed205d25778_4 (e : Evidence) :
    review check_0ed205d25778_4 e = .missing ↔ gap check_0ed205d25778_4 e :=
  gap_iff check_0ed205d25778_4 e
example : tests check_0ed205d25778_4 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《郑州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c386b6dd0222
原文节选
第八条（节选）　年度用水计划由市、县（市、区）水行政主管部门组织实施。
组织实施主体
-/
def check_93431f97273a_8 : Rule := ⟨"年度用水计划", "市、县（市、区）水行政主管部门", .organize, "组织实施", false, false⟩
theorem rule_93431f97273a_8 (e : Evidence) :
    review check_93431f97273a_8 e = .missing ↔ gap check_93431f97273a_8 e :=
  gap_iff check_93431f97273a_8 e
example : tests check_93431f97273a_8 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《郑州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c386b6dd0222
原文节选
第十九条（节选）　计划用水单位的加价水费由节约用水管理机构负责征收。
办理管理主体
-/
def check_93431f97273a_19 : Rule := ⟨"计划用水单位的加价水费", "节约用水管理机构", .administer, "负责征收", false, false⟩
theorem rule_93431f97273a_19 (e : Evidence) :
    review check_93431f97273a_19 e = .missing ↔ gap check_93431f97273a_19 e :=
  gap_iff check_93431f97273a_19 e
example : tests check_93431f97273a_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《郑州市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080adbd032002
原文节选
第二十八条（节选）　具体管理办法由市人民政府另行制定。
制定编制主体
-/
def check_630ed554cab9_28 : Rule := ⟨"具体管理办法", "市人民政府", .prepare, "制定", false, true⟩
theorem rule_630ed554cab9_28 (e : Evidence) :
    review check_630ed554cab9_28 e = .missing ↔ gap check_630ed554cab9_28 e :=
  gap_iff check_630ed554cab9_28 e
example : tests check_630ed554cab9_28 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《郑州市郑韩故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c4416dd603d4
原文节选
第二十六条（节选）　郑韩故城遗址的修缮、养护依法由具备相应资质的单位承担，
办理管理主体
-/
def check_bfe2488d6c84_26 : Rule := ⟨"郑韩故城遗址的修缮、养护依法", "具备相应资质的单位", .administer, "承担", false, false⟩
theorem rule_bfe2488d6c84_26 (e : Evidence) :
    review check_bfe2488d6c84_26 e = .missing ↔ gap check_bfe2488d6c84_26 e :=
  gap_iff check_bfe2488d6c84_26 e
example : tests check_bfe2488d6c84_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《郑州市郑韩故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c4416dd603d4
原文节选
第三十条（节选）　郑韩故城考古遗址公园规划区域内现有的与文物保护无关的建筑物、构筑物，由新郑市人民政府依法组织征收；
组织实施主体
-/
def check_bfe2488d6c84_30 : Rule := ⟨"郑韩故城考古遗址公园规划区域内现有的与文物保护无关的建筑物、构筑物，", "新郑市人民政府", .organize, "组织征收", true, false⟩
theorem rule_bfe2488d6c84_30 (e : Evidence) :
    review check_bfe2488d6c84_30 e = .missing ↔ gap check_bfe2488d6c84_30 e :=
  gap_iff check_bfe2488d6c84_30 e
example : tests check_bfe2488d6c84_30 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

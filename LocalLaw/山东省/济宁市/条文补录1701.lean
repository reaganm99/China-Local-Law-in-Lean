import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《济宁市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132
原文节选
第十二条（节选）　市、县（市、区）人民政府有关部门应当加强招标投标和政府采购监管，
加强工作
-/
def check_51c0390a6eaf_12 : Rule := ⟨"市、县（市、区）人民政府有关部门", .strengthen, "招标投标和政府采购监管"⟩
theorem rule_51c0390a6eaf_12 (e : Evidence) :
    review check_51c0390a6eaf_12 e = .missing ↔ gap check_51c0390a6eaf_12 e :=
  gap_iff check_51c0390a6eaf_12 e
example : tests check_51c0390a6eaf_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济宁市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132
原文节选
第三十条（节选）　市、县（市、区）人民政府应当加强政务服务平台一体化建设，
加强工作
-/
def check_51c0390a6eaf_30 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "政务服务平台一体化建设"⟩
theorem rule_51c0390a6eaf_30 (e : Evidence) :
    review check_51c0390a6eaf_30 e = .missing ↔ gap check_51c0390a6eaf_30 e :=
  gap_iff check_51c0390a6eaf_30 e
example : tests check_51c0390a6eaf_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济宁市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132
原文节选
第三十九条（节选）　市、县（市、区）人民政府及其有关部门应当实施信用风险分类管理，
实施事项
-/
def check_51c0390a6eaf_39 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .implement, "信用风险分类管理"⟩
theorem rule_51c0390a6eaf_39 (e : Evidence) :
    review check_51c0390a6eaf_39 e = .missing ↔ gap check_51c0390a6eaf_39 e :=
  gap_iff check_51c0390a6eaf_39 e
example : tests check_51c0390a6eaf_39 =
    [.met, .missing, .missing, .missing, .met, .met, .outside, .pending] := by rfl

/- 《济宁市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186a11c2a525132
原文节选
第五十条（节选）　市、县（市、区）人民政府及其有关部门应当加强儒家文化、运河文化等优秀传统文化的保护和利用，
加强工作
-/
def check_51c0390a6eaf_50 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "儒家文化、运河文化等优秀传统文化的保护和利用"⟩
theorem rule_51c0390a6eaf_50 (e : Evidence) :
    review check_51c0390a6eaf_50 e = .missing ↔ gap check_51c0390a6eaf_50 e :=
  gap_iff check_51c0390a6eaf_50 e
example : tests check_51c0390a6eaf_50 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济宁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24c82ee73ebb
原文节选
第二十条（节选）　乡镇人民政府、村民委员会应当组织开展村庄公共区域、乡村旅游景区周边及其道路沿线清洁治理和公益卫生活动，
组织开展活动
-/
def check_83908b107ac3_20 : Rule := ⟨"乡镇人民政府、村民委员会", .organizeConduct, "村庄公共区域、乡村旅游景区周边及其道路沿线清洁治理和公益卫生活动"⟩
theorem rule_83908b107ac3_20 (e : Evidence) :
    review check_83908b107ac3_20 e = .missing ↔ gap check_83908b107ac3_20 e :=
  gap_iff check_83908b107ac3_20 e
example : tests check_83908b107ac3_20 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《济宁市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24c82ee73ebb
原文节选
第三十二条（节选）　县（市、区）人民政府应当加强农村户用卫生厕所改造工作，
加强工作
-/
def check_83908b107ac3_32 : Rule := ⟨"县（市、区）人民政府", .strengthen, "农村户用卫生厕所改造工作"⟩
theorem rule_83908b107ac3_32 (e : Evidence) :
    review check_83908b107ac3_32 e = .missing ↔ gap check_83908b107ac3_32 e :=
  gap_iff check_83908b107ac3_32 e
example : tests check_83908b107ac3_32 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对城镇容貌和环境卫生管理工作的领导，
加强工作
-/
def check_4142b0dcd456_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对城镇容貌和环境卫生管理工作的领导"⟩
theorem rule_4142b0dcd456_4 (e : Evidence) :
    review check_4142b0dcd456_4 e = .missing ↔ gap check_4142b0dcd456_4 e :=
  gap_iff check_4142b0dcd456_4 e
example : tests check_4142b0dcd456_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文节选
第七条（节选）　市、县（市、区）自然资源和规划、城市管理、住房城乡建设、市场监管、商务等部门应当组织编制户外广告设施、景观照明设施、停车场设施以及农贸市场、餐厨垃圾处理场、建筑垃圾消纳场、公共厕所等设施的城镇容貌和环境卫生专项规划，
组织活动
-/
def check_4142b0dcd456_7 : Rule := ⟨"市、县（市、区）自然资源和规划、城市管理、住房城乡建设、市场监管、商务等部门", .organize, "编制户外广告设施、景观照明设施、停车场设施以及农贸市场、餐厨垃圾处理场、建筑垃圾消纳场、公共厕所等设施的城镇容貌和环境卫生专项规划"⟩
theorem rule_4142b0dcd456_7 (e : Evidence) :
    review check_4142b0dcd456_7 e = .missing ↔ gap check_4142b0dcd456_7 e :=
  gap_iff check_4142b0dcd456_7 e
example : tests check_4142b0dcd456_7 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《济宁市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023eac926687f
原文节选
第十三条（节选）　市、大运河沿线县（区）生态环境、交通运输、城市管理、城乡水务等主管部门应当加强大运河文化遗产环境综合治理，
加强工作
-/
def check_1f90e138c4ab_13 : Rule := ⟨"市、大运河沿线县（区）生态环境、交通运输、城市管理、城乡水务等主管部门", .strengthen, "大运河文化遗产环境综合治理"⟩
theorem rule_1f90e138c4ab_13 (e : Evidence) :
    review check_1f90e138c4ab_13 e = .missing ↔ gap check_1f90e138c4ab_13 e :=
  gap_iff check_1f90e138c4ab_13 e
example : tests check_1f90e138c4ab_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济宁市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023eac926687f
原文节选
第二十条（节选）　市、大运河沿线县（区）人民政府及其有关部门应当组织开展大运河文化遗产研究活动，
组织开展活动
-/
def check_1f90e138c4ab_20 : Rule := ⟨"市、大运河沿线县（区）人民政府及其有关部门", .organizeConduct, "大运河文化遗产研究活动"⟩
theorem rule_1f90e138c4ab_20 (e : Evidence) :
    review check_1f90e138c4ab_20 e = .missing ↔ gap check_1f90e138c4ab_20 e :=
  gap_iff check_1f90e138c4ab_20 e
example : tests check_1f90e138c4ab_20 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《济宁市大运河文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023eac926687f
原文节选
第二十四条（节选）　市、大运河沿线县（区）人民政府及其有关部门应当加强大运河文化遗产保护的宣传教育，
加强工作
-/
def check_1f90e138c4ab_24 : Rule := ⟨"市、大运河沿线县（区）人民政府及其有关部门", .strengthen, "大运河文化遗产保护的宣传教育"⟩
theorem rule_1f90e138c4ab_24 (e : Evidence) :
    review check_1f90e138c4ab_24 e = .missing ↔ gap check_1f90e138c4ab_24 e :=
  gap_iff check_1f90e138c4ab_24 e
example : tests check_1f90e138c4ab_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd75ab47c1996
原文节选
第三十八条（节选）　公安、交通运输等部门应当加强文明交通宣传教育，
加强工作
-/
def check_cc49fe915bac_38 : Rule := ⟨"公安、交通运输等部门", .strengthen, "文明交通宣传教育"⟩
theorem rule_cc49fe915bac_38 (e : Evidence) :
    review check_cc49fe915bac_38 e = .missing ↔ gap check_cc49fe915bac_38 e :=
  gap_iff check_cc49fe915bac_38 e
example : tests check_cc49fe915bac_38 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cd75ab47c1996
原文节选
第四十四条（节选）　卫生健康部门应当加强公共场所控制吸烟宣传教育，
加强工作
-/
def check_cc49fe915bac_44 : Rule := ⟨"卫生健康部门", .strengthen, "公共场所控制吸烟宣传教育"⟩
theorem rule_cc49fe915bac_44 (e : Evidence) :
    review check_cc49fe915bac_44 e = .missing ↔ gap check_cc49fe915bac_44 e :=
  gap_iff check_cc49fe915bac_44 e
example : tests check_cc49fe915bac_44 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济宁市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ef83de5f67
原文节选
第十条（节选）　市、县（市、区）人民政府及其相关部门应当加强孔庙孔林和孔府、大运河（济宁段）等世界文化遗产的监督管理，
加强工作
-/
def check_7ab21dc29727_10 : Rule := ⟨"市、县（市、区）人民政府及其相关部门", .strengthen, "孔庙孔林和孔府、大运河（济宁段）等世界文化遗产的监督管理"⟩
theorem rule_7ab21dc29727_10 (e : Evidence) :
    review check_7ab21dc29727_10 e = .missing ↔ gap check_7ab21dc29727_10 e :=
  gap_iff check_7ab21dc29727_10 e
example : tests check_7ab21dc29727_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济宁市文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023ef83de5f67
原文节选
第二十三条（节选）　市、县（市、区）人民政府及其文物行政部门应当加强对文物价值的挖掘阐释，
加强工作
-/
def check_7ab21dc29727_23 : Rule := ⟨"市、县（市、区）人民政府及其文物行政部门", .strengthen, "对文物价值的挖掘阐释"⟩
theorem rule_7ab21dc29727_23 (e : Evidence) :
    review check_7ab21dc29727_23 e = .missing ↔ gap check_7ab21dc29727_23 e :=
  gap_iff check_7ab21dc29727_23 e
example : tests check_7ab21dc29727_23 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《济宁市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023e561335f3a
原文节选
第二十七条（节选）　市、县（市、区）人民政府应当开展河湖、水库、沟渠、坑塘等水体及其堤岸、绿化带的保洁，
开展活动
-/
def check_037a28b8c8f0_27 : Rule := ⟨"市、县（市、区）人民政府", .conduct, "河湖、水库、沟渠、坑塘等水体及其堤岸、绿化带的保洁"⟩
theorem rule_037a28b8c8f0_27 (e : Evidence) :
    review check_037a28b8c8f0_27 e = .missing ↔ gap check_037a28b8c8f0_27 e :=
  gap_iff check_037a28b8c8f0_27 e
example : tests check_037a28b8c8f0_27 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《济宁市泗河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a023e67fca6854
原文节选
第十五条（节选）　沿河县（市、区）人民政府应当组织编制规划控制区控制性详细规划，
组织活动
-/
def check_e4bb4907277a_15 : Rule := ⟨"沿河县（市、区）人民政府", .organize, "编制规划控制区控制性详细规划"⟩
theorem rule_e4bb4907277a_15 (e : Evidence) :
    review check_e4bb4907277a_15 e = .missing ↔ gap check_e4bb4907277a_15 e :=
  gap_iff check_e4bb4907277a_15 e
example : tests check_e4bb4907277a_15 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement

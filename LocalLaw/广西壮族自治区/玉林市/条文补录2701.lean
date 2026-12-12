import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《玉林市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016ade979e2c0f3c
原文节选
第十五条（节选）　传统村落保护发展规划应当与土地利用总体规划、城乡建设规划和村庄规划相衔接。
衔接关系核对
-/
def check_654e8fc2e62e_15 : Rule := ⟨"传统村落保护发展规划", .relation, "与", "土地利用总体规划、城乡建设规划和村庄规划", "相衔接"⟩
theorem rule_654e8fc2e62e_15 (e : Evidence) :
    review check_654e8fc2e62e_15 e = .met ↔ fulfilled check_654e8fc2e62e_15 e :=
  met_iff check_654e8fc2e62e_15 e
example : tests check_654e8fc2e62e_15 =
    [.pending, .pending, .pending, .met, .met, .met, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《玉林市北流河流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b088a10fc6b3e
原文节选
第八条（节选）　北流河流域水资源保护与利用，应当根据流域综合规划，优先满足城乡居民生活用水，
遵照依据核对
-/
def check_2494185dbe1c_8 : Rule := ⟨"北流河流域水资源保护与利用，", .source, "根据", "流域综合规划", "优先满足城乡居民生活用水"⟩
theorem rule_2494185dbe1c_8 (e : Evidence) :
    review check_2494185dbe1c_8 e = .met ↔ fulfilled check_2494185dbe1c_8 e :=
  met_iff check_2494185dbe1c_8 e
example : tests check_2494185dbe1c_8 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《玉林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb52d32aeb
原文节选
第三十七条（节选）　从事车辆清洗、维修等经营活动的单位和个人，应当采取措施防止废水、废油等液态污染物外流，
明示途径核对
-/
def check_cd9587d1fa35_37 : Rule := ⟨"从事车辆清洗、维修等经营活动的单位和个人，", .means, "采取", "措施", "防止废水、废油等液态污染物外流"⟩
theorem rule_cd9587d1fa35_37 (e : Evidence) :
    review check_cd9587d1fa35_37 e = .met ↔ fulfilled check_cd9587d1fa35_37 e :=
  met_iff check_cd9587d1fa35_37 e
example : tests check_cd9587d1fa35_37 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《玉林市文化和旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efe33500e430d
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当结合交通运输发展规划，加强交通枢纽、重要节点与主要文化和旅游景区之间的公共交通线路和导航标识建设，
结合情形核对
-/
def check_7fd1e2458ee1_28 : Rule := ⟨"市、县（市、区）人民政府", .circumstance, "结合", "交通运输发展规划", "加强交通枢纽、重要节点与主要文化和旅游景区之间的公共交通线路和导航标识建设"⟩
theorem rule_7fd1e2458ee1_28 (e : Evidence) :
    review check_7fd1e2458ee1_28 e = .met ↔ fulfilled check_7fd1e2458ee1_28 e :=
  met_iff check_7fd1e2458ee1_28 e
example : tests check_7fd1e2458ee1_28 =
    [.pending, .pending, .met, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《玉林市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198cb0d12de556f
原文节选
第七条（节选）　地方立法应当根据本市的具体情况和实际需要，适应经济社会发展和全面深化改革的要求，
遵照依据核对
-/
def check_ff8c0b74d175_7 : Rule := ⟨"地方立法", .source, "根据", "本市的具体情况和实际需要", "适应经济社会发展和全面深化改革的要求"⟩
theorem rule_ff8c0b74d175_7 (e : Evidence) :
    review check_ff8c0b74d175_7 e = .met ↔ fulfilled check_ff8c0b74d175_7 e :=
  met_iff check_ff8c0b74d175_7 e
example : tests check_ff8c0b74d175_7 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《玉林市绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c4852649d68f1
原文节选
第四条（节选）　绩效管理工作机构应当根据考评内容，确定相关业务主管部门为绩效管理考评单位。
遵照依据核对
-/
def check_9e157b928472_4 : Rule := ⟨"绩效管理工作机构", .source, "根据", "考评内容", "确定相关业务主管部门为绩效管理考评单位"⟩
theorem rule_9e157b928472_4 (e : Evidence) :
    review check_9e157b928472_4 e = .met ↔ fulfilled check_9e157b928472_4 e :=
  met_iff check_9e157b928472_4 e
example : tests check_9e157b928472_4 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《玉林市绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c4852649d68f1
原文节选
第九条（节选）　年度绩效目标应当按照项目化分解和量化计算等方式设置，
遵照依据核对
-/
def check_9e157b928472_9 : Rule := ⟨"年度绩效目标", .source, "按照", "项目化分解和量化计算等方式", "设置"⟩
theorem rule_9e157b928472_9 (e : Evidence) :
    review check_9e157b928472_9 e = .met ↔ fulfilled check_9e157b928472_9 e :=
  met_iff check_9e157b928472_9 e
example : tests check_9e157b928472_9 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

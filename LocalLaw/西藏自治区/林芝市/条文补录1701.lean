import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《林芝市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193c8dbd88c774c
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对本行政区域内出租房安全管理工作的领导，
加强工作
-/
def check_f4fe4f2bf951_4 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "对本行政区域内出租房安全管理工作的领导"⟩
theorem rule_f4fe4f2bf951_4 (e : Evidence) :
    review check_f4fe4f2bf951_4 e = .missing ↔ gap check_f4fe4f2bf951_4 e :=
  gap_iff check_f4fe4f2bf951_4 e
example : tests check_f4fe4f2bf951_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《林芝市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804a72a4a52b03
原文节选
第四十二条（节选）　市、县（区）人民政府应当加强城市执法队伍建设，
加强工作
-/
def check_c6fdfacb15a4_42 : Rule := ⟨"市、县（区）人民政府", .strengthen, "城市执法队伍建设"⟩
theorem rule_c6fdfacb15a4_42 (e : Evidence) :
    review check_c6fdfacb15a4_42 e = .missing ↔ gap check_c6fdfacb15a4_42 e :=
  gap_iff check_c6fdfacb15a4_42 e
example : tests check_c6fdfacb15a4_42 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《林芝市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8502a6a53258
原文节选
第三十条（节选）　市、县（市、区）人民政府应当加强红色文化资源的宣传推广，
加强工作
-/
def check_baf2b0814e43_30 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "红色文化资源的宣传推广"⟩
theorem rule_baf2b0814e43_30 (e : Evidence) :
    review check_baf2b0814e43_30 e = .missing ↔ gap check_baf2b0814e43_30 e :=
  gap_iff check_baf2b0814e43_30 e
example : tests check_baf2b0814e43_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《林芝市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187883acea503ea
原文节选
第四条（节选）　市、雅鲁藏布江流域县（区）人民政府应当加强对雅鲁藏布江生态和生物多样性保护工作的领导，
加强工作
-/
def check_bca12989c8dc_4 : Rule := ⟨"市、雅鲁藏布江流域县（区）人民政府", .strengthen, "对雅鲁藏布江生态和生物多样性保护工作的领导"⟩
theorem rule_bca12989c8dc_4 (e : Evidence) :
    review check_bca12989c8dc_4 e = .missing ↔ gap check_bca12989c8dc_4 e :=
  gap_iff check_bca12989c8dc_4 e
example : tests check_bca12989c8dc_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《林芝市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187883acea503ea
原文节选
第十五条（节选）　市、雅鲁藏布江流域县（区）人民政府及其有关部门应当加强地下水监测、开采管理和涵养，
加强工作
-/
def check_bca12989c8dc_15 : Rule := ⟨"市、雅鲁藏布江流域县（区）人民政府及其有关部门", .strengthen, "地下水监测、开采管理和涵养"⟩
theorem rule_bca12989c8dc_15 (e : Evidence) :
    review check_bca12989c8dc_15 e = .missing ↔ gap check_bca12989c8dc_15 e :=
  gap_iff check_bca12989c8dc_15 e
example : tests check_bca12989c8dc_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《林芝市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187883acea503ea
原文节选
第十七条（节选）　市、雅鲁藏布江流域县（区）人民政府应当组织生态环境、水行政等有关部门按照饮用水水源地达标建设和保护要求，
组织活动
-/
def check_bca12989c8dc_17 : Rule := ⟨"市、雅鲁藏布江流域县（区）人民政府", .organize, "生态环境、水行政等有关部门按照饮用水水源地达标建设和保护要求"⟩
theorem rule_bca12989c8dc_17 (e : Evidence) :
    review check_bca12989c8dc_17 e = .missing ↔ gap check_bca12989c8dc_17 e :=
  gap_iff check_bca12989c8dc_17 e
example : tests check_bca12989c8dc_17 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《林芝市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187883acea503ea
原文节选
第二十条（节选）　市、雅鲁藏布江流域县（区）人民政府及其有关部门应当加强水域岸线管理保护，
加强工作
-/
def check_bca12989c8dc_20 : Rule := ⟨"市、雅鲁藏布江流域县（区）人民政府及其有关部门", .strengthen, "水域岸线管理保护"⟩
theorem rule_bca12989c8dc_20 (e : Evidence) :
    review check_bca12989c8dc_20 e = .missing ↔ gap check_bca12989c8dc_20 e :=
  gap_iff check_bca12989c8dc_20 e
example : tests check_bca12989c8dc_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

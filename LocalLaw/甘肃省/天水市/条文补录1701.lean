import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《天水市伏羲文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bef6b7d59695d
原文节选
第五条（节选）　市、县（区）人民政府应当加强对伏羲文化保护传承工作的领导，
加强工作
-/
def check_ca3df2e419b8_5 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对伏羲文化保护传承工作的领导"⟩
theorem rule_ca3df2e419b8_5 (e : Evidence) :
    review check_ca3df2e419b8_5 e = .missing ↔ gap check_ca3df2e419b8_5 e :=
  gap_iff check_ca3df2e419b8_5 e
example : tests check_ca3df2e419b8_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天水市伏羲文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bef6b7d59695d
原文节选
第八条（节选）　市、县（区）人民政府及其相关部门应当加强对伏羲文化的宣传推介，
加强工作
-/
def check_ca3df2e419b8_8 : Rule := ⟨"市、县（区）人民政府及其相关部门", .strengthen, "对伏羲文化的宣传推介"⟩
theorem rule_ca3df2e419b8_8 (e : Evidence) :
    review check_ca3df2e419b8_8 e = .missing ↔ gap check_ca3df2e419b8_8 e :=
  gap_iff check_ca3df2e419b8_8 e
example : tests check_ca3df2e419b8_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天水市伏羲文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bef6b7d59695d
原文节选
第三十条（节选）　市、县（区）人民政府及其相关部门应当加强伏羲祭典活动的保障，
加强工作
-/
def check_ca3df2e419b8_30 : Rule := ⟨"市、县（区）人民政府及其相关部门", .strengthen, "伏羲祭典活动的保障"⟩
theorem rule_ca3df2e419b8_30 (e : Evidence) :
    review check_ca3df2e419b8_30 e = .missing ↔ gap check_ca3df2e419b8_30 e :=
  gap_iff check_ca3df2e419b8_30 e
example : tests check_ca3df2e419b8_30 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天水市城区引洮供水工程设施保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d64578492e83
原文节选
第七条（节选）　市、工程沿线县区水行政主管部门、乡镇人民政府和工程运营单位应当组织开展城区引洮供水工程设施保护相关法律法规宣传，
组织开展活动
-/
def check_404384988d46_7 : Rule := ⟨"市、工程沿线县区水行政主管部门、乡镇人民政府和工程运营单位", .organizeConduct, "城区引洮供水工程设施保护相关法律法规宣传"⟩
theorem rule_404384988d46_7 (e : Evidence) :
    review check_404384988d46_7 e = .missing ↔ gap check_404384988d46_7 e :=
  gap_iff check_404384988d46_7 e
example : tests check_404384988d46_7 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《天水市大地湾遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b5a449edd2d51
原文节选
第三十一条（节选）　市人民政府、秦安县人民政府应当加强考古研究、保护修复、陈列展览、文化创意等专业人才的培养和引进。
加强工作
-/
def check_a1631e0166f2_31 : Rule := ⟨"市人民政府、秦安县人民政府", .strengthen, "考古研究、保护修复、陈列展览、文化创意等专业人才的培养和引进"⟩
theorem rule_a1631e0166f2_31 (e : Evidence) :
    review check_a1631e0166f2_31 e = .missing ↔ gap check_a1631e0166f2_31 e :=
  gap_iff check_a1631e0166f2_31 e
example : tests check_a1631e0166f2_31 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文节选
第十二条（节选）　市、县（区）人民政府及其有关部门应当加强渭河流域生态保护和高质量发展的宣传教育。
加强工作
-/
def check_0deb042d1e21_12 : Rule := ⟨"市、县（区）人民政府及其有关部门", .strengthen, "渭河流域生态保护和高质量发展的宣传教育"⟩
theorem rule_0deb042d1e21_12 (e : Evidence) :
    review check_0deb042d1e21_12 e = .missing ↔ gap check_0deb042d1e21_12 e :=
  gap_iff check_0deb042d1e21_12 e
example : tests check_0deb042d1e21_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文节选
第二十八条（节选）　市、县（区）人民政府应当组织开展退化农用地生态修复，
组织开展活动
-/
def check_0deb042d1e21_28 : Rule := ⟨"市、县（区）人民政府", .organizeConduct, "退化农用地生态修复"⟩
theorem rule_0deb042d1e21_28 (e : Evidence) :
    review check_0deb042d1e21_28 e = .missing ↔ gap check_0deb042d1e21_28 e :=
  gap_iff check_0deb042d1e21_28 e
example : tests check_0deb042d1e21_28 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《天水市渭河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0667e93c628ad
原文节选
第二十九条（节选）　市、县（区）人民政府应当加强对矿山的监督管理，
加强工作
-/
def check_0deb042d1e21_29 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对矿山的监督管理"⟩
theorem rule_0deb042d1e21_29 (e : Evidence) :
    review check_0deb042d1e21_29 e = .missing ↔ gap check_0deb042d1e21_29 e :=
  gap_iff check_0deb042d1e21_29 e
example : tests check_0deb042d1e21_29 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天水市花牛苹果产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a93495b14f9d
原文节选
第十四条（节选）　市、县（区）人民政府及其有关部门应当加强国内外花牛苹果消费市场研究，
加强工作
-/
def check_355c0388731a_14 : Rule := ⟨"市、县（区）人民政府及其有关部门", .strengthen, "国内外花牛苹果消费市场研究"⟩
theorem rule_355c0388731a_14 (e : Evidence) :
    review check_355c0388731a_14 e = .missing ↔ gap check_355c0388731a_14 e :=
  gap_iff check_355c0388731a_14 e
example : tests check_355c0388731a_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天水市花牛苹果产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a93495b14f9d
原文节选
第十六条（节选）　市、县（区）人民政府及其有关部门应当加强花牛苹果和精深加工产品的品牌建设与保护。
加强工作
-/
def check_355c0388731a_16 : Rule := ⟨"市、县（区）人民政府及其有关部门", .strengthen, "花牛苹果和精深加工产品的品牌建设与保护"⟩
theorem rule_355c0388731a_16 (e : Evidence) :
    review check_355c0388731a_16 e = .missing ↔ gap check_355c0388731a_16 e :=
  gap_iff check_355c0388731a_16 e
example : tests check_355c0388731a_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天水市花牛苹果产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a93495b14f9d
原文节选
第十七条（节选）　市、县（区）人民政府农业农村、市场监管等部门应当加强花牛苹果品牌保护，
加强工作
-/
def check_355c0388731a_17 : Rule := ⟨"市、县（区）人民政府农业农村、市场监管等部门", .strengthen, "花牛苹果品牌保护"⟩
theorem rule_355c0388731a_17 (e : Evidence) :
    review check_355c0388731a_17 e = .missing ↔ gap check_355c0388731a_17 e :=
  gap_iff check_355c0388731a_17 e
example : tests check_355c0388731a_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《天水市花牛苹果产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1a93495b14f9d
原文节选
第二十条（节选）　市、县（区）人民政府应当加强花牛苹果产业人才队伍建设，
加强工作
-/
def check_355c0388731a_20 : Rule := ⟨"市、县（区）人民政府", .strengthen, "花牛苹果产业人才队伍建设"⟩
theorem rule_355c0388731a_20 (e : Evidence) :
    review check_355c0388731a_20 e = .missing ↔ gap check_355c0388731a_20 e :=
  gap_iff check_355c0388731a_20 e
example : tests check_355c0388731a_20 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

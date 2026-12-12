import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《延安市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16145df80043f
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当组织水行政、生态环境、卫生健康、应急管理等部门制定农村供水应急预案，
组织活动
-/
def check_0f646405c291_21 : Rule := ⟨"市、县（市、区）人民政府", .organize, "水行政、生态环境、卫生健康、应急管理等部门制定农村供水应急预案"⟩
theorem rule_0f646405c291_21 (e : Evidence) :
    review check_0f646405c291_21 e = .missing ↔ gap check_0f646405c291_21 e :=
  gap_iff check_0f646405c291_21 e
example : tests check_0f646405c291_21 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《延安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd670eb9138db
原文节选
第三十五条（节选）　市、县（市、区）人民政府应当加强城市步行和自行车交通设施建设，
加强工作
-/
def check_9baf11b4df71_35 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "城市步行和自行车交通设施建设"⟩
theorem rule_9baf11b4df71_35 (e : Evidence) :
    review check_9baf11b4df71_35 e = .missing ↔ gap check_9baf11b4df71_35 e :=
  gap_iff check_9baf11b4df71_35 e
example : tests check_9baf11b4df71_35 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《延安市宝塔山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac790ef4cb0
原文节选
第七条（节选）　市人民政府、宝塔区人民政府应当组织文物、自然资源、生态环境、公安、城市管理等部门建立宝塔山保护执法联动机制，
组织活动
-/
def check_f598022aefb8_7 : Rule := ⟨"市人民政府、宝塔区人民政府", .organize, "文物、自然资源、生态环境、公安、城市管理等部门建立宝塔山保护执法联动机制"⟩
theorem rule_f598022aefb8_7 (e : Evidence) :
    review check_f598022aefb8_7 e = .missing ↔ gap check_f598022aefb8_7 e :=
  gap_iff check_f598022aefb8_7 e
example : tests check_f598022aefb8_7 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《延安市宝塔山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac790ef4cb0
原文节选
第十四条（节选）　市自然资源、生态环境、住房和城乡建设、城市管理等部门及宝塔区人民政府应当加强对宝塔保护区和环境风貌控制区内的建设活动及建筑物、构筑物风貌的监督管理。
加强工作
-/
def check_f598022aefb8_14 : Rule := ⟨"市自然资源、生态环境、住房和城乡建设、城市管理等部门及宝塔区人民政府", .strengthen, "对宝塔保护区和环境风貌控制区内的建设活动及建筑物、构筑物风貌的监督管理"⟩
theorem rule_f598022aefb8_14 (e : Evidence) :
    review check_f598022aefb8_14 e = .missing ↔ gap check_f598022aefb8_14 e :=
  gap_iff check_f598022aefb8_14 e
example : tests check_f598022aefb8_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《延安市苹果产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b21497aa361c1
原文节选
第二十二条（节选）　市、县（市、区）人民政府应当加强国内外苹果消费市场研究，
加强工作
-/
def check_3cef652fa6bf_22 : Rule := ⟨"市、县（市、区）人民政府", .strengthen, "国内外苹果消费市场研究"⟩
theorem rule_3cef652fa6bf_22 (e : Evidence) :
    review check_3cef652fa6bf_22 e = .missing ↔ gap check_3cef652fa6bf_22 e :=
  gap_iff check_3cef652fa6bf_22 e
example : tests check_3cef652fa6bf_22 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《延安市苹果产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b21497aa361c1
原文节选
第二十四条（节选）　市、县（市、区）人民政府及其有关部门应当加强苹果精深加工业及其关联产业，
加强工作
-/
def check_3cef652fa6bf_24 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "苹果精深加工业及其关联产业"⟩
theorem rule_3cef652fa6bf_24 (e : Evidence) :
    review check_3cef652fa6bf_24 e = .missing ↔ gap check_3cef652fa6bf_24 e :=
  gap_iff check_3cef652fa6bf_24 e
example : tests check_3cef652fa6bf_24 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《延安市苹果产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b21497aa361c1
原文节选
第二十九条（节选）　市、县（市、区）人民政府及其有关部门应当开展公益宣传和组织参与品牌价值评估、品牌评比等活动，
开展活动
-/
def check_3cef652fa6bf_29 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .conduct, "公益宣传和组织参与品牌价值评估、品牌评比等活动"⟩
theorem rule_3cef652fa6bf_29 (e : Evidence) :
    review check_3cef652fa6bf_29 e = .missing ↔ gap check_3cef652fa6bf_29 e :=
  gap_iff check_3cef652fa6bf_29 e
example : tests check_3cef652fa6bf_29 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《延安市苹果产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b21497aa361c1
原文节选
第三十五条（节选）　市、县（市、区）人民政府及其有关部门应当加强产业科技创新，
加强工作
-/
def check_3cef652fa6bf_35 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "产业科技创新"⟩
theorem rule_3cef652fa6bf_35 (e : Evidence) :
    review check_3cef652fa6bf_35 e = .missing ↔ gap check_3cef652fa6bf_35 e :=
  gap_iff check_3cef652fa6bf_35 e
example : tests check_3cef652fa6bf_35 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《延安市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b214c3866642b
原文节选
第十七条（节选）　市、县（市、区）人民政府及其文化和旅游、教育、人力资源和社会保障等部门应当加强陕北民歌人才队伍建设，
加强工作
-/
def check_b33a8b7e0bf3_17 : Rule := ⟨"市、县（市、区）人民政府及其文化和旅游、教育、人力资源和社会保障等部门", .strengthen, "陕北民歌人才队伍建设"⟩
theorem rule_b33a8b7e0bf3_17 (e : Evidence) :
    review check_b33a8b7e0bf3_17 e = .missing ↔ gap check_b33a8b7e0bf3_17 e :=
  gap_iff check_b33a8b7e0bf3_17 e
example : tests check_b33a8b7e0bf3_17 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《延安市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b214c3866642b
原文节选
第二十一条（节选）　市、县（市、区）人民政府及其文化和旅游主管部门应当加强宣传推广陕北民歌，
加强工作
-/
def check_b33a8b7e0bf3_21 : Rule := ⟨"市、县（市、区）人民政府及其文化和旅游主管部门", .strengthen, "宣传推广陕北民歌"⟩
theorem rule_b33a8b7e0bf3_21 (e : Evidence) :
    review check_b33a8b7e0bf3_21 e = .missing ↔ gap check_b33a8b7e0bf3_21 e :=
  gap_iff check_b33a8b7e0bf3_21 e
example : tests check_b33a8b7e0bf3_21 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《延安市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1613b6fc72161
原文节选
第十八条（节选）　市、魏长城所在地的县人民政府及其文物主管部门应当组织开展历史文化研究和学术交流，
组织开展活动
-/
def check_e7cd2e14b1ae_18 : Rule := ⟨"市、魏长城所在地的县人民政府及其文物主管部门", .organizeConduct, "历史文化研究和学术交流"⟩
theorem rule_e7cd2e14b1ae_18 (e : Evidence) :
    review check_e7cd2e14b1ae_18 e = .missing ↔ gap check_e7cd2e14b1ae_18 e :=
  gap_iff check_e7cd2e14b1ae_18 e
example : tests check_e7cd2e14b1ae_18 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement

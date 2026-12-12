import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《丽水市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01eeb07553c4
原文节选
第四条（节选）　市、县（市、区）人民政府应当将传统村落保护和利用纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_7902e4e621f0_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县（市、区）人民政府", "传统村落保护和利用"⟩
theorem rule_7902e4e621f0_4 (e : Evidence) :
    review check_7902e4e621f0_4 e = .missing ↔ gap check_7902e4e621f0_4 e :=
  gap_iff check_7902e4e621f0_4 e
example : tests check_7902e4e621f0_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《丽水市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01eeb07553c4
原文节选
第九条（节选）　市、县（市、区）住房和城乡建设主管部门应当建立传统村落保护专家评审委员会，
建立或设立事项
-/
def check_7902e4e621f0_9 : Rule := ⟨.establish, "市、县（市、区）住房和城乡建设主管部门", "传统村落保护专家评审委员会"⟩
theorem rule_7902e4e621f0_9 (e : Evidence) :
    review check_7902e4e621f0_9 e = .missing ↔ gap check_7902e4e621f0_9 e :=
  gap_iff check_7902e4e621f0_9 e
example : tests check_7902e4e621f0_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《丽水市促进人才科技融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bd0e6576e333e
原文节选
第十九条（节选）　市、县（市、区）人民政府应当建立和完善技能人才培养、引进、使用、评价、激励、保障等机制；
建立与健全事项
-/
def check_c473d4a755b9_19 : Rule := ⟨.both, "市、县（市、区）人民政府", "技能人才培养、引进、使用、评价、激励、保障等机制"⟩
theorem rule_c473d4a755b9_19 (e : Evidence) :
    review check_c473d4a755b9_19 e = .missing ↔ gap check_c473d4a755b9_19 e :=
  gap_iff check_c473d4a755b9_19 e
example : tests check_c473d4a755b9_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《丽水市促进人才科技融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bd0e6576e333e
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当建立科学化、社会化、市场化的人才评价机制，
建立或设立事项
-/
def check_c473d4a755b9_24 : Rule := ⟨.establish, "市、县（市、区）人民政府", "科学化、社会化、市场化的人才评价机制"⟩
theorem rule_c473d4a755b9_24 (e : Evidence) :
    review check_c473d4a755b9_24 e = .missing ↔ gap check_c473d4a755b9_24 e :=
  gap_iff check_c473d4a755b9_24 e
example : tests check_c473d4a755b9_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《丽水市大窑龙泉窑遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a965d552b3a
原文节选
第二十条（节选）　县（市）文物行政主管部门和大窑龙泉窑遗址保护机构，应当建立大窑龙泉窑遗址本体及周边自然环境的监测体系，
建立或设立事项
-/
def check_81adc6cd3826_20 : Rule := ⟨.establish, "县（市）文物行政主管部门和大窑龙泉窑遗址保护机构，", "大窑龙泉窑遗址本体及周边自然环境的监测体系"⟩
theorem rule_81adc6cd3826_20 (e : Evidence) :
    review check_81adc6cd3826_20 e = .missing ↔ gap check_81adc6cd3826_20 e :=
  gap_iff check_81adc6cd3826_20 e
example : tests check_81adc6cd3826_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《丽水市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533baf47e7c73
原文节选
第二十九条（节选）　市、县（市、区）人民政府应当将居家养老服务所需经费列入本级财政预算，
纳入或列入事项
-/
def check_30d928cca349_29 : Rule := ⟨.includeIn "本级财政预算", "市、县（市、区）人民政府", "居家养老服务所需经费"⟩
theorem rule_30d928cca349_29 (e : Evidence) :
    review check_30d928cca349_29 e = .missing ↔ gap check_30d928cca349_29 e :=
  gap_iff check_30d928cca349_29 e
example : tests check_30d928cca349_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《丽水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd743c93087f
原文节选
第十九条（节选）　教育主管部门和各类学校、教育机构应当将文明行为纳入教育内容，
纳入或列入事项
-/
def check_7526da03158f_19 : Rule := ⟨.includeIn "教育内容", "教育主管部门和各类学校、教育机构", "文明行为"⟩
theorem rule_7526da03158f_19 (e : Evidence) :
    review check_7526da03158f_19 e = .missing ↔ gap check_7526da03158f_19 e :=
  gap_iff check_7526da03158f_19 e
example : tests check_7526da03158f_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《丽水市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd743c93087f
原文节选
第二十三条（节选）　市、县（市、区）人民政府应当建立、健全文明行为奖励、优待保障制度，
建立与健全事项
-/
def check_7526da03158f_23 : Rule := ⟨.both, "市、县（市、区）人民政府", "文明行为奖励、优待保障制度"⟩
theorem rule_7526da03158f_23 (e : Evidence) :
    review check_7526da03158f_23 e = .missing ↔ gap check_7526da03158f_23 e :=
  gap_iff check_7526da03158f_23 e
example : tests check_7526da03158f_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《丽水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85
原文节选
第四条（节选）　市、县（市、区）人民政府应当将物业管理纳入现代服务业发展规划、社区治理体系，
纳入或列入事项
-/
def check_515ba591fc22_4 : Rule := ⟨.includeIn "现代服务业发展规划、社区治理体系", "市、县（市、区）人民政府", "物业管理"⟩
theorem rule_515ba591fc22_4 (e : Evidence) :
    review check_515ba591fc22_4 e = .missing ↔ gap check_515ba591fc22_4 e :=
  gap_iff check_515ba591fc22_4 e
example : tests check_515ba591fc22_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《丽水市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdaba5b804c14
原文节选
第二十五条（节选）　市、县（市、区）人民政府应当将电梯应急救援纳入当地应急救援体系，
纳入或列入事项
-/
def check_3a127ea42977_25 : Rule := ⟨.includeIn "当地应急救援体系", "市、县（市、区）人民政府", "电梯应急救援"⟩
theorem rule_3a127ea42977_25 (e : Evidence) :
    review check_3a127ea42977_25 e = .missing ↔ gap check_3a127ea42977_25 e :=
  gap_iff check_3a127ea42977_25 e
example : tests check_3a127ea42977_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《丽水市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe14b4e37f2f
原文节选
第三十一条（节选）　市、县（市、区）人民政府应当将革命遗址利用纳入本行政区域旅游发展规划，
纳入或列入事项
-/
def check_73fbb7c1012e_31 : Rule := ⟨.includeIn "本行政区域旅游发展规划", "市、县（市、区）人民政府", "革命遗址利用"⟩
theorem rule_73fbb7c1012e_31 (e : Evidence) :
    review check_73fbb7c1012e_31 e = .missing ↔ gap check_73fbb7c1012e_31 e :=
  gap_iff check_73fbb7c1012e_31 e
example : tests check_73fbb7c1012e_31 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《丽水市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215bc43292090
原文节选
第四条（节选）　市、县（市、区）人民政府应当建立健全饮用水水源保护联动协调机制，
建立与健全事项
-/
def check_e73df4ca2105_4 : Rule := ⟨.both, "市、县（市、区）人民政府", "饮用水水源保护联动协调机制"⟩
theorem rule_e73df4ca2105_4 (e : Evidence) :
    review check_e73df4ca2105_4 e = .missing ↔ gap check_e73df4ca2105_4 e :=
  gap_iff check_e73df4ca2105_4 e
example : tests check_e73df4ca2105_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

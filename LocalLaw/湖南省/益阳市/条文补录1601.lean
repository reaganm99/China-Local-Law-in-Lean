import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《益阳市农村村民住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d30fbbda2174d
原文节选
第二十六条（节选）　县（市、区）人民政府农业农村、自然资源和规划、住房和城乡建设等部门及乡镇人民政府应当建立村民违法建房举报制度，
建立或设立事项
-/
def check_22518f8f11f9_26 : Rule := ⟨.establish, "县（市、区）人民政府农业农村、自然资源和规划、住房和城乡建设等部门及乡镇人民政府", "村民违法建房举报制度"⟩
theorem rule_22518f8f11f9_26 (e : Evidence) :
    review check_22518f8f11f9_26 e = .missing ↔ gap check_22518f8f11f9_26 e :=
  gap_iff check_22518f8f11f9_26 e
example : tests check_22518f8f11f9_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《益阳市安化黑茶文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161bb5a74930448
原文节选
第十九条（节选）　安化黑茶生产经营者应当建立安化黑茶安全追溯体系。
建立或设立事项
-/
def check_7b9782f5cf34_19 : Rule := ⟨.establish, "安化黑茶生产经营者", "安化黑茶安全追溯体系"⟩
theorem rule_7b9782f5cf34_19 (e : Evidence) :
    review check_7b9782f5cf34_19 e = .missing ↔ gap check_7b9782f5cf34_19 e :=
  gap_iff check_7b9782f5cf34_19 e
example : tests check_7b9782f5cf34_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《益阳市家政服务若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87e2a9957362
原文节选
第十四条（节选）　工会、妇联应当建立本地区家政行业工会、行业妇女委员会，
建立或设立事项
-/
def check_4e949b3e656c_14 : Rule := ⟨.establish, "工会、妇联", "本地区家政行业工会、行业妇女委员会"⟩
theorem rule_4e949b3e656c_14 (e : Evidence) :
    review check_4e949b3e656c_14 e = .missing ↔ gap check_4e949b3e656c_14 e :=
  gap_iff check_4e949b3e656c_14 e
example : tests check_4e949b3e656c_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《益阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5afb1e521d1a
原文节选
第十八条（节选）　市、县（市、区）人民政府应当建立健全道德模范、身边好人、优秀志愿者等先进人物的评选、表彰奖励、帮扶礼遇机制，
建立与健全事项
-/
def check_9c19719dea49_18 : Rule := ⟨.both, "市、县（市、区）人民政府", "道德模范、身边好人、优秀志愿者等先进人物的评选、表彰奖励、帮扶礼遇机制"⟩
theorem rule_9c19719dea49_18 (e : Evidence) :
    review check_9c19719dea49_18 e = .missing ↔ gap check_9c19719dea49_18 e :=
  gap_iff check_9c19719dea49_18 e
example : tests check_9c19719dea49_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《益阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018456174fa67dd5
原文节选
第十条（节选）　市、县（市、区）人民政府应当建立生产、流通、消费等领域的生活垃圾源头减量工作机制，
建立或设立事项
-/
def check_6b431ce82e03_10 : Rule := ⟨.establish, "市、县（市、区）人民政府", "生产、流通、消费等领域的生活垃圾源头减量工作机制"⟩
theorem rule_6b431ce82e03_10 (e : Evidence) :
    review check_6b431ce82e03_10 e = .missing ↔ gap check_6b431ce82e03_10 e :=
  gap_iff check_6b431ce82e03_10 e
example : tests check_6b431ce82e03_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《益阳市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfff862105d5
原文节选
第二十一条（节选）　畜禽养殖场、养殖小区、畜禽养殖专业户应当建立畜禽养殖污染物处理台账，
建立或设立事项
-/
def check_dde632f7bb66_21 : Rule := ⟨.establish, "畜禽养殖场、养殖小区、畜禽养殖专业户", "畜禽养殖污染物处理台账"⟩
theorem rule_dde632f7bb66_21 (e : Evidence) :
    review check_dde632f7bb66_21 e = .missing ↔ gap check_dde632f7bb66_21 e :=
  gap_iff check_dde632f7bb66_21 e
example : tests check_dde632f7bb66_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《益阳市畜禽水产养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfff862105d5
原文节选
第二十二条（节选）　畜禽养殖场、养殖小区、畜禽养殖专业户应当建立畜禽养殖档案，
建立或设立事项
-/
def check_dde632f7bb66_22 : Rule := ⟨.establish, "畜禽养殖场、养殖小区、畜禽养殖专业户", "畜禽养殖档案"⟩
theorem rule_dde632f7bb66_22 (e : Evidence) :
    review check_dde632f7bb66_22 e = .missing ↔ gap check_dde632f7bb66_22 e :=
  gap_iff check_dde632f7bb66_22 e
example : tests check_dde632f7bb66_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《益阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0fa838cb3bca
原文节选
第二十一条（节选）　市、资江流域县（区）人民政府水利主管部门应当将生态水量纳入年度水量调度计划，
纳入或列入事项
-/
def check_3903067399c5_21 : Rule := ⟨.includeIn "年度水量调度计划", "市、资江流域县（区）人民政府水利主管部门", "生态水量"⟩
theorem rule_3903067399c5_21 (e : Evidence) :
    review check_3903067399c5_21 e = .missing ↔ gap check_3903067399c5_21 e :=
  gap_iff check_3903067399c5_21 e
example : tests check_3903067399c5_21 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

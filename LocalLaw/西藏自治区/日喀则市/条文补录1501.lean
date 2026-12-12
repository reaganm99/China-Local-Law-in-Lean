import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《日喀则市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a6829a810b5a
原文节选
第七条（节选）　鼓励社会资金参与投资、建设和运营城镇排水与污水处理设施。
鼓励事项
-/
def check_923ae85274b8_7 : Rule := ⟨.encourage, "", none, "社会资金参与投资、建设和运营城镇排水与污水处理设施"⟩
theorem rule_923ae85274b8_7 (e : Evidence) (c : Claim) :
    review check_923ae85274b8_7 e c = .matchesText ↔ applies check_923ae85274b8_7 e c :=
  matches_iff check_923ae85274b8_7 e c
example : tests check_923ae85274b8_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《日喀则市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193c8bd314f1daf
原文节选
第十三条（节选）　鼓励中国共产党党员、人大代表、政协委员和具有工程、评估、法律、会计、咨询等专业知识的业主参选业主委员会委员。
鼓励事项
-/
def check_b6f896f333dd_13 : Rule := ⟨.encourage, "", none, "中国共产党党员、人大代表、政协委员和具有工程、评估、法律、会计、咨询等专业知识的业主参选业主委员会委员"⟩
theorem rule_b6f896f333dd_13 (e : Evidence) (c : Claim) :
    review check_b6f896f333dd_13 e c = .matchesText ↔ applies check_b6f896f333dd_13 e c :=
  matches_iff check_b6f896f333dd_13 e c
example : tests check_b6f896f333dd_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《日喀则市犬只管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a679092d0b31
原文节选
第十二条（节选）　鼓励相关行业协会、社会团体、志愿者组织和个人参与犬只管理活动。
鼓励事项
-/
def check_9595ac088bfd_12 : Rule := ⟨.encourage, "", none, "相关行业协会、社会团体、志愿者组织和个人参与犬只管理活动"⟩
theorem rule_9595ac088bfd_12 (e : Evidence) (c : Claim) :
    review check_9595ac088bfd_12 e c = .matchesText ↔ applies check_9595ac088bfd_12 e c :=
  matches_iff check_9595ac088bfd_12 e c
example : tests check_9595ac088bfd_12 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《日喀则市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187882ee2b30385
原文节选
第五条（节选）　鼓励将雅鲁藏布江生态保护纳入村规民约、居民公约。
鼓励事项
-/
def check_9b3688ca4533_5 : Rule := ⟨.encourage, "", none, "将雅鲁藏布江生态保护纳入村规民约、居民公约"⟩
theorem rule_9b3688ca4533_5 (e : Evidence) (c : Claim) :
    review check_9b3688ca4533_5 e c = .matchesText ↔ applies check_9b3688ca4533_5 e c :=
  matches_iff check_9b3688ca4533_5 e c
example : tests check_9b3688ca4533_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

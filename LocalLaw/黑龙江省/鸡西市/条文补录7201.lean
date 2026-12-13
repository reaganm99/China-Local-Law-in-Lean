import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《鸡西市城市二次供水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0060b330485b
原文节选
第九条（节选）　因地制宜建立以政府和城市供水单位为主、社会资本融入等多渠道筹集改造资金机制，
制度建设动作核对
-/
def check_8bd34c755d81_9 : Rule :=
  ⟨"因地制宜", .stated, "", .establish, none, "以政府和城市供水单位为主、社会资本融入等多渠道筹集改造资金机制"⟩
theorem rule_8bd34c755d81_9 (e : Evidence) :
    review check_8bd34c755d81_9 e = .matched ↔ confirmed check_8bd34c755d81_9 e :=
  matched_iff check_8bd34c755d81_9 e
example : tests check_8bd34c755d81_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《鸡西市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0063c2e450c1
原文节选
第十条（节选）　市容环境卫生管理实行责任区制度，
制度运行与推行核对
-/
def check_d944cdefc289_10 : Rule :=
  ⟨"市容环境卫生管理", .stated, "", .operate, none, "责任区制度"⟩
theorem rule_d944cdefc289_10 (e : Evidence) :
    review check_d944cdefc289_10 e = .matched ↔ confirmed check_d944cdefc289_10 e :=
  matched_iff check_d944cdefc289_10 e
example : tests check_d944cdefc289_10 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement

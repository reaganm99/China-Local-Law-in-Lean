import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《哈密市城市供热用热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dfa1089017e008706931a3f
原文节选
第十七条（节选）　城市供热实行特许经营制度。
制度运行与推行核对
-/
def check_6b3f4aedbbce_17 : Rule :=
  ⟨"城市供热", .stated, "", .operate, none, "特许经营制度"⟩
theorem rule_6b3f4aedbbce_17 (e : Evidence) :
    review check_6b3f4aedbbce_17 e = .matched ↔ confirmed check_6b3f4aedbbce_17 e :=
  matched_iff check_6b3f4aedbbce_17 e
example : tests check_6b3f4aedbbce_17 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《哈密市经营主体政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cec764fba6dd9
原文节选
第四条（节选）　市、区（县）人民政府建立经营主体政务服务工作统筹协调机制，
制度建设动作核对
-/
def check_b0f68332bc60_4 : Rule :=
  ⟨"市、区（县）人民政府", .stated, "", .establish, none, "经营主体政务服务工作统筹协调机制"⟩
theorem rule_b0f68332bc60_4 (e : Evidence) :
    review check_b0f68332bc60_4 e = .matched ↔ confirmed check_b0f68332bc60_4 e :=
  matched_iff check_b0f68332bc60_4 e
example : tests check_b0f68332bc60_4 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《哈密市经营主体政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cec764fba6dd9
原文节选
第二十五条（节选）　市、区（县）人力资源和社会保障部门建立职业技能培训体系，
制度建设动作核对
-/
def check_b0f68332bc60_25 : Rule :=
  ⟨"市、区（县）人力资源和社会保障部门", .stated, "", .establish, none, "职业技能培训体系"⟩
theorem rule_b0f68332bc60_25 (e : Evidence) :
    review check_b0f68332bc60_25 e = .matched ↔ confirmed check_b0f68332bc60_25 e :=
  matched_iff check_b0f68332bc60_25 e
example : tests check_b0f68332bc60_25 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement

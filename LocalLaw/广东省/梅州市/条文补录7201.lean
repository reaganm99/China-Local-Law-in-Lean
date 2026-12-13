import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《梅州市优化要素配置促进创新创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fdeea5b3509
原文节选
第十四条（节选）　市、县（市、区）人民政府以及有关部门建立创新创业项目风险动态监测与预警机制，
制度建设动作核对
-/
def check_ca920355f6b8_14 : Rule :=
  ⟨"市、县（市、区）人民政府以及有关部门", .stated, "", .establish, none, "创新创业项目风险动态监测与预警机制"⟩
theorem rule_ca920355f6b8_14 (e : Evidence) :
    review check_ca920355f6b8_14 e = .matched ↔ confirmed check_ca920355f6b8_14 e :=
  matched_iff check_ca920355f6b8_14 e
example : tests check_ca920355f6b8_14 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《梅州市优化要素配置促进创新创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4fdeea5b3509
原文节选
第四十二条（节选）　市、县（市、区）人民政府以及有关部门、单位建立涉企纠纷多元化解机制，
制度建设动作核对
-/
def check_ca920355f6b8_42 : Rule :=
  ⟨"市、县（市、区）人民政府以及有关部门、单位", .stated, "", .establish, none, "涉企纠纷多元化解机制"⟩
theorem rule_ca920355f6b8_42 (e : Evidence) :
    review check_ca920355f6b8_42 e = .matched ↔ confirmed check_ca920355f6b8_42 e :=
  matched_iff check_ca920355f6b8_42 e
example : tests check_ca920355f6b8_42 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《梅州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f
原文节选
第六条（节选）　市容和环境卫生行政执法推行综合执法管理，
制度运行与推行核对
-/
def check_e4f9fb83b21e_6 : Rule :=
  ⟨"市容和环境卫生行政执法", .stated, "", .promote, none, "综合执法管理"⟩
theorem rule_e4f9fb83b21e_6 (e : Evidence) :
    review check_e4f9fb83b21e_6 e = .matched ↔ confirmed check_e4f9fb83b21e_6 e :=
  matched_iff check_e4f9fb83b21e_6 e
example : tests check_e4f9fb83b21e_6 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .matched, .matched, .notMatched] := by rfl

/- 《梅州市青少年足球发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429d200022c69
原文节选
第九条（节选）　市、县级人民政府建立健全青少年足球发展评估机制，
制度建立和完善分项核对
-/
def check_3a98f472df22_9 : Rule :=
  ⟨"市、县级人民政府", .stated, "", .establish, (some .strengthen), "青少年足球发展评估机制"⟩
theorem rule_3a98f472df22_9 (e : Evidence) :
    review check_3a98f472df22_9 e = .matched ↔ confirmed check_3a98f472df22_9 e :=
  matched_iff check_3a98f472df22_9 e
example : tests check_3a98f472df22_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .notMatched, .pending, .notMatched, .notMatched, .notMatched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement

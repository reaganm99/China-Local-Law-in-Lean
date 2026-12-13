import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《黑龙江省产品质量条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48812873cdf
原文节选
第五条（节选）　对产品质量实行监督检查制度。
制度运行与推行核对
-/
def check_d5e72f3df432_5 : Rule :=
  ⟨"对产品质量", .stated, "", .operate, none, "监督检查制度"⟩
theorem rule_d5e72f3df432_5 (e : Evidence) :
    review check_d5e72f3df432_5 e = .matched ↔ confirmed check_d5e72f3df432_5 e :=
  matched_iff check_d5e72f3df432_5 e
example : tests check_d5e72f3df432_5 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《黑龙江省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec03d47bd73d9
原文节选
第十二条（节选）　对各级技术合同登记机构（简称合同登记机构）实行备案管理制度。
制度运行与推行核对
-/
def check_67b1e7f64844_12 : Rule :=
  ⟨"对各级技术合同登记机构（简称合同登记机构）", .stated, "", .operate, none, "备案管理制度"⟩
theorem rule_67b1e7f64844_12 (e : Evidence) :
    review check_67b1e7f64844_12 e = .matched ↔ confirmed check_67b1e7f64844_12 e :=
  matched_iff check_67b1e7f64844_12 e
example : tests check_67b1e7f64844_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《黑龙江省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec03d47bd73d9
原文节选
第十三条（节选）　技术合同实行认定登记制度。
制度运行与推行核对
-/
def check_67b1e7f64844_13 : Rule :=
  ⟨"技术合同", .stated, "", .operate, none, "认定登记制度"⟩
theorem rule_67b1e7f64844_13 (e : Evidence) :
    review check_67b1e7f64844_13 e = .matched ↔ confirmed check_67b1e7f64844_13 e :=
  matched_iff check_67b1e7f64844_13 e
example : tests check_67b1e7f64844_13 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《黑龙江省林长制条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101946792392803e8
原文节选
第十六条（节选）　省、市、县三级建立林长、河湖长、田长生态保护联动机制，
制度建设动作核对
-/
def check_08e2b34a6958_16 : Rule :=
  ⟨"省、市、县三级", .stated, "", .establish, none, "林长、河湖长、田长生态保护联动机制"⟩
theorem rule_08e2b34a6958_16 (e : Evidence) :
    review check_08e2b34a6958_16 e = .matched ↔ confirmed check_08e2b34a6958_16 e :=
  matched_iff check_08e2b34a6958_16 e
example : tests check_08e2b34a6958_16 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《黑龙江省献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec070c2f87d04
原文节选
第三条（节选）　本省实行无偿献血制度。
制度运行与推行核对
-/
def check_0bad8bc0616e_3 : Rule :=
  ⟨"本省", .stated, "", .operate, none, "无偿献血制度"⟩
theorem rule_0bad8bc0616e_3 (e : Evidence) :
    review check_0bad8bc0616e_3 e = .matched ↔ confirmed check_0bad8bc0616e_3 e :=
  matched_iff check_0bad8bc0616e_3 e
example : tests check_0bad8bc0616e_3 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement

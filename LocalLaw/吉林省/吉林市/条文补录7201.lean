import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文节选
第三十四条（节选）　市人民政府建立供热保障资金制度，
制度建设动作核对
-/
def check_2e87e7ba3a0c_34 : Rule :=
  ⟨"市人民政府", .stated, "", .establish, none, "供热保障资金制度"⟩
theorem rule_2e87e7ba3a0c_34 (e : Evidence) :
    review check_2e87e7ba3a0c_34 e = .matched ↔ confirmed check_2e87e7ba3a0c_34 e :=
  matched_iff check_2e87e7ba3a0c_34 e
example : tests check_2e87e7ba3a0c_34 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《吉林市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0138d343a0325
原文节选
第十二条（节选）　市级工业遗产实行动态管理，
制度运行与推行核对
-/
def check_a215fae0fbd1_12 : Rule :=
  ⟨"市级工业遗产", .stated, "", .operate, none, "动态管理"⟩
theorem rule_a215fae0fbd1_12 (e : Evidence) :
    review check_a215fae0fbd1_12 e = .matched ↔ confirmed check_a215fae0fbd1_12 e :=
  matched_iff check_a215fae0fbd1_12 e
example : tests check_a215fae0fbd1_12 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《吉林市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3684e0447
原文节选
第四十六条（节选）　房屋权属登记实行统一发证制度。
制度运行与推行核对
-/
def check_eb81c31c59b4_46 : Rule :=
  ⟨"房屋权属登记", .stated, "", .operate, none, "统一发证制度"⟩
theorem rule_eb81c31c59b4_46 (e : Evidence) :
    review check_eb81c31c59b4_46 e = .matched ↔ confirmed check_eb81c31c59b4_46 e :=
  matched_iff check_eb81c31c59b4_46 e
example : tests check_eb81c31c59b4_46 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《吉林市档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666df9ccb01c2
原文节选
第十三条（节选）　电子档案实行异地备份制度。
制度运行与推行核对
-/
def check_b19f1ba95a1e_13 : Rule :=
  ⟨"电子档案", .stated, "", .operate, none, "异地备份制度"⟩
theorem rule_b19f1ba95a1e_13 (e : Evidence) :
    review check_b19f1ba95a1e_13 e = .matched ↔ confirmed check_b19f1ba95a1e_13 e :=
  matched_iff check_b19f1ba95a1e_13 e
example : tests check_b19f1ba95a1e_13 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《吉林市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666dc25674eae
原文节选
第十九条（节选）　民政部门对丧葬用品的生产、经营实行监督管理。
制度运行与推行核对
-/
def check_2db5647f2741_19 : Rule :=
  ⟨"民政部门对丧葬用品的生产、经营", .stated, "", .operate, none, "监督管理"⟩
theorem rule_2db5647f2741_19 (e : Evidence) :
    review check_2db5647f2741_19 e = .matched ↔ confirmed check_2db5647f2741_19 e :=
  matched_iff check_2db5647f2741_19 e
example : tests check_2db5647f2741_19 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《吉林市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199c82953533f6b
原文节选
第二十八条（节选）　防雷装置的设计实行审核制度。
制度运行与推行核对
-/
def check_bc61d3ffe012_28 : Rule :=
  ⟨"防雷装置的设计", .stated, "", .operate, none, "审核制度"⟩
theorem rule_bc61d3ffe012_28 (e : Evidence) :
    review check_bc61d3ffe012_28 e = .matched ↔ confirmed check_bc61d3ffe012_28 e :=
  matched_iff check_bc61d3ffe012_28 e
example : tests check_bc61d3ffe012_28 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

/- 《吉林市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e74504027e
原文节选
第二十九条（节选）　科学技术人员实行专业技术职务考核制度，
制度运行与推行核对
-/
def check_86bf61c1e355_29 : Rule :=
  ⟨"科学技术人员", .stated, "", .operate, none, "专业技术职务考核制度"⟩
theorem rule_86bf61c1e355_29 (e : Evidence) :
    review check_86bf61c1e355_29 e = .matched ↔ confirmed check_86bf61c1e355_29 e :=
  matched_iff check_86bf61c1e355_29 e
example : tests check_86bf61c1e355_29 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .matched, .matched, .matched, .notMatched, .matched, .matched] := by rfl

end LocalLaw.Supplement

import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《湛江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e7bf77f010f
原文节选
第二十五条（节选）　金融管理部门应当加强对金融机构支持民营企业、中小微企业工作的指导和监督。
加强工作
-/
def check_5f37970b3d5d_25 : Rule := ⟨"金融管理部门", .strengthen, "对金融机构支持民营企业、中小微企业工作的指导和监督"⟩
theorem rule_5f37970b3d5d_25 (e : Evidence) :
    review check_5f37970b3d5d_25 e = .missing ↔ gap check_5f37970b3d5d_25 e :=
  gap_iff check_5f37970b3d5d_25 e
example : tests check_5f37970b3d5d_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湛江市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181809e382201809e7bf77f010f
原文节选
第四十五条（节选）　市、县（市、区）人民政府及其有关部门应当加强信用政府建设，
加强工作
-/
def check_5f37970b3d5d_45 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "信用政府建设"⟩
theorem rule_5f37970b3d5d_45 (e : Evidence) :
    review check_5f37970b3d5d_45 e = .missing ↔ gap check_5f37970b3d5d_45 e :=
  gap_iff check_5f37970b3d5d_45 e
example : tests check_5f37970b3d5d_45 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湛江市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc1aab75e22fb
原文节选
第七条（节选）　市、县（市、区）人民政府及其有关部门应当加强历史建筑保护的研究、宣传工作，
加强工作
-/
def check_80df0ed8ef3c_7 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", .strengthen, "历史建筑保护的研究、宣传工作"⟩
theorem rule_80df0ed8ef3c_7 (e : Evidence) :
    review check_80df0ed8ef3c_7 e = .missing ↔ gap check_80df0ed8ef3c_7 e :=
  gap_iff check_80df0ed8ef3c_7 e
example : tests check_80df0ed8ef3c_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湛江市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eafde7d7392e
原文节选
第十九条（节选）　公安机关交通管理部门应当加强道路执法，
加强工作
-/
def check_78d00f07eaef_19 : Rule := ⟨"公安机关交通管理部门", .strengthen, "道路执法"⟩
theorem rule_78d00f07eaef_19 (e : Evidence) :
    review check_78d00f07eaef_19 e = .missing ↔ gap check_78d00f07eaef_19 e :=
  gap_iff check_78d00f07eaef_19 e
example : tests check_78d00f07eaef_19 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湛江市鹤地水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdb362cd5270
原文节选
第十三条（节选）　市人民政府、廉江市人民政府应当加强鹤地水库饮用水水源保护区陆域生态保护，
加强工作
-/
def check_ee0619a55864_13 : Rule := ⟨"市人民政府、廉江市人民政府", .strengthen, "鹤地水库饮用水水源保护区陆域生态保护"⟩
theorem rule_ee0619a55864_13 (e : Evidence) :
    review check_ee0619a55864_13 e = .missing ↔ gap check_ee0619a55864_13 e :=
  gap_iff check_ee0619a55864_13 e
example : tests check_ee0619a55864_13 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《湛江市鹤地水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdb362cd5270
原文节选
第十四条（节选）　市人民政府、廉江市人民政府应当加强对鹤地水库饮用水水源保护区湿地的保护，
加强工作
-/
def check_ee0619a55864_14 : Rule := ⟨"市人民政府、廉江市人民政府", .strengthen, "对鹤地水库饮用水水源保护区湿地的保护"⟩
theorem rule_ee0619a55864_14 (e : Evidence) :
    review check_ee0619a55864_14 e = .missing ↔ gap check_ee0619a55864_14 e :=
  gap_iff check_ee0619a55864_14 e
example : tests check_ee0619a55864_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

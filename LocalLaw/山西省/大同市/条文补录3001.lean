import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《大同市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172fa1d7ed61d1d
原文节选
第二十条（节选）　罢免案应当写明罢免理由。
明示记载内容核对
-/
def check_5b8472ceeae1_20 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_5b8472ceeae1_20 (e : Evidence) :
    review check_5b8472ceeae1_20 e = .unmet ↔ deficient check_5b8472ceeae1_20 e :=
  gap_iff check_5b8472ceeae1_20 e
example : tests check_5b8472ceeae1_20 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《大同市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b8992316df3
原文节选
第十三条（节选）　提请市人大常委会审议的人事任免案，应当附有拟任免人员的简历、现实表现和任免理由的书面材料。
附件内容核对
-/
def check_9fe493ce44e8_13 : Rule := ⟨"提请市人大常委会审议的人事任免案，", .attach, none, "附有", "拟任免人员的简历、现实表现和任免理由的书面材料", []⟩
theorem rule_9fe493ce44e8_13 (e : Evidence) :
    review check_9fe493ce44e8_13 e = .unmet ↔ deficient check_9fe493ce44e8_13 e :=
  gap_iff check_9fe493ce44e8_13 e
example : tests check_9fe493ce44e8_13 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《大同市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965b8992316df3
原文节选
第三十六条（节选）　提请市人大常委会审议的撤销职务案，提请人应当附有撤销其职务的理由和主要问题的材料。
附件内容核对
-/
def check_9fe493ce44e8_36 : Rule := ⟨"提请市人大常委会审议的撤销职务案，提请人", .attach, none, "附有", "撤销其职务的理由和主要问题的材料", []⟩
theorem rule_9fe493ce44e8_36 (e : Evidence) :
    review check_9fe493ce44e8_36 e = .unmet ↔ deficient check_9fe493ce44e8_36 e :=
  gap_iff check_9fe493ce44e8_36 e
example : tests check_9fe493ce44e8_36 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第五十一条（节选）　视察工作方案应当包括视察的指导思想、具体内容、被视察单位、视察时间、方法步骤等内容。
明确事项核对
-/
def check_d204bd00ac2f_51 : Rule := ⟨"视察工作方案", .specify, none, "包括", "视察的指导思想、具体内容、被视察单位、视察时间、方法步骤等内容", []⟩
theorem rule_d204bd00ac2f_51 (e : Evidence) :
    review check_d204bd00ac2f_51 e = .unmet ↔ deficient check_d204bd00ac2f_51 e :=
  gap_iff check_d204bd00ac2f_51 e
example : tests check_d204bd00ac2f_51 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《大同市人民代表大会常务委员会监督工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612870e2082efa
原文节选
第五十九条（节选）　质询案应当写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_d204bd00ac2f_59 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_d204bd00ac2f_59 (e : Evidence) :
    review check_d204bd00ac2f_59 e = .unmet ↔ deficient check_d204bd00ac2f_59 e :=
  gap_iff check_d204bd00ac2f_59 e
example : tests check_d204bd00ac2f_59 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第四十九条（节选）　罢免案应当写明罢免理由，
明示记载内容核对
-/
def check_c1021ec9d121_49 : Rule := ⟨"罢免案", .record, none, "写明", "罢免理由", []⟩
theorem rule_c1021ec9d121_49 (e : Evidence) :
    review check_c1021ec9d121_49 e = .unmet ↔ deficient check_c1021ec9d121_49 e :=
  gap_iff check_c1021ec9d121_49 e
example : tests check_c1021ec9d121_49 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《大同市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20a843019e3e5437476663
原文节选
第五十四条（节选）　质询案应当写明质询对象、质询的问题和内容。
明示记载内容核对
-/
def check_c1021ec9d121_54 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_c1021ec9d121_54 (e : Evidence) :
    review check_c1021ec9d121_54 e = .unmet ↔ deficient check_c1021ec9d121_54 e :=
  gap_iff check_c1021ec9d121_54 e
example : tests check_c1021ec9d121_54 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287071682e8b
原文节选
第二十六条（节选）　质询案应当写明质询对象、质询的问题和内容，
明示记载内容核对
-/
def check_d7a4c312e6e7_26 : Rule := ⟨"质询案", .record, none, "写明", "质询对象、质询的问题和内容", []⟩
theorem rule_d7a4c312e6e7_26 (e : Evidence) :
    review check_d7a4c312e6e7_26 e = .unmet ↔ deficient check_d7a4c312e6e7_26 e :=
  gap_iff check_d7a4c312e6e7_26 e
example : tests check_d7a4c312e6e7_26 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《大同市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5c62e7313e93
原文节选
第十六条（节选）　地下空间建设用地规划许可证应当载明地下空间使用功能、水平投影控制范围、建设规模等内容。
明示记载内容核对
-/
def check_d8950c058a24_16 : Rule := ⟨"地下空间建设用地规划许可证", .record, none, "载明", "地下空间使用功能、水平投影控制范围、建设规模等内容", []⟩
theorem rule_d8950c058a24_16 (e : Evidence) :
    review check_d8950c058a24_16 e = .unmet ↔ deficient check_d8950c058a24_16 e :=
  gap_iff check_d8950c058a24_16 e
example : tests check_d8950c058a24_16 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文节选
第三十八条（节选）　向省人民代表大会常务委员会报请批准地方性法规，应当提交报请批准的书面报告、地方性法规文本及其说明。
文书及材料核对
-/
def check_96651660d287_38 : Rule := ⟨"向省人民代表大会常务委员会报请批准地方性法规，", .submit, none, "提交", "报请批准的书面报告、地方性法规文本及其说明", []⟩
theorem rule_96651660d287_38 (e : Evidence) :
    review check_96651660d287_38 e = .unmet ↔ deficient check_96651660d287_38 e :=
  gap_iff check_96651660d287_38 e
example : tests check_96651660d287_38 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《大同市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287a54f53709
原文节选
第五十五条（节选）　地方性法规应当载明制定机关、通过日期和批准机关、批准日期。
明示记载内容核对
-/
def check_96651660d287_55 : Rule := ⟨"地方性法规", .record, none, "载明", "制定机关、通过日期和批准机关、批准日期", []⟩
theorem rule_96651660d287_55 (e : Evidence) :
    review check_96651660d287_55 e = .unmet ↔ deficient check_96651660d287_55 e :=
  gap_iff check_96651660d287_55 e
example : tests check_96651660d287_55 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《大同市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754502332c
原文节选
第四十二条（节选）　上级城乡规划主管部门核发选址意见书的建设项目，项目所在地市、县城乡规划主管部门应当提出初审意见。
文书及材料核对
-/
def check_f61218c63b89_42 : Rule := ⟨"上级城乡规划主管部门核发选址意见书的建设项目，项目所在地市、县城乡规划主管部门", .submit, none, "提出", "初审意见", []⟩
theorem rule_f61218c63b89_42 (e : Evidence) :
    review check_f61218c63b89_42 e = .unmet ↔ deficient check_f61218c63b89_42 e :=
  gap_iff check_f61218c63b89_42 e
example : tests check_f61218c63b89_42 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《大同市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f673831313778
原文节选
第十二条（节选）　城市新建、改建、扩建工程项目的基本建设投资中应当包括配套绿化工程建设资金。
明确事项核对
-/
def check_5b060620975d_12 : Rule := ⟨"城市新建、改建、扩建工程项目的基本建设投资中", .specify, none, "包括", "配套绿化工程建设资金", []⟩
theorem rule_5b060620975d_12 (e : Evidence) :
    review check_5b060620975d_12 e = .unmet ↔ deficient check_5b060620975d_12 e :=
  gap_iff check_5b060620975d_12 e
example : tests check_5b060620975d_12 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《大同市户外广告管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017433f01a2f7c66
原文节选
第十五条（节选）　经批准设置的户外广告，必须标明登记编号、有效期限和广告经营者。
明示记载内容核对
-/
def check_bb825c5980f3_15 : Rule := ⟨"经批准设置的户外广告，", .record, none, "标明", "登记编号", ["有效期限和广告经营者"]⟩
theorem rule_bb825c5980f3_15 (e : Evidence) :
    review check_bb825c5980f3_15 e = .unmet ↔ deficient check_bb825c5980f3_15 e :=
  gap_iff check_bb825c5980f3_15 e
example : tests check_bb825c5980f3_15 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement

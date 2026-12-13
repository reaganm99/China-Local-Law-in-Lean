import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第六十六条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院和区、县（市）人民代表大会常务委员会认为规章、规范性文件与宪法、法律、行政法规或者本省、市的地方性法规相抵触，或者存在合法性问题的，可以向市人民代表大会常务委员会书面提出审查要求，
条件与行为同案核对
-/
def check_bfd4409ecff7_66 : Rule :=
  ⟨"市人民政府、市监察委员会、市中级人民法院、市人民检察院和区、县（市）人民代表大会常务委员会认为规章、规范性文件与宪法、法律、行政法规或者本省、市的地方性法规相抵触，或者存在合法性问题", .condition, .option, "向市人民代表大会常务委员会书面提出审查要求"⟩
theorem rule_bfd4409ecff7_66 (e : Evidence) :
    review check_bfd4409ecff7_66 e = present check_bfd4409ecff7_66.mode ↔ matched check_bfd4409ecff7_66 e :=
  present_iff check_bfd4409ecff7_66 e
example : tests check_bfd4409ecff7_66 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《哈尔滨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eca4017433833
原文节选
第四十三条（节选）　新建建筑与相邻住宅相对间距大于等于新建建筑檐高2.15倍的，可以不采取日照分析方法确定建筑间距。
条件与行为同案核对
-/
def check_74a9f6ad62ef_43 : Rule :=
  ⟨"新建建筑与相邻住宅相对间距大于等于新建建筑檐高2.15倍", .condition, .option, "不采取日照分析方法确定建筑间距"⟩
theorem rule_74a9f6ad62ef_43 (e : Evidence) :
    review check_74a9f6ad62ef_43 e = present check_74a9f6ad62ef_43.mode ↔ matched check_74a9f6ad62ef_43 e :=
  present_iff check_74a9f6ad62ef_43 e
example : tests check_74a9f6ad62ef_43 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《哈尔滨市水生态监测条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b49bbb158d3
原文节选
第十一条（节选）　新建、改建、扩建水利水电工程，根据水生态系统保护与修复规划需要进行水生态监测的，应当配套建设监测系统，
条件与行为同案核对
-/
def check_06f057ae29d9_11 : Rule :=
  ⟨"新建、改建、扩建水利水电工程，根据水生态系统保护与修复规划需要进行水生态监测", .condition, .duty, "配套建设监测系统"⟩
theorem rule_06f057ae29d9_11 (e : Evidence) :
    review check_06f057ae29d9_11 e = present check_06f057ae29d9_11.mode ↔ matched check_06f057ae29d9_11 e :=
  present_iff check_06f057ae29d9_11 e
example : tests check_06f057ae29d9_11 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《哈尔滨市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177050a262b1c64
原文节选
第三十七条（节选）　在失信信息披露期限内，社会信用主体依法纠正失信行为、消除不利影响的，可以向市社会信用主管部门、失信信息提供单位等提出社会信用修复申请，
条件与行为同案核对
-/
def check_94544702489d_37 : Rule :=
  ⟨"在失信信息披露期限内，社会信用主体依法纠正失信行为、消除不利影响", .condition, .option, "向市社会信用主管部门、失信信息提供单位等提出社会信用修复申请"⟩
theorem rule_94544702489d_37 (e : Evidence) :
    review check_94544702489d_37 e = present check_94544702489d_37.mode ↔ matched check_94544702489d_37 e :=
  present_iff check_94544702489d_37 e
example : tests check_94544702489d_37 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

end LocalLaw.Supplement

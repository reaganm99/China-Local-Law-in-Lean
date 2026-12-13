import LocalLaw.OccasionRules

/- 条件或参照事件与一次具体行为。条件、适用对象、例外、其余分句须由外部核准。
行为的内容和时间关系须对应同一案。时序不合只说明该次行为不匹配。
不据此推断整条的履行情况、责任或效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OccasionRules

/- 《黑龙江省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174b9d25b050c17
原文节选
第三十一条（节选）　交由个人使用的，应当核定使用定额费用标准，
条件与行为同案核对
-/
def check_dfdb2f762c2a_31 : Rule :=
  ⟨"交由个人使用", .condition, .duty, "核定使用定额费用标准"⟩
theorem rule_dfdb2f762c2a_31 (e : Evidence) :
    review check_dfdb2f762c2a_31 e = present check_dfdb2f762c2a_31.mode ↔ matched check_dfdb2f762c2a_31 e :=
  present_iff check_dfdb2f762c2a_31 e
example : tests check_dfdb2f762c2a_31 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《黑龙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c397b24226
原文节选
第十七条（节选）　书写投诉文书确有困难的，可以口头投诉，
条件与行为同案核对
-/
def check_87247e0a3ac6_17 : Rule :=
  ⟨"书写投诉文书确有困难", .condition, .option, "口头投诉"⟩
theorem rule_87247e0a3ac6_17 (e : Evidence) :
    review check_87247e0a3ac6_17 e = present check_87247e0a3ac6_17.mode ↔ matched check_87247e0a3ac6_17 e :=
  present_iff check_87247e0a3ac6_17 e
example : tests check_87247e0a3ac6_17 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《黑龙江省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df521bc81acf
原文节选
第五十七条（节选）　提质询案的常务委员会组成人员的过半数对受质询机关的答复不满意的，可以提出要求，
条件与行为同案核对
-/
def check_4c1bc09cc0a7_57 : Rule :=
  ⟨"提质询案的常务委员会组成人员的过半数对受质询机关的答复不满意", .condition, .option, "提出要求"⟩
theorem rule_4c1bc09cc0a7_57 (e : Evidence) :
    review check_4c1bc09cc0a7_57 e = present check_4c1bc09cc0a7_57.mode ↔ matched check_4c1bc09cc0a7_57 e :=
  present_iff check_4c1bc09cc0a7_57 e
example : tests check_4c1bc09cc0a7_57 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

/- 《黑龙江省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2f88532df
原文节选
第二十九条（节选）　上级人民政府及其职能部门在安排文化专项经费时，应当重点向民族自治地方倾斜，
参照事件与行动次序核对
-/
def check_4304734b002e_29 : Rule :=
  ⟨"上级人民政府及其职能部门在安排文化专项经费", .during, .duty, "重点向民族自治地方倾斜"⟩
theorem rule_4304734b002e_29 (e : Evidence) :
    review check_4304734b002e_29 e = present check_4304734b002e_29.mode ↔ matched check_4304734b002e_29 e :=
  present_iff check_4304734b002e_29 e
example : tests check_4304734b002e_29 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .pending, .pending,
     .wrongOccasion, .fulfilled, .wrongOccasion] := by rfl

/- 《黑龙江省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936690aca146e1
原文节选
第五十条（节选）　档案馆和机关、团体、企业事业单位以及其他组织委托档案整理、寄存、开发利用和数字化等档案服务的，应当与符合条件的档案服务企业签订委托协议，
条件与行为同案核对
-/
def check_ed81c7c294a7_50 : Rule :=
  ⟨"档案馆和机关、团体、企业事业单位以及其他组织委托档案整理、寄存、开发利用和数字化等档案服务", .condition, .duty, "与符合条件的档案服务企业签订委托协议"⟩
theorem rule_ed81c7c294a7_50 (e : Evidence) :
    review check_ed81c7c294a7_50 e = present check_ed81c7c294a7_50.mode ↔ matched check_ed81c7c294a7_50 e :=
  present_iff check_ed81c7c294a7_50 e
example : tests check_ed81c7c294a7_50 =
    [.fulfilled, .outside, .pending, .notTriggered, .pending, .missing, .pending, .fulfilled, .fulfilled,
     .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《黑龙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0540767780a
原文节选
第五十三条（节选）　采取破坏性开采方法开采矿产资源的，可以吊销采矿许可证，
条件与行为同案核对
-/
def check_0ec45ceee83f_53 : Rule :=
  ⟨"采取破坏性开采方法开采矿产资源", .condition, .option, "吊销采矿许可证"⟩
theorem rule_0ec45ceee83f_53 (e : Evidence) :
    review check_0ec45ceee83f_53 e = present check_0ec45ceee83f_53.mode ↔ matched check_0ec45ceee83f_53 e :=
  present_iff check_0ec45ceee83f_53 e
example : tests check_0ec45ceee83f_53 =
    [.exercised, .outside, .pending, .notTriggered, .pending, .unused, .pending, .exercised, .exercised,
     .exercised, .exercised, .exercised] := by rfl

end LocalLaw.Supplement

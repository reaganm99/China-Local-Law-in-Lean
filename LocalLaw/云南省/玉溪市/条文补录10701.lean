import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《玉溪市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a32f3879a321d
原文节选
第十九条（节选）　县（市、区）、乡（镇）人民政府和街道办事处应当采取措施普及农村卫生厕所，按照村民接受、因地制宜、经济适用、维护方便、绿色环保的要求，科学选择农村户用卫生厕所改造模式，并按照有关技术标准推进改造工作，推行农村新建住房同步配套建设户用卫生厕所以及粪污处理设施。
主语或事项与履行记录
-/
def check_2d4b794c1475_19 : Rule :=
  ⟨"县（市、区）、乡（镇）人民政府和街道办事处", .subject, "应当采取措施普及农村卫生厕所，按照村民接受、因地制宜、经济适用、维护方便、绿色环保的要求，科学选择农村户用卫生厕所改造模式，并按照有关技术标准推进改造工作，推行农村新建住房同步配套建设户用卫生厕所以及粪污处理设施"⟩
theorem rule_2d4b794c1475_19 (e : Evidence) :
    review check_2d4b794c1475_19 e = .supports ↔ e.scope check_2d4b794c1475_19.lead = .yes ∧
      e.subject check_2d4b794c1475_19.lead = .yes ∧ frameMatches check_2d4b794c1475_19 e = .yes ∧ e.excepted = .no ∧
      found check_2d4b794c1475_19 e true = true ∧ found check_2d4b794c1475_19 e false = false :=
  support_iff check_2d4b794c1475_19 e
example : tests check_2d4b794c1475_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《玉溪市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e82a95fdb
原文节选
第十三条（节选）　重要街区和主要景观道路两侧新建建设项目，应当在建设项目沿道路一侧设置一定比例和宽度的集中绿地。
主语或事项与履行记录
-/
def check_841d63c6c2e1_13 : Rule :=
  ⟨"重要街区和主要景观道路两侧新建建设项目，", .subject, "应当在建设项目沿道路一侧设置一定比例和宽度的集中绿地"⟩
theorem rule_841d63c6c2e1_13 (e : Evidence) :
    review check_841d63c6c2e1_13 e = .supports ↔ e.scope check_841d63c6c2e1_13.lead = .yes ∧
      e.subject check_841d63c6c2e1_13.lead = .yes ∧ frameMatches check_841d63c6c2e1_13 e = .yes ∧ e.excepted = .no ∧
      found check_841d63c6c2e1_13 e true = true ∧ found check_841d63c6c2e1_13 e false = false :=
  support_iff check_841d63c6c2e1_13 e
example : tests check_841d63c6c2e1_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《玉溪市森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634e4236fd43b6
原文节选
第二十七条（节选）　森林防火期内，县（区）人民政府应当按照山区县每150公顷林地面积配备不少于1名护林员，坝区县（区）每100公顷林地面积配备不少于1名护林员，落实护林员工资待遇。
主语或事项与履行记录
-/
def check_0fb1064fbee3_27 : Rule :=
  ⟨"森林防火期内，县（区）人民政府", .subject, "应当按照山区县每150公顷林地面积配备不少于1名护林员，坝区县（区）每100公顷林地面积配备不少于1名护林员，落实护林员工资待遇"⟩
theorem rule_0fb1064fbee3_27 (e : Evidence) :
    review check_0fb1064fbee3_27 e = .supports ↔ e.scope check_0fb1064fbee3_27.lead = .yes ∧
      e.subject check_0fb1064fbee3_27.lead = .yes ∧ frameMatches check_0fb1064fbee3_27 e = .yes ∧ e.excepted = .no ∧
      found check_0fb1064fbee3_27 e true = true ∧ found check_0fb1064fbee3_27 e false = false :=
  support_iff check_0fb1064fbee3_27 e
example : tests check_0fb1064fbee3_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement

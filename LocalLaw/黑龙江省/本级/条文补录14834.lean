import LocalLaw.LocalReferrals

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《黑龙江省产品质量条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed48812873cdf
原文节选
第二十五条（节选）　公用企业和其他依法具有独占地位的经营者销售的燃气、自来水、电能、热能等产品，其质量应当符合国家有关标准要求，并按照承诺和明示担保条件承担民事责任。
转引依据与办理记录
-/
def check_d5e72f3df432_25 : Rule :=
  ⟨"公用企业和其他依法具有独占地位的经营者销售的燃气、自来水、电能、热能等产品，其质量应当符合国家有关标准要求，并", "承诺和明示担保条件", "承担民事责任", .direct⟩
theorem rule_d5e72f3df432_25 (e : Evidence) :
    documented check_d5e72f3df432_25 e = true ↔ e.sameVersion = true ∧ e.inScope check_d5e72f3df432_25.matter = .yes ∧
      e.identified check_d5e72f3df432_25.basis = .yes ∧ e.fits check_d5e72f3df432_25.matter check_d5e72f3df432_25.basis = .yes ∧
      condition check_d5e72f3df432_25.mode e = true ∧ e.performed check_d5e72f3df432_25.basis check_d5e72f3df432_25.action = .yes :=
  documented_iff check_d5e72f3df432_25 e
example : tests check_d5e72f3df432_25 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《黑龙江省发展乡镇企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf70e8fb50a9
原文节选
第十五条（节选）　县级以上人民政府按照国家规定设立本级政府乡镇企业发展基金。
转引依据与办理记录
-/
def check_be3312706a53_15 : Rule :=
  ⟨"县级以上人民政府", "国家规定", "设立本级政府乡镇企业发展基金", .direct⟩
theorem rule_be3312706a53_15 (e : Evidence) :
    documented check_be3312706a53_15 e = true ↔ e.sameVersion = true ∧ e.inScope check_be3312706a53_15.matter = .yes ∧
      e.identified check_be3312706a53_15.basis = .yes ∧ e.fits check_be3312706a53_15.matter check_be3312706a53_15.basis = .yes ∧
      condition check_be3312706a53_15.mode e = true ∧ e.performed check_be3312706a53_15.basis check_be3312706a53_15.action = .yes :=
  documented_iff check_be3312706a53_15 e
example : tests check_be3312706a53_15 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《黑龙江省发展乡镇企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf70e8fb50a9
原文节选
第二十九条（节选）　违反本条例第十一条规定的乡镇企业，由乡镇企业行政管理部门会同有关部门依照有关法律、法规处理。
转引依据与办理记录
-/
def check_be3312706a53_29 : Rule :=
  ⟨"违反本条例第十一条规定的乡镇企业，由乡镇企业行政管理部门会同有关部门", "有关法律、法规", "处理", .direct⟩
theorem rule_be3312706a53_29 (e : Evidence) :
    documented check_be3312706a53_29 e = true ↔ e.sameVersion = true ∧ e.inScope check_be3312706a53_29.matter = .yes ∧
      e.identified check_be3312706a53_29.basis = .yes ∧ e.fits check_be3312706a53_29.matter check_be3312706a53_29.basis = .yes ∧
      condition check_be3312706a53_29.mode e = true ∧ e.performed check_be3312706a53_29.basis check_be3312706a53_29.action = .yes :=
  documented_iff check_be3312706a53_29 e
example : tests check_be3312706a53_29 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《黑龙江省发展乡镇企业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf70e8fb50a9
原文节选
第三十条（节选）　违反本条例第十二条规定，迟报、虚报、瞒报、拒报、伪造、篡改统计报表的乡镇企业以及强令乡镇企业违反统计法律法规的直接责任人，由县级以上乡镇企业行政管理部门责令改正，并由有关部门按照统计法律、法规予以处理。
转引依据与办理记录
-/
def check_be3312706a53_30 : Rule :=
  ⟨"违反本条例第十二条规定，迟报、虚报、瞒报、拒报、伪造、篡改统计报表的乡镇企业以及强令乡镇企业违反统计法律法规的直接责任人，由县级以上乡镇企业行政管理部门责令改正，并由有关部门", "统计法律、法规", "予以处理", .direct⟩
theorem rule_be3312706a53_30 (e : Evidence) :
    documented check_be3312706a53_30 e = true ↔ e.sameVersion = true ∧ e.inScope check_be3312706a53_30.matter = .yes ∧
      e.identified check_be3312706a53_30.basis = .yes ∧ e.fits check_be3312706a53_30.matter check_be3312706a53_30.basis = .yes ∧
      condition check_be3312706a53_30.mode e = true ∧ e.performed check_be3312706a53_30.basis check_be3312706a53_30.action = .yes :=
  documented_iff check_be3312706a53_30 e
example : tests check_be3312706a53_30 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《黑龙江省城市民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed3f4191633dd
原文节选
第十二条（节选）　城市人民政府对本条例第九条所列民族企业的贷款，可以根据当地的实际需要和条件予以贴息。
转引依据与办理记录
-/
def check_ffe702c5e8ef_12 : Rule :=
  ⟨"城市人民政府对本条例第九条所列民族企业的贷款，可以", "当地的实际需要和条件", "予以贴息", .direct⟩
theorem rule_ffe702c5e8ef_12 (e : Evidence) :
    documented check_ffe702c5e8ef_12 e = true ↔ e.sameVersion = true ∧ e.inScope check_ffe702c5e8ef_12.matter = .yes ∧
      e.identified check_ffe702c5e8ef_12.basis = .yes ∧ e.fits check_ffe702c5e8ef_12.matter check_ffe702c5e8ef_12.basis = .yes ∧
      condition check_ffe702c5e8ef_12.mode e = true ∧ e.performed check_ffe702c5e8ef_12.basis check_ffe702c5e8ef_12.action = .yes :=
  documented_iff check_ffe702c5e8ef_12 e
example : tests check_ffe702c5e8ef_12 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《黑龙江省奶业条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb813b041533
原文节选
第五十四条（节选）　生羊奶的生产、经营和管理参照本条例执行。
参照依据与可比性记录
-/
def check_0256bb63654b_54 : Rule :=
  ⟨"生羊奶的生产、经营和管理", "本条例", "执行", .reference⟩
theorem rule_0256bb63654b_54 (e : Evidence) :
    documented check_0256bb63654b_54 e = true ↔ e.sameVersion = true ∧ e.inScope check_0256bb63654b_54.matter = .yes ∧
      e.identified check_0256bb63654b_54.basis = .yes ∧ e.fits check_0256bb63654b_54.matter check_0256bb63654b_54.basis = .yes ∧
      condition check_0256bb63654b_54.mode e = true ∧ e.performed check_0256bb63654b_54.basis check_0256bb63654b_54.action = .yes :=
  documented_iff check_0256bb63654b_54 e
example : tests check_0256bb63654b_54 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《黑龙江省实施《中华人民共和国公益事业捐赠法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d760381659
原文节选
第五条（节选）　捐赠人捐赠的款物属于公有财产的，应当按照有关规定办理相关手续。
转引依据与办理记录
-/
def check_7cfc5bd2fa3b_5 : Rule :=
  ⟨"捐赠人捐赠的款物属于公有财产的，应当", "有关规定", "办理相关手续", .direct⟩
theorem rule_7cfc5bd2fa3b_5 (e : Evidence) :
    documented check_7cfc5bd2fa3b_5 e = true ↔ e.sameVersion = true ∧ e.inScope check_7cfc5bd2fa3b_5.matter = .yes ∧
      e.identified check_7cfc5bd2fa3b_5.basis = .yes ∧ e.fits check_7cfc5bd2fa3b_5.matter check_7cfc5bd2fa3b_5.basis = .yes ∧
      condition check_7cfc5bd2fa3b_5.mode e = true ∧ e.performed check_7cfc5bd2fa3b_5.basis check_7cfc5bd2fa3b_5.action = .yes :=
  documented_iff check_7cfc5bd2fa3b_5 e
example : tests check_7cfc5bd2fa3b_5 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《黑龙江省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d259ab11bc
原文节选
第十八条（节选）　向本省引荐台湾资金、技术者，在资金、技术到位后，按照省人民政府及企业所在地人民政府的具体规定给予奖励。
转引依据与办理记录
-/
def check_8c060a090c18_18 : Rule :=
  ⟨"向本省引荐台湾资金、技术者，在资金、技术到位后，", "省人民政府及企业所在地人民政府的具体规定", "给予奖励", .direct⟩
theorem rule_8c060a090c18_18 (e : Evidence) :
    documented check_8c060a090c18_18 e = true ↔ e.sameVersion = true ∧ e.inScope check_8c060a090c18_18.matter = .yes ∧
      e.identified check_8c060a090c18_18.basis = .yes ∧ e.fits check_8c060a090c18_18.matter check_8c060a090c18_18.basis = .yes ∧
      condition check_8c060a090c18_18.mode e = true ∧ e.performed check_8c060a090c18_18.basis check_8c060a090c18_18.action = .yes :=
  documented_iff check_8c060a090c18_18 e
example : tests check_8c060a090c18_18 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《黑龙江省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d259ab11bc
原文节选
第二十二条（节选）　台湾同胞投资者与公民、法人或者其他组织之间发生与投资有关的争议，依照《中华人民共和国台湾同胞投资保护法》第十四条的规定处理。
转引依据与办理记录
-/
def check_8c060a090c18_22 : Rule :=
  ⟨"台湾同胞投资者与公民、法人或者其他组织之间发生与投资有关的争议，", "《中华人民共和国台湾同胞投资保护法》第十四条的规定", "处理", .direct⟩
theorem rule_8c060a090c18_22 (e : Evidence) :
    documented check_8c060a090c18_22 e = true ↔ e.sameVersion = true ∧ e.inScope check_8c060a090c18_22.matter = .yes ∧
      e.identified check_8c060a090c18_22.basis = .yes ∧ e.fits check_8c060a090c18_22.matter check_8c060a090c18_22.basis = .yes ∧
      condition check_8c060a090c18_22.mode e = true ∧ e.performed check_8c060a090c18_22.basis check_8c060a090c18_22.action = .yes :=
  documented_iff check_8c060a090c18_22 e
example : tests check_8c060a090c18_22 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《黑龙江省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec01681a06b5b
原文节选
第九条（节选）　居民委员会新办便民利民生产、生活服务业按照乡镇企业减免税收的规定，给一年减免所得税的照顾。
转引依据与办理记录
-/
def check_caba268d0afc_9 : Rule :=
  ⟨"居民委员会新办便民利民生产、生活服务业", "乡镇企业减免税收的规定", "给一年减免所得税的照顾", .direct⟩
theorem rule_caba268d0afc_9 (e : Evidence) :
    documented check_caba268d0afc_9 e = true ↔ e.sameVersion = true ∧ e.inScope check_caba268d0afc_9.matter = .yes ∧
      e.identified check_caba268d0afc_9.basis = .yes ∧ e.fits check_caba268d0afc_9.matter check_caba268d0afc_9.basis = .yes ∧
      condition check_caba268d0afc_9.mode e = true ∧ e.performed check_caba268d0afc_9.basis check_caba268d0afc_9.action = .yes :=
  documented_iff check_caba268d0afc_9 e
example : tests check_caba268d0afc_9 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《黑龙江省实施《中华人民共和国教师法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840fc840080
原文节选
第二十二条（节选）　各级人民政府应设立教师奖励基金，建立教师奖励制度，依照有关规定对在教育教学工作中取得显著成绩的教师进行奖励。
转引依据与办理记录
-/
def check_34ed1c097421_22 : Rule :=
  ⟨"各级人民政府应设立教师奖励基金，建立教师奖励制度，", "有关规定", "对在教育教学工作中取得显著成绩的教师进行奖励", .direct⟩
theorem rule_34ed1c097421_22 (e : Evidence) :
    documented check_34ed1c097421_22 e = true ↔ e.sameVersion = true ∧ e.inScope check_34ed1c097421_22.matter = .yes ∧
      e.identified check_34ed1c097421_22.basis = .yes ∧ e.fits check_34ed1c097421_22.matter check_34ed1c097421_22.basis = .yes ∧
      condition check_34ed1c097421_22.mode e = true ∧ e.performed check_34ed1c097421_22.basis check_34ed1c097421_22.action = .yes :=
  documented_iff check_34ed1c097421_22 e
example : tests check_34ed1c097421_22 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《黑龙江省实施《中华人民共和国教师法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840fc840080
原文节选
第三十五条（节选）　教师不服行政机关的处理决定，可以依照《行政复议法》、《中华人民共和国行政诉讼法》的有关规定，依法提起复议、诉讼。
转引依据与办理记录
-/
def check_34ed1c097421_35 : Rule :=
  ⟨"教师不服行政机关的处理决定，可以", "《行政复议法》、《中华人民共和国行政诉讼法》的有关规定", "依法提起复议、诉讼", .direct⟩
theorem rule_34ed1c097421_35 (e : Evidence) :
    documented check_34ed1c097421_35 e = true ↔ e.sameVersion = true ∧ e.inScope check_34ed1c097421_35.matter = .yes ∧
      e.identified check_34ed1c097421_35.basis = .yes ∧ e.fits check_34ed1c097421_35.matter check_34ed1c097421_35.basis = .yes ∧
      condition check_34ed1c097421_35.mode e = true ∧ e.performed check_34ed1c097421_35.basis check_34ed1c097421_35.action = .yes :=
  documented_iff check_34ed1c097421_35 e
example : tests check_34ed1c097421_35 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《黑龙江省实施《中华人民共和国教师法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840fc840080
原文节选
第三十六条（节选）　学校和其他教育机构中的教育教学辅助人员，可以参照本条例有关规定执行。
参照依据与可比性记录
-/
def check_34ed1c097421_36 : Rule :=
  ⟨"学校和其他教育机构中的教育教学辅助人员，可以", "本条例有关规定", "执行", .reference⟩
theorem rule_34ed1c097421_36 (e : Evidence) :
    documented check_34ed1c097421_36 e = true ↔ e.sameVersion = true ∧ e.inScope check_34ed1c097421_36.matter = .yes ∧
      e.identified check_34ed1c097421_36.basis = .yes ∧ e.fits check_34ed1c097421_36.matter check_34ed1c097421_36.basis = .yes ∧
      condition check_34ed1c097421_36.mode e = true ∧ e.performed check_34ed1c097421_36.basis check_34ed1c097421_36.action = .yes :=
  documented_iff check_34ed1c097421_36 e
example : tests check_34ed1c097421_36 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《黑龙江省实施《中华人民共和国红十字会法》条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d25fa611c0
原文节选
第十五条（节选）　红十字标志具有保护作用和标明作用，标志的使用应按照《中华人民共和国红十字标志使用办法》执行。
转引依据与办理记录
-/
def check_bc1c7fcb64f3_15 : Rule :=
  ⟨"红十字标志具有保护作用和标明作用，标志的使用应", "《中华人民共和国红十字标志使用办法》", "执行", .direct⟩
theorem rule_bc1c7fcb64f3_15 (e : Evidence) :
    documented check_bc1c7fcb64f3_15 e = true ↔ e.sameVersion = true ∧ e.inScope check_bc1c7fcb64f3_15.matter = .yes ∧
      e.identified check_bc1c7fcb64f3_15.basis = .yes ∧ e.fits check_bc1c7fcb64f3_15.matter check_bc1c7fcb64f3_15.basis = .yes ∧
      condition check_bc1c7fcb64f3_15.mode e = true ∧ e.performed check_bc1c7fcb64f3_15.basis check_bc1c7fcb64f3_15.action = .yes :=
  documented_iff check_bc1c7fcb64f3_15 e
example : tests check_bc1c7fcb64f3_15 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《黑龙江省审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2
原文节选
第三条（节选）　财政收支，是指依照《中华人民共和国预算法》和国家其他有关规定，纳入预算管理的收入和支出以及预算外资金的收入和支出。
转引依据与办理记录
-/
def check_b8b5bce993c6_3 : Rule :=
  ⟨"财政收支，是指", "《中华人民共和国预算法》和国家其他有关规定", "纳入预算管理的收入和支出以及预算外资金的收入和支出", .direct⟩
theorem rule_b8b5bce993c6_3 (e : Evidence) :
    documented check_b8b5bce993c6_3 e = true ↔ e.sameVersion = true ∧ e.inScope check_b8b5bce993c6_3.matter = .yes ∧
      e.identified check_b8b5bce993c6_3.basis = .yes ∧ e.fits check_b8b5bce993c6_3.matter check_b8b5bce993c6_3.basis = .yes ∧
      condition check_b8b5bce993c6_3.mode e = true ∧ e.performed check_b8b5bce993c6_3.basis check_b8b5bce993c6_3.action = .yes :=
  documented_iff check_b8b5bce993c6_3 e
example : tests check_b8b5bce993c6_3 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《黑龙江省审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284041927fc2
原文节选
第二十四条（节选）　审计机关按照国家规定，对负有经济责任的领导干部的任期经济责任进行审计。
转引依据与办理记录
-/
def check_b8b5bce993c6_24 : Rule :=
  ⟨"审计机关", "国家规定", "对负有经济责任的领导干部的任期经济责任进行审计", .direct⟩
theorem rule_b8b5bce993c6_24 (e : Evidence) :
    documented check_b8b5bce993c6_24 e = true ↔ e.sameVersion = true ∧ e.inScope check_b8b5bce993c6_24.matter = .yes ∧
      e.identified check_b8b5bce993c6_24.basis = .yes ∧ e.fits check_b8b5bce993c6_24.matter check_b8b5bce993c6_24.basis = .yes ∧
      condition check_b8b5bce993c6_24.mode e = true ∧ e.performed check_b8b5bce993c6_24.basis check_b8b5bce993c6_24.action = .yes :=
  documented_iff check_b8b5bce993c6_24 e
example : tests check_b8b5bce993c6_24 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《黑龙江省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec03d47bd73d9
原文节选
第十六条（节选）　技术合同需要变更和解除的，按照《中华人民共和国合同法》的规定办理。
转引依据与办理记录
-/
def check_67b1e7f64844_16 : Rule :=
  ⟨"技术合同需要变更和解除的，", "《中华人民共和国合同法》的规定", "办理", .direct⟩
theorem rule_67b1e7f64844_16 (e : Evidence) :
    documented check_67b1e7f64844_16 e = true ↔ e.sameVersion = true ∧ e.inScope check_67b1e7f64844_16.matter = .yes ∧
      e.identified check_67b1e7f64844_16.basis = .yes ∧ e.fits check_67b1e7f64844_16.matter check_67b1e7f64844_16.basis = .yes ∧
      condition check_67b1e7f64844_16.mode e = true ∧ e.performed check_67b1e7f64844_16.basis check_67b1e7f64844_16.action = .yes :=
  documented_iff check_67b1e7f64844_16 e
example : tests check_67b1e7f64844_16 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《黑龙江省民族乡条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e39064492
原文节选
第四条（节选）　民族乡应按照社会主义市场经济体制的要求，加快改革开放步伐，发展多种经济成份，促进生产力发展，不断提高少数民族群众的生活水平。
转引依据与办理记录
-/
def check_8d80eb2d91e9_4 : Rule :=
  ⟨"民族乡应", "社会主义市场经济体制的要求", "加快改革开放步伐，发展多种经济成份，促进生产力发展，不断提高少数民族群众的生活水平", .direct⟩
theorem rule_8d80eb2d91e9_4 (e : Evidence) :
    documented check_8d80eb2d91e9_4 e = true ↔ e.sameVersion = true ∧ e.inScope check_8d80eb2d91e9_4.matter = .yes ∧
      e.identified check_8d80eb2d91e9_4.basis = .yes ∧ e.fits check_8d80eb2d91e9_4.matter check_8d80eb2d91e9_4.basis = .yes ∧
      condition check_8d80eb2d91e9_4.mode e = true ∧ e.performed check_8d80eb2d91e9_4.basis check_8d80eb2d91e9_4.action = .yes :=
  documented_iff check_8d80eb2d91e9_4 e
example : tests check_8d80eb2d91e9_4 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《黑龙江省民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842ce4a0249
原文节选
第十五条（节选）　少数民族成份的确定和变更，按照国家有关规定执行。
转引依据与办理记录
-/
def check_a82d1d841bfd_15 : Rule :=
  ⟨"少数民族成份的确定和变更，", "国家有关规定", "执行", .direct⟩
theorem rule_a82d1d841bfd_15 (e : Evidence) :
    documented check_a82d1d841bfd_15 e = true ↔ e.sameVersion = true ∧ e.inScope check_a82d1d841bfd_15.matter = .yes ∧
      e.identified check_a82d1d841bfd_15.basis = .yes ∧ e.fits check_a82d1d841bfd_15.matter check_a82d1d841bfd_15.basis = .yes ∧
      condition check_a82d1d841bfd_15.mode e = true ∧ e.performed check_a82d1d841bfd_15.basis check_a82d1d841bfd_15.action = .yes :=
  documented_iff check_a82d1d841bfd_15 e
example : tests check_a82d1d841bfd_15 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《黑龙江省民族教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842ce4a0249
原文节选
第三十六条（节选）　民族幼儿园(班)的建设和管理，参照本条例执行。
参照依据与可比性记录
-/
def check_a82d1d841bfd_36 : Rule :=
  ⟨"民族幼儿园(班)的建设和管理，", "本条例", "执行", .reference⟩
theorem rule_a82d1d841bfd_36 (e : Evidence) :
    documented check_a82d1d841bfd_36 e = true ↔ e.sameVersion = true ∧ e.inScope check_a82d1d841bfd_36.matter = .yes ∧
      e.identified check_a82d1d841bfd_36.basis = .yes ∧ e.fits check_a82d1d841bfd_36.matter check_a82d1d841bfd_36.basis = .yes ∧
      condition check_a82d1d841bfd_36.mode e = true ∧ e.performed check_a82d1d841bfd_36.basis check_a82d1d841bfd_36.action = .yes :=
  documented_iff check_a82d1d841bfd_36 e
example : tests check_a82d1d841bfd_36 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《黑龙江省涉案物价格鉴证条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed499ebb83e34
原文节选
第三十一条（节选）　对案件涉及的有偿服务进行的价格鉴证，参照本条例执行。
参照依据与可比性记录
-/
def check_70c73e77f330_31 : Rule :=
  ⟨"对案件涉及的有偿服务进行的价格鉴证，", "本条例", "执行", .reference⟩
theorem rule_70c73e77f330_31 (e : Evidence) :
    documented check_70c73e77f330_31 e = true ↔ e.sameVersion = true ∧ e.inScope check_70c73e77f330_31.matter = .yes ∧
      e.identified check_70c73e77f330_31.basis = .yes ∧ e.fits check_70c73e77f330_31.matter check_70c73e77f330_31.basis = .yes ∧
      condition check_70c73e77f330_31.mode e = true ∧ e.performed check_70c73e77f330_31.basis check_70c73e77f330_31.action = .yes :=
  documented_iff check_70c73e77f330_31 e
example : tests check_70c73e77f330_31 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《黑龙江省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4d260c94293
原文节选
第十六条（节选）　涉及古树名木的，应当按照法律、法规的有关规定执行。
转引依据与办理记录
-/
def check_6609f2a8cf6b_16 : Rule :=
  ⟨"涉及古树名木的，应当", "法律、法规的有关规定", "执行", .direct⟩
theorem rule_6609f2a8cf6b_16 (e : Evidence) :
    documented check_6609f2a8cf6b_16 e = true ↔ e.sameVersion = true ∧ e.inScope check_6609f2a8cf6b_16.matter = .yes ∧
      e.identified check_6609f2a8cf6b_16.basis = .yes ∧ e.fits check_6609f2a8cf6b_16.matter check_6609f2a8cf6b_16.basis = .yes ∧
      condition check_6609f2a8cf6b_16.mode e = true ∧ e.performed check_6609f2a8cf6b_16.basis check_6609f2a8cf6b_16.action = .yes :=
  documented_iff check_6609f2a8cf6b_16 e
example : tests check_6609f2a8cf6b_16 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《黑龙江省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6928c25b7
原文节选
第十六条（节选）　科协机关工作人员参照国家公务员制度实施管理。
参照依据与可比性记录
-/
def check_c65493e8105c_16 : Rule :=
  ⟨"科协机关工作人员", "国家公务员制度", "实施管理", .reference⟩
theorem rule_c65493e8105c_16 (e : Evidence) :
    documented check_c65493e8105c_16 e = true ↔ e.sameVersion = true ∧ e.inScope check_c65493e8105c_16.matter = .yes ∧
      e.identified check_c65493e8105c_16.basis = .yes ∧ e.fits check_c65493e8105c_16.matter check_c65493e8105c_16.basis = .yes ∧
      condition check_c65493e8105c_16.mode e = true ∧ e.performed check_c65493e8105c_16.basis check_c65493e8105c_16.action = .yes :=
  documented_iff check_c65493e8105c_16 e
example : tests check_c65493e8105c_16 =
    [true, false, false, false, false, false, false, true, true, false, false] := by rfl

/- 《黑龙江省绿色食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d263ae08c23b8
原文节选
第十二条（节选）　证书有效期满，标志使用人应当按照国家规定提出续展申请。
转引依据与办理记录
-/
def check_b37d833d52df_12 : Rule :=
  ⟨"证书有效期满，标志使用人应当", "国家规定", "提出续展申请", .direct⟩
theorem rule_b37d833d52df_12 (e : Evidence) :
    documented check_b37d833d52df_12 e = true ↔ e.sameVersion = true ∧ e.inScope check_b37d833d52df_12.matter = .yes ∧
      e.identified check_b37d833d52df_12.basis = .yes ∧ e.fits check_b37d833d52df_12.matter check_b37d833d52df_12.basis = .yes ∧
      condition check_b37d833d52df_12.mode e = true ∧ e.performed check_b37d833d52df_12.basis check_b37d833d52df_12.action = .yes :=
  documented_iff check_b37d833d52df_12 e
example : tests check_b37d833d52df_12 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《黑龙江省边境经济合作区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d851121748
原文节选
第十三条（节选）　合作区内国有土地使用权实行出让、转让、出租、抵押制度，依照土地管理法律、法规的有关规定办理。
转引依据与办理记录
-/
def check_dbb87c3a9025_13 : Rule :=
  ⟨"合作区内国有土地使用权实行出让、转让、出租、抵押制度，", "土地管理法律、法规的有关规定", "办理", .direct⟩
theorem rule_dbb87c3a9025_13 (e : Evidence) :
    documented check_dbb87c3a9025_13 e = true ↔ e.sameVersion = true ∧ e.inScope check_dbb87c3a9025_13.matter = .yes ∧
      e.identified check_dbb87c3a9025_13.basis = .yes ∧ e.fits check_dbb87c3a9025_13.matter check_dbb87c3a9025_13.basis = .yes ∧
      condition check_dbb87c3a9025_13.mode e = true ∧ e.performed check_dbb87c3a9025_13.basis check_dbb87c3a9025_13.action = .yes :=
  documented_iff check_dbb87c3a9025_13 e
example : tests check_dbb87c3a9025_13 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement

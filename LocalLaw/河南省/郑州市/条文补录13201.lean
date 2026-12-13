import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《郑州市不动产登记服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f018210f19a222918
原文节选
第十一条（节选）　申请人申请办理不动产登记，非实质性申请材料存在欠缺或者瑕疵，申请人书面承诺在规定期限内补齐或者补正的，不动产登记机构应当先行容缺受理。
完整前件与应办分支
-/
def check_6aed884532a2_11 : Rule :=
  ⟨"申请人申请办理不动产登记，非实质性申请材料存在欠缺或者瑕疵，申请人书面承诺在规定期限内补齐或者补正的", "不动产登记机构应当先行容缺受理", .duty⟩
theorem rule_6aed884532a2_11 (e : Evidence) :
    applyRule check_6aed884532a2_11 e = result check_6aed884532a2_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6aed884532a2_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6aed884532a2_11.response = .yes :=
  triggered_iff check_6aed884532a2_11 e
example : tests check_6aed884532a2_11 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《郑州市劳动用工条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d80d381704
原文节选
第三十三条（节选）　用人单位安排实行不定时工作制的劳动者在法定休假节日工作的，按照本条例第三十二条第二款规定的计算基数支付劳动者不低于工资百分之三百的劳动报酬。
完整前件与适用依据分支
-/
def check_2dff372d98cb_33 : Rule :=
  ⟨"用人单位安排实行不定时工作制的劳动者在法定休假节日工作的", "按照本条例第三十二条第二款规定的计算基数支付劳动者不低于工资百分之三百的劳动报酬", .referral⟩
theorem rule_2dff372d98cb_33 (e : Evidence) :
    applyRule check_2dff372d98cb_33 e = result check_2dff372d98cb_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2dff372d98cb_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2dff372d98cb_33.response = .yes :=
  triggered_iff check_2dff372d98cb_33 e
example : tests check_2dff372d98cb_33 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《郑州市古树名木及古树后备资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d5065a76f0a87
原文节选
第二条（节选）　文物、林业等法律法规另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_c7ab1e3d7b23_2 : Rule :=
  ⟨"文物、林业等法律法规另有规定的", "从其规定", .referral⟩
theorem rule_c7ab1e3d7b23_2 (e : Evidence) :
    applyRule check_c7ab1e3d7b23_2 e = result check_c7ab1e3d7b23_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c7ab1e3d7b23_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c7ab1e3d7b23_2.response = .yes :=
  triggered_iff check_c7ab1e3d7b23_2 e
example : tests check_c7ab1e3d7b23_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《郑州市城市公有房屋管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a81afe135191c
原文节选
第三十六条（节选）　费用由承租人全部承担或部分承担的，承租人不再承租时，承租人承担的费用由承租人与出租人或新承租人协商处理。
完整前件与排除分支
-/
def check_412aa4014a8c_36 : Rule :=
  ⟨"费用由承租人全部承担或部分承担的", "承租人不再承租时，承租人承担的费用由承租人与出租人或新承租人协商处理", .exclusion⟩
theorem rule_412aa4014a8c_36 (e : Evidence) :
    applyRule check_412aa4014a8c_36 e = result check_412aa4014a8c_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_412aa4014a8c_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_412aa4014a8c_36.response = .yes :=
  triggered_iff check_412aa4014a8c_36 e
example : tests check_412aa4014a8c_36 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《郑州市城市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8c881971f2c
原文节选
第三十四条（节选）　无法确认各方当事人的过错的，由各方当事人共同承担。
完整前件与指定办理分支
-/
def check_aa2dbb1b1725_34 : Rule :=
  ⟨"无法确认各方当事人的过错的", "由各方当事人共同承担", .assignment⟩
theorem rule_aa2dbb1b1725_34 (e : Evidence) :
    applyRule check_aa2dbb1b1725_34 e = result check_aa2dbb1b1725_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_aa2dbb1b1725_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_aa2dbb1b1725_34.response = .yes :=
  triggered_iff check_aa2dbb1b1725_34 e
example : tests check_aa2dbb1b1725_34 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《郑州市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d48c8d1399
原文节选
第十六条（节选）　企业辞退、处分职工，工会认为不适当的，有权提出意见。
完整前件与行权分支
-/
def check_f4fa7755f77a_16 : Rule :=
  ⟨"企业辞退、处分职工，工会认为不适当的", "有权提出意见", .right⟩
theorem rule_f4fa7755f77a_16 (e : Evidence) :
    applyRule check_f4fa7755f77a_16 e = result check_f4fa7755f77a_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f4fa7755f77a_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f4fa7755f77a_16.response = .yes :=
  triggered_iff check_f4fa7755f77a_16 e
example : tests check_f4fa7755f77a_16 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《郑州市确定土地权属条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284884950791
原文节选
第五条（节选）　1987年1月1日《土地管理法》实施以前，土地权属争议已经县级以上人民政府或人民法院按当时的有关政策和规定处理或判决的，依据处理决定或判决确定土地权属。
完整前件与适用依据分支
-/
def check_3a24525bf72e_5 : Rule :=
  ⟨"1987年1月1日《土地管理法》实施以前，土地权属争议已经县级以上人民政府或人民法院按当时的有关政策和规定处理或判决的", "依据处理决定或判决确定土地权属", .referral⟩
theorem rule_3a24525bf72e_5 (e : Evidence) :
    applyRule check_3a24525bf72e_5 e = result check_3a24525bf72e_5.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3a24525bf72e_5.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3a24525bf72e_5.response = .yes :=
  triggered_iff check_3a24525bf72e_5 e
example : tests check_3a24525bf72e_5 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《郑州市确定土地权属条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284884950791
原文节选
第二十七条（节选）　使用国有土地的单位由于撤销、歇业、破产、合并、兼并、迁转等原因发生土地使用者变更的，按符合规定的变更手续确认土地使用权。
完整前件与适用依据分支
-/
def check_3a24525bf72e_27 : Rule :=
  ⟨"使用国有土地的单位由于撤销、歇业、破产、合并、兼并、迁转等原因发生土地使用者变更的", "按符合规定的变更手续确认土地使用权", .referral⟩
theorem rule_3a24525bf72e_27 (e : Evidence) :
    applyRule check_3a24525bf72e_27 e = result check_3a24525bf72e_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3a24525bf72e_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3a24525bf72e_27.response = .yes :=
  triggered_iff check_3a24525bf72e_27 e
example : tests check_3a24525bf72e_27 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《郑州市确定土地权属条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284884950791
原文节选
第四十五条（节选）　对乡（镇）、村办企事业单位使用的农民集体土地，清查非农业建设用地时，已作过处理的，按处理决定确认土地使用权。
完整前件与适用依据分支
-/
def check_3a24525bf72e_45 : Rule :=
  ⟨"对乡（镇）、村办企事业单位使用的农民集体土地，清查非农业建设用地时，已作过处理的", "按处理决定确认土地使用权", .referral⟩
theorem rule_3a24525bf72e_45 (e : Evidence) :
    applyRule check_3a24525bf72e_45 e = result check_3a24525bf72e_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3a24525bf72e_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3a24525bf72e_45.response = .yes :=
  triggered_iff check_3a24525bf72e_45 e
example : tests check_3a24525bf72e_45 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《郑州市确定土地权属条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284884950791
原文节选
第五十五条（节选）　对申请确权的单位或个人，经土地管理部门审查认定权属合法、界址清楚、面积准确、用途合理的，由市、县（市）人民政府颁发土地所有权证或土地使用权证。
完整前件与指定办理分支
-/
def check_3a24525bf72e_55 : Rule :=
  ⟨"对申请确权的单位或个人，经土地管理部门审查认定权属合法、界址清楚、面积准确、用途合理的", "由市、县（市）人民政府颁发土地所有权证或土地使用权证", .assignment⟩
theorem rule_3a24525bf72e_55 (e : Evidence) :
    applyRule check_3a24525bf72e_55 e = result check_3a24525bf72e_55.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3a24525bf72e_55.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3a24525bf72e_55.response = .yes :=
  triggered_iff check_3a24525bf72e_55 e
example : tests check_3a24525bf72e_55 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《郑州市确定土地权属条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284884950791
原文节选
第五十六条（节选）　土地权属争议涉及行政区域边界争议的，按国务院发布的《行政区域边界争议处理条例》处理。
完整前件与适用依据分支
-/
def check_3a24525bf72e_56 : Rule :=
  ⟨"土地权属争议涉及行政区域边界争议的", "按国务院发布的《行政区域边界争议处理条例》处理", .referral⟩
theorem rule_3a24525bf72e_56 (e : Evidence) :
    applyRule check_3a24525bf72e_56 e = result check_3a24525bf72e_56.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3a24525bf72e_56.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3a24525bf72e_56.response = .yes :=
  triggered_iff check_3a24525bf72e_56 e
example : tests check_3a24525bf72e_56 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《郑州市集会游行示威规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844c35b042d
原文节选
第三十六条（节选）　本规定与国家法律、法规和河南省人大常务委员会制定的地方性法规相抵触的，依照国家法律、法规和省制定的地方性法规执行。
完整前件与适用依据分支
-/
def check_7acf1d803c0b_36 : Rule :=
  ⟨"本规定与国家法律、法规和河南省人大常务委员会制定的地方性法规相抵触的", "依照国家法律、法规和省制定的地方性法规执行", .referral⟩
theorem rule_7acf1d803c0b_36 (e : Evidence) :
    applyRule check_7acf1d803c0b_36 e = result check_7acf1d803c0b_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7acf1d803c0b_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7acf1d803c0b_36.response = .yes :=
  triggered_iff check_7acf1d803c0b_36 e
example : tests check_7acf1d803c0b_36 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

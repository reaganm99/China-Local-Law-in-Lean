import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《广元市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c0010d457cc4
原文节选
第十九条（节选）　市、县（区）人民政府及其有关部门应当依法履行在招商引资、与社会资本合作等活动中对市场主体依法作出的政策承诺，不得违法违规承诺优惠条件；
义务与禁止
-/
def check_d8e580e6f49d_19 : Branch := ⟨.db, "", "市、县（区）人民政府及其有关部门", "依法履行在招商引资、与社会资本合作等活动中对市场主体依法作出的政策承诺", "违法违规承诺优惠条件"⟩
theorem rule_d8e580e6f49d_19 (e) :
    evaluate check_d8e580e6f49d_19 e = .opposed ↔ Violated check_d8e580e6f49d_19 e :=
  conflict_iff _ _
example : tests check_d8e580e6f49d_19 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广元市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c0010d457cc4
原文节选
第三十八条（节选）　采用非强制性手段能够达到行政管理目的的，不得实施行政强制；
分句条件禁止
-/
def check_d8e580e6f49d_38 : Branch := ⟨.b, "采用非强制性手段能够达到行政管理目的的", "", "实施行政强制", ""⟩
theorem rule_d8e580e6f49d_38 (e) :
    evaluate check_d8e580e6f49d_38 e = .opposed ↔ Violated check_d8e580e6f49d_38 e :=
  conflict_iff _ _
example : tests check_d8e580e6f49d_38 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广元市剑门蜀道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7555c2661cd3
原文节选
第十四条（节选）　确需从事建设活动的，应当符合保护规划要求，并依法履行报批手续。
条件下的两项义务
-/
def check_d683bfa29475_14 : Branch := ⟨.dd, "确需从事建设活动的", "", "符合保护规划要求", "依法履行报批手续"⟩
theorem rule_d683bfa29475_14 (e) :
    evaluate check_d683bfa29475_14 e = .opposed ↔ Violated check_d683bfa29475_14 e :=
  conflict_iff _ _
example : tests check_d683bfa29475_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广元市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b320e5de1974
原文节选
第十八条（节选）　建设单位应当按照批准的建设项目附属绿化工程设计方案组织施工，不得擅自降低绿地率指标。
义务与禁止
-/
def check_861956b7227f_18 : Branch := ⟨.db, "", "建设单位", "按照批准的建设项目附属绿化工程设计方案组织施工", "擅自降低绿地率指标"⟩
theorem rule_861956b7227f_18 (e) :
    evaluate check_861956b7227f_18 e = .opposed ↔ Violated check_861956b7227f_18 e :=
  conflict_iff _ _
example : tests check_861956b7227f_18 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广元市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b320e5de1974
原文节选
第二十一条（节选）　任何单位和个人不得擅自占用居住区附属绿地、改变绿地用途，不得将居住区附属绿地划归个人使用。
两项禁止
-/
def check_861956b7227f_21 : Branch := ⟨.bb, "", "任何单位和个人", "擅自占用居住区附属绿地、改变绿地用途", "将居住区附属绿地划归个人使用"⟩
theorem rule_861956b7227f_21 (e) :
    evaluate check_861956b7227f_21 e = .opposed ↔ Violated check_861956b7227f_21 e :=
  conflict_iff _ _
example : tests check_861956b7227f_21 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广元市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6675b93f94
原文节选
第十七条（节选）　设施污损、陈旧或存在安全隐患的，应当及时清洗、修复、拆除或更换。
分句条件义务
-/
def check_76ff025e8a28_17 : Branch := ⟨.d, "设施污损、陈旧或存在安全隐患的", "", "及时清洗、修复、拆除或更换", ""⟩
theorem rule_76ff025e8a28_17 (e) :
    evaluate check_76ff025e8a28_17 e = .opposed ↔ Violated check_76ff025e8a28_17 e :=
  conflict_iff _ _
example : tests check_76ff025e8a28_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广元市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6675b93f94
原文节选
第二十三条（节选）　设置电子显示屏、霓虹灯等发光材质广告设施的，应当符合户外广告设置规划和有关技术规范，不得影响交通安全和居民生活。
条件下的义务与禁止
-/
def check_76ff025e8a28_23 : Branch := ⟨.db, "设置电子显示屏、霓虹灯等发光材质广告设施的", "", "符合户外广告设置规划和有关技术规范", "影响交通安全和居民生活"⟩
theorem rule_76ff025e8a28_23 (e) :
    evaluate check_76ff025e8a28_23 e = .opposed ↔ Violated check_76ff025e8a28_23 e :=
  conflict_iff _ _
example : tests check_76ff025e8a28_23 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广元市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6675b93f94
原文节选
第四十六条（节选）　新区开发、住宅小区建设、旧城改造或大型公用建筑建设时，应当依照规定配套建设公共厕所、生活垃圾分类收集和处理等环境卫生设施，并与主体工程同时设计、同时施工、同时验收、同时使用。
条件下的两项义务
-/
def check_76ff025e8a28_46 : Branch := ⟨.dd, "新区开发、住宅小区建设、旧城改造或大型公用建筑建设时", "", "依照规定配套建设公共厕所、生活垃圾分类收集和处理等环境卫生设施", "与主体工程同时设计、同时施工、同时验收、同时使用"⟩
theorem rule_76ff025e8a28_46 (e) :
    evaluate check_76ff025e8a28_46 e = .opposed ↔ Violated check_76ff025e8a28_46 e :=
  conflict_iff _ _
example : tests check_76ff025e8a28_46 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广元市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba77c766f0b1f
原文节选
第十六条（节选）　建设单位应当按照海绵城市建设相关标准和技术规范组织实施项目建设，不得降低海绵城市建设管控的指标要求和海绵城市设施的建设标准。
义务与禁止
-/
def check_f0810309e45a_16 : Branch := ⟨.db, "", "建设单位", "按照海绵城市建设相关标准和技术规范组织实施项目建设", "降低海绵城市建设管控的指标要求和海绵城市设施的建设标准"⟩
theorem rule_f0810309e45a_16 (e) :
    evaluate check_f0810309e45a_16 e = .opposed ↔ Violated check_f0810309e45a_16 e :=
  conflict_iff _ _
example : tests check_f0810309e45a_16 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《广元市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba77c766f0b1f
原文节选
第十七条（节选）　建设项目的海绵城市设施未经验收或者验收不合格的，不得交付使用。
分句条件禁止
-/
def check_f0810309e45a_17 : Branch := ⟨.b, "建设项目的海绵城市设施未经验收或者验收不合格的", "", "交付使用", ""⟩
theorem rule_f0810309e45a_17 (e) :
    evaluate check_f0810309e45a_17 e = .opposed ↔ Violated check_f0810309e45a_17 e :=
  conflict_iff _ _
example : tests check_f0810309e45a_17 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广元市皇泽寺和千佛崖摩崖造像保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b7a338534f2
原文节选
第十一条（节选）　确需变更的，应当按原批准程序报批。
分句条件义务
-/
def check_c754e6bd564d_11 : Branch := ⟨.d, "确需变更的", "", "按原批准程序报批", ""⟩
theorem rule_c754e6bd564d_11 (e) :
    evaluate check_c754e6bd564d_11 e = .opposed ↔ Violated check_c754e6bd564d_11 e :=
  conflict_iff _ _
example : tests check_c754e6bd564d_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广元市红色革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769287848f211e
原文节选
第二十二条（节选）　未经批准的，不得开工建设。
分句条件禁止
-/
def check_51abef99a56e_22 : Branch := ⟨.b, "未经批准的", "", "开工建设", ""⟩
theorem rule_51abef99a56e_22 (e) :
    evaluate check_51abef99a56e_22 e = .opposed ↔ Violated check_51abef99a56e_22 e :=
  conflict_iff _ _
example : tests check_51abef99a56e_22 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《广元市红色革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769287848f211e
原文节选
第二十九条（节选）　可移动代表性实物被盗、被抢或者丢失的，应当立即向公安机关报案，并同时向当地文物主管部门报告。
条件下的两项义务
-/
def check_51abef99a56e_29 : Branch := ⟨.dd, "可移动代表性实物被盗、被抢或者丢失的", "", "立即向公安机关报案", "同时向当地文物主管部门报告"⟩
theorem rule_51abef99a56e_29 (e) :
    evaluate check_51abef99a56e_29 e = .opposed ↔ Violated check_51abef99a56e_29 e :=
  conflict_iff _ _
example : tests check_51abef99a56e_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement

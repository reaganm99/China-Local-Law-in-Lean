import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《湖南省农业环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612888b8ad3fce
原文节选
第二条（节选）　本条例所称农业环境，是指影响农业生物生存、发展的各种天然和经过人工改造的自然因素的总体。
地方用语在完整释义下的个案归类
-/
def check_0da9261f43f9_2 : Rule :=
  ⟨"农业环境", "影响农业生物生存、发展的各种天然和经过人工改造的自然因素的总体"⟩
theorem rule_0da9261f43f9_2 (e : Review) :
    assess check_0da9261f43f9_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0da9261f43f9_2.term = .yes ∧
      ((e.description check_0da9261f43f9_2.meaning = .yes ∧ e.usage check_0da9261f43f9_2.term = .no) ∨
       (e.description check_0da9261f43f9_2.meaning = .no ∧ e.usage check_0da9261f43f9_2.term = .yes)) :=
  conflict_iff check_0da9261f43f9_2 e
example : tests check_0da9261f43f9_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《湖南省城镇划拨土地使用权管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768909ba9008b0
原文节选
第二条（节选）　本条例所称城镇划拨土地使用权（以下简称划拨土地使用权），是指经县级以上人民政府依法批准，土地使用者缴纳补偿、安置等费用后取得的或者无偿取得的城镇国有土地使用权。
地方用语在完整释义下的个案归类
-/
def check_76d5e200440f_2 : Rule :=
  ⟨"城镇划拨土地使用权（以下简称划拨土地使用权）", "经县级以上人民政府依法批准，土地使用者缴纳补偿、安置等费用后取得的或者无偿取得的城镇国有土地使用权"⟩
theorem rule_76d5e200440f_2 (e : Review) :
    assess check_76d5e200440f_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_76d5e200440f_2.term = .yes ∧
      ((e.description check_76d5e200440f_2.meaning = .yes ∧ e.usage check_76d5e200440f_2.term = .no) ∨
       (e.description check_76d5e200440f_2.meaning = .no ∧ e.usage check_76d5e200440f_2.term = .yes)) :=
  conflict_iff check_76d5e200440f_2 e
example : tests check_76d5e200440f_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《湖南省外来物种管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017693950f2817d4
原文节选
第三十五条（节选）　本条例所称引入，是指单位或者个人以推广试验、科学研究、教学等为目的，引进外来物种的行为。
地方用语在完整释义下的个案归类
-/
def check_a23e6517915b_35 : Rule :=
  ⟨"引入", "单位或者个人以推广试验、科学研究、教学等为目的，引进外来物种的行为"⟩
theorem rule_a23e6517915b_35 (e : Review) :
    assess check_a23e6517915b_35 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_a23e6517915b_35.term = .yes ∧
      ((e.description check_a23e6517915b_35.meaning = .yes ∧ e.usage check_a23e6517915b_35.term = .no) ∨
       (e.description check_a23e6517915b_35.meaning = .no ∧ e.usage check_a23e6517915b_35.term = .yes)) :=
  conflict_iff check_a23e6517915b_35 e
example : tests check_a23e6517915b_35 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《湖南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189069b23b644c8
原文节选
第三条（节选）　本条例所称建筑经营活动，是指建设工程的勘察、设计、施工、质量试验检测、监理、咨询服务以及建筑构配件的生产、交易活动。
地方用语在完整释义下的个案归类
-/
def check_67368b9b6757_3 : Rule :=
  ⟨"建筑经营活动", "建设工程的勘察、设计、施工、质量试验检测、监理、咨询服务以及建筑构配件的生产、交易活动"⟩
theorem rule_67368b9b6757_3 (e : Review) :
    assess check_67368b9b6757_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_67368b9b6757_3.term = .yes ∧
      ((e.description check_67368b9b6757_3.meaning = .yes ∧ e.usage check_67368b9b6757_3.term = .no) ∨
       (e.description check_67368b9b6757_3.meaning = .no ∧ e.usage check_67368b9b6757_3.term = .yes)) :=
  conflict_iff check_67368b9b6757_3 e
example : tests check_67368b9b6757_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《湖南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128816b993aa7
原文节选
第三条（节选）　本条例所称建设工程勘察(以下简称勘察)，是指依据工程建设项目的目标，查明并分析、评价建设场地和有关范围内的地质地理环境特征和岩土工程条件，编制建设项目所需的勘察文件，并提供相关服务的活动。
地方用语在完整释义下的个案归类
-/
def check_3a45e4edce13_3 : Rule :=
  ⟨"建设工程勘察(以下简称勘察)", "依据工程建设项目的目标，查明并分析、评价建设场地和有关范围内的地质地理环境特征和岩土工程条件，编制建设项目所需的勘察文件，并提供相关服务的活动"⟩
theorem rule_3a45e4edce13_3 (e : Review) :
    assess check_3a45e4edce13_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3a45e4edce13_3.term = .yes ∧
      ((e.description check_3a45e4edce13_3.meaning = .yes ∧ e.usage check_3a45e4edce13_3.term = .no) ∨
       (e.description check_3a45e4edce13_3.meaning = .no ∧ e.usage check_3a45e4edce13_3.term = .yes)) :=
  conflict_iff check_3a45e4edce13_3 e
example : tests check_3a45e4edce13_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《湖南省建设工程监理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189069c100353b1
原文节选
第二条（节选）　本条例所称建设工程监理，是指监理单位受建设工程项目法人（以下简称项目法人）的委托，根据有关法律、法规、工程建设合同、监理合同以及其他具有法律约束力的文件，对建设工程的投资、工期和质量实施的监督管理。
地方用语在完整释义下的个案归类
-/
def check_abcd02e455d4_2 : Rule :=
  ⟨"建设工程监理", "监理单位受建设工程项目法人（以下简称项目法人）的委托，根据有关法律、法规、工程建设合同、监理合同以及其他具有法律约束力的文件，对建设工程的投资、工期和质量实施的监督管理"⟩
theorem rule_abcd02e455d4_2 (e : Review) :
    assess check_abcd02e455d4_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_abcd02e455d4_2.term = .yes ∧
      ((e.description check_abcd02e455d4_2.meaning = .yes ∧ e.usage check_abcd02e455d4_2.term = .no) ∨
       (e.description check_abcd02e455d4_2.meaning = .no ∧ e.usage check_abcd02e455d4_2.term = .yes)) :=
  conflict_iff check_abcd02e455d4_2 e
example : tests check_abcd02e455d4_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《湖南省林产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769377192e240f
原文节选
第三条（节选）　本条例所称初级加工是指对食用林产品原料进行的干燥、浸泡、粉碎、提炼、熏制、保鲜、包装等操作，对非食用林产品原料进行的锯解、切削、干燥、防腐、胶合及对林化产品原料进行的提炼等操作。
地方用语在完整释义下的个案归类
-/
def check_476285bee129_3 : Rule :=
  ⟨"初级加工", "对食用林产品原料进行的干燥、浸泡、粉碎、提炼、熏制、保鲜、包装等操作，对非食用林产品原料进行的锯解、切削、干燥、防腐、胶合及对林化产品原料进行的提炼等操作"⟩
theorem rule_476285bee129_3 (e : Review) :
    assess check_476285bee129_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_476285bee129_3.term = .yes ∧
      ((e.description check_476285bee129_3.meaning = .yes ∧ e.usage check_476285bee129_3.term = .no) ∨
       (e.description check_476285bee129_3.meaning = .no ∧ e.usage check_476285bee129_3.term = .yes)) :=
  conflict_iff check_476285bee129_3 e
example : tests check_476285bee129_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《湖南省警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b69034ea44e6
原文节选
第三条（节选）　本条例所称警务辅助人员，是指根据公安工作实际需要，面向社会招聘，为公安机关警务活动提供辅助支持的非人民警察身份人员。
地方用语在完整释义下的个案归类
-/
def check_59148009aa74_3 : Rule :=
  ⟨"警务辅助人员", "根据公安工作实际需要，面向社会招聘，为公安机关警务活动提供辅助支持的非人民警察身份人员"⟩
theorem rule_59148009aa74_3 (e : Review) :
    assess check_59148009aa74_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_59148009aa74_3.term = .yes ∧
      ((e.description check_59148009aa74_3.meaning = .yes ∧ e.usage check_59148009aa74_3.term = .no) ∨
       (e.description check_59148009aa74_3.meaning = .no ∧ e.usage check_59148009aa74_3.term = .yes)) :=
  conflict_iff check_59148009aa74_3 e
example : tests check_59148009aa74_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement

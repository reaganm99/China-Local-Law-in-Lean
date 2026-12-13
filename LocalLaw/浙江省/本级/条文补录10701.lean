import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第四条（节选）　自贸试验区应当以数字化改革为引领，加强数字经济领域国际规则、标准制定，推动传统产业数字化转型，发展数字产业、数字贸易、数字物流、数字金融，按照整体智治理念创新数字化监管服务模式，建设数字自贸区。
主语或事项与履行记录
-/
def check_908c937e56f6_4 : Rule :=
  ⟨"自贸试验区", .subject, "应当以数字化改革为引领，加强数字经济领域国际规则、标准制定，推动传统产业数字化转型，发展数字产业、数字贸易、数字物流、数字金融，按照整体智治理念创新数字化监管服务模式，建设数字自贸区"⟩
theorem rule_908c937e56f6_4 (e : Evidence) :
    review check_908c937e56f6_4 e = .supports ↔ e.scope check_908c937e56f6_4.lead = .yes ∧
      e.subject check_908c937e56f6_4.lead = .yes ∧ frameMatches check_908c937e56f6_4 e = .yes ∧ e.excepted = .no ∧
      found check_908c937e56f6_4 e true = true ∧ found check_908c937e56f6_4 e false = false :=
  support_iff check_908c937e56f6_4 e
example : tests check_908c937e56f6_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（浙江）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341017fd9d926851050
原文节选
第三十八条（节选）　自贸试验区应当整合境内仓、海外仓和结算等全球供应链服务体系，建设易货贸易服务平台，支持企业开展日用消费品、农产品、大宗商品之间的国际易货贸易。
主语或事项与履行记录
-/
def check_908c937e56f6_38 : Rule :=
  ⟨"自贸试验区", .subject, "应当整合境内仓、海外仓和结算等全球供应链服务体系，建设易货贸易服务平台，支持企业开展日用消费品、农产品、大宗商品之间的国际易货贸易"⟩
theorem rule_908c937e56f6_38 (e : Evidence) :
    review check_908c937e56f6_38 e = .supports ↔ e.scope check_908c937e56f6_38.lead = .yes ∧
      e.subject check_908c937e56f6_38.lead = .yes ∧ frameMatches check_908c937e56f6_38 e = .yes ∧ e.excepted = .no ∧
      found check_908c937e56f6_38 e true = true ∧ found check_908c937e56f6_38 e false = false :=
  support_iff check_908c937e56f6_38 e
example : tests check_908c937e56f6_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《义乌国际贸易综合改革试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa34c0a2b8e
原文节选
第三十一条（节选）　义乌试验区应当整合监管资源，创新监管方式，完善监管规则，推动形成行政监管、行业自律、社会监督、公众参与的综合监管体系。
主语或事项与履行记录
-/
def check_f257573178d3_31 : Rule :=
  ⟨"义乌试验区", .subject, "应当整合监管资源，创新监管方式，完善监管规则，推动形成行政监管、行业自律、社会监督、公众参与的综合监管体系"⟩
theorem rule_f257573178d3_31 (e : Evidence) :
    review check_f257573178d3_31 e = .supports ↔ e.scope check_f257573178d3_31.lead = .yes ∧
      e.subject check_f257573178d3_31.lead = .yes ∧ frameMatches check_f257573178d3_31 e = .yes ∧ e.excepted = .no ∧
      found check_f257573178d3_31 e true = true ∧ found check_f257573178d3_31 e false = false :=
  support_iff check_f257573178d3_31 e
example : tests check_f257573178d3_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《义乌国际贸易综合改革试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709aa34c0a2b8e
原文节选
第三十二条（节选）　义乌试验区应当依托省公共数据平台，归集企业基础信息、监管信息、信用信息等数据，运用互联网技术创新监管模式，加快智慧城市建设。
主语或事项与履行记录
-/
def check_f257573178d3_32 : Rule :=
  ⟨"义乌试验区", .subject, "应当依托省公共数据平台，归集企业基础信息、监管信息、信用信息等数据，运用互联网技术创新监管模式，加快智慧城市建设"⟩
theorem rule_f257573178d3_32 (e : Evidence) :
    review check_f257573178d3_32 e = .supports ↔ e.scope check_f257573178d3_32.lead = .yes ∧
      e.subject check_f257573178d3_32.lead = .yes ∧ frameMatches check_f257573178d3_32 e = .yes ∧ e.excepted = .no ∧
      found check_f257573178d3_32 e true = true ∧ found check_f257573178d3_32 e false = false :=
  support_iff check_f257573178d3_32 e
example : tests check_f257573178d3_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdf31a3f09
原文节选
第八条（节选）　代表议案应当一事一案，使用统一印制的代表议案专用纸。
主语或事项与履行记录
-/
def check_e3cb0d9b003f_8 : Rule :=
  ⟨"代表议案", .subject, "应当一事一案，使用统一印制的代表议案专用纸"⟩
theorem rule_e3cb0d9b003f_8 (e : Evidence) :
    review check_e3cb0d9b003f_8 e = .supports ↔ e.scope check_e3cb0d9b003f_8.lead = .yes ∧
      e.subject check_e3cb0d9b003f_8.lead = .yes ∧ frameMatches check_e3cb0d9b003f_8 e = .yes ∧ e.excepted = .no ∧
      found check_e3cb0d9b003f_8 e true = true ∧ found check_e3cb0d9b003f_8 e false = false :=
  support_iff check_e3cb0d9b003f_8 e
example : tests check_e3cb0d9b003f_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a025ee2313740
原文节选
第九条（节选）　提请省人大常委会审议的人事任免案，应当由提请机关正职领导人签署，同时附送拟任命人员有关材料或者拟免职人员的免职理由。
主语或事项与履行记录
-/
def check_17a953c60732_9 : Rule :=
  ⟨"提请省人大常委会审议的人事任免案，", .subject, "应当由提请机关正职领导人签署，同时附送拟任命人员有关材料或者拟免职人员的免职理由"⟩
theorem rule_17a953c60732_9 (e : Evidence) :
    review check_17a953c60732_9 e = .supports ↔ e.scope check_17a953c60732_9.lead = .yes ∧
      e.subject check_17a953c60732_9.lead = .yes ∧ frameMatches check_17a953c60732_9 e = .yes ∧ e.excepted = .no ∧
      found check_17a953c60732_9 e true = true ∧ found check_17a953c60732_9 e false = false :=
  support_iff check_17a953c60732_9 e
example : tests check_17a953c60732_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a025ee2313740
原文节选
第二十七条（节选）　省人大常委会通过的人事任免，应当在省人大常委会公报和《浙江日报》刊登。
主语或事项与履行记录
-/
def check_17a953c60732_27 : Rule :=
  ⟨"省人大常委会通过的人事任免，", .subject, "应当在省人大常委会公报和《浙江日报》刊登"⟩
theorem rule_17a953c60732_27 (e : Evidence) :
    review check_17a953c60732_27 e = .supports ↔ e.scope check_17a953c60732_27.lead = .yes ∧
      e.subject check_17a953c60732_27.lead = .yes ∧ frameMatches check_17a953c60732_27 e = .yes ∧ e.excepted = .no ∧
      found check_17a953c60732_27 e true = true ∧ found check_17a953c60732_27 e false = false :=
  support_iff check_17a953c60732_27 e
example : tests check_17a953c60732_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a26b6fc02ce
原文节选
第三十五条（节选）　达到县（市、区）人民政府确定的标的额的农村集体资产交易，应当进入农村产权交易市场公开进行。
主语或事项与履行记录
-/
def check_5d5bd3105c82_35 : Rule :=
  ⟨"达到县（市、区）人民政府确定的标的额的农村集体资产交易，", .subject, "应当进入农村产权交易市场公开进行"⟩
theorem rule_5d5bd3105c82_35 (e : Evidence) :
    review check_5d5bd3105c82_35 e = .supports ↔ e.scope check_5d5bd3105c82_35.lead = .yes ∧
      e.subject check_5d5bd3105c82_35.lead = .yes ∧ frameMatches check_5d5bd3105c82_35 e = .yes ∧ e.excepted = .no ∧
      found check_5d5bd3105c82_35 e true = true ∧ found check_5d5bd3105c82_35 e false = false :=
  support_iff check_5d5bd3105c82_35 e
example : tests check_5d5bd3105c82_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166af4753bd0887
原文节选
第六条（节选）　本省归国华侨联合会应当发挥桥梁和纽带作用，密切与华侨的联系，反映华侨的意见和要求，依法维护华侨合法权益。
主语或事项与履行记录
-/
def check_eeb3a9097f59_6 : Rule :=
  ⟨"本省归国华侨联合会", .subject, "应当发挥桥梁和纽带作用，密切与华侨的联系，反映华侨的意见和要求，依法维护华侨合法权益"⟩
theorem rule_eeb3a9097f59_6 (e : Evidence) :
    review check_eeb3a9097f59_6 e = .supports ↔ e.scope check_eeb3a9097f59_6.lead = .yes ∧
      e.subject check_eeb3a9097f59_6.lead = .yes ∧ frameMatches check_eeb3a9097f59_6 e = .yes ∧ e.excepted = .no ∧
      found check_eeb3a9097f59_6 e true = true ∧ found check_eeb3a9097f59_6 e false = false :=
  support_iff check_eeb3a9097f59_6 e
example : tests check_eeb3a9097f59_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce275f7d3c80
原文节选
第五条（节选）　常务委员会行使监督职权，应当坚持和发展全过程人民民主，通过运用代表联络站、基层联系点，开展代表主题活动、组织代表视察调研等方式，密切同人民群众的联系，扩大代表和人民群众对监督工作的参与。
主语或事项与履行记录
-/
def check_7dd7269b174e_5 : Rule :=
  ⟨"常务委员会行使监督职权，", .subject, "应当坚持和发展全过程人民民主，通过运用代表联络站、基层联系点，开展代表主题活动、组织代表视察调研等方式，密切同人民群众的联系，扩大代表和人民群众对监督工作的参与"⟩
theorem rule_7dd7269b174e_5 (e : Evidence) :
    review check_7dd7269b174e_5 e = .supports ↔ e.scope check_7dd7269b174e_5.lead = .yes ∧
      e.subject check_7dd7269b174e_5.lead = .yes ∧ frameMatches check_7dd7269b174e_5 e = .yes ∧ e.excepted = .no ∧
      found check_7dd7269b174e_5 e true = true ∧ found check_7dd7269b174e_5 e false = false :=
  support_iff check_7dd7269b174e_5 e
example : tests check_7dd7269b174e_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省各级人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a025f067460fa
原文节选
第三条（节选）　人民代表大会常务委员会讨论、决定重大事项，应当坚持中国共产党的领导，坚持人民主体地位，坚持民主集中制原则，坚持围绕中心服务大局，依照法定权限和程序行使职权，促进重大决策科学化、民主化、法治化。
主语或事项与履行记录
-/
def check_3c66e5e410a9_3 : Rule :=
  ⟨"人民代表大会常务委员会讨论、决定重大事项，", .subject, "应当坚持中国共产党的领导，坚持人民主体地位，坚持民主集中制原则，坚持围绕中心服务大局，依照法定权限和程序行使职权，促进重大决策科学化、民主化、法治化"⟩
theorem rule_3c66e5e410a9_3 (e : Evidence) :
    review check_3c66e5e410a9_3 e = .supports ↔ e.scope check_3c66e5e410a9_3.lead = .yes ∧
      e.subject check_3c66e5e410a9_3.lead = .yes ∧ frameMatches check_3c66e5e410a9_3 e = .yes ∧ e.excepted = .no ∧
      found check_3c66e5e410a9_3 e true = true ∧ found check_3c66e5e410a9_3 e false = false :=
  support_iff check_3c66e5e410a9_3 e
example : tests check_3c66e5e410a9_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175abd964a46fec
原文节选
第三十三条（节选）　设区的市、县（市、区）人民政府作出的补偿决定应当包括本条例第三十一条规定的补偿协议的内容。
主语或事项与履行记录
-/
def check_384a6841e707_33 : Rule :=
  ⟨"设区的市、县（市、区）人民政府作出的补偿决定", .subject, "应当包括本条例第三十一条规定的补偿协议的内容"⟩
theorem rule_384a6841e707_33 (e : Evidence) :
    review check_384a6841e707_33 e = .supports ↔ e.scope check_384a6841e707_33.lead = .yes ∧
      e.subject check_384a6841e707_33.lead = .yes ∧ frameMatches check_384a6841e707_33 e = .yes ∧ e.excepted = .no ∧
      found check_384a6841e707_33 e true = true ∧ found check_384a6841e707_33 e false = false :=
  support_iff check_384a6841e707_33 e
example : tests check_384a6841e707_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0aaaebe525ad
原文节选
第十四条（节选）　起草地方性法规草案，应当深入调查研究，广泛听取意见，科学论证评估，符合立法技术规范，提高地方性法规草案质量。
主语或事项与履行记录
-/
def check_c36d7bfedabb_14 : Rule :=
  ⟨"起草地方性法规草案，", .subject, "应当深入调查研究，广泛听取意见，科学论证评估，符合立法技术规范，提高地方性法规草案质量"⟩
theorem rule_c36d7bfedabb_14 (e : Evidence) :
    review check_c36d7bfedabb_14 e = .supports ↔ e.scope check_c36d7bfedabb_14.lead = .yes ∧
      e.subject check_c36d7bfedabb_14.lead = .yes ∧ frameMatches check_c36d7bfedabb_14 e = .yes ∧ e.excepted = .no ∧
      found check_c36d7bfedabb_14 e true = true ∧ found check_c36d7bfedabb_14 e false = false :=
  support_iff check_c36d7bfedabb_14 e
example : tests check_c36d7bfedabb_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017304ad0daf2317
原文节选
第十二条（节选）　地方金融组织的控股股东、实际控制人、董事（理事）、监事、高级管理人员或者经营管理人员应当依照法律、法规和国家有关规定以及组织章程约定执行关联交易事项表决回避。
主语或事项与履行记录
-/
def check_2aa226d2ee0f_12 : Rule :=
  ⟨"地方金融组织的控股股东、实际控制人、董事（理事）、监事、高级管理人员或者经营管理人员", .subject, "应当依照法律、法规和国家有关规定以及组织章程约定执行关联交易事项表决回避"⟩
theorem rule_2aa226d2ee0f_12 (e : Evidence) :
    review check_2aa226d2ee0f_12 e = .supports ↔ e.scope check_2aa226d2ee0f_12.lead = .yes ∧
      e.subject check_2aa226d2ee0f_12.lead = .yes ∧ frameMatches check_2aa226d2ee0f_12 e = .yes ∧ e.excepted = .no ∧
      found check_2aa226d2ee0f_12 e true = true ∧ found check_2aa226d2ee0f_12 e false = false :=
  support_iff check_2aa226d2ee0f_12 e
example : tests check_2aa226d2ee0f_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省城镇社区更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ca53b4376247
原文节选
第十八条（节选）　设区的市、县（市、区）住房城乡建设主管部门应当会同发展改革、自然资源等部门，建立适应城镇社区更新的投资、立项、土地、规划、建设等行政许可或者备案工作的协同办理机制，提高办理效率。
主语或事项与履行记录
-/
def check_a369c3f6ba6e_18 : Rule :=
  ⟨"设区的市、县（市、区）住房城乡建设主管部门", .subject, "应当会同发展改革、自然资源等部门，建立适应城镇社区更新的投资、立项、土地、规划、建设等行政许可或者备案工作的协同办理机制，提高办理效率"⟩
theorem rule_a369c3f6ba6e_18 (e : Evidence) :
    review check_a369c3f6ba6e_18 e = .supports ↔ e.scope check_a369c3f6ba6e_18.lead = .yes ∧
      e.subject check_a369c3f6ba6e_18.lead = .yes ∧ frameMatches check_a369c3f6ba6e_18 e = .yes ∧ e.excepted = .no ∧
      found check_a369c3f6ba6e_18 e true = true ∧ found check_a369c3f6ba6e_18 e false = false :=
  support_iff check_a369c3f6ba6e_18 e
example : tests check_a369c3f6ba6e_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a064e9cfb51769
原文节选
第十一条（节选）　设区的市人民政府应当按照省人民政府的要求，将重点大气污染物排放总量控制指标分解落实到县（市、区）人民政府。
主语或事项与履行记录
-/
def check_54f0da2e9810_11 : Rule :=
  ⟨"设区的市人民政府", .subject, "应当按照省人民政府的要求，将重点大气污染物排放总量控制指标分解落实到县（市、区）人民政府"⟩
theorem rule_54f0da2e9810_11 (e : Evidence) :
    review check_54f0da2e9810_11 e = .supports ↔ e.scope check_54f0da2e9810_11.lead = .yes ∧
      e.subject check_54f0da2e9810_11.lead = .yes ∧ frameMatches check_54f0da2e9810_11 e = .yes ∧ e.excepted = .no ∧
      found check_54f0da2e9810_11 e true = true ∧ found check_54f0da2e9810_11 e false = false :=
  support_iff check_54f0da2e9810_11 e
example : tests check_54f0da2e9810_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752a3320b30347
原文节选
第三十二条（节选）　各级科技进步奖应当增加农业技术推广成果的奖励名额，用于奖励在农业技术推广中有突出成绩的单位和个人。
主语或事项与履行记录
-/
def check_f05d2daff2d5_32 : Rule :=
  ⟨"各级科技进步奖", .subject, "应当增加农业技术推广成果的奖励名额，用于奖励在农业技术推广中有突出成绩的单位和个人"⟩
theorem rule_f05d2daff2d5_32 (e : Evidence) :
    review check_f05d2daff2d5_32 e = .supports ↔ e.scope check_f05d2daff2d5_32.lead = .yes ∧
      e.subject check_f05d2daff2d5_32.lead = .yes ∧ frameMatches check_f05d2daff2d5_32 e = .yes ∧ e.excepted = .no ∧
      found check_f05d2daff2d5_32 e true = true ∧ found check_f05d2daff2d5_32 e false = false :=
  support_iff check_f05d2daff2d5_32 e
example : tests check_f05d2daff2d5_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a9c6e31f53
原文节选
第十三条（节选）　任何单位或者个人租用归侨、侨眷的私有房屋，应当依法签订和履行租赁合同。
主语或事项与履行记录
-/
def check_964c4b0f9b44_13 : Rule :=
  ⟨"任何单位或者个人租用归侨、侨眷的私有房屋，", .subject, "应当依法签订和履行租赁合同"⟩
theorem rule_964c4b0f9b44_13 (e : Evidence) :
    review check_964c4b0f9b44_13 e = .supports ↔ e.scope check_964c4b0f9b44_13.lead = .yes ∧
      e.subject check_964c4b0f9b44_13.lead = .yes ∧ frameMatches check_964c4b0f9b44_13 e = .yes ∧ e.excepted = .no ∧
      found check_964c4b0f9b44_13 e true = true ∧ found check_964c4b0f9b44_13 e false = false :=
  support_iff check_964c4b0f9b44_13 e
example : tests check_964c4b0f9b44_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a9c6e31f53
原文节选
第二十八条（节选）　有关主管机关的处理决定，应当告知同级侨务主管部门。
主语或事项与履行记录
-/
def check_964c4b0f9b44_28 : Rule :=
  ⟨"有关主管机关的处理决定，", .subject, "应当告知同级侨务主管部门"⟩
theorem rule_964c4b0f9b44_28 (e : Evidence) :
    review check_964c4b0f9b44_28 e = .supports ↔ e.scope check_964c4b0f9b44_28.lead = .yes ∧
      e.subject check_964c4b0f9b44_28.lead = .yes ∧ frameMatches check_964c4b0f9b44_28 e = .yes ∧ e.excepted = .no ∧
      found check_964c4b0f9b44_28 e true = true ∧ found check_964c4b0f9b44_28 e false = false :=
  support_iff check_964c4b0f9b44_28 e
example : tests check_964c4b0f9b44_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401765ecc16536821
原文节选
第二十九条（节选）　公布的村务事项应当真实，并接受村民的查询和监督。
主语或事项与履行记录
-/
def check_d911870738d1_29 : Rule :=
  ⟨"公布的村务事项", .subject, "应当真实，并接受村民的查询和监督"⟩
theorem rule_d911870738d1_29 (e : Evidence) :
    review check_d911870738d1_29 e = .supports ↔ e.scope check_d911870738d1_29.lead = .yes ∧
      e.subject check_d911870738d1_29.lead = .yes ∧ frameMatches check_d911870738d1_29 e = .yes ∧ e.excepted = .no ∧
      found check_d911870738d1_29 e true = true ∧ found check_d911870738d1_29 e false = false :=
  support_iff check_d911870738d1_29 e
example : tests check_d911870738d1_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d997aa5f1ea4
原文节选
第二条（节选）　在本省行政区域内从事能源生产、转换、储存和消费，节能产品和技术的开发、利用，节能服务以及节能管理等相关活动，应当遵守本办法。
主语或事项与履行记录
-/
def check_c8c53797ea94_2 : Rule :=
  ⟨"在本省行政区域内从事能源生产、转换、储存和消费，节能产品和技术的开发、利用，节能服务以及节能管理等相关活动，", .subject, "应当遵守本办法"⟩
theorem rule_c8c53797ea94_2 (e : Evidence) :
    review check_c8c53797ea94_2 e = .supports ↔ e.scope check_c8c53797ea94_2.lead = .yes ∧
      e.subject check_c8c53797ea94_2.lead = .yes ∧ frameMatches check_c8c53797ea94_2 e = .yes ∧ e.excepted = .no ∧
      found check_c8c53797ea94_2 e true = true ∧ found check_c8c53797ea94_2 e false = false :=
  support_iff check_c8c53797ea94_2 e
example : tests check_c8c53797ea94_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省审计条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a0257f9b940ee
原文节选
第五十一条（节选）　被审计单位内部审计的实施程序，应当按照国家和省有关内部审计的规定、内部审计职业规范和本单位的相关规定执行。
主语或事项与履行记录
-/
def check_0c47ceb99515_51 : Rule :=
  ⟨"被审计单位内部审计的实施程序，", .subject, "应当按照国家和省有关内部审计的规定、内部审计职业规范和本单位的相关规定执行"⟩
theorem rule_0c47ceb99515_51 (e : Evidence) :
    review check_0c47ceb99515_51 e = .supports ↔ e.scope check_0c47ceb99515_51.lead = .yes ∧
      e.subject check_0c47ceb99515_51.lead = .yes ∧ frameMatches check_0c47ceb99515_51 e = .yes ∧ e.excepted = .no ∧
      found check_0c47ceb99515_51 e true = true ∧ found check_0c47ceb99515_51 e false = false :=
  support_iff check_0c47ceb99515_51 e
example : tests check_0c47ceb99515_51 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741f74a48a7028
原文节选
第四条（节选）　广告应当真实、合法，坚持正确的导向，以健康的表现形式表达广告内容，弘扬社会主义核心价值观和中华民族优秀传统文化，符合社会主义精神文明建设的要求。
主语或事项与履行记录
-/
def check_f88a3c505d39_4 : Rule :=
  ⟨"广告", .subject, "应当真实、合法，坚持正确的导向，以健康的表现形式表达广告内容，弘扬社会主义核心价值观和中华民族优秀传统文化，符合社会主义精神文明建设的要求"⟩
theorem rule_f88a3c505d39_4 (e : Evidence) :
    review check_f88a3c505d39_4 e = .supports ↔ e.scope check_f88a3c505d39_4.lead = .yes ∧
      e.subject check_f88a3c505d39_4.lead = .yes ∧ frameMatches check_f88a3c505d39_4 e = .yes ∧ e.excepted = .no ∧
      found check_f88a3c505d39_4 e true = true ∧ found check_f88a3c505d39_4 e false = false :=
  support_iff check_f88a3c505d39_4 e
example : tests check_f88a3c505d39_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a3456d1f01
原文节选
第十六条（节选）　广播电视台（站）的各种收入应当全部纳入单位预算，按照规定用于发展广播电视事业。
主语或事项与履行记录
-/
def check_572cf33c114c_16 : Rule :=
  ⟨"广播电视台（站）的各种收入", .subject, "应当全部纳入单位预算，按照规定用于发展广播电视事业"⟩
theorem rule_572cf33c114c_16 (e : Evidence) :
    review check_572cf33c114c_16 e = .supports ↔ e.scope check_572cf33c114c_16.lead = .yes ∧
      e.subject check_572cf33c114c_16.lead = .yes ∧ frameMatches check_572cf33c114c_16 e = .yes ∧ e.excepted = .no ∧
      found check_572cf33c114c_16 e true = true ∧ found check_572cf33c114c_16 e false = false :=
  support_iff check_572cf33c114c_16 e
example : tests check_572cf33c114c_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d9a3456d1f01
原文节选
第二十条（节选）　广播电视台（站）应当按照国家有关规定完整转播或者传送中央广播电视总台相关节目。
主语或事项与履行记录
-/
def check_572cf33c114c_20 : Rule :=
  ⟨"广播电视台（站）", .subject, "应当按照国家有关规定完整转播或者传送中央广播电视总台相关节目"⟩
theorem rule_572cf33c114c_20 (e : Evidence) :
    review check_572cf33c114c_20 e = .supports ↔ e.scope check_572cf33c114c_20.lead = .yes ∧
      e.subject check_572cf33c114c_20.lead = .yes ∧ frameMatches check_572cf33c114c_20 e = .yes ∧ e.excepted = .no ∧
      found check_572cf33c114c_20 e true = true ∧ found check_572cf33c114c_20 e false = false :=
  support_iff check_572cf33c114c_20 e
example : tests check_572cf33c114c_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c09414e2883
原文节选
第二十六条（节选）　教育督导机构的督导报告以及约谈、整改情况，应当作为县级以上人民政府及其相关部门作出教育决策、改进教育工作的重要依据，作为考核、奖惩被督导单位及其主要负责人的重要依据。
主语或事项与履行记录
-/
def check_2c00c8acf75e_26 : Rule :=
  ⟨"教育督导机构的督导报告以及约谈、整改情况，", .subject, "应当作为县级以上人民政府及其相关部门作出教育决策、改进教育工作的重要依据，作为考核、奖惩被督导单位及其主要负责人的重要依据"⟩
theorem rule_2c00c8acf75e_26 (e : Evidence) :
    review check_2c00c8acf75e_26 e = .supports ↔ e.scope check_2c00c8acf75e_26.lead = .yes ∧
      e.subject check_2c00c8acf75e_26.lead = .yes ∧ frameMatches check_2c00c8acf75e_26 e = .yes ∧ e.excepted = .no ∧
      found check_2c00c8acf75e_26 e true = true ∧ found check_2c00c8acf75e_26 e false = false :=
  support_iff check_2c00c8acf75e_26 e
example : tests check_2c00c8acf75e_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b912d1ba0479f
原文节选
第十九条（节选）　选票应当单列妇女委员职位。
主语或事项与履行记录
-/
def check_0a37f9b61e1a_19 : Rule :=
  ⟨"选票", .subject, "应当单列妇女委员职位"⟩
theorem rule_0a37f9b61e1a_19 (e : Evidence) :
    review check_0a37f9b61e1a_19 e = .supports ↔ e.scope check_0a37f9b61e1a_19.lead = .yes ∧
      e.subject check_0a37f9b61e1a_19.lead = .yes ∧ frameMatches check_0a37f9b61e1a_19 e = .yes ∧ e.excepted = .no ∧
      found check_0a37f9b61e1a_19 e true = true ∧ found check_0a37f9b61e1a_19 e false = false :=
  support_iff check_0a37f9b61e1a_19 e
example : tests check_0a37f9b61e1a_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b912d1ba0479f
原文节选
第四十二条（节选）　辖有村的街道办事处，在村民委员会选举中履行本办法所规定的应当由乡、镇人民政府履行的职责。
主语或事项与履行记录
-/
def check_0a37f9b61e1a_42 : Rule :=
  ⟨"辖有村的街道办事处，在村民委员会选举中履行本办法所规定的", .subject, "应当由乡、镇人民政府履行的职责"⟩
theorem rule_0a37f9b61e1a_42 (e : Evidence) :
    review check_0a37f9b61e1a_42 e = .supports ↔ e.scope check_0a37f9b61e1a_42.lead = .yes ∧
      e.subject check_0a37f9b61e1a_42.lead = .yes ∧ frameMatches check_0a37f9b61e1a_42 e = .yes ∧ e.excepted = .no ∧
      found check_0a37f9b61e1a_42 e true = true ∧ found check_0a37f9b61e1a_42 e false = false :=
  support_iff check_0a37f9b61e1a_42 e
example : tests check_0a37f9b61e1a_42 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78
原文节选
第二十九条（节选）　森林、林木的采伐，应当根据森林的消耗量低于生长量的原则和省人民政府规定的年采伐指标实行限额采伐。
主语或事项与履行记录
-/
def check_1c112990b7c6_29 : Rule :=
  ⟨"森林、林木的采伐，", .subject, "应当根据森林的消耗量低于生长量的原则和省人民政府规定的年采伐指标实行限额采伐"⟩
theorem rule_1c112990b7c6_29 (e : Evidence) :
    review check_1c112990b7c6_29 e = .supports ↔ e.scope check_1c112990b7c6_29.lead = .yes ∧
      e.subject check_1c112990b7c6_29.lead = .yes ∧ frameMatches check_1c112990b7c6_29 e = .yes ∧ e.excepted = .no ∧
      found check_1c112990b7c6_29 e true = true ∧ found check_1c112990b7c6_29 e false = false :=
  support_iff check_1c112990b7c6_29 e
example : tests check_1c112990b7c6_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省森林管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb3949137f78
原文节选
第四十三条（节选）　合法的权属变更，应当予以确认。
主语或事项与履行记录
-/
def check_1c112990b7c6_43 : Rule :=
  ⟨"合法的权属变更，", .subject, "应当予以确认"⟩
theorem rule_1c112990b7c6_43 (e : Evidence) :
    review check_1c112990b7c6_43 e = .supports ↔ e.scope check_1c112990b7c6_43.lead = .yes ∧
      e.subject check_1c112990b7c6_43.lead = .yes ∧ frameMatches check_1c112990b7c6_43 e = .yes ∧ e.excepted = .no ∧
      found check_1c112990b7c6_43 e true = true ∧ found check_1c112990b7c6_43 e false = false :=
  support_iff check_1c112990b7c6_43 e
example : tests check_1c112990b7c6_43 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45b4c3472
原文节选
第八条（节选）　县级以上人民代表大会的代表选举，应当有残疾人和残疾人工作者候选人。
主语或事项与履行记录
-/
def check_b8ea50ba8504_8 : Rule :=
  ⟨"县级以上人民代表大会的代表选举，", .subject, "应当有残疾人和残疾人工作者候选人"⟩
theorem rule_b8ea50ba8504_8 (e : Evidence) :
    review check_b8ea50ba8504_8 e = .supports ↔ e.scope check_b8ea50ba8504_8.lead = .yes ∧
      e.subject check_b8ea50ba8504_8.lead = .yes ∧ frameMatches check_b8ea50ba8504_8 e = .yes ∧ e.excepted = .no ∧
      found check_b8ea50ba8504_8 e true = true ∧ found check_b8ea50ba8504_8 e false = false :=
  support_iff check_b8ea50ba8504_8 e
example : tests check_b8ea50ba8504_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45b4c3472
原文节选
第十五条（节选）　各县（市、区）应当根据残疾儿童少年数量采取独立建立残疾人特殊教育学校、普通学校附设特殊教育点或者合作建校、委托培养等形式，保障本地区适龄残疾人就学。
主语或事项与履行记录
-/
def check_b8ea50ba8504_15 : Rule :=
  ⟨"各县（市、区）", .subject, "应当根据残疾儿童少年数量采取独立建立残疾人特殊教育学校、普通学校附设特殊教育点或者合作建校、委托培养等形式，保障本地区适龄残疾人就学"⟩
theorem rule_b8ea50ba8504_15 (e : Evidence) :
    review check_b8ea50ba8504_15 e = .supports ↔ e.scope check_b8ea50ba8504_15.lead = .yes ∧
      e.subject check_b8ea50ba8504_15.lead = .yes ∧ frameMatches check_b8ea50ba8504_15 e = .yes ∧ e.excepted = .no ∧
      found check_b8ea50ba8504_15 e true = true ∧ found check_b8ea50ba8504_15 e false = false :=
  support_iff check_b8ea50ba8504_15 e
example : tests check_b8ea50ba8504_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef330c2f09
原文节选
第二十四条（节选）　公墓、乡村公益性墓地应当建立在荒山、荒坡、非耕地或者不宜耕种的瘠地上。
主语或事项与履行记录
-/
def check_a5d48e7916ba_24 : Rule :=
  ⟨"公墓、乡村公益性墓地", .subject, "应当建立在荒山、荒坡、非耕地或者不宜耕种的瘠地上"⟩
theorem rule_a5d48e7916ba_24 (e : Evidence) :
    review check_a5d48e7916ba_24 e = .supports ↔ e.scope check_a5d48e7916ba_24.lead = .yes ∧
      e.subject check_a5d48e7916ba_24.lead = .yes ∧ frameMatches check_a5d48e7916ba_24 e = .yes ∧ e.excepted = .no ∧
      found check_a5d48e7916ba_24 e true = true ∧ found check_a5d48e7916ba_24 e false = false :=
  support_iff check_a5d48e7916ba_24 e
example : tests check_a5d48e7916ba_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省民生实事项目人大代表票决制规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183e49a292a4353
原文节选
第四条（节选）　确定和实施民生实事项目，应当尽力而为、量力而行，体现普惠性、均衡性、公益性、社会效益性，聚焦幼有所育、学有所教、劳有所得、病有所医、老有所养、住有所居、弱有所扶、行有所畅等人民群众普遍关注的问题，提高人民群众的获得感、幸福感、安全感。
主语或事项与履行记录
-/
def check_c7aa86c76a68_4 : Rule :=
  ⟨"确定和实施民生实事项目，", .subject, "应当尽力而为、量力而行，体现普惠性、均衡性、公益性、社会效益性，聚焦幼有所育、学有所教、劳有所得、病有所医、老有所养、住有所居、弱有所扶、行有所畅等人民群众普遍关注的问题，提高人民群众的获得感、幸福感、安全感"⟩
theorem rule_c7aa86c76a68_4 (e : Evidence) :
    review check_c7aa86c76a68_4 e = .supports ↔ e.scope check_c7aa86c76a68_4.lead = .yes ∧
      e.subject check_c7aa86c76a68_4.lead = .yes ∧ frameMatches check_c7aa86c76a68_4 e = .yes ∧ e.excepted = .no ∧
      found check_c7aa86c76a68_4 e true = true ∧ found check_c7aa86c76a68_4 e false = false :=
  support_iff check_c7aa86c76a68_4 e
example : tests check_c7aa86c76a68_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301768943bb92183b
原文节选
第十一条（节选）　山区、丘陵区水土流失治理应当以小流域为单元，采取工程措施与植物措施相结合、坡面治理与沟道治理相结合、田间工程与蓄水保土耕作相结合等治理措施，建立山区、丘陵区水土流失防治体系。
主语或事项与履行记录
-/
def check_db26658be02c_11 : Rule :=
  ⟨"山区、丘陵区水土流失治理", .subject, "应当以小流域为单元，采取工程措施与植物措施相结合、坡面治理与沟道治理相结合、田间工程与蓄水保土耕作相结合等治理措施，建立山区、丘陵区水土流失防治体系"⟩
theorem rule_db26658be02c_11 (e : Evidence) :
    review check_db26658be02c_11 e = .supports ↔ e.scope check_db26658be02c_11.lead = .yes ∧
      e.subject check_db26658be02c_11.lead = .yes ∧ frameMatches check_db26658be02c_11 e = .yes ∧ e.excepted = .no ∧
      found check_db26658be02c_11 e true = true ∧ found check_db26658be02c_11 e false = false :=
  support_iff check_db26658be02c_11 e
example : tests check_db26658be02c_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省河湖长制规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a061087fb70529
原文节选
第十七条（节选）　约谈的主要问题、整改措施和整改要求等情况应当向社会公开。
主语或事项与履行记录
-/
def check_f25a06d57161_17 : Rule :=
  ⟨"约谈的主要问题、整改措施和整改要求等情况", .subject, "应当向社会公开"⟩
theorem rule_f25a06d57161_17 (e : Evidence) :
    review check_f25a06d57161_17 e = .supports ↔ e.scope check_f25a06d57161_17.lead = .yes ∧
      e.subject check_f25a06d57161_17.lead = .yes ∧ frameMatches check_f25a06d57161_17 e = .yes ∧ e.excepted = .no ∧
      found check_f25a06d57161_17 e true = true ∧ found check_f25a06d57161_17 e false = false :=
  support_iff check_f25a06d57161_17 e
example : tests check_f25a06d57161_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文节选
第十八条（节选）　业主大会议事规则应当就业主大会的议事方式、表决程序、业主委员会委员资格和人数以及任期等事项作出约定。
主语或事项与履行记录
-/
def check_5c9164b4ade8_18 : Rule :=
  ⟨"业主大会议事规则", .subject, "应当就业主大会的议事方式、表决程序、业主委员会委员资格和人数以及任期等事项作出约定"⟩
theorem rule_5c9164b4ade8_18 (e : Evidence) :
    review check_5c9164b4ade8_18 e = .supports ↔ e.scope check_5c9164b4ade8_18.lead = .yes ∧
      e.subject check_5c9164b4ade8_18.lead = .yes ∧ frameMatches check_5c9164b4ade8_18 e = .yes ∧ e.excepted = .no ∧
      found check_5c9164b4ade8_18 e true = true ∧ found check_5c9164b4ade8_18 e false = false :=
  support_iff check_5c9164b4ade8_18 e
example : tests check_5c9164b4ade8_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682
原文节选
第二十八条（节选）　申请教育救助，应当向就读学校提出。
主语或事项与履行记录
-/
def check_f99aa438d81a_28 : Rule :=
  ⟨"申请教育救助，", .subject, "应当向就读学校提出"⟩
theorem rule_f99aa438d81a_28 (e : Evidence) :
    review check_f99aa438d81a_28 e = .supports ↔ e.scope check_f99aa438d81a_28.lead = .yes ∧
      e.subject check_f99aa438d81a_28.lead = .yes ∧ frameMatches check_f99aa438d81a_28 e = .yes ∧ e.excepted = .no ∧
      found check_f99aa438d81a_28 e true = true ∧ found check_f99aa438d81a_28 e false = false :=
  support_iff check_f99aa438d81a_28 e
example : tests check_f99aa438d81a_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37a254631c3a
原文节选
第三条（节选）　科学技术进步工作应当面向世界科技前沿、面向经济主战场、面向国家重大需求、面向人民生命健康，坚持科技创新在现代化建设全局中的核心地位，把科技自立自强作为发展的战略支撑，深入实施创新驱动发展战略和科教兴省战略、人才强省战略，坚持教育发展、科技创新、人才培养一体推进，建设科技创新高地和创新策源地。
主语或事项与履行记录
-/
def check_84498656d85e_3 : Rule :=
  ⟨"科学技术进步工作", .subject, "应当面向世界科技前沿、面向经济主战场、面向国家重大需求、面向人民生命健康，坚持科技创新在现代化建设全局中的核心地位，把科技自立自强作为发展的战略支撑，深入实施创新驱动发展战略和科教兴省战略、人才强省战略，坚持教育发展、科技创新、人才培养一体推进，建设科技创新高地和创新策源地"⟩
theorem rule_84498656d85e_3 (e : Evidence) :
    review check_84498656d85e_3 e = .supports ↔ e.scope check_84498656d85e_3.lead = .yes ∧
      e.subject check_84498656d85e_3.lead = .yes ∧ frameMatches check_84498656d85e_3 e = .yes ∧ e.excepted = .no ∧
      found check_84498656d85e_3 e true = true ∧ found check_84498656d85e_3 e false = false :=
  support_iff check_84498656d85e_3 e
set_option maxRecDepth 4096 in
example : tests check_84498656d85e_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8e08235473d
原文节选
第二十条（节选）　红十字会应当扶持红十字志愿服务团体发展，组织实施红十字志愿服务项目，开展相关知识和技能培训，为志愿服务活动提供必要的条件。
主语或事项与履行记录
-/
def check_2f95ac4c9517_20 : Rule :=
  ⟨"红十字会", .subject, "应当扶持红十字志愿服务团体发展，组织实施红十字志愿服务项目，开展相关知识和技能培训，为志愿服务活动提供必要的条件"⟩
theorem rule_2f95ac4c9517_20 (e : Evidence) :
    review check_2f95ac4c9517_20 e = .supports ↔ e.scope check_2f95ac4c9517_20.lead = .yes ∧
      e.subject check_2f95ac4c9517_20.lead = .yes ∧ frameMatches check_2f95ac4c9517_20 e = .yes ∧ e.excepted = .no ∧
      found check_2f95ac4c9517_20 e true = true ∧ found check_2f95ac4c9517_20 e false = false :=
  support_iff check_2f95ac4c9517_20 e
example : tests check_2f95ac4c9517_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017da39736a22127
原文节选
第四条（节选）　设区的市、县（市、区）人民政府确定的综合行政执法指导机构，应当按照规定职责具体承担本行政区域综合行政执法的统筹协调指挥、规范指导等工作。
主语或事项与履行记录
-/
def check_b411474446e1_4 : Rule :=
  ⟨"设区的市、县（市、区）人民政府确定的综合行政执法指导机构，", .subject, "应当按照规定职责具体承担本行政区域综合行政执法的统筹协调指挥、规范指导等工作"⟩
theorem rule_b411474446e1_4 (e : Evidence) :
    review check_b411474446e1_4 e = .supports ↔ e.scope check_b411474446e1_4.lead = .yes ∧
      e.subject check_b411474446e1_4.lead = .yes ∧ frameMatches check_b411474446e1_4 e = .yes ∧ e.excepted = .no ∧
      found check_b411474446e1_4 e true = true ∧ found check_b411474446e1_4 e false = false :=
  support_iff check_b411474446e1_4 e
example : tests check_b411474446e1_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817d9e2664017da39736a22127
原文节选
第六条（节选）　监督管理事项目录应当明确监督管理事项的职责主体、对象、措施及设定依据、执法方式等内容。
主语或事项与履行记录
-/
def check_b411474446e1_6 : Rule :=
  ⟨"监督管理事项目录", .subject, "应当明确监督管理事项的职责主体、对象、措施及设定依据、执法方式等内容"⟩
theorem rule_b411474446e1_6 (e : Evidence) :
    review check_b411474446e1_6 e = .supports ↔ e.scope check_b411474446e1_6.lead = .yes ∧
      e.subject check_b411474446e1_6.lead = .yes ∧ frameMatches check_b411474446e1_6 e = .yes ∧ e.excepted = .no ∧
      found check_b411474446e1_6 e true = true ∧ found check_b411474446e1_6 e false = false :=
  support_iff check_b411474446e1_6 e
example : tests check_b411474446e1_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d2d9de0127
原文节选
第十条（节选）　国有建设用地使用权招标、拍卖或者挂牌公告中，应当依据绿色建筑专项规划明示该地块绿色建筑等级要求。
主语或事项与履行记录
-/
def check_1084ab218d70_10 : Rule :=
  ⟨"国有建设用地使用权招标、拍卖或者挂牌公告中，", .subject, "应当依据绿色建筑专项规划明示该地块绿色建筑等级要求"⟩
theorem rule_1084ab218d70_10 (e : Evidence) :
    review check_1084ab218d70_10 e = .supports ↔ e.scope check_1084ab218d70_10.lead = .yes ∧
      e.subject check_1084ab218d70_10.lead = .yes ∧ frameMatches check_1084ab218d70_10 e = .yes ∧ e.excepted = .no ∧
      found check_1084ab218d70_10 e true = true ∧ found check_1084ab218d70_10 e false = false :=
  support_iff check_1084ab218d70_10 e
example : tests check_1084ab218d70_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d2d9de0127
原文节选
第二十八条（节选）　城镇开发边界内应当因地制宜规划建设地下综合管廊、立体交通和雨水综合利用等系统。
主语或事项与履行记录
-/
def check_1084ab218d70_28 : Rule :=
  ⟨"城镇开发边界内", .subject, "应当因地制宜规划建设地下综合管廊、立体交通和雨水综合利用等系统"⟩
theorem rule_1084ab218d70_28 (e : Evidence) :
    review check_1084ab218d70_28 e = .supports ↔ e.scope check_1084ab218d70_28.lead = .yes ∧
      e.subject check_1084ab218d70_28.lead = .yes ∧ frameMatches check_1084ab218d70_28 e = .yes ∧ e.excepted = .no ∧
      found check_1084ab218d70_28 e true = true ∧ found check_1084ab218d70_28 e false = false :=
  support_iff check_1084ab218d70_28 e
example : tests check_1084ab218d70_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省钱塘江管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176893ce83809f9
原文节选
第八条（节选）　钱塘江河道水资源的开发、利用、保护和水害防治，应当根据防洪的总体安排和兴利与除害相结合的原则统一规划。
主语或事项与履行记录
-/
def check_8361e885f9b8_8 : Rule :=
  ⟨"钱塘江河道水资源的开发、利用、保护和水害防治，", .subject, "应当根据防洪的总体安排和兴利与除害相结合的原则统一规划"⟩
theorem rule_8361e885f9b8_8 (e : Evidence) :
    review check_8361e885f9b8_8 e = .supports ↔ e.scope check_8361e885f9b8_8.lead = .yes ∧
      e.subject check_8361e885f9b8_8.lead = .yes ∧ frameMatches check_8361e885f9b8_8 e = .yes ∧ e.excepted = .no ∧
      found check_8361e885f9b8_8 e true = true ∧ found check_8361e885f9b8_8 e false = false :=
  support_iff check_8361e885f9b8_8 e
example : tests check_8361e885f9b8_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《浙江省食品小作坊小餐饮店小食杂店和食品摊贩管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e84764f0690
原文节选
第十八条（节选）　食品小作坊、小餐饮店、小食杂店和食品摊贩对已经变质或者超过保质期的食品，应当停止销售，及时销毁。
主语或事项与履行记录
-/
def check_e8f2963ffbec_18 : Rule :=
  ⟨"食品小作坊、小餐饮店、小食杂店和食品摊贩对已经变质或者超过保质期的食品，", .subject, "应当停止销售，及时销毁"⟩
theorem rule_e8f2963ffbec_18 (e : Evidence) :
    review check_e8f2963ffbec_18 e = .supports ↔ e.scope check_e8f2963ffbec_18.lead = .yes ∧
      e.subject check_e8f2963ffbec_18.lead = .yes ∧ frameMatches check_e8f2963ffbec_18 e = .yes ∧ e.excepted = .no ∧
      found check_e8f2963ffbec_18 e true = true ∧ found check_e8f2963ffbec_18 e false = false :=
  support_iff check_e8f2963ffbec_18 e
example : tests check_e8f2963ffbec_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement

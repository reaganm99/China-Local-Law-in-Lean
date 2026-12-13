import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《郑州市不动产登记服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f018210f19a222918
原文节选
第十六条（节选）　权利人可以选择免费邮寄送达、自行领取、自助打印等方式获取不动产权属证书或者不动产登记证明。
可选事项正反记录核对
-/
def check_6aed884532a2_16 : Rule :=
  ⟨"权利人", .choice, "选择免费邮寄送达、自行领取、自助打印等方式获取不动产权属证书或者不动产登记证明"⟩
theorem rule_6aed884532a2_16 (e : Evidence) :
    (review check_6aed884532a2_16 e = present check_6aed884532a2_16.mode ↔ eligible check_6aed884532a2_16 e ∧
      e.confirms check_6aed884532a2_16.conduct = .yes ∧ e.refutes check_6aed884532a2_16.conduct = .no) ∧
    (review check_6aed884532a2_16 e = absent check_6aed884532a2_16.mode ↔ eligible check_6aed884532a2_16 e ∧
      e.confirms check_6aed884532a2_16.conduct = .no ∧ e.refutes check_6aed884532a2_16.conduct = .yes) ∧
    (review check_6aed884532a2_16 e = .conflict ↔ eligible check_6aed884532a2_16 e ∧
      e.confirms check_6aed884532a2_16.conduct = .yes ∧ e.refutes check_6aed884532a2_16.conduct = .yes) :=
  outcomes check_6aed884532a2_16 e
example : tests check_6aed884532a2_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《郑州市专利促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81b0141c16b0
原文节选
第十四条（节选）　发明专利产生显著经济社会效益的，可以作为发明人优先或者破格申报有关专业技术职务任职资格的依据。
可选事项正反记录核对
-/
def check_9e9baa383560_14 : Rule :=
  ⟨"发明专利产生显著经济社会效益的，", .choice, "作为发明人优先或者破格申报有关专业技术职务任职资格的依据"⟩
theorem rule_9e9baa383560_14 (e : Evidence) :
    (review check_9e9baa383560_14 e = present check_9e9baa383560_14.mode ↔ eligible check_9e9baa383560_14 e ∧
      e.confirms check_9e9baa383560_14.conduct = .yes ∧ e.refutes check_9e9baa383560_14.conduct = .no) ∧
    (review check_9e9baa383560_14 e = absent check_9e9baa383560_14.mode ↔ eligible check_9e9baa383560_14 e ∧
      e.confirms check_9e9baa383560_14.conduct = .no ∧ e.refutes check_9e9baa383560_14.conduct = .yes) ∧
    (review check_9e9baa383560_14 e = .conflict ↔ eligible check_9e9baa383560_14 e ∧
      e.confirms check_9e9baa383560_14.conduct = .yes ∧ e.refutes check_9e9baa383560_14.conduct = .yes) :=
  outcomes check_9e9baa383560_14 e
example : tests check_9e9baa383560_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《郑州市劳动用工条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d80d381704
原文节选
第二十五条（节选）　对于实行计件工作的劳动者，用人单位应当根据本条例第二十二条第一款规定的工时制度合理确定其劳动定额和计件报酬标准。
应为事项正反记录核对
-/
def check_2dff372d98cb_25 : Rule :=
  ⟨"对于实行计件工作的劳动者，用人单位", .duty, "根据本条例第二十二条第一款规定的工时制度合理确定其劳动定额和计件报酬标准"⟩
theorem rule_2dff372d98cb_25 (e : Evidence) :
    (review check_2dff372d98cb_25 e = present check_2dff372d98cb_25.mode ↔ eligible check_2dff372d98cb_25 e ∧
      e.confirms check_2dff372d98cb_25.conduct = .yes ∧ e.refutes check_2dff372d98cb_25.conduct = .no) ∧
    (review check_2dff372d98cb_25 e = absent check_2dff372d98cb_25.mode ↔ eligible check_2dff372d98cb_25 e ∧
      e.confirms check_2dff372d98cb_25.conduct = .no ∧ e.refutes check_2dff372d98cb_25.conduct = .yes) ∧
    (review check_2dff372d98cb_25 e = .conflict ↔ eligible check_2dff372d98cb_25 e ∧
      e.confirms check_2dff372d98cb_25.conduct = .yes ∧ e.refutes check_2dff372d98cb_25.conduct = .yes) :=
  outcomes check_2dff372d98cb_25 e
example : tests check_2dff372d98cb_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《郑州市劳动用工条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d80d381704
原文节选
第三十一条（节选）　用人单位按照最低工资标准发放工资的职工人数占本单位职工总数百分之二十以上的，用人单位的工会或者职工代表有权向用人单位提出，通过集体协商对工资分配办法予以修改完善。
权利行使正反记录核对
-/
def check_2dff372d98cb_31 : Rule :=
  ⟨"用人单位按照最低工资标准发放工资的职工人数占本单位职工总数百分之二十以上的，用人单位的工会或者职工代表", .right, "向用人单位提出，通过集体协商对工资分配办法予以修改完善"⟩
theorem rule_2dff372d98cb_31 (e : Evidence) :
    (review check_2dff372d98cb_31 e = present check_2dff372d98cb_31.mode ↔ eligible check_2dff372d98cb_31 e ∧
      e.confirms check_2dff372d98cb_31.conduct = .yes ∧ e.refutes check_2dff372d98cb_31.conduct = .no) ∧
    (review check_2dff372d98cb_31 e = absent check_2dff372d98cb_31.mode ↔ eligible check_2dff372d98cb_31 e ∧
      e.confirms check_2dff372d98cb_31.conduct = .no ∧ e.refutes check_2dff372d98cb_31.conduct = .yes) ∧
    (review check_2dff372d98cb_31 e = .conflict ↔ eligible check_2dff372d98cb_31 e ∧
      e.confirms check_2dff372d98cb_31.conduct = .yes ∧ e.refutes check_2dff372d98cb_31.conduct = .yes) :=
  outcomes check_2dff372d98cb_31 e
example : tests check_2dff372d98cb_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .rightExercised, .pending, .rightUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《郑州市医疗卫生设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81affd6116a5
原文节选
第二十条（节选）　社区卫生服务设施应当与主体工程同步设计、同步建设、同步验收。
应为事项正反记录核对
-/
def check_2313719bf8cc_20 : Rule :=
  ⟨"社区卫生服务设施", .duty, "与主体工程同步设计、同步建设、同步验收"⟩
theorem rule_2313719bf8cc_20 (e : Evidence) :
    (review check_2313719bf8cc_20 e = present check_2313719bf8cc_20.mode ↔ eligible check_2313719bf8cc_20 e ∧
      e.confirms check_2313719bf8cc_20.conduct = .yes ∧ e.refutes check_2313719bf8cc_20.conduct = .no) ∧
    (review check_2313719bf8cc_20 e = absent check_2313719bf8cc_20.mode ↔ eligible check_2313719bf8cc_20 e ∧
      e.confirms check_2313719bf8cc_20.conduct = .no ∧ e.refutes check_2313719bf8cc_20.conduct = .yes) ∧
    (review check_2313719bf8cc_20 e = .conflict ↔ eligible check_2313719bf8cc_20 e ∧
      e.confirms check_2313719bf8cc_20.conduct = .yes ∧ e.refutes check_2313719bf8cc_20.conduct = .yes) :=
  outcomes check_2313719bf8cc_20 e
example : tests check_2313719bf8cc_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文节选
第六条（节选）　地方立法应当从实际出发，遵循客观规律，突出地方特色，增强立法的针对性、适用性和可操作性。
应为事项正反记录核对
-/
def check_c00845561029_6 : Rule :=
  ⟨"地方立法", .duty, "从实际出发，遵循客观规律，突出地方特色，增强立法的针对性、适用性和可操作性"⟩
theorem rule_c00845561029_6 (e : Evidence) :
    (review check_c00845561029_6 e = present check_c00845561029_6.mode ↔ eligible check_c00845561029_6 e ∧
      e.confirms check_c00845561029_6.conduct = .yes ∧ e.refutes check_c00845561029_6.conduct = .no) ∧
    (review check_c00845561029_6 e = absent check_c00845561029_6.mode ↔ eligible check_c00845561029_6 e ∧
      e.confirms check_c00845561029_6.conduct = .no ∧ e.refutes check_c00845561029_6.conduct = .yes) ∧
    (review check_c00845561029_6 e = .conflict ↔ eligible check_c00845561029_6 e ∧
      e.confirms check_c00845561029_6.conduct = .yes ∧ e.refutes check_c00845561029_6.conduct = .yes) :=
  outcomes check_c00845561029_6 e
example : tests check_c00845561029_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文节选
第三十二条（节选）　由主任会议交有关专门委员会审议的地方性法规案，有关专门委员会应当就制定该地方性法规的必要性、可行性以及该地方性法规案中的专门性问题提出审议意见，向主任会议报告。
应为事项正反记录核对
-/
def check_c00845561029_32 : Rule :=
  ⟨"由主任会议交有关专门委员会审议的地方性法规案，有关专门委员会", .duty, "就制定该地方性法规的必要性、可行性以及该地方性法规案中的专门性问题提出审议意见，向主任会议报告"⟩
theorem rule_c00845561029_32 (e : Evidence) :
    (review check_c00845561029_32 e = present check_c00845561029_32.mode ↔ eligible check_c00845561029_32 e ∧
      e.confirms check_c00845561029_32.conduct = .yes ∧ e.refutes check_c00845561029_32.conduct = .no) ∧
    (review check_c00845561029_32 e = absent check_c00845561029_32.mode ↔ eligible check_c00845561029_32 e ∧
      e.confirms check_c00845561029_32.conduct = .no ∧ e.refutes check_c00845561029_32.conduct = .yes) ∧
    (review check_c00845561029_32 e = .conflict ↔ eligible check_c00845561029_32 e ∧
      e.confirms check_c00845561029_32.conduct = .yes ∧ e.refutes check_c00845561029_32.conduct = .yes) :=
  outcomes check_c00845561029_32 e
example : tests check_c00845561029_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文节选
第五十五条（节选）　地方性法规修改的，应当公布新的文本。
应为事项正反记录核对
-/
def check_c00845561029_55 : Rule :=
  ⟨"地方性法规修改的，", .duty, "公布新的文本"⟩
theorem rule_c00845561029_55 (e : Evidence) :
    (review check_c00845561029_55 e = present check_c00845561029_55.mode ↔ eligible check_c00845561029_55 e ∧
      e.confirms check_c00845561029_55.conduct = .yes ∧ e.refutes check_c00845561029_55.conduct = .no) ∧
    (review check_c00845561029_55 e = absent check_c00845561029_55.mode ↔ eligible check_c00845561029_55 e ∧
      e.confirms check_c00845561029_55.conduct = .no ∧ e.refutes check_c00845561029_55.conduct = .yes) ∧
    (review check_c00845561029_55 e = .conflict ↔ eligible check_c00845561029_55 e ∧
      e.confirms check_c00845561029_55.conduct = .yes ∧ e.refutes check_c00845561029_55.conduct = .yes) :=
  outcomes check_c00845561029_55 e
example : tests check_c00845561029_55 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第八十五条（节选）　没有相应建设工程造价指标的，应当委托评估机构参照市场价格进行评估认定。
应为事项正反记录核对
-/
def check_61601bbe5521_85 : Rule :=
  ⟨"没有相应建设工程造价指标的，", .duty, "委托评估机构参照市场价格进行评估认定"⟩
theorem rule_61601bbe5521_85 (e : Evidence) :
    (review check_61601bbe5521_85 e = present check_61601bbe5521_85.mode ↔ eligible check_61601bbe5521_85 e ∧
      e.confirms check_61601bbe5521_85.conduct = .yes ∧ e.refutes check_61601bbe5521_85.conduct = .no) ∧
    (review check_61601bbe5521_85 e = absent check_61601bbe5521_85.mode ↔ eligible check_61601bbe5521_85 e ∧
      e.confirms check_61601bbe5521_85.conduct = .no ∧ e.refutes check_61601bbe5521_85.conduct = .yes) ∧
    (review check_61601bbe5521_85 e = .conflict ↔ eligible check_61601bbe5521_85 e ∧
      e.confirms check_61601bbe5521_85.conduct = .yes ∧ e.refutes check_61601bbe5521_85.conduct = .yes) :=
  outcomes check_61601bbe5521_85 e
example : tests check_61601bbe5521_85 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文节选
第十一条（节选）　城市公共供水设施建设应当与城市规划、建设同步进行，与所依附的道路、桥涵、河渠等建设工程同步设计、同步施工、同步竣工验收。
应为事项正反记录核对
-/
def check_9ce0e58db64b_11 : Rule :=
  ⟨"城市公共供水设施建设", .duty, "与城市规划、建设同步进行，与所依附的道路、桥涵、河渠等建设工程同步设计、同步施工、同步竣工验收"⟩
theorem rule_9ce0e58db64b_11 (e : Evidence) :
    (review check_9ce0e58db64b_11 e = present check_9ce0e58db64b_11.mode ↔ eligible check_9ce0e58db64b_11 e ∧
      e.confirms check_9ce0e58db64b_11.conduct = .yes ∧ e.refutes check_9ce0e58db64b_11.conduct = .no) ∧
    (review check_9ce0e58db64b_11 e = absent check_9ce0e58db64b_11.mode ↔ eligible check_9ce0e58db64b_11 e ∧
      e.confirms check_9ce0e58db64b_11.conduct = .no ∧ e.refutes check_9ce0e58db64b_11.conduct = .yes) ∧
    (review check_9ce0e58db64b_11 e = .conflict ↔ eligible check_9ce0e58db64b_11 e ∧
      e.confirms check_9ce0e58db64b_11.conduct = .yes ∧ e.refutes check_9ce0e58db64b_11.conduct = .yes) :=
  outcomes check_9ce0e58db64b_11 e
example : tests check_9ce0e58db64b_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《郑州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f96baa762bbd
原文节选
第九条（节选）　城市公共汽车客运专项规划应当包括公共汽车在公共交通方式中的构成比例、城市公共汽车客运设施的用地范围、枢纽和场站布局、线路布局、专用车道和停靠站设置以及城市公共汽车优先通行系统等。
应为事项正反记录核对
-/
def check_30f08d120002_9 : Rule :=
  ⟨"城市公共汽车客运专项规划", .duty, "包括公共汽车在公共交通方式中的构成比例、城市公共汽车客运设施的用地范围、枢纽和场站布局、线路布局、专用车道和停靠站设置以及城市公共汽车优先通行系统等"⟩
theorem rule_30f08d120002_9 (e : Evidence) :
    (review check_30f08d120002_9 e = present check_30f08d120002_9.mode ↔ eligible check_30f08d120002_9 e ∧
      e.confirms check_30f08d120002_9.conduct = .yes ∧ e.refutes check_30f08d120002_9.conduct = .no) ∧
    (review check_30f08d120002_9 e = absent check_30f08d120002_9.mode ↔ eligible check_30f08d120002_9 e ∧
      e.confirms check_30f08d120002_9.conduct = .no ∧ e.refutes check_30f08d120002_9.conduct = .yes) ∧
    (review check_30f08d120002_9 e = .conflict ↔ eligible check_30f08d120002_9 e ∧
      e.confirms check_30f08d120002_9.conduct = .yes ∧ e.refutes check_30f08d120002_9.conduct = .yes) :=
  outcomes check_30f08d120002_9 e
example : tests check_30f08d120002_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《郑州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c
原文节选
第三条（节选）　大气污染防治应当以改善大气环境质量为目标，坚持精准治污、科学治污、依法治污的方针，坚持统筹规划、源头防控、分类管理、社会共治。
应为事项正反记录核对
-/
def check_9879d3c21ec6_3 : Rule :=
  ⟨"大气污染防治", .duty, "以改善大气环境质量为目标，坚持精准治污、科学治污、依法治污的方针，坚持统筹规划、源头防控、分类管理、社会共治"⟩
theorem rule_9879d3c21ec6_3 (e : Evidence) :
    (review check_9879d3c21ec6_3 e = present check_9879d3c21ec6_3.mode ↔ eligible check_9879d3c21ec6_3 e ∧
      e.confirms check_9879d3c21ec6_3.conduct = .yes ∧ e.refutes check_9879d3c21ec6_3.conduct = .no) ∧
    (review check_9879d3c21ec6_3 e = absent check_9879d3c21ec6_3.mode ↔ eligible check_9879d3c21ec6_3 e ∧
      e.confirms check_9879d3c21ec6_3.conduct = .no ∧ e.refutes check_9879d3c21ec6_3.conduct = .yes) ∧
    (review check_9879d3c21ec6_3 e = .conflict ↔ eligible check_9879d3c21ec6_3 e ∧
      e.confirms check_9879d3c21ec6_3.conduct = .yes ∧ e.refutes check_9879d3c21ec6_3.conduct = .yes) :=
  outcomes check_9879d3c21ec6_3 e
example : tests check_9879d3c21ec6_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《郑州市实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018382124f184fc3
原文节选
第二十条（节选）　乡镇人民政府、街道办事处应当建立留守未成年人、困境未成年人信息档案，实行一人一档、动态管理，为家庭教育帮扶和指导提供信息支持。
应为事项正反记录核对
-/
def check_b447e5185fd3_20 : Rule :=
  ⟨"乡镇人民政府、街道办事处", .duty, "建立留守未成年人、困境未成年人信息档案，实行一人一档、动态管理，为家庭教育帮扶和指导提供信息支持"⟩
theorem rule_b447e5185fd3_20 (e : Evidence) :
    (review check_b447e5185fd3_20 e = present check_b447e5185fd3_20.mode ↔ eligible check_b447e5185fd3_20 e ∧
      e.confirms check_b447e5185fd3_20.conduct = .yes ∧ e.refutes check_b447e5185fd3_20.conduct = .no) ∧
    (review check_b447e5185fd3_20 e = absent check_b447e5185fd3_20.mode ↔ eligible check_b447e5185fd3_20 e ∧
      e.confirms check_b447e5185fd3_20.conduct = .no ∧ e.refutes check_b447e5185fd3_20.conduct = .yes) ∧
    (review check_b447e5185fd3_20 e = .conflict ↔ eligible check_b447e5185fd3_20 e ∧
      e.confirms check_b447e5185fd3_20.conduct = .yes ∧ e.refutes check_b447e5185fd3_20.conduct = .yes) :=
  outcomes check_b447e5185fd3_20 e
example : tests check_b447e5185fd3_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《郑州市市区滨河公园建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ae062e75a5
原文节选
第二十二条（节选）　滨河公园管理机构应当在禁行区段两端设立明显的禁行标志。
应为事项正反记录核对
-/
def check_2e5743afd033_22 : Rule :=
  ⟨"滨河公园管理机构", .duty, "在禁行区段两端设立明显的禁行标志"⟩
theorem rule_2e5743afd033_22 (e : Evidence) :
    (review check_2e5743afd033_22 e = present check_2e5743afd033_22.mode ↔ eligible check_2e5743afd033_22 e ∧
      e.confirms check_2e5743afd033_22.conduct = .yes ∧ e.refutes check_2e5743afd033_22.conduct = .no) ∧
    (review check_2e5743afd033_22 e = absent check_2e5743afd033_22.mode ↔ eligible check_2e5743afd033_22 e ∧
      e.confirms check_2e5743afd033_22.conduct = .no ∧ e.refutes check_2e5743afd033_22.conduct = .yes) ∧
    (review check_2e5743afd033_22 e = .conflict ↔ eligible check_2e5743afd033_22 e ∧
      e.confirms check_2e5743afd033_22.conduct = .yes ∧ e.refutes check_2e5743afd033_22.conduct = .yes) :=
  outcomes check_2e5743afd033_22 e
example : tests check_2e5743afd033_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《郑州市市区滨河公园建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ae062e75a5
原文节选
第二十六条（节选）　园林绿化建设应当以植物造景为主，适当配置景石、亭台、雕塑等景物。
应为事项正反记录核对
-/
def check_2e5743afd033_26 : Rule :=
  ⟨"园林绿化建设", .duty, "以植物造景为主，适当配置景石、亭台、雕塑等景物"⟩
theorem rule_2e5743afd033_26 (e : Evidence) :
    (review check_2e5743afd033_26 e = present check_2e5743afd033_26.mode ↔ eligible check_2e5743afd033_26 e ∧
      e.confirms check_2e5743afd033_26.conduct = .yes ∧ e.refutes check_2e5743afd033_26.conduct = .no) ∧
    (review check_2e5743afd033_26 e = absent check_2e5743afd033_26.mode ↔ eligible check_2e5743afd033_26 e ∧
      e.confirms check_2e5743afd033_26.conduct = .no ∧ e.refutes check_2e5743afd033_26.conduct = .yes) ∧
    (review check_2e5743afd033_26 e = .conflict ↔ eligible check_2e5743afd033_26 e ∧
      e.confirms check_2e5743afd033_26.conduct = .yes ∧ e.refutes check_2e5743afd033_26.conduct = .yes) :=
  outcomes check_2e5743afd033_26 e
example : tests check_2e5743afd033_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《郑州市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8dc41162d8e
原文节选
第二十二条（节选）　建设工程使用的成品或者半成品生产企业应当按照国家规范、标准和环保要求进行绿色生产。
应为事项正反记录核对
-/
def check_3cff60a6dfe5_22 : Rule :=
  ⟨"建设工程使用的成品或者半成品生产企业", .duty, "按照国家规范、标准和环保要求进行绿色生产"⟩
theorem rule_3cff60a6dfe5_22 (e : Evidence) :
    (review check_3cff60a6dfe5_22 e = present check_3cff60a6dfe5_22.mode ↔ eligible check_3cff60a6dfe5_22 e ∧
      e.confirms check_3cff60a6dfe5_22.conduct = .yes ∧ e.refutes check_3cff60a6dfe5_22.conduct = .no) ∧
    (review check_3cff60a6dfe5_22 e = absent check_3cff60a6dfe5_22.mode ↔ eligible check_3cff60a6dfe5_22 e ∧
      e.confirms check_3cff60a6dfe5_22.conduct = .no ∧ e.refutes check_3cff60a6dfe5_22.conduct = .yes) ∧
    (review check_3cff60a6dfe5_22 e = .conflict ↔ eligible check_3cff60a6dfe5_22 e ∧
      e.confirms check_3cff60a6dfe5_22.conduct = .yes ∧ e.refutes check_3cff60a6dfe5_22.conduct = .yes) :=
  outcomes check_3cff60a6dfe5_22 e
example : tests check_3cff60a6dfe5_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《郑州市机动车维修市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f5cb17da
原文节选
第九条（节选）　从事机动车维修经营的单位和个人，应当持许可证明依法向工商行政管理机关办理有关登记手续。
应为事项正反记录核对
-/
def check_cb80a7714523_9 : Rule :=
  ⟨"从事机动车维修经营的单位和个人，", .duty, "持许可证明依法向工商行政管理机关办理有关登记手续"⟩
theorem rule_cb80a7714523_9 (e : Evidence) :
    (review check_cb80a7714523_9 e = present check_cb80a7714523_9.mode ↔ eligible check_cb80a7714523_9 e ∧
      e.confirms check_cb80a7714523_9.conduct = .yes ∧ e.refutes check_cb80a7714523_9.conduct = .no) ∧
    (review check_cb80a7714523_9 e = absent check_cb80a7714523_9.mode ↔ eligible check_cb80a7714523_9 e ∧
      e.confirms check_cb80a7714523_9.conduct = .no ∧ e.refutes check_cb80a7714523_9.conduct = .yes) ∧
    (review check_cb80a7714523_9 e = .conflict ↔ eligible check_cb80a7714523_9 e ∧
      e.confirms check_cb80a7714523_9.conduct = .yes ∧ e.refutes check_cb80a7714523_9.conduct = .yes) :=
  outcomes check_cb80a7714523_9 e
example : tests check_cb80a7714523_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《郑州市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81af99581696
原文节选
第十条（节选）　户籍在本市的人在异地死亡的，应当就地火化。
应为事项正反记录核对
-/
def check_4793a41b5594_10 : Rule :=
  ⟨"户籍在本市的人在异地死亡的，", .duty, "就地火化"⟩
theorem rule_4793a41b5594_10 (e : Evidence) :
    (review check_4793a41b5594_10 e = present check_4793a41b5594_10.mode ↔ eligible check_4793a41b5594_10 e ∧
      e.confirms check_4793a41b5594_10.conduct = .yes ∧ e.refutes check_4793a41b5594_10.conduct = .no) ∧
    (review check_4793a41b5594_10 e = absent check_4793a41b5594_10.mode ↔ eligible check_4793a41b5594_10 e ∧
      e.confirms check_4793a41b5594_10.conduct = .no ∧ e.refutes check_4793a41b5594_10.conduct = .yes) ∧
    (review check_4793a41b5594_10 e = .conflict ↔ eligible check_4793a41b5594_10 e ∧
      e.confirms check_4793a41b5594_10.conduct = .yes ∧ e.refutes check_4793a41b5594_10.conduct = .yes) :=
  outcomes check_4793a41b5594_10 e
example : tests check_4793a41b5594_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《郑州市生态林管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ad234f759b
原文节选
第十六条（节选）　生态林建设应当保留原生植被，以高大乔木、乡土树种、常绿树种为主，营造多树种、多层次的混交林。
应为事项正反记录核对
-/
def check_ffd240a1b87f_16 : Rule :=
  ⟨"生态林建设", .duty, "保留原生植被，以高大乔木、乡土树种、常绿树种为主，营造多树种、多层次的混交林"⟩
theorem rule_ffd240a1b87f_16 (e : Evidence) :
    (review check_ffd240a1b87f_16 e = present check_ffd240a1b87f_16.mode ↔ eligible check_ffd240a1b87f_16 e ∧
      e.confirms check_ffd240a1b87f_16.conduct = .yes ∧ e.refutes check_ffd240a1b87f_16.conduct = .no) ∧
    (review check_ffd240a1b87f_16 e = absent check_ffd240a1b87f_16.mode ↔ eligible check_ffd240a1b87f_16 e ∧
      e.confirms check_ffd240a1b87f_16.conduct = .no ∧ e.refutes check_ffd240a1b87f_16.conduct = .yes) ∧
    (review check_ffd240a1b87f_16 e = .conflict ↔ eligible check_ffd240a1b87f_16 e ∧
      e.confirms check_ffd240a1b87f_16.conduct = .yes ∧ e.refutes check_ffd240a1b87f_16.conduct = .yes) :=
  outcomes check_ffd240a1b87f_16 e
example : tests check_ffd240a1b87f_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《郑州市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080adbd032002
原文节选
第四十三条（节选）　市、贾鲁河流域县级人民政府应当根据淮河流域防洪规划和国家、省规定的防洪标准，结合防洪工程实际状况，科学编制本辖区贾鲁河流域防御洪水预案，并及时修订完善。
应为事项正反记录核对
-/
def check_630ed554cab9_43 : Rule :=
  ⟨"市、贾鲁河流域县级人民政府", .duty, "根据淮河流域防洪规划和国家、省规定的防洪标准，结合防洪工程实际状况，科学编制本辖区贾鲁河流域防御洪水预案，并及时修订完善"⟩
theorem rule_630ed554cab9_43 (e : Evidence) :
    (review check_630ed554cab9_43 e = present check_630ed554cab9_43.mode ↔ eligible check_630ed554cab9_43 e ∧
      e.confirms check_630ed554cab9_43.conduct = .yes ∧ e.refutes check_630ed554cab9_43.conduct = .no) ∧
    (review check_630ed554cab9_43 e = absent check_630ed554cab9_43.mode ↔ eligible check_630ed554cab9_43 e ∧
      e.confirms check_630ed554cab9_43.conduct = .no ∧ e.refutes check_630ed554cab9_43.conduct = .yes) ∧
    (review check_630ed554cab9_43 e = .conflict ↔ eligible check_630ed554cab9_43 e ∧
      e.confirms check_630ed554cab9_43.conduct = .yes ∧ e.refutes check_630ed554cab9_43.conduct = .yes) :=
  outcomes check_630ed554cab9_43 e
example : tests check_630ed554cab9_43 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

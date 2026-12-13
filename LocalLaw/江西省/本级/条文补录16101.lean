import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《江西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9950edf0872
原文节选
第三条（节选）　法律、法规对产品质量监督管理另有规定的，依照有关法律、法规的规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_4fa737f7272e_3 : Rule :=
  ⟨"法律、法规对产品质量监督管理另有规定的", "依照有关法律、法规的规定执行", .referral⟩
theorem rule_4fa737f7272e_3 (e : Evidence) :
    applyRule check_4fa737f7272e_3 e = result check_4fa737f7272e_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4fa737f7272e_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4fa737f7272e_3.response = .yes :=
  triggered_iff check_4fa737f7272e_3 e
example : tests check_4fa737f7272e_3 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9950edf0872
原文节选
第二十一条（节选）　质量达不到规定标准的产品，或者不符合以产品说明、实物样品、产品广告等方式表明的质量状况的产品，但仍具有使用价值并符合安全、卫生要求的，必须在产品或者其包装的显著位置或者采用其他明示方法标明“处理品”、“次品”或者“等外品”字样后，方可出厂、销售。
分句明示条件·完整前件与应办分支
-/
def check_4fa737f7272e_21 : Rule :=
  ⟨"质量达不到规定标准的产品，或者不符合以产品说明、实物样品、产品广告等方式表明的质量状况的产品，但仍具有使用价值并符合安全、卫生要求的", "必须在产品或者其包装的显著位置或者采用其他明示方法标明“处理品”、“次品”或者“等外品”字样后，方可出厂、销售", .duty⟩
theorem rule_4fa737f7272e_21 (e : Evidence) :
    applyRule check_4fa737f7272e_21 e = result check_4fa737f7272e_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4fa737f7272e_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4fa737f7272e_21.response = .yes :=
  triggered_iff check_4fa737f7272e_21 e
example : tests check_4fa737f7272e_21 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9950edf0872
原文节选
第三十一条（节选）　生产、销售本条例第十九条第二款第一项至第三项所列产品的，依照《产品质量法》第四十九条至第五十一条的规定予以处罚。
分句明示条件·完整前件与适用依据分支
-/
def check_4fa737f7272e_31 : Rule :=
  ⟨"生产、销售本条例第十九条第二款第一项至第三项所列产品的", "依照《产品质量法》第四十九条至第五十一条的规定予以处罚", .referral⟩
theorem rule_4fa737f7272e_31 (e : Evidence) :
    applyRule check_4fa737f7272e_31 e = result check_4fa737f7272e_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4fa737f7272e_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4fa737f7272e_31.response = .yes :=
  triggered_iff check_4fa737f7272e_31 e
example : tests check_4fa737f7272e_31 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9950edf0872
原文节选
第三十二条（节选）　生产、销售本条例第十九条第二款第五项至第七项所列产品的，依照《产品质量法》第五十三条的规定予以处罚。
分句明示条件·完整前件与适用依据分支
-/
def check_4fa737f7272e_32 : Rule :=
  ⟨"生产、销售本条例第十九条第二款第五项至第七项所列产品的", "依照《产品质量法》第五十三条的规定予以处罚", .referral⟩
theorem rule_4fa737f7272e_32 (e : Evidence) :
    applyRule check_4fa737f7272e_32 e = result check_4fa737f7272e_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4fa737f7272e_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4fa737f7272e_32.response = .yes :=
  triggered_iff check_4fa737f7272e_32 e
example : tests check_4fa737f7272e_32 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省保护公民举报权利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e043f2c49
原文节选
第九条（节选）　举报人对受理举报机关的处理结果有异议或多次举报不予受理的，可以向其上级机关陈述意见，并由其上级机关在三十日内将办理情况答复举报人。
分句明示条件·完整前件与可选分支
-/
def check_a748fcf009d4_9 : Rule :=
  ⟨"举报人对受理举报机关的处理结果有异议或多次举报不予受理的", "可以向其上级机关陈述意见，并由其上级机关在三十日内将办理情况答复举报人", .option⟩
theorem rule_a748fcf009d4_9 (e : Evidence) :
    applyRule check_a748fcf009d4_9 e = result check_a748fcf009d4_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a748fcf009d4_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a748fcf009d4_9.response = .yes :=
  triggered_iff check_a748fcf009d4_9 e
example : tests check_a748fcf009d4_9 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文节选
第七十一条（节选）　本条例规定的行政处罚、行政强制，未明确实施机关的，由省、设区的市、县（市、区）交通运输综合执法机构以本级人民政府交通运输部门的名义实施。
分句明示条件·完整前件与指定办理分支
-/
def check_831da815302e_71 : Rule :=
  ⟨"本条例规定的行政处罚、行政强制，未明确实施机关的", "由省、设区的市、县（市、区）交通运输综合执法机构以本级人民政府交通运输部门的名义实施", .assignment⟩
theorem rule_831da815302e_71 (e : Evidence) :
    applyRule check_831da815302e_71 e = result check_831da815302e_71.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_831da815302e_71.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_831da815302e_71.response = .yes :=
  triggered_iff check_831da815302e_71 e
example : tests check_831da815302e_71 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省军人抚恤优待办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d4cdbe0b1f
原文节选
第八条（节选）　现役军人死亡被批准为烈士的，依照《烈士褒扬条例》的规定发给烈士遗属烈士褒扬金。
分句明示条件·完整前件与适用依据分支
-/
def check_4fc0fa2ae057_8 : Rule :=
  ⟨"现役军人死亡被批准为烈士的", "依照《烈士褒扬条例》的规定发给烈士遗属烈士褒扬金", .referral⟩
theorem rule_4fc0fa2ae057_8 (e : Evidence) :
    applyRule check_4fc0fa2ae057_8 e = result check_4fc0fa2ae057_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4fc0fa2ae057_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4fc0fa2ae057_8.response = .yes :=
  triggered_iff check_4fc0fa2ae057_8 e
example : tests check_4fc0fa2ae057_8 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省军人抚恤优待办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d4cdbe0b1f
原文节选
第十八条（节选）　退出现役的因战、因公、因病致残的残疾军人因病死亡的，由户籍所在地的县级人民政府退役军人事务主管部门对其遗属增发十二个月的残疾抚恤金，作为丧葬补助费；
分句明示条件·完整前件与指定办理分支
-/
def check_4fc0fa2ae057_18 : Rule :=
  ⟨"退出现役的因战、因公、因病致残的残疾军人因病死亡的", "由户籍所在地的县级人民政府退役军人事务主管部门对其遗属增发十二个月的残疾抚恤金，作为丧葬补助费", .assignment⟩
theorem rule_4fc0fa2ae057_18 (e : Evidence) :
    applyRule check_4fc0fa2ae057_18 e = result check_4fc0fa2ae057_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4fc0fa2ae057_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4fc0fa2ae057_18.response = .yes :=
  triggered_iff check_4fc0fa2ae057_18 e
example : tests check_4fc0fa2ae057_18 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省军人抚恤优待办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d4cdbe0b1f
原文节选
第二十二条（节选）　国家和本省对家庭优待金的增发情形和增发标准另有规定的，按照其规定。
分句明示条件·完整前件与适用依据分支
-/
def check_4fc0fa2ae057_22 : Rule :=
  ⟨"国家和本省对家庭优待金的增发情形和增发标准另有规定的", "按照其规定", .referral⟩
theorem rule_4fc0fa2ae057_22 (e : Evidence) :
    applyRule check_4fc0fa2ae057_22 e = result check_4fc0fa2ae057_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4fc0fa2ae057_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4fc0fa2ae057_22.response = .yes :=
  triggered_iff check_4fc0fa2ae057_22 e
example : tests check_4fc0fa2ae057_22 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省军人抚恤优待办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d4cdbe0b1f
原文节选
第二十八条（节选）　退出现役的七级至十级残疾军人旧伤复发的医疗费用，已经参加工伤保险的，由工伤保险基金支付；
分句明示条件·完整前件与指定办理分支
-/
def check_4fc0fa2ae057_28 : Rule :=
  ⟨"退出现役的七级至十级残疾军人旧伤复发的医疗费用，已经参加工伤保险的", "由工伤保险基金支付", .assignment⟩
theorem rule_4fc0fa2ae057_28 (e : Evidence) :
    applyRule check_4fc0fa2ae057_28 e = result check_4fc0fa2ae057_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4fc0fa2ae057_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4fc0fa2ae057_28.response = .yes :=
  triggered_iff check_4fc0fa2ae057_28 e
example : tests check_4fc0fa2ae057_28 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省军人抚恤优待办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d4cdbe0b1f
原文节选
第三十三条（节选）　享受定期定量补助的在乡退伍红军老战士、红军失散人员、在乡复员军人、带病回乡退伍军人、参战参试退役人员死亡的，由户籍所在地的县级人民政府退役军人事务主管部门按照原标准对其遗属一次性增发六个月的定期定量补助，作为丧葬补助费。
分句明示条件·完整前件与指定办理分支
-/
def check_4fc0fa2ae057_33 : Rule :=
  ⟨"享受定期定量补助的在乡退伍红军老战士、红军失散人员、在乡复员军人、带病回乡退伍军人、参战参试退役人员死亡的", "由户籍所在地的县级人民政府退役军人事务主管部门按照原标准对其遗属一次性增发六个月的定期定量补助，作为丧葬补助费", .assignment⟩
theorem rule_4fc0fa2ae057_33 (e : Evidence) :
    applyRule check_4fc0fa2ae057_33 e = result check_4fc0fa2ae057_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4fc0fa2ae057_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4fc0fa2ae057_33.response = .yes :=
  triggered_iff check_4fc0fa2ae057_33 e
example : tests check_4fc0fa2ae057_33 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776bddf520d2
原文节选
第五十三条（节选）　当事人对行政处罚决定不服的，可依法申请行政复议或者提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_da1a1e9ed21e_53 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可依法申请行政复议或者提起行政诉讼", .option⟩
theorem rule_da1a1e9ed21e_53 (e : Evidence) :
    applyRule check_da1a1e9ed21e_53 e = result check_da1a1e9ed21e_53.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_da1a1e9ed21e_53.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_da1a1e9ed21e_53.response = .yes :=
  triggered_iff check_da1a1e9ed21e_53 e
example : tests check_da1a1e9ed21e_53 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad7b1493c06
原文节选
第三十五条（节选）　当事人对人力资源和社会保障主管部门作出的责令支付劳动者工资报酬、经济补偿、赔偿金等决定，以及行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_03cd4416a7de_35 : Rule :=
  ⟨"当事人对人力资源和社会保障主管部门作出的责令支付劳动者工资报酬、经济补偿、赔偿金等决定，以及行政处罚决定不服的", "可以依法申请行政复议或者提起行政诉讼", .option⟩
theorem rule_03cd4416a7de_35 (e : Evidence) :
    applyRule check_03cd4416a7de_35 e = result check_03cd4416a7de_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_03cd4416a7de_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_03cd4416a7de_35.response = .yes :=
  triggered_iff check_03cd4416a7de_35 e
example : tests check_03cd4416a7de_35 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad830a23c1d
原文节选
第二十五条（节选）　患者死亡，医患双方当事人未能确定死因或者对死因有异议的，应当在患者死亡四十八小时内由医疗机构、死者近亲属或者司法机关委托具备资质的尸检机构和专业技术人员进行尸检；
分句明示条件·完整前件与应办分支
-/
def check_6bc161365c4e_25 : Rule :=
  ⟨"患者死亡，医患双方当事人未能确定死因或者对死因有异议的", "应当在患者死亡四十八小时内由医疗机构、死者近亲属或者司法机关委托具备资质的尸检机构和专业技术人员进行尸检", .duty⟩
theorem rule_6bc161365c4e_25 (e : Evidence) :
    applyRule check_6bc161365c4e_25 e = result check_6bc161365c4e_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6bc161365c4e_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6bc161365c4e_25.response = .yes :=
  triggered_iff check_6bc161365c4e_25 e
example : tests check_6bc161365c4e_25 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省反窃电办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9989e3407dd
原文节选
第二十七条（节选）　生产窃电装置的，由市场监督管理部门责令其停止违法行为，没收其违法所得、生产设备和窃电装置，并处以五千元以上五万元以下罚款。
分句明示条件·完整前件与指定办理分支
-/
def check_d0bce740ef96_27 : Rule :=
  ⟨"生产窃电装置的", "由市场监督管理部门责令其停止违法行为，没收其违法所得、生产设备和窃电装置，并处以五千元以上五万元以下罚款", .assignment⟩
theorem rule_d0bce740ef96_27 (e : Evidence) :
    applyRule check_d0bce740ef96_27 e = result check_d0bce740ef96_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d0bce740ef96_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d0bce740ef96_27.response = .yes :=
  triggered_iff check_d0bce740ef96_27 e
example : tests check_d0bce740ef96_27 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1539723e09f2
原文节选
第十条（节选）　申请从事的司法鉴定业务涉及相关行业特殊资质要求的，还应当具备相应的行业资质。
分句明示条件·完整前件与应办分支
-/
def check_f31bf9506cb9_10 : Rule :=
  ⟨"申请从事的司法鉴定业务涉及相关行业特殊资质要求的", "还应当具备相应的行业资质", .duty⟩
theorem rule_f31bf9506cb9_10 (e : Evidence) :
    applyRule check_f31bf9506cb9_10 e = result check_f31bf9506cb9_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f31bf9506cb9_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f31bf9506cb9_10.response = .yes :=
  triggered_iff check_f31bf9506cb9_10 e
example : tests check_f31bf9506cb9_10 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7648c0cba
原文节选
第四十九条（节选）　违反本条例规定，擅自发布地质灾害预报，或者妨碍、阻挠地质灾害监测、搬迁避让和治理工作，构成违反治安管理行为的，由公安机关依法处理。
分句明示条件·完整前件与指定办理分支
-/
def check_7ae6630cecfb_49 : Rule :=
  ⟨"违反本条例规定，擅自发布地质灾害预报，或者妨碍、阻挠地质灾害监测、搬迁避让和治理工作，构成违反治安管理行为的", "由公安机关依法处理", .assignment⟩
theorem rule_7ae6630cecfb_49 (e : Evidence) :
    applyRule check_7ae6630cecfb_49 e = result check_7ae6630cecfb_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7ae6630cecfb_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7ae6630cecfb_49.response = .yes :=
  triggered_iff check_7ae6630cecfb_49 e
example : tests check_7ae6630cecfb_49 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省城市房地产开发管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f23a12d54
原文节选
第三十条（节选）　房地产开发企业出卖、转让、出租资质证书的，由发证机关没收其违法所得，并吊销其资质证书。
分句明示条件·完整前件与指定办理分支
-/
def check_8f8537c30b88_30 : Rule :=
  ⟨"房地产开发企业出卖、转让、出租资质证书的", "由发证机关没收其违法所得，并吊销其资质证书", .assignment⟩
theorem rule_8f8537c30b88_30 (e : Evidence) :
    applyRule check_8f8537c30b88_30 e = result check_8f8537c30b88_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8f8537c30b88_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8f8537c30b88_30.response = .yes :=
  triggered_iff check_8f8537c30b88_30 e
example : tests check_8f8537c30b88_30 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文节选
第七十六条（节选）　排污单位拒不执行县级以上人民政府及有关部门依法作出的责令停业、关闭、停产整治决定，继续违法生产的，由县级以上人民政府及有关部门依法强制执行或者申请人民法院强制执行。
分句明示条件·完整前件与指定办理分支
-/
def check_22c0a992b1de_76 : Rule :=
  ⟨"排污单位拒不执行县级以上人民政府及有关部门依法作出的责令停业、关闭、停产整治决定，继续违法生产的", "由县级以上人民政府及有关部门依法强制执行或者申请人民法院强制执行", .assignment⟩
theorem rule_22c0a992b1de_76 (e : Evidence) :
    applyRule check_22c0a992b1de_76 e = result check_22c0a992b1de_76.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_22c0a992b1de_76.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_22c0a992b1de_76.response = .yes :=
  triggered_iff check_22c0a992b1de_76 e
example : tests check_22c0a992b1de_76 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文节选
第二十条（节选）　未成年学生的监护人因外出务工或者其他原因不能履行监护职责的，应当委托有监护能力的其他成年人代为监护，并将委托监护情况告知未成年学生所在学校、村（居）民委员会，保持与委托监护人、未成年学生及其所在学校、村（居）民委员会的经常性联系。
分句明示条件·完整前件与应办分支
-/
def check_16bc05201aec_20 : Rule :=
  ⟨"未成年学生的监护人因外出务工或者其他原因不能履行监护职责的", "应当委托有监护能力的其他成年人代为监护，并将委托监护情况告知未成年学生所在学校、村（居）民委员会，保持与委托监护人、未成年学生及其所在学校、村（居）民委员会的经常性联系", .duty⟩
theorem rule_16bc05201aec_20 (e : Evidence) :
    applyRule check_16bc05201aec_20 e = result check_16bc05201aec_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_16bc05201aec_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_16bc05201aec_20.response = .yes :=
  triggered_iff check_16bc05201aec_20 e
example : tests check_16bc05201aec_20 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文节选
第四十六条（节选）　学生监护人或者抚养人未履行法定义务，疏于或者不配合学校对未成年子女进行管理、教育和保护，或者没有及时将未成年子女的身体和心理异常情况告知学校，导致其他学生人身伤害事故发生的，应当依法承担责任。
分句明示条件·完整前件与应办分支
-/
def check_16bc05201aec_46 : Rule :=
  ⟨"学生监护人或者抚养人未履行法定义务，疏于或者不配合学校对未成年子女进行管理、教育和保护，或者没有及时将未成年子女的身体和心理异常情况告知学校，导致其他学生人身伤害事故发生的", "应当依法承担责任", .duty⟩
theorem rule_16bc05201aec_46 (e : Evidence) :
    applyRule check_16bc05201aec_46 e = result check_16bc05201aec_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_16bc05201aec_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_16bc05201aec_46.response = .yes :=
  triggered_iff check_16bc05201aec_46 e
example : tests check_16bc05201aec_46 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文节选
第五十五条（节选）　学生对学生人身伤害事故负有责任的，学校可以按照学籍管理的规定给予处分；
分句明示条件·完整前件与可选分支
-/
def check_16bc05201aec_55 : Rule :=
  ⟨"学生对学生人身伤害事故负有责任的", "学校可以按照学籍管理的规定给予处分", .option⟩
theorem rule_16bc05201aec_55 (e : Evidence) :
    applyRule check_16bc05201aec_55 e = result check_16bc05201aec_55.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_16bc05201aec_55.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_16bc05201aec_55.response = .yes :=
  triggered_iff check_16bc05201aec_55 e
example : tests check_16bc05201aec_55 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a4e9a020d595d
原文节选
第二条（节选）　有关法律、行政法规对消防安全、道路交通安全、铁路交通安全、水上交通安全、民用航空安全以及核与辐射安全、特种设备安全另有规定的，适用其规定。
分句明示条件·完整前件与适用依据分支
-/
def check_3dc590c7f321_2 : Rule :=
  ⟨"有关法律、行政法规对消防安全、道路交通安全、铁路交通安全、水上交通安全、民用航空安全以及核与辐射安全、特种设备安全另有规定的", "适用其规定", .referral⟩
theorem rule_3dc590c7f321_2 (e : Evidence) :
    applyRule check_3dc590c7f321_2 e = result check_3dc590c7f321_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3dc590c7f321_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3dc590c7f321_2.response = .yes :=
  triggered_iff check_3dc590c7f321_2 e
example : tests check_3dc590c7f321_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d75d0f0a8b
原文节选
第二十七条（节选）　农村集体经济组织因公共设施、公益事业建设、土地整理需要占用承包地的，应当经本集体经济组织成员的村民会议三分之二以上成员或者三分之二以上村民代表同意后，依法办理有关批准手续，并依法向承包方支付青苗和地上附着物补偿费。
分句明示条件·完整前件与应办分支
-/
def check_e091b4510f99_27 : Rule :=
  ⟨"农村集体经济组织因公共设施、公益事业建设、土地整理需要占用承包地的", "应当经本集体经济组织成员的村民会议三分之二以上成员或者三分之二以上村民代表同意后，依法办理有关批准手续，并依法向承包方支付青苗和地上附着物补偿费", .duty⟩
theorem rule_e091b4510f99_27 (e : Evidence) :
    applyRule check_e091b4510f99_27 e = result check_e091b4510f99_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e091b4510f99_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e091b4510f99_27.response = .yes :=
  triggered_iff check_e091b4510f99_27 e
example : tests check_e091b4510f99_27 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文节选
第六十条（节选）　常务委员会对属于其职权范围内的事项，需要作出决议、决定，但有关重大事实不清的，可以依法组织关于特定问题的调查委员会。
分句明示条件·完整前件与可选分支
-/
def check_269aa5382a83_60 : Rule :=
  ⟨"常务委员会对属于其职权范围内的事项，需要作出决议、决定，但有关重大事实不清的", "可以依法组织关于特定问题的调查委员会", .option⟩
theorem rule_269aa5382a83_60 (e : Evidence) :
    applyRule check_269aa5382a83_60 e = result check_269aa5382a83_60.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_269aa5382a83_60.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_269aa5382a83_60.response = .yes :=
  triggered_iff check_269aa5382a83_60 e
example : tests check_269aa5382a83_60 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省市场调节价格监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b434b1a9c
原文节选
第二十六条（节选）　生产经营者有本条例第十条所列行为之一的，按照《中华人民共和国价格法》和其他法律、法规的有关规定进行处罚。
分句明示条件·完整前件与适用依据分支
-/
def check_c771d5297f5d_26 : Rule :=
  ⟨"生产经营者有本条例第十条所列行为之一的", "按照《中华人民共和国价格法》和其他法律、法规的有关规定进行处罚", .referral⟩
theorem rule_c771d5297f5d_26 (e : Evidence) :
    applyRule check_c771d5297f5d_26 e = result check_c771d5297f5d_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c771d5297f5d_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c771d5297f5d_26.response = .yes :=
  triggered_iff check_c771d5297f5d_26 e
example : tests check_c771d5297f5d_26 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847e58106f6
原文节选
第十三条（节选）　适龄男性公民因特殊原因不能亲自前往兵役登记站登记或者履行复核手续的，可以书面委托其亲属或者所在单位代为登记或者履行复核手续。
分句明示条件·完整前件与可选分支
-/
def check_b1f4b07838ae_13 : Rule :=
  ⟨"适龄男性公民因特殊原因不能亲自前往兵役登记站登记或者履行复核手续的", "可以书面委托其亲属或者所在单位代为登记或者履行复核手续", .option⟩
theorem rule_b1f4b07838ae_13 (e : Evidence) :
    applyRule check_b1f4b07838ae_13 e = result check_b1f4b07838ae_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b1f4b07838ae_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b1f4b07838ae_13.response = .yes :=
  triggered_iff check_b1f4b07838ae_13 e
example : tests check_b1f4b07838ae_13 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbf1b5d9020e
原文节选
第四十七条（节选）　对以志愿服务名义进行非法、营利、违背公序良俗或者与志愿服务无关的活动的，由公安机关、民政、市场监督管理等部门按照各自职责依法查处。
分句明示条件·完整前件与指定办理分支
-/
def check_d543a621503f_47 : Rule :=
  ⟨"对以志愿服务名义进行非法、营利、违背公序良俗或者与志愿服务无关的活动的", "由公安机关、民政、市场监督管理等部门按照各自职责依法查处", .assignment⟩
theorem rule_d543a621503f_47 (e : Evidence) :
    applyRule check_d543a621503f_47 e = result check_d543a621503f_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d543a621503f_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d543a621503f_47.response = .yes :=
  triggered_iff check_d543a621503f_47 e
example : tests check_d543a621503f_47 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853ccefe09085f
原文节选
第二条（节选）　涉及广播电视的无线电管理，法律、行政法规另有规定的，依照其规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_7afb6123e475_2 : Rule :=
  ⟨"涉及广播电视的无线电管理，法律、行政法规另有规定的", "依照其规定执行", .referral⟩
theorem rule_7afb6123e475_2 (e : Evidence) :
    applyRule check_7afb6123e475_2 e = result check_7afb6123e475_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7afb6123e475_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7afb6123e475_2.response = .yes :=
  triggered_iff check_7afb6123e475_2 e
example : tests check_7afb6123e475_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285919651879
原文节选
第三十五条（节选）　符合烈士评定条件的，依照《烈士褒扬条例》《军人抚恤优待条例》的有关规定办理。
分句明示条件·完整前件与适用依据分支
-/
def check_06fceebdb4c2_35 : Rule :=
  ⟨"符合烈士评定条件的", "依照《烈士褒扬条例》《军人抚恤优待条例》的有关规定办理", .referral⟩
theorem rule_06fceebdb4c2_35 (e : Evidence) :
    applyRule check_06fceebdb4c2_35 e = result check_06fceebdb4c2_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_06fceebdb4c2_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_06fceebdb4c2_35.response = .yes :=
  triggered_iff check_06fceebdb4c2_35 e
example : tests check_06fceebdb4c2_35 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776a6ace2088
原文节选
第五十六条（节选）　违反本条例的规定，强迫残疾人劳动或者胁迫、诱骗残疾人进行恐怖、残忍表演和乞讨，未构成犯罪的，由公安机关依照《中华人民共和国治安管理处罚法》的规定给予处罚。
分句明示条件·完整前件与指定办理分支
-/
def check_2d81521eaaf1_56 : Rule :=
  ⟨"违反本条例的规定，强迫残疾人劳动或者胁迫、诱骗残疾人进行恐怖、残忍表演和乞讨，未构成犯罪的", "由公安机关依照《中华人民共和国治安管理处罚法》的规定给予处罚", .assignment⟩
theorem rule_2d81521eaaf1_56 (e : Evidence) :
    applyRule check_2d81521eaaf1_56 e = result check_2d81521eaaf1_56.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2d81521eaaf1_56.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2d81521eaaf1_56.response = .yes :=
  triggered_iff check_2d81521eaaf1_56 e
example : tests check_2d81521eaaf1_56 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdc0b516f3db3
原文节选
第十二条（节选）　其他适用普通程序审理的刑事案件，被告人没有委托辩护人的，人民法院可以通知法律援助机构指派律师担任辩护人。
分句明示条件·完整前件与可选分支
-/
def check_95320414b178_12 : Rule :=
  ⟨"其他适用普通程序审理的刑事案件，被告人没有委托辩护人的", "人民法院可以通知法律援助机构指派律师担任辩护人", .option⟩
theorem rule_95320414b178_12 (e : Evidence) :
    applyRule check_95320414b178_12 e = result check_95320414b178_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_95320414b178_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_95320414b178_12.response = .yes :=
  triggered_iff check_95320414b178_12 e
example : tests check_95320414b178_12 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac966740cd3
原文节选
第六条（节选）　法律、法规对森林的消防工作另有规定的，适用其规定。
分句明示条件·完整前件与适用依据分支
-/
def check_af7a4912421b_6 : Rule :=
  ⟨"法律、法规对森林的消防工作另有规定的", "适用其规定", .referral⟩
theorem rule_af7a4912421b_6 (e : Evidence) :
    applyRule check_af7a4912421b_6 e = result check_af7a4912421b_6.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_af7a4912421b_6.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_af7a4912421b_6.response = .yes :=
  triggered_iff check_af7a4912421b_6 e
example : tests check_af7a4912421b_6 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bc4daf9611464
原文节选
第六十八条（节选）　发生本条第一款所列情形，未按照规定实施维修、更新或者改造的，物业所在地的市、县（区）人民政府房地产主管部门可以组织代为维修，维修费用在专项维修资金中列支。
分句明示条件·完整前件与可选分支
-/
def check_6f620ce6e5e2_68 : Rule :=
  ⟨"发生本条第一款所列情形，未按照规定实施维修、更新或者改造的", "物业所在地的市、县（区）人民政府房地产主管部门可以组织代为维修，维修费用在专项维修资金中列支", .option⟩
theorem rule_6f620ce6e5e2_68 (e : Evidence) :
    applyRule check_6f620ce6e5e2_68 e = result check_6f620ce6e5e2_68.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6f620ce6e5e2_68.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6f620ce6e5e2_68.response = .yes :=
  triggered_iff check_6f620ce6e5e2_68 e
example : tests check_6f620ce6e5e2_68 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9acb03608ef
原文节选
第三十八条（节选）　住宅小区电梯经特种设备检验、检测机构认定存在严重事故隐患，不采取重大修理、改造或者更新难以消除事故隐患而相关方对重大修理、改造、更新方案和经费筹集方案达不成一致的，由所在地的县级人民政府房产主管部门会同当地的乡、镇人民政府或者街道办事处、开发区（工业园区、产业园区）、新区、风景名胜区管理机构等组织电梯使用管理人、业主委员会或者业主代表共同商议，确定电梯重大修理、改造、更新方案和费用筹集方案。
分句明示条件·完整前件与指定办理分支
-/
def check_b111b306bc3f_38 : Rule :=
  ⟨"住宅小区电梯经特种设备检验、检测机构认定存在严重事故隐患，不采取重大修理、改造或者更新难以消除事故隐患而相关方对重大修理、改造、更新方案和经费筹集方案达不成一致的", "由所在地的县级人民政府房产主管部门会同当地的乡、镇人民政府或者街道办事处、开发区（工业园区、产业园区）、新区、风景名胜区管理机构等组织电梯使用管理人、业主委员会或者业主代表共同商议，确定电梯重大修理、改造、更新方案和费用筹集方案", .assignment⟩
theorem rule_b111b306bc3f_38 (e : Evidence) :
    applyRule check_b111b306bc3f_38 e = result check_b111b306bc3f_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b111b306bc3f_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b111b306bc3f_38.response = .yes :=
  triggered_iff check_b111b306bc3f_38 e
example : tests check_b111b306bc3f_38 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省献血条例》
https://flk.npc.gov.cn/detail?id=ff808181922894c501922d75a2850c03
原文节选
第三十九条（节选）　违反本条例第十四条规定，机关、社会团体、企业事业单位和村（居）民委员会未按照本条例的规定开展献血组织、动员工作，经提醒后仍不开展的，由县级以上人民政府卫生健康主管部门给予通报批评。
分句明示条件·完整前件与指定办理分支
-/
def check_4cf6228e3d8f_39 : Rule :=
  ⟨"违反本条例第十四条规定，机关、社会团体、企业事业单位和村（居）民委员会未按照本条例的规定开展献血组织、动员工作，经提醒后仍不开展的", "由县级以上人民政府卫生健康主管部门给予通报批评", .assignment⟩
theorem rule_4cf6228e3d8f_39 (e : Evidence) :
    applyRule check_4cf6228e3d8f_39 e = result check_4cf6228e3d8f_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4cf6228e3d8f_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4cf6228e3d8f_39.response = .yes :=
  triggered_iff check_4cf6228e3d8f_39 e
example : tests check_4cf6228e3d8f_39 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省血吸虫病防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9adc8b70996
原文节选
第二十八条（节选）　因工作原因感染血吸虫病的，依照国务院《工伤保险条例》的规定享受工伤待遇。
分句明示条件·完整前件与适用依据分支
-/
def check_aa4bd11ffd86_28 : Rule :=
  ⟨"因工作原因感染血吸虫病的", "依照国务院《工伤保险条例》的规定享受工伤待遇", .referral⟩
theorem rule_aa4bd11ffd86_28 (e : Evidence) :
    applyRule check_aa4bd11ffd86_28 e = result check_aa4bd11ffd86_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_aa4bd11ffd86_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_aa4bd11ffd86_28.response = .yes :=
  triggered_iff check_aa4bd11ffd86_28 e
example : tests check_aa4bd11ffd86_28 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江西省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c164f42b3
原文节选
第十八条（节选）　城市公共汽（电）车线路需要向城市规划区外延伸的，应当由市、县人民政府交通运输主管部门会同公安、住房和城乡建设、城乡规划等部门，对延伸道路的状况、站台设施、标志标线、车辆技术要求和类型等级、运行限速等条件进行综合评估和公示，确定符合条件后，报本级人民政府批准；
分句明示条件·完整前件与应办分支
-/
def check_27675f8628bd_18 : Rule :=
  ⟨"城市公共汽（电）车线路需要向城市规划区外延伸的", "应当由市、县人民政府交通运输主管部门会同公安、住房和城乡建设、城乡规划等部门，对延伸道路的状况、站台设施、标志标线、车辆技术要求和类型等级、运行限速等条件进行综合评估和公示，确定符合条件后，报本级人民政府批准", .duty⟩
theorem rule_27675f8628bd_18 (e : Evidence) :
    applyRule check_27675f8628bd_18 e = result check_27675f8628bd_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_27675f8628bd_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_27675f8628bd_18.response = .yes :=
  triggered_iff check_27675f8628bd_18 e
example : tests check_27675f8628bd_18 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

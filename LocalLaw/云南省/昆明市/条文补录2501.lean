import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《昆明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655f57d60486f
原文节选
第十二条（节选）　有关委员会应当提前参与地方性法规草案的起草工作；
行动时效性核对
-/
def check_ad2f08168a05_12 : Rule := ⟨"有关委员会", .timing, "提前", "参与地方性法规草案的起草工作"⟩
theorem rule_ad2f08168a05_12 (e : Evidence) :
    review check_ad2f08168a05_12 e = .met ↔ fulfilled check_ad2f08168a05_12 e :=
  met_iff check_ad2f08168a05_12 e
example : tests check_ad2f08168a05_12 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第二十九条（节选）　市人民代表大会举行会议，应当合理安排会议日程，
办理程度核对
-/
def check_2a43a59234a9_29 : Rule := ⟨"市人民代表大会举行会议，", .quality, "合理", "安排会议日程"⟩
theorem rule_2a43a59234a9_29 (e : Evidence) :
    review check_2a43a59234a9_29 e = .met ↔ fulfilled check_2a43a59234a9_29 e :=
  met_iff check_2a43a59234a9_29 e
example : tests check_2a43a59234a9_29 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昆明市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc15587cf668b
原文节选
第二十一条（节选）　城市供水和用水双方应当依法签订供水用水合同，
行动合法性核对
-/
def check_bc9b53592022_21 : Rule := ⟨"城市供水和用水双方", .lawful, "依法", "签订供水用水合同"⟩
theorem rule_bc9b53592022_21 (e : Evidence) :
    review check_bc9b53592022_21 e = .met ↔ fulfilled check_bc9b53592022_21 e :=
  met_iff check_bc9b53592022_21 e
example : tests check_bc9b53592022_21 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昆明市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d1faede29f7
原文节选
第四十二条（节选）　城市管理部门及其工作人员在城市市容和环境卫生管理工作中应当依法履行监督管理职责，
行动合法性核对
-/
def check_b2c1eed80d09_42 : Rule := ⟨"城市管理部门及其工作人员在城市市容和环境卫生管理工作中", .lawful, "依法", "履行监督管理职责"⟩
theorem rule_b2c1eed80d09_42 (e : Evidence) :
    review check_b2c1eed80d09_42 e = .met ↔ fulfilled check_b2c1eed80d09_42 e :=
  met_iff check_b2c1eed80d09_42 e
example : tests check_b2c1eed80d09_42 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昆明市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c582ee0659
原文节选
第十六条（节选）　县（市、区）城市道路行政主管部门应当严格执行国家城市道路养护的有关技术规范，
办理程度核对
-/
def check_683f3652a228_16 : Rule := ⟨"县（市、区）城市道路行政主管部门", .quality, "严格", "执行国家城市道路养护的有关技术规范"⟩
theorem rule_683f3652a228_16 (e : Evidence) :
    review check_683f3652a228_16 e = .met ↔ fulfilled check_683f3652a228_16 e :=
  met_iff check_683f3652a228_16 e
example : tests check_683f3652a228_16 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昆明市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d22b5222a1c
原文节选
第二十三条（节选）　建设单位必须按照批准的绿化工程设计方案进行施工。
行动与明示依据核对
-/
def check_9068056a7dfd_23 : Rule := ⟨"建设单位", .reference, "按照批准的绿化工程设计方案", "进行施工"⟩
theorem rule_9068056a7dfd_23 (e : Evidence) :
    review check_9068056a7dfd_23 e = .met ↔ fulfilled check_9068056a7dfd_23 e :=
  met_iff check_9068056a7dfd_23 e
example : tests check_9068056a7dfd_23 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昆明市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1394fac551d5f
原文节选
第四条（节选）　市、县（市、区）人民政府应当优先发展公共交通，
行动优先性核对
-/
def check_b8e5cba23f30_4 : Rule := ⟨"市、县（市、区）人民政府", .priority, "优先", "发展公共交通"⟩
theorem rule_b8e5cba23f30_4 (e : Evidence) :
    review check_b8e5cba23f30_4 e = .met ↔ fulfilled check_b8e5cba23f30_4 e :=
  met_iff check_b8e5cba23f30_4 e
example : tests check_b8e5cba23f30_4 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昆明市工资支付条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9196f4872763
原文节选
第十九条（节选）　建设单位应当按照规定缴存工资保证金。
行动与明示依据核对
-/
def check_3aa9a383fe68_19 : Rule := ⟨"建设单位", .reference, "按照规定", "缴存工资保证金"⟩
theorem rule_3aa9a383fe68_19 (e : Evidence) :
    review check_3aa9a383fe68_19 e = .met ↔ fulfilled check_3aa9a383fe68_19 e :=
  met_iff check_3aa9a383fe68_19 e
example : tests check_3aa9a383fe68_19 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昆明市工资支付条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9196f4872763
原文节选
第二十八条（节选）　非因劳动者原因造成单位停工、停产，在一个工资支付周期内的，用人单位应当按照劳动合同约定的标准支付劳动者工资。
行动与明示依据核对
-/
def check_3aa9a383fe68_28 : Rule := ⟨"非因劳动者原因造成单位停工、停产，在一个工资支付周期内的，用人单位", .reference, "按照劳动合同约定的标准", "支付劳动者工资"⟩
theorem rule_3aa9a383fe68_28 (e : Evidence) :
    review check_3aa9a383fe68_28 e = .met ↔ fulfilled check_3aa9a383fe68_28 e :=
  met_iff check_3aa9a383fe68_28 e
example : tests check_3aa9a383fe68_28 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昆明市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016680e03b6f05f4
原文节选
第二十八条（节选）　市、县（市、区）应当逐步建立统一的公共信用信息平台，
办理程度核对
-/
def check_7299504fe63b_28 : Rule := ⟨"市、县（市、区）", .quality, "逐步", "建立统一的公共信用信息平台"⟩
theorem rule_7299504fe63b_28 (e : Evidence) :
    review check_7299504fe63b_28 e = .met ↔ fulfilled check_7299504fe63b_28 e :=
  met_iff check_7299504fe63b_28 e
example : tests check_7299504fe63b_28 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昆明市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180923ce0875ee0
原文节选
第四条（节选）　开展物业管理活动，应当依法保护业主、物业使用人的隐私和个人信息。
行动合法性核对
-/
def check_d9b6de488bcc_4 : Rule := ⟨"开展物业管理活动，", .lawful, "依法", "保护业主、物业使用人的隐私和个人信息"⟩
theorem rule_d9b6de488bcc_4 (e : Evidence) :
    review check_d9b6de488bcc_4 e = .met ↔ fulfilled check_d9b6de488bcc_4 e :=
  met_iff check_d9b6de488bcc_4 e
example : tests check_d9b6de488bcc_4 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昆明市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d2631e02a52
原文节选
第九条（节选）　产生生活垃圾的单位和个人应当按照规定缴纳生活垃圾处理费。
行动与明示依据核对
-/
def check_8e05d4791ce3_9 : Rule := ⟨"产生生活垃圾的单位和个人", .reference, "按照规定", "缴纳生活垃圾处理费"⟩
theorem rule_8e05d4791ce3_9 (e : Evidence) :
    review check_8e05d4791ce3_9 e = .met ↔ fulfilled check_8e05d4791ce3_9 e :=
  met_iff check_8e05d4791ce3_9 e
example : tests check_8e05d4791ce3_9 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昆明市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d2631e02a52
原文节选
第十条（节选）　机关、社会团体、企事业单位以及其他组织应当依法保障环卫作业人员劳动报酬和福利待遇，
行动合法性核对
-/
def check_8e05d4791ce3_10 : Rule := ⟨"机关、社会团体、企事业单位以及其他组织", .lawful, "依法", "保障环卫作业人员劳动报酬和福利待遇"⟩
theorem rule_8e05d4791ce3_10 (e : Evidence) :
    review check_8e05d4791ce3_10 e = .met ↔ fulfilled check_8e05d4791ce3_10 e :=
  met_iff check_8e05d4791ce3_10 e
example : tests check_8e05d4791ce3_10 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昆明市石寨山大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ddaa13706f9c
原文节选
第十九条（节选）　司法机关以及其他行政执法机关在查处案件中依法收缴与石寨山大遗址有关的文物，应当依法依规移交晋宁区人民政府文物行政部门。
行动合法性核对
-/
def check_f78206499c73_19 : Rule := ⟨"司法机关以及其他行政执法机关在查处案件中依法收缴与石寨山大遗址有关的文物，", .lawful, "依法依规", "移交晋宁区人民政府文物行政部门"⟩
theorem rule_f78206499c73_19 (e : Evidence) :
    review check_f78206499c73_19 e = .met ↔ fulfilled check_f78206499c73_19 e :=
  met_iff check_f78206499c73_19 e
example : tests check_f78206499c73_19 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昆明市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180922705505945
原文节选
第三十三条（节选）　医疗保障经办机构、税务部门、定点医药机构以及其他相关部门和单位，应当妥善保管与社会医疗保险基金收支相关的登记、申报、支付结算等档案和凭证。
办理程度核对
-/
def check_b32455d340b4_33 : Rule := ⟨"医疗保障经办机构、税务部门、定点医药机构以及其他相关部门和单位，", .quality, "妥善", "保管与社会医疗保险基金收支相关的登记、申报、支付结算等档案和凭证"⟩
theorem rule_b32455d340b4_33 (e : Evidence) :
    review check_b32455d340b4_33 e = .met ↔ fulfilled check_b32455d340b4_33 e :=
  met_iff check_b32455d340b4_33 e
example : tests check_b32455d340b4_33 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昆明市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180922705505945
原文节选
第四十三条（节选）　医疗保障行政部门对定点医药机构、人员的日常监督检查结果、行政处罚结果等情况，应当按照国家有关规定纳入全国信用信息共享平台和其他相关信息公示系统并实施惩戒。
行动与明示依据核对
-/
def check_b32455d340b4_43 : Rule := ⟨"医疗保障行政部门对定点医药机构、人员的日常监督检查结果、行政处罚结果等情况，", .reference, "按照国家有关规定", "纳入全国信用信息共享平台和其他相关信息公示系统并实施惩戒"⟩
theorem rule_b32455d340b4_43 (e : Evidence) :
    review check_b32455d340b4_43 e = .met ↔ fulfilled check_b32455d340b4_43 e :=
  met_iff check_b32455d340b4_43 e
example : tests check_b32455d340b4_43 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昆明市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba32157f6258
原文节选
第二十六条（节选）　市、县（市、区）人民政府应当优先发展城乡公共交通，
行动优先性核对
-/
def check_961704906fb9_26 : Rule := ⟨"市、县（市、区）人民政府", .priority, "优先", "发展城乡公共交通"⟩
theorem rule_961704906fb9_26 (e : Evidence) :
    review check_961704906fb9_26 e = .met ↔ fulfilled check_961704906fb9_26 e :=
  met_iff check_961704906fb9_26 e
example : tests check_961704906fb9_26 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昆明滇池国家旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c799ab0873
原文节选
第七条（节选）　管委会应当按照精简、效能的原则设立工作部门，
行动与明示依据核对
-/
def check_673143c14a88_7 : Rule := ⟨"管委会", .reference, "按照精简、效能的原则", "设立工作部门"⟩
theorem rule_673143c14a88_7 (e : Evidence) :
    review check_673143c14a88_7 e = .met ↔ fulfilled check_673143c14a88_7 e :=
  met_iff check_673143c14a88_7 e
example : tests check_673143c14a88_7 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《昆明经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f604d72da
原文节选
第八条（节选）　管委会应当按照精简、高效的原则设立工作部门，
行动与明示依据核对
-/
def check_757eb7f43d28_8 : Rule := ⟨"管委会", .reference, "按照精简、高效的原则", "设立工作部门"⟩
theorem rule_757eb7f43d28_8 (e : Evidence) :
    review check_757eb7f43d28_8 e = .met ↔ fulfilled check_757eb7f43d28_8 e :=
  met_iff check_757eb7f43d28_8 e
example : tests check_757eb7f43d28_8 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

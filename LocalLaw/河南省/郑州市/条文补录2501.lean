import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《郑州市不动产登记服务条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f018210f19a222918
原文节选
第十二条（节选）　已确定的不动产单元确需分割、合并、调整边界，且符合规划、用地、建设、消防等相关规定的，不动产登记机构应当依法提供登记服务。
行动合法性核对
-/
def check_6aed884532a2_12 : Rule := ⟨"已确定的不动产单元确需分割、合并、调整边界，且符合规划、用地、建设、消防等相关规定的，不动产登记机构", .lawful, "依法", "提供登记服务"⟩
theorem rule_6aed884532a2_12 (e : Evidence) :
    review check_6aed884532a2_12 e = .met ↔ fulfilled check_6aed884532a2_12 e :=
  met_iff check_6aed884532a2_12 e
example : tests check_6aed884532a2_12 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《郑州市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809a43311243
原文节选
第十六条（节选）　住房租赁企业、房地产经纪机构应当依法办理市场主体登记。
行动合法性核对
-/
def check_607d4feb01b4_16 : Rule := ⟨"住房租赁企业、房地产经纪机构", .lawful, "依法", "办理市场主体登记"⟩
theorem rule_607d4feb01b4_16 (e : Evidence) :
    review check_607d4feb01b4_16 e = .met ↔ fulfilled check_607d4feb01b4_16 e :=
  met_iff check_607d4feb01b4_16 e
example : tests check_607d4feb01b4_16 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《郑州市农业投资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb1791a84
原文节选
第三十一条（节选）　农业投资项目应当按照规定实行合同制、项目资金管理责任制和项目法人责任制等管理制度。
行动与明示依据核对
-/
def check_d4abce5eb44e_31 : Rule := ⟨"农业投资项目", .reference, "按照规定", "实行合同制、项目资金管理责任制和项目法人责任制等管理制度"⟩
theorem rule_d4abce5eb44e_31 (e : Evidence) :
    review check_d4abce5eb44e_31 e = .met ↔ fulfilled check_d4abce5eb44e_31 e :=
  met_iff check_d4abce5eb44e_31 e
example : tests check_d4abce5eb44e_31 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《郑州市农村财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838d9737856
原文节选
第三十一条（节选）　重大审计事项的审计报告还应当按规定报送上级农业行政管理部门和有关部门。
行动与明示依据核对
-/
def check_ca8aee5d1914_31 : Rule := ⟨"重大审计事项的审计报告还", .reference, "按规定", "报送上级农业行政管理部门和有关部门"⟩
theorem rule_ca8aee5d1914_31 (e : Evidence) :
    review check_ca8aee5d1914_31 e = .met ↔ fulfilled check_ca8aee5d1914_31 e :=
  met_iff check_ca8aee5d1914_31 e
example : tests check_ca8aee5d1914_31 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《郑州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cc6930612f62
原文节选
第十一条（节选）　编制立法规划和立法计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_c00845561029_11 : Rule := ⟨"编制立法规划和立法计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_c00845561029_11 (e : Evidence) :
    review check_c00845561029_11 e = .met ↔ fulfilled check_c00845561029_11 e :=
  met_iff check_c00845561029_11 e
example : tests check_c00845561029_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第四条（节选）　各类城镇新区、产业集聚区、开发区、园区等应当统一纳入城市规划、镇规划。
办理程度核对
-/
def check_61601bbe5521_4 : Rule := ⟨"各类城镇新区、产业集聚区、开发区、园区等", .quality, "统一", "纳入城市规划、镇规划"⟩
theorem rule_61601bbe5521_4 (e : Evidence) :
    review check_61601bbe5521_4 e = .met ↔ fulfilled check_61601bbe5521_4 e :=
  met_iff check_61601bbe5521_4 e
example : tests check_61601bbe5521_4 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《郑州市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aec13f75ad
原文节选
第十五条（节选）　组织编制控制性详细规划，应当充分听取有关部门和单位的意见。
办理程度核对
-/
def check_61601bbe5521_15 : Rule := ⟨"组织编制控制性详细规划，", .quality, "充分", "听取有关部门和单位的意见"⟩
theorem rule_61601bbe5521_15 (e : Evidence) :
    review check_61601bbe5521_15 e = .met ↔ fulfilled check_61601bbe5521_15 e :=
  met_iff check_61601bbe5521_15 e
example : tests check_61601bbe5521_15 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《郑州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f96baa762bbd
原文节选
第十五条（节选）　建设公共汽车客运首末站、枢纽站等设施，应当按照国家有关规定配置和完善公众出行信息服务系统、车辆运营调度系统、安全监控和防范系统、应急处置系统、消防安全系统，
行动与明示依据核对
-/
def check_30f08d120002_15 : Rule := ⟨"建设公共汽车客运首末站、枢纽站等设施，", .reference, "按照国家有关规定", "配置和完善公众出行信息服务系统、车辆运营调度系统、安全监控和防范系统、应急处置系统、消防安全系统"⟩
theorem rule_30f08d120002_15 (e : Evidence) :
    review check_30f08d120002_15 e = .met ↔ fulfilled check_30f08d120002_15 e :=
  met_iff check_30f08d120002_15 e
example : tests check_30f08d120002_15 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《郑州市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175f96baa762bbd
原文节选
第二十一条（节选）　有关部门应当严格执行国家、省、市有关优先发展城市公共交通方面的优惠政策。
办理程度核对
-/
def check_30f08d120002_21 : Rule := ⟨"有关部门", .quality, "严格", "执行国家、省、市有关优先发展城市公共交通方面的优惠政策"⟩
theorem rule_30f08d120002_21 (e : Evidence) :
    review check_30f08d120002_21 e = .met ↔ fulfilled check_30f08d120002_21 e :=
  met_iff check_30f08d120002_21 e
example : tests check_30f08d120002_21 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《郑州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6
原文节选
第三十一条（节选）　居民区、沿街门店、集贸市场、商品交易市场等场所应当按照规定设置垃圾容器，
行动与明示依据核对
-/
def check_6c397e3ba8c3_31 : Rule := ⟨"居民区、沿街门店、集贸市场、商品交易市场等场所", .reference, "按照规定", "设置垃圾容器"⟩
theorem rule_6c397e3ba8c3_31 (e : Evidence) :
    review check_6c397e3ba8c3_31 e = .met ↔ fulfilled check_6c397e3ba8c3_31 e :=
  met_iff check_6c397e3ba8c3_31 e
example : tests check_6c397e3ba8c3_31 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《郑州市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d902f117e6
原文节选
第六条（节选）　编制房地产开发规划和年度计划，应当优先安排保障性住房、危旧改造住房和城市基础设施建设中拆迁安置用房的开发项目。
行动优先性核对
-/
def check_5ff23682b654_6 : Rule := ⟨"编制房地产开发规划和年度计划，", .priority, "优先", "安排保障性住房、危旧改造住房和城市基础设施建设中拆迁安置用房的开发项目"⟩
theorem rule_5ff23682b654_6 (e : Evidence) :
    review check_5ff23682b654_6 e = .met ↔ fulfilled check_5ff23682b654_6 e :=
  met_iff check_5ff23682b654_6 e
example : tests check_5ff23682b654_6 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《郑州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a63e028091a
原文节选
第八条（节选）　城市更新区域内的文物保护工作，应当严格执行文物保护相关法律、法规规定。
办理程度核对
-/
def check_acfc08276f16_8 : Rule := ⟨"城市更新区域内的文物保护工作，", .quality, "严格", "执行文物保护相关法律、法规规定"⟩
theorem rule_acfc08276f16_8 (e : Evidence) :
    review check_acfc08276f16_8 e = .met ↔ fulfilled check_acfc08276f16_8 e :=
  met_iff check_acfc08276f16_8 e
example : tests check_acfc08276f16_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《郑州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1a63e028091a
原文节选
第三十四条（节选）　县（市）、区人民政府应当严格审查项目实施方案，
办理程度核对
-/
def check_acfc08276f16_34 : Rule := ⟨"县（市）、区人民政府", .quality, "严格", "审查项目实施方案"⟩
theorem rule_acfc08276f16_34 (e : Evidence) :
    review check_acfc08276f16_34 e = .met ↔ fulfilled check_acfc08276f16_34 e :=
  met_iff check_acfc08276f16_34 e
example : tests check_acfc08276f16_34 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《郑州市城市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8c881971f2c
原文节选
第八条（节选）　机动车所有人应当依法申请办理机动车登记手续。
行动合法性核对
-/
def check_aa2dbb1b1725_8 : Rule := ⟨"机动车所有人", .lawful, "依法", "申请办理机动车登记手续"⟩
theorem rule_aa2dbb1b1725_8 (e : Evidence) :
    review check_aa2dbb1b1725_8 e = .met ↔ fulfilled check_aa2dbb1b1725_8 e :=
  met_iff check_aa2dbb1b1725_8 e
example : tests check_aa2dbb1b1725_8 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《郑州市城市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8c881971f2c
原文节选
第二十五条（节选）　生产时已装备安全带的机动车在行驶时，驾驶人和乘车人应当按照规定使用安全带。
行动与明示依据核对
-/
def check_aa2dbb1b1725_25 : Rule := ⟨"生产时已装备安全带的机动车在行驶时，驾驶人和乘车人", .reference, "按照规定", "使用安全带"⟩
theorem rule_aa2dbb1b1725_25 (e : Evidence) :
    review check_aa2dbb1b1725_25 e = .met ↔ fulfilled check_aa2dbb1b1725_25 e :=
  met_iff check_aa2dbb1b1725_25 e
example : tests check_aa2dbb1b1725_25 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《郑州市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080aba044758c
原文节选
第二十条（节选）　新建、改建、扩建向大气排放污染物的建设项目，应当依法进行生态环境影响评价。
行动合法性核对
-/
def check_9879d3c21ec6_20 : Rule := ⟨"新建、改建、扩建向大气排放污染物的建设项目，", .lawful, "依法", "进行生态环境影响评价"⟩
theorem rule_9879d3c21ec6_20 (e : Evidence) :
    review check_9879d3c21ec6_20 e = .met ↔ fulfilled check_9879d3c21ec6_20 e :=
  met_iff check_9879d3c21ec6_20 e
example : tests check_9879d3c21ec6_20 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《郑州市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193094e14ee1fe7
原文节选
第四十条（节选）　客运出租汽车管理机构及其稽查人员，必须依法履行职责，
行动合法性核对
-/
def check_ab3eb89e0c19_40 : Rule := ⟨"客运出租汽车管理机构及其稽查人员，", .lawful, "依法", "履行职责"⟩
theorem rule_ab3eb89e0c19_40 (e : Evidence) :
    review check_ab3eb89e0c19_40 e = .met ↔ fulfilled check_ab3eb89e0c19_40 e :=
  met_iff check_ab3eb89e0c19_40 e
example : tests check_ab3eb89e0c19_40 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《郑州市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81af99581696
原文节选
第七条（节选）　建设殡葬设施应当依法办理征地、用地等有关手续。
行动合法性核对
-/
def check_4793a41b5594_7 : Rule := ⟨"建设殡葬设施", .lawful, "依法", "办理征地、用地等有关手续"⟩
theorem rule_4793a41b5594_7 (e : Evidence) :
    review check_4793a41b5594_7 e = .met ↔ fulfilled check_4793a41b5594_7 e :=
  met_iff check_4793a41b5594_7 e
example : tests check_4793a41b5594_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《郑州市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e073cd1f5e
原文节选
第十八条（节选）　当事人对涉案物品价格鉴证结论有异议的，可向委托单位提出复核申请，委托单位应当按第十七条规定申请复核。
行动与明示依据核对
-/
def check_0db41c3d6b38_18 : Rule := ⟨"当事人对涉案物品价格鉴证结论有异议的，可向委托单位提出复核申请，委托单位", .reference, "按第十七条规定", "申请复核"⟩
theorem rule_0db41c3d6b38_18 (e : Evidence) :
    review check_0db41c3d6b38_18 e = .met ↔ fulfilled check_0db41c3d6b38_18 e :=
  met_iff check_0db41c3d6b38_18 e
example : tests check_0db41c3d6b38_18 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《郑州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193095199f12019
原文节选
第二十四条（节选）　管道燃气企业与管道燃气用户应当依法签订供用气合同，
行动合法性核对
-/
def check_c436ee3d9097_24 : Rule := ⟨"管道燃气企业与管道燃气用户", .lawful, "依法", "签订供用气合同"⟩
theorem rule_c436ee3d9097_24 (e : Evidence) :
    review check_c436ee3d9097_24 e = .met ↔ fulfilled check_c436ee3d9097_24 e :=
  met_iff check_c436ee3d9097_24 e
example : tests check_c436ee3d9097_24 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《郑州市生态林管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ad234f759b
原文节选
第九条（节选）　市林业行政主管部门和相关县（市）、区人民政府应当按照生态林年度建设计划确定的面积、地点、树种、成活率、时间等要求组织造林。
行动与明示依据核对
-/
def check_ffd240a1b87f_9 : Rule := ⟨"市林业行政主管部门和相关县（市）、区人民政府", .reference, "按照生态林年度建设计划", "确定的面积、地点、树种、成活率、时间等要求组织造林"⟩
theorem rule_ffd240a1b87f_9 (e : Evidence) :
    review check_ffd240a1b87f_9 e = .met ↔ fulfilled check_ffd240a1b87f_9 e :=
  met_iff check_ffd240a1b87f_9 e
example : tests check_ffd240a1b87f_9 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《郑州市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c38ea10702a9
原文节选
第四条（节选）　开发利用矿产资源，应当严格遵守国家有关法律、法规，
办理程度核对
-/
def check_6360480652f7_4 : Rule := ⟨"开发利用矿产资源，", .quality, "严格", "遵守国家有关法律、法规"⟩
theorem rule_6360480652f7_4 (e : Evidence) :
    review check_6360480652f7_4 e = .met ↔ fulfilled check_6360480652f7_4 e :=
  met_iff check_6360480652f7_4 e
example : tests check_6360480652f7_4 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《郑州市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851aade1165
原文节选
第二十五条（节选）　科技馆等专业科普场所和负有科普义务的博物馆、图书馆、群艺馆、美术馆、青少年宫等场所应当充分发挥科普教育功能，
办理程度核对
-/
def check_0ed205d25778_25 : Rule := ⟨"科技馆等专业科普场所和负有科普义务的博物馆、图书馆、群艺馆、美术馆、青少年宫等场所", .quality, "充分", "发挥科普教育功能"⟩
theorem rule_0ed205d25778_25 (e : Evidence) :
    review check_0ed205d25778_25 e = .met ↔ fulfilled check_0ed205d25778_25 e :=
  met_iff check_0ed205d25778_25 e
example : tests check_0ed205d25778_25 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《郑州市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c386b6dd0222
原文节选
第三十一条（节选）　建筑业、园林绿化、环境卫生及住宅小区、单位内部的生态环境用水，应当优先利用中水或雨水。
行动优先性核对
-/
def check_93431f97273a_31 : Rule := ⟨"建筑业、园林绿化、环境卫生及住宅小区、单位内部的生态环境用水，", .priority, "优先", "利用中水或雨水"⟩
theorem rule_93431f97273a_31 (e : Evidence) :
    review check_93431f97273a_31 e = .met ↔ fulfilled check_93431f97273a_31 e :=
  met_iff check_93431f97273a_31 e
example : tests check_93431f97273a_31 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《郑州市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080adbd032002
原文节选
第十条（节选）　市、贾鲁河流域县级人民政府及其有关部门在编制涉及贾鲁河流域的相关规划时，应当严格落实国家、省有关规划和管控要求，
办理程度核对
-/
def check_630ed554cab9_10 : Rule := ⟨"市、贾鲁河流域县级人民政府及其有关部门在编制涉及贾鲁河流域的相关规划时，", .quality, "严格", "落实国家、省有关规划和管控要求"⟩
theorem rule_630ed554cab9_10 (e : Evidence) :
    review check_630ed554cab9_10 e = .met ↔ fulfilled check_630ed554cab9_10 e :=
  met_iff check_630ed554cab9_10 e
example : tests check_630ed554cab9_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《郑州市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080adbd032002
原文节选
第十九条（节选）　市人民政府应当依法落实淮河流域综合规划，
行动合法性核对
-/
def check_630ed554cab9_19 : Rule := ⟨"市人民政府", .lawful, "依法", "落实淮河流域综合规划"⟩
theorem rule_630ed554cab9_19 (e : Evidence) :
    review check_630ed554cab9_19 e = .met ↔ fulfilled check_630ed554cab9_19 e :=
  met_iff check_630ed554cab9_19 e
example : tests check_630ed554cab9_19 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《郑州市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080adbd032002
原文节选
第二十二条（节选）　贾鲁河保护管理区域内的山、岛、岭、水、林、园、湿地等各类建设项目，应当充分利用原有地形、地貌、水体、植被、历史文化遗迹等自然和人文条件，
办理程度核对
-/
def check_630ed554cab9_22 : Rule := ⟨"贾鲁河保护管理区域内的山、岛、岭、水、林、园、湿地等各类建设项目，", .quality, "充分", "利用原有地形、地貌、水体、植被、历史文化遗迹等自然和人文条件"⟩
theorem rule_630ed554cab9_22 (e : Evidence) :
    review check_630ed554cab9_22 e = .met ↔ fulfilled check_630ed554cab9_22 e :=
  met_iff check_630ed554cab9_22 e
example : tests check_630ed554cab9_22 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《郑州市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080adbd032002
原文节选
第二十六条（节选）　市、贾鲁河流域县（市）人民政府编制、实施国土空间规划，应当充分考虑贾鲁河航运发展需求，
办理程度核对
-/
def check_630ed554cab9_26 : Rule := ⟨"市、贾鲁河流域县（市）人民政府编制、实施国土空间规划，", .quality, "充分", "考虑贾鲁河航运发展需求"⟩
theorem rule_630ed554cab9_26 (e : Evidence) :
    review check_630ed554cab9_26 e = .met ↔ fulfilled check_630ed554cab9_26 e :=
  met_iff check_630ed554cab9_26 e
example : tests check_630ed554cab9_26 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《郑州市预防职务犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9dabf2944
原文节选
第二十条（节选）　文化、教育、新闻出版、广播电视等部门，应当充分发挥职能作用，
办理程度核对
-/
def check_16219c7d61df_20 : Rule := ⟨"文化、教育、新闻出版、广播电视等部门，", .quality, "充分", "发挥职能作用"⟩
theorem rule_16219c7d61df_20 (e : Evidence) :
    review check_16219c7d61df_20 e = .met ↔ fulfilled check_16219c7d61df_20 e :=
  met_iff check_16219c7d61df_20 e
example : tests check_16219c7d61df_20 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

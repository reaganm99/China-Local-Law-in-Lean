import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《江苏省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb241c28512c
原文节选
第三条（节选）　继续教育应当逐步建立政府调控、行业指导、单位自主、个人自觉的运行机制。
办理程度核对
-/
def check_f57fb986f099_3 : Rule := ⟨"继续教育", .quality, "逐步", "建立政府调控、行业指导、单位自主、个人自觉的运行机制"⟩
theorem rule_f57fb986f099_3 (e : Evidence) :
    review check_f57fb986f099_3 e = .met ↔ fulfilled check_f57fb986f099_3 e :=
  met_iff check_f57fb986f099_3 e
example : tests check_f57fb986f099_3 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5a7d001329d
原文节选
第十六条（节选）　金融管理部门应当按照国家有关要求推进普惠金融发展，
行动与明示依据核对
-/
def check_9d2013bf8d66_16 : Rule := ⟨"金融管理部门", .reference, "按照国家有关要求", "推进普惠金融发展"⟩
theorem rule_9d2013bf8d66_16 (e : Evidence) :
    review check_9d2013bf8d66_16 e = .met ↔ fulfilled check_9d2013bf8d66_16 e :=
  met_iff check_9d2013bf8d66_16 e
example : tests check_9d2013bf8d66_16 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584c27e641213
原文节选
第二十七条（节选）　有关部门应当按照职责建立乡村人才信息库和需求清单，
行动与明示依据核对
-/
def check_5137605e8517_27 : Rule := ⟨"有关部门", .reference, "按照职责", "建立乡村人才信息库和需求清单"⟩
theorem rule_5137605e8517_27 (e : Evidence) :
    review check_5137605e8517_27 e = .met ↔ fulfilled check_5137605e8517_27 e :=
  met_iff check_5137605e8517_27 e
example : tests check_5137605e8517_27 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5c625bc3449
原文节选
第十三条（节选）　乡（镇）人民政府和城市街道办事处应当按照有关规定设立计划生育办公室，
行动与明示依据核对
-/
def check_eb2e8e50a99c_13 : Rule := ⟨"乡（镇）人民政府和城市街道办事处", .reference, "按照有关规定", "设立计划生育办公室"⟩
theorem rule_eb2e8e50a99c_13 (e : Evidence) :
    review check_eb2e8e50a99c_13 e = .met ↔ fulfilled check_eb2e8e50a99c_13 e :=
  met_iff check_eb2e8e50a99c_13 e
example : tests check_eb2e8e50a99c_13 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5c625bc3449
原文节选
第三十五条（节选）　卫生健康主管部门应当依法进行监督管理。
行动合法性核对
-/
def check_eb2e8e50a99c_35 : Rule := ⟨"卫生健康主管部门", .lawful, "依法", "进行监督管理"⟩
theorem rule_eb2e8e50a99c_35 (e : Evidence) :
    review check_eb2e8e50a99c_35 e = .met ↔ fulfilled check_eb2e8e50a99c_35 e :=
  met_iff check_eb2e8e50a99c_35 e
example : tests check_eb2e8e50a99c_35 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edb71e8c2d2e
原文节选
第五条（节选）　省人民代表大会常务委员会举行会议，应当合理安排会期、议程和日程，
办理程度核对
-/
def check_4ed353778875_5 : Rule := ⟨"省人民代表大会常务委员会举行会议，", .quality, "合理", "安排会期、议程和日程"⟩
theorem rule_4ed353778875_5 (e : Evidence) :
    review check_4ed353778875_5 e = .met ↔ fulfilled check_4ed353778875_5 e :=
  met_iff check_4ed353778875_5 e
example : tests check_4ed353778875_5 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第十条（节选）　省人民代表大会会议举行前，代表应当积极参加统一组织的视察、专题调研等活动，
办理程度核对
-/
def check_294b2a91c307_10 : Rule := ⟨"省人民代表大会会议举行前，代表", .quality, "积极", "参加统一组织的视察、专题调研等活动"⟩
theorem rule_294b2a91c307_10 (e : Evidence) :
    review check_294b2a91c307_10 e = .met ↔ fulfilled check_294b2a91c307_10 e :=
  met_iff check_294b2a91c307_10 e
example : tests check_294b2a91c307_10 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f00564f886c92
原文节选
第二十六条（节选）　省人民代表大会举行会议，应当合理安排会议日程，
办理程度核对
-/
def check_294b2a91c307_26 : Rule := ⟨"省人民代表大会举行会议，", .quality, "合理", "安排会议日程"⟩
theorem rule_294b2a91c307_26 (e : Evidence) :
    review check_294b2a91c307_26 e = .met ↔ fulfilled check_294b2a91c307_26 e :=
  met_iff check_294b2a91c307_26 e
example : tests check_294b2a91c307_26 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第三条（节选）　地方各级人民政府和有关部门应当依法行使职权，
行动合法性核对
-/
def check_db1269d466ad_3 : Rule := ⟨"地方各级人民政府和有关部门", .lawful, "依法", "行使职权"⟩
theorem rule_db1269d466ad_3 (e : Evidence) :
    review check_db1269d466ad_3 e = .met ↔ fulfilled check_db1269d466ad_3 e :=
  met_iff check_db1269d466ad_3 e
example : tests check_db1269d466ad_3 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第五十二条（节选）　不动产登记机构的服务窗口应当统一收取房屋交易、税收申报和不动产登记所需全部材料，
办理程度核对
-/
def check_db1269d466ad_52 : Rule := ⟨"不动产登记机构的服务窗口", .quality, "统一", "收取房屋交易、税收申报和不动产登记所需全部材料"⟩
theorem rule_db1269d466ad_52 (e : Evidence) :
    review check_db1269d466ad_52 e = .met ↔ fulfilled check_db1269d466ad_52 e :=
  met_iff check_db1269d466ad_52 e
example : tests check_db1269d466ad_52 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第五十八条（节选）　对直接涉及公共安全和人民群众生命健康等特殊行业、重点领域，应当依法开展全覆盖重点监管，
行动合法性核对
-/
def check_db1269d466ad_58 : Rule := ⟨"对直接涉及公共安全和人民群众生命健康等特殊行业、重点领域，", .lawful, "依法", "开展全覆盖重点监管"⟩
theorem rule_db1269d466ad_58 (e : Evidence) :
    review check_db1269d466ad_58 e = .met ↔ fulfilled check_db1269d466ad_58 e :=
  met_iff check_db1269d466ad_58 e
example : tests check_db1269d466ad_58 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省促进政务服务便利化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f8e26e281c28
原文节选
第十一条（节选）　政务服务大厅应当科学安排公共空间，
办理程度核对
-/
def check_7f9882335c0b_11 : Rule := ⟨"政务服务大厅", .quality, "科学", "安排公共空间"⟩
theorem rule_7f9882335c0b_11 (e : Evidence) :
    review check_7f9882335c0b_11 e = .met ↔ fulfilled check_7f9882335c0b_11 e :=
  met_iff check_7f9882335c0b_11 e
example : tests check_7f9882335c0b_11 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b80588348a8
原文节选
第二十一条（节选）　示范区应当严格落实划定的永久基本农田保护红线、生态保护红线、城镇开发边界和文化保护控制线，
办理程度核对
-/
def check_49cd1e9671ef_21 : Rule := ⟨"示范区", .quality, "严格", "落实划定的永久基本农田保护红线、生态保护红线、城镇开发边界和文化保护控制线"⟩
theorem rule_49cd1e9671ef_21 (e : Evidence) :
    review check_49cd1e9671ef_21 e = .met ↔ fulfilled check_49cd1e9671ef_21 e :=
  met_iff check_49cd1e9671ef_21 e
example : tests check_49cd1e9671ef_21 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c8baca3b7c
原文节选
第十四条（节选）　公路建设资金应当依法加强管理，
行动合法性核对
-/
def check_e1ae4f51926f_14 : Rule := ⟨"公路建设资金", .lawful, "依法", "加强管理"⟩
theorem rule_e1ae4f51926f_14 (e : Evidence) :
    review check_e1ae4f51926f_14 e = .met ↔ fulfilled check_e1ae4f51926f_14 e :=
  met_iff check_e1ae4f51926f_14 e
example : tests check_e1ae4f51926f_14 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省农村水利条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d0784e0c4754
原文节选
第十四条（节选）　农村水利工程建设项目应当按照有关技术标准设置计量、监测、信息控制等管理设施和巡检道路、管理用房等附属设施，
行动与明示依据核对
-/
def check_f9e081984c0b_14 : Rule := ⟨"农村水利工程建设项目", .reference, "按照有关技术标准", "设置计量、监测、信息控制等管理设施和巡检道路、管理用房等附属设施"⟩
theorem rule_f9e081984c0b_14 (e : Evidence) :
    review check_f9e081984c0b_14 e = .met ↔ fulfilled check_f9e081984c0b_14 e :=
  met_iff check_f9e081984c0b_14 e
example : tests check_f9e081984c0b_14 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33
原文节选
第十七条（节选）　成员身份确认应当平等保护妇女、老年人、未成年人、残疾人和少数民族的合法权益。
办理程度核对
-/
def check_59d375b99fa9_17 : Rule := ⟨"成员身份确认", .quality, "平等", "保护妇女、老年人、未成年人、残疾人和少数民族的合法权益"⟩
theorem rule_59d375b99fa9_17 (e : Evidence) :
    review check_59d375b99fa9_17 e = .met ↔ fulfilled check_59d375b99fa9_17 e :=
  met_iff check_59d375b99fa9_17 e
example : tests check_59d375b99fa9_17 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33
原文节选
第四十九条（节选）　农村集体经济组织审计工作应当依法接受县级以上农村集体资产主管部门和审计机关的业务指导和监督。
行动合法性核对
-/
def check_59d375b99fa9_49 : Rule := ⟨"农村集体经济组织审计工作", .lawful, "依法", "接受县级以上农村集体资产主管部门和审计机关的业务指导和监督"⟩
theorem rule_59d375b99fa9_49 (e : Evidence) :
    review check_59d375b99fa9_49 e = .met ↔ fulfilled check_59d375b99fa9_49 e :=
  met_iff check_59d375b99fa9_49 e
example : tests check_59d375b99fa9_49 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca2554e017ca609f54408e0
原文节选
第四十三条（节选）　财政、审计、农业农村等有关部门应当依法对农民专业合作社获得的财政补助资金使用情况进行监督。
行动合法性核对
-/
def check_fdf7ffda665f_43 : Rule := ⟨"财政、审计、农业农村等有关部门", .lawful, "依法", "对农民专业合作社获得的财政补助资金使用情况进行监督"⟩
theorem rule_fdf7ffda665f_43 (e : Evidence) :
    review check_fdf7ffda665f_43 e = .met ↔ fulfilled check_fdf7ffda665f_43 e :=
  met_iff check_fdf7ffda665f_43 e
example : tests check_fdf7ffda665f_43 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第十二条（节选）　制定立法规划和立法计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_b6c8d2f959a6_12 : Rule := ⟨"制定立法规划和立法计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_b6c8d2f959a6_12 (e : Evidence) :
    review check_b6c8d2f959a6_12 e = .met ↔ fulfilled check_b6c8d2f959a6_12 e :=
  met_iff check_b6c8d2f959a6_12 e
example : tests check_b6c8d2f959a6_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省制定和批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc59da2e2017e
原文节选
第十八条（节选）　专门委员会、常务委员会工作机构应当提前参与有关方面的地方性法规起草工作。
行动时效性核对
-/
def check_b6c8d2f959a6_18 : Rule := ⟨"专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的地方性法规起草工作"⟩
theorem rule_b6c8d2f959a6_18 (e : Evidence) :
    review check_b6c8d2f959a6_18 e = .met ↔ fulfilled check_b6c8d2f959a6_18 e :=
  met_iff check_b6c8d2f959a6_18 e
example : tests check_b6c8d2f959a6_18 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a9001865834f2916ab1
原文节选
第五条（节选）　用人单位和职工、城乡居民应当依法缴纳基本医疗保险费。
行动合法性核对
-/
def check_270edf5e71bd_5 : Rule := ⟨"用人单位和职工、城乡居民", .lawful, "依法", "缴纳基本医疗保险费"⟩
theorem rule_270edf5e71bd_5 (e : Evidence) :
    review check_270edf5e71bd_5 e = .met ↔ fulfilled check_270edf5e71bd_5 e :=
  met_iff check_270edf5e71bd_5 e
example : tests check_270edf5e71bd_5 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0f82d10a4
原文节选
第十二条（节选）　对华侨捐赠的工程项目，计划、规划、土地、建设、环保等部门应当优先办理有关手续；
行动优先性核对
-/
def check_920ea95cbe14_12 : Rule := ⟨"对华侨捐赠的工程项目，计划、规划、土地、建设、环保等部门", .priority, "优先", "办理有关手续"⟩
theorem rule_920ea95cbe14_12 (e : Evidence) :
    review check_920ea95cbe14_12 e = .met ↔ fulfilled check_920ea95cbe14_12 e :=
  met_iff check_920ea95cbe14_12 e
example : tests check_920ea95cbe14_12 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c22c9f4492f
原文节选
第八条（节选）　妇女联合会应当依法履行反家庭暴力职责，
行动合法性核对
-/
def check_dd8c7fba045f_8 : Rule := ⟨"妇女联合会", .lawful, "依法", "履行反家庭暴力职责"⟩
theorem rule_dd8c7fba045f_8 (e : Evidence) :
    review check_dd8c7fba045f_8 e = .met ↔ fulfilled check_dd8c7fba045f_8 e :=
  met_iff check_dd8c7fba045f_8 e
example : tests check_dd8c7fba045f_8 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c22c9f4492f
原文节选
第四十三条（节选）　人民法院应当依法受理人身安全保护令申请，
行动合法性核对
-/
def check_dd8c7fba045f_43 : Rule := ⟨"人民法院", .lawful, "依法", "受理人身安全保护令申请"⟩
theorem rule_dd8c7fba045f_43 (e : Evidence) :
    review check_dd8c7fba045f_43 e = .met ↔ fulfilled check_dd8c7fba045f_43 e :=
  met_iff check_dd8c7fba045f_43 e
example : tests check_dd8c7fba045f_43 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d50d12e3bfd
原文节选
第三十一条（节选）　发展规划以及专项规划、区域规划的编制和实施工作，应当依法接受人大监督、政协民主监督、审计监督和社会监督。
行动合法性核对
-/
def check_e55bd150b552_31 : Rule := ⟨"发展规划以及专项规划、区域规划的编制和实施工作，", .lawful, "依法", "接受人大监督、政协民主监督、审计监督和社会监督"⟩
theorem rule_e55bd150b552_31 (e : Evidence) :
    review check_e55bd150b552_31 e = .met ↔ fulfilled check_e55bd150b552_31 e :=
  met_iff check_e55bd150b552_31 e
example : tests check_e55bd150b552_31 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee4bf9a65c31
原文节选
第四十八条（节选）　选民应当主动参加投票。
办理程度核对
-/
def check_85a0262c198f_48 : Rule := ⟨"选民", .quality, "主动", "参加投票"⟩
theorem rule_85a0262c198f_48 (e : Evidence) :
    review check_85a0262c198f_48 e = .met ↔ fulfilled check_85a0262c198f_48 e :=
  met_iff check_85a0262c198f_48 e
example : tests check_85a0262c198f_48 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bb553dc47f7
原文节选
第十条（节选）　产生、收集、贮存、运输、利用、处置工业固体废物、建筑垃圾、医疗废物等固体废物的单位和其他生产经营者，应当按照国家和省有关规定记录、报送相关信息。
行动与明示依据核对
-/
def check_b3896a6eb331_10 : Rule := ⟨"产生、收集、贮存、运输、利用、处置工业固体废物、建筑垃圾、医疗废物等固体废物的单位和其他生产经营者，", .reference, "按照国家和省有关规定", "记录、报送相关信息"⟩
theorem rule_b3896a6eb331_10 (e : Evidence) :
    review check_b3896a6eb331_10 e = .met ↔ fulfilled check_b3896a6eb331_10 e :=
  met_iff check_b3896a6eb331_10 e
example : tests check_b3896a6eb331_10 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第十一条（节选）　编制国土空间规划，应当依法进行环境影响评价。
行动合法性核对
-/
def check_9ab3ca9b6267_11 : Rule := ⟨"编制国土空间规划，", .lawful, "依法", "进行环境影响评价"⟩
theorem rule_9ab3ca9b6267_11 (e : Evidence) :
    review check_9ab3ca9b6267_11 e = .met ↔ fulfilled check_9ab3ca9b6267_11 e :=
  met_iff check_9ab3ca9b6267_11 e
example : tests check_9ab3ca9b6267_11 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f713ffd02b6
原文节选
第三十一条（节选）　设区的市、县（市、区）人民政府应当严格执行国土空间规划，
办理程度核对
-/
def check_9ab3ca9b6267_31 : Rule := ⟨"设区的市、县（市、区）人民政府", .quality, "严格", "执行国土空间规划"⟩
theorem rule_9ab3ca9b6267_31 (e : Evidence) :
    review check_9ab3ca9b6267_31 e = .met ↔ fulfilled check_9ab3ca9b6267_31 e :=
  met_iff check_9ab3ca9b6267_31 e
example : tests check_9ab3ca9b6267_31 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
原文节选
第三十一条（节选）　实施土壤污染风险管控、修复活动，应当依法编制土壤污染状况调查报告、风险评估报告、修复方案、风险管控效果评估报告、修复效果评估报告。
行动合法性核对
-/
def check_0a2b1f5bf235_31 : Rule := ⟨"实施土壤污染风险管控、修复活动，", .lawful, "依法", "编制土壤污染状况调查报告、风险评估报告、修复方案、风险管控效果评估报告、修复效果评估报告"⟩
theorem rule_0a2b1f5bf235_31 (e : Evidence) :
    review check_0a2b1f5bf235_31 e = .met ↔ fulfilled check_0a2b1f5bf235_31 e :=
  met_iff check_0a2b1f5bf235_31 e
example : tests check_0a2b1f5bf235_31 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb4549015e3
原文节选
第四十四条（节选）　用途变更为居住、公共管理与公共服务用地的，变更前应当按照规定进行土壤污染状况调查。
行动与明示依据核对
-/
def check_0a2b1f5bf235_44 : Rule := ⟨"用途变更为居住、公共管理与公共服务用地的，变更前", .reference, "按照规定", "进行土壤污染状况调查"⟩
theorem rule_0a2b1f5bf235_44 (e : Evidence) :
    review check_0a2b1f5bf235_44 e = .met ↔ fulfilled check_0a2b1f5bf235_44 e :=
  met_iff check_0a2b1f5bf235_44 e
example : tests check_0a2b1f5bf235_44 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194168303c658e2
原文节选
第二十七条（节选）　相关设区的市、县（市、区）人民政府应当依法提出本行政区域集中式地下水饮用水水源保护区划定方案，
行动合法性核对
-/
def check_3aa230e66e8c_27 : Rule := ⟨"相关设区的市、县（市、区）人民政府", .lawful, "依法", "提出本行政区域集中式地下水饮用水水源保护区划定方案"⟩
theorem rule_3aa230e66e8c_27 (e : Evidence) :
    review check_3aa230e66e8c_27 e = .met ↔ fulfilled check_3aa230e66e8c_27 e :=
  met_iff check_3aa230e66e8c_27 e
example : tests check_3aa230e66e8c_27 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194168303c658e2
原文节选
第四十一条（节选）　水行政、自然资源、生态环境等主管部门应当按照职责加强监督管理，
行动与明示依据核对
-/
def check_3aa230e66e8c_41 : Rule := ⟨"水行政、自然资源、生态环境等主管部门", .reference, "按照职责", "加强监督管理"⟩
theorem rule_3aa230e66e8c_41 (e : Evidence) :
    review check_3aa230e66e8c_41 e = .met ↔ fulfilled check_3aa230e66e8c_41 e :=
  met_iff check_3aa230e66e8c_41 e
example : tests check_3aa230e66e8c_41 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省城乡供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb8c5393907
原文节选
第四十八条（节选）　市政、绿化、景观、环卫等用水，应当优先使用再生水、雨水和地表水。
行动优先性核对
-/
def check_447d787a3cf1_48 : Rule := ⟨"市政、绿化、景观、环卫等用水，", .priority, "优先", "使用再生水、雨水和地表水"⟩
theorem rule_447d787a3cf1_48 (e : Evidence) :
    review check_447d787a3cf1_48 e = .met ↔ fulfilled check_447d787a3cf1_48 e :=
  met_iff check_447d787a3cf1_48 e
example : tests check_447d787a3cf1_48 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3cd42890ace
原文节选
第九条（节选）　城市绿地系统规划应当合理设置公共绿地、单位附属绿地、居住区绿地、防护绿地、生产绿地和风景林地等，
办理程度核对
-/
def check_bb839f39828d_9 : Rule := ⟨"城市绿地系统规划", .quality, "合理", "设置公共绿地、单位附属绿地、居住区绿地、防护绿地、生产绿地和风景林地等"⟩
theorem rule_bb839f39828d_9 (e : Evidence) :
    review check_bb839f39828d_9 e = .met ↔ fulfilled check_bb839f39828d_9 e :=
  met_iff check_bb839f39828d_9 e
example : tests check_bb839f39828d_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文节选
第三十九条（节选）　省有关部门应当合理保护太湖流域河湖水系，
办理程度核对
-/
def check_f5c26ac4078e_39 : Rule := ⟨"省有关部门", .quality, "合理", "保护太湖流域河湖水系"⟩
theorem rule_f5c26ac4078e_39 (e : Evidence) :
    review check_f5c26ac4078e_39 e = .met ↔ fulfilled check_f5c26ac4078e_39 e :=
  met_iff check_f5c26ac4078e_39 e
example : tests check_f5c26ac4078e_39 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
原文节选
第四条（节选）　本省行政区域内的国家机关、社会团体、企业事业单位、基层群众性自治组织以及其他组织和个人，都应当依法保障妇女的权益。
行动合法性核对
-/
def check_d09616cdb5f5_4 : Rule := ⟨"本省行政区域内的国家机关、社会团体、企业事业单位、基层群众性自治组织以及其他组织和个人，都", .lawful, "依法", "保障妇女的权益"⟩
theorem rule_d09616cdb5f5_4 (e : Evidence) :
    review check_d09616cdb5f5_4 e = .met ↔ fulfilled check_d09616cdb5f5_4 e :=
  met_iff check_d09616cdb5f5_4 e
example : tests check_d09616cdb5f5_4 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文节选
第四十四条（节选）　宗教团体、宗教院校、宗教活动场所应当依法办理税务登记。
行动合法性核对
-/
def check_35d9f85b351c_44 : Rule := ⟨"宗教团体、宗教院校、宗教活动场所", .lawful, "依法", "办理税务登记"⟩
theorem rule_35d9f85b351c_44 (e : Evidence) :
    review check_35d9f85b351c_44 e = .met ↔ fulfilled check_35d9f85b351c_44 e :=
  met_iff check_35d9f85b351c_44 e
example : tests check_35d9f85b351c_44 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818233258ca
原文节选
第八条（节选）　国家农业技术推广机构应当逐步实行综合设置。
办理程度核对
-/
def check_ca67efd60384_8 : Rule := ⟨"国家农业技术推广机构", .quality, "逐步", "实行综合设置"⟩
theorem rule_ca67efd60384_8 (e : Evidence) :
    review check_ca67efd60384_8 e = .met ↔ fulfilled check_ca67efd60384_8 e :=
  met_iff check_ca67efd60384_8 e
example : tests check_ca67efd60384_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9d09c0a94
原文节选
第三条（节选）　工会及其工作人员应当认真履行职责，
办理程度核对
-/
def check_7c677d2a6b44_3 : Rule := ⟨"工会及其工作人员", .quality, "认真", "履行职责"⟩
theorem rule_7c677d2a6b44_3 (e : Evidence) :
    review check_7c677d2a6b44_3 e = .met ↔ fulfilled check_7c677d2a6b44_3 e :=
  met_iff check_7c677d2a6b44_3 e
example : tests check_7c677d2a6b44_3 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128382aee77a3
原文节选
第十四条（节选）　用人单位和归侨、侨眷职工应当依法参加当地的社会保险，
行动合法性核对
-/
def check_1b8f62231854_14 : Rule := ⟨"用人单位和归侨、侨眷职工", .lawful, "依法", "参加当地的社会保险"⟩
theorem rule_1b8f62231854_14 (e : Evidence) :
    review check_1b8f62231854_14 e = .met ↔ fulfilled check_1b8f62231854_14 e :=
  met_iff check_1b8f62231854_14 e
example : tests check_1b8f62231854_14 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818f73ab237679
原文节选
第十八条（节选）　取得执业资格的人类辅助生殖技术和精子库技术服务机构应当依法提供执业范围内的人类辅助生殖技术和精子库技术服务，
行动合法性核对
-/
def check_74545fd0383b_18 : Rule := ⟨"取得执业资格的人类辅助生殖技术和精子库技术服务机构", .lawful, "依法", "提供执业范围内的人类辅助生殖技术和精子库技术服务"⟩
theorem rule_74545fd0383b_18 (e : Evidence) :
    review check_74545fd0383b_18 e = .met ↔ fulfilled check_74545fd0383b_18 e :=
  met_iff check_74545fd0383b_18 e
example : tests check_74545fd0383b_18 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2655b8450a40
原文节选
第三条（节选）　公民行使集会、游行、示威的权利，各级人民政府应当依法予以保障。
行动合法性核对
-/
def check_222e627e9f62_3 : Rule := ⟨"公民行使集会、游行、示威的权利，各级人民政府", .lawful, "依法", "予以保障"⟩
theorem rule_222e627e9f62_3 (e : Evidence) :
    review check_222e627e9f62_3 e = .met ↔ fulfilled check_222e627e9f62_3 e :=
  met_iff check_222e627e9f62_3 e
example : tests check_222e627e9f62_3 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f005b55a117e9
原文节选
第四十九条（节选）　平台企业、与平台企业合作用工的企业，应当依法规范用工，
行动合法性核对
-/
def check_496d2491ef89_49 : Rule := ⟨"平台企业、与平台企业合作用工的企业，", .lawful, "依法", "规范用工"⟩
theorem rule_496d2491ef89_49 (e : Evidence) :
    review check_496d2491ef89_49 e = .met ↔ fulfilled check_496d2491ef89_49 e :=
  met_iff check_496d2491ef89_49 e
example : tests check_496d2491ef89_49 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
原文节选
第二十条（节选）　从事广告经营活动，应当依法办理工商登记，
行动合法性核对
-/
def check_48cf6f57df5d_20 : Rule := ⟨"从事广告经营活动，", .lawful, "依法", "办理工商登记"⟩
theorem rule_48cf6f57df5d_20 (e : Evidence) :
    review check_48cf6f57df5d_20 e = .met ↔ fulfilled check_48cf6f57df5d_20 e :=
  met_iff check_48cf6f57df5d_20 e
example : tests check_48cf6f57df5d_20 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
原文节选
第四十八条（节选）　广告审查机关应当依照职责加强对广告的监督，
行动与明示依据核对
-/
def check_48cf6f57df5d_48 : Rule := ⟨"广告审查机关", .reference, "依照职责", "加强对广告的监督"⟩
theorem rule_48cf6f57df5d_48 (e : Evidence) :
    review check_48cf6f57df5d_48 e = .met ↔ fulfilled check_48cf6f57df5d_48 e :=
  met_iff check_48cf6f57df5d_48 e
example : tests check_48cf6f57df5d_48 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省预防化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3baea9809ad
原文节选
第十七条（节选）　国家机关、企业事业单位、群团组织、社会组织和其他组织应当依法开展法治宣传教育，
行动合法性核对
-/
def check_bfddedf5b047_17 : Rule := ⟨"国家机关、企业事业单位、群团组织、社会组织和其他组织", .lawful, "依法", "开展法治宣传教育"⟩
theorem rule_bfddedf5b047_17 (e : Evidence) :
    review check_bfddedf5b047_17 e = .met ↔ fulfilled check_bfddedf5b047_17 e :=
  met_iff check_bfddedf5b047_17 e
example : tests check_bfddedf5b047_17 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文节选
第四十四条（节选）　网络食品交易第三方平台提供者应当依法履行食品安全职责，
行动合法性核对
-/
def check_62d68ff1a1b0_44 : Rule := ⟨"网络食品交易第三方平台提供者", .lawful, "依法", "履行食品安全职责"⟩
theorem rule_62d68ff1a1b0_44 (e : Evidence) :
    review check_62d68ff1a1b0_44 e = .met ↔ fulfilled check_62d68ff1a1b0_44 e :=
  met_iff check_62d68ff1a1b0_44 e
example : tests check_62d68ff1a1b0_44 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《江西省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ac3104cc29a0
原文节选
第三十五条（节选）　县级以上人民政府有关部门应当在知识产权申请、授权、维权援助、运营转化等方面为中小企业提供服务，减轻中小企业申请和维持知识产权的费用等负担。
县级以上职责
-/
def check_b953d58365b5_35 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "在知识产权申请、授权、维权援助、运营转化等方面为中小企业提供服务，减轻中小企业申请和维持知识产权的费用等负担", false⟩
theorem rule_b953d58365b5_35 (xs : List Entry) :
    review check_b953d58365b5_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b953d58365b5_35 x :=
  witness _ _
example : tests check_b953d58365b5_35 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128127ccf530c
原文节选
第三条（节选）　各级人民政府应当按照国家规定建立义务教育经费保障机制。
各级职责
-/
def check_2df52d3c7884_3 : Rule := ⟨.localLevels, "各级人民政府", "按照国家规定建立义务教育经费保障机制", false⟩
theorem rule_2df52d3c7884_3 (xs : List Entry) :
    review check_2df52d3c7884_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2df52d3c7884_3 x :=
  witness _ _
example : tests check_2df52d3c7884_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128127ccf530c
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当按照规定的职责，做好义务教育的实施工作。
乡镇和街道职责
-/
def check_2df52d3c7884_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照规定的职责，做好义务教育的实施工作", false⟩
theorem rule_2df52d3c7884_6 (xs : List Entry) :
    review check_2df52d3c7884_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2df52d3c7884_6 x :=
  witness _ _
example : tests check_2df52d3c7884_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128127ccf530c
原文节选
第七条（节选）　居（村）民委员会应当协助政府做好工作，督促适龄儿童、少年入学。
村居委员会职责
-/
def check_2df52d3c7884_7 : Rule := ⟨.committees, "居（村）民委员会", "协助政府做好工作，督促适龄儿童、少年入学", false⟩
theorem rule_2df52d3c7884_7 (xs : List Entry) :
    review check_2df52d3c7884_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2df52d3c7884_7 x :=
  witness _ _
example : tests check_2df52d3c7884_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128127ccf530c
原文节选
第三十条（节选）　居（村）民委员会应当予以协助。
村居委员会职责
-/
def check_2df52d3c7884_30 : Rule := ⟨.committees, "居（村）民委员会", "予以协助", false⟩
theorem rule_2df52d3c7884_30 (xs : List Entry) :
    review check_2df52d3c7884_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2df52d3c7884_30 x :=
  witness _ _
example : tests check_2df52d3c7884_30 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128127ccf530c
原文节选
第四十三条（节选）　县级以上人民政府应当根据需要逐步建设农村学校教师周转宿舍。
县级以上职责
-/
def check_2df52d3c7884_43 : Rule := ⟨.countyUp, "县级以上人民政府", "根据需要逐步建设农村学校教师周转宿舍", false⟩
theorem rule_2df52d3c7884_43 (xs : List Entry) :
    review check_2df52d3c7884_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2df52d3c7884_43 x :=
  witness _ _
example : tests check_2df52d3c7884_43 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128127ccf530c
原文节选
第五十一条（节选）　任何单位和个人不得强制或者变相强制学校、教师购买教学辅导资料或者报刊。
普遍禁止
-/
def check_2df52d3c7884_51 : Rule := ⟨.publicActors, "任何单位和个人", "强制或者变相强制学校、教师购买教学辅导资料或者报刊", true⟩
theorem rule_2df52d3c7884_51 (xs : List Entry) :
    review check_2df52d3c7884_51 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2df52d3c7884_51 x :=
  witness _ _
example : tests check_2df52d3c7884_51 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128127ccf530c
原文节选
第五十八条（节选）　任何单位和个人不得擅自减免教育费附加和地方教育附加。
普遍禁止
-/
def check_2df52d3c7884_58 : Rule := ⟨.publicActors, "任何单位和个人", "擅自减免教育费附加和地方教育附加", true⟩
theorem rule_2df52d3c7884_58 (xs : List Entry) :
    review check_2df52d3c7884_58 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2df52d3c7884_58 x :=
  witness _ _
example : tests check_2df52d3c7884_58 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省交通建设工程质量与安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc0d50ba33d6
原文节选
第二十二条（节选）　任何单位和个人不得违反规定指定分包、指定采购或者分割工程。
普遍禁止
-/
def check_27bf1934bd0d_22 : Rule := ⟨.publicActors, "任何单位和个人", "违反规定指定分包、指定采购或者分割工程", true⟩
theorem rule_27bf1934bd0d_22 (xs : List Entry) :
    review check_27bf1934bd0d_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_27bf1934bd0d_22 x :=
  witness _ _
example : tests check_27bf1934bd0d_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864a6709ac0025
原文节选
第二十三条（节选）　县级以上人民政府人力资源和社会保障主管部门应当依法加强公共人力资源服务经费管理。
县级以上职责
-/
def check_c2c209d22cd7_23 : Rule := ⟨.countyUp, "县级以上人民政府人力资源和社会保障主管部门", "依法加强公共人力资源服务经费管理", false⟩
theorem rule_c2c209d22cd7_23 (xs : List Entry) :
    review check_c2c209d22cd7_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c2c209d22cd7_23 x :=
  witness _ _
example : tests check_c2c209d22cd7_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804bf6e465e
原文节选
第三十三条（节选）　县级以上人民政府人力资源和社会保障主管部门应当会同同级地方总工会和企业代表组织，共同协调处理工资集体协商争议。
县级以上职责
-/
def check_835ef11d152a_33 : Rule := ⟨.countyUp, "县级以上人民政府人力资源和社会保障主管部门", "会同同级地方总工会和企业代表组织，共同协调处理工资集体协商争议", false⟩
theorem rule_835ef11d152a_33 (xs : List Entry) :
    review check_835ef11d152a_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_835ef11d152a_33 x :=
  witness _ _
example : tests check_835ef11d152a_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194a554b9811872
原文节选
第十六条（节选）　县级以上人民政府应当建立涉及企业的行政事业性收费监督机制。
县级以上职责
-/
def check_0b1dfaaef8bd_16 : Rule := ⟨.countyUp, "县级以上人民政府", "建立涉及企业的行政事业性收费监督机制", false⟩
theorem rule_0b1dfaaef8bd_16 (xs : List Entry) :
    review check_0b1dfaaef8bd_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0b1dfaaef8bd_16 x :=
  witness _ _
example : tests check_0b1dfaaef8bd_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ad7d2c50d10
原文节选
第五条（节选）　县级以上人民政府财政、发展改革、市场监督管理、审计等部门以及监察机关应当按照各自的职责，配合企业负担监督主管部门依法做好企业负担的监督管理工作。
县级以上职责
-/
def check_9c6fca3bdf23_5 : Rule := ⟨.countyUp, "县级以上人民政府财政、发展改革、市场监督管理、审计等部门以及监察机关", "按照各自的职责，配合企业负担监督主管部门依法做好企业负担的监督管理工作", false⟩
theorem rule_9c6fca3bdf23_5 (xs : List Entry) :
    review check_9c6fca3bdf23_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9c6fca3bdf23_5 x :=
  witness _ _
example : tests check_9c6fca3bdf23_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176647cb2026de8
原文节选
第十三条（节选）　各级人民政府应当建立完善涉政府产权纠纷治理机制，妥善处理历史形成的涉政府产权纠纷问题，加强协调、督办，维护市场主体合法权益。
各级职责
-/
def check_abfeea60a4d5_13 : Rule := ⟨.localLevels, "各级人民政府", "建立完善涉政府产权纠纷治理机制，妥善处理历史形成的涉政府产权纠纷问题，加强协调、督办，维护市场主体合法权益", false⟩
theorem rule_abfeea60a4d5_13 (xs : List Entry) :
    review check_abfeea60a4d5_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_abfeea60a4d5_13 x :=
  witness _ _
example : tests check_abfeea60a4d5_13 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176647cb2026de8
原文节选
第二十三条（节选）　县级以上人民政府及有关部门应当整合共享公共资源交易平台，推进公共资源全过程电子化交易，推进招标投标异地远程评标，依法公开交易及履约信息，保障市场主体平等参与交易活动。
县级以上职责
-/
def check_abfeea60a4d5_23 : Rule := ⟨.countyUp, "县级以上人民政府及有关部门", "整合共享公共资源交易平台，推进公共资源全过程电子化交易，推进招标投标异地远程评标，依法公开交易及履约信息，保障市场主体平等参与交易活动", false⟩
theorem rule_abfeea60a4d5_23 (xs : List Entry) :
    review check_abfeea60a4d5_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_abfeea60a4d5_23 x :=
  witness _ _
example : tests check_abfeea60a4d5_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176647cb2026de8
原文节选
第三十二条（节选）　县级以上人民政府及有关机关、部门应当通过加强预算管理、审计监督、严格责任追究等措施，建立防范和治理机关、事业单位拖欠市场主体账款的长效机制。
县级以上职责
-/
def check_abfeea60a4d5_32 : Rule := ⟨.countyUp, "县级以上人民政府及有关机关、部门", "通过加强预算管理、审计监督、严格责任追究等措施，建立防范和治理机关、事业单位拖欠市场主体账款的长效机制", false⟩
theorem rule_abfeea60a4d5_32 (xs : List Entry) :
    review check_abfeea60a4d5_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_abfeea60a4d5_32 x :=
  witness _ _
example : tests check_abfeea60a4d5_32 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176647cb2026de8
原文节选
第三十八条（节选）　各级人民政府及有关部门应当推动政务服务大厅与全省一体化在线政务服务平台全面对接融合。
各级职责
-/
def check_abfeea60a4d5_38 : Rule := ⟨.localLevels, "各级人民政府及有关部门", "推动政务服务大厅与全省一体化在线政务服务平台全面对接融合", false⟩
theorem rule_abfeea60a4d5_38 (xs : List Entry) :
    review check_abfeea60a4d5_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_abfeea60a4d5_38 x :=
  witness _ _
example : tests check_abfeea60a4d5_38 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176647cb2026de8
原文节选
第四十三条（节选）　县级以上人民政府应当深化投资审批制度改革，精简审批要件，简化技术审查，推动实施一口受理、网上办理、规范透明、限时办结。
县级以上职责
-/
def check_abfeea60a4d5_43 : Rule := ⟨.countyUp, "县级以上人民政府", "深化投资审批制度改革，精简审批要件，简化技术审查，推动实施一口受理、网上办理、规范透明、限时办结", false⟩
theorem rule_abfeea60a4d5_43 (xs : List Entry) :
    review check_abfeea60a4d5_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_abfeea60a4d5_43 x :=
  witness _ _
example : tests check_abfeea60a4d5_43 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176647cb2026de8
原文节选
第四十八条（节选）　各级人民政府及有关部门应当依法编制、公布并及时更新证明事项清单，列明设定依据、索要单位、开具单位、办理指南等。
各级职责
-/
def check_abfeea60a4d5_48 : Rule := ⟨.localLevels, "各级人民政府及有关部门", "依法编制、公布并及时更新证明事项清单，列明设定依据、索要单位、开具单位、办理指南等", false⟩
theorem rule_abfeea60a4d5_48 (xs : List Entry) :
    review check_abfeea60a4d5_48 xs = .conflict ↔ ∃ x ∈ xs, contrary check_abfeea60a4d5_48 x :=
  witness _ _
example : tests check_abfeea60a4d5_48 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176647cb2026de8
原文节选
第五十八条（节选）　各级人民政府应当加强行政执法监督，防止、纠正违法和不当的行政执法行为。
各级职责
-/
def check_abfeea60a4d5_58 : Rule := ⟨.localLevels, "各级人民政府", "加强行政执法监督，防止、纠正违法和不当的行政执法行为", false⟩
theorem rule_abfeea60a4d5_58 (xs : List Entry) :
    review check_abfeea60a4d5_58 xs = .conflict ↔ ∃ x ∈ xs, contrary check_abfeea60a4d5_58 x :=
  witness _ _
example : tests check_abfeea60a4d5_58 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9d2a0330b09
原文节选
第四十条（节选）　县级以上人民政府应当加强对保护示范区（县）的保护和建设，在政策、资金、基础设施建设等方面予以优惠。
县级以上职责
-/
def check_ec49ceb88006_40 : Rule := ⟨.countyUp, "县级以上人民政府", "加强对保护示范区（县）的保护和建设，在政策、资金、基础设施建设等方面予以优惠", false⟩
theorem rule_ec49ceb88006_40 (xs : List Entry) :
    review check_ec49ceb88006_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ec49ceb88006_40 x :=
  witness _ _
example : tests check_ec49ceb88006_40 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省促进发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9959d7e07bd
原文节选
第七条（节选）　县级以上人民政府科技、住房和城乡建设等部门应当指导和支持新型墙体材料产品、技术、工艺和装备的研究和开发，推动新型墙体材料生产向产业化发展。
县级以上职责
-/
def check_5d2f0703a737_7 : Rule := ⟨.countyUp, "县级以上人民政府科技、住房和城乡建设等部门", "指导和支持新型墙体材料产品、技术、工艺和装备的研究和开发，推动新型墙体材料生产向产业化发展", false⟩
theorem rule_5d2f0703a737_7 (xs : List Entry) :
    review check_5d2f0703a737_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5d2f0703a737_7 x :=
  witness _ _
example : tests check_5d2f0703a737_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省促进散装水泥和预拌混凝土发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4bbd3573463
原文节选
第四条（节选）　县级以上人民政府市场监督管理部门应当依法加强对散装水泥和预拌混凝土的质量、计量、价格的监督管理，保护消费者的合法权益，维护市场秩序。
县级以上职责
-/
def check_e9342f51833b_4 : Rule := ⟨.countyUp, "县级以上人民政府市场监督管理部门", "依法加强对散装水泥和预拌混凝土的质量、计量、价格的监督管理，保护消费者的合法权益，维护市场秩序", false⟩
theorem rule_e9342f51833b_4 (xs : List Entry) :
    review check_e9342f51833b_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e9342f51833b_4 x :=
  witness _ _
example : tests check_e9342f51833b_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省保护公民举报权利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e043f2c49
原文节选
第四条（节选）　任何单位和个人不得以任何借口打击报复举报人。
普遍禁止
-/
def check_a748fcf009d4_4 : Rule := ⟨.publicActors, "任何单位和个人", "以任何借口打击报复举报人", true⟩
theorem rule_a748fcf009d4_4 (xs : List Entry) :
    review check_a748fcf009d4_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a748fcf009d4_4 x :=
  witness _ _
example : tests check_a748fcf009d4_4 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省候鸟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f52a5835a77ad
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当做好辖区内候鸟保护有关工作。
乡镇和街道职责
-/
def check_8654a3aeaf9c_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "做好辖区内候鸟保护有关工作", false⟩
theorem rule_8654a3aeaf9c_5 (xs : List Entry) :
    review check_8654a3aeaf9c_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8654a3aeaf9c_5 x :=
  witness _ _
example : tests check_8654a3aeaf9c_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省候鸟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f52a5835a77ad
原文节选
第十七条（节选）　县级以上人民政府林业主管部门与生态环境、水行政、农业农村等部门应当按照各自职责及时调查处理。
县级以上职责
-/
def check_8654a3aeaf9c_17 : Rule := ⟨.countyUp, "县级以上人民政府林业主管部门与生态环境、水行政、农业农村等部门", "按照各自职责及时调查处理", false⟩
theorem rule_8654a3aeaf9c_17 (xs : List Entry) :
    review check_8654a3aeaf9c_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8654a3aeaf9c_17 x :=
  witness _ _
example : tests check_8654a3aeaf9c_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省候鸟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f52a5835a77ad
原文节选
第三十七条（节选）　县级以上人民政府林业主管部门以及其他有关部门应当引导社会资金、当地集体经济组织、村民参与生态观鸟旅游资源和观鸟生态产品的开发，发展观鸟经济，促进乡村振兴。
县级以上职责
-/
def check_8654a3aeaf9c_37 : Rule := ⟨.countyUp, "县级以上人民政府林业主管部门以及其他有关部门", "引导社会资金、当地集体经济组织、村民参与生态观鸟旅游资源和观鸟生态产品的开发，发展观鸟经济，促进乡村振兴", false⟩
theorem rule_8654a3aeaf9c_37 (xs : List Entry) :
    review check_8654a3aeaf9c_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8654a3aeaf9c_37 x :=
  witness _ _
example : tests check_8654a3aeaf9c_37 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省先进制造业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2789e8072440
原文节选
第十五条（节选）　县级以上人民政府及市场监督管理、工业和信息化等部门应当支持加强先进制造业标准、知识产权、品牌建设，鼓励先进制造业企业制定企业标准、参与制定国家标准、行业标准、地方标准，推进区域品牌与集群品牌建设，创建和发展品牌文化，培育区域、行业、企业、产品品牌。
县级以上职责
-/
def check_826a7469f3cf_15 : Rule := ⟨.countyUp, "县级以上人民政府及市场监督管理、工业和信息化等部门", "支持加强先进制造业标准、知识产权、品牌建设，鼓励先进制造业企业制定企业标准、参与制定国家标准、行业标准、地方标准，推进区域品牌与集群品牌建设，创建和发展品牌文化，培育区域、行业、企业、产品品牌", false⟩
theorem rule_826a7469f3cf_15 (xs : List Entry) :
    review check_826a7469f3cf_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_826a7469f3cf_15 x :=
  witness _ _
example : tests check_826a7469f3cf_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省先进制造业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2789e8072440
原文节选
第二十五条（节选）　县级以上人民政府应当依法向本级人大常委会报告本行政区域内先进制造业发展规划、方案的制定、执行与调整，以及重点任务落实、重大项目实施等情况。
县级以上职责
-/
def check_826a7469f3cf_25 : Rule := ⟨.countyUp, "县级以上人民政府", "依法向本级人大常委会报告本行政区域内先进制造业发展规划、方案的制定、执行与调整，以及重点任务落实、重大项目实施等情况", false⟩
theorem rule_826a7469f3cf_25 (xs : List Entry) :
    review check_826a7469f3cf_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_826a7469f3cf_25 x :=
  witness _ _
example : tests check_826a7469f3cf_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62bfed9b0a4e
原文节选
第七条（节选）　村（居）民委员会应当根据村（居）民的需求组织开展群众性文化体育活动，协助当地人民政府开展公共文化服务相关工作。
村居委员会职责
-/
def check_4043d8a9983f_7 : Rule := ⟨.committees, "村（居）民委员会", "根据村（居）民的需求组织开展群众性文化体育活动，协助当地人民政府开展公共文化服务相关工作", false⟩
theorem rule_4043d8a9983f_7 (xs : List Entry) :
    review check_4043d8a9983f_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4043d8a9983f_7 x :=
  witness _ _
example : tests check_4043d8a9983f_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62bfed9b0a4e
原文节选
第十二条（节选）　县级以上人民政府应当将本行政区域内的公共文化设施目录及有关信息予以公布。
县级以上职责
-/
def check_4043d8a9983f_12 : Rule := ⟨.countyUp, "县级以上人民政府", "将本行政区域内的公共文化设施目录及有关信息予以公布", false⟩
theorem rule_4043d8a9983f_12 (xs : List Entry) :
    review check_4043d8a9983f_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4043d8a9983f_12 x :=
  witness _ _
example : tests check_4043d8a9983f_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62bfed9b0a4e
原文节选
第十六条（节选）　各级人民政府、开发区管理机构应当在人员流动量较大的公共场所、务工人员较为集中的区域以及留守老人妇女儿童较为集中的农村地区，配备公共阅览设施、流动图书设施、公共数字文化服务点、体育健身设施等必要的公共文化设施。
各级职责
-/
def check_4043d8a9983f_16 : Rule := ⟨.localLevels, "各级人民政府、开发区管理机构", "在人员流动量较大的公共场所、务工人员较为集中的区域以及留守老人妇女儿童较为集中的农村地区，配备公共阅览设施、流动图书设施、公共数字文化服务点、体育健身设施等必要的公共文化设施", false⟩
theorem rule_4043d8a9983f_16 (xs : List Entry) :
    review check_4043d8a9983f_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4043d8a9983f_16 x :=
  witness _ _
example : tests check_4043d8a9983f_16 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62bfed9b0a4e
原文节选
第十八条（节选）　任何单位和个人不得侵占公共文化设施建设用地或者擅自改变其用途。
普遍禁止
-/
def check_4043d8a9983f_18 : Rule := ⟨.publicActors, "任何单位和个人", "侵占公共文化设施建设用地或者擅自改变其用途", true⟩
theorem rule_4043d8a9983f_18 (xs : List Entry) :
    review check_4043d8a9983f_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4043d8a9983f_18 x :=
  witness _ _
example : tests check_4043d8a9983f_18 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62bfed9b0a4e
原文节选
第二十七条（节选）　县级以上人民政府应当按照国家和本省有关规定推动体育场馆、科技馆、工人文化宫、青少年宫、妇女儿童中心提供免费或者低收费的基本公共文化服务项目。
县级以上职责
-/
def check_4043d8a9983f_27 : Rule := ⟨.countyUp, "县级以上人民政府", "按照国家和本省有关规定推动体育场馆、科技馆、工人文化宫、青少年宫、妇女儿童中心提供免费或者低收费的基本公共文化服务项目", false⟩
theorem rule_4043d8a9983f_27 (xs : List Entry) :
    review check_4043d8a9983f_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4043d8a9983f_27 x :=
  witness _ _
example : tests check_4043d8a9983f_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62bfed9b0a4e
原文节选
第四十四条（节选）　县级以上人民政府文化和旅游部门应当会同有关部门加强对公共文化服务领域志愿服务的指导，建立志愿者招募、管理评价、教育培训和激励保障机制，规范和促进志愿服务活动。
县级以上职责
-/
def check_4043d8a9983f_44 : Rule := ⟨.countyUp, "县级以上人民政府文化和旅游部门", "会同有关部门加强对公共文化服务领域志愿服务的指导，建立志愿者招募、管理评价、教育培训和激励保障机制，规范和促进志愿服务活动", false⟩
theorem rule_4043d8a9983f_44 (xs : List Entry) :
    review check_4043d8a9983f_44 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4043d8a9983f_44 x :=
  witness _ _
example : tests check_4043d8a9983f_44 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省公民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d999085c0873
原文节选
第十二条（节选）　县级以上人民政府有关部门应当根据义务植树规划和年度任务，办好苗木基地，培育良种壮苗，保证义务植树的需要。
县级以上职责
-/
def check_2928b3afe208_12 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "根据义务植树规划和年度任务，办好苗木基地，培育良种壮苗，保证义务植树的需要", false⟩
theorem rule_2928b3afe208_12 (xs : List Entry) :
    review check_2928b3afe208_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2928b3afe208_12 x :=
  witness _ _
example : tests check_2928b3afe208_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文节选
第二十五条（节选）　县级以上人民政府交通运输主管部门应当将公路资产管理情况抄送同级财政部门。
县级以上职责
-/
def check_831da815302e_25 : Rule := ⟨.countyUp, "县级以上人民政府交通运输主管部门", "将公路资产管理情况抄送同级财政部门", false⟩
theorem rule_831da815302e_25 (xs : List Entry) :
    review check_831da815302e_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_831da815302e_25 x :=
  witness _ _
example : tests check_831da815302e_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文节选
第二十八条（节选）　任何单位和个人不得擅自占用、挖掘公路。
普遍禁止
-/
def check_831da815302e_28 : Rule := ⟨.publicActors, "任何单位和个人", "擅自占用、挖掘公路", true⟩
theorem rule_831da815302e_28 (xs : List Entry) :
    review check_831da815302e_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_831da815302e_28 x :=
  witness _ _
example : tests check_831da815302e_28 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文节选
第六十二条（节选）　县级以上人民政府交通运输主管部门、交通运输综合执法机构应当履行监督管理职责，依法检查和制止侵占、损坏、污染公路、公路用地、公路附属设施及其他违反公路法律、法规的行为。
县级以上职责
-/
def check_831da815302e_62 : Rule := ⟨.countyUp, "县级以上人民政府交通运输主管部门、交通运输综合执法机构", "履行监督管理职责，依法检查和制止侵占、损坏、污染公路、公路用地、公路附属设施及其他违反公路法律、法规的行为", false⟩
theorem rule_831da815302e_62 (xs : List Entry) :
    review check_831da815302e_62 xs = .conflict ↔ ∃ x ∈ xs, contrary check_831da815302e_62 x :=
  witness _ _
example : tests check_831da815302e_62 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省公路条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019556d74576451e
原文节选
第六十三条（节选）　县级以上人民政府交通运输主管部门、交通运输综合执法机构应当加强行政执法队伍建设，配备与公路技术等级、通车里程相适应的交通运输综合执法人员和装备。
县级以上职责
-/
def check_831da815302e_63 : Rule := ⟨.countyUp, "县级以上人民政府交通运输主管部门、交通运输综合执法机构", "加强行政执法队伍建设，配备与公路技术等级、通车里程相适应的交通运输综合执法人员和装备", false⟩
theorem rule_831da815302e_63 (xs : List Entry) :
    review check_831da815302e_63 xs = .conflict ↔ ∃ x ∈ xs, contrary check_831da815302e_63 x :=
  witness _ _
example : tests check_831da815302e_63 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0cdb373adb
原文节选
第八条（节选）　任何单位和个人不得破坏、损坏或者非法占用公路、公路用地及公路附属设施。
普遍禁止
-/
def check_ce5dd1c93fb7_8 : Rule := ⟨.publicActors, "任何单位和个人", "破坏、损坏或者非法占用公路、公路用地及公路附属设施", true⟩
theorem rule_ce5dd1c93fb7_8 (xs : List Entry) :
    review check_ce5dd1c93fb7_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ce5dd1c93fb7_8 x :=
  witness _ _
example : tests check_ce5dd1c93fb7_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdc0cdb373adb
原文节选
第三十八条（节选）　任何单位和个人不得损坏、擅自挪动标桩、界桩。
普遍禁止
-/
def check_ce5dd1c93fb7_38 : Rule := ⟨.publicActors, "任何单位和个人", "损坏、擅自挪动标桩、界桩", true⟩
theorem rule_ce5dd1c93fb7_38 (xs : List Entry) :
    review check_ce5dd1c93fb7_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ce5dd1c93fb7_38 x :=
  witness _ _
example : tests check_ce5dd1c93fb7_38 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省军人军属权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776b45f220c8
原文节选
第二十五条（节选）　县级以上人民政府应当加强对退役士兵自主就业的指导和服务，给予技能培训、创业扶持、创业担保贷款、税收减免等优惠政策。
县级以上职责
-/
def check_e2edd1c806f3_25 : Rule := ⟨.countyUp, "县级以上人民政府", "加强对退役士兵自主就业的指导和服务，给予技能培训、创业扶持、创业担保贷款、税收减免等优惠政策", false⟩
theorem rule_e2edd1c806f3_25 (xs : List Entry) :
    review check_e2edd1c806f3_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e2edd1c806f3_25 x :=
  witness _ _
example : tests check_e2edd1c806f3_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省军人抚恤优待办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9d4cdbe0b1f
原文节选
第三条（节选）　县级以上人民政府应当重视和加强军人抚恤优待工作，保障军人的抚恤优待与国民经济和社会发展相适应，保障抚恤优待对象的生活不低于当地平均生活水平。
县级以上职责
-/
def check_4fc0fa2ae057_3 : Rule := ⟨.countyUp, "县级以上人民政府", "重视和加强军人抚恤优待工作，保障军人的抚恤优待与国民经济和社会发展相适应，保障抚恤优待对象的生活不低于当地平均生活水平", false⟩
theorem rule_4fc0fa2ae057_3 (xs : List Entry) :
    review check_4fc0fa2ae057_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4fc0fa2ae057_3 x :=
  witness _ _
example : tests check_4fc0fa2ae057_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183776bddf520d2
原文节选
第二十八条（节选）　任何组织和个人不得强制农民使用某种农业机械技术或者购买某种农业机械产品。
普遍禁止
-/
def check_da1a1e9ed21e_28 : Rule := ⟨.publicActors, "任何组织和个人", "强制农民使用某种农业机械技术或者购买某种农业机械产品", true⟩
theorem rule_da1a1e9ed21e_28 (xs : List Entry) :
    review check_da1a1e9ed21e_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_da1a1e9ed21e_28 x :=
  witness _ _
example : tests check_da1a1e9ed21e_28 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f0198ed78bc
原文节选
第二十九条（节选）　县级以上人民政府农业主管部门应当制定农药、化肥、农膜等农业投入品减量使用计划，推广测土配方施肥、病虫草害绿色防控技术，鼓励、引导农业生产者通过种植绿肥、增施有机肥、种植结构调整等措施培肥地力，治理和改善农业生态环境。
县级以上职责
-/
def check_9daca2d18a89_29 : Rule := ⟨.countyUp, "县级以上人民政府农业主管部门", "制定农药、化肥、农膜等农业投入品减量使用计划，推广测土配方施肥、病虫草害绿色防控技术，鼓励、引导农业生产者通过种植绿肥、增施有机肥、种植结构调整等措施培肥地力，治理和改善农业生态环境", false⟩
theorem rule_9daca2d18a89_29 (xs : List Entry) :
    review check_9daca2d18a89_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9daca2d18a89_29 x :=
  witness _ _
example : tests check_9daca2d18a89_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d9a1ac4a08c7
原文节选
第二十四条（节选）　任何单位和个人不得截留、挪用、拖欠或者用于抵扣各种款项。
普遍禁止
-/
def check_56059db365a8_24 : Rule := ⟨.publicActors, "任何单位和个人", "截留、挪用、拖欠或者用于抵扣各种款项", true⟩
theorem rule_56059db365a8_24 (xs : List Entry) :
    review check_56059db365a8_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_56059db365a8_24 x :=
  witness _ _
example : tests check_56059db365a8_24 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省农田水利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd08e63e0b
原文节选
第二十条（节选）　县级以上人民政府应当建立健全灌排工程运行维护经费的财政补助机制。
县级以上职责
-/
def check_be3134af0827_20 : Rule := ⟨.countyUp, "县级以上人民政府", "建立健全灌排工程运行维护经费的财政补助机制", false⟩
theorem rule_be3134af0827_20 (xs : List Entry) :
    review check_be3134af0827_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_be3134af0827_20 x :=
  witness _ _
example : tests check_be3134af0827_20 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省农田水利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd08e63e0b
原文节选
第二十四条（节选）　各级人民政府应当根据实际情况，推行渠道防渗、喷灌、微灌、滴灌等工程节水灌溉措施，推广控制灌溉、非充分灌溉、节水点灌等节水灌溉技术，降低单位面积灌溉用水量，提高农业灌溉水有效利用率。
各级职责
-/
def check_be3134af0827_24 : Rule := ⟨.localLevels, "各级人民政府", "根据实际情况，推行渠道防渗、喷灌、微灌、滴灌等工程节水灌溉措施，推广控制灌溉、非充分灌溉、节水点灌等节水灌溉技术，降低单位面积灌溉用水量，提高农业灌溉水有效利用率", false⟩
theorem rule_be3134af0827_24 (xs : List Entry) :
    review check_be3134af0827_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_be3134af0827_24 x :=
  witness _ _
example : tests check_be3134af0827_24 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad830a23c1d
原文节选
第八条（节选）　县级以上人民政府信访、发展改革、市场监督管理、财政、民政等有关部门应当依照各自职责，做好医疗纠纷预防与处理的相关工作。
县级以上职责
-/
def check_6bc161365c4e_8 : Rule := ⟨.countyUp, "县级以上人民政府信访、发展改革、市场监督管理、财政、民政等有关部门", "依照各自职责，做好医疗纠纷预防与处理的相关工作", false⟩
theorem rule_6bc161365c4e_8 (xs : List Entry) :
    review check_6bc161365c4e_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6bc161365c4e_8 x :=
  witness _ _
example : tests check_6bc161365c4e_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad830a23c1d
原文节选
第十一条（节选）　县级以上人民政府卫生健康主管部门应当引导医疗机构投保医疗责任险。
县级以上职责
-/
def check_6bc161365c4e_11 : Rule := ⟨.countyUp, "县级以上人民政府卫生健康主管部门", "引导医疗机构投保医疗责任险", false⟩
theorem rule_6bc161365c4e_11 (xs : List Entry) :
    review check_6bc161365c4e_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6bc161365c4e_11 x :=
  witness _ _
example : tests check_6bc161365c4e_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad830a23c1d
原文节选
第三十一条（节选）　县级以上人民政府司法行政部门应当定期对医疗纠纷人民调解员进行业务培训。
县级以上职责
-/
def check_6bc161365c4e_31 : Rule := ⟨.countyUp, "县级以上人民政府司法行政部门", "定期对医疗纠纷人民调解员进行业务培训", false⟩
theorem rule_6bc161365c4e_31 (xs : List Entry) :
    review check_6bc161365c4e_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6bc161365c4e_31 x :=
  witness _ _
example : tests check_6bc161365c4e_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d999beed0875
原文节选
第十一条（节选）　任何单位和个人不得擅自移动或者破坏古树名木保护牌。
普遍禁止
-/
def check_eebe8a9883e1_11 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动或者破坏古树名木保护牌", true⟩
theorem rule_eebe8a9883e1_11 (xs : List Entry) :
    review check_eebe8a9883e1_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_eebe8a9883e1_11 x :=
  witness _ _
example : tests check_eebe8a9883e1_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第三十三条（节选）　任何组织或者个人都不得以任何方式干预选民或者代表自由行使选举权。
普遍禁止
-/
def check_a29e12877af3_33 : Rule := ⟨.publicActors, "任何组织或者个人都", "以任何方式干预选民或者代表自由行使选举权", true⟩
theorem rule_a29e12877af3_33 (xs : List Entry) :
    review check_a29e12877af3_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a29e12877af3_33 x :=
  witness _ _
example : tests check_a29e12877af3_33 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省国防教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dea0b1d22
原文节选
第十三条（节选）　居民委员会、村民委员会应当将国防教育纳入社区、农村社会主义精神文明建设的内容，结合征兵工作、拥军优属以及重大节日、纪念日活动，通过宣传栏、黑板报等形式对居民、村民进行国防教育。
村居委员会职责
-/
def check_6946faa686b2_13 : Rule := ⟨.committees, "居民委员会、村民委员会", "将国防教育纳入社区、农村社会主义精神文明建设的内容，结合征兵工作、拥军优属以及重大节日、纪念日活动，通过宣传栏、黑板报等形式对居民、村民进行国防教育", false⟩
theorem rule_6946faa686b2_13 (xs : List Entry) :
    review check_6946faa686b2_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6946faa686b2_13 x :=
  witness _ _
example : tests check_6946faa686b2_13 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7648c0cba
原文节选
第七条（节选）　县级以上人民政府应当对在地质灾害防治工作中做出突出贡献的单位和个人给予奖励。
县级以上职责
-/
def check_7ae6630cecfb_7 : Rule := ⟨.countyUp, "县级以上人民政府", "对在地质灾害防治工作中做出突出贡献的单位和个人给予奖励", false⟩
theorem rule_7ae6630cecfb_7 (xs : List Entry) :
    review check_7ae6630cecfb_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7ae6630cecfb_7 x :=
  witness _ _
example : tests check_7ae6630cecfb_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7648c0cba
原文节选
第十七条（节选）　任何单位和个人不得擅自向社会发布地质灾害预报。
普遍禁止
-/
def check_7ae6630cecfb_17 : Rule := ⟨.publicActors, "任何单位和个人", "擅自向社会发布地质灾害预报", true⟩
theorem rule_7ae6630cecfb_17 (xs : List Entry) :
    review check_7ae6630cecfb_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7ae6630cecfb_17 x :=
  witness _ _
example : tests check_7ae6630cecfb_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac7648c0cba
原文节选
第三十九条（节选）　任何单位和个人不得侵占、损毁、损坏防治地质灾害的警示标志、监测设施和工程设施。
普遍禁止
-/
def check_7ae6630cecfb_39 : Rule := ⟨.publicActors, "任何单位和个人", "侵占、损毁、损坏防治地质灾害的警示标志、监测设施和工程设施", true⟩
theorem rule_7ae6630cecfb_39 (xs : List Entry) :
    review check_7ae6630cecfb_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7ae6630cecfb_39 x :=
  witness _ _
example : tests check_7ae6630cecfb_39 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874b4a3329d
原文节选
第八条（节选）　任何单位和个人都应当遵守经依法批准并公布的城乡规划，服从规划管理。
普遍义务
-/
def check_e1b3cf9d3cad_8 : Rule := ⟨.publicActors, "任何单位和个人都", "遵守经依法批准并公布的城乡规划，服从规划管理", false⟩
theorem rule_e1b3cf9d3cad_8 (xs : List Entry) :
    review check_e1b3cf9d3cad_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e1b3cf9d3cad_8 x :=
  witness _ _
example : tests check_e1b3cf9d3cad_8 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省城市和镇控制性详细规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280637b847e9
原文节选
第四条（节选）　县级以上人民政府其他有关部门应当按照各自职责，协助做好控制性详细规划的有关工作。
县级以上职责
-/
def check_466bca7dd46a_4 : Rule := ⟨.countyUp, "县级以上人民政府其他有关部门", "按照各自职责，协助做好控制性详细规划的有关工作", false⟩
theorem rule_466bca7dd46a_4 (xs : List Entry) :
    review check_466bca7dd46a_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_466bca7dd46a_4 x :=
  witness _ _
example : tests check_466bca7dd46a_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省城市和镇控制性详细规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280637b847e9
原文节选
第二十二条（节选）　任何单位和个人不得违反控制性详细规划的规定擅自改变规划条件及附图。
普遍禁止
-/
def check_466bca7dd46a_22 : Rule := ⟨.publicActors, "任何单位和个人", "违反控制性详细规划的规定擅自改变规划条件及附图", true⟩
theorem rule_466bca7dd46a_22 (xs : List Entry) :
    review check_466bca7dd46a_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_466bca7dd46a_22 x :=
  witness _ _
example : tests check_466bca7dd46a_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省城市国有土地使用权出让和划拨管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f1f962d4f
原文节选
第五条（节选）　县级以上人民政府发展改革、城乡规划、城建、房产管理、财政、物价、税务等主管部门应当各司其职，配合做好土地使用权管理工作。
县级以上职责
-/
def check_0a05f7f7fd9a_5 : Rule := ⟨.countyUp, "县级以上人民政府发展改革、城乡规划、城建、房产管理、财政、物价、税务等主管部门", "各司其职，配合做好土地使用权管理工作", false⟩
theorem rule_0a05f7f7fd9a_5 (xs : List Entry) :
    review check_0a05f7f7fd9a_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0a05f7f7fd9a_5 x :=
  witness _ _
example : tests check_0a05f7f7fd9a_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文节选
第六条（节选）　县级以上人民政府应当根据大气污染防治目标责任书和大气污染防治计划开展考核评价，将完成情况纳入对本级人民政府有关部门及其负责人和下级人民政府及其负责人年度考核评价内容。
县级以上职责
-/
def check_22c0a992b1de_6 : Rule := ⟨.countyUp, "县级以上人民政府", "根据大气污染防治目标责任书和大气污染防治计划开展考核评价，将完成情况纳入对本级人民政府有关部门及其负责人和下级人民政府及其负责人年度考核评价内容", false⟩
theorem rule_22c0a992b1de_6 (xs : List Entry) :
    review check_22c0a992b1de_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_22c0a992b1de_6 x :=
  witness _ _
example : tests check_22c0a992b1de_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文节选
第三十三条（节选）　县级以上人民政府应当优先发展公共交通事业，规划、建设和设置有利于公众乘坐公共交通运输工具、步行或者使用非机动车的道路、公共交通枢纽站、自行车租赁服务系统、充电加气等基础设施。
县级以上职责
-/
def check_22c0a992b1de_33 : Rule := ⟨.countyUp, "县级以上人民政府", "优先发展公共交通事业，规划、建设和设置有利于公众乘坐公共交通运输工具、步行或者使用非机动车的道路、公共交通枢纽站、自行车租赁服务系统、充电加气等基础设施", false⟩
theorem rule_22c0a992b1de_33 (xs : List Entry) :
    review check_22c0a992b1de_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_22c0a992b1de_33 x :=
  witness _ _
example : tests check_22c0a992b1de_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文节选
第四十条（节选）　县级以上人民政府应当采取措施，逐步淘汰开启式干洗机，减少挥发性有机气体排放。
县级以上职责
-/
def check_22c0a992b1de_40 : Rule := ⟨.countyUp, "县级以上人民政府", "采取措施，逐步淘汰开启式干洗机，减少挥发性有机气体排放", false⟩
theorem rule_22c0a992b1de_40 (xs : List Entry) :
    review check_22c0a992b1de_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_22c0a992b1de_40 x :=
  witness _ _
example : tests check_22c0a992b1de_40 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072bfd0753c9b
原文节选
第四十七条（节选）　任何单位和个人应当配合政府及其有关部门采取重污染天气应急措施。
普遍义务
-/
def check_22c0a992b1de_47 : Rule := ⟨.publicActors, "任何单位和个人", "配合政府及其有关部门采取重污染天气应急措施", false⟩
theorem rule_22c0a992b1de_47 (xs : List Entry) :
    review check_22c0a992b1de_47 xs = .conflict ↔ ∃ x ∈ xs, contrary check_22c0a992b1de_47 x :=
  witness _ _
example : tests check_22c0a992b1de_47 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文节选
第四条（节选）　县级以上人民政府教育督导机构应当加强对学校安全工作的督导，将学校安全工作列入教育督导评估的重要内容。
县级以上职责
-/
def check_16bc05201aec_4 : Rule := ⟨.countyUp, "县级以上人民政府教育督导机构", "加强对学校安全工作的督导，将学校安全工作列入教育督导评估的重要内容", false⟩
theorem rule_16bc05201aec_4 (xs : List Entry) :
    review check_16bc05201aec_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_16bc05201aec_4 x :=
  witness _ _
example : tests check_16bc05201aec_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281294dd531e
原文节选
第五条（节选）　县级以上人民政府司法行政部门应当对学生人身伤害事故纠纷人民调解委员会的调解工作进行指导。
县级以上职责
-/
def check_16bc05201aec_5 : Rule := ⟨.countyUp, "县级以上人民政府司法行政部门", "对学生人身伤害事故纠纷人民调解委员会的调解工作进行指导", false⟩
theorem rule_16bc05201aec_5 (xs : List Entry) :
    review check_16bc05201aec_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_16bc05201aec_5 x :=
  witness _ _
example : tests check_16bc05201aec_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a4e9a020d595d
原文节选
第二十一条（节选）　县级以上人民政府负有安全生产监督管理职责的部门应当将重大事故隐患纳入相关信息系统，建立健全重大事故隐患治理督办制度，督促生产经营单位消除重大事故隐患。
县级以上职责
-/
def check_3dc590c7f321_21 : Rule := ⟨.countyUp, "县级以上人民政府负有安全生产监督管理职责的部门", "将重大事故隐患纳入相关信息系统，建立健全重大事故隐患治理督办制度，督促生产经营单位消除重大事故隐患", false⟩
theorem rule_3dc590c7f321_21 (xs : List Entry) :
    review check_3dc590c7f321_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3dc590c7f321_21 x :=
  witness _ _
example : tests check_3dc590c7f321_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a4e9a020d595d
原文节选
第三十条（节选）　村民委员会、居民委员会应当协助乡（镇）人民政府、街道办事处及有关部门加强污水池、发酵池等有限空间作业人员的安全警示提醒。
村居委员会职责
-/
def check_3dc590c7f321_30 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助乡（镇）人民政府、街道办事处及有关部门加强污水池、发酵池等有限空间作业人员的安全警示提醒", false⟩
theorem rule_3dc590c7f321_30 (xs : List Entry) :
    review check_3dc590c7f321_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3dc590c7f321_30 x :=
  witness _ _
example : tests check_3dc590c7f321_30 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a4e9a020d595d
原文节选
第四十五条（节选）　各级人民政府以及开发区、工业园区、港区、风景区等管理机构应当制定生产安全事故应急救援预案，至少每两年组织一次生产安全事故应急救援预案演练。
各级职责
-/
def check_3dc590c7f321_45 : Rule := ⟨.localLevels, "各级人民政府以及开发区、工业园区、港区、风景区等管理机构", "制定生产安全事故应急救援预案，至少每两年组织一次生产安全事故应急救援预案演练", false⟩
theorem rule_3dc590c7f321_45 (xs : List Entry) :
    review check_3dc590c7f321_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3dc590c7f321_45 x :=
  witness _ _
example : tests check_3dc590c7f321_45 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128630f71221b
原文节选
第三条（节选）　任何组织或者个人不得利用宗教进行破坏社会秩序、损害公民身体健康、妨碍国家教育制度，以及其他损害国家利益、社会公共利益和公民合法权益的活动。
普遍禁止
-/
def check_6d7e5fd787dc_3 : Rule := ⟨.publicActors, "任何组织或者个人", "利用宗教进行破坏社会秩序、损害公民身体健康、妨碍国家教育制度，以及其他损害国家利益、社会公共利益和公民合法权益的活动", true⟩
theorem rule_6d7e5fd787dc_3 (xs : List Entry) :
    review check_6d7e5fd787dc_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6d7e5fd787dc_3 x :=
  witness _ _
example : tests check_6d7e5fd787dc_3 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128630f71221b
原文节选
第五条（节选）　乡、镇人民政府和街道办事处应当在县级人民政府宗教事务部门的指导下，协助做好本辖区内的宗教工作。
乡镇和街道职责
-/
def check_6d7e5fd787dc_5 : Rule := ⟨.townAndStreet, "乡、镇人民政府和街道办事处", "在县级人民政府宗教事务部门的指导下，协助做好本辖区内的宗教工作", false⟩
theorem rule_6d7e5fd787dc_5 (xs : List Entry) :
    review check_6d7e5fd787dc_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6d7e5fd787dc_5 x :=
  witness _ _
example : tests check_6d7e5fd787dc_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101920ad8117e3c1b
原文节选
第三条（节选）　县级以上人民政府应当按照长期准备、重点建设、平战结合的方针和与经济建设协调发展、与城市建设相结合的原则，将人民防空建设纳入地方经济和社会发展规划及年度计划。
县级以上职责
-/
def check_313f0374b5f5_3 : Rule := ⟨.countyUp, "县级以上人民政府", "按照长期准备、重点建设、平战结合的方针和与经济建设协调发展、与城市建设相结合的原则，将人民防空建设纳入地方经济和社会发展规划及年度计划", false⟩
theorem rule_313f0374b5f5_3 (xs : List Entry) :
    review check_313f0374b5f5_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_313f0374b5f5_3 x :=
  witness _ _
example : tests check_313f0374b5f5_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb7bc22312a4
原文节选
第三条（节选）　任何单位或者个人不得以任何方式授意、指使、强令会计机构、会计人员伪造、变造会计凭证、会计账簿和其他会计资料，提供虚假财务会计报告。
普遍禁止
-/
def check_306f0468118d_3 : Rule := ⟨.publicActors, "任何单位或者个人", "以任何方式授意、指使、强令会计机构、会计人员伪造、变造会计凭证、会计账簿和其他会计资料，提供虚假财务会计报告", true⟩
theorem rule_306f0468118d_3 (xs : List Entry) :
    review check_306f0468118d_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_306f0468118d_3 x :=
  witness _ _
example : tests check_306f0468118d_3 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fef6c1f17
原文节选
第三十一条（节选）　各级人民政府和人民法院、人民检察院应当采取举行报告会、通报会等方式，及时向本级人民代表大会代表通报工作情况，提供有关信息资料，保障代表的知情权。
各级职责
-/
def check_edbfb52739d6_31 : Rule := ⟨.localLevels, "各级人民政府和人民法院、人民检察院", "采取举行报告会、通报会等方式，及时向本级人民代表大会代表通报工作情况，提供有关信息资料，保障代表的知情权", false⟩
theorem rule_edbfb52739d6_31 (xs : List Entry) :
    review check_edbfb52739d6_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_edbfb52739d6_31 x :=
  witness _ _
example : tests check_edbfb52739d6_31 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738836e20dff
原文节选
第三条（节选）　各级人民政府、监察委员会、人民法院、人民检察院应当严格依法行使职权、履行职责、开展工作，自觉接受本级人民代表大会常务委员会的监督。
各级职责
-/
def check_269aa5382a83_3 : Rule := ⟨.localLevels, "各级人民政府、监察委员会、人民法院、人民检察院", "严格依法行使职权、履行职责、开展工作，自觉接受本级人民代表大会常务委员会的监督", false⟩
theorem rule_269aa5382a83_3 (xs : List Entry) :
    review check_269aa5382a83_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_269aa5382a83_3 x :=
  witness _ _
example : tests check_269aa5382a83_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776d415920a4
原文节选
第二十三条（节选）　县级以上人民政府语言文字工作委员会应当有计划地开展城市语言文字评估工作，重点对国家机关、学校及其他教育机构、新闻媒体、公共服务行业规范管理和应用国家通用语言文字水平进行评估。
县级以上职责
-/
def check_5347b250296c_23 : Rule := ⟨.countyUp, "县级以上人民政府语言文字工作委员会", "有计划地开展城市语言文字评估工作，重点对国家机关、学校及其他教育机构、新闻媒体、公共服务行业规范管理和应用国家通用语言文字水平进行评估", false⟩
theorem rule_5347b250296c_23 (xs : List Entry) :
    review check_5347b250296c_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5347b250296c_23 x :=
  witness _ _
example : tests check_5347b250296c_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652a99f573a3a
原文节选
第十条（节选）　县级以上人民政府自然资源主管部门应当会同发展改革主管部门编制本行政区域国土空间专项规划目录清单，报本级人民政府批准后实施。
县级以上职责
-/
def check_a99591739121_10 : Rule := ⟨.countyUp, "县级以上人民政府自然资源主管部门", "会同发展改革主管部门编制本行政区域国土空间专项规划目录清单，报本级人民政府批准后实施", false⟩
theorem rule_a99591739121_10 (xs : List Entry) :
    review check_a99591739121_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a99591739121_10 x :=
  witness _ _
example : tests check_a99591739121_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652a99f573a3a
原文节选
第二十二条（节选）　县级以上人民政府自然资源、农业农村主管部门应当加强耕地监督管理，防止违法违规占用耕地。
县级以上职责
-/
def check_a99591739121_22 : Rule := ⟨.countyUp, "县级以上人民政府自然资源、农业农村主管部门", "加强耕地监督管理，防止违法违规占用耕地", false⟩
theorem rule_a99591739121_22 (xs : List Entry) :
    review check_a99591739121_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a99591739121_22 x :=
  witness _ _
example : tests check_a99591739121_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652a99f573a3a
原文节选
第三十一条（节选）　县级以上人民政府自然资源主管部门应当组织开展建设用地利用情况普查，根据普查情况开展区域、城市和开发区节约集约用地评价，并将评价成果应用于低效用地再开发、开发区调区扩区等工作。
县级以上职责
-/
def check_a99591739121_31 : Rule := ⟨.countyUp, "县级以上人民政府自然资源主管部门", "组织开展建设用地利用情况普查，根据普查情况开展区域、城市和开发区节约集约用地评价，并将评价成果应用于低效用地再开发、开发区调区扩区等工作", false⟩
theorem rule_a99591739121_31 (xs : List Entry) :
    review check_a99591739121_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a99591739121_31 x :=
  witness _ _
example : tests check_a99591739121_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c5428fb6886
原文节选
第十一条（节选）　村民委员会、居民委员会应当为妇女参与村民自治、居民自治提供便利、创造条件。
村居委员会职责
-/
def check_59500a935225_11 : Rule := ⟨.committees, "村民委员会、居民委员会", "为妇女参与村民自治、居民自治提供便利、创造条件", false⟩
theorem rule_59500a935225_11 (xs : List Entry) :
    review check_59500a935225_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_59500a935225_11 x :=
  witness _ _
example : tests check_59500a935225_11 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c5428fb6886
原文节选
第十七条（节选）　任何组织和个人不得歧视被拐卖、绑架的妇女。
普遍禁止
-/
def check_59500a935225_17 : Rule := ⟨.publicActors, "任何组织和个人", "歧视被拐卖、绑架的妇女", true⟩
theorem rule_59500a935225_17 (xs : List Entry) :
    review check_59500a935225_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_59500a935225_17 x :=
  witness _ _
example : tests check_59500a935225_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c5428fb6886
原文节选
第二十七条（节选）　各级人民政府和有关部门应当加强家庭教育指导工作。
各级职责
-/
def check_59500a935225_27 : Rule := ⟨.localLevels, "各级人民政府和有关部门", "加强家庭教育指导工作", false⟩
theorem rule_59500a935225_27 (xs : List Entry) :
    review check_59500a935225_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_59500a935225_27 x :=
  witness _ _
example : tests check_59500a935225_27 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953c5428fb6886
原文节选
第三十八条（节选）　任何组织和个人不得以未婚、结婚、离婚、丧偶、户无男性等为由，阻挠或者强迫农村妇女迁移户籍，侵害妇女在农村集体经济组织中的各项权益。
普遍禁止
-/
def check_59500a935225_38 : Rule := ⟨.publicActors, "任何组织和个人", "以未婚、结婚、离婚、丧偶、户无男性等为由，阻挠或者强迫农村妇女迁移户籍，侵害妇女在农村集体经济组织中的各项权益", true⟩
theorem rule_59500a935225_38 (xs : List Entry) :
    review check_59500a935225_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_59500a935225_38 x :=
  witness _ _
example : tests check_59500a935225_38 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c599e2ac3
原文节选
第三十一条（节选）　县级以上人民政府劳动保障行政部门应当会同本级工会和企业方面的代表，建立劳动关系三方协商机制。
县级以上职责
-/
def check_3d0fd4af6e80_31 : Rule := ⟨.countyUp, "县级以上人民政府劳动保障行政部门", "会同本级工会和企业方面的代表，建立劳动关系三方协商机制", false⟩
theorem rule_3d0fd4af6e80_31 (xs : List Entry) :
    review check_3d0fd4af6e80_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3d0fd4af6e80_31 x :=
  witness _ _
example : tests check_3d0fd4af6e80_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c599e2ac3
原文节选
第三十七条（节选）　任何组织和个人不得擅自改变工会所属企业、事业单位的隶属关系。
普遍禁止
-/
def check_3d0fd4af6e80_37 : Rule := ⟨.publicActors, "任何组织和个人", "擅自改变工会所属企业、事业单位的隶属关系", true⟩
theorem rule_3d0fd4af6e80_37 (xs : List Entry) :
    review check_3d0fd4af6e80_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3d0fd4af6e80_37 x :=
  witness _ _
example : tests check_3d0fd4af6e80_37 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866ff2525c2
原文节选
第三条（节选）　各级人民政府有关行政主管部门应当按照各自职责，做好归侨、侨眷合法权益保护工作。
各级职责
-/
def check_4fac66943432_3 : Rule := ⟨.localLevels, "各级人民政府有关行政主管部门", "按照各自职责，做好归侨、侨眷合法权益保护工作", false⟩
theorem rule_4fac66943432_3 (xs : List Entry) :
    review check_4fac66943432_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4fac66943432_3 x :=
  witness _ _
example : tests check_4fac66943432_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016afbfc859d148f
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当配合民政部门以及其他有关部门做好慈善相关工作。
乡镇和街道职责
-/
def check_b7594f51f245_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "配合民政部门以及其他有关部门做好慈善相关工作", false⟩
theorem rule_b7594f51f245_5 (xs : List Entry) :
    review check_b7594f51f245_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b7594f51f245_5 x :=
  witness _ _
example : tests check_b7594f51f245_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016afbfc859d148f
原文节选
第二十八条（节选）　县级以上人民政府民政部门应当加强慈善信托的日常监督管理工作，依法受理慈善信托受托人关于信托事务处理情况及财务状况报告。
县级以上职责
-/
def check_b7594f51f245_28 : Rule := ⟨.countyUp, "县级以上人民政府民政部门", "加强慈善信托的日常监督管理工作，依法受理慈善信托受托人关于信托事务处理情况及财务状况报告", false⟩
theorem rule_b7594f51f245_28 (xs : List Entry) :
    review check_b7594f51f245_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b7594f51f245_28 x :=
  witness _ _
example : tests check_b7594f51f245_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省实施《中华人民共和国慈善法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016afbfc859d148f
原文节选
第三十八条（节选）　县级以上人民政府民政部门应当在统一的信息平台，及时向社会公开慈善信息，并免费提供慈善信息发布服务。
县级以上职责
-/
def check_b7594f51f245_38 : Rule := ⟨.countyUp, "县级以上人民政府民政部门", "在统一的信息平台，及时向社会公开慈善信息，并免费提供慈善信息发布服务", false⟩
theorem rule_b7594f51f245_38 (xs : List Entry) :
    review check_b7594f51f245_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b7594f51f245_38 x :=
  witness _ _
example : tests check_b7594f51f245_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01644f2ec1bb78dd
原文节选
第二十三条（节选）　任何单位和个人不得以行政手段或者其他不合理方式限制投标人的数量。
普遍禁止
-/
def check_db8c38cd5f79_23 : Rule := ⟨.publicActors, "任何单位和个人", "以行政手段或者其他不合理方式限制投标人的数量", true⟩
theorem rule_db8c38cd5f79_23 (xs : List Entry) :
    review check_db8c38cd5f79_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_db8c38cd5f79_23 x :=
  witness _ _
example : tests check_db8c38cd5f79_23 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ebfae1df2
原文节选
第十六条（节选）　各级人民政府应当建立教师工资保障机制，保证教师工资按时足额发放。
各级职责
-/
def check_653be1cb680f_16 : Rule := ⟨.localLevels, "各级人民政府", "建立教师工资保障机制，保证教师工资按时足额发放", false⟩
theorem rule_653be1cb680f_16 (xs : List Entry) :
    review check_653be1cb680f_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_653be1cb680f_16 x :=
  witness _ _
example : tests check_653be1cb680f_16 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c2ca163ccd
原文节选
第二条（节选）　县级以上人民政府应当对边远欠发达地区的母婴保健事业给予重点扶持。
县级以上职责
-/
def check_930992925cd6_2 : Rule := ⟨.countyUp, "县级以上人民政府", "对边远欠发达地区的母婴保健事业给予重点扶持", false⟩
theorem rule_930992925cd6_2 (xs : List Entry) :
    review check_930992925cd6_2 xs = .conflict ↔ ∃ x ∈ xs, contrary check_930992925cd6_2 x :=
  witness _ _
example : tests check_930992925cd6_2 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c2ca163ccd
原文节选
第三条（节选）　县级以上人民政府发展改革、财政、民政、教育、人力资源和社会保障、科技、公安等部门应当在各自职责范围内配合同级卫生健康主管部门做好母婴保健工作。
县级以上职责
-/
def check_930992925cd6_3 : Rule := ⟨.countyUp, "县级以上人民政府发展改革、财政、民政、教育、人力资源和社会保障、科技、公安等部门", "在各自职责范围内配合同级卫生健康主管部门做好母婴保健工作", false⟩
theorem rule_930992925cd6_3 (xs : List Entry) :
    review check_930992925cd6_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_930992925cd6_3 x :=
  witness _ _
example : tests check_930992925cd6_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072c2ca163ccd
原文节选
第二十一条（节选）　各级人民政府审计、卫生健康主管部门应当加强对母婴保健保偿费使用的监督。
各级职责
-/
def check_930992925cd6_21 : Rule := ⟨.localLevels, "各级人民政府审计、卫生健康主管部门", "加强对母婴保健保偿费使用的监督", false⟩
theorem rule_930992925cd6_21 (xs : List Entry) :
    review check_930992925cd6_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_930992925cd6_21 x :=
  witness _ _
example : tests check_930992925cd6_21 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920ac946c00cd2
原文节选
第五十三条（节选）　县级以上人民政府及其有关行政主管部门应当支持消费者权益保护委员会履行法定职能。
县级以上职责
-/
def check_35382b1984c0_53 : Rule := ⟨.countyUp, "县级以上人民政府及其有关行政主管部门", "支持消费者权益保护委员会履行法定职能", false⟩
theorem rule_35382b1984c0_53 (xs : List Entry) :
    review check_35382b1984c0_53 xs = .conflict ↔ ∃ x ∈ xs, contrary check_35382b1984c0_53 x :=
  witness _ _
example : tests check_35382b1984c0_53 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a7fc890958
原文节选
第四条（节选）　县级以上人民政府应当将基本养老服务纳入基本公共服务体系，扶持社会力量提供公益性养老服务，支持企业提供市场化养老服务。
县级以上职责
-/
def check_a0a3e8b3a550_4 : Rule := ⟨.countyUp, "县级以上人民政府", "将基本养老服务纳入基本公共服务体系，扶持社会力量提供公益性养老服务，支持企业提供市场化养老服务", false⟩
theorem rule_a0a3e8b3a550_4 (xs : List Entry) :
    review check_a0a3e8b3a550_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a0a3e8b3a550_4 x :=
  witness _ _
example : tests check_a0a3e8b3a550_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a7fc890958
原文节选
第十二条（节选）　县级以上人民政府应当对有需求的家庭成员有计划地开展老年人护理知识和技能的培训。
县级以上职责
-/
def check_a0a3e8b3a550_12 : Rule := ⟨.countyUp, "县级以上人民政府", "对有需求的家庭成员有计划地开展老年人护理知识和技能的培训", false⟩
theorem rule_a0a3e8b3a550_12 (xs : List Entry) :
    review check_a0a3e8b3a550_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a0a3e8b3a550_12 x :=
  witness _ _
example : tests check_a0a3e8b3a550_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a7fc890958
原文节选
第二十八条（节选）　各级人民政府应当通过购买服务、委托管理等方式，推进老年人居家养老服务的市场化、社会化，引入社会力量和家政、物业等企业，兴办或者运营老年人助餐点、日间照料、全托半托、老年人活动中心等形式多样的养老服务项目，开展老年人居家养老服务。
各级职责
-/
def check_a0a3e8b3a550_28 : Rule := ⟨.localLevels, "各级人民政府", "通过购买服务、委托管理等方式，推进老年人居家养老服务的市场化、社会化，引入社会力量和家政、物业等企业，兴办或者运营老年人助餐点、日间照料、全托半托、老年人活动中心等形式多样的养老服务项目，开展老年人居家养老服务", false⟩
theorem rule_a0a3e8b3a550_28 (xs : List Entry) :
    review check_a0a3e8b3a550_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a0a3e8b3a550_28 x :=
  witness _ _
example : tests check_a0a3e8b3a550_28 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a7fc890958
原文节选
第三十八条（节选）　县级以上人民政府应当帮助养老机构和其他养老服务组织拓展融资渠道，支持有条件的养老服务企业上市融资、发行企业债券。
县级以上职责
-/
def check_a0a3e8b3a550_38 : Rule := ⟨.countyUp, "县级以上人民政府", "帮助养老机构和其他养老服务组织拓展融资渠道，支持有条件的养老服务企业上市融资、发行企业债券", false⟩
theorem rule_a0a3e8b3a550_38 (xs : List Entry) :
    review check_a0a3e8b3a550_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a0a3e8b3a550_38 x :=
  witness _ _
example : tests check_a0a3e8b3a550_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a7fc890958
原文节选
第四十三条（节选）　县级以上人民政府卫生健康、市场监督管理、药品监督管理等部门应当加强针对老年人消费领域的监督管理工作，营造安全、便利、诚信的老年人消费环境，及时处理侵害老年人消费权益的举报投诉。
县级以上职责
-/
def check_a0a3e8b3a550_43 : Rule := ⟨.countyUp, "县级以上人民政府卫生健康、市场监督管理、药品监督管理等部门", "加强针对老年人消费领域的监督管理工作，营造安全、便利、诚信的老年人消费环境，及时处理侵害老年人消费权益的举报投诉", false⟩
theorem rule_a0a3e8b3a550_43 (xs : List Entry) :
    review check_a0a3e8b3a550_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a0a3e8b3a550_43 x :=
  witness _ _
example : tests check_a0a3e8b3a550_43 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a7fc890958
原文节选
第五十七条（节选）　各级人民政府及其有关部门应当重视和加强对老年教育的组织领导和统筹规划，把老年教育纳入终身教育体系，加强老年教育设施建设，促进老年教育规范化。
各级职责
-/
def check_a0a3e8b3a550_57 : Rule := ⟨.localLevels, "各级人民政府及其有关部门", "重视和加强对老年教育的组织领导和统筹规划，把老年教育纳入终身教育体系，加强老年教育设施建设，促进老年教育规范化", false⟩
theorem rule_a0a3e8b3a550_57 (xs : List Entry) :
    review check_a0a3e8b3a550_57 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a0a3e8b3a550_57 x :=
  witness _ _
example : tests check_a0a3e8b3a550_57 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a74366094c
原文节选
第五条（节选）　县级以上人民政府应当将节能指标完成情况纳入经济社会发展综合评价体系，并将其作为对下一级人民政府及其负责人综合考核评价的重要内容。
县级以上职责
-/
def check_c18e0e5a40f5_5 : Rule := ⟨.countyUp, "县级以上人民政府", "将节能指标完成情况纳入经济社会发展综合评价体系，并将其作为对下一级人民政府及其负责人综合考核评价的重要内容", false⟩
theorem rule_c18e0e5a40f5_5 (xs : List Entry) :
    review check_c18e0e5a40f5_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c18e0e5a40f5_5 x :=
  witness _ _
example : tests check_c18e0e5a40f5_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a74366094c
原文节选
第八条（节选）　县级以上人民政府管理节能工作的部门和有关部门应当公布举报电话、电子邮箱，接受举报后及时调查核实、依法处理，并为举报人保密。
县级以上职责
-/
def check_c18e0e5a40f5_8 : Rule := ⟨.countyUp, "县级以上人民政府管理节能工作的部门和有关部门", "公布举报电话、电子邮箱，接受举报后及时调查核实、依法处理，并为举报人保密", false⟩
theorem rule_c18e0e5a40f5_8 (xs : List Entry) :
    review check_c18e0e5a40f5_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c18e0e5a40f5_8 x :=
  witness _ _
example : tests check_c18e0e5a40f5_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a74366094c
原文节选
第二十三条（节选）　县级以上人民政府工业和信息化、能源主管部门应当会同同级有关部门加强对工业企业节能工作的指导和监督，建立和完善工业行业能源消耗标准，加快推进钢铁、有色金属、建材、化工、煤炭、电力、石油石化等主要耗能行业结构调整和节能技术改造，推广应用工业节能新工艺、新技术、新设备和新产品，淘汰落后产能。
县级以上职责
-/
def check_c18e0e5a40f5_23 : Rule := ⟨.countyUp, "县级以上人民政府工业和信息化、能源主管部门", "会同同级有关部门加强对工业企业节能工作的指导和监督，建立和完善工业行业能源消耗标准，加快推进钢铁、有色金属、建材、化工、煤炭、电力、石油石化等主要耗能行业结构调整和节能技术改造，推广应用工业节能新工艺、新技术、新设备和新产品，淘汰落后产能", false⟩
theorem rule_c18e0e5a40f5_23 (xs : List Entry) :
    review check_c18e0e5a40f5_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c18e0e5a40f5_23 x :=
  witness _ _
example : tests check_c18e0e5a40f5_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9a74366094c
原文节选
第三十五条（节选）　县级以上人民政府应当加强节能专项资金的审计和监督，提高节能专项资金使用效益。
县级以上职责
-/
def check_c18e0e5a40f5_35 : Rule := ⟨.countyUp, "县级以上人民政府", "加强节能专项资金的审计和监督，提高节能专项资金使用效益", false⟩
theorem rule_c18e0e5a40f5_35 (xs : List Entry) :
    review check_c18e0e5a40f5_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c18e0e5a40f5_35 x :=
  witness _ _
example : tests check_c18e0e5a40f5_35 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第六条（节选）　任何单位和个人应当依法履行道路交通安全义务，服从公安机关交通管理部门及其交通警察的管理。
普遍义务
-/
def check_618dfc6ecd17_6 : Rule := ⟨.publicActors, "任何单位和个人", "依法履行道路交通安全义务，服从公安机关交通管理部门及其交通警察的管理", false⟩
theorem rule_618dfc6ecd17_6 (xs : List Entry) :
    review check_618dfc6ecd17_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_618dfc6ecd17_6 x :=
  witness _ _
example : tests check_618dfc6ecd17_6 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819222d4750192237540890ca1
原文节选
第三十四条（节选）　任何组织或者个人不得在停车泊位内设置障碍。
普遍禁止
-/
def check_618dfc6ecd17_34 : Rule := ⟨.publicActors, "任何组织或者个人", "在停车泊位内设置障碍", true⟩
theorem rule_618dfc6ecd17_34 (xs : List Entry) :
    review check_618dfc6ecd17_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_618dfc6ecd17_34 x :=
  witness _ _
example : tests check_618dfc6ecd17_34 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb77cc3610e5
原文节选
第七条（节选）　各级人民政府或者有关部门应当对在防洪工作中做出显著成绩的单位和个人予以表彰和奖励。
各级职责
-/
def check_b5d1a5ca8b9e_7 : Rule := ⟨.localLevels, "各级人民政府或者有关部门", "对在防洪工作中做出显著成绩的单位和个人予以表彰和奖励", false⟩
theorem rule_b5d1a5ca8b9e_7 (xs : List Entry) :
    review check_b5d1a5ca8b9e_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b5d1a5ca8b9e_7 x :=
  witness _ _
example : tests check_b5d1a5ca8b9e_7 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb77cc3610e5
原文节选
第十条（节选）　县级以上人民政府应当把水土流失防治纳入流域性防洪规划，制定和落实防治方案，加强水土保持综合治理。
县级以上职责
-/
def check_b5d1a5ca8b9e_10 : Rule := ⟨.countyUp, "县级以上人民政府", "把水土流失防治纳入流域性防洪规划，制定和落实防治方案，加强水土保持综合治理", false⟩
theorem rule_b5d1a5ca8b9e_10 (xs : List Entry) :
    review check_b5d1a5ca8b9e_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b5d1a5ca8b9e_10 x :=
  witness _ _
example : tests check_b5d1a5ca8b9e_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776ea21420b5
原文节选
第二十四条（节选）　县级以上人民政府应当将河长制湖长制责任单位履职情况，纳入政府对部门的考核内容。
县级以上职责
-/
def check_87b30ca91a15_24 : Rule := ⟨.countyUp, "县级以上人民政府", "将河长制湖长制责任单位履职情况，纳入政府对部门的考核内容", false⟩
theorem rule_87b30ca91a15_24 (xs : List Entry) :
    review check_87b30ca91a15_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_87b30ca91a15_24 x :=
  witness _ _
example : tests check_87b30ca91a15_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183776ea21420b5
原文节选
第二十八条（节选）　各级人民政府应当组织开展河湖保护主题宣传活动，发动全社会参与河湖保护工作。
各级职责
-/
def check_87b30ca91a15_28 : Rule := ⟨.localLevels, "各级人民政府", "组织开展河湖保护主题宣传活动，发动全社会参与河湖保护工作", false⟩
theorem rule_87b30ca91a15_28 (xs : List Entry) :
    review check_87b30ca91a15_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_87b30ca91a15_28 x :=
  witness _ _
example : tests check_87b30ca91a15_28 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401920aa554fa0c91
原文节选
第二十二条（节选）　县级以上人民政府民政主管部门应当加强对家庭教育服务类社会组织的规范管理，监督寄养、助养、离异、未与父母共同生活的未成年人家庭履行家庭教育义务。
县级以上职责
-/
def check_54b4d3be4eb1_22 : Rule := ⟨.countyUp, "县级以上人民政府民政主管部门", "加强对家庭教育服务类社会组织的规范管理，监督寄养、助养、离异、未与父母共同生活的未成年人家庭履行家庭教育义务", false⟩
theorem rule_54b4d3be4eb1_22 (xs : List Entry) :
    review check_54b4d3be4eb1_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_54b4d3be4eb1_22 x :=
  witness _ _
example : tests check_54b4d3be4eb1_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省家畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ec046f2258e
原文节选
第七条（节选）　县级以上人民政府应当支持冷链流通和配送体系建设，发展覆盖家畜屠宰、加工、肉品储存运输以及销售环节的冷链，推动冷链物流服务网络向农村地区延伸，鼓励家畜定点屠宰厂发展统一冷链配送。
县级以上职责
-/
def check_8049c53ef6ec_7 : Rule := ⟨.countyUp, "县级以上人民政府", "支持冷链流通和配送体系建设，发展覆盖家畜屠宰、加工、肉品储存运输以及销售环节的冷链，推动冷链物流服务网络向农村地区延伸，鼓励家畜定点屠宰厂发展统一冷链配送", false⟩
theorem rule_8049c53ef6ec_7 (xs : List Entry) :
    review check_8049c53ef6ec_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8049c53ef6ec_7 x :=
  witness _ _
example : tests check_8049c53ef6ec_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8c62b249d
原文节选
第五条（节选）　县级以上人民政府应当将大中专院校毕业生就业、农业富余劳动力转移就业、就业困难人员就业作为就业工作的主要目标任务，制定、完善本行政区域促进就业工作管理制度，并对所属的有关部门和下一级人民政府进行促进就业目标责任制考核和监督。
县级以上职责
-/
def check_57e3d3b5b0ff_5 : Rule := ⟨.countyUp, "县级以上人民政府", "将大中专院校毕业生就业、农业富余劳动力转移就业、就业困难人员就业作为就业工作的主要目标任务，制定、完善本行政区域促进就业工作管理制度，并对所属的有关部门和下一级人民政府进行促进就业目标责任制考核和监督", false⟩
theorem rule_57e3d3b5b0ff_5 (xs : List Entry) :
    review check_57e3d3b5b0ff_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_57e3d3b5b0ff_5 x :=
  witness _ _
example : tests check_57e3d3b5b0ff_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8c62b249d
原文节选
第十条（节选）　县级以上人民政府应当落实鼓励、支持和引导非公有制经济发展的方针政策，执行国家有关发展劳动密集型产业和服务业的政策措施，扶持中小企业发展，多渠道、多方式增加就业岗位。
县级以上职责
-/
def check_57e3d3b5b0ff_10 : Rule := ⟨.countyUp, "县级以上人民政府", "落实鼓励、支持和引导非公有制经济发展的方针政策，执行国家有关发展劳动密集型产业和服务业的政策措施，扶持中小企业发展，多渠道、多方式增加就业岗位", false⟩
theorem rule_57e3d3b5b0ff_10 (xs : List Entry) :
    review check_57e3d3b5b0ff_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_57e3d3b5b0ff_10 x :=
  witness _ _
example : tests check_57e3d3b5b0ff_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac8c62b249d
原文节选
第十一条（节选）　县级以上人民政府应当进一步完善进城就业农村劳动者户籍迁移、子女就学、公共卫生、住房租购和社会保障等方面政策措施，督促企业改善用工环境，为农村劳动者进城就业创造条件。
县级以上职责
-/
def check_57e3d3b5b0ff_11 : Rule := ⟨.countyUp, "县级以上人民政府", "进一步完善进城就业农村劳动者户籍迁移、子女就学、公共卫生、住房租购和社会保障等方面政策措施，督促企业改善用工环境，为农村劳动者进城就业创造条件", false⟩
theorem rule_57e3d3b5b0ff_11 (xs : List Entry) :
    review check_57e3d3b5b0ff_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_57e3d3b5b0ff_11 x :=
  witness _ _
example : tests check_57e3d3b5b0ff_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652b09ebf3ac8
原文节选
第十四条（节选）　乡镇人民政府、街道办事处应当及时受理、依法处理或者组织协调有关单位及时处理辖区内群众诉求、化解社会矛盾纠纷、排查安全隐患。
乡镇和街道职责
-/
def check_27be0a16f300_14 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "及时受理、依法处理或者组织协调有关单位及时处理辖区内群众诉求、化解社会矛盾纠纷、排查安全隐患", false⟩
theorem rule_27be0a16f300_14 (xs : List Entry) :
    review check_27be0a16f300_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_27be0a16f300_14 x :=
  witness _ _
example : tests check_27be0a16f300_14 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652b09ebf3ac8
原文节选
第三十三条（节选）　各级人民政府及相关部门、监察委员会、人民法院、人民检察院应当建立健全常态化扫黑除恶斗争预防和惩治长效机制，依法做好反有组织犯罪工作，依法惩处涉黑涉恶违法犯罪行为。
各级职责
-/
def check_27be0a16f300_33 : Rule := ⟨.localLevels, "各级人民政府及相关部门、监察委员会、人民法院、人民检察院", "建立健全常态化扫黑除恶斗争预防和惩治长效机制，依法做好反有组织犯罪工作，依法惩处涉黑涉恶违法犯罪行为", false⟩
theorem rule_27be0a16f300_33 (xs : List Entry) :
    review check_27be0a16f300_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_27be0a16f300_33 x :=
  witness _ _
example : tests check_27be0a16f300_33 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652b09ebf3ac8
原文节选
第三十九条（节选）　县级以上人民政府交通运输、邮政等行业主管部门和公安、应急管理等行业监管部门应当共同落实监管责任，依法惩处利用寄递物流渠道进行的各种违法犯罪活动。
县级以上职责
-/
def check_27be0a16f300_39 : Rule := ⟨.countyUp, "县级以上人民政府交通运输、邮政等行业主管部门和公安、应急管理等行业监管部门", "共同落实监管责任，依法惩处利用寄递物流渠道进行的各种违法犯罪活动", false⟩
theorem rule_27be0a16f300_39 (xs : List Entry) :
    review check_27be0a16f300_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_27be0a16f300_39 x :=
  witness _ _
example : tests check_27be0a16f300_39 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018652b09ebf3ac8
原文节选
第五十一条（节选）　村民委员会、居民委员会应当依法协助乡镇人民政府、街道办事处开展平安建设工作，推动平安建设相关内容纳入村规民约、居民公约，组织引导村民、居民参与平安建设活动。
村居委员会职责
-/
def check_27be0a16f300_51 : Rule := ⟨.committees, "村民委员会、居民委员会", "依法协助乡镇人民政府、街道办事处开展平安建设工作，推动平安建设相关内容纳入村规民约、居民公约，组织引导村民、居民参与平安建设活动", false⟩
theorem rule_27be0a16f300_51 (xs : List Entry) :
    review check_27be0a16f300_51 xs = .conflict ↔ ∃ x ∈ xs, contrary check_27be0a16f300_51 x :=
  witness _ _
example : tests check_27be0a16f300_51 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a54e59c54e61
原文节选
第三条（节选）　任何单位和个人不得妨碍和阻挠依法进行的建筑活动。
普遍禁止
-/
def check_8d837087e819_3 : Rule := ⟨.publicActors, "任何单位和个人", "妨碍和阻挠依法进行的建筑活动", true⟩
theorem rule_8d837087e819_3 (xs : List Entry) :
    review check_8d837087e819_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8d837087e819_3 x :=
  witness _ _
example : tests check_8d837087e819_3 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省建筑管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a54e59c54e61
原文节选
第二十条（节选）　任何单位和个人不得利用职权指定中介机构。
普遍禁止
-/
def check_8d837087e819_20 : Rule := ⟨.publicActors, "任何单位和个人", "利用职权指定中介机构", true⟩
theorem rule_8d837087e819_20 (xs : List Entry) :
    review check_8d837087e819_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8d837087e819_20 x :=
  witness _ _
example : tests check_8d837087e819_20 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847e58106f6
原文节选
第五条（节选）　各级人民政府应当将其纳入爱国主义教育、国防教育和法制宣传规划。
各级职责
-/
def check_b1f4b07838ae_5 : Rule := ⟨.localLevels, "各级人民政府", "将其纳入爱国主义教育、国防教育和法制宣传规划", false⟩
theorem rule_b1f4b07838ae_5 (xs : List Entry) :
    review check_b1f4b07838ae_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b1f4b07838ae_5 x :=
  witness _ _
example : tests check_b1f4b07838ae_5 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省征收土地管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803b7488c553ce
原文节选
第八条（节选）　乡（镇）人民政府、街道办事处应当按照上级人民政府的统一安排，协助做好征收土地的组织实施、政策宣传、补偿安置落实、土地交付和参加社会保障人员名单审核、矛盾纠纷化解等工作。
乡镇和街道职责
-/
def check_d6a105acbdd2_8 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照上级人民政府的统一安排，协助做好征收土地的组织实施、政策宣传、补偿安置落实、土地交付和参加社会保障人员名单审核、矛盾纠纷化解等工作", false⟩
theorem rule_d6a105acbdd2_8 (xs : List Entry) :
    review check_d6a105acbdd2_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d6a105acbdd2_8 x :=
  witness _ _
example : tests check_d6a105acbdd2_8 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbf1b5d9020e
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当加强对辖区内开展志愿服务活动的指导，在资金、场地等方面提供支持和帮助，协助有关部门做好与志愿服务相关的工作。
乡镇和街道职责
-/
def check_d543a621503f_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "加强对辖区内开展志愿服务活动的指导，在资金、场地等方面提供支持和帮助，协助有关部门做好与志愿服务相关的工作", false⟩
theorem rule_d543a621503f_5 (xs : List Entry) :
    review check_d543a621503f_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d543a621503f_5 x :=
  witness _ _
example : tests check_d543a621503f_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbf1b5d9020e
原文节选
第二十六条（节选）　任何组织和个人不得伪造、变造或者使用伪造、变造的志愿服务记录证明。
普遍禁止
-/
def check_d543a621503f_26 : Rule := ⟨.publicActors, "任何组织和个人", "伪造、变造或者使用伪造、变造的志愿服务记录证明", true⟩
theorem rule_d543a621503f_26 (xs : List Entry) :
    review check_d543a621503f_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d543a621503f_26 x :=
  witness _ _
example : tests check_d543a621503f_26 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省户外广告管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286748712608
原文节选
第四条（节选）　县级以上人民政府建设、规划、市容、市政、环保、公安、交通等部门应当根据各自职责，协同工商行政管理部门做好本行政区域内户外广告的监督管理工作。
县级以上职责
-/
def check_c1007b3c4dc5_4 : Rule := ⟨.countyUp, "县级以上人民政府建设、规划、市容、市政、环保、公安、交通等部门", "根据各自职责，协同工商行政管理部门做好本行政区域内户外广告的监督管理工作", false⟩
theorem rule_c1007b3c4dc5_4 (xs : List Entry) :
    review check_c1007b3c4dc5_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c1007b3c4dc5_4 x :=
  witness _ _
example : tests check_c1007b3c4dc5_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128265e7168e8
原文节选
第七条（节选）　各级人民政府、有关部门应当采取多种形式开展抗旱节水宣传教育活动，向全社会宣传普及干旱灾害防御知识，提高公众抗旱减灾意识和能力。
各级职责
-/
def check_71cb889bf1d7_7 : Rule := ⟨.localLevels, "各级人民政府、有关部门", "采取多种形式开展抗旱节水宣传教育活动，向全社会宣传普及干旱灾害防御知识，提高公众抗旱减灾意识和能力", false⟩
theorem rule_71cb889bf1d7_7 (xs : List Entry) :
    review check_71cb889bf1d7_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_71cb889bf1d7_7 x :=
  witness _ _
example : tests check_71cb889bf1d7_7 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128265e7168e8
原文节选
第十二条（节选）　县级以上人民政府应当建立激励机制，支持并鼓励农业用水户依法成立农村用水合作组织，负责对农村小型水工程和灌区末级渠系工程进行维修和养护，并依法实施日常管理。
县级以上职责
-/
def check_71cb889bf1d7_12 : Rule := ⟨.countyUp, "县级以上人民政府", "建立激励机制，支持并鼓励农业用水户依法成立农村用水合作组织，负责对农村小型水工程和灌区末级渠系工程进行维修和养护，并依法实施日常管理", false⟩
theorem rule_71cb889bf1d7_12 (xs : List Entry) :
    review check_71cb889bf1d7_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_71cb889bf1d7_12 x :=
  witness _ _
example : tests check_71cb889bf1d7_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128265e7168e8
原文节选
第三十五条（节选）　县级以上人民政府有关主管部门应当将急需增加的应急抗旱水源工程以及遭受干旱灾害损坏的水利工程，优先列入年度建设或者修复建设计划。
县级以上职责
-/
def check_71cb889bf1d7_35 : Rule := ⟨.countyUp, "县级以上人民政府有关主管部门", "将急需增加的应急抗旱水源工程以及遭受干旱灾害损坏的水利工程，优先列入年度建设或者修复建设计划", false⟩
theorem rule_71cb889bf1d7_35 (xs : List Entry) :
    review check_71cb889bf1d7_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_71cb889bf1d7_35 x :=
  witness _ _
example : tests check_71cb889bf1d7_35 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128265e7168e8
原文节选
第四十一条（节选）　县级以上人民政府公安机关、交通运输部门应当保障抗旱紧急情况下，运送抗旱救灾物资和人员的交通工具优先通行。
县级以上职责
-/
def check_71cb889bf1d7_41 : Rule := ⟨.countyUp, "县级以上人民政府公安机关、交通运输部门", "保障抗旱紧急情况下，运送抗旱救灾物资和人员的交通工具优先通行", false⟩
theorem rule_71cb889bf1d7_41 (xs : List Entry) :
    review check_71cb889bf1d7_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_71cb889bf1d7_41 x :=
  witness _ _
example : tests check_71cb889bf1d7_41 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128265e7168e8
原文节选
第四十三条（节选）　县级以上人民政府财政和审计部门应当加强对抗旱经费和物资管理、使用情况的监督、检查和审计。
县级以上职责
-/
def check_71cb889bf1d7_43 : Rule := ⟨.countyUp, "县级以上人民政府财政和审计部门", "加强对抗旱经费和物资管理、使用情况的监督、检查和审计", false⟩
theorem rule_71cb889bf1d7_43 (xs : List Entry) :
    review check_71cb889bf1d7_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_71cb889bf1d7_43 x :=
  witness _ _
example : tests check_71cb889bf1d7_43 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc11cd86340a
原文节选
第十三条（节选）　县级以上人民政府财政主管部门应当每年动态公布本行政区域内执行的政府性基金、专项收入、行政事业性收费等项目目录。
县级以上职责
-/
def check_1034aad14dff_13 : Rule := ⟨.countyUp, "县级以上人民政府财政主管部门", "每年动态公布本行政区域内执行的政府性基金、专项收入、行政事业性收费等项目目录", false⟩
theorem rule_1034aad14dff_13 (xs : List Entry) :
    review check_1034aad14dff_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1034aad14dff_13 x :=
  witness _ _
example : tests check_1034aad14dff_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc11cd86340a
原文节选
第十九条（节选）　任何单位和个人不得擅自决定缓收、减收、免收政府非税收入。
普遍禁止
-/
def check_1034aad14dff_19 : Rule := ⟨.publicActors, "任何单位和个人", "擅自决定缓收、减收、免收政府非税收入", true⟩
theorem rule_1034aad14dff_19 (xs : List Entry) :
    review check_1034aad14dff_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1034aad14dff_19 x :=
  witness _ _
example : tests check_1034aad14dff_19 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc11cd86340a
原文节选
第二十三条（节选）　县级以上人民政府财政主管部门应当对执收单位的执收成本予以核定，通过财政支出预算安排政府非税收入执收费用。
县级以上职责
-/
def check_1034aad14dff_23 : Rule := ⟨.countyUp, "县级以上人民政府财政主管部门", "对执收单位的执收成本予以核定，通过财政支出预算安排政府非税收入执收费用", false⟩
theorem rule_1034aad14dff_23 (xs : List Entry) :
    review check_1034aad14dff_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1034aad14dff_23 x :=
  witness _ _
example : tests check_1034aad14dff_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省数据应用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73064dba1244
原文节选
第十三条（节选）　县级以上人民政府应当组织编制本级公共数据共享、开放目录。
县级以上职责
-/
def check_bd71bb2d39e5_13 : Rule := ⟨.countyUp, "县级以上人民政府", "组织编制本级公共数据共享、开放目录", false⟩
theorem rule_bd71bb2d39e5_13 (xs : List Entry) :
    review check_bd71bb2d39e5_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bd71bb2d39e5_13 x :=
  witness _ _
example : tests check_bd71bb2d39e5_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省数据应用条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d73064dba1244
原文节选
第三十八条（节选）　县级以上人民政府及其交通运输、公安机关交通管理等部门应当完善智能交通体系建设，推动智能道路系统、智能停车、智能交通信号灯等交通基础设施与运输服务、能源及通信网络融合发展，推进交通管理、交通运输、公众出行等交通建设管理全流程数字化，提升交通系统运行效率和管理水平。
县级以上职责
-/
def check_bd71bb2d39e5_38 : Rule := ⟨.countyUp, "县级以上人民政府及其交通运输、公安机关交通管理等部门", "完善智能交通体系建设，推动智能道路系统、智能停车、智能交通信号灯等交通基础设施与运输服务、能源及通信网络融合发展，推进交通管理、交通运输、公众出行等交通建设管理全流程数字化，提升交通系统运行效率和管理水平", false⟩
theorem rule_bd71bb2d39e5_38 (xs : List Entry) :
    review check_bd71bb2d39e5_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bd71bb2d39e5_38 x :=
  witness _ _
example : tests check_bd71bb2d39e5_38 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《江西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191d9ad1b2a098a
原文节选
第八条（节选）　县级以上人民政府应当注重对文物、博物专业技术人才的培养。
县级以上职责
-/
def check_bd47c9e6c64a_8 : Rule := ⟨.countyUp, "县级以上人民政府", "注重对文物、博物专业技术人才的培养", false⟩
theorem rule_bd47c9e6c64a_8 (xs : List Entry) :
    review check_bd47c9e6c64a_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bd47c9e6c64a_8 x :=
  witness _ _
example : tests check_bd47c9e6c64a_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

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

/- 《承德市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019631fec8975f4e
原文节选
第二十六条（节选）　村民委员会、居民委员会应当协助做好保护和传承工作。
村居委员会职责
-/
def check_3a90b009dca9_26 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助做好保护和传承工作", false⟩
theorem rule_3a90b009dca9_26 (xs : List Entry) :
    review check_3a90b009dca9_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3a90b009dca9_26 x :=
  witness _ _
example : tests check_3a90b009dca9_26 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《承德市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019631fec8975f4e
原文节选
第三十四条（节选）　任何单位和个人不得诱导、欺骗、纠缠、强迫或者变相强迫旅游者购买商品、接受服务。
普遍禁止
-/
def check_3a90b009dca9_34 : Rule := ⟨.publicActors, "任何单位和个人", "诱导、欺骗、纠缠、强迫或者变相强迫旅游者购买商品、接受服务", true⟩
theorem rule_3a90b009dca9_34 (xs : List Entry) :
    review check_3a90b009dca9_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3a90b009dca9_34 x :=
  witness _ _
example : tests check_3a90b009dca9_34 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《承德市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eca1f57e47481
原文节选
第五条（节选）　乡镇人民政府和街道办事处应当配合做好土壤污染防治相关工作。
乡镇和街道职责
-/
def check_4d5eaad957ba_5 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "配合做好土壤污染防治相关工作", false⟩
theorem rule_4d5eaad957ba_5 (xs : List Entry) :
    review check_4d5eaad957ba_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4d5eaad957ba_5 x :=
  witness _ _
example : tests check_4d5eaad957ba_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《承德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0e5f5534797
原文节选
第四条（节选）　各级人民政府应当鼓励推广使用先进技术和设备，提高城市市容和环境卫生管理水平。
各级职责
-/
def check_08bf0beaa2b4_4 : Rule := ⟨.localLevels, "各级人民政府", "鼓励推广使用先进技术和设备，提高城市市容和环境卫生管理水平", false⟩
theorem rule_08bf0beaa2b4_4 (xs : List Entry) :
    review check_08bf0beaa2b4_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_08bf0beaa2b4_4 x :=
  witness _ _
example : tests check_08bf0beaa2b4_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《承德市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cd0e5f5534797
原文节选
第二十条（节选）　任何单位和个人应当自觉维护环境卫生，按照规定投放生活垃圾。
普遍义务
-/
def check_08bf0beaa2b4_20 : Rule := ⟨.publicActors, "任何单位和个人", "自觉维护环境卫生，按照规定投放生活垃圾", false⟩
theorem rule_08bf0beaa2b4_20 (xs : List Entry) :
    review check_08bf0beaa2b4_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_08bf0beaa2b4_20 x :=
  witness _ _
example : tests check_08bf0beaa2b4_20 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《承德市城镇住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fdda2a018315f972b52a85
原文节选
第三十六条（节选）　任何组织和个人不得擅自挪用、侵占公共收益。
普遍禁止
-/
def check_cde8c0d8a177_36 : Rule := ⟨.publicActors, "任何组织和个人", "擅自挪用、侵占公共收益", true⟩
theorem rule_cde8c0d8a177_36 (xs : List Entry) :
    review check_cde8c0d8a177_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cde8c0d8a177_36 x :=
  witness _ _
example : tests check_cde8c0d8a177_36 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《承德市基层矛盾纠纷排查化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b468f2f337b1
原文节选
第四条（节选）　村民委员会、居民委员会应当发挥基层群众自治组织作用，健全人民调解委员会工作制度，依法调解民间纠纷，并协助乡镇人民政府、街道办事处做好基层矛盾纠纷排查化解工作。
村居委员会职责
-/
def check_c6a337a87b6d_4 : Rule := ⟨.committees, "村民委员会、居民委员会", "发挥基层群众自治组织作用，健全人民调解委员会工作制度，依法调解民间纠纷，并协助乡镇人民政府、街道办事处做好基层矛盾纠纷排查化解工作", false⟩
theorem rule_c6a337a87b6d_4 (xs : List Entry) :
    review check_c6a337a87b6d_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c6a337a87b6d_4 x :=
  witness _ _
example : tests check_c6a337a87b6d_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《承德市基层矛盾纠纷排查化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b468f2f337b1
原文节选
第十三条（节选）　乡镇人民政府、街道办事处应当组织指导村民委员会、居民委员会开展矛盾纠纷预防排查工作。
乡镇和街道职责
-/
def check_c6a337a87b6d_13 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "组织指导村民委员会、居民委员会开展矛盾纠纷预防排查工作", false⟩
theorem rule_c6a337a87b6d_13 (xs : List Entry) :
    review check_c6a337a87b6d_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c6a337a87b6d_13 x :=
  witness _ _
example : tests check_c6a337a87b6d_13 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《承德市基层矛盾纠纷排查化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b468f2f337b1
原文节选
第十四条（节选）　村民委员会、居民委员会应当将社会主义核心价值观融入村规民约、居民公约，引导村民、居民崇德向善，培育邻里文化，倡导良好家教家风，营造文明和谐的村民、居民关系。
村居委员会职责
-/
def check_c6a337a87b6d_14 : Rule := ⟨.committees, "村民委员会、居民委员会", "将社会主义核心价值观融入村规民约、居民公约，引导村民、居民崇德向善，培育邻里文化，倡导良好家教家风，营造文明和谐的村民、居民关系", false⟩
theorem rule_c6a337a87b6d_14 (xs : List Entry) :
    review check_c6a337a87b6d_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c6a337a87b6d_14 x :=
  witness _ _
example : tests check_c6a337a87b6d_14 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《承德市基层矛盾纠纷排查化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b468f2f337b1
原文节选
第十五条（节选）　村民委员会、居民委员会应当实行村务公开、居务公开和民主管理，通过引导村民、居民开展民主协商、共同参与公共事务，促进村民、居民自治。
村居委员会职责
-/
def check_c6a337a87b6d_15 : Rule := ⟨.committees, "村民委员会、居民委员会", "实行村务公开、居务公开和民主管理，通过引导村民、居民开展民主协商、共同参与公共事务，促进村民、居民自治", false⟩
theorem rule_c6a337a87b6d_15 (xs : List Entry) :
    review check_c6a337a87b6d_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c6a337a87b6d_15 x :=
  witness _ _
example : tests check_c6a337a87b6d_15 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《承德市基层矛盾纠纷排查化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b468f2f337b1
原文节选
第二十三条（节选）　乡镇人民政府、街道办事处应当组织、协调辖区内人民法庭、公安派出所、司法所、村民委员会、居民委员会和调解组织等开展矛盾纠纷化解工作。
乡镇和街道职责
-/
def check_c6a337a87b6d_23 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "组织、协调辖区内人民法庭、公安派出所、司法所、村民委员会、居民委员会和调解组织等开展矛盾纠纷化解工作", false⟩
theorem rule_c6a337a87b6d_23 (xs : List Entry) :
    review check_c6a337a87b6d_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c6a337a87b6d_23 x :=
  witness _ _
example : tests check_c6a337a87b6d_23 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《承德市基层矛盾纠纷排查化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b468f2f337b1
原文节选
第二十四条（节选）　乡镇人民政府、街道办事处应当做好本辖区内矛盾纠纷信息的收集、汇总、分流工作，及时对矛盾纠纷进行研判，并组织力量进行化解。
乡镇和街道职责
-/
def check_c6a337a87b6d_24 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "做好本辖区内矛盾纠纷信息的收集、汇总、分流工作，及时对矛盾纠纷进行研判，并组织力量进行化解", false⟩
theorem rule_c6a337a87b6d_24 (xs : List Entry) :
    review check_c6a337a87b6d_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c6a337a87b6d_24 x :=
  witness _ _
example : tests check_c6a337a87b6d_24 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《承德市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019034ac16e34a48
原文节选
第二十二条（节选）　任何单位和个人不得使用未编码登记或者不符合排放标准的非道路移动机械。
普遍禁止
-/
def check_6aecc2db863b_22 : Rule := ⟨.publicActors, "任何单位和个人", "使用未编码登记或者不符合排放标准的非道路移动机械", true⟩
theorem rule_6aecc2db863b_22 (xs : List Entry) :
    review check_6aecc2db863b_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6aecc2db863b_22 x :=
  witness _ _
example : tests check_6aecc2db863b_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《承德市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019034a5755f34eb
原文节选
第五条（节选）　社区居民委员会、村民委员会应当协助做好居家养老服务工作。
村居委员会职责
-/
def check_20d0fb88607a_5 : Rule := ⟨.committees, "社区居民委员会、村民委员会", "协助做好居家养老服务工作", false⟩
theorem rule_20d0fb88607a_5 (xs : List Entry) :
    review check_20d0fb88607a_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_20d0fb88607a_5 x :=
  witness _ _
example : tests check_20d0fb88607a_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《承德市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019034a5755f34eb
原文节选
第十九条（节选）　县级以上人民政府应当坚持传统服务方式与智能化服务创新并行，推广应用符合老年人需求特点的智能信息服务，尊重老年人的习惯，保留并完善传统服务方式。
县级以上职责
-/
def check_20d0fb88607a_19 : Rule := ⟨.countyUp, "县级以上人民政府", "坚持传统服务方式与智能化服务创新并行，推广应用符合老年人需求特点的智能信息服务，尊重老年人的习惯，保留并完善传统服务方式", false⟩
theorem rule_20d0fb88607a_19 (xs : List Entry) :
    review check_20d0fb88607a_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_20d0fb88607a_19 x :=
  witness _ _
example : tests check_20d0fb88607a_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《承德市旅游市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018315f634933209
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当配合做好文明旅游宣传、旅游市场秩序维护、旅游突发事件应急处置、旅游纠纷协调处理等相关工作。
乡镇和街道职责
-/
def check_6c421be4ed2c_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "配合做好文明旅游宣传、旅游市场秩序维护、旅游突发事件应急处置、旅游纠纷协调处理等相关工作", false⟩
theorem rule_6c421be4ed2c_4 (xs : List Entry) :
    review check_6c421be4ed2c_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6c421be4ed2c_4 x :=
  witness _ _
example : tests check_6c421be4ed2c_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《承德市村容村貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176991500291e3c
原文节选
第八条（节选）　县级以上人民政府主管部门应当给以指导。
县级以上职责
-/
def check_463ffca66613_8 : Rule := ⟨.countyUp, "县级以上人民政府主管部门", "给以指导", false⟩
theorem rule_463ffca66613_8 (xs : List Entry) :
    review check_463ffca66613_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_463ffca66613_8 x :=
  witness _ _
example : tests check_463ffca66613_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《承德市村容村貌管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176991500291e3c
原文节选
第十九条（节选）　县级以上人民政府应当对农村生活垃圾的转运和清扫给予财政补助和支持。
县级以上职责
-/
def check_463ffca66613_19 : Rule := ⟨.countyUp, "县级以上人民政府", "对农村生活垃圾的转运和清扫给予财政补助和支持", false⟩
theorem rule_463ffca66613_19 (xs : List Entry) :
    review check_463ffca66613_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_463ffca66613_19 x :=
  witness _ _
example : tests check_463ffca66613_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《承德市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01916919262f31ac
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当做好本辖区的节水工作，依法在赋权范围内行使行政处罚权。
乡镇和街道职责
-/
def check_3a026e843f07_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "做好本辖区的节水工作，依法在赋权范围内行使行政处罚权", false⟩
theorem rule_3a026e843f07_4 (xs : List Entry) :
    review check_3a026e843f07_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3a026e843f07_4 x :=
  witness _ _
example : tests check_3a026e843f07_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《承德市野外用火管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45c9444a18ad
原文节选
第四条（节选）　各级人民政府应当将野外用火管理工作纳入目标管理考核范围，建立健全责任落实机制，构建完善的责任体系。
各级职责
-/
def check_ca3c3155b874_4 : Rule := ⟨.localLevels, "各级人民政府", "将野外用火管理工作纳入目标管理考核范围，建立健全责任落实机制，构建完善的责任体系", false⟩
theorem rule_ca3c3155b874_4 (xs : List Entry) :
    review check_ca3c3155b874_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ca3c3155b874_4 x :=
  witness _ _
example : tests check_ca3c3155b874_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《承德市非物质文化遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff059b244c6
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当配合做好本辖区内非物质文化遗产保护工作。
乡镇和街道职责
-/
def check_e1996166b936_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "配合做好本辖区内非物质文化遗产保护工作", false⟩
theorem rule_e1996166b936_6 (xs : List Entry) :
    review check_e1996166b936_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e1996166b936_6 x :=
  witness _ _
example : tests check_e1996166b936_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《承德市非物质文化遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff059b244c6
原文节选
第二十一条（节选）　县级以上人民政府旅游和文化主管部门应当加强对非物质文化遗产代表性项目保护、保存和传承情况的监督检查，依法查处违反非物质文化遗产相关法律、法规的行为。
县级以上职责
-/
def check_e1996166b936_21 : Rule := ⟨.countyUp, "县级以上人民政府旅游和文化主管部门", "加强对非物质文化遗产代表性项目保护、保存和传承情况的监督检查，依法查处违反非物质文化遗产相关法律、法规的行为", false⟩
theorem rule_e1996166b936_21 (xs : List Entry) :
    review check_e1996166b936_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e1996166b936_21 x :=
  witness _ _
example : tests check_e1996166b936_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

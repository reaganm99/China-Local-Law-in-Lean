import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《辽宁省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818c00dae5018c1fe608a873ea
原文节选
第三十七条（节选）　省中医药主管部门应当会同有关部门组织收集、整理、保存中医药古籍文献、著名中医药专家的学术思想和诊疗经验以及民间中医药技术方法；
会同办理
-/
def check_83c1cf6cfbdb_37 : Rule := ⟨.joint, "省中医药主管部门", "会同有关部门", "组织收集、整理、保存中医药古籍文献、著名中医药专家的学术思想和诊疗经验以及民间中医药技术方法"⟩
theorem rule_83c1cf6cfbdb_37 (e : Evidence) :
    review check_83c1cf6cfbdb_37 e = .complete ↔ fulfilled check_83c1cf6cfbdb_37 e :=
  complete_iff check_83c1cf6cfbdb_37 e
example : tests check_83c1cf6cfbdb_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f760e1ea5
原文节选
第十五条（节选）　对确实不能解决的问题，应当如实向代表说明情况。
如实提供
-/
def check_e9a340d2d2fb_15 : Rule := ⟨.truthful, "对确实不能解决的问题，", "如实", "向代表说明情况"⟩
theorem rule_e9a340d2d2fb_15 (e : Evidence) :
    review check_e9a340d2d2fb_15 e = .complete ↔ fulfilled check_e9a340d2d2fb_15 e :=
  complete_iff check_e9a340d2d2fb_15 e
example : tests check_e9a340d2d2fb_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第九十二条（节选）　省人民代表大会及其常务委员会通过的地方性法规公布后，法规文本应当及时在《辽宁日报》刊登，
及时办理
-/
def check_98337048664b_92 : Rule := ⟨.time, "省人民代表大会及其常务委员会通过的地方性法规公布后，法规文本", "及时", "在《辽宁日报》刊登"⟩
theorem rule_98337048664b_92 (e : Evidence) :
    review check_98337048664b_92 e = .complete ↔ fulfilled check_98337048664b_92 e :=
  complete_iff check_98337048664b_92 e
example : tests check_98337048664b_92 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01687eb816f81682
原文节选
第十二条（节选）　对社会关注度高的重大事项，应当向社会公开征求意见。
社会公开
-/
def check_0912efa70dc0_12 : Rule := ⟨.publicNotice, "对社会关注度高的重大事项，", "向社会", "公开征求意见"⟩
theorem rule_0912efa70dc0_12 (e : Evidence) :
    review check_0912efa70dc0_12 e = .complete ↔ fulfilled check_0912efa70dc0_12 e :=
  complete_iff check_0912efa70dc0_12 e
example : tests check_0912efa70dc0_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2
原文节选
第十五条（节选）　分组会议审议过程中有重大意见分歧或者其他重要情况的，召集人应当及时向主任会议报告。
及时办理
-/
def check_fce6857bffaa_15 : Rule := ⟨.time, "分组会议审议过程中有重大意见分歧或者其他重要情况的，召集人", "及时", "向主任会议报告"⟩
theorem rule_fce6857bffaa_15 (e : Evidence) :
    review check_fce6857bffaa_15 e = .complete ↔ fulfilled check_fce6857bffaa_15 e :=
  complete_iff check_fce6857bffaa_15 e
example : tests check_fce6857bffaa_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191a7370d4853d2
原文节选
第三十七条（节选）　专题询问中提出的意见交由有关机关研究处理，有关机关应当及时向常务委员会提交研究处理情况报告。
及时办理
-/
def check_fce6857bffaa_37 : Rule := ⟨.time, "专题询问中提出的意见交由有关机关研究处理，有关机关", "及时", "向常务委员会提交研究处理情况报告"⟩
theorem rule_fce6857bffaa_37 (e : Evidence) :
    review check_fce6857bffaa_37 e = .complete ↔ fulfilled check_fce6857bffaa_37 e :=
  complete_iff check_fce6857bffaa_37 e
example : tests check_fce6857bffaa_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第三十九条（节选）　有关专门委员会的审查意见应当及时印发会议。
及时办理
-/
def check_43e1d2b81e64_39 : Rule := ⟨.time, "有关专门委员会的审查意见", "及时", "印发会议"⟩
theorem rule_43e1d2b81e64_39 (e : Evidence) :
    review check_43e1d2b81e64_39 e = .complete ↔ fulfilled check_43e1d2b81e64_39 e :=
  complete_iff check_43e1d2b81e64_39 e
example : tests check_43e1d2b81e64_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8330213b2fae
原文节选
第二十一条（节选）　国有资产监督管理机构和国家出资企业应当定期对产权登记数据进行汇总分析。
周期办理
-/
def check_67cfe99e8bb9_21 : Rule := ⟨.period, "国有资产监督管理机构和国家出资企业", "定期", "对产权登记数据进行汇总分析"⟩
theorem rule_67cfe99e8bb9_21 (e : Evidence) :
    review check_67cfe99e8bb9_21 e = .complete ↔ fulfilled check_67cfe99e8bb9_21 e :=
  complete_iff check_67cfe99e8bb9_21 e
example : tests check_67cfe99e8bb9_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8330213b2fae
原文节选
第二十五条（节选）　国有独资企业、国有独资公司和国有资本控股公司应当按照国家有关规定建立财务预算和决算管理制度，
依指定依据办理
-/
def check_67cfe99e8bb9_25 : Rule := ⟨.basis, "国有独资企业、国有独资公司和国有资本控股公司", "按照国家有关规定", "建立财务预算和决算管理制度"⟩
theorem rule_67cfe99e8bb9_25 (e : Evidence) :
    review check_67cfe99e8bb9_25 e = .complete ↔ fulfilled check_67cfe99e8bb9_25 e :=
  complete_iff check_67cfe99e8bb9_25 e
example : tests check_67cfe99e8bb9_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806044747b2
原文节选
第二十七条（节选）　人力资源和社会保障主管部门应当及时组织同级地方总工会和企业代表组织共同协调处理。
及时办理
-/
def check_872e9c994410_27 : Rule := ⟨.time, "人力资源和社会保障主管部门", "及时", "组织同级地方总工会和企业代表组织共同协调处理"⟩
theorem rule_872e9c994410_27 (e : Evidence) :
    review check_872e9c994410_27 e = .complete ↔ fulfilled check_872e9c994410_27 e :=
  complete_iff check_872e9c994410_27 e
example : tests check_872e9c994410_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744df69ec60d3e
原文节选
第十九条（节选）　职工董事、职工监事应当依照法律、行政法规和公司章程的规定履行职责，
依指定依据办理
-/
def check_4b53a8c74d37_19 : Rule := ⟨.basis, "职工董事、职工监事", "依照法律、行政法规和公司章程的规定", "履行职责"⟩
theorem rule_4b53a8c74d37_19 (e : Evidence) :
    review check_4b53a8c74d37_19 e = .complete ↔ fulfilled check_4b53a8c74d37_19 e :=
  complete_iff check_4b53a8c74d37_19 e
example : tests check_4b53a8c74d37_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文节选
第三十一条（节选）　省、市、县人民政府及其有关部门应当及时修改或者废止与法律、法规和经济社会发展需要不一致的政府规章以及行政规范性文件，
及时办理
-/
def check_40647c718fb4_31 : Rule := ⟨.time, "省、市、县人民政府及其有关部门", "及时", "修改或者废止与法律、法规和经济社会发展需要不一致的政府规章以及行政规范性文件"⟩
theorem rule_40647c718fb4_31 (e : Evidence) :
    review check_40647c718fb4_31 e = .complete ↔ fulfilled check_40647c718fb4_31 e :=
  complete_iff check_40647c718fb4_31 e
example : tests check_40647c718fb4_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省会计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280214fb43a6
原文节选
第十七条（节选）　使用计算机进行会计核算的单位，应当按照国家有关规定建立健全会计电算化岗位责任、操作管理、计算机硬软件和数据管理等会计电算化内部管理制度。
依指定依据办理
-/
def check_b2252afcbf85_17 : Rule := ⟨.basis, "使用计算机进行会计核算的单位，", "按照国家有关规定", "建立健全会计电算化岗位责任、操作管理、计算机硬软件和数据管理等会计电算化内部管理制度"⟩
theorem rule_b2252afcbf85_17 (e : Evidence) :
    review check_b2252afcbf85_17 e = .complete ↔ fulfilled check_b2252afcbf85_17 e :=
  complete_iff check_b2252afcbf85_17 e
example : tests check_b2252afcbf85_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省会计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280214fb43a6
原文节选
第二十八条（节选）　对不属于财政部门职权范围内的事项，应当及时移交有关机关处理。
及时办理
-/
def check_b2252afcbf85_28 : Rule := ⟨.time, "对不属于财政部门职权范围内的事项，", "及时", "移交有关机关处理"⟩
theorem rule_b2252afcbf85_28 (e : Evidence) :
    review check_b2252afcbf85_28 e = .complete ↔ fulfilled check_b2252afcbf85_28 e :=
  complete_iff check_b2252afcbf85_28 e
example : tests check_b2252afcbf85_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723ae40ada59ec
原文节选
第十一条（节选）　省、市、县人民政府应当定期举办以全民健身为目的的群众体育比赛活动，
周期办理
-/
def check_8524f5f043c9_11 : Rule := ⟨.period, "省、市、县人民政府", "定期", "举办以全民健身为目的的群众体育比赛活动"⟩
theorem rule_8524f5f043c9_11 (e : Evidence) :
    review check_8524f5f043c9_11 e = .complete ↔ fulfilled check_8524f5f043c9_11 e :=
  complete_iff check_8524f5f043c9_11 e
example : tests check_8524f5f043c9_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e5424dc2d47
原文节选
第二十三条（节选）　因地下管线设施发生故障需要挖掘公路及公路用地进行紧急抢修的，抢修单位在挖掘公路及公路用地的同时，应当立即通知有关公路管理机构和公安机关交通管理部门，
立即办理
-/
def check_fd7c93069473_23 : Rule := ⟨.time, "因地下管线设施发生故障需要挖掘公路及公路用地进行紧急抢修的，抢修单位在挖掘公路及公路用地的同时，", "立即", "通知有关公路管理机构和公安机关交通管理部门"⟩
theorem rule_fd7c93069473_23 (e : Evidence) :
    review check_fd7c93069473_23 e = .complete ↔ fulfilled check_fd7c93069473_23 e :=
  complete_iff check_fd7c93069473_23 e
example : tests check_fd7c93069473_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省兵役工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206cd986f3b3c
原文节选
第十三条（节选）　到西藏等艰苦地区服役的义务兵，应当按照有关规定给予特殊优待。
依指定依据办理
-/
def check_766e483c27e4_13 : Rule := ⟨.basis, "到西藏等艰苦地区服役的义务兵，", "按照有关规定", "给予特殊优待"⟩
theorem rule_766e483c27e4_13 (e : Evidence) :
    review check_766e483c27e4_13 e = .complete ↔ fulfilled check_766e483c27e4_13 e :=
  complete_iff check_766e483c27e4_13 e
example : tests check_766e483c27e4_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a09458b3e30917
原文节选
第四十九条（节选）　省民政、人力资源社会保障等部门应当按照国家有关规定实施养老服务师职业资格制度，
依指定依据办理
-/
def check_a83ad8cdf931_49 : Rule := ⟨.basis, "省民政、人力资源社会保障等部门", "按照国家有关规定", "实施养老服务师职业资格制度"⟩
theorem rule_a83ad8cdf931_49 (e : Evidence) :
    review check_a83ad8cdf931_49 e = .complete ↔ fulfilled check_a83ad8cdf931_49 e :=
  complete_iff check_a83ad8cdf931_49 e
example : tests check_a83ad8cdf931_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853ff42138b
原文节选
第三十条（节选）　实行登记制度的农业机械投入使用前，应当按照国家规定办理登记手续，
依指定依据办理
-/
def check_fe950581c609_30 : Rule := ⟨.basis, "实行登记制度的农业机械投入使用前，", "按照国家规定", "办理登记手续"⟩
theorem rule_fe950581c609_30 (e : Evidence) :
    review check_fe950581c609_30 e = .complete ↔ fulfilled check_fe950581c609_30 e :=
  complete_iff check_fe950581c609_30 e
example : tests check_fe950581c609_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省农业集体经济承包合同条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6335cef00b7
原文节选
第三十二条（节选）　由于领导机关或者业务主管部门的过错，致使合同不能履行或者不能完全履行造成经济损失的，领导机关或者业务主管部门应当依照有关法律、法规的规定承担责任。
依指定依据办理
-/
def check_77494c24e603_32 : Rule := ⟨.basis, "由于领导机关或者业务主管部门的过错，致使合同不能履行或者不能完全履行造成经济损失的，领导机关或者业务主管部门", "依照有关法律、法规的规定", "承担责任"⟩
theorem rule_77494c24e603_32 (e : Evidence) :
    review check_77494c24e603_32 e = .complete ↔ fulfilled check_77494c24e603_32 e :=
  complete_iff check_77494c24e603_32 e
example : tests check_77494c24e603_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b3783427d1b53
原文节选
第五条（节选）　对储备的种子应当定期检验和更新。
周期办理
-/
def check_84f422e01734_5 : Rule := ⟨.period, "对储备的种子", "定期", "检验和更新"⟩
theorem rule_84f422e01734_5 (e : Evidence) :
    review check_84f422e01734_5 e = .complete ↔ fulfilled check_84f422e01734_5 e :=
  complete_iff check_84f422e01734_5 e
example : tests check_84f422e01734_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c305b3d6028e3
原文节选
第十八条（节选）　卫生健康和生态环境主管部门应当及时核查有关单位和个人对医疗卫生机构、医疗废物集中处置单位及其工作人员违法行为的举报、投诉以及对医疗废物流失、泄漏、渗漏、扩散等意外事故的报告，
及时办理
-/
def check_fe19e983ddc7_18 : Rule := ⟨.time, "卫生健康和生态环境主管部门", "及时", "核查有关单位和个人对医疗卫生机构、医疗废物集中处置单位及其工作人员违法行为的举报、投诉以及对医疗废物流失、泄漏、渗漏、扩散等意外事故的报告"⟩
theorem rule_fe19e983ddc7_18 (e : Evidence) :
    review check_fe19e983ddc7_18 e = .complete ↔ fulfilled check_fe19e983ddc7_18 e :=
  complete_iff check_fe19e983ddc7_18 e
example : tests check_fe19e983ddc7_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省县级人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75de75fd78ec
原文节选
第十四条（节选）　县级人大常委会应当每年年初审议街道人大工委关于上年度工作情况和本年度工作计划的报告。
逐年办理
-/
def check_d6cbd0c27456_14 : Rule := ⟨.period, "县级人大常委会", "每年", "年初审议街道人大工委关于上年度工作情况和本年度工作计划的报告"⟩
theorem rule_d6cbd0c27456_14 (e : Evidence) :
    review check_d6cbd0c27456_14 e = .complete ↔ fulfilled check_d6cbd0c27456_14 e :=
  complete_iff check_d6cbd0c27456_14 e
example : tests check_d6cbd0c27456_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b348a78c77c74
原文节选
第九条（节选）　省、市、县人民政府负责妇女儿童工作的机构应当会同有关部门建立反家庭暴力工作相关数据信息的共享机制，
会同办理
-/
def check_d7cc887e46a1_9 : Rule := ⟨.joint, "省、市、县人民政府负责妇女儿童工作的机构", "会同有关部门", "建立反家庭暴力工作相关数据信息的共享机制"⟩
theorem rule_d7cc887e46a1_9 (e : Evidence) :
    review check_d7cc887e46a1_9 e = .complete ↔ fulfilled check_d7cc887e46a1_9 e :=
  complete_iff check_d7cc887e46a1_9 e
example : tests check_d7cc887e46a1_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b348a78c77c74
原文节选
第二十四条（节选）　接到临时庇护请求的相关部门和单位应当及时将受害人安置到临时庇护场所或者提供应急庇护救助服务。
及时办理
-/
def check_d7cc887e46a1_24 : Rule := ⟨.time, "接到临时庇护请求的相关部门和单位", "及时", "将受害人安置到临时庇护场所或者提供应急庇护救助服务"⟩
theorem rule_d7cc887e46a1_24 (e : Evidence) :
    review check_d7cc887e46a1_24 e = .complete ↔ fulfilled check_d7cc887e46a1_24 e :=
  complete_iff check_d7cc887e46a1_24 e
example : tests check_d7cc887e46a1_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fee4854019
原文节选
第五条（节选）　发现重大问题，应当及时向同级人民政府和上级反走私综合治理工作机构报告。
及时办理
-/
def check_cbac84cf4eac_5 : Rule := ⟨.time, "发现重大问题，", "及时", "向同级人民政府和上级反走私综合治理工作机构报告"⟩
theorem rule_cbac84cf4eac_5 (e : Evidence) :
    review check_cbac84cf4eac_5 e = .complete ↔ fulfilled check_cbac84cf4eac_5 e :=
  complete_iff check_cbac84cf4eac_5 e
example : tests check_cbac84cf4eac_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省古生物化石保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0adb1b508bd
原文节选
第十条（节选）　对具有重大科学文化价值的化石分布区，应当按照《中华人民共和国自然保护区条例》的有关规定建立省级、市级化石保护区或者申请建立国家级化石保护区。
依指定依据办理
-/
def check_936531c486b1_10 : Rule := ⟨.basis, "对具有重大科学文化价值的化石分布区，", "按照《中华人民共和国自然保护区条例》的有关规定", "建立省级、市级化石保护区或者申请建立国家级化石保护区"⟩
theorem rule_936531c486b1_10 (e : Evidence) :
    review check_936531c486b1_10 e = .complete ↔ fulfilled check_936531c486b1_10 e :=
  complete_iff check_936531c486b1_10 e
example : tests check_936531c486b1_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019325530cb6751c
原文节选
第十七条（节选）　被检查者应当如实反映情况，
如实提供
-/
def check_4ccffeecb6d9_17 : Rule := ⟨.truthful, "被检查者", "如实", "反映情况"⟩
theorem rule_4ccffeecb6d9_17 (e : Evidence) :
    review check_4ccffeecb6d9_17 e = .complete ↔ fulfilled check_4ccffeecb6d9_17 e :=
  complete_iff check_4ccffeecb6d9_17 e
example : tests check_4ccffeecb6d9_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019325530cb6751c
原文节选
第三十七条（节选）　市、县环境卫生主管部门应当会同公安、交通运输等部门对建筑垃圾的运输时间、运输线路、核定载重、核定装卸点等实施监督管理，
会同办理
-/
def check_4ccffeecb6d9_37 : Rule := ⟨.joint, "市、县环境卫生主管部门", "会同公安、交通运输等部门", "对建筑垃圾的运输时间、运输线路、核定载重、核定装卸点等实施监督管理"⟩
theorem rule_4ccffeecb6d9_37 (e : Evidence) :
    review check_4ccffeecb6d9_37 e = .complete ↔ fulfilled check_4ccffeecb6d9_37 e :=
  complete_iff check_4ccffeecb6d9_37 e
example : tests check_4ccffeecb6d9_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019325530cb6751c
原文节选
第四十六条（节选）　从事畜禽屠宰的单位和个人，应当按照国家相关规定对产生的固体废物进行科学处置。
依指定依据办理
-/
def check_4ccffeecb6d9_46 : Rule := ⟨.basis, "从事畜禽屠宰的单位和个人，", "按照国家相关规定", "对产生的固体废物进行科学处置"⟩
theorem rule_4ccffeecb6d9_46 (e : Evidence) :
    review check_4ccffeecb6d9_46 e = .complete ↔ fulfilled check_4ccffeecb6d9_46 e :=
  complete_iff check_4ccffeecb6d9_46 e
example : tests check_4ccffeecb6d9_46 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019325530cb6751c
原文节选
第五十七条（节选）　危险废物鉴别单位应当按照国家规定开展危险废物鉴别，
依指定依据办理
-/
def check_4ccffeecb6d9_57 : Rule := ⟨.basis, "危险废物鉴别单位", "按照国家规定", "开展危险废物鉴别"⟩
theorem rule_4ccffeecb6d9_57 (e : Evidence) :
    review check_4ccffeecb6d9_57 e = .complete ↔ fulfilled check_4ccffeecb6d9_57 e :=
  complete_iff check_4ccffeecb6d9_57 e
example : tests check_4ccffeecb6d9_57 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省地下水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202bdcc10323c
原文节选
第十一条（节选）　应急情况消除后应当立即停止取水。
立即办理
-/
def check_696461d51eb4_11 : Rule := ⟨.time, "应急情况消除后", "立即", "停止取水"⟩
theorem rule_696461d51eb4_11 (e : Evidence) :
    review check_696461d51eb4_11 e = .complete ↔ fulfilled check_696461d51eb4_11 e :=
  complete_iff check_696461d51eb4_11 e
example : tests check_696461d51eb4_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省地下水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202bdcc10323c
原文节选
第十九条（节选）　取用地下水的单位和个人，应当按照国家和省有关规定缴纳水资源费。
依指定依据办理
-/
def check_696461d51eb4_19 : Rule := ⟨.basis, "取用地下水的单位和个人，", "按照国家和省有关规定", "缴纳水资源费"⟩
theorem rule_696461d51eb4_19 (e : Evidence) :
    review check_696461d51eb4_19 e = .complete ↔ fulfilled check_696461d51eb4_19 e :=
  complete_iff check_696461d51eb4_19 e
example : tests check_696461d51eb4_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e09876830209e
原文节选
第十条（节选）　省、市城市更新主管部门应当会同有关部门建立健全城市更新标准体系，
会同办理
-/
def check_5989b6e871b5_10 : Rule := ⟨.joint, "省、市城市更新主管部门", "会同有关部门", "建立健全城市更新标准体系"⟩
theorem rule_5989b6e871b5_10 (e : Evidence) :
    review check_5989b6e871b5_10 e = .complete ↔ fulfilled check_5989b6e871b5_10 e :=
  complete_iff check_5989b6e871b5_10 e
example : tests check_5989b6e871b5_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e09876830209e
原文节选
第十八条（节选）　市、县城市更新主管部门应当会同有关部门推进新一代信息技术在社区建设管理中的应用，
会同办理
-/
def check_5989b6e871b5_18 : Rule := ⟨.joint, "市、县城市更新主管部门", "会同有关部门", "推进新一代信息技术在社区建设管理中的应用"⟩
theorem rule_5989b6e871b5_18 (e : Evidence) :
    review check_5989b6e871b5_18 e = .complete ↔ fulfilled check_5989b6e871b5_18 e :=
  complete_iff check_5989b6e871b5_18 e
example : tests check_5989b6e871b5_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cd15eab97510f
原文节选
第十四条（节选）　发生燃气供应严重短缺、供应中断等突发事件，省、市、县人民政府应当及时采取动用储备、紧急调度等应急措施，
及时办理
-/
def check_94644be9d427_14 : Rule := ⟨.time, "发生燃气供应严重短缺、供应中断等突发事件，省、市、县人民政府", "及时", "采取动用储备、紧急调度等应急措施"⟩
theorem rule_94644be9d427_14 (e : Evidence) :
    review check_94644be9d427_14 e = .complete ↔ fulfilled check_94644be9d427_14 e :=
  complete_iff check_94644be9d427_14 e
example : tests check_94644be9d427_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019cd15eab97510f
原文节选
第四十九条（节选）　任何单位和个人发现燃气安全事故或者燃气安全事故隐患等情况，应当立即告知燃气经营者和燃气用户，
立即办理
-/
def check_94644be9d427_49 : Rule := ⟨.time, "任何单位和个人发现燃气安全事故或者燃气安全事故隐患等情况，", "立即", "告知燃气经营者和燃气用户"⟩
theorem rule_94644be9d427_49 (e : Evidence) :
    review check_94644be9d427_49 e = .complete ↔ fulfilled check_94644be9d427_49 e :=
  complete_iff check_94644be9d427_49 e
example : tests check_94644be9d427_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0cd566111e1
原文节选
第十条（节选）　城乡规划行政主管部门应当会同同级城镇绿化行政主管部门根据绿地系统规划，
会同办理
-/
def check_6dc80aa549da_10 : Rule := ⟨.joint, "城乡规划行政主管部门", "会同同级城镇绿化行政主管部门", "根据绿地系统规划"⟩
theorem rule_6dc80aa549da_10 (e : Evidence) :
    review check_6dc80aa549da_10 e = .complete ↔ fulfilled check_6dc80aa549da_10 e :=
  complete_iff check_6dc80aa549da_10 e
example : tests check_6dc80aa549da_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0cd566111e1
原文节选
第十五条（节选）　建设单位应当按照有关规定采取相应的补救措施。
依指定依据办理
-/
def check_6dc80aa549da_15 : Rule := ⟨.basis, "建设单位", "按照有关规定", "采取相应的补救措施"⟩
theorem rule_6dc80aa549da_15 (e : Evidence) :
    review check_6dc80aa549da_15 e = .complete ↔ fulfilled check_6dc80aa549da_15 e :=
  complete_iff check_6dc80aa549da_15 e
example : tests check_6dc80aa549da_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0cd566111e1
原文节选
第三十条（节选）　确实无法避让的，相关单位在施工前应当会同城镇绿化行政主管部门确定保护措施。
会同办理
-/
def check_6dc80aa549da_30 : Rule := ⟨.joint, "确实无法避让的，相关单位在施工前", "会同城镇绿化行政主管部门", "确定保护措施"⟩
theorem rule_6dc80aa549da_30 (e : Evidence) :
    review check_6dc80aa549da_30 e = .complete ↔ fulfilled check_6dc80aa549da_30 e :=
  complete_iff check_6dc80aa549da_30 e
example : tests check_6dc80aa549da_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a44d81153f95
原文节选
第十三条（节选）　省大数据主管部门应当会同有关部门按照国家有关规定，
会同办理
-/
def check_7cf02a14d973_13 : Rule := ⟨.joint, "省大数据主管部门", "会同有关部门", "按照国家有关规定"⟩
theorem rule_7cf02a14d973_13 (e : Evidence) :
    review check_7cf02a14d973_13 e = .complete ↔ fulfilled check_7cf02a14d973_13 e :=
  complete_iff check_7cf02a14d973_13 e
example : tests check_7cf02a14d973_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第十一条（节选）　重点区域内的有关市人民政府应当定期召开联席会议，
周期办理
-/
def check_c35d5f74b45e_11 : Rule := ⟨.period, "重点区域内的有关市人民政府", "定期", "召开联席会议"⟩
theorem rule_c35d5f74b45e_11 (e : Evidence) :
    review check_c35d5f74b45e_11 e = .complete ↔ fulfilled check_c35d5f74b45e_11 e :=
  complete_iff check_c35d5f74b45e_11 e
example : tests check_c35d5f74b45e_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第三十条（节选）　市、县人民政府应当按照国家和省有关规定制定锅炉整治计划，
依指定依据办理
-/
def check_c35d5f74b45e_30 : Rule := ⟨.basis, "市、县人民政府", "按照国家和省有关规定", "制定锅炉整治计划"⟩
theorem rule_c35d5f74b45e_30 (e : Evidence) :
    review check_c35d5f74b45e_30 e = .complete ↔ fulfilled check_c35d5f74b45e_30 e :=
  complete_iff check_c35d5f74b45e_30 e
example : tests check_c35d5f74b45e_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第五十二条（节选）　城市排水单位应当定期对排水管网进行清理，
周期办理
-/
def check_c35d5f74b45e_52 : Rule := ⟨.period, "城市排水单位", "定期", "对排水管网进行清理"⟩
theorem rule_c35d5f74b45e_52 (e : Evidence) :
    review check_c35d5f74b45e_52 e = .complete ↔ fulfilled check_c35d5f74b45e_52 e :=
  complete_iff check_c35d5f74b45e_52 e
example : tests check_c35d5f74b45e_52 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b347577f47b7f
原文节选
第五条（节选）　报刊、广播、电视、网络等新闻媒体应当及时宣传见义勇为事迹，
及时办理
-/
def check_d780a4c143d3_5 : Rule := ⟨.time, "报刊、广播、电视、网络等新闻媒体", "及时", "宣传见义勇为事迹"⟩
theorem rule_d780a4c143d3_5 (e : Evidence) :
    review check_d780a4c143d3_5 e = .complete ↔ fulfilled check_d780a4c143d3_5 e :=
  complete_iff check_d780a4c143d3_5 e
example : tests check_d780a4c143d3_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b347577f47b7f
原文节选
第十七条（节选）　当地见义勇为工作主管部门应当及时协调解决见义勇为人员的抢救和治疗费用。
及时办理
-/
def check_d780a4c143d3_17 : Rule := ⟨.time, "当地见义勇为工作主管部门", "及时", "协调解决见义勇为人员的抢救和治疗费用"⟩
theorem rule_d780a4c143d3_17 (e : Evidence) :
    review check_d780a4c143d3_17 e = .complete ↔ fulfilled check_d780a4c143d3_17 e :=
  complete_iff check_d780a4c143d3_17 e
example : tests check_d780a4c143d3_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a6c0a6d57
原文节选
第十九条（节选）　教育主管部门应当向社会公示幼儿园定级结果。
社会公开
-/
def check_c9f258317277_19 : Rule := ⟨.publicNotice, "教育主管部门", "向社会", "公示幼儿园定级结果"⟩
theorem rule_c9f258317277_19 (e : Evidence) :
    review check_c9f258317277_19 e = .complete ↔ fulfilled check_c9f258317277_19 e :=
  complete_iff check_c9f258317277_19 e
example : tests check_c9f258317277_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee237a2dee
原文节选
第十一条（节选）　省、市、县人民政府应当定期对学校的校舍和其他基础教育教学设施和生活设施的安全情况进行检查，
周期办理
-/
def check_343cf70ce6f5_11 : Rule := ⟨.period, "省、市、县人民政府", "定期", "对学校的校舍和其他基础教育教学设施和生活设施的安全情况进行检查"⟩
theorem rule_343cf70ce6f5_11 (e : Evidence) :
    review check_343cf70ce6f5_11 e = .complete ↔ fulfilled check_343cf70ce6f5_11 e :=
  complete_iff check_343cf70ce6f5_11 e
example : tests check_343cf70ce6f5_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee237a2dee
原文节选
第十五条（节选）　学生患有精神疾病或者其他可能对学校安全造成重要影响的疾病，学校和学生父母或者其他监护人应当及时采取措施，
及时办理
-/
def check_343cf70ce6f5_15 : Rule := ⟨.time, "学生患有精神疾病或者其他可能对学校安全造成重要影响的疾病，学校和学生父母或者其他监护人", "及时", "采取措施"⟩
theorem rule_343cf70ce6f5_15 (e : Evidence) :
    review check_343cf70ce6f5_15 e = .complete ↔ fulfilled check_343cf70ce6f5_15 e :=
  complete_iff check_343cf70ce6f5_15 e
example : tests check_343cf70ce6f5_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee237a2dee
原文节选
第三十三条（节选）　事故主管部门接到报告后，应当立即赶赴事故现场，
立即办理
-/
def check_343cf70ce6f5_33 : Rule := ⟨.time, "事故主管部门接到报告后，", "立即", "赶赴事故现场"⟩
theorem rule_343cf70ce6f5_33 (e : Evidence) :
    review check_343cf70ce6f5_33 e = .complete ↔ fulfilled check_343cf70ce6f5_33 e :=
  complete_iff check_343cf70ce6f5_33 e
example : tests check_343cf70ce6f5_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938
原文节选
第二十三条（节选）　矿山、金属冶炼建设项目和用于生产、储存、装卸危险物品的建设项目的安全设施设计应当按照国家有关规定报经有关部门审查，
依指定依据办理
-/
def check_bc112a34703f_23 : Rule := ⟨.basis, "矿山、金属冶炼建设项目和用于生产、储存、装卸危险物品的建设项目的安全设施设计", "按照国家有关规定", "报经有关部门审查"⟩
theorem rule_bc112a34703f_23 (e : Evidence) :
    review check_bc112a34703f_23 e = .complete ↔ fulfilled check_bc112a34703f_23 e :=
  complete_iff check_bc112a34703f_23 e
example : tests check_bc112a34703f_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938
原文节选
第二十六条（节选）　生产经营单位对生产安全事故隐患应当及时组织排除；
及时办理
-/
def check_bc112a34703f_26 : Rule := ⟨.time, "生产经营单位对生产安全事故隐患", "及时", "组织排除"⟩
theorem rule_bc112a34703f_26 (e : Evidence) :
    review check_bc112a34703f_26 e = .complete ↔ fulfilled check_bc112a34703f_26 e :=
  complete_iff check_bc112a34703f_26 e
example : tests check_bc112a34703f_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197969709c85938
原文节选
第四十九条（节选）　对受理的举报应当及时组织核查，
及时办理
-/
def check_bc112a34703f_49 : Rule := ⟨.time, "对受理的举报", "及时", "组织核查"⟩
theorem rule_bc112a34703f_49 (e : Evidence) :
    review check_bc112a34703f_49 e = .complete ↔ fulfilled check_bc112a34703f_49 e :=
  complete_iff check_bc112a34703f_49 e
example : tests check_bc112a34703f_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国体育法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c1ff689456512
原文节选
第九条（节选）　市、县也应当定期举办综合性运动会，
周期办理
-/
def check_2b8f86fdb8d7_9 : Rule := ⟨.period, "市、县也", "定期", "举办综合性运动会"⟩
theorem rule_2b8f86fdb8d7_9 (e : Evidence) :
    review check_2b8f86fdb8d7_9 e = .complete ↔ fulfilled check_2b8f86fdb8d7_9 e :=
  complete_iff check_2b8f86fdb8d7_9 e
example : tests check_2b8f86fdb8d7_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094799925093f
原文节选
第十九条（节选）　有关机关、组织对报告中提出的意见和建议的研究处理情况应当及时向代表反馈。
及时办理
-/
def check_fb49ccef8641_19 : Rule := ⟨.time, "有关机关、组织对报告中提出的意见和建议的研究处理情况", "及时", "向代表反馈"⟩
theorem rule_fb49ccef8641_19 (e : Evidence) :
    review check_fb49ccef8641_19 e = .complete ↔ fulfilled check_fb49ccef8641_19 e :=
  complete_iff check_fb49ccef8641_19 e
example : tests check_fb49ccef8641_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094799925093f
原文节选
第二十五条（节选）　如果因为是现行犯被拘留，执行拘留的机关应当立即向该级人民代表大会主席团或者人民代表大会常务委员会报告。
立即办理
-/
def check_fb49ccef8641_25 : Rule := ⟨.time, "如果因为是现行犯被拘留，执行拘留的机关", "立即", "向该级人民代表大会主席团或者人民代表大会常务委员会报告"⟩
theorem rule_fb49ccef8641_25 (e : Evidence) :
    review check_fb49ccef8641_25 e = .complete ↔ fulfilled check_fb49ccef8641_25 e :=
  complete_iff check_fb49ccef8641_25 e
example : tests check_fb49ccef8641_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e4d471932ce
原文节选
第十一条（节选）　农民专业合作社应当每年定期向本社成员公布财务状况，
逐年办理
-/
def check_7ce4974ab7a9_11 : Rule := ⟨.period, "农民专业合作社", "每年", "定期向本社成员公布财务状况"⟩
theorem rule_7ce4974ab7a9_11 (e : Evidence) :
    review check_7ce4974ab7a9_11 e = .complete ↔ fulfilled check_7ce4974ab7a9_11 e :=
  complete_iff check_7ce4974ab7a9_11 e
example : tests check_7ce4974ab7a9_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文节选
第四十条（节选）　法律、法规或者相关法律制度实施主管机关在接受常务委员会的检查时，应当如实汇报情况，
如实提供
-/
def check_2f9819b82902_40 : Rule := ⟨.truthful, "法律、法规或者相关法律制度实施主管机关在接受常务委员会的检查时，", "如实", "汇报情况"⟩
theorem rule_2f9819b82902_40 (e : Evidence) :
    review check_2f9819b82902_40 e = .complete ↔ fulfilled check_2f9819b82902_40 e :=
  complete_iff check_2f9819b82902_40 e
example : tests check_2f9819b82902_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文节选
第四十一条（节选）　执法检查结束后，执法检查组应当及时提出执法检查报告，
及时办理
-/
def check_2f9819b82902_41 : Rule := ⟨.time, "执法检查结束后，执法检查组", "及时", "提出执法检查报告"⟩
theorem rule_2f9819b82902_41 (e : Evidence) :
    review check_2f9819b82902_41 e = .complete ↔ fulfilled check_2f9819b82902_41 e :=
  complete_iff check_2f9819b82902_41 e
example : tests check_2f9819b82902_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197968d33952f44
原文节选
第五十三条（节选）　专题询问后，有关专门委员会或者常务委员会有关工作机构应当及时整理询问中提出的意见，
及时办理
-/
def check_2f9819b82902_53 : Rule := ⟨.time, "专题询问后，有关专门委员会或者常务委员会有关工作机构", "及时", "整理询问中提出的意见"⟩
theorem rule_2f9819b82902_53 (e : Evidence) :
    review check_2f9819b82902_53 e = .complete ↔ fulfilled check_2f9819b82902_53 e :=
  complete_iff check_2f9819b82902_53 e
example : tests check_2f9819b82902_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0991362e2058
原文节选
第五条（节选）　自然资源主管部门应当会同发展改革部门编制国土空间专项规划目录清单，
会同办理
-/
def check_95eea9813571_5 : Rule := ⟨.joint, "自然资源主管部门", "会同发展改革部门", "编制国土空间专项规划目录清单"⟩
theorem rule_95eea9813571_5 (e : Evidence) :
    review check_95eea9813571_5 e = .complete ↔ fulfilled check_95eea9813571_5 e :=
  complete_iff check_95eea9813571_5 e
example : tests check_95eea9813571_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b
原文节选
第四十一条（节选）　省、市、县、乡、镇人民政府应当每年向本级人民代表大会常务委员会或者乡、镇人民代表大会报告城乡规划的实施情况。
逐年办理
-/
def check_13dc0411ae5a_41 : Rule := ⟨.period, "省、市、县、乡、镇人民政府", "每年", "向本级人民代表大会常务委员会或者乡、镇人民代表大会报告城乡规划的实施情况"⟩
theorem rule_13dc0411ae5a_41 (e : Evidence) :
    review check_13dc0411ae5a_41 e = .complete ↔ fulfilled check_13dc0411ae5a_41 e :=
  complete_iff check_13dc0411ae5a_41 e
example : tests check_13dc0411ae5a_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国工会法》规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b1376ce734f
原文节选
第十八条（节选）　董事会、监事会中的职工代表在行使职权时，应当如实表述职工的意愿，
如实提供
-/
def check_d70e081f13f4_18 : Rule := ⟨.truthful, "董事会、监事会中的职工代表在行使职权时，", "如实", "表述职工的意愿"⟩
theorem rule_d70e081f13f4_18 (e : Evidence) :
    review check_d70e081f13f4_18 e = .complete ↔ fulfilled check_d70e081f13f4_18 e :=
  complete_iff check_d70e081f13f4_18 e
example : tests check_d70e081f13f4_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国未成年人保护法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128097b3d4b58
原文节选
第二十四条（节选）　文化主管部门接到容留未成年人在营业性歌舞娱乐场所、互联网上网服务营业场所活动的举报，应当立即调查处理。
立即办理
-/
def check_af323d6bc0c2_24 : Rule := ⟨.time, "文化主管部门接到容留未成年人在营业性歌舞娱乐场所、互联网上网服务营业场所活动的举报，", "立即", "调查处理"⟩
theorem rule_af323d6bc0c2_24 (e : Evidence) :
    review check_af323d6bc0c2_24 e = .complete ↔ fulfilled check_af323d6bc0c2_24 e :=
  complete_iff check_af323d6bc0c2_24 e
example : tests check_af323d6bc0c2_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f004e35f86c47
原文节选
第六条（节选）　村民委员会每届任期五年，届满应当及时进行换届选举。
及时办理
-/
def check_c28e43681fd5_6 : Rule := ⟨.time, "村民委员会每届任期五年，届满", "及时", "进行换届选举"⟩
theorem rule_c28e43681fd5_6 (e : Evidence) :
    review check_c28e43681fd5_6 e = .complete ↔ fulfilled check_c28e43681fd5_6 e :=
  complete_iff check_c28e43681fd5_6 e
example : tests check_c28e43681fd5_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280984c34b60
原文节选
第十一条（节选）　残疾人联合会应当会同卫生部门对从事残疾人康复工作的专业技术人员进行业务培训。
会同办理
-/
def check_2bc7a145b9b5_11 : Rule := ⟨.joint, "残疾人联合会", "会同卫生部门", "对从事残疾人康复工作的专业技术人员进行业务培训"⟩
theorem rule_2bc7a145b9b5_11 (e : Evidence) :
    review check_2bc7a145b9b5_11 e = .complete ↔ fulfilled check_2bc7a145b9b5_11 e :=
  complete_iff check_2bc7a145b9b5_11 e
example : tests check_2bc7a145b9b5_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c1e1cb0018c1ff485120d87
原文节选
第二十七条（节选）　县以上人民政府防汛抗旱指挥机构及有关部门、单位应当及时监测和预报汛情、旱情。
及时办理
-/
def check_4f3523a4c652_27 : Rule := ⟨.time, "县以上人民政府防汛抗旱指挥机构及有关部门、单位", "及时", "监测和预报汛情、旱情"⟩
theorem rule_4f3523a4c652_27 (e : Evidence) :
    review check_4f3523a4c652_27 e = .complete ↔ fulfilled check_4f3523a4c652_27 e :=
  complete_iff check_4f3523a4c652_27 e
example : tests check_4f3523a4c652_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a72572901
原文节选
第十条（节选）　国家或者省重点保护的野生动物受到自然灾害威胁的，当地人民政府应当及时拨付救灾款项，
及时办理
-/
def check_031e4642103b_10 : Rule := ⟨.time, "国家或者省重点保护的野生动物受到自然灾害威胁的，当地人民政府", "及时", "拨付救灾款项"⟩
theorem rule_031e4642103b_10 (e : Evidence) :
    review check_031e4642103b_10 e = .complete ↔ fulfilled check_031e4642103b_10 e :=
  complete_iff check_031e4642103b_10 e
example : tests check_031e4642103b_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a72572901
原文节选
第十一条（节选）　单位和个人发现病、伤、搁浅、误入海湾（河汊）或者误捕国家、省重点保护的野生动物，应当立即报告野生动物主管部门。
立即办理
-/
def check_031e4642103b_11 : Rule := ⟨.time, "单位和个人发现病、伤、搁浅、误入海湾（河汊）或者误捕国家、省重点保护的野生动物，", "立即", "报告野生动物主管部门"⟩
theorem rule_031e4642103b_11 (e : Evidence) :
    review check_031e4642103b_11 e = .complete ↔ fulfilled check_031e4642103b_11 e :=
  complete_iff check_031e4642103b_11 e
example : tests check_031e4642103b_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省市场中介组织管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe62723f86
原文节选
第二十二条（节选）　行业协会应当及时收集、发布行业信息，
及时办理
-/
def check_08781e342b86_22 : Rule := ⟨.time, "行业协会", "及时", "收集、发布行业信息"⟩
theorem rule_08781e342b86_22 (e : Evidence) :
    review check_08781e342b86_22 e = .complete ↔ fulfilled check_08781e342b86_22 e :=
  complete_iff check_08781e342b86_22 e
example : tests check_08781e342b86_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省市政公用设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c126942af
原文节选
第十三条（节选）　对路面有损害的车辆在道路上行驶，必须按照有关规定履行审批手续，
依指定依据办理
-/
def check_af4bfef039e4_13 : Rule := ⟨.basis, "对路面有损害的车辆在道路上行驶，", "按照有关规定", "履行审批手续"⟩
theorem rule_af4bfef039e4_13 (e : Evidence) :
    review check_af4bfef039e4_13 e = .complete ↔ fulfilled check_af4bfef039e4_13 e :=
  complete_iff check_af4bfef039e4_13 e
example : tests check_af4bfef039e4_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省市政公用设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c126942af
原文节选
第十六条（节选）　装载超重物品或者易燃易爆物品的车辆通过桥涵，必须按照有关规定履行审批手续，
依指定依据办理
-/
def check_af4bfef039e4_16 : Rule := ⟨.basis, "装载超重物品或者易燃易爆物品的车辆通过桥涵，", "按照有关规定", "履行审批手续"⟩
theorem rule_af4bfef039e4_16 (e : Evidence) :
    review check_af4bfef039e4_16 e = .complete ↔ fulfilled check_af4bfef039e4_16 e :=
  complete_iff check_af4bfef039e4_16 e
example : tests check_af4bfef039e4_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省建设工程质量条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979693d62b4d17
原文节选
第十一条（节选）　建设单位在开工前应当按照国家有关规定办理工程质量监督手续，
依指定依据办理
-/
def check_9b8b0c46fd08_11 : Rule := ⟨.basis, "建设单位在开工前", "按照国家有关规定", "办理工程质量监督手续"⟩
theorem rule_9b8b0c46fd08_11 (e : Evidence) :
    review check_9b8b0c46fd08_11 e = .complete ↔ fulfilled check_9b8b0c46fd08_11 e :=
  complete_iff check_9b8b0c46fd08_11 e
example : tests check_9b8b0c46fd08_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171067d33c87931
原文节选
第十四条（节选）　省、市、县人民政府民政部门应当定期向社会公告志愿服务组织的名称、住所、服务范围以及设立、变更、注销等信息。
周期办理
-/
def check_64cbf5323ab4_14 : Rule := ⟨.period, "省、市、县人民政府民政部门", "定期", "向社会公告志愿服务组织的名称、住所、服务范围以及设立、变更、注销等信息"⟩
theorem rule_64cbf5323ab4_14 (e : Evidence) :
    review check_64cbf5323ab4_14 e = .complete ↔ fulfilled check_64cbf5323ab4_14 e :=
  complete_iff check_64cbf5323ab4_14 e
example : tests check_64cbf5323ab4_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0046b5566bf7
原文节选
第四条（节选）　村民委员会每届任期五年，届满应当及时举行换届选举。
及时办理
-/
def check_444f7ceef8f3_4 : Rule := ⟨.time, "村民委员会每届任期五年，届满", "及时", "举行换届选举"⟩
theorem rule_444f7ceef8f3_4 (e : Evidence) :
    review check_444f7ceef8f3_4 e = .complete ↔ fulfilled check_444f7ceef8f3_4 e :=
  complete_iff check_444f7ceef8f3_4 e
example : tests check_444f7ceef8f3_4 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701723a56c2571874
原文节选
第十八条（节选）　林木种子的生产应当按照国家规定执行林木种子生产技术规程，
依指定依据办理
-/
def check_ad0f5e45c51b_18 : Rule := ⟨.basis, "林木种子的生产", "按照国家规定", "执行林木种子生产技术规程"⟩
theorem rule_ad0f5e45c51b_18 (e : Evidence) :
    review check_ad0f5e45c51b_18 e = .complete ↔ fulfilled check_ad0f5e45c51b_18 e :=
  complete_iff check_ad0f5e45c51b_18 e
example : tests check_ad0f5e45c51b_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193255741443d57
原文节选
第十三条（节选）　单位内设机构或者工作职能发生重大变化时，应当及时修订文件材料归档范围和档案保管期限表，
及时办理
-/
def check_d721387f8041_13 : Rule := ⟨.time, "单位内设机构或者工作职能发生重大变化时，", "及时", "修订文件材料归档范围和档案保管期限表"⟩
theorem rule_d721387f8041_13 (e : Evidence) :
    review check_d721387f8041_13 e = .complete ↔ fulfilled check_d721387f8041_13 e :=
  complete_iff check_d721387f8041_13 e
example : tests check_d721387f8041_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193255741443d57
原文节选
第十六条（节选）　机关、团体、企业事业单位和其他组织应当按照国家有关规定加强人事、民生、政务、经济、文化等各类专业档案的管理。
依指定依据办理
-/
def check_d721387f8041_16 : Rule := ⟨.basis, "机关、团体、企业事业单位和其他组织", "按照国家有关规定", "加强人事、民生、政务、经济、文化等各类专业档案的管理"⟩
theorem rule_d721387f8041_16 (e : Evidence) :
    review check_d721387f8041_16 e = .complete ↔ fulfilled check_d721387f8041_16 e :=
  complete_iff check_d721387f8041_16 e
example : tests check_d721387f8041_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193255741443d57
原文节选
第二十二条（节选）　对受损、易损档案应当及时修复、复制或者作其他技术处理。
及时办理
-/
def check_d721387f8041_22 : Rule := ⟨.time, "对受损、易损档案", "及时", "修复、复制或者作其他技术处理"⟩
theorem rule_d721387f8041_22 (e : Evidence) :
    review check_d721387f8041_22 e = .complete ↔ fulfilled check_d721387f8041_22 e :=
  complete_iff check_d721387f8041_22 e
example : tests check_d721387f8041_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193255741443d57
原文节选
第三十五条（节选）　接到举报的档案主管部门或者有关机关应当及时依法处理，
及时办理
-/
def check_d721387f8041_35 : Rule := ⟨.time, "接到举报的档案主管部门或者有关机关", "及时", "依法处理"⟩
theorem rule_d721387f8041_35 (e : Evidence) :
    review check_d721387f8041_35 e = .complete ↔ fulfilled check_d721387f8041_35 e :=
  complete_iff check_d721387f8041_35 e
example : tests check_d721387f8041_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168829fb94c170a
原文节选
第七条（节选）　气象主管机构应当会同有关部门对气象灾害防御重点单位的防御准备工作进行指导和监督检查。
会同办理
-/
def check_bb2b6795256d_7 : Rule := ⟨.joint, "气象主管机构", "会同有关部门", "对气象灾害防御重点单位的防御准备工作进行指导和监督检查"⟩
theorem rule_bb2b6795256d_7 (e : Evidence) :
    review check_bb2b6795256d_7 e = .complete ↔ fulfilled check_bb2b6795256d_7 e :=
  complete_iff check_bb2b6795256d_7 e
example : tests check_bb2b6795256d_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168829fb94c170a
原文节选
第九条（节选）　城区发生强降水时，应当及时对易积水路段开展排水作业，
及时办理
-/
def check_bb2b6795256d_9 : Rule := ⟨.time, "城区发生强降水时，", "及时", "对易积水路段开展排水作业"⟩
theorem rule_bb2b6795256d_9 (e : Evidence) :
    review check_bb2b6795256d_9 e = .complete ↔ fulfilled check_bb2b6795256d_9 e :=
  complete_iff check_bb2b6795256d_9 e
example : tests check_bb2b6795256d_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168829fb94c170a
原文节选
第二十四条（节选）　发生或者可能发生严重气象灾害危险区域的当地人民政府应当及时发布气象灾害应急处置决定、命令，
及时办理
-/
def check_bb2b6795256d_24 : Rule := ⟨.time, "发生或者可能发生严重气象灾害危险区域的当地人民政府", "及时", "发布气象灾害应急处置决定、命令"⟩
theorem rule_bb2b6795256d_24 (e : Evidence) :
    review check_bb2b6795256d_24 e = .complete ↔ fulfilled check_bb2b6795256d_24 e :=
  complete_iff check_bb2b6795256d_24 e
example : tests check_bb2b6795256d_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a61301811401fbbc0e21
原文节选
第四条（节选）　省、市、县（含县级市、区，下同）、乡（镇）人民政府对本行政区域的水环境质量负责，并应当及时采取水污染防治措施，
及时办理
-/
def check_759fe2726129_4 : Rule := ⟨.time, "省、市、县（含县级市、区，下同）、乡（镇）人民政府对本行政区域的水环境质量负责，并", "及时", "采取水污染防治措施"⟩
theorem rule_759fe2726129_4 (e : Evidence) :
    review check_759fe2726129_4 e = .complete ↔ fulfilled check_759fe2726129_4 e :=
  complete_iff check_759fe2726129_4 e
example : tests check_759fe2726129_4 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a61301811401fbbc0e21
原文节选
第十三条（节选）　约谈情况应当及时向社会公开。
及时办理
-/
def check_759fe2726129_13 : Rule := ⟨.time, "约谈情况", "及时", "向社会公开"⟩
theorem rule_759fe2726129_13 (e : Evidence) :
    review check_759fe2726129_13 e = .complete ↔ fulfilled check_759fe2726129_13 e :=
  complete_iff check_759fe2726129_13 e
example : tests check_759fe2726129_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a61301811401fbbc0e21
原文节选
第十六条（节选）　省人民政府生态环境主管部门应当会同有关部门建立完善水环境质量、水污染物排放监测数据共享机制，
会同办理
-/
def check_759fe2726129_16 : Rule := ⟨.joint, "省人民政府生态环境主管部门", "会同有关部门", "建立完善水环境质量、水污染物排放监测数据共享机制"⟩
theorem rule_759fe2726129_16 (e : Evidence) :
    review check_759fe2726129_16 e = .complete ↔ fulfilled check_759fe2726129_16 e :=
  complete_iff check_759fe2726129_16 e
example : tests check_759fe2726129_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省河长湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8359ac1e3029
原文节选
第二十一条（节选）　省、市、县人民政府应当定期对本级河长制办公室成员单位及有关部门开展河湖管理、保护和治理工作进行督促检查。
周期办理
-/
def check_a4039624d036_21 : Rule := ⟨.period, "省、市、县人民政府", "定期", "对本级河长制办公室成员单位及有关部门开展河湖管理、保护和治理工作进行督促检查"⟩
theorem rule_a4039624d036_21 (e : Evidence) :
    review check_a4039624d036_21 e = .complete ↔ fulfilled check_a4039624d036_21 e :=
  complete_iff check_a4039624d036_21 e
example : tests check_a4039624d036_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省河长湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8359ac1e3029
原文节选
第二十三条（节选）　河长应当及时约谈本级有关部门主要责任人、下级河长；
及时办理
-/
def check_a4039624d036_23 : Rule := ⟨.time, "河长", "及时", "约谈本级有关部门主要责任人、下级河长"⟩
theorem rule_a4039624d036_23 (e : Evidence) :
    review check_a4039624d036_23 e = .complete ↔ fulfilled check_a4039624d036_23 e :=
  complete_iff check_a4039624d036_23 e
example : tests check_a4039624d036_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc930172930c5de80d00
原文节选
第十六条（节选）　各部门和单位应当定期对机关工作人员进行法治教育、培训和考核，
周期办理
-/
def check_5723ff26baf8_16 : Rule := ⟨.period, "各部门和单位", "定期", "对机关工作人员进行法治教育、培训和考核"⟩
theorem rule_5723ff26baf8_16 (e : Evidence) :
    review check_5723ff26baf8_16 e = .complete ↔ fulfilled check_5723ff26baf8_16 e :=
  complete_iff check_5723ff26baf8_16 e
example : tests check_5723ff26baf8_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401759720a06a60a1
原文节选
第二十三条（节选）　工程建设项目涉及多项测绘服务的，应当按照国家和省的有关规定实行多测合一，
依指定依据办理
-/
def check_fa85c2912a87_23 : Rule := ⟨.basis, "工程建设项目涉及多项测绘服务的，", "按照国家和省的有关规定", "实行多测合一"⟩
theorem rule_fa85c2912a87_23 (e : Evidence) :
    review check_fa85c2912a87_23 e = .complete ↔ fulfilled check_fa85c2912a87_23 e :=
  complete_iff check_fa85c2912a87_23 e
example : tests check_fa85c2912a87_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省海洋渔业船舶安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094cc4510099d
原文节选
第二十一条（节选）　渔业执法机构应当会同公安、海事、海警等单位建立健全定期会商、信息共享、海上巡航执法、行政执法与刑事司法衔接等协同工作机制，
会同办理
-/
def check_5b40b9fb44f8_21 : Rule := ⟨.joint, "渔业执法机构", "会同公安、海事、海警等单位", "建立健全定期会商、信息共享、海上巡航执法、行政执法与刑事司法衔接等协同工作机制"⟩
theorem rule_5b40b9fb44f8_21 (e : Evidence) :
    review check_5b40b9fb44f8_21 e = .complete ↔ fulfilled check_5b40b9fb44f8_21 e :=
  complete_iff check_5b40b9fb44f8_21 e
example : tests check_5b40b9fb44f8_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a44101811403ef750ecf
原文节选
第十二条（节选）　经营者发现其提供的商品或者服务存在缺陷，有危及人身、财产安全危险的，应当立即向有关行政管理部门报告,通过大众传播媒介、店堂告示以及电话、传真、短信等有效方式及时告知消费者，
立即办理
-/
def check_7a9adcfda7c8_12 : Rule := ⟨.time, "经营者发现其提供的商品或者服务存在缺陷，有危及人身、财产安全危险的，", "立即", "向有关行政管理部门报告,通过大众传播媒介、店堂告示以及电话、传真、短信等有效方式及时告知消费者"⟩
theorem rule_7a9adcfda7c8_12 (e : Evidence) :
    review check_7a9adcfda7c8_12 e = .complete ↔ fulfilled check_7a9adcfda7c8_12 e :=
  complete_iff check_7a9adcfda7c8_12 e
example : tests check_7a9adcfda7c8_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文节选
第四十一条（节选）　省、市、县人民政府应当按照国家规定建立国家综合性消防救援队、专职消防队，
依指定依据办理
-/
def check_7de84bb45287_41 : Rule := ⟨.basis, "省、市、县人民政府", "按照国家规定", "建立国家综合性消防救援队、专职消防队"⟩
theorem rule_7de84bb45287_41 (e : Evidence) :
    review check_7de84bb45287_41 e = .complete ↔ fulfilled check_7de84bb45287_41 e :=
  complete_iff check_7de84bb45287_41 e
example : tests check_7de84bb45287_41 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文节选
第四十三条（节选）　志愿消防队应当定期组织开展消防技能训练，
周期办理
-/
def check_7de84bb45287_43 : Rule := ⟨.period, "志愿消防队", "定期", "组织开展消防技能训练"⟩
theorem rule_7de84bb45287_43 (e : Evidence) :
    review check_7de84bb45287_43 e = .complete ↔ fulfilled check_7de84bb45287_43 e :=
  complete_iff check_7de84bb45287_43 e
example : tests check_7de84bb45287_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文节选
第四十五条（节选）　国家综合性消防救援队、专职消防队接到火警或者上级命令后，应当立即赶赴火灾现场，
立即办理
-/
def check_7de84bb45287_45 : Rule := ⟨.time, "国家综合性消防救援队、专职消防队接到火警或者上级命令后，", "立即", "赶赴火灾现场"⟩
theorem rule_7de84bb45287_45 (e : Evidence) :
    review check_7de84bb45287_45 e = .complete ↔ fulfilled check_7de84bb45287_45 e :=
  complete_iff check_7de84bb45287_45 e
example : tests check_7de84bb45287_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文节选
第五十三条（节选）　消防救援机构应当会同住房和城乡建设、公安、应急管理等部门建立执法协作机制，
会同办理
-/
def check_7de84bb45287_53 : Rule := ⟨.joint, "消防救援机构", "会同住房和城乡建设、公安、应急管理等部门", "建立执法协作机制"⟩
theorem rule_7de84bb45287_53 (e : Evidence) :
    review check_7de84bb45287_53 e = .complete ↔ fulfilled check_7de84bb45287_53 e :=
  complete_iff check_7de84bb45287_53 e
example : tests check_7de84bb45287_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818225814401825da9490e2d96
原文节选
第五十八条（节选）　乡镇人民政府、街道办事处应当按照有关规定组织开展消防安全专项治理和消防安全检查，
依指定依据办理
-/
def check_7de84bb45287_58 : Rule := ⟨.basis, "乡镇人民政府、街道办事处", "按照有关规定", "组织开展消防安全专项治理和消防安全检查"⟩
theorem rule_7de84bb45287_58 (e : Evidence) :
    review check_7de84bb45287_58 e = .complete ↔ fulfilled check_7de84bb45287_58 e :=
  complete_iff check_7de84bb45287_58 e
example : tests check_7de84bb45287_58 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b34c8d8f3022e
原文节选
第八条（节选）　自然资源主管部门、林业草原主管部门应当定期开展湿地资源调查评价工作，
周期办理
-/
def check_bf7631348d3d_8 : Rule := ⟨.period, "自然资源主管部门、林业草原主管部门", "定期", "开展湿地资源调查评价工作"⟩
theorem rule_bf7631348d3d_8 (e : Evidence) :
    review check_bf7631348d3d_8 e = .complete ↔ fulfilled check_bf7631348d3d_8 e :=
  complete_iff check_bf7631348d3d_8 e
example : tests check_bf7631348d3d_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省煤矿安全生产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d0018113f41abe0dc7
原文节选
第二十八条（节选）　煤矿安全生产监督管理部门应当按照国家有关规定组织对煤矿企业安全生产状况进行安全标准化分级考核评价，
依指定依据办理
-/
def check_80cae21d12f7_28 : Rule := ⟨.basis, "煤矿安全生产监督管理部门", "按照国家有关规定", "组织对煤矿企业安全生产状况进行安全标准化分级考核评价"⟩
theorem rule_80cae21d12f7_28 (e : Evidence) :
    review check_80cae21d12f7_28 e = .complete ↔ fulfilled check_80cae21d12f7_28 e :=
  complete_iff check_80cae21d12f7_28 e
example : tests check_80cae21d12f7_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省电信管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec70dc4c24aa
原文节选
第二十七条（节选）　因新建、改建、扩建、拆除、迁移电信设施，造成相关权益人经济损失的，电信设施建设单位应当按照国家和本省有关规定给予补偿。
依指定依据办理
-/
def check_d7c453eee350_27 : Rule := ⟨.basis, "因新建、改建、扩建、拆除、迁移电信设施，造成相关权益人经济损失的，电信设施建设单位", "按照国家和本省有关规定", "给予补偿"⟩
theorem rule_d7c453eee350_27 (e : Evidence) :
    review check_d7c453eee350_27 e = .complete ↔ fulfilled check_d7c453eee350_27 e :=
  complete_iff check_d7c453eee350_27 e
example : tests check_d7c453eee350_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68dc13d027d
原文节选
第三十四条（节选）　电梯检验、检测机构及其检验、检测人员在检验、检测中发现电梯存在安全隐患，应当及时告知电梯使用单位；
及时办理
-/
def check_e5f1bc90fe6c_34 : Rule := ⟨.time, "电梯检验、检测机构及其检验、检测人员在检验、检测中发现电梯存在安全隐患，", "及时", "告知电梯使用单位"⟩
theorem rule_e5f1bc90fe6c_34 (e : Evidence) :
    review check_e5f1bc90fe6c_34 e = .complete ↔ fulfilled check_e5f1bc90fe6c_34 e :=
  complete_iff check_e5f1bc90fe6c_34 e
example : tests check_e5f1bc90fe6c_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省畜禽产品质量安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a97d219d
原文节选
第九条（节选）　畜禽养殖场、养殖小区应当依照国家有关规定建设畜禽粪便、尸体、废水及其他废弃物综合利用和无害化处理设施。
依指定依据办理
-/
def check_95a90ad40c50_9 : Rule := ⟨.basis, "畜禽养殖场、养殖小区", "依照国家有关规定", "建设畜禽粪便、尸体、废水及其他废弃物综合利用和无害化处理设施"⟩
theorem rule_95a90ad40c50_9 (e : Evidence) :
    review check_95a90ad40c50_9 e = .complete ↔ fulfilled check_95a90ad40c50_9 e :=
  complete_iff check_95a90ad40c50_9 e
example : tests check_95a90ad40c50_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d2a5e24399c
原文节选
第十一条（节选）　发现影响或者可能影响社会稳定、扰乱社会和经济管理秩序的虚假或者不完整信息的，应当及时发布准确的政府信息予以澄清，
及时办理
-/
def check_6eb7027b236e_11 : Rule := ⟨.time, "发现影响或者可能影响社会稳定、扰乱社会和经济管理秩序的虚假或者不完整信息的，", "及时", "发布准确的政府信息予以澄清"⟩
theorem rule_6eb7027b236e_11 (e : Evidence) :
    review check_6eb7027b236e_11 e = .complete ↔ fulfilled check_6eb7027b236e_11 e :=
  complete_iff check_6eb7027b236e_11 e
example : tests check_6eb7027b236e_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756d2a5e24399c
原文节选
第十七条（节选）　公安、民政、市场监管、卫生健康、应急管理、地方金融监管等部门应当定期就容易引起群体性矛盾纠纷的非法集资、电信诈骗、网络诈骗、非法传销等向社会开展风险提示、宣传和教育，
周期办理
-/
def check_6eb7027b236e_17 : Rule := ⟨.period, "公安、民政、市场监管、卫生健康、应急管理、地方金融监管等部门", "定期", "就容易引起群体性矛盾纠纷的非法集资、电信诈骗、网络诈骗、非法传销等向社会开展风险提示、宣传和教育"⟩
theorem rule_6eb7027b236e_17 (e : Evidence) :
    review check_6eb7027b236e_17 e = .complete ↔ fulfilled check_6eb7027b236e_17 e :=
  complete_iff check_6eb7027b236e_17 e
example : tests check_6eb7027b236e_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c58f7702741ac
原文节选
第四十四条（节选）　知识产权主管部门和管理部门收到投诉或者举报后，对于不属于自己管辖范围的事项或者线索，应当及时向有管辖权的部门移交，
及时办理
-/
def check_250f920bf3a6_44 : Rule := ⟨.time, "知识产权主管部门和管理部门收到投诉或者举报后，对于不属于自己管辖范围的事项或者线索，", "及时", "向有管辖权的部门移交"⟩
theorem rule_250f920bf3a6_44 (e : Evidence) :
    review check_250f920bf3a6_44 e = .complete ↔ fulfilled check_250f920bf3a6_44 e :=
  complete_iff check_250f920bf3a6_44 e
example : tests check_250f920bf3a6_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省石油勘探开发环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710653cdae762a
原文节选
第十九条（节选）　石油勘探开发作业对土地、植被等造成损坏的，应当及时整治、修复，
及时办理
-/
def check_3003a132e844_19 : Rule := ⟨.time, "石油勘探开发作业对土地、植被等造成损坏的，", "及时", "整治、修复"⟩
theorem rule_3003a132e844_19 (e : Evidence) :
    review check_3003a132e844_19 e = .complete ↔ fulfilled check_3003a132e844_19 e :=
  complete_iff check_3003a132e844_19 e
example : tests check_3003a132e844_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f1511229e1ce9
原文节选
第七条（节选）　开采矿产资源应当按照国家有关规定缴纳资源税和资源补偿费。
依指定依据办理
-/
def check_4d35f96b8c0c_7 : Rule := ⟨.basis, "开采矿产资源", "按照国家有关规定", "缴纳资源税和资源补偿费"⟩
theorem rule_4d35f96b8c0c_7 (e : Evidence) :
    review check_4d35f96b8c0c_7 e = .complete ↔ fulfilled check_4d35f96b8c0c_7 e :=
  complete_iff check_4d35f96b8c0c_7 e
example : tests check_4d35f96b8c0c_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f1511229e1ce9
原文节选
第三十五条（节选）　探矿权人、采矿权人应当按照有关规定向所在地自然资源主管部门报送矿产资源勘查和开发利用情况年度统计报表。
依指定依据办理
-/
def check_4d35f96b8c0c_35 : Rule := ⟨.basis, "探矿权人、采矿权人", "按照有关规定", "向所在地自然资源主管部门报送矿产资源勘查和开发利用情况年度统计报表"⟩
theorem rule_4d35f96b8c0c_35 (e : Evidence) :
    review check_4d35f96b8c0c_35 e = .complete ↔ fulfilled check_4d35f96b8c0c_35 e :=
  complete_iff check_4d35f96b8c0c_35 e
example : tests check_4d35f96b8c0c_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f832b01882f7b
原文节选
第十一条（节选）　矿山建设项目应当按照国家有关规定进行安全评价；
依指定依据办理
-/
def check_df5549b40c7b_11 : Rule := ⟨.basis, "矿山建设项目", "按照国家有关规定", "进行安全评价"⟩
theorem rule_df5549b40c7b_11 (e : Evidence) :
    review check_df5549b40c7b_11 e = .complete ↔ fulfilled check_df5549b40c7b_11 e :=
  complete_iff check_df5549b40c7b_11 e
example : tests check_df5549b40c7b_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f832b01882f7b
原文节选
第三十四条（节选）　对公民、法人或者其他组织的举报，应当及时依法核查处理并回复举报人；
及时办理
-/
def check_df5549b40c7b_34 : Rule := ⟨.time, "对公民、法人或者其他组织的举报，", "及时", "依法核查处理并回复举报人"⟩
theorem rule_df5549b40c7b_34 (e : Evidence) :
    review check_df5549b40c7b_34 e = .complete ↔ fulfilled check_df5549b40c7b_34 e :=
  complete_iff check_df5549b40c7b_34 e
example : tests check_df5549b40c7b_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c305e58c92b98
原文节选
第四十五条（节选）　对于利用财政性资金、国有资本购置和建设的大型科学仪器设施，高等院校、科研机构和企业等单位应当按照有关规定向社会开放使用。
依指定依据办理
-/
def check_7cb127f765c1_45 : Rule := ⟨.basis, "对于利用财政性资金、国有资本购置和建设的大型科学仪器设施，高等院校、科研机构和企业等单位", "按照有关规定", "向社会开放使用"⟩
theorem rule_7cb127f765c1_45 (e : Evidence) :
    review check_7cb127f765c1_45 e = .complete ↔ fulfilled check_7cb127f765c1_45 e :=
  complete_iff check_7cb127f765c1_45 e
example : tests check_7cb127f765c1_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202f8bea633a6
原文节选
第二十七条（节选）　公民、法人或者其他组织获悉突发事件信息，应当立即通过110报警电话等各种渠道向当地人民政府、有关主管部门或者指定的专业机构报告。
立即办理
-/
def check_d8ce8b1f2201_27 : Rule := ⟨.time, "公民、法人或者其他组织获悉突发事件信息，", "立即", "通过110报警电话等各种渠道向当地人民政府、有关主管部门或者指定的专业机构报告"⟩
theorem rule_d8ce8b1f2201_27 (e : Evidence) :
    review check_d8ce8b1f2201_27 e = .complete ↔ fulfilled check_d8ce8b1f2201_27 e :=
  complete_iff check_d8ce8b1f2201_27 e
example : tests check_d8ce8b1f2201_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202f8bea633a6
原文节选
第二十八条（节选）　县人民政府接到报告后，按照规定须向市人民政府报告的，应当立即向市人民政府报告；
立即办理
-/
def check_d8ce8b1f2201_28 : Rule := ⟨.time, "县人民政府接到报告后，按照规定须向市人民政府报告的，", "立即", "向市人民政府报告"⟩
theorem rule_d8ce8b1f2201_28 (e : Evidence) :
    review check_d8ce8b1f2201_28 e = .complete ↔ fulfilled check_d8ce8b1f2201_28 e :=
  complete_iff check_d8ce8b1f2201_28 e
example : tests check_d8ce8b1f2201_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202f8bea633a6
原文节选
第三十条（节选）　主管部门应当及时向本级人民政府报告监测信息异常情况。
及时办理
-/
def check_d8ce8b1f2201_30 : Rule := ⟨.time, "主管部门", "及时", "向本级人民政府报告监测信息异常情况"⟩
theorem rule_d8ce8b1f2201_30 (e : Evidence) :
    review check_d8ce8b1f2201_30 e = .complete ↔ fulfilled check_d8ce8b1f2201_30 e :=
  complete_iff check_d8ce8b1f2201_30 e
example : tests check_d8ce8b1f2201_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202f8bea633a6
原文节选
第三十五条（节选）　如有事实表明一般、较大的突发事件可能演化为重大、特别重大的突发事件，或者下级人民政府认为本级难以控制应对的，应当及时报告上级人民政府，
及时办理
-/
def check_d8ce8b1f2201_35 : Rule := ⟨.time, "如有事实表明一般、较大的突发事件可能演化为重大、特别重大的突发事件，或者下级人民政府认为本级难以控制应对的，", "及时", "报告上级人民政府"⟩
theorem rule_d8ce8b1f2201_35 (e : Evidence) :
    review check_d8ce8b1f2201_35 e = .complete ↔ fulfilled check_d8ce8b1f2201_35 e :=
  complete_iff check_d8ce8b1f2201_35 e
example : tests check_d8ce8b1f2201_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017202f8bea633a6
原文节选
第三十七条（节选）　严重危害社会治安秩序的事件发生时，公安机关应当立即依法出动警力，
立即办理
-/
def check_d8ce8b1f2201_37 : Rule := ⟨.time, "严重危害社会治安秩序的事件发生时，公安机关", "立即", "依法出动警力"⟩
theorem rule_d8ce8b1f2201_37 (e : Evidence) :
    review check_d8ce8b1f2201_37 e = .complete ↔ fulfilled check_d8ce8b1f2201_37 e :=
  complete_iff check_d8ce8b1f2201_37 e
example : tests check_d8ce8b1f2201_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7
原文节选
第九条（节选）　省、市、县人民政府及其有关部门对维护老年人合法权益和敬老、养老、助老成绩显著的组织、家庭或者个人，对参与社会发展做出突出贡献的老年人，应当按照有关规定给予表彰或者奖励。
依指定依据办理
-/
def check_02b3454c6206_9 : Rule := ⟨.basis, "省、市、县人民政府及其有关部门对维护老年人合法权益和敬老、养老、助老成绩显著的组织、家庭或者个人，对参与社会发展做出突出贡献的老年人，", "按照有关规定", "给予表彰或者奖励"⟩
theorem rule_02b3454c6206_9 (e : Evidence) :
    review check_02b3454c6206_9 e = .complete ↔ fulfilled check_02b3454c6206_9 e :=
  complete_iff check_02b3454c6206_9 e
example : tests check_02b3454c6206_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7
原文节选
第十五条（节选）　居民委员会、村民委员会、老年人组织和老年人所在单位发现对老年人实施家庭暴力的，应当及时通报公安机关，
及时办理
-/
def check_02b3454c6206_15 : Rule := ⟨.time, "居民委员会、村民委员会、老年人组织和老年人所在单位发现对老年人实施家庭暴力的，", "及时", "通报公安机关"⟩
theorem rule_02b3454c6206_15 (e : Evidence) :
    review check_02b3454c6206_15 e = .complete ↔ fulfilled check_02b3454c6206_15 e :=
  complete_iff check_02b3454c6206_15 e
example : tests check_02b3454c6206_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6795d1c01f7
原文节选
第二十九条（节选）　省、市、县人民政府应当按照国家规定采取发放床位建设运营补贴、购买服务等方式，
依指定依据办理
-/
def check_02b3454c6206_29 : Rule := ⟨.basis, "省、市、县人民政府", "按照国家规定", "采取发放床位建设运营补贴、购买服务等方式"⟩
theorem rule_02b3454c6206_29 (e : Evidence) :
    review check_02b3454c6206_29 e = .complete ↔ fulfilled check_02b3454c6206_29 e :=
  complete_iff check_02b3454c6206_29 e
example : tests check_02b3454c6206_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a75f548450eef
原文节选
第六条（节选）　对在职业教育工作中做出显著成绩的单位和个人，省、市、县人民政府应当按照国家有关规定给予表彰、奖励。
依指定依据办理
-/
def check_b0b24fbeb586_6 : Rule := ⟨.basis, "对在职业教育工作中做出显著成绩的单位和个人，省、市、县人民政府", "按照国家有关规定", "给予表彰、奖励"⟩
theorem rule_b0b24fbeb586_6 (e : Evidence) :
    review check_b0b24fbeb586_6 e = .complete ↔ fulfilled check_b0b24fbeb586_6 e :=
  complete_iff check_b0b24fbeb586_6 e
example : tests check_b0b24fbeb586_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a75f548450eef
原文节选
第九条（节选）　教育、人力资源社会保障行政部门应当会同有关部门根据经济社会发展需要和职业教育特点，
会同办理
-/
def check_b0b24fbeb586_9 : Rule := ⟨.joint, "教育、人力资源社会保障行政部门", "会同有关部门", "根据经济社会发展需要和职业教育特点"⟩
theorem rule_b0b24fbeb586_9 (e : Evidence) :
    review check_b0b24fbeb586_9 e = .complete ↔ fulfilled check_b0b24fbeb586_9 e :=
  complete_iff check_b0b24fbeb586_9 e
example : tests check_b0b24fbeb586_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a75f548450eef
原文节选
第四十三条（节选）　省发展改革、教育行政部门应当会同有关部门建立健全产教融合型企业认证制度。
会同办理
-/
def check_b0b24fbeb586_43 : Rule := ⟨.joint, "省发展改革、教育行政部门", "会同有关部门", "建立健全产教融合型企业认证制度"⟩
theorem rule_b0b24fbeb586_43 (e : Evidence) :
    review check_b0b24fbeb586_43 e = .complete ↔ fulfilled check_b0b24fbeb586_43 e :=
  complete_iff check_b0b24fbeb586_43 e
example : tests check_b0b24fbeb586_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省职工劳动权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101710674f39778ae
原文节选
第三十五条（节选）　基层工会对所在用人单位侵犯职工合法权益的行为提出纠正意见，用人单位拒不接受的，基层工会应当及时向上一级工会报告，
及时办理
-/
def check_8c9a21e0286c_35 : Rule := ⟨.time, "基层工会对所在用人单位侵犯职工合法权益的行为提出纠正意见，用人单位拒不接受的，基层工会", "及时", "向上一级工会报告"⟩
theorem rule_8c9a21e0286c_35 (e : Evidence) :
    review check_8c9a21e0286c_35 e = .complete ↔ fulfilled check_8c9a21e0286c_35 e :=
  complete_iff check_8c9a21e0286c_35 e
example : tests check_8c9a21e0286c_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省行政执法条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ede4c219076d
原文节选
第三十二条（节选）　省、市、县人民政府应当定期组织评查所属部门和下级人民政府行政处罚、行政许可、行政强制等行政执法的案卷。
周期办理
-/
def check_3c0159d4cd24_32 : Rule := ⟨.period, "省、市、县人民政府", "定期", "组织评查所属部门和下级人民政府行政处罚、行政许可、行政强制等行政执法的案卷"⟩
theorem rule_3c0159d4cd24_32 (e : Evidence) :
    review check_3c0159d4cd24_32 e = .complete ↔ fulfilled check_3c0159d4cd24_32 e :=
  complete_iff check_3c0159d4cd24_32 e
example : tests check_3c0159d4cd24_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省计算机信息系统安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef01872ed4
原文节选
第十五条（节选）　受理备案的公安机关对第三级信息系统，应当每年检查一次；
逐年办理
-/
def check_f66d40c6aacc_15 : Rule := ⟨.period, "受理备案的公安机关对第三级信息系统，", "每年", "检查一次"⟩
theorem rule_f66d40c6aacc_15 (e : Evidence) :
    review check_f66d40c6aacc_15 e = .complete ↔ fulfilled check_f66d40c6aacc_15 e :=
  complete_iff check_f66d40c6aacc_15 e
example : tests check_f66d40c6aacc_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fdd3863ee7
原文节选
第十九条（节选）　财政部门对被监督单位或者个人的财政违法行为，应当按照《中华人民共和国预算法》《中华人民共和国会计法》《财政违法行为处罚处分条例》和其他有关法律、法规的规定处理、处罚。
依指定依据办理
-/
def check_3a5c9980dd4d_19 : Rule := ⟨.basis, "财政部门对被监督单位或者个人的财政违法行为，", "按照《中华人民共和国预算法》《中华人民共和国会计法》《财政违法行为处罚处分条例》和其他有关法律、法规的规定", "处理、处罚"⟩
theorem rule_3a5c9980dd4d_19 (e : Evidence) :
    review check_3a5c9980dd4d_19 e = .complete ↔ fulfilled check_3a5c9980dd4d_19 e :=
  complete_iff check_3a5c9980dd4d_19 e
example : tests check_3a5c9980dd4d_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省货物运输车辆超限超载治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b2e5074b332e1
原文节选
第十二条（节选）　道路运输管理机构在监督检查工作中发现涉及其他部门执法职责范围的违法行为时，应当及时抄告或者移送有关部门，
及时办理
-/
def check_1d06e046d1dc_12 : Rule := ⟨.time, "道路运输管理机构在监督检查工作中发现涉及其他部门执法职责范围的违法行为时，", "及时", "抄告或者移送有关部门"⟩
theorem rule_1d06e046d1dc_12 (e : Evidence) :
    review check_1d06e046d1dc_12 e = .complete ↔ fulfilled check_1d06e046d1dc_12 e :=
  complete_iff check_1d06e046d1dc_12 e
example : tests check_1d06e046d1dc_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省边境沿海地区边防管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd1b7e1714083
原文节选
第十八条（节选）　船舶进出港口应当依照法律、法规和国家有关规定向渔业渔政主管部门、海事部门等报告进出港信息。
依指定依据办理
-/
def check_3f707828146f_18 : Rule := ⟨.basis, "船舶进出港口", "依照法律、法规和国家有关规定", "向渔业渔政主管部门、海事部门等报告进出港信息"⟩
theorem rule_3f707828146f_18 (e : Evidence) :
    review check_3f707828146f_18 e = .complete ↔ fulfilled check_3f707828146f_18 e :=
  complete_iff check_3f707828146f_18 e
example : tests check_3f707828146f_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6c6ac2b0362
原文节选
第十条（节选）　铁路运输企业段长应当定期巡查铁路线路，
周期办理
-/
def check_6c13638bc8ac_10 : Rule := ⟨.period, "铁路运输企业段长", "定期", "巡查铁路线路"⟩
theorem rule_6c13638bc8ac_10 (e : Evidence) :
    review check_6c13638bc8ac_10 e = .complete ↔ fulfilled check_6c13638bc8ac_10 e :=
  complete_iff check_6c13638bc8ac_10 e
example : tests check_6c13638bc8ac_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6c6ac2b0362
原文节选
第二十条（节选）　对不能及时排除的安全隐患，应当及时报告铁路运输企业或者铁路监督管理部门、所在地人民政府有关部门，
及时办理
-/
def check_6c13638bc8ac_20 : Rule := ⟨.time, "对不能及时排除的安全隐患，", "及时", "报告铁路运输企业或者铁路监督管理部门、所在地人民政府有关部门"⟩
theorem rule_6c13638bc8ac_20 (e : Evidence) :
    review check_6c13638bc8ac_20 e = .complete ↔ fulfilled check_6c13638bc8ac_20 e :=
  complete_iff check_6c13638bc8ac_20 e
example : tests check_6c13638bc8ac_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d6c6ac2b0362
原文节选
第二十一条（节选）　铁路运输企业或者铁路建设单位应当及时提供与铁路有关的地下工程和给排水、供电、通信等管线情况及相关技术资料。
及时办理
-/
def check_6c13638bc8ac_21 : Rule := ⟨.time, "铁路运输企业或者铁路建设单位", "及时", "提供与铁路有关的地下工程和给排水、供电、通信等管线情况及相关技术资料"⟩
theorem rule_6c13638bc8ac_21 (e : Evidence) :
    review check_6c13638bc8ac_21 e = .complete ↔ fulfilled check_6c13638bc8ac_21 e :=
  complete_iff check_6c13638bc8ac_21 e
example : tests check_6c13638bc8ac_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省防范和处置金融风险条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c89181cb0db4
原文节选
第二十一条（节选）　驻辽金融管理部门应当按照国家有关规定对地方金融从业机构的风险处置提供专业支持。
依指定依据办理
-/
def check_319c27a2b260_21 : Rule := ⟨.basis, "驻辽金融管理部门", "按照国家有关规定", "对地方金融从业机构的风险处置提供专业支持"⟩
theorem rule_319c27a2b260_21 (e : Evidence) :
    review check_319c27a2b260_21 e = .complete ↔ fulfilled check_319c27a2b260_21 e :=
  complete_iff check_319c27a2b260_21 e
example : tests check_319c27a2b260_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128014cb942c4
原文节选
第二十五条（节选）　县级人民政府有关部门和乡镇人民政府、街道办事处、居民委员会、村民委员会应当定期组织开展地震应急知识的宣传普及活动和地震应急救援演练，
周期办理
-/
def check_9b485d3d8e26_25 : Rule := ⟨.period, "县级人民政府有关部门和乡镇人民政府、街道办事处、居民委员会、村民委员会", "定期", "组织开展地震应急知识的宣传普及活动和地震应急救援演练"⟩
theorem rule_9b485d3d8e26_25 (e : Evidence) :
    review check_9b485d3d8e26_25 e = .complete ↔ fulfilled check_9b485d3d8e26_25 e :=
  complete_iff check_9b485d3d8e26_25 e
example : tests check_9b485d3d8e26_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128014cb942c4
原文节选
第三十四条（节选）　地震灾害发生后，各级救援队伍应当立即进入紧急待命状态，
立即办理
-/
def check_9b485d3d8e26_34 : Rule := ⟨.time, "地震灾害发生后，各级救援队伍", "立即", "进入紧急待命状态"⟩
theorem rule_9b485d3d8e26_34 (e : Evidence) :
    review check_9b485d3d8e26_34 e = .complete ↔ fulfilled check_9b485d3d8e26_34 e :=
  complete_iff check_9b485d3d8e26_34 e
example : tests check_9b485d3d8e26_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128014cb942c4
原文节选
第三十五条（节选）　地震灾害发生后，地震灾区人民政府应当及时向上一级人民政府报告地震震情和灾情信息，
及时办理
-/
def check_9b485d3d8e26_35 : Rule := ⟨.time, "地震灾害发生后，地震灾区人民政府", "及时", "向上一级人民政府报告地震震情和灾情信息"⟩
theorem rule_9b485d3d8e26_35 (e : Evidence) :
    review check_9b485d3d8e26_35 e = .complete ↔ fulfilled check_9b485d3d8e26_35 e :=
  complete_iff check_9b485d3d8e26_35 e
example : tests check_9b485d3d8e26_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab5613b8c
原文节选
第二十三条（节选）　文化主管部门应当会同有关部门制定濒临消失的代表性项目抢救保护方案，
会同办理
-/
def check_2465e5b3a339_23 : Rule := ⟨.joint, "文化主管部门", "会同有关部门", "制定濒临消失的代表性项目抢救保护方案"⟩
theorem rule_2465e5b3a339_23 (e : Evidence) :
    review check_2465e5b3a339_23 e = .complete ↔ fulfilled check_2465e5b3a339_23 e :=
  complete_iff check_2465e5b3a339_23 e
example : tests check_2465e5b3a339_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec64d309245f
原文节选
第八条（节选）　政府及其有关部门、单位和个人应当如实反映情况和提供必要的材料。
如实提供
-/
def check_1310e570443d_8 : Rule := ⟨.truthful, "政府及其有关部门、单位和个人", "如实", "反映情况和提供必要的材料"⟩
theorem rule_1310e570443d_8 (e : Evidence) :
    review check_1310e570443d_8 e = .complete ↔ fulfilled check_1310e570443d_8 e :=
  complete_iff check_1310e570443d_8 e
example : tests check_1310e570443d_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec64d309245f
原文节选
第二十三条（节选）　省、市、县人民代表大会常务委员会应当每年六月至九月期间听取和审议本级人民政府关于本年度上一阶段预算执行情况的报告。
逐年办理
-/
def check_1310e570443d_23 : Rule := ⟨.period, "省、市、县人民代表大会常务委员会", "每年", "六月至九月期间听取和审议本级人民政府关于本年度上一阶段预算执行情况的报告"⟩
theorem rule_1310e570443d_23 (e : Evidence) :
    review check_1310e570443d_23 e = .complete ↔ fulfilled check_1310e570443d_23 e :=
  complete_iff check_1310e570443d_23 e
example : tests check_1310e570443d_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec64d309245f
原文节选
第二十四条（节选）　省、市、县人民政府有关部门应当及时向本级人民代表大会有关专门委员会、常务委员会有关工作机构，
及时办理
-/
def check_1310e570443d_24 : Rule := ⟨.time, "省、市、县人民政府有关部门", "及时", "向本级人民代表大会有关专门委员会、常务委员会有关工作机构"⟩
theorem rule_1310e570443d_24 (e : Evidence) :
    review check_1310e570443d_24 e = .complete ↔ fulfilled check_1310e570443d_24 e :=
  complete_iff check_1310e570443d_24 e
example : tests check_1310e570443d_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《辽宁省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193ec64d309245f
原文节选
第三十九条（节选）　发展改革部门应当及时提供本行政区域政府专项债券项目筛选、审核、储备及评审等情况。
及时办理
-/
def check_1310e570443d_39 : Rule := ⟨.time, "发展改革部门", "及时", "提供本行政区域政府专项债券项目筛选、审核、储备及评审等情况"⟩
theorem rule_1310e570443d_39 (e : Evidence) :
    review check_1310e570443d_39 e = .complete ↔ fulfilled check_1310e570443d_39 e :=
  complete_iff check_1310e570443d_39 e
example : tests check_1310e570443d_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

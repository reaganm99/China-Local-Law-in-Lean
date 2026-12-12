import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《眉山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
原文节选
第十八条（节选）　市人民政府及其有关部门应当及时编制公共资源交易目录，
及时办理
-/
def check_3d593e3ad18e_18 : Rule := ⟨.time, "市人民政府及其有关部门", "及时", "编制公共资源交易目录"⟩
theorem rule_3d593e3ad18e_18 (e : Evidence) :
    review check_3d593e3ad18e_18 e = .complete ↔ fulfilled check_3d593e3ad18e_18 e :=
  complete_iff check_3d593e3ad18e_18 e
example : tests check_3d593e3ad18e_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文节选
第十二条（节选）　市、区县人民政府农业农村主管部门应当会同有关部门编制农村人居环境治理规划，
会同办理
-/
def check_e94d9ca5beb4_12 : Rule := ⟨.joint, "市、区县人民政府农业农村主管部门", "会同有关部门", "编制农村人居环境治理规划"⟩
theorem rule_e94d9ca5beb4_12 (e : Evidence) :
    review check_e94d9ca5beb4_12 e = .complete ↔ fulfilled check_e94d9ca5beb4_12 e :=
  complete_iff check_e94d9ca5beb4_12 e
example : tests check_e94d9ca5beb4_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文节选
第二十七条（节选）　管线运营单位应当定期开展管线清理维护，
周期办理
-/
def check_e94d9ca5beb4_27 : Rule := ⟨.period, "管线运营单位", "定期", "开展管线清理维护"⟩
theorem rule_e94d9ca5beb4_27 (e : Evidence) :
    review check_e94d9ca5beb4_27 e = .complete ↔ fulfilled check_e94d9ca5beb4_27 e :=
  complete_iff check_e94d9ca5beb4_27 e
example : tests check_e94d9ca5beb4_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第十九条（节选）　市、县人民政府城乡规划主管部门应当会同有关部门组织制定农房建设导则、编制农房建设通用设计图集，
会同办理
-/
def check_adfa622165bf_19 : Rule := ⟨.joint, "市、县人民政府城乡规划主管部门", "会同有关部门", "组织制定农房建设导则、编制农房建设通用设计图集"⟩
theorem rule_adfa622165bf_19 (e : Evidence) :
    review check_adfa622165bf_19 e = .complete ↔ fulfilled check_adfa622165bf_19 e :=
  complete_iff check_adfa622165bf_19 e
example : tests check_adfa622165bf_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第六十一条（节选）　未经批准实施建筑外观风貌改造的，由市、县人民政府城乡规划主管部门责令停止建设，建设单位或者个人应当及时向城乡规划主管部门申请补办建筑外观风貌改造设计方案审查手续。
及时办理
-/
def check_adfa622165bf_61 : Rule := ⟨.time, "未经批准实施建筑外观风貌改造的，由市、县人民政府城乡规划主管部门责令停止建设，建设单位或者个人", "及时", "向城乡规划主管部门申请补办建筑外观风貌改造设计方案审查手续"⟩
theorem rule_adfa622165bf_61 (e : Evidence) :
    review check_adfa622165bf_61 e = .complete ↔ fulfilled check_adfa622165bf_61 e :=
  complete_iff check_adfa622165bf_61 e
example : tests check_adfa622165bf_61 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第六十六条（节选）　违法建设行为被依法认定后，市、县人民政府城乡规划主管部门和镇、乡人民政府应当及时向社会公布，
及时办理
-/
def check_adfa622165bf_66 : Rule := ⟨.time, "违法建设行为被依法认定后，市、县人民政府城乡规划主管部门和镇、乡人民政府", "及时", "向社会公布"⟩
theorem rule_adfa622165bf_66 (e : Evidence) :
    review check_adfa622165bf_66 e = .complete ↔ fulfilled check_adfa622165bf_66 e :=
  complete_iff check_adfa622165bf_66 e
example : tests check_adfa622165bf_66 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《眉山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04787aa5506e1
原文节选
第三十二条（节选）　水产养殖场应当定期净化养殖水体，
周期办理
-/
def check_5ab7482024a3_32 : Rule := ⟨.period, "水产养殖场", "定期", "净化养殖水体"⟩
theorem rule_5ab7482024a3_32 (e : Evidence) :
    review check_5ab7482024a3_32 e = .complete ↔ fulfilled check_5ab7482024a3_32 e :=
  complete_iff check_5ab7482024a3_32 e
example : tests check_5ab7482024a3_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《眉山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04787aa5506e1
原文节选
第三十六条（节选）　应急响应结束后，市人民政府应当及时组织开展应急预案实施情况的评估，
及时办理
-/
def check_5ab7482024a3_36 : Rule := ⟨.time, "应急响应结束后，市人民政府", "及时", "组织开展应急预案实施情况的评估"⟩
theorem rule_5ab7482024a3_36 (e : Evidence) :
    review check_5ab7482024a3_36 e = .complete ↔ fulfilled check_5ab7482024a3_36 e :=
  complete_iff check_5ab7482024a3_36 e
example : tests check_5ab7482024a3_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文节选
第十五条（节选）　产权单位应当定期组织巡查，
周期办理
-/
def check_97d3876da6a5_15 : Rule := ⟨.period, "产权单位", "定期", "组织巡查"⟩
theorem rule_97d3876da6a5_15 (e : Evidence) :
    review check_97d3876da6a5_15 e = .complete ↔ fulfilled check_97d3876da6a5_15 e :=
  complete_iff check_97d3876da6a5_15 e
example : tests check_97d3876da6a5_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文节选
第十八条（节选）　业主对公示内容有异议的，筹备组应当如实记录并及时答复。
如实提供
-/
def check_f8d46ccd85fa_18 : Rule := ⟨.truthful, "业主对公示内容有异议的，筹备组", "如实", "记录并及时答复"⟩
theorem rule_f8d46ccd85fa_18 (e : Evidence) :
    review check_f8d46ccd85fa_18 e = .complete ↔ fulfilled check_f8d46ccd85fa_18 e :=
  complete_iff check_f8d46ccd85fa_18 e
example : tests check_f8d46ccd85fa_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文节选
第四十四条（节选）　所在地街道办事处（乡、镇人民政府）应当会同相关行政主管部门加强指导监督，
会同办理
-/
def check_f8d46ccd85fa_44 : Rule := ⟨.joint, "所在地街道办事处（乡、镇人民政府）", "会同相关行政主管部门", "加强指导监督"⟩
theorem rule_f8d46ccd85fa_44 (e : Evidence) :
    review check_f8d46ccd85fa_44 e = .complete ↔ fulfilled check_f8d46ccd85fa_44 e :=
  complete_iff check_f8d46ccd85fa_44 e
example : tests check_f8d46ccd85fa_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文节选
第四十五条（节选）　市、区县人民政府市场监督管理主管部门应当及时将存在违规违法情形的物业服务人信息向住房和城乡建设主管部门报告，
及时办理
-/
def check_f8d46ccd85fa_45 : Rule := ⟨.time, "市、区县人民政府市场监督管理主管部门", "及时", "将存在违规违法情形的物业服务人信息向住房和城乡建设主管部门报告"⟩
theorem rule_f8d46ccd85fa_45 (e : Evidence) :
    review check_f8d46ccd85fa_45 e = .complete ↔ fulfilled check_f8d46ccd85fa_45 e :=
  complete_iff check_f8d46ccd85fa_45 e
example : tests check_f8d46ccd85fa_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《眉山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897
原文节选
第五条（节选）　市、区县人民政府环境保护主管部门应当会同有关部门建立集中式饮用水水源地保护联动协调机制，
会同办理
-/
def check_004236776583_5 : Rule := ⟨.joint, "市、区县人民政府环境保护主管部门", "会同有关部门", "建立集中式饮用水水源地保护联动协调机制"⟩
theorem rule_004236776583_5 (e : Evidence) :
    review check_004236776583_5 e = .complete ↔ fulfilled check_004236776583_5 e :=
  complete_iff check_004236776583_5 e
example : tests check_004236776583_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《眉山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897
原文节选
第十条（节选）　市、区县人民政府水行政主管部门应当会同环境保护、国土资源、规划建设等部门提出集中式饮用水水源地、备用水源地、应急水源地选址或者调整方案。
会同办理
-/
def check_004236776583_10 : Rule := ⟨.joint, "市、区县人民政府水行政主管部门", "会同环境保护、国土资源、规划建设等部门", "提出集中式饮用水水源地、备用水源地、应急水源地选址或者调整方案"⟩
theorem rule_004236776583_10 (e : Evidence) :
    review check_004236776583_10 e = .complete ↔ fulfilled check_004236776583_10 e :=
  complete_iff check_004236776583_10 e
example : tests check_004236776583_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《眉山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897
原文节选
第四十二条（节选）　发生或者可能发生水源污染事故时，应当立即启动应急预案，
立即办理
-/
def check_004236776583_42 : Rule := ⟨.time, "发生或者可能发生水源污染事故时，", "立即", "启动应急预案"⟩
theorem rule_004236776583_42 (e : Evidence) :
    review check_004236776583_42 e = .complete ↔ fulfilled check_004236776583_42 e :=
  complete_iff check_004236776583_42 e
example : tests check_004236776583_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

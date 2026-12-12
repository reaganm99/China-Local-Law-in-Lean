import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《苏州国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618cd8f4470312
原文节选
第二十一条（节选）　历史文化街区应当划定核心保护范围和建设控制地带，
同一记录办理事项核对
-/
def check_f0485f73fb01_21 : Rule :=
  ⟨"历史文化街区应当", false, .actDemarcate, "核心保护范围和建设控制地带"⟩
theorem rule_f0485f73fb01_21 (e : Evidence) :
    review check_f0485f73fb01_21 e = .matched ↔ backed check_f0485f73fb01_21 e :=
  matched_iff check_f0485f73fb01_21 e
example : tests check_f0485f73fb01_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《苏州市专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4c1ca0597
原文节选
第十四条（节选）　人事行政主管部门应当建立考核、评估指标，
同一记录办理事项核对
-/
def check_2a212e78adea_14 : Rule :=
  ⟨"人事行政主管部门应当", false, .actBuild, "考核、评估指标"⟩
theorem rule_2a212e78adea_14 (e : Evidence) :
    review check_2a212e78adea_14 e = .matched ↔ backed check_2a212e78adea_14 e :=
  matched_iff check_2a212e78adea_14 e
example : tests check_2a212e78adea_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《苏州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca9e950b17
原文节选
第八条（节选）　学校举办者应当提供符合国家、地方安全标准的校舍、场地及其他教育教学和生活设施、设备。
同一记录办理事项核对
-/
def check_a34320c337fa_8 : Rule :=
  ⟨"学校举办者应当", false, .actSupply, "符合国家、地方安全标准的校舍、场地及其他教育教学和生活设施、设备"⟩
theorem rule_a34320c337fa_8 (e : Evidence) :
    review check_a34320c337fa_8 e = .matched ↔ backed check_a34320c337fa_8 e :=
  matched_iff check_a34320c337fa_8 e
example : tests check_a34320c337fa_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《苏州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca9e950b17
原文节选
第十一条（节选）　学生应当遵守法律、法规和学校的规章制度、纪律，
同一记录办理事项核对
-/
def check_a34320c337fa_11 : Rule :=
  ⟨"学生应当", false, .actObserve, "法律、法规和学校的规章制度、纪律"⟩
theorem rule_a34320c337fa_11 (e : Evidence) :
    review check_a34320c337fa_11 e = .matched ↔ backed check_a34320c337fa_11 e :=
  matched_iff check_a34320c337fa_11 e
example : tests check_a34320c337fa_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文节选
第六十四条（节选）　业主、物业使用人对物业的使用与维护，应当遵守法律、法规、临时管理规约、管理规约的规定及业主大会的决定，
同一记录办理事项核对
-/
def check_fe2ad679a073_64 : Rule :=
  ⟨"业主、物业使用人对物业的使用与维护，应当", false, .actObserve, "法律、法规、临时管理规约、管理规约的规定及业主大会的决定"⟩
theorem rule_fe2ad679a073_64 (e : Evidence) :
    review check_fe2ad679a073_64 e = .matched ↔ backed check_fe2ad679a073_64 e :=
  matched_iff check_fe2ad679a073_64 e
example : tests check_fe2ad679a073_64 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《苏州市古村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d08fed104b
原文节选
第四条（节选）　古村落保护应当遵循整体保护、抢救第一、活态传承、合理利用、政府引导、社会参与的原则。
同一记录办理事项核对
-/
def check_4b4dd3722bfd_4 : Rule :=
  ⟨"古村落保护应当", false, .actFollow, "整体保护、抢救第一、活态传承、合理利用、政府引导、社会参与的原则"⟩
theorem rule_4b4dd3722bfd_4 (e : Evidence) :
    review check_4b4dd3722bfd_4 e = .matched ↔ backed check_4b4dd3722bfd_4 e :=
  matched_iff check_4b4dd3722bfd_4 e
example : tests check_4b4dd3722bfd_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《苏州市太湖生态岛条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c1e73c05e6
原文节选
第三十一条（节选）　根据有关法律、法规规定和省人民政府的决定，金庭镇人民政府可以建立综合执法专业队伍，
同一记录可选事项核对
-/
def check_a43f45a88a07_31 : Rule :=
  ⟨"根据有关法律、法规规定和省人民政府的决定，金庭镇人民政府可以", true, .actBuild, "综合执法专业队伍"⟩
theorem rule_a43f45a88a07_31 (e : Evidence) :
    review check_a43f45a88a07_31 e = .matched ↔ backed check_a43f45a88a07_31 e :=
  matched_iff check_a43f45a88a07_31 e
example : tests check_a43f45a88a07_31 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《苏州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8cb4b09a3
原文节选
第六条（节选）　老年人的子女及其他依法负有赡养、扶养义务的人，应当履行对老年人经济供养、生活照料、健康关心和精神慰藉等义务，
同一记录办理事项核对
-/
def check_1eea07e43284_6 : Rule :=
  ⟨"老年人的子女及其他依法负有赡养、扶养义务的人，应当", false, .actFulfill, "对老年人经济供养、生活照料、健康关心和精神慰藉等义务"⟩
theorem rule_1eea07e43284_6 (e : Evidence) :
    review check_1eea07e43284_6 e = .matched ↔ backed check_1eea07e43284_6 e :=
  matched_iff check_1eea07e43284_6 e
example : tests check_1eea07e43284_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《苏州市旅游条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfc281ab433b
原文节选
第三条（节选）　本市旅游业发展应当遵循社会效益、经济效益、生态效益相统一的原则，
同一记录办理事项核对
-/
def check_9154d71e5356_3 : Rule :=
  ⟨"本市旅游业发展应当", false, .actFollow, "社会效益、经济效益、生态效益相统一的原则"⟩
theorem rule_9154d71e5356_3 (e : Evidence) :
    review check_9154d71e5356_3 e = .matched ↔ backed check_9154d71e5356_3 e :=
  matched_iff check_9154d71e5356_3 e
example : tests check_9154d71e5356_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《苏州市旅游条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfc281ab433b
原文节选
第二十七条（节选）　旅游者在旅游活动中应当遵守社会公共秩序和社会公德，
同一记录办理事项核对
-/
def check_9154d71e5356_27 : Rule :=
  ⟨"旅游者在旅游活动中应当", false, .actObserve, "社会公共秩序和社会公德"⟩
theorem rule_9154d71e5356_27 (e : Evidence) :
    review check_9154d71e5356_27 e = .matched ↔ backed check_9154d71e5356_27 e :=
  matched_iff check_9154d71e5356_27 e
example : tests check_9154d71e5356_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《苏州市智能车联网发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6efdf11a0aef
原文节选
第四条（节选）　智能车联网发展应当遵循市场主导、政府引导，
同一记录办理事项核对
-/
def check_e722230d3549_4 : Rule :=
  ⟨"智能车联网发展应当", false, .actFollow, "市场主导、政府引导"⟩
theorem rule_e722230d3549_4 (e : Evidence) :
    review check_e722230d3549_4 e = .matched ↔ backed check_e722230d3549_4 e :=
  matched_iff check_e722230d3549_4 e
example : tests check_e722230d3549_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《苏州市洞庭山碧螺春茶保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc53b8f163023
原文节选
第二十一条（节选）　吴中区人民政府应当组织编制洞庭山碧螺春茶文化保护名录，
同一记录办理事项核对
-/
def check_00c0b51e63f3_21 : Rule :=
  ⟨"吴中区人民政府应当", false, .actOrganize, "编制洞庭山碧螺春茶文化保护名录"⟩
theorem rule_00c0b51e63f3_21 (e : Evidence) :
    review check_00c0b51e63f3_21 e = .matched ↔ backed check_00c0b51e63f3_21 e :=
  matched_iff check_00c0b51e63f3_21 e
example : tests check_00c0b51e63f3_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《苏州市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5cdcd1ca7
原文节选
第十七条（节选）　市、县级市（区）人民政府应当建立以科技成果创新水平、转化应用绩效、对经济社会发展实际贡献为导向，
同一记录办理事项核对
-/
def check_89dce6e46fe9_17 : Rule :=
  ⟨"市、县级市（区）人民政府应当", false, .actBuild, "以科技成果创新水平、转化应用绩效、对经济社会发展实际贡献为导向"⟩
theorem rule_89dce6e46fe9_17 (e : Evidence) :
    review check_89dce6e46fe9_17 e = .matched ↔ backed check_89dce6e46fe9_17 e :=
  matched_iff check_89dce6e46fe9_17 e
example : tests check_89dce6e46fe9_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《苏州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dcdbde1907
原文节选
第十四条（节选）　轨道交通工程建设项目的勘察、设计、施工、监理等，应当执行相关技术标准和规范，
同一记录办理事项核对
-/
def check_b805f67a0e0e_14 : Rule :=
  ⟨"轨道交通工程建设项目的勘察、设计、施工、监理等，应当", false, .actExecute, "相关技术标准和规范"⟩
theorem rule_b805f67a0e0e_14 (e : Evidence) :
    review check_b805f67a0e0e_14 e = .matched ↔ backed check_b805f67a0e0e_14 e :=
  matched_iff check_b805f67a0e0e_14 e
example : tests check_b805f67a0e0e_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《苏州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018435dcdbde1907
原文节选
第四十九条（节选）　在有轨电车专用车道，应当设置相应的专用车道标志、标线、隔离栏。
同一记录办理事项核对
-/
def check_b805f67a0e0e_49 : Rule :=
  ⟨"在有轨电车专用车道，应当", false, .actSetUp, "相应的专用车道标志、标线、隔离栏"⟩
theorem rule_b805f67a0e0e_49 (e : Evidence) :
    review check_b805f67a0e0e_49 e = .matched ↔ backed check_b805f67a0e0e_49 e :=
  matched_iff check_b805f67a0e0e_49 e
example : tests check_b805f67a0e0e_49 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement

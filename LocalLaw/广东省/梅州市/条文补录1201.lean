import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《梅州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ded504a6697f
原文节选
第十八条（节选）　政务服务机构应当及时核实差评评价，
及时办理
-/
def check_0d0b2a2cfba9_18 : Rule := ⟨.time, "政务服务机构", "及时", "核实差评评价"⟩
theorem rule_0d0b2a2cfba9_18 (e : Evidence) :
    review check_0d0b2a2cfba9_18 e = .complete ↔ fulfilled check_0d0b2a2cfba9_18 e :=
  complete_iff check_0d0b2a2cfba9_18 e
example : tests check_0d0b2a2cfba9_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《梅州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ded504a6697f
原文节选
第二十五条（节选）　市、县级人民政府人力资源社会保障部门应当及时收集、发布人力资源供给与市场需求信息，
及时办理
-/
def check_0d0b2a2cfba9_25 : Rule := ⟨.time, "市、县级人民政府人力资源社会保障部门", "及时", "收集、发布人力资源供给与市场需求信息"⟩
theorem rule_0d0b2a2cfba9_25 (e : Evidence) :
    review check_0d0b2a2cfba9_25 e = .complete ↔ fulfilled check_0d0b2a2cfba9_25 e :=
  complete_iff check_0d0b2a2cfba9_25 e
example : tests check_0d0b2a2cfba9_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《梅州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ded504a6697f
原文节选
第二十六条（节选）　公安机关对干扰经营主体正常生产经营活动，或者侵害生产经营者人身安全、财产安全等违法行为，应当及时依法处置，
及时办理
-/
def check_0d0b2a2cfba9_26 : Rule := ⟨.time, "公安机关对干扰经营主体正常生产经营活动，或者侵害生产经营者人身安全、财产安全等违法行为，", "及时", "依法处置"⟩
theorem rule_0d0b2a2cfba9_26 (e : Evidence) :
    review check_0d0b2a2cfba9_26 e = .complete ↔ fulfilled check_0d0b2a2cfba9_26 e :=
  complete_iff check_0d0b2a2cfba9_26 e
example : tests check_0d0b2a2cfba9_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《梅州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194ded504a6697f
原文节选
第三十一条（节选）　市、县级人民政府应当每年向同级人民代表大会常务委员会报告优化营商环境工作。
逐年办理
-/
def check_0d0b2a2cfba9_31 : Rule := ⟨.period, "市、县级人民政府", "每年", "向同级人民代表大会常务委员会报告优化营商环境工作"⟩
theorem rule_0d0b2a2cfba9_31 (e : Evidence) :
    review check_0d0b2a2cfba9_31 e = .complete ↔ fulfilled check_0d0b2a2cfba9_31 e :=
  complete_iff check_0d0b2a2cfba9_31 e
example : tests check_0d0b2a2cfba9_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《梅州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f
原文节选
第二十五条（节选）　对残缺破损、污渍明显或者图案、文字、灯光显示不全影响市容的，设置人应当及时维修、更新或者清洗。
及时办理
-/
def check_e4f9fb83b21e_25 : Rule := ⟨.time, "对残缺破损、污渍明显或者图案、文字、灯光显示不全影响市容的，设置人", "及时", "维修、更新或者清洗"⟩
theorem rule_e4f9fb83b21e_25 (e : Evidence) :
    review check_e4f9fb83b21e_25 e = .complete ↔ fulfilled check_e4f9fb83b21e_25 e :=
  complete_iff check_e4f9fb83b21e_25 e
example : tests check_e4f9fb83b21e_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《梅州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dcad152025b4f
原文节选
第四十条（节选）　负责河道段面以及相关河涌保洁的管理单位，应当及时清理水面垃圾、废弃漂浮物、障碍物、病死动物和水生有害植物等，
及时办理
-/
def check_e4f9fb83b21e_40 : Rule := ⟨.time, "负责河道段面以及相关河涌保洁的管理单位，", "及时", "清理水面垃圾、废弃漂浮物、障碍物、病死动物和水生有害植物等"⟩
theorem rule_e4f9fb83b21e_40 (e : Evidence) :
    review check_e4f9fb83b21e_40 e = .complete ↔ fulfilled check_e4f9fb83b21e_40 e :=
  complete_iff check_e4f9fb83b21e_40 e
example : tests check_e4f9fb83b21e_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《梅州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01843655b7f92ab3
原文节选
第七条（节选）　市、县级精神文明建设委员会及其办事机构，人民政府及其有关部门应当按照国家和省有关规定建立健全表彰奖励、帮扶礼遇等机制，
依指定依据办理
-/
def check_33f646c2e048_7 : Rule := ⟨.basis, "市、县级精神文明建设委员会及其办事机构，人民政府及其有关部门", "按照国家和省有关规定", "建立健全表彰奖励、帮扶礼遇等机制"⟩
theorem rule_33f646c2e048_7 (e : Evidence) :
    review check_33f646c2e048_7 e = .complete ↔ fulfilled check_33f646c2e048_7 e :=
  complete_iff check_33f646c2e048_7 e
example : tests check_33f646c2e048_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《梅州市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a76676ed0004d
原文节选
第十七条（节选）　县（市、区）有关部门以及镇人民政府、街道办事处应当定期组织对地质灾害隐患点、削坡建房风险点、水工程、道路桥梁、电力和通信设备设施、物资储备场所、人员密集场所等进行常态化检查，
周期办理
-/
def check_4ea2c4fcaf04_17 : Rule := ⟨.period, "县（市、区）有关部门以及镇人民政府、街道办事处", "定期", "组织对地质灾害隐患点、削坡建房风险点、水工程、道路桥梁、电力和通信设备设施、物资储备场所、人员密集场所等进行常态化检查"⟩
theorem rule_4ea2c4fcaf04_17 (e : Evidence) :
    review check_4ea2c4fcaf04_17 e = .complete ↔ fulfilled check_4ea2c4fcaf04_17 e :=
  complete_iff check_4ea2c4fcaf04_17 e
example : tests check_4ea2c4fcaf04_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《梅州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bb71bc5ab0d75
原文节选
第二十八条（节选）　接受投诉或者举报的部门应当及时调查处理，
及时办理
-/
def check_28e0f18d3994_28 : Rule := ⟨.time, "接受投诉或者举报的部门", "及时", "调查处理"⟩
theorem rule_28e0f18d3994_28 (e : Evidence) :
    review check_28e0f18d3994_28 e = .complete ↔ fulfilled check_28e0f18d3994_28 e :=
  complete_iff check_28e0f18d3994_28 e
example : tests check_28e0f18d3994_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《梅州市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017692dca32414ef
原文节选
第三十条（节选）　市、县级人民政府文化、退役军人事务主管部门和党史研究机构应当及时收集和保存红色资源相关事件亲历者、幸存者、见证者的采访和口述资料，
及时办理
-/
def check_dc5c40e35aa3_30 : Rule := ⟨.time, "市、县级人民政府文化、退役军人事务主管部门和党史研究机构", "及时", "收集和保存红色资源相关事件亲历者、幸存者、见证者的采访和口述资料"⟩
theorem rule_dc5c40e35aa3_30 (e : Evidence) :
    review check_dc5c40e35aa3_30 e = .complete ↔ fulfilled check_dc5c40e35aa3_30 e :=
  complete_iff check_dc5c40e35aa3_30 e
example : tests check_dc5c40e35aa3_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《梅州市红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017692dca32414ef
原文节选
第三十二条（节选）　具备开放条件的红色资源，应当免费向公众开放，
免费办理
-/
def check_dc5c40e35aa3_32 : Rule := ⟨.free, "具备开放条件的红色资源，", "免费", "向公众开放"⟩
theorem rule_dc5c40e35aa3_32 (e : Evidence) :
    review check_dc5c40e35aa3_32 e = .complete ↔ fulfilled check_dc5c40e35aa3_32 e :=
  complete_iff check_dc5c40e35aa3_32 e
example : tests check_dc5c40e35aa3_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

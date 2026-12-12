import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《广元市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf261bb7f52
原文节选
第五十一条（节选）　地方性法规批准后应当及时在广元市人民代表大会常务委员会公报、广元日报和广元人大网上刊载。
及时办理
-/
def check_b6c931c2d55c_51 : Rule := ⟨.time, "地方性法规批准后", "及时", "在广元市人民代表大会常务委员会公报、广元日报和广元人大网上刊载"⟩
theorem rule_b6c931c2d55c_51 (e : Evidence) :
    review check_b6c931c2d55c_51 e = .complete ↔ fulfilled check_b6c931c2d55c_51 e :=
  complete_iff check_b6c931c2d55c_51 e
example : tests check_b6c931c2d55c_51 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广元市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c0010d457cc4
原文节选
第三十五条（节选）　市、县（区）人民政府及其有关部门制定与市场主体生产经营活动密切相关的行政规范性文件，应当按照国家规定进行公平竞争审查，
依指定依据办理
-/
def check_d8e580e6f49d_35 : Rule := ⟨.basis, "市、县（区）人民政府及其有关部门制定与市场主体生产经营活动密切相关的行政规范性文件，", "按照国家规定", "进行公平竞争审查"⟩
theorem rule_d8e580e6f49d_35 (e : Evidence) :
    review check_d8e580e6f49d_35 e = .complete ↔ fulfilled check_d8e580e6f49d_35 e :=
  complete_iff check_d8e580e6f49d_35 e
example : tests check_d8e580e6f49d_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广元市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b320e5de1974
原文节选
第九条（节选）　市、县人民政府住房城乡建设主管部门应当会同自然资源主管部门编制城市绿地系统规划，
会同办理
-/
def check_861956b7227f_9 : Rule := ⟨.joint, "市、县人民政府住房城乡建设主管部门", "会同自然资源主管部门", "编制城市绿地系统规划"⟩
theorem rule_861956b7227f_9 (e : Evidence) :
    review check_861956b7227f_9 e = .complete ↔ fulfilled check_861956b7227f_9 e :=
  complete_iff check_861956b7227f_9 e
example : tests check_861956b7227f_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广元市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b320e5de1974
原文节选
第十条（节选）　因城市建设确需调整的，自然资源主管部门应当会同住房城乡建设主管部门组织论证，
会同办理
-/
def check_861956b7227f_10 : Rule := ⟨.joint, "因城市建设确需调整的，自然资源主管部门", "会同住房城乡建设主管部门", "组织论证"⟩
theorem rule_861956b7227f_10 (e : Evidence) :
    review check_861956b7227f_10 e = .complete ↔ fulfilled check_861956b7227f_10 e :=
  complete_iff check_861956b7227f_10 e
example : tests check_861956b7227f_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广元市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b320e5de1974
原文节选
第二十五条（节选）　改变城市绿地系统规划用地性质造成绿化规划用地面积减少的，自然资源主管部门应当会同住房城乡建设主管部门按照总量不减、布局均衡的原则，
会同办理
-/
def check_861956b7227f_25 : Rule := ⟨.joint, "改变城市绿地系统规划用地性质造成绿化规划用地面积减少的，自然资源主管部门", "会同住房城乡建设主管部门", "按照总量不减、布局均衡的原则"⟩
theorem rule_861956b7227f_25 (e : Evidence) :
    review check_861956b7227f_25 e = .complete ↔ fulfilled check_861956b7227f_25 e :=
  complete_iff check_861956b7227f_25 e
example : tests check_861956b7227f_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广元市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427205ce606f
原文节选
第二十五条（节选）　市、县（区）精神文明建设指导机构应当定期对文明行为促进工作现状进行评估，
周期办理
-/
def check_b4f5e94db980_25 : Rule := ⟨.period, "市、县（区）精神文明建设指导机构", "定期", "对文明行为促进工作现状进行评估"⟩
theorem rule_b4f5e94db980_25 (e : Evidence) :
    review check_b4f5e94db980_25 e = .complete ↔ fulfilled check_b4f5e94db980_25 e :=
  complete_iff check_b4f5e94db980_25 e
example : tests check_b4f5e94db980_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广元市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0427205ce606f
原文节选
第二十七条（节选）　市、县（区）人民政府及有关部门、精神文明建设指导机构的办事机构应当按照有关规定组织开展文明城市、文明村镇、文明单位、文明家庭、文明校园等群众性精神文明创建活动。
依指定依据办理
-/
def check_b4f5e94db980_27 : Rule := ⟨.basis, "市、县（区）人民政府及有关部门、精神文明建设指导机构的办事机构", "按照有关规定", "组织开展文明城市、文明村镇、文明单位、文明家庭、文明校园等群众性精神文明创建活动"⟩
theorem rule_b4f5e94db980_27 (e : Evidence) :
    review check_b4f5e94db980_27 e = .complete ↔ fulfilled check_b4f5e94db980_27 e :=
  complete_iff check_b4f5e94db980_27 e
example : tests check_b4f5e94db980_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广元市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018ba77c766f0b1f
原文节选
第九条（节选）　市、县（区）人民政府住房城乡建设主管部门应当会同自然资源、城管执法、水利等主管部门编制海绵城市建设专项规划，
会同办理
-/
def check_f0810309e45a_9 : Rule := ⟨.joint, "市、县（区）人民政府住房城乡建设主管部门", "会同自然资源、城管执法、水利等主管部门", "编制海绵城市建设专项规划"⟩
theorem rule_f0810309e45a_9 (e : Evidence) :
    review check_f0810309e45a_9 e = .complete ↔ fulfilled check_f0810309e45a_9 e :=
  complete_iff check_f0810309e45a_9 e
example : tests check_f0810309e45a_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广元市白龙湖亭子湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427203e753e3
原文节选
第二十九条（节选）　工程竣工后，应当及时清理施工现场，
及时办理
-/
def check_4ee2f5f66ba0_29 : Rule := ⟨.time, "工程竣工后，", "及时", "清理施工现场"⟩
theorem rule_4ee2f5f66ba0_29 (e : Evidence) :
    review check_4ee2f5f66ba0_29 e = .complete ↔ fulfilled check_4ee2f5f66ba0_29 e :=
  complete_iff check_4ee2f5f66ba0_29 e
example : tests check_4ee2f5f66ba0_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广元市红色革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769287848f211e
原文节选
第十一条（节选）　市、县区人民政府文物主管部门应当定期开展红色革命遗址遗迹普查和专项调查。
周期办理
-/
def check_51abef99a56e_11 : Rule := ⟨.period, "市、县区人民政府文物主管部门", "定期", "开展红色革命遗址遗迹普查和专项调查"⟩
theorem rule_51abef99a56e_11 (e : Evidence) :
    review check_51abef99a56e_11 e = .complete ↔ fulfilled check_51abef99a56e_11 e :=
  complete_iff check_51abef99a56e_11 e
example : tests check_51abef99a56e_11 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广元市红色革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769287848f211e
原文节选
第二十六条（节选）　保护工程的建设设计方案和施工图，相关主管部门在批准前应当书面征求文物主管部门意见。
书面方式
-/
def check_51abef99a56e_26 : Rule := ⟨.written, "保护工程的建设设计方案和施工图，相关主管部门在批准前", "书面", "征求文物主管部门意见"⟩
theorem rule_51abef99a56e_26 (e : Evidence) :
    review check_51abef99a56e_26 e = .complete ↔ fulfilled check_51abef99a56e_26 e :=
  complete_iff check_51abef99a56e_26 e
example : tests check_51abef99a56e_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广元市红色革命遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769287848f211e
原文节选
第三十一条（节选）　具备开放条件的国有红色革命遗址遗迹，应当免费向公众开放。
免费办理
-/
def check_51abef99a56e_31 : Rule := ⟨.free, "具备开放条件的国有红色革命遗址遗迹，", "免费", "向公众开放"⟩
theorem rule_51abef99a56e_31 (e : Evidence) :
    review check_51abef99a56e_31 e = .complete ↔ fulfilled check_51abef99a56e_31 e :=
  complete_iff check_51abef99a56e_31 e
example : tests check_51abef99a56e_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广元市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e6aa760650e
原文节选
第七条（节选）　饮用水水源保护区内的各级河（湖）长，应当按照有关规定组织领导饮用水水源地保护、水域岸线管理、水污染防治、水环境管理和水生态修复等工作。
依指定依据办理
-/
def check_8c227f46cd81_7 : Rule := ⟨.basis, "饮用水水源保护区内的各级河（湖）长，", "按照有关规定", "组织领导饮用水水源地保护、水域岸线管理、水污染防治、水环境管理和水生态修复等工作"⟩
theorem rule_8c227f46cd81_7 (e : Evidence) :
    review check_8c227f46cd81_7 e = .complete ↔ fulfilled check_8c227f46cd81_7 e :=
  complete_iff check_8c227f46cd81_7 e
example : tests check_8c227f46cd81_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《广元市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e6aa760650e
原文节选
第三十八条（节选）　发生或者可能发生水源污染事故时，应当立即启动应急预案，
立即办理
-/
def check_8c227f46cd81_38 : Rule := ⟨.time, "发生或者可能发生水源污染事故时，", "立即", "启动应急预案"⟩
theorem rule_8c227f46cd81_38 (e : Evidence) :
    review check_8c227f46cd81_38 e = .complete ↔ fulfilled check_8c227f46cd81_38 e :=
  complete_iff check_8c227f46cd81_38 e
example : tests check_8c227f46cd81_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.EventWindows

/- 核对原文指定事件和办理记录的先后关系。外部须核对上下文、适用主体、例外及同一时间轴。
“前”“后”按已能分辨严格先后的事件点处理，期间采用确认在内的首尾点。
只检查所取记录是否位于该阶段，不判断其他时点是否允许、是否到期或是否合法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.EventWindows

/- 《北京市人大常委会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ee9db53967cc8
原文节选
第五条（节选）　常委会组成人员在常委会会议举行前，要阅读预先送达的会议文件和有关资料，积极参加有关的调查、视察，做好审议准备。
指定事件之前的办理记录
-/
def check_bca6aa589918_5 : Rule :=
  ⟨"常委会组成人员在常委会会议举行", "要阅读预先送达的会议文件和有关资料，积极参加有关的调查、视察，做好审议准备", .before⟩
theorem rule_bca6aa589918_5 (e : Evidence) :
    recordedInPhase check_bca6aa589918_5 e = true ↔ e.sameCase = true ∧
    e.context check_bca6aa589918_5.anchor = .yes ∧ e.occurrence check_bca6aa589918_5.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_bca6aa589918_5.mode e = true :=
  timing_iff check_bca6aa589918_5 e
example : tests check_bca6aa589918_5 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《北京市人民代表大会代表视察办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f008e2d30
原文节选
第五条（节选）　代表小组组长就视察的内容和时间征求代表意见后，同所在区、县人大常委会研究安排。
指定事件之后的办理记录
-/
def check_18a44c7ae0a5_5 : Rule :=
  ⟨"代表小组组长就视察的内容和时间征求代表意见", "同所在区、县人大常委会研究安排", .after⟩
theorem rule_18a44c7ae0a5_5 (e : Evidence) :
    recordedInPhase check_18a44c7ae0a5_5 e = true ↔ e.sameCase = true ∧
    e.context check_18a44c7ae0a5_5.anchor = .yes ∧ e.occurrence check_18a44c7ae0a5_5.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_18a44c7ae0a5_5.mode e = true :=
  timing_iff check_18a44c7ae0a5_5 e
example : tests check_18a44c7ae0a5_5 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第二十三条（节选）　财政经济工作机构（预算工作委员会）收到市财政部门提供的市级预算草案初步方案后，对预算编制的重点内容和相关情况进行研究，提出分析报告，供财政经济委员会初步审查时参考。
指定事件之后的办理记录
-/
def check_c1a93b6a9d2c_23 : Rule :=
  ⟨"财政经济工作机构（预算工作委员会）收到市财政部门提供的市级预算草案初步方案", "对预算编制的重点内容和相关情况进行研究，提出分析报告，供财政经济委员会初步审查时参考", .after⟩
theorem rule_c1a93b6a9d2c_23 (e : Evidence) :
    recordedInPhase check_c1a93b6a9d2c_23 e = true ↔ e.sameCase = true ∧
    e.context check_c1a93b6a9d2c_23.anchor = .yes ∧ e.occurrence check_c1a93b6a9d2c_23.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_c1a93b6a9d2c_23.mode e = true :=
  timing_iff check_c1a93b6a9d2c_23 e
example : tests check_c1a93b6a9d2c_23 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《北京市人民代表大会常务委员会财政经济工作监督办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056eea2e53688
原文节选
第六十八条（节选）　常务委员会听取和审议政府债务管理情况报告前，组织开展调查研究，形成政府债务管理情况监督调研报告。
指定事件之前的办理记录
-/
def check_c1a93b6a9d2c_68 : Rule :=
  ⟨"常务委员会听取和审议政府债务管理情况报告", "组织开展调查研究，形成政府债务管理情况监督调研报告", .before⟩
theorem rule_c1a93b6a9d2c_68 (e : Evidence) :
    recordedInPhase check_c1a93b6a9d2c_68 e = true ↔ e.sameCase = true ∧
    e.context check_c1a93b6a9d2c_68.anchor = .yes ∧ e.occurrence check_c1a93b6a9d2c_68.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_c1a93b6a9d2c_68.mode e = true :=
  timing_iff check_c1a93b6a9d2c_68 e
example : tests check_c1a93b6a9d2c_68 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第四十三条（节选）　主席团将依法提出的全部候选人名单提交代表酝酿、讨论后，进行选举或者经预选确定正式候选人名单后进行选举。
指定事件之后的办理记录
-/
def check_0c0e9e376f6f_43 : Rule :=
  ⟨"主席团将依法提出的全部候选人名单提交代表酝酿、讨论", "进行选举或者经预选确定正式候选人名单后进行选举", .after⟩
theorem rule_0c0e9e376f6f_43 (e : Evidence) :
    recordedInPhase check_0c0e9e376f6f_43 e = true ↔ e.sameCase = true ∧
    e.context check_0c0e9e376f6f_43.anchor = .yes ∧ e.occurrence check_0c0e9e376f6f_43.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_0c0e9e376f6f_43.mode e = true :=
  timing_iff check_0c0e9e376f6f_43 e
example : tests check_0c0e9e376f6f_43 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《北京市可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965610cc093f7d
原文节选
第十条（节选）　市发展改革部门应当会同规划和自然资源、生态环境、住房城乡建设、城市管理、气象等部门和区人民政府，依据国家可再生能源开发利用规划和本市可再生能源开发利用中长期目标，综合考虑资源禀赋、供给能力、消费需求、开发利用经济性等因素，编制本市可再生能源开发利用规划，经市人民政府批准后，按照国家有关规定备案并组织实施。
指定事件之后的办理记录
-/
def check_b70f2588d1a3_10 : Rule :=
  ⟨"市发展改革部门应当会同规划和自然资源、生态环境、住房城乡建设、城市管理、气象等部门和区人民政府，依据国家可再生能源开发利用规划和本市可再生能源开发利用中长期目标，综合考虑资源禀赋、供给能力、消费需求、开发利用经济性等因素，编制本市可再生能源开发利用规划，经市人民政府批准", "按照国家有关规定备案并组织实施", .after⟩
theorem rule_b70f2588d1a3_10 (e : Evidence) :
    recordedInPhase check_b70f2588d1a3_10 e = true ↔ e.sameCase = true ∧
    e.context check_b70f2588d1a3_10.anchor = .yes ∧ e.occurrence check_b70f2588d1a3_10.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_b70f2588d1a3_10.mode e = true :=
  timing_iff check_b70f2588d1a3_10 e
example : tests check_b70f2588d1a3_10 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第十四条（节选）　应当报废的机动车，其所有人在办理新购机动车注册登记前，必须先行办理报废机动车的注销登记手续。
指定事件之前的办理记录
-/
def check_b63be49b9f98_14 : Rule :=
  ⟨"应当报废的机动车，其所有人在办理新购机动车注册登记", "必须先行办理报废机动车的注销登记手续", .before⟩
theorem rule_b63be49b9f98_14 (e : Evidence) :
    recordedInPhase check_b63be49b9f98_14 e = true ↔ e.sameCase = true ∧
    e.context check_b63be49b9f98_14.anchor = .yes ∧ e.occurrence check_b63be49b9f98_14.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_b63be49b9f98_14.mode e = true :=
  timing_iff check_b63be49b9f98_14 e
example : tests check_b63be49b9f98_14 =
    [true, false, false, false, false, false, true, false, false, false, false] := by rfl

/- 《北京市建设工程质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafb053bde
原文节选
第五十六条（节选）　建设工程交付使用后，所有权人对建设工程使用安全负责。
指定事件之后的办理记录
-/
def check_635dcb8af2d1_56 : Rule :=
  ⟨"建设工程交付使用", "所有权人对建设工程使用安全负责", .after⟩
theorem rule_635dcb8af2d1_56 (e : Evidence) :
    recordedInPhase check_635dcb8af2d1_56 e = true ↔ e.sameCase = true ∧
    e.context check_635dcb8af2d1_56.anchor = .yes ∧ e.occurrence check_635dcb8af2d1_56.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_635dcb8af2d1_56.mode e = true :=
  timing_iff check_635dcb8af2d1_56 e
example : tests check_635dcb8af2d1_56 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

/- 《北京市献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dbbd1aa8b1a74
原文节选
第十九条（节选）　献血工作机构在征得献血者和团体献血单位同意后，向社会公布献血光荣榜，公示献血信息。
指定事件之后的办理记录
-/
def check_04091771d681_19 : Rule :=
  ⟨"献血工作机构在征得献血者和团体献血单位同意", "向社会公布献血光荣榜，公示献血信息", .after⟩
theorem rule_04091771d681_19 (e : Evidence) :
    recordedInPhase check_04091771d681_19 e = true ↔ e.sameCase = true ∧
    e.context check_04091771d681_19.anchor = .yes ∧ e.occurrence check_04091771d681_19.action = .yes ∧
    e.timeline = .yes ∧ e.first ≤ e.last ∧ inPhase check_04091771d681_19.mode e = true :=
  timing_iff check_04091771d681_19 e
example : tests check_04091771d681_19 =
    [true, false, false, false, false, false, false, false, false, false, true] := by rfl

end LocalLaw.Supplement

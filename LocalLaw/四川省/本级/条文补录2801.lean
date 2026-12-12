import LocalLaw.Participation

/- 依次保留义务词前文、职责类别、动作词和任务。主体、时点、条件、例外和其余分句另核。
核实是否针对所引事项以及是否按原文角色行动。支持、鼓励与指导不要求第三人的目标已经实现。
加强、改进另核相对原状的变化。派员另核指派的任务。复合用语先核第一项再核第二项，
如“组织开展”分核组织和开展，“听取和审议”分核听取和审议。其他动作词均按原文整体核实。
只核对所引片段，不判断法律效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Participation

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第四十四条（节选）　自贸试验区应当加强知识产权保护，
加强工作力度核对
-/
def check_ad3144615eaa_44 : Rule := ⟨"自贸试验区", .strengthen, "加强", "知识产权保护"⟩
theorem rule_ad3144615eaa_44 (e : Evidence) :
    review check_ad3144615eaa_44 e = .met ↔ fulfilled check_ad3144615eaa_44 e :=
  met_iff check_ad3144615eaa_44 e
example : tests check_ad3144615eaa_44 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第四十七条（节选）　自贸试验区应当支持仲裁服务业发展。
支持职责核对
-/
def check_ad3144615eaa_47 : Rule := ⟨"自贸试验区", .assistance, "支持", "仲裁服务业发展"⟩
theorem rule_ad3144615eaa_47 (e : Evidence) :
    review check_ad3144615eaa_47 e = .met ↔ fulfilled check_ad3144615eaa_47 e :=
  met_iff check_ad3144615eaa_47 e
example : tests check_ad3144615eaa_47 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第四十九条（节选）　自贸试验区应当加强社会信用体系建设，
加强工作力度核对
-/
def check_ad3144615eaa_49 : Rule := ⟨"自贸试验区", .strengthen, "加强", "社会信用体系建设"⟩
theorem rule_ad3144615eaa_49 (e : Evidence) :
    review check_ad3144615eaa_49 e = .met ↔ fulfilled check_ad3144615eaa_49 e :=
  met_iff check_ad3144615eaa_49 e
example : tests check_ad3144615eaa_49 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川天府新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7ce205747b
原文节选
第十八条（节选）　省人民政府、成都市人民政府应当支持天府新区以成渝（兴隆湖）综合性科学中心、西部（成都）科学城为核心承载，
支持职责核对
-/
def check_58ca21d3338a_18 : Rule := ⟨"省人民政府、成都市人民政府", .assistance, "支持", "天府新区以成渝（兴隆湖）综合性科学中心、西部（成都）科学城为核心承载"⟩
theorem rule_58ca21d3338a_18 (e : Evidence) :
    review check_58ca21d3338a_18 e = .met ↔ fulfilled check_58ca21d3338a_18 e :=
  met_iff check_58ca21d3338a_18 e
example : tests check_58ca21d3338a_18 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川天府新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7ce205747b
原文节选
第二十一条（节选）　天府新区应当加强知识产权保护，
加强工作力度核对
-/
def check_58ca21d3338a_21 : Rule := ⟨"天府新区", .strengthen, "加强", "知识产权保护"⟩
theorem rule_58ca21d3338a_21 (e : Evidence) :
    review check_58ca21d3338a_21 e = .met ↔ fulfilled check_58ca21d3338a_21 e :=
  met_iff check_58ca21d3338a_21 e
example : tests check_58ca21d3338a_21 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川天府新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7ce205747b
原文节选
第二十二条（节选）　省人民政府、成都市人民政府、眉山市人民政府应当加大对天府新区科技创新的财政支持力度，
加强工作力度核对
-/
def check_58ca21d3338a_22 : Rule := ⟨"省人民政府、成都市人民政府、眉山市人民政府", .strengthen, "加大", "对天府新区科技创新的财政支持力度"⟩
theorem rule_58ca21d3338a_22 (e : Evidence) :
    review check_58ca21d3338a_22 e = .met ↔ fulfilled check_58ca21d3338a_22 e :=
  met_iff check_58ca21d3338a_22 e
example : tests check_58ca21d3338a_22 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川天府新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7ce205747b
原文节选
第二十五条（节选）　省人民政府、成都市人民政府、眉山市人民政府及其有关部门应当支持省级、市级重大产业项目优先在天府新区布局，
支持职责核对
-/
def check_58ca21d3338a_25 : Rule := ⟨"省人民政府、成都市人民政府、眉山市人民政府及其有关部门", .assistance, "支持", "省级、市级重大产业项目优先在天府新区布局"⟩
theorem rule_58ca21d3338a_25 (e : Evidence) :
    review check_58ca21d3338a_25 e = .met ↔ fulfilled check_58ca21d3338a_25 e :=
  met_iff check_58ca21d3338a_25 e
example : tests check_58ca21d3338a_25 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川天府新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7ce205747b
原文节选
第三十一条（节选）　省人民政府、成都市人民政府及其有关部门应当支持天府新区探索便利化通关、资金跨境流动，
支持职责核对
-/
def check_58ca21d3338a_31 : Rule := ⟨"省人民政府、成都市人民政府及其有关部门", .assistance, "支持", "天府新区探索便利化通关、资金跨境流动"⟩
theorem rule_58ca21d3338a_31 (e : Evidence) :
    review check_58ca21d3338a_31 e = .met ↔ fulfilled check_58ca21d3338a_31 e :=
  met_iff check_58ca21d3338a_31 e
example : tests check_58ca21d3338a_31 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川天府新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7ce205747b
原文节选
第三十三条（节选）　天府新区应当推进国际友好城市、国际（地区）合作园区、国际化社区等开放合作平台建设，
推进职责核对
-/
def check_58ca21d3338a_33 : Rule := ⟨"天府新区", .promotion, "推进", "国际友好城市、国际（地区）合作园区、国际化社区等开放合作平台建设"⟩
theorem rule_58ca21d3338a_33 (e : Evidence) :
    review check_58ca21d3338a_33 e = .met ↔ fulfilled check_58ca21d3338a_33 e :=
  met_iff check_58ca21d3338a_33 e
example : tests check_58ca21d3338a_33 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国中小企业促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c84c831859ed
原文节选
第二十八条（节选）　县级以上地方各级人民政府发展改革、经济和信息化、科技、财政、人力资源社会保障、农业农村、乡村振兴等部门应当支持建设和创办小型微型企业创业创新基地、孵化基地、众创空间等创业载体，
支持职责核对
-/
def check_34ba5e16deec_28 : Rule := ⟨"县级以上地方各级人民政府发展改革、经济和信息化、科技、财政、人力资源社会保障、农业农村、乡村振兴等部门", .assistance, "支持", "建设和创办小型微型企业创业创新基地、孵化基地、众创空间等创业载体"⟩
theorem rule_34ba5e16deec_28 (e : Evidence) :
    review check_34ba5e16deec_28 e = .met ↔ fulfilled check_34ba5e16deec_28 e :=
  met_iff check_34ba5e16deec_28 e
example : tests check_34ba5e16deec_28 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国中小企业促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c84c831859ed
原文节选
第四十三条（节选）　县级以上地方各级人民政府应当推进中小企业公共服务体系建设，
推进职责核对
-/
def check_34ba5e16deec_43 : Rule := ⟨"县级以上地方各级人民政府", .promotion, "推进", "中小企业公共服务体系建设"⟩
theorem rule_34ba5e16deec_43 (e : Evidence) :
    review check_34ba5e16deec_43 e = .met ↔ fulfilled check_34ba5e16deec_43 e :=
  met_iff check_34ba5e16deec_43 e
example : tests check_34ba5e16deec_43 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国台湾同胞投资保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837c7dbecf5641
原文节选
第十五条（节选）　有关部门在拟订征收补偿方案时应当征求台湾同胞投资者的意见。
征求职责核对
-/
def check_831bb188b522_15 : Rule := ⟨"有关部门在拟订征收补偿方案时", .procedure, "征求", "台湾同胞投资者的意见"⟩
theorem rule_831bb188b522_15 (e : Evidence) :
    review check_831bb188b522_15 e = .met ↔ fulfilled check_831bb188b522_15 e :=
  met_iff check_831bb188b522_15 e
example : tests check_831bb188b522_15 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文节选
第三十八条（节选）　企业、事业单位、社会组织研究经营管理和发展的重大问题应当听取工会的意见；
听取职责核对
-/
def check_77dc3832dd4d_38 : Rule := ⟨"企业、事业单位、社会组织研究经营管理和发展的重大问题", .procedure, "听取", "工会的意见"⟩
theorem rule_77dc3832dd4d_38 (e : Evidence) :
    review check_77dc3832dd4d_38 e = .met ↔ fulfilled check_77dc3832dd4d_38 e :=
  met_iff check_77dc3832dd4d_38 e
example : tests check_77dc3832dd4d_38 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国文物保护法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656af59e8207e9
原文节选
第十九条（节选）　当地文物行政主管部门应当组织对其进行测绘、登记、拍摄，
组织职责核对
-/
def check_3c5f79f45f1b_19 : Rule := ⟨"当地文物行政主管部门", .coordination, "组织", "对其进行测绘、登记、拍摄"⟩
theorem rule_3c5f79f45f1b_19 (e : Evidence) :
    review check_3c5f79f45f1b_19 e = .met ↔ fulfilled check_3c5f79f45f1b_19 e :=
  met_iff check_3c5f79f45f1b_19 e
example : tests check_3c5f79f45f1b_19 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国残疾人保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288246533b58
原文节选
第四条（节选）　广播、电视、报刊、网络等大众传播媒体应当加强宣传残疾人保障的法律、法规，
加强工作力度核对
-/
def check_37f5db8a9828_4 : Rule := ⟨"广播、电视、报刊、网络等大众传播媒体", .strengthen, "加强", "宣传残疾人保障的法律、法规"⟩
theorem rule_37f5db8a9828_4 (e : Evidence) :
    review check_37f5db8a9828_4 e = .met ↔ fulfilled check_37f5db8a9828_4 e :=
  met_iff check_37f5db8a9828_4 e
example : tests check_37f5db8a9828_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省《中华人民共和国水土保持法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e92251dc7
原文节选
第十三条（节选）　规划审批机关在规划审批前应当征求本级人民政府水行政主管部门的意见。
征求职责核对
-/
def check_6442fbee8fb4_13 : Rule := ⟨"规划审批机关在规划审批前", .procedure, "征求", "本级人民政府水行政主管部门的意见"⟩
theorem rule_6442fbee8fb4_13 (e : Evidence) :
    review check_6442fbee8fb4_13 e = .met ↔ fulfilled check_6442fbee8fb4_13 e :=
  met_iff check_6442fbee8fb4_13 e
example : tests check_6442fbee8fb4_13 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8ef0a3f51d49
原文节选
第五十六条（节选）　县级以上地方人民政府及其有关部门应当推进户籍制度改革，
推进职责核对
-/
def check_4f55605d201f_56 : Rule := ⟨"县级以上地方人民政府及其有关部门", .promotion, "推进", "户籍制度改革"⟩
theorem rule_4f55605d201f_56 (e : Evidence) :
    review check_4f55605d201f_56 e = .met ↔ fulfilled check_4f55605d201f_56 e :=
  met_iff check_4f55605d201f_56 e
example : tests check_4f55605d201f_56 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8ef0a3f51d49
原文节选
第六十九条（节选）　广播、电视、报刊、网络等新闻媒体等应当加强对乡村振兴的舆论宣传和监督。
加强工作力度核对
-/
def check_4f55605d201f_69 : Rule := ⟨"广播、电视、报刊、网络等新闻媒体等", .strengthen, "加强", "对乡村振兴的舆论宣传和监督"⟩
theorem rule_4f55605d201f_69 (e : Evidence) :
    review check_4f55605d201f_69 e = .met ↔ fulfilled check_4f55605d201f_69 e :=
  met_iff check_4f55605d201f_69 e
example : tests check_4f55605d201f_69 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7533746815cf
原文节选
第六条（节选）　承接行政处罚权的乡镇人民政府、街道办事处应当加强执法能力建设，
加强工作力度核对
-/
def check_97e1d47f77c0_6 : Rule := ⟨"承接行政处罚权的乡镇人民政府、街道办事处", .strengthen, "加强", "执法能力建设"⟩
theorem rule_97e1d47f77c0_6 (e : Evidence) :
    review check_97e1d47f77c0_6 e = .met ↔ fulfilled check_97e1d47f77c0_6 e :=
  met_iff check_97e1d47f77c0_6 e
example : tests check_97e1d47f77c0_6 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7533746815cf
原文节选
第二十一条（节选）　跨区域的案件，交通运输综合行政执法机构之间应当加强执法协作。
加强工作力度核对
-/
def check_97e1d47f77c0_21 : Rule := ⟨"跨区域的案件，交通运输综合行政执法机构之间", .strengthen, "加强", "执法协作"⟩
theorem rule_97e1d47f77c0_21 (e : Evidence) :
    review check_97e1d47f77c0_21 e = .met ↔ fulfilled check_97e1d47f77c0_21 e :=
  met_iff check_97e1d47f77c0_21 e
example : tests check_97e1d47f77c0_21 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b14f6133e6c
原文节选
第三十七条（节选）　办理过程中听取情况汇报、召开专题会议等，应当邀请提出建议、批评和意见的代表和负责督办的省人民代表大会有关专门委员会、省人民代表大会常务委员会代表工作机构以及相关工作统筹协调机构（部门）派人参加。
邀请职责核对
-/
def check_fd90b509d8b8_37 : Rule := ⟨"办理过程中听取情况汇报、召开专题会议等，", .procedure, "邀请", "提出建议、批评和意见的代表和负责督办的省人民代表大会有关专门委员会、省人民代表大会常务委员会代表工作机构以及相关工作统筹协调机构（部门）派人参加"⟩
theorem rule_fd90b509d8b8_37 (e : Evidence) :
    review check_fd90b509d8b8_37 e = .met ↔ fulfilled check_fd90b509d8b8_37 e :=
  met_iff check_fd90b509d8b8_37 e
example : tests check_fd90b509d8b8_37 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dc028d4f20157
原文节选
第十四条（节选）　省人民代表大会常务委员会法制工作机构研究编制立法规划草案和年度立法计划草案，应当听取有关的专门委员会、常务委员会工作机构、省人民政府法制机构、有关部门、设区的市和自治州人民代表大会常务委员会、基层立法联系点、省人民代表大会代表和专家等方面的意见。
听取职责核对
-/
def check_1760ab9b4aa8_14 : Rule := ⟨"省人民代表大会常务委员会法制工作机构研究编制立法规划草案和年度立法计划草案，", .procedure, "听取", "有关的专门委员会、常务委员会工作机构、省人民政府法制机构、有关部门、设区的市和自治州人民代表大会常务委员会、基层立法联系点、省人民代表大会代表和专家等方面的意见"⟩
theorem rule_1760ab9b4aa8_14 (e : Evidence) :
    review check_1760ab9b4aa8_14 e = .met ↔ fulfilled check_1760ab9b4aa8_14 e :=
  met_iff check_1760ab9b4aa8_14 e
example : tests check_1760ab9b4aa8_14 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc738f434f7c
原文节选
第二十七条（节选）　供销合作社联合社按照国家规定设立的合作发展基金，应当统筹用于基层供销合作社建设和社有企业、事业单位开展为农服务。
统筹职责核对
-/
def check_cb02cc99a150_27 : Rule := ⟨"供销合作社联合社按照国家规定设立的合作发展基金，", .coordination, "统筹", "用于基层供销合作社建设和社有企业、事业单位开展为农服务"⟩
theorem rule_cb02cc99a150_27 (e : Evidence) :
    review check_cb02cc99a150_27 e = .met ↔ fulfilled check_cb02cc99a150_27 e :=
  met_iff check_cb02cc99a150_27 e
example : tests check_cb02cc99a150_27 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc738f434f7c
原文节选
第二十八条（节选）　县级供销合作社联合社应当统筹县域供销合作社资源，
统筹职责核对
-/
def check_cb02cc99a150_28 : Rule := ⟨"县级供销合作社联合社", .coordination, "统筹", "县域供销合作社资源"⟩
theorem rule_cb02cc99a150_28 (e : Evidence) :
    review check_cb02cc99a150_28 e = .met ↔ fulfilled check_cb02cc99a150_28 e :=
  met_iff check_cb02cc99a150_28 e
example : tests check_cb02cc99a150_28 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc738f434f7c
原文节选
第三十二条（节选）　供销合作社联合社应当加强对成员社社有资产管理的指导和监督。
加强工作力度核对
-/
def check_cb02cc99a150_32 : Rule := ⟨"供销合作社联合社", .strengthen, "加强", "对成员社社有资产管理的指导和监督"⟩
theorem rule_cb02cc99a150_32 (e : Evidence) :
    review check_cb02cc99a150_32 e = .met ↔ fulfilled check_cb02cc99a150_32 e :=
  met_iff check_cb02cc99a150_32 e
example : tests check_cb02cc99a150_32 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文节选
第三十二条（节选）　省科学技术计划资金和各级科技成果转化财政经费应当支持科技成果转化的中间试验。
支持职责核对
-/
def check_f0cd6d75015f_32 : Rule := ⟨"省科学技术计划资金和各级科技成果转化财政经费", .assistance, "支持", "科技成果转化的中间试验"⟩
theorem rule_f0cd6d75015f_32 (e : Evidence) :
    review check_f0cd6d75015f_32 e = .met ↔ fulfilled check_f0cd6d75015f_32 e :=
  met_iff check_f0cd6d75015f_32 e
example : tests check_f0cd6d75015f_32 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f292a60b02ab9
原文节选
第三十一条（节选）　政府设立的公共图书馆应当加强纸质资源协调采购和数字资源联合采购，
加强工作力度核对
-/
def check_34b61cae5968_31 : Rule := ⟨"政府设立的公共图书馆", .strengthen, "加强", "纸质资源协调采购和数字资源联合采购"⟩
theorem rule_34b61cae5968_31 (e : Evidence) :
    review check_34b61cae5968_31 e = .met ↔ fulfilled check_34b61cae5968_31 e :=
  met_iff check_34b61cae5968_31 e
example : tests check_34b61cae5968_31 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f292a60b02ab9
原文节选
第三十三条（节选）　各级地方人民政府及其相关部门应当支持公共图书馆地方文献、民族文献征集和保护工作，
支持职责核对
-/
def check_34b61cae5968_33 : Rule := ⟨"各级地方人民政府及其相关部门", .assistance, "支持", "公共图书馆地方文献、民族文献征集和保护工作"⟩
theorem rule_34b61cae5968_33 (e : Evidence) :
    review check_34b61cae5968_33 e = .met ↔ fulfilled check_34b61cae5968_33 e :=
  met_iff check_34b61cae5968_33 e
example : tests check_34b61cae5968_33 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f292a60b02ab9
原文节选
第四十五条（节选）　政府设立的公共图书馆应当加强数字资源建设、配备相应的设施设备，
加强工作力度核对
-/
def check_34b61cae5968_45 : Rule := ⟨"政府设立的公共图书馆", .strengthen, "加强", "数字资源建设、配备相应的设施设备"⟩
theorem rule_34b61cae5968_45 (e : Evidence) :
    review check_34b61cae5968_45 e = .met ↔ fulfilled check_34b61cae5968_45 e :=
  met_iff check_34b61cae5968_45 e
example : tests check_34b61cae5968_45 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省公共法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f290f87df36b6
原文节选
第二十五条（节选）　人民法院、人民检察院，有关部门和单位、群团组织、行业协会，应当推动在城乡基层社会治理中发挥法官、检察官、人民警察、律师、公证员、司法鉴定人、仲裁员、基层法律服务工作者、人民调解员等参与公共法律服务的作用。
推动职责核对
-/
def check_711c07427cd1_25 : Rule := ⟨"人民法院、人民检察院，有关部门和单位、群团组织、行业协会，", .promotion, "推动", "在城乡基层社会治理中发挥法官、检察官、人民警察、律师、公证员、司法鉴定人、仲裁员、基层法律服务工作者、人民调解员等参与公共法律服务的作用"⟩
theorem rule_711c07427cd1_25 (e : Evidence) :
    review check_711c07427cd1_25 e = .met ↔ fulfilled check_711c07427cd1_25 e :=
  met_iff check_711c07427cd1_25 e
example : tests check_711c07427cd1_25 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第五十一条（节选）　县（市、区）人民政府应当统筹资源利用，
统筹职责核对
-/
def check_a98e25c936a4_51 : Rule := ⟨"县（市、区）人民政府", .coordination, "统筹", "资源利用"⟩
theorem rule_a98e25c936a4_51 (e : Evidence) :
    review check_a98e25c936a4_51 e = .met ↔ fulfilled check_a98e25c936a4_51 e :=
  met_iff check_a98e25c936a4_51 e
example : tests check_a98e25c936a4_51 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde29d17e2de1
原文节选
第四十五条（节选）　乡镇人民政府（街道办事处）应当加强对本行政区域内农村集体经济组织服务、指导和监督工作，
加强工作力度核对
-/
def check_54a20cbc41e7_45 : Rule := ⟨"乡镇人民政府（街道办事处）", .strengthen, "加强", "对本行政区域内农村集体经济组织服务、指导和监督工作"⟩
theorem rule_54a20cbc41e7_45 (e : Evidence) :
    review check_54a20cbc41e7_45 e = .met ↔ fulfilled check_54a20cbc41e7_45 e :=
  met_iff check_54a20cbc41e7_45 e
example : tests check_54a20cbc41e7_45 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文节选
第三十四条（节选）　对规范性文件进行审查，备案审查工作机构、相关专工委应当加强调查研究，
加强工作力度核对
-/
def check_7247cfc6f78e_34 : Rule := ⟨"对规范性文件进行审查，备案审查工作机构、相关专工委", .strengthen, "加强", "调查研究"⟩
theorem rule_7247cfc6f78e_34 (e : Evidence) :
    review check_7247cfc6f78e_34 e = .met ↔ fulfilled check_7247cfc6f78e_34 e :=
  met_iff check_7247cfc6f78e_34 e
example : tests check_7247cfc6f78e_34 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文节选
第七条（节选）　省、市（州）人民政府生态环境主管部门应当会同其他有关部门共同推进土壤、大气、水、固体废物污染治理的监督管理工作，
会同职责核对
-/
def check_bc2c28dcaf05_7 : Rule := ⟨"省、市（州）人民政府生态环境主管部门", .coordination, "会同", "其他有关部门共同推进土壤、大气、水、固体废物污染治理的监督管理工作"⟩
theorem rule_bc2c28dcaf05_7 (e : Evidence) :
    review check_bc2c28dcaf05_7 e = .met ↔ fulfilled check_bc2c28dcaf05_7 e :=
  met_iff check_bc2c28dcaf05_7 e
example : tests check_bc2c28dcaf05_7 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文节选
第三十九条（节选）　对土壤污染状况普查、详查和监测、现场检查表明有土壤污染风险的农用地地块，县级以上地方人民政府农业农村、林业草原主管部门应当会同生态环境、自然资源主管部门进行土壤污染状况调查。
会同职责核对
-/
def check_bc2c28dcaf05_39 : Rule := ⟨"对土壤污染状况普查、详查和监测、现场检查表明有土壤污染风险的农用地地块，县级以上地方人民政府农业农村、林业草原主管部门", .coordination, "会同", "生态环境、自然资源主管部门进行土壤污染状况调查"⟩
theorem rule_bc2c28dcaf05_39 (e : Evidence) :
    review check_bc2c28dcaf05_39 e = .met ↔ fulfilled check_bc2c28dcaf05_39 e :=
  met_iff check_bc2c28dcaf05_39 e
example : tests check_bc2c28dcaf05_39 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d14288d007f
原文节选
第五十条（节选）　县（市、区）人民政府应当统筹做好避险搬迁村（居）民的户籍转移、产业发展、就业创业、就学就医、公共服务、社会保障、金融支持等相关工作，
统筹职责核对
-/
def check_8e7ec063d542_50 : Rule := ⟨"县（市、区）人民政府", .coordination, "统筹", "做好避险搬迁村（居）民的户籍转移、产业发展、就业创业、就学就医、公共服务、社会保障、金融支持等相关工作"⟩
theorem rule_8e7ec063d542_50 (e : Evidence) :
    review check_8e7ec063d542_50 e = .met ↔ fulfilled check_8e7ec063d542_50 e :=
  met_iff check_8e7ec063d542_50 e
example : tests check_8e7ec063d542_50 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省地质灾害防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965d14288d007f
原文节选
第五十九条（节选）　地质灾害应急处置工作结束后，当地县级以上地方人民政府应当组织对突发地质灾害造成的影响和损失进行调查评估，
组织职责核对
-/
def check_8e7ec063d542_59 : Rule := ⟨"地质灾害应急处置工作结束后，当地县级以上地方人民政府", .coordination, "组织", "对突发地质灾害造成的影响和损失进行调查评估"⟩
theorem rule_8e7ec063d542_59 (e : Evidence) :
    review check_8e7ec063d542_59 e = .met ↔ fulfilled check_8e7ec063d542_59 e :=
  met_iff check_8e7ec063d542_59 e
example : tests check_8e7ec063d542_59 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第二十二条（节选）　成都市总体规划、详细规划应当统筹保障中央国家在川机关及省级机关用地布局和空间安排的需要；
统筹职责核对
-/
def check_8797dac80494_22 : Rule := ⟨"成都市总体规划、详细规划", .coordination, "统筹", "保障中央国家在川机关及省级机关用地布局和空间安排的需要"⟩
theorem rule_8797dac80494_22 (e : Evidence) :
    review check_8797dac80494_22 e = .met ↔ fulfilled check_8797dac80494_22 e :=
  met_iff check_8797dac80494_22 e
example : tests check_8797dac80494_22 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ad254860772
原文节选
第二十一条（节选）　城市园林绿化按规划和设计进行建设，城市规划行政主管部门应当会同城市园林绿化行政主管部门按规定比例确定绿化用地面积。
会同职责核对
-/
def check_69c6da57150c_21 : Rule := ⟨"城市园林绿化按规划和设计进行建设，城市规划行政主管部门", .coordination, "会同", "城市园林绿化行政主管部门按规定比例确定绿化用地面积"⟩
theorem rule_69c6da57150c_21 (e : Evidence) :
    review check_69c6da57150c_21 e = .met ↔ fulfilled check_69c6da57150c_21 e :=
  met_iff check_69c6da57150c_21 e
example : tests check_69c6da57150c_21 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79c6ba3e7d
原文节选
第九条（节选）　污水处理设施项目的建设规模和工艺设计纳入招标文件前，建设单位应当组织相关行业注册执业专家进行评审，
组织职责核对
-/
def check_54a1352e089c_9 : Rule := ⟨"污水处理设施项目的建设规模和工艺设计纳入招标文件前，建设单位", .coordination, "组织", "相关行业注册执业专家进行评审"⟩
theorem rule_54a1352e089c_9 (e : Evidence) :
    review check_54a1352e089c_9 e = .met ↔ fulfilled check_54a1352e089c_9 e :=
  met_iff check_54a1352e089c_9 e
example : tests check_54a1352e089c_9 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7649e44809
原文节选
第六十五条（节选）　省、市（州）人民政府生态环境主管部门应当会同同级气象主管机构等有关部门建立重污染天气监测预警、会商和信息通报等机制，
会同职责核对
-/
def check_f8489137bad8_65 : Rule := ⟨"省、市（州）人民政府生态环境主管部门", .coordination, "会同", "同级气象主管机构等有关部门建立重污染天气监测预警、会商和信息通报等机制"⟩
theorem rule_f8489137bad8_65 (e : Evidence) :
    review check_f8489137bad8_65 e = .met ↔ fulfilled check_f8489137bad8_65 e :=
  met_iff check_f8489137bad8_65 e
example : tests check_f8489137bad8_65 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省大熊猫国家公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a218df75016bb
原文节选
第七条（节选）　大熊猫国家公园所在地乡（镇）人民政府、街道办事处应当配合管理机构做好生态保护工作，
配合职责核对
-/
def check_a918762fe453_7 : Rule := ⟨"大熊猫国家公园所在地乡（镇）人民政府、街道办事处", .assistance, "配合", "管理机构做好生态保护工作"⟩
theorem rule_a918762fe453_7 (e : Evidence) :
    review check_a918762fe453_7 e = .met ↔ fulfilled check_a918762fe453_7 e :=
  met_iff check_a918762fe453_7 e
example : tests check_a918762fe453_7 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省大熊猫国家公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a218df75016bb
原文节选
第五十九条（节选）　毗邻陕西省、甘肃省的所在地人民政府应当会同陕西省、甘肃省同级人民政府协同推进大熊猫国家公园基础设施建设，
会同职责核对
-/
def check_a918762fe453_59 : Rule := ⟨"毗邻陕西省、甘肃省的所在地人民政府", .coordination, "会同", "陕西省、甘肃省同级人民政府协同推进大熊猫国家公园基础设施建设"⟩
theorem rule_a918762fe453_59 (e : Evidence) :
    review check_a918762fe453_59 e = .met ↔ fulfilled check_a918762fe453_59 e :=
  met_iff check_a918762fe453_59 e
example : tests check_a918762fe453_59 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第八条（节选）　宗教团体、宗教院校、宗教活动场所应当加强法治宣传教育，
加强工作力度核对
-/
def check_41b71eea06fb_8 : Rule := ⟨"宗教团体、宗教院校、宗教活动场所", .strengthen, "加强", "法治宣传教育"⟩
theorem rule_41b71eea06fb_8 (e : Evidence) :
    review check_41b71eea06fb_8 e = .met ↔ fulfilled check_41b71eea06fb_8 e :=
  met_iff check_41b71eea06fb_8 e
example : tests check_41b71eea06fb_8 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第十二条（节选）　宗教团体应当加强对宗教院校、宗教活动场所及宗教教职人员的教务指导、监督和管理。
加强工作力度核对
-/
def check_41b71eea06fb_12 : Rule := ⟨"宗教团体", .strengthen, "加强", "对宗教院校、宗教活动场所及宗教教职人员的教务指导、监督和管理"⟩
theorem rule_41b71eea06fb_12 (e : Evidence) :
    review check_41b71eea06fb_12 e = .met ↔ fulfilled check_41b71eea06fb_12 e :=
  met_iff check_41b71eea06fb_12 e
example : tests check_41b71eea06fb_12 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第十三条（节选）　应当加强宗教教职人员教育培养，
加强工作力度核对
-/
def check_41b71eea06fb_13 : Rule := ⟨"", .strengthen, "加强", "宗教教职人员教育培养"⟩
theorem rule_41b71eea06fb_13 (e : Evidence) :
    review check_41b71eea06fb_13 e = .met ↔ fulfilled check_41b71eea06fb_13 e :=
  met_iff check_41b71eea06fb_13 e
example : tests check_41b71eea06fb_13 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第二十四条（节选）　县级以上地方人民政府在编制国土空间规划和实施城乡规划、工程建设中，涉及宗教活动场所的，应当听取宗教事务部门和宗教界的意见。
听取职责核对
-/
def check_41b71eea06fb_24 : Rule := ⟨"县级以上地方人民政府在编制国土空间规划和实施城乡规划、工程建设中，涉及宗教活动场所的，", .procedure, "听取", "宗教事务部门和宗教界的意见"⟩
theorem rule_41b71eea06fb_24 (e : Evidence) :
    review check_41b71eea06fb_24 e = .met ↔ fulfilled check_41b71eea06fb_24 e :=
  met_iff check_41b71eea06fb_24 e
example : tests check_41b71eea06fb_24 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第二十五条（节选）　景区内新建、扩建、异地重建宗教活动场所，所在地县级以上地方人民政府宗教事务部门应当征求同级相关部门及景区管理组织的意见，
征求职责核对
-/
def check_41b71eea06fb_25 : Rule := ⟨"景区内新建、扩建、异地重建宗教活动场所，所在地县级以上地方人民政府宗教事务部门", .procedure, "征求", "同级相关部门及景区管理组织的意见"⟩
theorem rule_41b71eea06fb_25 (e : Evidence) :
    review check_41b71eea06fb_25 e = .met ↔ fulfilled check_41b71eea06fb_25 e :=
  met_iff check_41b71eea06fb_25 e
example : tests check_41b71eea06fb_25 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省家庭农场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b4f02412e48
原文节选
第十九条（节选）　县级以上地方人民政府发展改革、经信、住建等主管部门应当鼓励能源供应企业对家庭农场申请安装动力用电、用气的实施建设费用减免，
鼓励职责核对
-/
def check_bbe9936eb733_19 : Rule := ⟨"县级以上地方人民政府发展改革、经信、住建等主管部门", .promotion, "鼓励", "能源供应企业对家庭农场申请安装动力用电、用气的实施建设费用减免"⟩
theorem rule_bbe9936eb733_19 (e : Evidence) :
    review check_bbe9936eb733_19 e = .met ↔ fulfilled check_bbe9936eb733_19 e :=
  met_iff check_bbe9936eb733_19 e
example : tests check_bbe9936eb733_19 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省就业创业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f3d1c60aa
原文节选
第八条（节选）　乡镇人民政府、街道办事处、村（居）民委员会应当配合有关部门做好就业创业政策宣传、就业失业统计、农村劳动者转移就业和返乡创业等与就业创业促进相关的基础性工作。
配合职责核对
-/
def check_d6911ad3f3a7_8 : Rule := ⟨"乡镇人民政府、街道办事处、村（居）民委员会", .assistance, "配合", "有关部门做好就业创业政策宣传、就业失业统计、农村劳动者转移就业和返乡创业等与就业创业促进相关的基础性工作"⟩
theorem rule_d6911ad3f3a7_8 (e : Evidence) :
    review check_d6911ad3f3a7_8 e = .met ↔ fulfilled check_d6911ad3f3a7_8 e :=
  met_iff check_d6911ad3f3a7_8 e
example : tests check_d6911ad3f3a7_8 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def67a441d29
原文节选
第十八条（节选）　川剧戏曲武功等特殊岗位从业人员不适宜继续从事原岗位的，有关主管部门以及川剧艺术表演团体应当加强转岗培训，
加强工作力度核对
-/
def check_4f733ee067d6_18 : Rule := ⟨"川剧戏曲武功等特殊岗位从业人员不适宜继续从事原岗位的，有关主管部门以及川剧艺术表演团体", .strengthen, "加强", "转岗培训"⟩
theorem rule_4f733ee067d6_18 (e : Evidence) :
    review check_4f733ee067d6_18 e = .met ↔ fulfilled check_4f733ee067d6_18 e :=
  met_iff check_4f733ee067d6_18 e
example : tests check_4f733ee067d6_18 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省市辖区、不设区的市人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837c780d195471
原文节选
第十四条（节选）　人大街道工委应当加强自身建设，
加强工作力度核对
-/
def check_ea068b789041_14 : Rule := ⟨"人大街道工委", .strengthen, "加强", "自身建设"⟩
theorem rule_ea068b789041_14 (e : Evidence) :
    review check_ea068b789041_14 e = .met ↔ fulfilled check_ea068b789041_14 e :=
  met_iff check_ea068b789041_14 e
example : tests check_ea068b789041_14 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281db05e5ef9
原文节选
第八条（节选）　全社会应当鼓励和支持志愿服务活动，
鼓励支持职责核对
-/
def check_1daca8618902_8 : Rule := ⟨"全社会", .combined, "鼓励和支持", "志愿服务活动"⟩
theorem rule_1daca8618902_8 (e : Evidence) :
    review check_1daca8618902_8 e = .met ↔ fulfilled check_1daca8618902_8 e :=
  met_iff check_1daca8618902_8 e
example : tests check_1daca8618902_8 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b104e725a8e
原文节选
第五十二条（节选）　县级以上地方各级人民政府及其有关部门应当改进监管技术和手段，
加强工作力度核对
-/
def check_183c35c39f87_52 : Rule := ⟨"县级以上地方各级人民政府及其有关部门", .strengthen, "改进", "监管技术和手段"⟩
theorem rule_183c35c39f87_52 (e : Evidence) :
    review check_183c35c39f87_52 e = .met ↔ fulfilled check_183c35c39f87_52 e :=
  met_iff check_183c35c39f87_52 e
example : tests check_183c35c39f87_52 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a02fb90e61
原文节选
第六十八条（节选）　县级以上地方人民政府文化和旅游主管部门应当推动行业信用体系建设，
推动职责核对
-/
def check_c49cfdfca5ba_68 : Rule := ⟨"县级以上地方人民政府文化和旅游主管部门", .promotion, "推动", "行业信用体系建设"⟩
theorem rule_c49cfdfca5ba_68 (e : Evidence) :
    review check_c49cfdfca5ba_68 e = .met ↔ fulfilled check_c49cfdfca5ba_68 e :=
  met_iff check_c49cfdfca5ba_68 e
example : tests check_c49cfdfca5ba_68 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第十条（节选）　共产主义青年团、妇女联合会、工会、残疾人联合会、关心下一代工作委员会、青年联合会、学生联合会、少年先锋队以及其他人民团体、有关社会组织，应当协助各级人民政府及其有关部门、人民检察院、人民法院做好未成年人保护工作，
协助职责核对
-/
def check_fc14fff78fca_10 : Rule := ⟨"共产主义青年团、妇女联合会、工会、残疾人联合会、关心下一代工作委员会、青年联合会、学生联合会、少年先锋队以及其他人民团体、有关社会组织，", .assistance, "协助", "各级人民政府及其有关部门、人民检察院、人民法院做好未成年人保护工作"⟩
theorem rule_fc14fff78fca_10 (e : Evidence) :
    review check_fc14fff78fca_10 e = .met ↔ fulfilled check_fc14fff78fca_10 e :=
  met_iff check_fc14fff78fca_10 e
example : tests check_fc14fff78fca_10 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第六十条（节选）　政府、社会、学校和家庭应当加强未成年人网络素养宣传教育，
加强工作力度核对
-/
def check_fc14fff78fca_60 : Rule := ⟨"政府、社会、学校和家庭", .strengthen, "加强", "未成年人网络素养宣传教育"⟩
theorem rule_fc14fff78fca_60 (e : Evidence) :
    review check_fc14fff78fca_60 e = .met ↔ fulfilled check_fc14fff78fca_60 e :=
  met_iff check_fc14fff78fca_60 e
example : tests check_fc14fff78fca_60 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第七十五条（节选）　教育、卫生健康等有关部门应当指导和监督学校落实未成年人近视防控知识普及、教学视觉环境改善、电子产品儿童读物管理、校园近视普查、近视防控队伍建设、信息化预警等措施，
指导监督职责核对
-/
def check_fc14fff78fca_75 : Rule := ⟨"教育、卫生健康等有关部门", .combined, "指导和监督", "学校落实未成年人近视防控知识普及、教学视觉环境改善、电子产品儿童读物管理、校园近视普查、近视防控队伍建设、信息化预警等措施"⟩
theorem rule_fc14fff78fca_75 (e : Evidence) :
    review check_fc14fff78fca_75 e = .met ↔ fulfilled check_fc14fff78fca_75 e :=
  met_iff check_fc14fff78fca_75 e
example : tests check_fc14fff78fca_75 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859af5196e3cd0
原文节选
第十一条（节选）　机关运行保障应当加强成本和绩效管理。
加强工作力度核对
-/
def check_95d83ec817d1_11 : Rule := ⟨"机关运行保障", .strengthen, "加强", "成本和绩效管理"⟩
theorem rule_95d83ec817d1_11 (e : Evidence) :
    review check_95d83ec817d1_11 e = .met ↔ fulfilled check_95d83ec817d1_11 e :=
  met_iff check_95d83ec817d1_11 e
example : tests check_95d83ec817d1_11 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859af5196e3cd0
原文节选
第十四条（节选）　国土空间规划应当统筹机关用地布局和空间安排需求。
统筹职责核对
-/
def check_95d83ec817d1_14 : Rule := ⟨"国土空间规划", .coordination, "统筹", "机关用地布局和空间安排需求"⟩
theorem rule_95d83ec817d1_14 (e : Evidence) :
    review check_95d83ec817d1_14 e = .met ↔ fulfilled check_95d83ec817d1_14 e :=
  met_iff check_95d83ec817d1_14 e
example : tests check_95d83ec817d1_14 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9204a2d6908
原文节选
第二十二条（节选）　未作出约定的，地方国家档案馆应当征求捐献、寄存档案的单位和个人意见。
征求职责核对
-/
def check_0228fd29d47e_22 : Rule := ⟨"未作出约定的，地方国家档案馆", .procedure, "征求", "捐献、寄存档案的单位和个人意见"⟩
theorem rule_0228fd29d47e_22 (e : Evidence) :
    review check_0228fd29d47e_22 e = .met ↔ fulfilled check_0228fd29d47e_22 e :=
  met_iff check_0228fd29d47e_22 e
example : tests check_0228fd29d47e_22 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9204a2d6908
原文节选
第二十五条（节选）　地方国家档案馆应当加强档案资政服务，
加强工作力度核对
-/
def check_0228fd29d47e_25 : Rule := ⟨"地方国家档案馆", .strengthen, "加强", "档案资政服务"⟩
theorem rule_0228fd29d47e_25 (e : Evidence) :
    review check_0228fd29d47e_25 e = .met ↔ fulfilled check_0228fd29d47e_25 e :=
  met_iff check_0228fd29d47e_25 e
example : tests check_0228fd29d47e_25 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b18f0cb5b03
原文节选
第十一条（节选）　高等院校、干部培训机构、科研院所、学术团体等应当加强中国特色社会主义民族理论、民族政策及实践研究，
加强工作力度核对
-/
def check_3442ad3a94db_11 : Rule := ⟨"高等院校、干部培训机构、科研院所、学术团体等", .strengthen, "加强", "中国特色社会主义民族理论、民族政策及实践研究"⟩
theorem rule_3442ad3a94db_11 (e : Evidence) :
    review check_3442ad3a94db_11 e = .met ↔ fulfilled check_3442ad3a94db_11 e :=
  met_iff check_3442ad3a94db_11 e
example : tests check_3442ad3a94db_11 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b18f0cb5b03
原文节选
第二十九条（节选）　地方各级人民政府及其有关部门（单位）应当引导各民族公民相互尊重风俗习惯，
引导职责核对
-/
def check_3442ad3a94db_29 : Rule := ⟨"地方各级人民政府及其有关部门（单位）", .promotion, "引导", "各民族公民相互尊重风俗习惯"⟩
theorem rule_3442ad3a94db_29 (e : Evidence) :
    review check_3442ad3a94db_29 e = .met ↔ fulfilled check_3442ad3a94db_29 e :=
  met_iff check_3442ad3a94db_29 e
example : tests check_3442ad3a94db_29 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b18f0cb5b03
原文节选
第四十七条（节选）　县级以上地方人民政府在规划编制、项目布局中，应当统筹经济社会发展和生态文明建设，
统筹职责核对
-/
def check_3442ad3a94db_47 : Rule := ⟨"县级以上地方人民政府在规划编制、项目布局中，", .coordination, "统筹", "经济社会发展和生态文明建设"⟩
theorem rule_3442ad3a94db_47 (e : Evidence) :
    review check_3442ad3a94db_47 e = .met ↔ fulfilled check_3442ad3a94db_47 e :=
  met_iff check_3442ad3a94db_47 e
example : tests check_3442ad3a94db_47 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b18f0cb5b03
原文节选
第五十九条（节选）　各级各部门（单位）应当加强民族团结进步的法治宣传教育，
加强工作力度核对
-/
def check_3442ad3a94db_59 : Rule := ⟨"各级各部门（单位）", .strengthen, "加强", "民族团结进步的法治宣传教育"⟩
theorem rule_3442ad3a94db_59 (e : Evidence) :
    review check_3442ad3a94db_59 e = .met ↔ fulfilled check_3442ad3a94db_59 e :=
  met_iff check_3442ad3a94db_59 e
example : tests check_3442ad3a94db_59 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b18f0cb5b03
原文节选
第六十八条（节选）　民族自治地方应当加强基层政权建设，
加强工作力度核对
-/
def check_3442ad3a94db_68 : Rule := ⟨"民族自治地方", .strengthen, "加强", "基层政权建设"⟩
theorem rule_3442ad3a94db_68 (e : Evidence) :
    review check_3442ad3a94db_68 e = .met ↔ fulfilled check_3442ad3a94db_68 e :=
  met_iff check_3442ad3a94db_68 e
example : tests check_3442ad3a94db_68 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省民族自治地方自治条例和单行条例报批程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128245ed7669d
原文节选
第八条（节选）　审议时，报请机关应当派员听取意见，
派员职责核对
-/
def check_b079fe003397_8 : Rule := ⟨"审议时，报请机关", .delegation, "派员", "听取意见"⟩
theorem rule_b079fe003397_8 (e : Evidence) :
    review check_b079fe003397_8 e = .met ↔ fulfilled check_b079fe003397_8 e :=
  met_iff check_b079fe003397_8 e
example : tests check_b079fe003397_8 =
    [.pending, .pending, .pending, .pending, .met, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db92879256974
原文节选
第十九条（节选）　乡镇人民政府（街道办事处）应当指导村（居）民做好房屋选址、建设，
指导职责核对
-/
def check_4be96bf117c6_19 : Rule := ⟨"乡镇人民政府（街道办事处）", .assistance, "指导", "村（居）民做好房屋选址、建设"⟩
theorem rule_4be96bf117c6_19 (e : Evidence) :
    review check_4be96bf117c6_19 e = .met ↔ fulfilled check_4be96bf117c6_19 e :=
  met_iff check_4be96bf117c6_19 e
example : tests check_4be96bf117c6_19 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db92879256974
原文节选
第二十条（节选）　大风多发区域的地方各级人民政府、有关部门应当组织开展大风灾害隐患和风险排查，
组织开展职责核对
-/
def check_4be96bf117c6_20 : Rule := ⟨"大风多发区域的地方各级人民政府、有关部门", .combined, "组织开展", "大风灾害隐患和风险排查"⟩
theorem rule_4be96bf117c6_20 (e : Evidence) :
    review check_4be96bf117c6_20 e = .met ↔ fulfilled check_4be96bf117c6_20 e :=
  met_iff check_4be96bf117c6_20 e
example : tests check_4be96bf117c6_20 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d
原文节选
第三十六条（节选）　县级以上地方人民政府生态环境、住房和城乡建设、农业农村、水行政主管部门等应当加强水利工程水质保护工作，
加强工作力度核对
-/
def check_1ef748246169_36 : Rule := ⟨"县级以上地方人民政府生态环境、住房和城乡建设、农业农村、水行政主管部门等", .strengthen, "加强", "水利工程水质保护工作"⟩
theorem rule_1ef748246169_36 (e : Evidence) :
    review check_1ef748246169_36 e = .met ↔ fulfilled check_1ef748246169_36 e :=
  met_iff check_1ef748246169_36 e
example : tests check_1ef748246169_36 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省沱江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d75834673bb
原文节选
第六条（节选）　县级以上地方人民政府对其相关主管部门的考核评价应当征求同级河湖长的意见。
征求职责核对
-/
def check_faf4e3e98b56_6 : Rule := ⟨"县级以上地方人民政府对其相关主管部门的考核评价", .procedure, "征求", "同级河湖长的意见"⟩
theorem rule_faf4e3e98b56_6 (e : Evidence) :
    review check_faf4e3e98b56_6 e = .met ↔ fulfilled check_faf4e3e98b56_6 e :=
  met_iff check_faf4e3e98b56_6 e
example : tests check_faf4e3e98b56_6 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第三条（节选）　泸沽湖的保护和管理应当统筹兼顾当地民族传统文化、风俗习惯和传统村落建筑、风貌等的保护。
统筹职责核对
-/
def check_1c156a77d699_3 : Rule := ⟨"泸沽湖的保护和管理", .coordination, "统筹", "兼顾当地民族传统文化、风俗习惯和传统村落建筑、风貌等的保护"⟩
theorem rule_1c156a77d699_3 (e : Evidence) :
    review check_1c156a77d699_3 e = .met ↔ fulfilled check_1c156a77d699_3 e :=
  met_iff check_1c156a77d699_3 e
example : tests check_1c156a77d699_3 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第二十五条（节选）　县、镇人民政府应当推进泸沽湖污水管网全覆盖，
推进职责核对
-/
def check_1c156a77d699_25 : Rule := ⟨"县、镇人民政府", .promotion, "推进", "泸沽湖污水管网全覆盖"⟩
theorem rule_1c156a77d699_25 (e : Evidence) :
    review check_1c156a77d699_25 e = .met ↔ fulfilled check_1c156a77d699_25 e :=
  met_iff check_1c156a77d699_25 e
example : tests check_1c156a77d699_25 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第四十一条（节选）　自治州、县人民政府及其有关部门应当协同推进乡村振兴战略和新型城镇化战略的实施，
协同职责核对
-/
def check_1c156a77d699_41 : Rule := ⟨"自治州、县人民政府及其有关部门", .coordination, "协同", "推进乡村振兴战略和新型城镇化战略的实施"⟩
theorem rule_1c156a77d699_41 (e : Evidence) :
    review check_1c156a77d699_41 e = .met ↔ fulfilled check_1c156a77d699_41 e :=
  met_iff check_1c156a77d699_41 e
example : tests check_1c156a77d699_41 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文节选
第五十六条（节选）　国家综合性消防救援队、政府专职消防队应当加强灭火救援能力建设，
加强工作力度核对
-/
def check_f0d06874fe7c_56 : Rule := ⟨"国家综合性消防救援队、政府专职消防队", .strengthen, "加强", "灭火救援能力建设"⟩
theorem rule_f0d06874fe7c_56 (e : Evidence) :
    review check_f0d06874fe7c_56 e = .met ↔ fulfilled check_f0d06874fe7c_56 e :=
  met_iff check_f0d06874fe7c_56 e
example : tests check_f0d06874fe7c_56 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3333ed476db
原文节选
第二十条（节选）　建立湿地保护小区，应当征求当地居民和利益关联方的意见，
征求职责核对
-/
def check_885e8e373a45_20 : Rule := ⟨"建立湿地保护小区，", .procedure, "征求", "当地居民和利益关联方的意见"⟩
theorem rule_885e8e373a45_20 (e : Evidence) :
    review check_885e8e373a45_20 e = .met ↔ fulfilled check_885e8e373a45_20 e :=
  met_iff check_885e8e373a45_20 e
example : tests check_885e8e373a45_20 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b3333ed476db
原文节选
第四十一条（节选）　对破坏湿地问题突出、保护工作不力、群众反映强烈的地区，省人民政府林业草原主管部门应当会同有关部门约谈该地区人民政府的主要负责人。
会同职责核对
-/
def check_885e8e373a45_41 : Rule := ⟨"对破坏湿地问题突出、保护工作不力、群众反映强烈的地区，省人民政府林业草原主管部门", .coordination, "会同有关部门", "约谈该地区人民政府的主要负责人"⟩
theorem rule_885e8e373a45_41 (e : Evidence) :
    review check_885e8e373a45_41 e = .met ↔ fulfilled check_885e8e373a45_41 e :=
  met_iff check_885e8e373a45_41 e
example : tests check_885e8e373a45_41 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省烟草专卖条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db90c3e63687d
原文节选
第四条（节选）　全社会应当加强吸烟危害健康的宣传教育。
加强工作力度核对
-/
def check_faf0861f09f6_4 : Rule := ⟨"全社会", .strengthen, "加强", "吸烟危害健康的宣传教育"⟩
theorem rule_faf0861f09f6_4 (e : Evidence) :
    review check_faf0861f09f6_4 e = .met ↔ fulfilled check_faf0861f09f6_4 e :=
  met_iff check_faf0861f09f6_4 e
example : tests check_faf0861f09f6_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省烟草专卖条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db90c3e63687d
原文节选
第七条（节选）　烟叶产区所在地市、县级人民政府应当统筹烟田保护与粮食安全和乡村产业振兴，
统筹职责核对
-/
def check_faf0861f09f6_7 : Rule := ⟨"烟叶产区所在地市、县级人民政府", .coordination, "统筹", "烟田保护与粮食安全和乡村产业振兴"⟩
theorem rule_faf0861f09f6_7 (e : Evidence) :
    review check_faf0861f09f6_7 e = .met ↔ fulfilled check_faf0861f09f6_7 e :=
  met_iff check_faf0861f09f6_7 e
example : tests check_faf0861f09f6_7 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7838b9d003f
原文节选
第五十七条（节选）　发生突发公共卫生事件时，应当组织动员开展群防群控工作，
组织职责核对
-/
def check_8e0aa98900ac_57 : Rule := ⟨"发生突发公共卫生事件时，", .coordination, "组织", "动员开展群防群控工作"⟩
theorem rule_8e0aa98900ac_57 (e : Evidence) :
    review check_8e0aa98900ac_57 e = .met ↔ fulfilled check_8e0aa98900ac_57 e :=
  met_iff check_8e0aa98900ac_57 e
example : tests check_8e0aa98900ac_57 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第八十条（节选）　物业服务人应当加强防空地下室及其设施设备的日常管理维护，
加强工作力度核对
-/
def check_c3961b007c34_80 : Rule := ⟨"物业服务人", .strengthen, "加强", "防空地下室及其设施设备的日常管理维护"⟩
theorem rule_c3961b007c34_80 (e : Evidence) :
    review check_c3961b007c34_80 e = .met ↔ fulfilled check_c3961b007c34_80 e :=
  met_iff check_c3961b007c34_80 e
example : tests check_c3961b007c34_80 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b2b44044150d6
原文节选
第二十三条（节选）　电梯实行委托管理的，委托方应当督促受托方履行电梯管理单位安全管理义务。
督促职责核对
-/
def check_435a94e3f23a_23 : Rule := ⟨"电梯实行委托管理的，委托方", .procedure, "督促", "受托方履行电梯管理单位安全管理义务"⟩
theorem rule_435a94e3f23a_23 (e : Evidence) :
    review check_435a94e3f23a_23 e = .met ↔ fulfilled check_435a94e3f23a_23 e :=
  met_iff check_435a94e3f23a_23 e
example : tests check_435a94e3f23a_23 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190397c23184f2d
原文节选
第二十五条（节选）　省市场监管（知识产权）部门应当会同省有关部门探索建立数据知识产权登记制度。
会同职责核对
-/
def check_679f42f8e08b_25 : Rule := ⟨"省市场监管（知识产权）部门", .coordination, "会同", "省有关部门探索建立数据知识产权登记制度"⟩
theorem rule_679f42f8e08b_25 (e : Evidence) :
    review check_679f42f8e08b_25 e = .met ↔ fulfilled check_679f42f8e08b_25 e :=
  met_iff check_679f42f8e08b_25 e
example : tests check_679f42f8e08b_25 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190397c23184f2d
原文节选
第四十六条（节选）　大型体育、文化等活动的主办方，应当加强知识产权保护，
加强工作力度核对
-/
def check_679f42f8e08b_46 : Rule := ⟨"大型体育、文化等活动的主办方，", .strengthen, "加强", "知识产权保护"⟩
theorem rule_679f42f8e08b_46 (e : Evidence) :
    review check_679f42f8e08b_46 e = .met ↔ fulfilled check_679f42f8e08b_46 e :=
  met_iff check_679f42f8e08b_46 e
example : tests check_679f42f8e08b_46 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190397c23184f2d
原文节选
第五十一条（节选）　行业协会、商会以及产业联盟等应当加强知识产权保护自律管理，
加强工作力度核对
-/
def check_679f42f8e08b_51 : Rule := ⟨"行业协会、商会以及产业联盟等", .strengthen, "加强", "知识产权保护自律管理"⟩
theorem rule_679f42f8e08b_51 (e : Evidence) :
    review check_679f42f8e08b_51 e = .met ↔ fulfilled check_679f42f8e08b_51 e :=
  met_iff check_679f42f8e08b_51 e
example : tests check_679f42f8e08b_51 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a266c55e6113c
原文节选
第十五条（节选）　行业协会、商会应当加强自身信用管理，
加强工作力度核对
-/
def check_cce8bf4aba01_15 : Rule := ⟨"行业协会、商会", .strengthen, "加强", "自身信用管理"⟩
theorem rule_cce8bf4aba01_15 (e : Evidence) :
    review check_cce8bf4aba01_15 e = .met ↔ fulfilled check_cce8bf4aba01_15 e :=
  met_iff check_cce8bf4aba01_15 e
example : tests check_cce8bf4aba01_15 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965d17097024de
原文节选
第四十二条（节选）　省人民政府应当支持省级高新技术产业园区、省级经济开发区、省级工业园区集聚创新资源，
支持职责核对
-/
def check_f741a7a60715_42 : Rule := ⟨"省人民政府", .assistance, "支持", "省级高新技术产业园区、省级经济开发区、省级工业园区集聚创新资源"⟩
theorem rule_f741a7a60715_42 (e : Evidence) :
    review check_f741a7a60715_42 e = .met ↔ fulfilled check_f741a7a60715_42 e :=
  met_iff check_f741a7a60715_42 e
example : tests check_f741a7a60715_42 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181c839c6e84541
原文节选
第十五条（节选）　县级以上地方红十字会应当加强红十字社区服务站、红十字救护站、红十字博爱家园、红十字博爱学校、红十字博爱卫生院（站）等建设，
加强工作力度核对
-/
def check_1228c84fcc44_15 : Rule := ⟨"县级以上地方红十字会", .strengthen, "加强", "红十字社区服务站、红十字救护站、红十字博爱家园、红十字博爱学校、红十字博爱卫生院（站）等建设"⟩
theorem rule_1228c84fcc44_15 (e : Evidence) :
    review check_1228c84fcc44_15 e = .met ↔ fulfilled check_1228c84fcc44_15 e :=
  met_iff check_1228c84fcc44_15 e
example : tests check_1228c84fcc44_15 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181c839c6e84541
原文节选
第三十三条（节选）　红十字会应当加强对使用捐赠资金采购人道物资的规范和监督，
加强工作力度核对
-/
def check_1228c84fcc44_33 : Rule := ⟨"红十字会", .strengthen, "加强", "对使用捐赠资金采购人道物资的规范和监督"⟩
theorem rule_1228c84fcc44_33 (e : Evidence) :
    review check_1228c84fcc44_33 e = .met ↔ fulfilled check_1228c84fcc44_33 e :=
  met_iff check_1228c84fcc44_33 e
example : tests check_1228c84fcc44_33 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a8a208c8a20f0
原文节选
第十一条（节选）　县级以上承担红色资源保护传承指导工作的机构，应当会同有关部门定期开展红色资源调查。
会同职责核对
-/
def check_0896c3aaf8a9_11 : Rule := ⟨"县级以上承担红色资源保护传承指导工作的机构，", .coordination, "会同有关部门", "定期开展红色资源调查"⟩
theorem rule_0896c3aaf8a9_11 (e : Evidence) :
    review check_0896c3aaf8a9_11 e = .met ↔ fulfilled check_0896c3aaf8a9_11 e :=
  met_iff check_0896c3aaf8a9_11 e
example : tests check_0896c3aaf8a9_11 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省老鹰水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7621b273c6
原文节选
第十条（节选）　成都市、资阳市以及水源所在地的县（市、区）人民政府及其有关部门应当组织开展老鹰水库饮用水水源保护宣传教育，
组织开展职责核对
-/
def check_e9444439b58a_10 : Rule := ⟨"成都市、资阳市以及水源所在地的县（市、区）人民政府及其有关部门", .combined, "组织开展", "老鹰水库饮用水水源保护宣传教育"⟩
theorem rule_e9444439b58a_10 (e : Evidence) :
    review check_e9444439b58a_10 e = .met ↔ fulfilled check_e9444439b58a_10 e :=
  met_iff check_e9444439b58a_10 e
example : tests check_e9444439b58a_10 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28d543f026b8
原文节选
第十七条（节选）　行业主管部门应当会同教育行政部门、人力资源社会保障行政部门按照行业、产业人才需求对职业教育加强指导，
会同职责核对
-/
def check_3198c03cb11b_17 : Rule := ⟨"行业主管部门", .coordination, "会同", "教育行政部门、人力资源社会保障行政部门按照行业、产业人才需求对职业教育加强指导"⟩
theorem rule_3198c03cb11b_17 (e : Evidence) :
    review check_3198c03cb11b_17 e = .met ↔ fulfilled check_3198c03cb11b_17 e :=
  met_iff check_3198c03cb11b_17 e
example : tests check_3198c03cb11b_17 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28d543f026b8
原文节选
第三十一条（节选）　县级以上地方人民政府教育行政部门、人力资源社会保障行政部门应当鼓励和支持普通中小学、普通高等学校因地制宜，
鼓励支持职责核对
-/
def check_3198c03cb11b_31 : Rule := ⟨"县级以上地方人民政府教育行政部门、人力资源社会保障行政部门", .combined, "鼓励和支持", "普通中小学、普通高等学校因地制宜"⟩
theorem rule_3198c03cb11b_31 (e : Evidence) :
    review check_3198c03cb11b_31 e = .met ↔ fulfilled check_3198c03cb11b_31 e :=
  met_iff check_3198c03cb11b_31 e
example : tests check_3198c03cb11b_31 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28d543f026b8
原文节选
第四十九条（节选）　县级以上地方人民政府应当统筹职业教育和人力资源开发的规模、结构和层次，
统筹职责核对
-/
def check_3198c03cb11b_49 : Rule := ⟨"县级以上地方人民政府", .coordination, "统筹", "职业教育和人力资源开发的规模、结构和层次"⟩
theorem rule_3198c03cb11b_49 (e : Evidence) :
    review check_3198c03cb11b_49 e = .met ↔ fulfilled check_3198c03cb11b_49 e :=
  met_iff check_3198c03cb11b_49 e
example : tests check_3198c03cb11b_49 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28d543f026b8
原文节选
第六十五条（节选）　地方各级人民政府应当支持举办面向农村的职业教育，
支持职责核对
-/
def check_3198c03cb11b_65 : Rule := ⟨"地方各级人民政府", .assistance, "支持", "举办面向农村的职业教育"⟩
theorem rule_3198c03cb11b_65 (e : Evidence) :
    review check_3198c03cb11b_65 e = .met ↔ fulfilled check_3198c03cb11b_65 e :=
  met_iff check_3198c03cb11b_65 e
example : tests check_3198c03cb11b_65 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省航道条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9c126155153
原文节选
第十六条（节选）　航道建设应当统筹融入流域发展布局，
统筹职责核对
-/
def check_ffaa3a4b6ce0_16 : Rule := ⟨"航道建设", .coordination, "统筹", "融入流域发展布局"⟩
theorem rule_ffaa3a4b6ce0_16 (e : Evidence) :
    review check_ffaa3a4b6ce0_16 e = .met ↔ fulfilled check_ffaa3a4b6ce0_16 e :=
  met_iff check_ffaa3a4b6ce0_16 e
example : tests check_ffaa3a4b6ce0_16 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9243ead6950
原文节选
第十三条（节选）　县级以上地方人民政府财政部门和有关部门应当协同推进财会监督工作，
协同职责核对
-/
def check_5fe52c96f18d_13 : Rule := ⟨"县级以上地方人民政府财政部门和有关部门", .coordination, "协同", "推进财会监督工作"⟩
theorem rule_5fe52c96f18d_13 (e : Evidence) :
    review check_5fe52c96f18d_13 e = .met ↔ fulfilled check_5fe52c96f18d_13 e :=
  met_iff check_5fe52c96f18d_13 e
example : tests check_5fe52c96f18d_13 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9243ead6950
原文节选
第十九条（节选）　监督对象应当配合县级以上地方人民政府财政部门和有关部门依法依规开展的财会监督工作，
配合职责核对
-/
def check_5fe52c96f18d_19 : Rule := ⟨"监督对象", .assistance, "配合", "县级以上地方人民政府财政部门和有关部门依法依规开展的财会监督工作"⟩
theorem rule_5fe52c96f18d_19 (e : Evidence) :
    review check_5fe52c96f18d_19 e = .met ↔ fulfilled check_5fe52c96f18d_19 e :=
  met_iff check_5fe52c96f18d_19 e
example : tests check_5fe52c96f18d_19 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省财政收支审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873f14c31e3
原文节选
第十五条（节选）　县级以上地方人民政府应当听取审计机关对预算执行和其他财政收支审计工作情况的汇报，
听取职责核对
-/
def check_1efee7485f97_15 : Rule := ⟨"县级以上地方人民政府", .procedure, "听取", "审计机关对预算执行和其他财政收支审计工作情况的汇报"⟩
theorem rule_1efee7485f97_15 (e : Evidence) :
    review check_1efee7485f97_15 e = .met ↔ fulfilled check_1efee7485f97_15 e :=
  met_iff check_1efee7485f97_15 e
example : tests check_1efee7485f97_15 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd7bac984ed2
原文节选
第四十二条（节选）　广播、电视、报刊、网络等媒体应当加强质量促进宣传和舆论监督，
加强工作力度核对
-/
def check_c52b15759124_42 : Rule := ⟨"广播、电视、报刊、网络等媒体", .strengthen, "加强", "质量促进宣传和舆论监督"⟩
theorem rule_c52b15759124_42 (e : Evidence) :
    review check_c52b15759124_42 e = .met ↔ fulfilled check_c52b15759124_42 e :=
  met_iff check_c52b15759124_42 e
example : tests check_c52b15759124_42 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4510374670
原文节选
第四条（节选）　省人民政府、泸州市及合江县、叙永县、古蔺县人民政府（以下称赤水河流域县级以上地方人民政府）应当加强对赤水河流域保护工作的领导，
加强工作力度核对
-/
def check_f328f43bb027_4 : Rule := ⟨"省人民政府、泸州市及合江县、叙永县、古蔺县人民政府（以下称赤水河流域县级以上地方人民政府）", .strengthen, "加强", "对赤水河流域保护工作的领导"⟩
theorem rule_f328f43bb027_4 (e : Evidence) :
    review check_f328f43bb027_4 e = .met ↔ fulfilled check_f328f43bb027_4 e :=
  met_iff check_f328f43bb027_4 e
example : tests check_f328f43bb027_4 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c8b47b731a6
原文节选
第六条（节选）　省人民政府发展改革、交通运输等部门应当统筹全省通用航空与公共运输航空的协调发展。
统筹职责核对
-/
def check_1cce285f864f_6 : Rule := ⟨"省人民政府发展改革、交通运输等部门", .coordination, "统筹", "全省通用航空与公共运输航空的协调发展"⟩
theorem rule_1cce285f864f_6 (e : Evidence) :
    review check_1cce285f864f_6 e = .met ↔ fulfilled check_1cce285f864f_6 e :=
  met_iff check_1cce285f864f_6 e
example : tests check_1cce285f864f_6 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c8b47b731a6
原文节选
第七条（节选）　省人民政府发展改革、经济和信息化、文化和旅游等部门和相关市（州）、县（市、区）人民政府应当推动通用航空与旅游、互联网、创意经济相融合，
推动职责核对
-/
def check_1cce285f864f_7 : Rule := ⟨"省人民政府发展改革、经济和信息化、文化和旅游等部门和相关市（州）、县（市、区）人民政府", .promotion, "推动", "通用航空与旅游、互联网、创意经济相融合"⟩
theorem rule_1cce285f864f_7 (e : Evidence) :
    review check_1cce285f864f_7 e = .met ↔ fulfilled check_1cce285f864f_7 e :=
  met_iff check_1cce285f864f_7 e
example : tests check_1cce285f864f_7 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c8b47b731a6
原文节选
第二十九条（节选）　省低空空域协同管理机构应当统筹全省通用航空低空空域需求，
统筹职责核对
-/
def check_1cce285f864f_29 : Rule := ⟨"省低空空域协同管理机构", .coordination, "统筹", "全省通用航空低空空域需求"⟩
theorem rule_1cce285f864f_29 (e : Evidence) :
    review check_1cce285f864f_29 e = .met ↔ fulfilled check_1cce285f864f_29 e :=
  met_iff check_1cce285f864f_29 e
example : tests check_1cce285f864f_29 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c840ae5658fb
原文节选
第四十一条（节选）　铁路沿线县（市、区）、乡（镇）人民政府、街道办事处应当会同铁路运输企业建立铁路安全环境治理双段长责任制，
会同职责核对
-/
def check_48c372b2187b_41 : Rule := ⟨"铁路沿线县（市、区）、乡（镇）人民政府、街道办事处", .coordination, "会同", "铁路运输企业建立铁路安全环境治理双段长责任制"⟩
theorem rule_48c372b2187b_41 (e : Evidence) :
    review check_48c372b2187b_41 e = .met ↔ fulfilled check_48c372b2187b_41 e :=
  met_iff check_48c372b2187b_41 e
example : tests check_48c372b2187b_41 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c840ae5658fb
原文节选
第四十六条（节选）　铁路安全管理应当强化相邻省（市）协同联动，
加强工作力度核对
-/
def check_48c372b2187b_46 : Rule := ⟨"铁路安全管理", .strengthen, "强化", "相邻省（市）协同联动"⟩
theorem rule_48c372b2187b_46 (e : Evidence) :
    review check_48c372b2187b_46 e = .met ↔ fulfilled check_48c372b2187b_46 e :=
  met_iff check_48c372b2187b_46 e
example : tests check_48c372b2187b_46 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3
原文节选
第六十一条（节选）　编制地震灾后恢复重建规划，应当征求有关部门、单位、专家和公众特别是地震灾区受灾人员的意见；
征求职责核对
-/
def check_e6dde9287e30_61 : Rule := ⟨"编制地震灾后恢复重建规划，", .procedure, "征求", "有关部门、单位、专家和公众特别是地震灾区受灾人员的意见"⟩
theorem rule_e6dde9287e30_61 (e : Evidence) :
    review check_e6dde9287e30_61 e = .met ↔ fulfilled check_e6dde9287e30_61 e :=
  met_iff check_e6dde9287e30_61 e
example : tests check_e6dde9287e30_61 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128286d506b39
原文节选
第五十三条（节选）　非物质文化遗产专项保护规划应当征求特定区域内的居民意见，
征求职责核对
-/
def check_250e377c926c_53 : Rule := ⟨"非物质文化遗产专项保护规划", .procedure, "征求", "特定区域内的居民意见"⟩
theorem rule_250e377c926c_53 (e : Evidence) :
    review check_250e377c926c_53 e = .met ↔ fulfilled check_250e377c926c_53 e :=
  met_iff check_250e377c926c_53 e
example : tests check_250e377c926c_53 =
    [.pending, .pending, .pending, .pending, .pending, .met, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《四川省非税收入征收管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128248ca366ce
原文节选
第三十四条（节选）　财政、发展改革、审计、监察等部门和人民银行应当加强对非税收入征收管理的监督检查，
加强工作力度核对
-/
def check_9285a0a8458d_34 : Rule := ⟨"财政、发展改革、审计、监察等部门和人民银行", .strengthen, "加强", "对非税收入征收管理的监督检查"⟩
theorem rule_9285a0a8458d_34 (e : Evidence) :
    review check_9285a0a8458d_34 e = .met ↔ fulfilled check_9285a0a8458d_34 e :=
  met_iff check_9285a0a8458d_34 e
example : tests check_9285a0a8458d_34 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宜宾三江新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7d3c6f488c
原文节选
第十一条（节选）　三江新区管委会应当加强对上述机构的统筹协调。
加强工作力度核对
-/
def check_0f9fd624a703_11 : Rule := ⟨"三江新区管委会", .strengthen, "加强", "对上述机构的统筹协调"⟩
theorem rule_0f9fd624a703_11 (e : Evidence) :
    review check_0f9fd624a703_11 e = .met ↔ fulfilled check_0f9fd624a703_11 e :=
  met_iff check_0f9fd624a703_11 e
example : tests check_0f9fd624a703_11 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宜宾三江新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7d3c6f488c
原文节选
第十六条（节选）　三江新区应当推进以人为核心的新型城镇化建设，
推进职责核对
-/
def check_0f9fd624a703_16 : Rule := ⟨"三江新区", .promotion, "推进", "以人为核心的新型城镇化建设"⟩
theorem rule_0f9fd624a703_16 (e : Evidence) :
    review check_0f9fd624a703_16 e = .met ↔ fulfilled check_0f9fd624a703_16 e :=
  met_iff check_0f9fd624a703_16 e
example : tests check_0f9fd624a703_16 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宜宾三江新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7d3c6f488c
原文节选
第二十条（节选）　三江新区应当推进知识产权保护，
推进职责核对
-/
def check_0f9fd624a703_20 : Rule := ⟨"三江新区", .promotion, "推进", "知识产权保护"⟩
theorem rule_0f9fd624a703_20 (e : Evidence) :
    review check_0f9fd624a703_20 e = .met ↔ fulfilled check_0f9fd624a703_20 e :=
  met_iff check_0f9fd624a703_20 e
example : tests check_0f9fd624a703_20 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宜宾三江新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7d3c6f488c
原文节选
第二十二条（节选）　三江新区应当推进大学城、科创城建设，
推进职责核对
-/
def check_0f9fd624a703_22 : Rule := ⟨"三江新区", .promotion, "推进", "大学城、科创城建设"⟩
theorem rule_0f9fd624a703_22 (e : Evidence) :
    review check_0f9fd624a703_22 e = .met ↔ fulfilled check_0f9fd624a703_22 e :=
  met_iff check_0f9fd624a703_22 e
example : tests check_0f9fd624a703_22 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宜宾三江新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7d3c6f488c
原文节选
第二十四条（节选）　三江新区应当支持重点企业联合高校和院所共建创新联合体，
支持职责核对
-/
def check_0f9fd624a703_24 : Rule := ⟨"三江新区", .assistance, "支持", "重点企业联合高校和院所共建创新联合体"⟩
theorem rule_0f9fd624a703_24 (e : Evidence) :
    review check_0f9fd624a703_24 e = .met ↔ fulfilled check_0f9fd624a703_24 e :=
  met_iff check_0f9fd624a703_24 e
example : tests check_0f9fd624a703_24 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宜宾三江新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7d3c6f488c
原文节选
第二十五条（节选）　省人民政府及其有关部门应当支持三江新区在人才分类评价、职称评审、岗位管理、薪酬待遇等方面探索试点。
支持职责核对
-/
def check_0f9fd624a703_25 : Rule := ⟨"省人民政府及其有关部门", .assistance, "支持", "三江新区在人才分类评价、职称评审、岗位管理、薪酬待遇等方面探索试点"⟩
theorem rule_0f9fd624a703_25 (e : Evidence) :
    review check_0f9fd624a703_25 e = .met ↔ fulfilled check_0f9fd624a703_25 e :=
  met_iff check_0f9fd624a703_25 e
example : tests check_0f9fd624a703_25 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宜宾三江新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7d3c6f488c
原文节选
第三十八条（节选）　三江新区应当统筹推进水资源、水环境、水生态治理，
统筹推进职责核对
-/
def check_0f9fd624a703_38 : Rule := ⟨"三江新区", .combined, "统筹推进", "水资源、水环境、水生态治理"⟩
theorem rule_0f9fd624a703_38 (e : Evidence) :
    review check_0f9fd624a703_38 e = .met ↔ fulfilled check_0f9fd624a703_38 e :=
  met_iff check_0f9fd624a703_38 e
example : tests check_0f9fd624a703_38 =
    [.pending, .pending, .pending, .pending, .pending, .pending, .met, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宜宾三江新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7d3c6f488c
原文节选
第四十三条（节选）　三江新区应当加强现代公共法律服务体系建设，
加强工作力度核对
-/
def check_0f9fd624a703_43 : Rule := ⟨"三江新区", .strengthen, "加强", "现代公共法律服务体系建设"⟩
theorem rule_0f9fd624a703_43 (e : Evidence) :
    review check_0f9fd624a703_43 e = .met ↔ fulfilled check_0f9fd624a703_43 e :=
  met_iff check_0f9fd624a703_43 e
example : tests check_0f9fd624a703_43 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《宜宾三江新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7d3c6f488c
原文节选
第四十四条（节选）　三江新区应当统筹发展和安全，
统筹职责核对
-/
def check_0f9fd624a703_44 : Rule := ⟨"三江新区", .coordination, "统筹", "发展和安全"⟩
theorem rule_0f9fd624a703_44 (e : Evidence) :
    review check_0f9fd624a703_44 e = .met ↔ fulfilled check_0f9fd624a703_44 e :=
  met_iff check_0f9fd624a703_44 e
example : tests check_0f9fd624a703_44 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第十三条（节选）　东部新区管委会应当加强对上述机构的统筹协调。
加强工作力度核对
-/
def check_422eb1c415b2_13 : Rule := ⟨"东部新区管委会", .strengthen, "加强", "对上述机构的统筹协调"⟩
theorem rule_422eb1c415b2_13 (e : Evidence) :
    review check_422eb1c415b2_13 e = .met ↔ fulfilled check_422eb1c415b2_13 e :=
  met_iff check_422eb1c415b2_13 e
example : tests check_422eb1c415b2_13 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第二十一条（节选）　东部新区应当推进科技创新体系建设，
推进职责核对
-/
def check_422eb1c415b2_21 : Rule := ⟨"东部新区", .promotion, "推进", "科技创新体系建设"⟩
theorem rule_422eb1c415b2_21 (e : Evidence) :
    review check_422eb1c415b2_21 e = .met ↔ fulfilled check_422eb1c415b2_21 e :=
  met_iff check_422eb1c415b2_21 e
example : tests check_422eb1c415b2_21 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第二十三条（节选）　东部新区应当强化企业科技创新主体地位，
加强工作力度核对
-/
def check_422eb1c415b2_23 : Rule := ⟨"东部新区", .strengthen, "强化", "企业科技创新主体地位"⟩
theorem rule_422eb1c415b2_23 (e : Evidence) :
    review check_422eb1c415b2_23 e = .met ↔ fulfilled check_422eb1c415b2_23 e :=
  met_iff check_422eb1c415b2_23 e
example : tests check_422eb1c415b2_23 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第二十六条（节选）　东部新区应当加强知识产权侵权预警和风险防范工作，
加强工作力度核对
-/
def check_422eb1c415b2_26 : Rule := ⟨"东部新区", .strengthen, "加强", "知识产权侵权预警和风险防范工作"⟩
theorem rule_422eb1c415b2_26 (e : Evidence) :
    review check_422eb1c415b2_26 e = .met ↔ fulfilled check_422eb1c415b2_26 e :=
  met_iff check_422eb1c415b2_26 e
example : tests check_422eb1c415b2_26 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第四十四条（节选）　东部新区应当加强龙泉山城市森林公园保护和森林植被修复，
加强工作力度核对
-/
def check_422eb1c415b2_44 : Rule := ⟨"东部新区", .strengthen, "加强", "龙泉山城市森林公园保护和森林植被修复"⟩
theorem rule_422eb1c415b2_44 (e : Evidence) :
    review check_422eb1c415b2_44 e = .met ↔ fulfilled check_422eb1c415b2_44 e :=
  met_iff check_422eb1c415b2_44 e
example : tests check_422eb1c415b2_44 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第四十九条（节选）　东部新区应当推动医疗卫生、文化体育、教育、托育、养老等城乡公共服务扩容提质和基础设施均衡配置，
推动职责核对
-/
def check_422eb1c415b2_49 : Rule := ⟨"东部新区", .promotion, "推动", "医疗卫生、文化体育、教育、托育、养老等城乡公共服务扩容提质和基础设施均衡配置"⟩
theorem rule_422eb1c415b2_49 (e : Evidence) :
    review check_422eb1c415b2_49 e = .met ↔ fulfilled check_422eb1c415b2_49 e :=
  met_iff check_422eb1c415b2_49 e
example : tests check_422eb1c415b2_49 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第五十条（节选）　东部新区应当加强政务服务体制机制创新，
加强工作力度核对
-/
def check_422eb1c415b2_50 : Rule := ⟨"东部新区", .strengthen, "加强", "政务服务体制机制创新"⟩
theorem rule_422eb1c415b2_50 (e : Evidence) :
    review check_422eb1c415b2_50 e = .met ↔ fulfilled check_422eb1c415b2_50 e :=
  met_iff check_422eb1c415b2_50 e
example : tests check_422eb1c415b2_50 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第五十四条（节选）　东部新区应当加强省级教育综合改革试验区建设，
加强工作力度核对
-/
def check_422eb1c415b2_54 : Rule := ⟨"东部新区", .strengthen, "加强", "省级教育综合改革试验区建设"⟩
theorem rule_422eb1c415b2_54 (e : Evidence) :
    review check_422eb1c415b2_54 e = .met ↔ fulfilled check_422eb1c415b2_54 e :=
  met_iff check_422eb1c415b2_54 e
example : tests check_422eb1c415b2_54 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第五十八条（节选）　东部新区应当强化党建引领社会治理体系和治理能力建设，
加强工作力度核对
-/
def check_422eb1c415b2_58 : Rule := ⟨"东部新区", .strengthen, "强化", "党建引领社会治理体系和治理能力建设"⟩
theorem rule_422eb1c415b2_58 (e : Evidence) :
    review check_422eb1c415b2_58 e = .met ↔ fulfilled check_422eb1c415b2_58 e :=
  met_iff check_422eb1c415b2_58 e
example : tests check_422eb1c415b2_58 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第五十九条（节选）　东部新区应当推动城市基础设施智能化改造，
推动职责核对
-/
def check_422eb1c415b2_59 : Rule := ⟨"东部新区", .promotion, "推动", "城市基础设施智能化改造"⟩
theorem rule_422eb1c415b2_59 (e : Evidence) :
    review check_422eb1c415b2_59 e = .met ↔ fulfilled check_422eb1c415b2_59 e :=
  met_iff check_422eb1c415b2_59 e
example : tests check_422eb1c415b2_59 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第六十一条（节选）　东部新区应当加强公共法律服务实体、热线、网络平台建设，
加强工作力度核对
-/
def check_422eb1c415b2_61 : Rule := ⟨"东部新区", .strengthen, "加强", "公共法律服务实体、热线、网络平台建设"⟩
theorem rule_422eb1c415b2_61 (e : Evidence) :
    review check_422eb1c415b2_61 e = .met ↔ fulfilled check_422eb1c415b2_61 e :=
  met_iff check_422eb1c415b2_61 e
example : tests check_422eb1c415b2_61 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .incomplete, .pending, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

/- 《成都国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ed8b84b749e7
原文节选
第十三条（节选）　示范区应当引导产业结构向低碳、循环、集约方向发展，
引导职责核对
-/
def check_98d30541d00d_13 : Rule := ⟨"示范区", .promotion, "引导", "产业结构向低碳、循环、集约方向发展"⟩
theorem rule_98d30541d00d_13 (e : Evidence) :
    review check_98d30541d00d_13 e = .met ↔ fulfilled check_98d30541d00d_13 e :=
  met_iff check_98d30541d00d_13 e
example : tests check_98d30541d00d_13 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .met, .met, .outside, .wrongTask, .missing, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

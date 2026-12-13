import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《吉林伊通火山群国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016850625e340c86
原文节选
第十六条（节选）　任何单位和个人，不得移动和破坏保护区界限标志、宣传标牌和各种设施。
禁止事项正反记录核对
-/
def check_812a4f9f750c_16 : Rule :=
  ⟨"任何单位和个人，", .ban, "移动和破坏保护区界限标志、宣传标牌和各种设施"⟩
theorem rule_812a4f9f750c_16 (e : Evidence) :
    (review check_812a4f9f750c_16 e = present check_812a4f9f750c_16.mode ↔ eligible check_812a4f9f750c_16 e ∧
      e.confirms check_812a4f9f750c_16.conduct = .yes ∧ e.refutes check_812a4f9f750c_16.conduct = .no) ∧
    (review check_812a4f9f750c_16 e = absent check_812a4f9f750c_16.mode ↔ eligible check_812a4f9f750c_16 e ∧
      e.confirms check_812a4f9f750c_16.conduct = .no ∧ e.refutes check_812a4f9f750c_16.conduct = .yes) ∧
    (review check_812a4f9f750c_16 e = .conflict ↔ eligible check_812a4f9f750c_16 e ∧
      e.confirms check_812a4f9f750c_16.conduct = .yes ∧ e.refutes check_812a4f9f750c_16.conduct = .yes) :=
  outcomes check_812a4f9f750c_16 e
example : tests check_812a4f9f750c_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省乡镇和街道综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81feafe11a0a
原文节选
第四十四条（节选）　乡镇和街道综合行政执法工作应当自觉接受人大监督、民主监督、行政监督、司法监督以及群众监督、舆论监督等各方面监督。
应为事项正反记录核对
-/
def check_d04c90d55be5_44 : Rule :=
  ⟨"乡镇和街道综合行政执法工作", .duty, "自觉接受人大监督、民主监督、行政监督、司法监督以及群众监督、舆论监督等各方面监督"⟩
theorem rule_d04c90d55be5_44 (e : Evidence) :
    (review check_d04c90d55be5_44 e = present check_d04c90d55be5_44.mode ↔ eligible check_d04c90d55be5_44 e ∧
      e.confirms check_d04c90d55be5_44.conduct = .yes ∧ e.refutes check_d04c90d55be5_44.conduct = .no) ∧
    (review check_d04c90d55be5_44 e = absent check_d04c90d55be5_44.mode ↔ eligible check_d04c90d55be5_44 e ∧
      e.confirms check_d04c90d55be5_44.conduct = .no ∧ e.refutes check_d04c90d55be5_44.conduct = .yes) ∧
    (review check_d04c90d55be5_44 e = .conflict ↔ eligible check_d04c90d55be5_44 e ∧
      e.confirms check_d04c90d55be5_44.conduct = .yes ∧ e.refutes check_d04c90d55be5_44.conduct = .yes) :=
  outcomes check_d04c90d55be5_44 e
example : tests check_d04c90d55be5_44 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabdefa74129
原文节选
第三十六条（节选）　必要时，可以随时召开。
可选事项正反记录核对
-/
def check_3f7a809d3a08_36 : Rule :=
  ⟨"必要时，", .choice, "随时召开"⟩
theorem rule_3f7a809d3a08_36 (e : Evidence) :
    (review check_3f7a809d3a08_36 e = present check_3f7a809d3a08_36.mode ↔ eligible check_3f7a809d3a08_36 e ∧
      e.confirms check_3f7a809d3a08_36.conduct = .yes ∧ e.refutes check_3f7a809d3a08_36.conduct = .no) ∧
    (review check_3f7a809d3a08_36 e = absent check_3f7a809d3a08_36.mode ↔ eligible check_3f7a809d3a08_36 e ∧
      e.confirms check_3f7a809d3a08_36.conduct = .no ∧ e.refutes check_3f7a809d3a08_36.conduct = .yes) ∧
    (review check_3f7a809d3a08_36 e = .conflict ↔ eligible check_3f7a809d3a08_36 e ∧
      e.confirms check_3f7a809d3a08_36.conduct = .yes ∧ e.refutes check_3f7a809d3a08_36.conduct = .yes) :=
  outcomes check_3f7a809d3a08_36 e
example : tests check_3f7a809d3a08_36 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f0470d7a017b
原文节选
第二十四条（节选）　承办单位应当区别不同情况，将办理代表建议、批评和意见的结果答复代表。
应为事项正反记录核对
-/
def check_94d34cf9a1e6_24 : Rule :=
  ⟨"承办单位", .duty, "区别不同情况，将办理代表建议、批评和意见的结果答复代表"⟩
theorem rule_94d34cf9a1e6_24 (e : Evidence) :
    (review check_94d34cf9a1e6_24 e = present check_94d34cf9a1e6_24.mode ↔ eligible check_94d34cf9a1e6_24 e ∧
      e.confirms check_94d34cf9a1e6_24.conduct = .yes ∧ e.refutes check_94d34cf9a1e6_24.conduct = .no) ∧
    (review check_94d34cf9a1e6_24 e = absent check_94d34cf9a1e6_24.mode ↔ eligible check_94d34cf9a1e6_24 e ∧
      e.confirms check_94d34cf9a1e6_24.conduct = .no ∧ e.refutes check_94d34cf9a1e6_24.conduct = .yes) ∧
    (review check_94d34cf9a1e6_24 e = .conflict ↔ eligible check_94d34cf9a1e6_24 e ∧
      e.confirms check_94d34cf9a1e6_24.conduct = .yes ∧ e.refutes check_94d34cf9a1e6_24.conduct = .yes) :=
  outcomes check_94d34cf9a1e6_24 e
example : tests check_94d34cf9a1e6_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bee08b33950
原文节选
第六条（节选）　必要时，可以随时召开。
可选事项正反记录核对
-/
def check_896b435b3e96_6 : Rule :=
  ⟨"必要时，", .choice, "随时召开"⟩
theorem rule_896b435b3e96_6 (e : Evidence) :
    (review check_896b435b3e96_6 e = present check_896b435b3e96_6.mode ↔ eligible check_896b435b3e96_6 e ∧
      e.confirms check_896b435b3e96_6.conduct = .yes ∧ e.refutes check_896b435b3e96_6.conduct = .no) ∧
    (review check_896b435b3e96_6 e = absent check_896b435b3e96_6.mode ↔ eligible check_896b435b3e96_6 e ∧
      e.confirms check_896b435b3e96_6.conduct = .no ∧ e.refutes check_896b435b3e96_6.conduct = .yes) ∧
    (review check_896b435b3e96_6 e = .conflict ↔ eligible check_896b435b3e96_6 e ∧
      e.confirms check_896b435b3e96_6.conduct = .yes ∧ e.refutes check_896b435b3e96_6.conduct = .yes) :=
  outcomes check_896b435b3e96_6 e
example : tests check_896b435b3e96_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bee08b33950
原文节选
第二十八条（节选）　在专门委员会会议上答复的，主任会议认为必要时，可以将答复质询案的情况报告印发常务委员会会议。
可选事项正反记录核对
-/
def check_896b435b3e96_28 : Rule :=
  ⟨"在专门委员会会议上答复的，主任会议认为必要时，", .choice, "将答复质询案的情况报告印发常务委员会会议"⟩
theorem rule_896b435b3e96_28 (e : Evidence) :
    (review check_896b435b3e96_28 e = present check_896b435b3e96_28.mode ↔ eligible check_896b435b3e96_28 e ∧
      e.confirms check_896b435b3e96_28.conduct = .yes ∧ e.refutes check_896b435b3e96_28.conduct = .no) ∧
    (review check_896b435b3e96_28 e = absent check_896b435b3e96_28.mode ↔ eligible check_896b435b3e96_28 e ∧
      e.confirms check_896b435b3e96_28.conduct = .no ∧ e.refutes check_896b435b3e96_28.conduct = .yes) ∧
    (review check_896b435b3e96_28 e = .conflict ↔ eligible check_896b435b3e96_28 e ∧
      e.confirms check_896b435b3e96_28.conduct = .yes ∧ e.refutes check_896b435b3e96_28.conduct = .yes) :=
  outcomes check_896b435b3e96_28 e
example : tests check_896b435b3e96_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省人民代表大会常务委员会批准民族自治地方自治条例和单行条例工作程序的规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301975dd01e807091
原文节选
第十二条（节选）　省人大常委会会议审议报请批准的自治条例、单行条例时，省人大民族侨务外事委员会和报请批准的民族自治地方人员应当列席会议，听取意见，回答询问。
应为事项正反记录核对
-/
def check_43fe1e81f13c_12 : Rule :=
  ⟨"省人大常委会会议审议报请批准的自治条例、单行条例时，省人大民族侨务外事委员会和报请批准的民族自治地方人员", .duty, "列席会议，听取意见，回答询问"⟩
theorem rule_43fe1e81f13c_12 (e : Evidence) :
    (review check_43fe1e81f13c_12 e = present check_43fe1e81f13c_12.mode ↔ eligible check_43fe1e81f13c_12 e ∧
      e.confirms check_43fe1e81f13c_12.conduct = .yes ∧ e.refutes check_43fe1e81f13c_12.conduct = .no) ∧
    (review check_43fe1e81f13c_12 e = absent check_43fe1e81f13c_12.mode ↔ eligible check_43fe1e81f13c_12 e ∧
      e.confirms check_43fe1e81f13c_12.conduct = .no ∧ e.refutes check_43fe1e81f13c_12.conduct = .yes) ∧
    (review check_43fe1e81f13c_12 e = .conflict ↔ eligible check_43fe1e81f13c_12 e ∧
      e.confirms check_43fe1e81f13c_12.conduct = .yes ∧ e.refutes check_43fe1e81f13c_12.conduct = .yes) :=
  outcomes check_43fe1e81f13c_12 e
example : tests check_43fe1e81f13c_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第二十二条（节选）　省人民代表大会举行会议的时候，会议秘书处和有关代表团应当为少数民族代表准备必要的翻译。
应为事项正反记录核对
-/
def check_d63fdf5fb53d_22 : Rule :=
  ⟨"省人民代表大会举行会议的时候，会议秘书处和有关代表团", .duty, "为少数民族代表准备必要的翻译"⟩
theorem rule_d63fdf5fb53d_22 (e : Evidence) :
    (review check_d63fdf5fb53d_22 e = present check_d63fdf5fb53d_22.mode ↔ eligible check_d63fdf5fb53d_22 e ∧
      e.confirms check_d63fdf5fb53d_22.conduct = .yes ∧ e.refutes check_d63fdf5fb53d_22.conduct = .no) ∧
    (review check_d63fdf5fb53d_22 e = absent check_d63fdf5fb53d_22.mode ↔ eligible check_d63fdf5fb53d_22 e ∧
      e.confirms check_d63fdf5fb53d_22.conduct = .no ∧ e.refutes check_d63fdf5fb53d_22.conduct = .yes) ∧
    (review check_d63fdf5fb53d_22 e = .conflict ↔ eligible check_d63fdf5fb53d_22 e ∧
      e.confirms check_d63fdf5fb53d_22.conduct = .yes ∧ e.refutes check_d63fdf5fb53d_22.conduct = .yes) :=
  outcomes check_d63fdf5fb53d_22 e
example : tests check_d63fdf5fb53d_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第五十六条（节选）　各代表团审议议案和有关报告的时候，有关部门应当派负责人员到会听取意见，回答代表提出的询问。
应为事项正反记录核对
-/
def check_d63fdf5fb53d_56 : Rule :=
  ⟨"各代表团审议议案和有关报告的时候，有关部门", .duty, "派负责人员到会听取意见，回答代表提出的询问"⟩
theorem rule_d63fdf5fb53d_56 (e : Evidence) :
    (review check_d63fdf5fb53d_56 e = present check_d63fdf5fb53d_56.mode ↔ eligible check_d63fdf5fb53d_56 e ∧
      e.confirms check_d63fdf5fb53d_56.conduct = .yes ∧ e.refutes check_d63fdf5fb53d_56.conduct = .no) ∧
    (review check_d63fdf5fb53d_56 e = absent check_d63fdf5fb53d_56.mode ↔ eligible check_d63fdf5fb53d_56 e ∧
      e.confirms check_d63fdf5fb53d_56.conduct = .no ∧ e.refutes check_d63fdf5fb53d_56.conduct = .yes) ∧
    (review check_d63fdf5fb53d_56 e = .conflict ↔ eligible check_d63fdf5fb53d_56 e ∧
      e.confirms check_d63fdf5fb53d_56.conduct = .yes ∧ e.refutes check_d63fdf5fb53d_56.conduct = .yes) :=
  outcomes check_d63fdf5fb53d_56 e
example : tests check_d63fdf5fb53d_56 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c148ac9e0569
原文节选
第二十九条（节选）　工资集体合同应当由协商主体、协议内容、协议期限、变更和中止、解除或终止的条件与程序、违约责任等部分构成。
应为事项正反记录核对
-/
def check_044effc70ce4_29 : Rule :=
  ⟨"工资集体合同", .duty, "由协商主体、协议内容、协议期限、变更和中止、解除或终止的条件与程序、违约责任等部分构成"⟩
theorem rule_044effc70ce4_29 (e : Evidence) :
    (review check_044effc70ce4_29 e = present check_044effc70ce4_29.mode ↔ eligible check_044effc70ce4_29 e ∧
      e.confirms check_044effc70ce4_29.conduct = .yes ∧ e.refutes check_044effc70ce4_29.conduct = .no) ∧
    (review check_044effc70ce4_29 e = absent check_044effc70ce4_29.mode ↔ eligible check_044effc70ce4_29 e ∧
      e.confirms check_044effc70ce4_29.conduct = .no ∧ e.refutes check_044effc70ce4_29.conduct = .yes) ∧
    (review check_044effc70ce4_29 e = .conflict ↔ eligible check_044effc70ce4_29 e ∧
      e.confirms check_044effc70ce4_29.conduct = .yes ∧ e.refutes check_044effc70ce4_29.conduct = .yes) :=
  outcomes check_044effc70ce4_29 e
example : tests check_044effc70ce4_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文节选
第八条（节选）　经营主体应当遵守法律、法规，恪守社会公德和商业道德，诚实守信、公平竞争，履行安全、质量、劳动者权益保护、消费者权益保护等方面的法定义务，在国际经贸活动中遵循国际通行规则。
应为事项正反记录核对
-/
def check_f3f86511181f_8 : Rule :=
  ⟨"经营主体", .duty, "遵守法律、法规，恪守社会公德和商业道德，诚实守信、公平竞争，履行安全、质量、劳动者权益保护、消费者权益保护等方面的法定义务，在国际经贸活动中遵循国际通行规则"⟩
theorem rule_f3f86511181f_8 (e : Evidence) :
    (review check_f3f86511181f_8 e = present check_f3f86511181f_8.mode ↔ eligible check_f3f86511181f_8 e ∧
      e.confirms check_f3f86511181f_8.conduct = .yes ∧ e.refutes check_f3f86511181f_8.conduct = .no) ∧
    (review check_f3f86511181f_8 e = absent check_f3f86511181f_8.mode ↔ eligible check_f3f86511181f_8 e ∧
      e.confirms check_f3f86511181f_8.conduct = .no ∧ e.refutes check_f3f86511181f_8.conduct = .yes) ∧
    (review check_f3f86511181f_8 e = .conflict ↔ eligible check_f3f86511181f_8 e ∧
      e.confirms check_f3f86511181f_8.conduct = .yes ∧ e.refutes check_f3f86511181f_8.conduct = .yes) :=
  outcomes check_f3f86511181f_8 e
example : tests check_f3f86511181f_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881f2e2a6f5df9
原文节选
第二十条（节选）　政府设立的研究开发机构和高等院校应当采取措施，优先向中小微企业转移科技成果，为大众创业、万众创新提供技术供给。
应为事项正反记录核对
-/
def check_4624ad00a18e_20 : Rule :=
  ⟨"政府设立的研究开发机构和高等院校", .duty, "采取措施，优先向中小微企业转移科技成果，为大众创业、万众创新提供技术供给"⟩
theorem rule_4624ad00a18e_20 (e : Evidence) :
    (review check_4624ad00a18e_20 e = present check_4624ad00a18e_20.mode ↔ eligible check_4624ad00a18e_20 e ∧
      e.confirms check_4624ad00a18e_20.conduct = .yes ∧ e.refutes check_4624ad00a18e_20.conduct = .no) ∧
    (review check_4624ad00a18e_20 e = absent check_4624ad00a18e_20.mode ↔ eligible check_4624ad00a18e_20 e ∧
      e.confirms check_4624ad00a18e_20.conduct = .no ∧ e.refutes check_4624ad00a18e_20.conduct = .yes) ∧
    (review check_4624ad00a18e_20 e = .conflict ↔ eligible check_4624ad00a18e_20 e ∧
      e.confirms check_4624ad00a18e_20.conduct = .yes ∧ e.refutes check_4624ad00a18e_20.conduct = .yes) :=
  outcomes check_4624ad00a18e_20 e
example : tests check_4624ad00a18e_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881f2e2a6f5df9
原文节选
第四十三条（节选）　鼓励单位授予科研人员可以转让的科技成果独占许可权。
可选事项正反记录核对
-/
def check_4624ad00a18e_43 : Rule :=
  ⟨"鼓励单位授予科研人员", .choice, "转让的科技成果独占许可权"⟩
theorem rule_4624ad00a18e_43 (e : Evidence) :
    (review check_4624ad00a18e_43 e = present check_4624ad00a18e_43.mode ↔ eligible check_4624ad00a18e_43 e ∧
      e.confirms check_4624ad00a18e_43.conduct = .yes ∧ e.refutes check_4624ad00a18e_43.conduct = .no) ∧
    (review check_4624ad00a18e_43 e = absent check_4624ad00a18e_43.mode ↔ eligible check_4624ad00a18e_43 e ∧
      e.confirms check_4624ad00a18e_43.conduct = .no ∧ e.refutes check_4624ad00a18e_43.conduct = .yes) ∧
    (review check_4624ad00a18e_43 e = .conflict ↔ eligible check_4624ad00a18e_43 e ∧
      e.confirms check_4624ad00a18e_43.conduct = .yes ∧ e.refutes check_4624ad00a18e_43.conduct = .yes) :=
  outcomes check_4624ad00a18e_43 e
example : tests check_4624ad00a18e_43 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500d3a7a0bf6
原文节选
第三十五条（节选）　在法定节假日和学校寒假、暑假期间，应当适当延长开放时间，并增设适合学生特点的健身项目。
应为事项正反记录核对
-/
def check_1924b68527be_35 : Rule :=
  ⟨"在法定节假日和学校寒假、暑假期间，", .duty, "适当延长开放时间，并增设适合学生特点的健身项目"⟩
theorem rule_1924b68527be_35 (e : Evidence) :
    (review check_1924b68527be_35 e = present check_1924b68527be_35.mode ↔ eligible check_1924b68527be_35 e ∧
      e.confirms check_1924b68527be_35.conduct = .yes ∧ e.refutes check_1924b68527be_35.conduct = .no) ∧
    (review check_1924b68527be_35 e = absent check_1924b68527be_35.mode ↔ eligible check_1924b68527be_35 e ∧
      e.confirms check_1924b68527be_35.conduct = .no ∧ e.refutes check_1924b68527be_35.conduct = .yes) ∧
    (review check_1924b68527be_35 e = .conflict ↔ eligible check_1924b68527be_35 e ∧
      e.confirms check_1924b68527be_35.conduct = .yes ∧ e.refutes check_1924b68527be_35.conduct = .yes) :=
  outcomes check_1924b68527be_35 e
example : tests check_1924b68527be_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500d3a7a0bf6
原文节选
第三十七条（节选）　国家机关的体育健身设施和由政府投资建设的体育专用设施，管理单位应当创造条件，利用法定节假日、假期和其他适当时间向公众开放。
应为事项正反记录核对
-/
def check_1924b68527be_37 : Rule :=
  ⟨"国家机关的体育健身设施和由政府投资建设的体育专用设施，管理单位", .duty, "创造条件，利用法定节假日、假期和其他适当时间向公众开放"⟩
theorem rule_1924b68527be_37 (e : Evidence) :
    (review check_1924b68527be_37 e = present check_1924b68527be_37.mode ↔ eligible check_1924b68527be_37 e ∧
      e.confirms check_1924b68527be_37.conduct = .yes ∧ e.refutes check_1924b68527be_37.conduct = .no) ∧
    (review check_1924b68527be_37 e = absent check_1924b68527be_37.mode ↔ eligible check_1924b68527be_37 e ∧
      e.confirms check_1924b68527be_37.conduct = .no ∧ e.refutes check_1924b68527be_37.conduct = .yes) ∧
    (review check_1924b68527be_37 e = .conflict ↔ eligible check_1924b68527be_37 e ∧
      e.confirms check_1924b68527be_37.conduct = .yes ∧ e.refutes check_1924b68527be_37.conduct = .yes) :=
  outcomes check_1924b68527be_37 e
example : tests check_1924b68527be_37 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第十四条（节选）　公路建设应当按照保护耕地、林地和湿地，节约用地的原则，充分利用现有道路，依法保护环境、保护文物古迹，防止水土流失。
应为事项正反记录核对
-/
def check_7a7bb120f123_14 : Rule :=
  ⟨"公路建设", .duty, "按照保护耕地、林地和湿地，节约用地的原则，充分利用现有道路，依法保护环境、保护文物古迹，防止水土流失"⟩
theorem rule_7a7bb120f123_14 (e : Evidence) :
    (review check_7a7bb120f123_14 e = present check_7a7bb120f123_14.mode ↔ eligible check_7a7bb120f123_14 e ∧
      e.confirms check_7a7bb120f123_14.conduct = .yes ∧ e.refutes check_7a7bb120f123_14.conduct = .no) ∧
    (review check_7a7bb120f123_14 e = absent check_7a7bb120f123_14.mode ↔ eligible check_7a7bb120f123_14 e ∧
      e.confirms check_7a7bb120f123_14.conduct = .no ∧ e.refutes check_7a7bb120f123_14.conduct = .yes) ∧
    (review check_7a7bb120f123_14 e = .conflict ↔ eligible check_7a7bb120f123_14 e ∧
      e.confirms check_7a7bb120f123_14.conduct = .yes ∧ e.refutes check_7a7bb120f123_14.conduct = .yes) :=
  outcomes check_7a7bb120f123_14 e
example : tests check_7a7bb120f123_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab0186019114101b31
原文节选
第二十四条（节选）　限高、限宽设施必须有明显标志和夜间反光标志。
应为事项正反记录核对
-/
def check_2bc483dbde76_24 : Rule :=
  ⟨"限高、限宽设施", .duty, "有明显标志和夜间反光标志"⟩
theorem rule_2bc483dbde76_24 (e : Evidence) :
    (review check_2bc483dbde76_24 e = present check_2bc483dbde76_24.mode ↔ eligible check_2bc483dbde76_24 e ∧
      e.confirms check_2bc483dbde76_24.conduct = .yes ∧ e.refutes check_2bc483dbde76_24.conduct = .no) ∧
    (review check_2bc483dbde76_24 e = absent check_2bc483dbde76_24.mode ↔ eligible check_2bc483dbde76_24 e ∧
      e.confirms check_2bc483dbde76_24.conduct = .no ∧ e.refutes check_2bc483dbde76_24.conduct = .yes) ∧
    (review check_2bc483dbde76_24 e = .conflict ↔ eligible check_2bc483dbde76_24 e ∧
      e.confirms check_2bc483dbde76_24.conduct = .yes ∧ e.refutes check_2bc483dbde76_24.conduct = .yes) :=
  outcomes check_2bc483dbde76_24 e
example : tests check_2bc483dbde76_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省农村审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319e1dd215aa
原文节选
第二十条（节选）　被审计单位和个人应当对提供的全部资料的真实性和完整性负责。
应为事项正反记录核对
-/
def check_533c0384460f_20 : Rule :=
  ⟨"被审计单位和个人", .duty, "对提供的全部资料的真实性和完整性负责"⟩
theorem rule_533c0384460f_20 (e : Evidence) :
    (review check_533c0384460f_20 e = present check_533c0384460f_20.mode ↔ eligible check_533c0384460f_20 e ∧
      e.confirms check_533c0384460f_20.conduct = .yes ∧ e.refutes check_533c0384460f_20.conduct = .no) ∧
    (review check_533c0384460f_20 e = absent check_533c0384460f_20.mode ↔ eligible check_533c0384460f_20 e ∧
      e.confirms check_533c0384460f_20.conduct = .no ∧ e.refutes check_533c0384460f_20.conduct = .yes) ∧
    (review check_533c0384460f_20 e = .conflict ↔ eligible check_533c0384460f_20 e ∧
      e.confirms check_533c0384460f_20.conduct = .yes ∧ e.refutes check_533c0384460f_20.conduct = .yes) :=
  outcomes check_533c0384460f_20 e
example : tests check_533c0384460f_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ffe121ff
原文节选
第三十五条（节选）　农村扶贫开发资金不得用于与农村扶贫开发无关的项目与支出。
禁止事项正反记录核对
-/
def check_60469e0e59da_35 : Rule :=
  ⟨"农村扶贫开发资金", .ban, "用于与农村扶贫开发无关的项目与支出"⟩
theorem rule_60469e0e59da_35 (e : Evidence) :
    (review check_60469e0e59da_35 e = present check_60469e0e59da_35.mode ↔ eligible check_60469e0e59da_35 e ∧
      e.confirms check_60469e0e59da_35.conduct = .yes ∧ e.refutes check_60469e0e59da_35.conduct = .no) ∧
    (review check_60469e0e59da_35 e = absent check_60469e0e59da_35.mode ↔ eligible check_60469e0e59da_35 e ∧
      e.confirms check_60469e0e59da_35.conduct = .no ∧ e.refutes check_60469e0e59da_35.conduct = .yes) ∧
    (review check_60469e0e59da_35 e = .conflict ↔ eligible check_60469e0e59da_35 e ∧
      e.confirms check_60469e0e59da_35.conduct = .yes ∧ e.refutes check_60469e0e59da_35.conduct = .yes) :=
  outcomes check_60469e0e59da_35 e
example : tests check_60469e0e59da_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省农村水利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128567cb115d1
原文节选
第五条（节选）　农村水利建设应当统筹兼顾，合理安排，注重经济效益、社会效益和生态效益。
应为事项正反记录核对
-/
def check_0499cfb75e65_5 : Rule :=
  ⟨"农村水利建设", .duty, "统筹兼顾，合理安排，注重经济效益、社会效益和生态效益"⟩
theorem rule_0499cfb75e65_5 (e : Evidence) :
    (review check_0499cfb75e65_5 e = present check_0499cfb75e65_5.mode ↔ eligible check_0499cfb75e65_5 e ∧
      e.confirms check_0499cfb75e65_5.conduct = .yes ∧ e.refutes check_0499cfb75e65_5.conduct = .no) ∧
    (review check_0499cfb75e65_5 e = absent check_0499cfb75e65_5.mode ↔ eligible check_0499cfb75e65_5 e ∧
      e.confirms check_0499cfb75e65_5.conduct = .no ∧ e.refutes check_0499cfb75e65_5.conduct = .yes) ∧
    (review check_0499cfb75e65_5 e = .conflict ↔ eligible check_0499cfb75e65_5 e ∧
      e.confirms check_0499cfb75e65_5.conduct = .yes ∧ e.refutes check_0499cfb75e65_5.conduct = .yes) :=
  outcomes check_0499cfb75e65_5 e
example : tests check_0499cfb75e65_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省农村水利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128567cb115d1
原文节选
第十四条（节选）　鼓励农民在自愿的基础上筹资兴办农村水利工程，有关部门应当在工程立项、设计、经营等方面给予扶持。
应为事项正反记录核对
-/
def check_0499cfb75e65_14 : Rule :=
  ⟨"鼓励农民在自愿的基础上筹资兴办农村水利工程，有关部门", .duty, "在工程立项、设计、经营等方面给予扶持"⟩
theorem rule_0499cfb75e65_14 (e : Evidence) :
    (review check_0499cfb75e65_14 e = present check_0499cfb75e65_14.mode ↔ eligible check_0499cfb75e65_14 e ∧
      e.confirms check_0499cfb75e65_14.conduct = .yes ∧ e.refutes check_0499cfb75e65_14.conduct = .no) ∧
    (review check_0499cfb75e65_14 e = absent check_0499cfb75e65_14.mode ↔ eligible check_0499cfb75e65_14 e ∧
      e.confirms check_0499cfb75e65_14.conduct = .no ∧ e.refutes check_0499cfb75e65_14.conduct = .yes) ∧
    (review check_0499cfb75e65_14 e = .conflict ↔ eligible check_0499cfb75e65_14 e ∧
      e.confirms check_0499cfb75e65_14.conduct = .yes ∧ e.refutes check_0499cfb75e65_14.conduct = .yes) :=
  outcomes check_0499cfb75e65_14 e
example : tests check_0499cfb75e65_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6de416dc1d3b
原文节选
第二十六条（节选）　理事长、理事应当由成员社选派的人员担任。
应为事项正反记录核对
-/
def check_9b3e29d2d188_26 : Rule :=
  ⟨"理事长、理事", .duty, "由成员社选派的人员担任"⟩
theorem rule_9b3e29d2d188_26 (e : Evidence) :
    (review check_9b3e29d2d188_26 e = present check_9b3e29d2d188_26.mode ↔ eligible check_9b3e29d2d188_26 e ∧
      e.confirms check_9b3e29d2d188_26.conduct = .yes ∧ e.refutes check_9b3e29d2d188_26.conduct = .no) ∧
    (review check_9b3e29d2d188_26 e = absent check_9b3e29d2d188_26.mode ↔ eligible check_9b3e29d2d188_26 e ∧
      e.confirms check_9b3e29d2d188_26.conduct = .no ∧ e.refutes check_9b3e29d2d188_26.conduct = .yes) ∧
    (review check_9b3e29d2d188_26 e = .conflict ↔ eligible check_9b3e29d2d188_26 e ∧
      e.confirms check_9b3e29d2d188_26.conduct = .yes ∧ e.refutes check_9b3e29d2d188_26.conduct = .yes) :=
  outcomes check_9b3e29d2d188_26 e
example : tests check_9b3e29d2d188_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省劳动合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6140e26fce
原文节选
第十三条（节选）　劳动合同可以约定合同生效时间。
可选事项正反记录核对
-/
def check_3d8c3a79e706_13 : Rule :=
  ⟨"劳动合同", .choice, "约定合同生效时间"⟩
theorem rule_3d8c3a79e706_13 (e : Evidence) :
    (review check_3d8c3a79e706_13 e = present check_3d8c3a79e706_13.mode ↔ eligible check_3d8c3a79e706_13 e ∧
      e.confirms check_3d8c3a79e706_13.conduct = .yes ∧ e.refutes check_3d8c3a79e706_13.conduct = .no) ∧
    (review check_3d8c3a79e706_13 e = absent check_3d8c3a79e706_13.mode ↔ eligible check_3d8c3a79e706_13 e ∧
      e.confirms check_3d8c3a79e706_13.conduct = .no ∧ e.refutes check_3d8c3a79e706_13.conduct = .yes) ∧
    (review check_3d8c3a79e706_13 e = .conflict ↔ eligible check_3d8c3a79e706_13 e ∧
      e.confirms check_3d8c3a79e706_13.conduct = .yes ∧ e.refutes check_3d8c3a79e706_13.conduct = .yes) :=
  outcomes check_3d8c3a79e706_13 e
example : tests check_3d8c3a79e706_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省劳动合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f6140e26fce
原文节选
第十四条（节选）　用人单位聘用已享受基本养老保险待遇的退休人员，应当与其签订书面聘用协议。
应为事项正反记录核对
-/
def check_3d8c3a79e706_14 : Rule :=
  ⟨"用人单位聘用已享受基本养老保险待遇的退休人员，", .duty, "与其签订书面聘用协议"⟩
theorem rule_3d8c3a79e706_14 (e : Evidence) :
    (review check_3d8c3a79e706_14 e = present check_3d8c3a79e706_14.mode ↔ eligible check_3d8c3a79e706_14 e ∧
      e.confirms check_3d8c3a79e706_14.conduct = .yes ∧ e.refutes check_3d8c3a79e706_14.conduct = .no) ∧
    (review check_3d8c3a79e706_14 e = absent check_3d8c3a79e706_14.mode ↔ eligible check_3d8c3a79e706_14 e ∧
      e.confirms check_3d8c3a79e706_14.conduct = .no ∧ e.refutes check_3d8c3a79e706_14.conduct = .yes) ∧
    (review check_3d8c3a79e706_14 e = .conflict ↔ eligible check_3d8c3a79e706_14 e ∧
      e.confirms check_3d8c3a79e706_14.conduct = .yes ∧ e.refutes check_3d8c3a79e706_14.conduct = .yes) :=
  outcomes check_3d8c3a79e706_14 e
example : tests check_3d8c3a79e706_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省博物馆条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a00851bbc4c8f
原文节选
第十二条（节选）　县级以上人民政府文物主管部门编制博物馆事业发展规划应当根据经济社会发展水平、历史文化特色、公众精神文化需求和藏品资源等，明确博物馆事业发展方向，科学确定种类、规模和布局等，充分展示本地独特的自然和历史文化资源，建立具有地方特色的博物馆体系。
应为事项正反记录核对
-/
def check_c585ace03d55_12 : Rule :=
  ⟨"县级以上人民政府文物主管部门编制博物馆事业发展规划", .duty, "根据经济社会发展水平、历史文化特色、公众精神文化需求和藏品资源等，明确博物馆事业发展方向，科学确定种类、规模和布局等，充分展示本地独特的自然和历史文化资源，建立具有地方特色的博物馆体系"⟩
theorem rule_c585ace03d55_12 (e : Evidence) :
    (review check_c585ace03d55_12 e = present check_c585ace03d55_12.mode ↔ eligible check_c585ace03d55_12 e ∧
      e.confirms check_c585ace03d55_12.conduct = .yes ∧ e.refutes check_c585ace03d55_12.conduct = .no) ∧
    (review check_c585ace03d55_12 e = absent check_c585ace03d55_12.mode ↔ eligible check_c585ace03d55_12 e ∧
      e.confirms check_c585ace03d55_12.conduct = .no ∧ e.refutes check_c585ace03d55_12.conduct = .yes) ∧
    (review check_c585ace03d55_12 e = .conflict ↔ eligible check_c585ace03d55_12 e ∧
      e.confirms check_c585ace03d55_12.conduct = .yes ∧ e.refutes check_c585ace03d55_12.conduct = .yes) :=
  outcomes check_c585ace03d55_12 e
example : tests check_c585ace03d55_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6b5023d0b4b
原文节选
第四十一条（节选）　如遇票数相等不能确定当选人时，应当就票数相等的候选人再次投票，以得票多的当选。
应为事项正反记录核对
-/
def check_b609e7393bec_41 : Rule :=
  ⟨"如遇票数相等不能确定当选人时，", .duty, "就票数相等的候选人再次投票，以得票多的当选"⟩
theorem rule_b609e7393bec_41 (e : Evidence) :
    (review check_b609e7393bec_41 e = present check_b609e7393bec_41.mode ↔ eligible check_b609e7393bec_41 e ∧
      e.confirms check_b609e7393bec_41.conduct = .yes ∧ e.refutes check_b609e7393bec_41.conduct = .no) ∧
    (review check_b609e7393bec_41 e = absent check_b609e7393bec_41.mode ↔ eligible check_b609e7393bec_41 e ∧
      e.confirms check_b609e7393bec_41.conduct = .no ∧ e.refutes check_b609e7393bec_41.conduct = .yes) ∧
    (review check_b609e7393bec_41 e = .conflict ↔ eligible check_b609e7393bec_41 e ∧
      e.confirms check_b609e7393bec_41.conduct = .yes ∧ e.refutes check_b609e7393bec_41.conduct = .yes) :=
  outcomes check_b609e7393bec_41 e
example : tests check_b609e7393bec_41 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d0189a0c9d04f0376
原文节选
第十三条（节选）　人大常委会就重大事项作出的决议、决定，有关机关应当在决议、决定规定的时间内将执行情况书面报告人大常委会。
应为事项正反记录核对
-/
def check_f34db8474072_13 : Rule :=
  ⟨"人大常委会就重大事项作出的决议、决定，有关机关", .duty, "在决议、决定规定的时间内将执行情况书面报告人大常委会"⟩
theorem rule_f34db8474072_13 (e : Evidence) :
    (review check_f34db8474072_13 e = present check_f34db8474072_13.mode ↔ eligible check_f34db8474072_13 e ∧
      e.confirms check_f34db8474072_13.conduct = .yes ∧ e.refutes check_f34db8474072_13.conduct = .no) ∧
    (review check_f34db8474072_13 e = absent check_f34db8474072_13.mode ↔ eligible check_f34db8474072_13 e ∧
      e.confirms check_f34db8474072_13.conduct = .no ∧ e.refutes check_f34db8474072_13.conduct = .yes) ∧
    (review check_f34db8474072_13 e = .conflict ↔ eligible check_f34db8474072_13 e ∧
      e.confirms check_f34db8474072_13.conduct = .yes ∧ e.refutes check_f34db8474072_13.conduct = .yes) :=
  outcomes check_f34db8474072_13 e
example : tests check_f34db8474072_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省哲学社会科学普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5f26ff2c4f26
原文节选
第七条（节选）　哲学社会科学普及活动应当依法进行。
应为事项正反记录核对
-/
def check_1496b6826732_7 : Rule :=
  ⟨"哲学社会科学普及活动", .duty, "依法进行"⟩
theorem rule_1496b6826732_7 (e : Evidence) :
    (review check_1496b6826732_7 e = present check_1496b6826732_7.mode ↔ eligible check_1496b6826732_7 e ∧
      e.confirms check_1496b6826732_7.conduct = .yes ∧ e.refutes check_1496b6826732_7.conduct = .no) ∧
    (review check_1496b6826732_7 e = absent check_1496b6826732_7.mode ↔ eligible check_1496b6826732_7 e ∧
      e.confirms check_1496b6826732_7.conduct = .no ∧ e.refutes check_1496b6826732_7.conduct = .yes) ∧
    (review check_1496b6826732_7 e = .conflict ↔ eligible check_1496b6826732_7 e ∧
      e.confirms check_1496b6826732_7.conduct = .yes ∧ e.refutes check_1496b6826732_7.conduct = .yes) :=
  outcomes check_1496b6826732_7 e
example : tests check_1496b6826732_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd5983e1e15e8
原文节选
第五条（节选）　国家通用语言文字的使用应当有利于维护国家主权和民族尊严，有利于国家统一和民族团结，有利于社会主义物质文明、政治文明和精神文明建设，有利于建设社会主义和谐社会。
应为事项正反记录核对
-/
def check_df63dd0f45c9_5 : Rule :=
  ⟨"国家通用语言文字的使用", .duty, "有利于维护国家主权和民族尊严，有利于国家统一和民族团结，有利于社会主义物质文明、政治文明和精神文明建设，有利于建设社会主义和谐社会"⟩
theorem rule_df63dd0f45c9_5 (e : Evidence) :
    (review check_df63dd0f45c9_5 e = present check_df63dd0f45c9_5.mode ↔ eligible check_df63dd0f45c9_5 e ∧
      e.confirms check_df63dd0f45c9_5.conduct = .yes ∧ e.refutes check_df63dd0f45c9_5.conduct = .no) ∧
    (review check_df63dd0f45c9_5 e = absent check_df63dd0f45c9_5.mode ↔ eligible check_df63dd0f45c9_5 e ∧
      e.confirms check_df63dd0f45c9_5.conduct = .no ∧ e.refutes check_df63dd0f45c9_5.conduct = .yes) ∧
    (review check_df63dd0f45c9_5 e = .conflict ↔ eligible check_df63dd0f45c9_5 e ∧
      e.confirms check_df63dd0f45c9_5.conduct = .yes ∧ e.refutes check_df63dd0f45c9_5.conduct = .yes) :=
  outcomes check_df63dd0f45c9_5 e
example : tests check_df63dd0f45c9_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第七条（节选）　地方立法应当从本省实际出发，体现地方特色，适应本省经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任。
应为事项正反记录核对
-/
def check_cd18224d19e5_7 : Rule :=
  ⟨"地方立法", .duty, "从本省实际出发，体现地方特色，适应本省经济社会发展和全面深化改革的要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任"⟩
theorem rule_cd18224d19e5_7 (e : Evidence) :
    (review check_cd18224d19e5_7 e = present check_cd18224d19e5_7.mode ↔ eligible check_cd18224d19e5_7 e ∧
      e.confirms check_cd18224d19e5_7.conduct = .yes ∧ e.refutes check_cd18224d19e5_7.conduct = .no) ∧
    (review check_cd18224d19e5_7 e = absent check_cd18224d19e5_7.mode ↔ eligible check_cd18224d19e5_7 e ∧
      e.confirms check_cd18224d19e5_7.conduct = .no ∧ e.refutes check_cd18224d19e5_7.conduct = .yes) ∧
    (review check_cd18224d19e5_7 e = .conflict ↔ eligible check_cd18224d19e5_7 e ∧
      e.confirms check_cd18224d19e5_7.conduct = .yes ∧ e.refutes check_cd18224d19e5_7.conduct = .yes) :=
  outcomes check_cd18224d19e5_7 e
example : tests check_cd18224d19e5_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第八条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_cd18224d19e5_8 : Rule :=
  ⟨"地方立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_cd18224d19e5_8 (e : Evidence) :
    (review check_cd18224d19e5_8 e = present check_cd18224d19e5_8.mode ↔ eligible check_cd18224d19e5_8 e ∧
      e.confirms check_cd18224d19e5_8.conduct = .yes ∧ e.refutes check_cd18224d19e5_8.conduct = .no) ∧
    (review check_cd18224d19e5_8 e = absent check_cd18224d19e5_8.mode ↔ eligible check_cd18224d19e5_8 e ∧
      e.confirms check_cd18224d19e5_8.conduct = .no ∧ e.refutes check_cd18224d19e5_8.conduct = .yes) ∧
    (review check_cd18224d19e5_8 e = .conflict ↔ eligible check_cd18224d19e5_8 e ∧
      e.confirms check_cd18224d19e5_8.conduct = .yes ∧ e.refutes check_cd18224d19e5_8.conduct = .yes) :=
  outcomes check_cd18224d19e5_8 e
example : tests check_cd18224d19e5_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第八十条（节选）　地方性法规被修改的，应当公布新的法规文本。
应为事项正反记录核对
-/
def check_cd18224d19e5_80 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的法规文本"⟩
theorem rule_cd18224d19e5_80 (e : Evidence) :
    (review check_cd18224d19e5_80 e = present check_cd18224d19e5_80.mode ↔ eligible check_cd18224d19e5_80 e ∧
      e.confirms check_cd18224d19e5_80.conduct = .yes ∧ e.refutes check_cd18224d19e5_80.conduct = .no) ∧
    (review check_cd18224d19e5_80 e = absent check_cd18224d19e5_80.mode ↔ eligible check_cd18224d19e5_80 e ∧
      e.confirms check_cd18224d19e5_80.conduct = .no ∧ e.refutes check_cd18224d19e5_80.conduct = .yes) ∧
    (review check_cd18224d19e5_80 e = .conflict ↔ eligible check_cd18224d19e5_80 e ∧
      e.confirms check_cd18224d19e5_80.conduct = .yes ∧ e.refutes check_cd18224d19e5_80.conduct = .yes) :=
  outcomes check_cd18224d19e5_80 e
example : tests check_cd18224d19e5_80 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文节选
第八条（节选）　城乡规划组织编制机关应当及时公布经依法批准的城乡规划。
应为事项正反记录核对
-/
def check_65f2c8c814b3_8 : Rule :=
  ⟨"城乡规划组织编制机关", .duty, "及时公布经依法批准的城乡规划"⟩
theorem rule_65f2c8c814b3_8 (e : Evidence) :
    (review check_65f2c8c814b3_8 e = present check_65f2c8c814b3_8.mode ↔ eligible check_65f2c8c814b3_8 e ∧
      e.confirms check_65f2c8c814b3_8.conduct = .yes ∧ e.refutes check_65f2c8c814b3_8.conduct = .no) ∧
    (review check_65f2c8c814b3_8 e = absent check_65f2c8c814b3_8.mode ↔ eligible check_65f2c8c814b3_8 e ∧
      e.confirms check_65f2c8c814b3_8.conduct = .no ∧ e.refutes check_65f2c8c814b3_8.conduct = .yes) ∧
    (review check_65f2c8c814b3_8 e = .conflict ↔ eligible check_65f2c8c814b3_8 e ∧
      e.confirms check_65f2c8c814b3_8.conduct = .yes ∧ e.refutes check_65f2c8c814b3_8.conduct = .yes) :=
  outcomes check_65f2c8c814b3_8 e
example : tests check_65f2c8c814b3_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省城市房产管理若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612851cdab1187
原文节选
第三十二条（节选）　房屋物业管理应当按照社会化、专业化的管理模式，实行业主自治管理与物业管理企业专业化管理相结合的方式，按照国家有关规定实施管理。
应为事项正反记录核对
-/
def check_3c433f1e91c9_32 : Rule :=
  ⟨"房屋物业管理", .duty, "按照社会化、专业化的管理模式，实行业主自治管理与物业管理企业专业化管理相结合的方式，按照国家有关规定实施管理"⟩
theorem rule_3c433f1e91c9_32 (e : Evidence) :
    (review check_3c433f1e91c9_32 e = present check_3c433f1e91c9_32.mode ↔ eligible check_3c433f1e91c9_32 e ∧
      e.confirms check_3c433f1e91c9_32.conduct = .yes ∧ e.refutes check_3c433f1e91c9_32.conduct = .no) ∧
    (review check_3c433f1e91c9_32 e = absent check_3c433f1e91c9_32.mode ↔ eligible check_3c433f1e91c9_32 e ∧
      e.confirms check_3c433f1e91c9_32.conduct = .no ∧ e.refutes check_3c433f1e91c9_32.conduct = .yes) ∧
    (review check_3c433f1e91c9_32 e = .conflict ↔ eligible check_3c433f1e91c9_32 e ∧
      e.confirms check_3c433f1e91c9_32.conduct = .yes ∧ e.refutes check_3c433f1e91c9_32.conduct = .yes) :=
  outcomes check_3c433f1e91c9_32 e
example : tests check_3c433f1e91c9_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c64d680f91
原文节选
第三十七条（节选）　对人民法院确认有效的调解协议，一方当事人拒绝履行或者未全部履行的，对方当事人可以依法向人民法院申请执行。
可选事项正反记录核对
-/
def check_7e9aa5386f95_37 : Rule :=
  ⟨"对人民法院确认有效的调解协议，一方当事人拒绝履行或者未全部履行的，对方当事人", .choice, "依法向人民法院申请执行"⟩
theorem rule_7e9aa5386f95_37 (e : Evidence) :
    (review check_7e9aa5386f95_37 e = present check_7e9aa5386f95_37.mode ↔ eligible check_7e9aa5386f95_37 e ∧
      e.confirms check_7e9aa5386f95_37.conduct = .yes ∧ e.refutes check_7e9aa5386f95_37.conduct = .no) ∧
    (review check_7e9aa5386f95_37 e = absent check_7e9aa5386f95_37.mode ↔ eligible check_7e9aa5386f95_37 e ∧
      e.confirms check_7e9aa5386f95_37.conduct = .no ∧ e.refutes check_7e9aa5386f95_37.conduct = .yes) ∧
    (review check_7e9aa5386f95_37 e = .conflict ↔ eligible check_7e9aa5386f95_37 e ∧
      e.confirms check_7e9aa5386f95_37.conduct = .yes ∧ e.refutes check_7e9aa5386f95_37.conduct = .yes) :=
  outcomes check_7e9aa5386f95_37 e
example : tests check_7e9aa5386f95_37 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017738cd39d242fb
原文节选
第三条（节选）　信教公民和不信教公民、信仰不同宗教的公民应当相互尊重、和睦相处。
应为事项正反记录核对
-/
def check_60fdad97aa85_3 : Rule :=
  ⟨"信教公民和不信教公民、信仰不同宗教的公民", .duty, "相互尊重、和睦相处"⟩
theorem rule_60fdad97aa85_3 (e : Evidence) :
    (review check_60fdad97aa85_3 e = present check_60fdad97aa85_3.mode ↔ eligible check_60fdad97aa85_3 e ∧
      e.confirms check_60fdad97aa85_3.conduct = .yes ∧ e.refutes check_60fdad97aa85_3.conduct = .no) ∧
    (review check_60fdad97aa85_3 e = absent check_60fdad97aa85_3.mode ↔ eligible check_60fdad97aa85_3 e ∧
      e.confirms check_60fdad97aa85_3.conduct = .no ∧ e.refutes check_60fdad97aa85_3.conduct = .yes) ∧
    (review check_60fdad97aa85_3 e = .conflict ↔ eligible check_60fdad97aa85_3 e ∧
      e.confirms check_60fdad97aa85_3.conduct = .yes ∧ e.refutes check_60fdad97aa85_3.conduct = .yes) :=
  outcomes check_60fdad97aa85_3 e
example : tests check_60fdad97aa85_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017738cd39d242fb
原文节选
第二十九条（节选）　宗教教职人员在省内跨设区的市、自治州主持宗教活动的，应当经所在地和前往地相应的宗教团体同意，并由宗教团体报相应的设区的市、自治州宗教事务部门备案。
应为事项正反记录核对
-/
def check_60fdad97aa85_29 : Rule :=
  ⟨"宗教教职人员在省内跨设区的市、自治州主持宗教活动的，", .duty, "经所在地和前往地相应的宗教团体同意，并由宗教团体报相应的设区的市、自治州宗教事务部门备案"⟩
theorem rule_60fdad97aa85_29 (e : Evidence) :
    (review check_60fdad97aa85_29 e = present check_60fdad97aa85_29.mode ↔ eligible check_60fdad97aa85_29 e ∧
      e.confirms check_60fdad97aa85_29.conduct = .yes ∧ e.refutes check_60fdad97aa85_29.conduct = .no) ∧
    (review check_60fdad97aa85_29 e = absent check_60fdad97aa85_29.mode ↔ eligible check_60fdad97aa85_29 e ∧
      e.confirms check_60fdad97aa85_29.conduct = .no ∧ e.refutes check_60fdad97aa85_29.conduct = .yes) ∧
    (review check_60fdad97aa85_29 e = .conflict ↔ eligible check_60fdad97aa85_29 e ∧
      e.confirms check_60fdad97aa85_29.conduct = .yes ∧ e.refutes check_60fdad97aa85_29.conduct = .yes) :=
  outcomes check_60fdad97aa85_29 e
example : tests check_60fdad97aa85_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f271883245
原文节选
第三十二条（节选）　根据履职需要和本级人民代表大会常务委员会统一组织安排，代表可以跨原选区或者原选举单位的行政区域进行考察和调研。
可选事项正反记录核对
-/
def check_1ff4c66268bc_32 : Rule :=
  ⟨"根据履职需要和本级人民代表大会常务委员会统一组织安排，代表", .choice, "跨原选区或者原选举单位的行政区域进行考察和调研"⟩
theorem rule_1ff4c66268bc_32 (e : Evidence) :
    (review check_1ff4c66268bc_32 e = present check_1ff4c66268bc_32.mode ↔ eligible check_1ff4c66268bc_32 e ∧
      e.confirms check_1ff4c66268bc_32.conduct = .yes ∧ e.refutes check_1ff4c66268bc_32.conduct = .no) ∧
    (review check_1ff4c66268bc_32 e = absent check_1ff4c66268bc_32.mode ↔ eligible check_1ff4c66268bc_32 e ∧
      e.confirms check_1ff4c66268bc_32.conduct = .no ∧ e.refutes check_1ff4c66268bc_32.conduct = .yes) ∧
    (review check_1ff4c66268bc_32 e = .conflict ↔ eligible check_1ff4c66268bc_32 e ∧
      e.confirms check_1ff4c66268bc_32.conduct = .yes ∧ e.refutes check_1ff4c66268bc_32.conduct = .yes) :=
  outcomes check_1ff4c66268bc_32 e
example : tests check_1ff4c66268bc_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f271883245
原文节选
第三十九条（节选）　代表出席代表大会、应邀列席常务委员会会议和专门委员会会议，参加统一组织的执法检查、视察、调研、学习培训及代表小组活动等，代表所在单位必须给予时间保证，确保其优先执行代表职务。
应为事项正反记录核对
-/
def check_1ff4c66268bc_39 : Rule :=
  ⟨"代表出席代表大会、应邀列席常务委员会会议和专门委员会会议，参加统一组织的执法检查、视察、调研、学习培训及代表小组活动等，代表所在单位", .duty, "给予时间保证，确保其优先执行代表职务"⟩
theorem rule_1ff4c66268bc_39 (e : Evidence) :
    (review check_1ff4c66268bc_39 e = present check_1ff4c66268bc_39.mode ↔ eligible check_1ff4c66268bc_39 e ∧
      e.confirms check_1ff4c66268bc_39.conduct = .yes ∧ e.refutes check_1ff4c66268bc_39.conduct = .no) ∧
    (review check_1ff4c66268bc_39 e = absent check_1ff4c66268bc_39.mode ↔ eligible check_1ff4c66268bc_39 e ∧
      e.confirms check_1ff4c66268bc_39.conduct = .no ∧ e.refutes check_1ff4c66268bc_39.conduct = .yes) ∧
    (review check_1ff4c66268bc_39 e = .conflict ↔ eligible check_1ff4c66268bc_39 e ∧
      e.confirms check_1ff4c66268bc_39.conduct = .yes ∧ e.refutes check_1ff4c66268bc_39.conduct = .yes) :=
  outcomes check_1ff4c66268bc_39 e
example : tests check_1ff4c66268bc_39 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c95604306
原文节选
第二十条（节选）　各级人民政府要保证农业技术推广资金、专项资金和基本建设资金及时足额到位，由农业技术推广机构实行专款专用，任何机关和单位不得截留或者挪用。
禁止事项正反记录核对
-/
def check_d713a09afa9a_20 : Rule :=
  ⟨"各级人民政府要保证农业技术推广资金、专项资金和基本建设资金及时足额到位，由农业技术推广机构实行专款专用，任何机关和单位", .ban, "截留或者挪用"⟩
theorem rule_d713a09afa9a_20 (e : Evidence) :
    (review check_d713a09afa9a_20 e = present check_d713a09afa9a_20.mode ↔ eligible check_d713a09afa9a_20 e ∧
      e.confirms check_d713a09afa9a_20.conduct = .yes ∧ e.refutes check_d713a09afa9a_20.conduct = .no) ∧
    (review check_d713a09afa9a_20 e = absent check_d713a09afa9a_20.mode ↔ eligible check_d713a09afa9a_20 e ∧
      e.confirms check_d713a09afa9a_20.conduct = .no ∧ e.refutes check_d713a09afa9a_20.conduct = .yes) ∧
    (review check_d713a09afa9a_20 e = .conflict ↔ eligible check_d713a09afa9a_20 e ∧
      e.confirms check_d713a09afa9a_20.conduct = .yes ∧ e.refutes check_d713a09afa9a_20.conduct = .yes) :=
  outcomes check_d713a09afa9a_20 e
example : tests check_d713a09afa9a_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394634e34395
原文节选
第五条（节选）　多民族居住地区的居民委员会，应当教育居民互相帮助，互相尊重，加强民族团结。
应为事项正反记录核对
-/
def check_7c539404dc9a_5 : Rule :=
  ⟨"多民族居住地区的居民委员会，", .duty, "教育居民互相帮助，互相尊重，加强民族团结"⟩
theorem rule_7c539404dc9a_5 (e : Evidence) :
    (review check_7c539404dc9a_5 e = present check_7c539404dc9a_5.mode ↔ eligible check_7c539404dc9a_5 e ∧
      e.confirms check_7c539404dc9a_5.conduct = .yes ∧ e.refutes check_7c539404dc9a_5.conduct = .no) ∧
    (review check_7c539404dc9a_5 e = absent check_7c539404dc9a_5.mode ↔ eligible check_7c539404dc9a_5 e ∧
      e.confirms check_7c539404dc9a_5.conduct = .no ∧ e.refutes check_7c539404dc9a_5.conduct = .yes) ∧
    (review check_7c539404dc9a_5 e = .conflict ↔ eligible check_7c539404dc9a_5 e ∧
      e.confirms check_7c539404dc9a_5.conduct = .yes ∧ e.refutes check_7c539404dc9a_5.conduct = .yes) :=
  outcomes check_7c539404dc9a_5 e
example : tests check_7c539404dc9a_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394634e34395
原文节选
第十六条（节选）　居民委员会的选举应当依法进行。
应为事项正反记录核对
-/
def check_7c539404dc9a_16 : Rule :=
  ⟨"居民委员会的选举", .duty, "依法进行"⟩
theorem rule_7c539404dc9a_16 (e : Evidence) :
    (review check_7c539404dc9a_16 e = present check_7c539404dc9a_16.mode ↔ eligible check_7c539404dc9a_16 e ∧
      e.confirms check_7c539404dc9a_16.conduct = .yes ∧ e.refutes check_7c539404dc9a_16.conduct = .no) ∧
    (review check_7c539404dc9a_16 e = absent check_7c539404dc9a_16.mode ↔ eligible check_7c539404dc9a_16 e ∧
      e.confirms check_7c539404dc9a_16.conduct = .no ∧ e.refutes check_7c539404dc9a_16.conduct = .yes) ∧
    (review check_7c539404dc9a_16 e = .conflict ↔ eligible check_7c539404dc9a_16 e ∧
      e.confirms check_7c539404dc9a_16.conduct = .yes ∧ e.refutes check_7c539404dc9a_16.conduct = .yes) :=
  outcomes check_7c539404dc9a_16 e
example : tests check_7c539404dc9a_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394634e34395
原文节选
第十八条（节选）　涉及全体居民利益的重要问题，居民委员会必须提请居民会议讨论决定。
应为事项正反记录核对
-/
def check_7c539404dc9a_18 : Rule :=
  ⟨"涉及全体居民利益的重要问题，居民委员会", .duty, "提请居民会议讨论决定"⟩
theorem rule_7c539404dc9a_18 (e : Evidence) :
    (review check_7c539404dc9a_18 e = present check_7c539404dc9a_18.mode ↔ eligible check_7c539404dc9a_18 e ∧
      e.confirms check_7c539404dc9a_18.conduct = .yes ∧ e.refutes check_7c539404dc9a_18.conduct = .no) ∧
    (review check_7c539404dc9a_18 e = absent check_7c539404dc9a_18.mode ↔ eligible check_7c539404dc9a_18 e ∧
      e.confirms check_7c539404dc9a_18.conduct = .no ∧ e.refutes check_7c539404dc9a_18.conduct = .yes) ∧
    (review check_7c539404dc9a_18 e = .conflict ↔ eligible check_7c539404dc9a_18 e ∧
      e.confirms check_7c539404dc9a_18.conduct = .yes ∧ e.refutes check_7c539404dc9a_18.conduct = .yes) :=
  outcomes check_7c539404dc9a_18 e
example : tests check_7c539404dc9a_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394634e34395
原文节选
第二十七条（节选）　居民委员会的财产，任何单位和个人不得侵占、无偿平调或者上收。
禁止事项正反记录核对
-/
def check_7c539404dc9a_27 : Rule :=
  ⟨"居民委员会的财产，任何单位和个人", .ban, "侵占、无偿平调或者上收"⟩
theorem rule_7c539404dc9a_27 (e : Evidence) :
    (review check_7c539404dc9a_27 e = present check_7c539404dc9a_27.mode ↔ eligible check_7c539404dc9a_27 e ∧
      e.confirms check_7c539404dc9a_27.conduct = .yes ∧ e.refutes check_7c539404dc9a_27.conduct = .no) ∧
    (review check_7c539404dc9a_27 e = absent check_7c539404dc9a_27.mode ↔ eligible check_7c539404dc9a_27 e ∧
      e.confirms check_7c539404dc9a_27.conduct = .no ∧ e.refutes check_7c539404dc9a_27.conduct = .yes) ∧
    (review check_7c539404dc9a_27 e = .conflict ↔ eligible check_7c539404dc9a_27 e ∧
      e.confirms check_7c539404dc9a_27.conduct = .yes ∧ e.refutes check_7c539404dc9a_27.conduct = .yes) :=
  outcomes check_7c539404dc9a_27 e
example : tests check_7c539404dc9a_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612840b8f1003c
原文节选
第十九条（节选）　企业事业单位在聘用人员时，不得歧视符合就业条件的解除强制性教育措施及刑满释放的妇女。
禁止事项正反记录核对
-/
def check_f642563e0525_19 : Rule :=
  ⟨"企业事业单位在聘用人员时，", .ban, "歧视符合就业条件的解除强制性教育措施及刑满释放的妇女"⟩
theorem rule_f642563e0525_19 (e : Evidence) :
    (review check_f642563e0525_19 e = present check_f642563e0525_19.mode ↔ eligible check_f642563e0525_19 e ∧
      e.confirms check_f642563e0525_19.conduct = .yes ∧ e.refutes check_f642563e0525_19.conduct = .no) ∧
    (review check_f642563e0525_19 e = absent check_f642563e0525_19.mode ↔ eligible check_f642563e0525_19 e ∧
      e.confirms check_f642563e0525_19.conduct = .no ∧ e.refutes check_f642563e0525_19.conduct = .yes) ∧
    (review check_f642563e0525_19 e = .conflict ↔ eligible check_f642563e0525_19 e ∧
      e.confirms check_f642563e0525_19.conduct = .yes ∧ e.refutes check_f642563e0525_19.conduct = .yes) :=
  outcomes check_f642563e0525_19 e
example : tests check_f642563e0525_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01377d55b15b2
原文节选
第六条（节选）　工会应当立足本省资源禀赋，推动传统产业转型、优势产业壮大和新质生产力培育，推进科技创新同产业创新深度融合，助力构建体现吉林特色的现代化产业体系。
应为事项正反记录核对
-/
def check_bef7a32f49c4_6 : Rule :=
  ⟨"工会", .duty, "立足本省资源禀赋，推动传统产业转型、优势产业壮大和新质生产力培育，推进科技创新同产业创新深度融合，助力构建体现吉林特色的现代化产业体系"⟩
theorem rule_bef7a32f49c4_6 (e : Evidence) :
    (review check_bef7a32f49c4_6 e = present check_bef7a32f49c4_6.mode ↔ eligible check_bef7a32f49c4_6 e ∧
      e.confirms check_bef7a32f49c4_6.conduct = .yes ∧ e.refutes check_bef7a32f49c4_6.conduct = .no) ∧
    (review check_bef7a32f49c4_6 e = absent check_bef7a32f49c4_6.mode ↔ eligible check_bef7a32f49c4_6 e ∧
      e.confirms check_bef7a32f49c4_6.conduct = .no ∧ e.refutes check_bef7a32f49c4_6.conduct = .yes) ∧
    (review check_bef7a32f49c4_6 e = .conflict ↔ eligible check_bef7a32f49c4_6 e ∧
      e.confirms check_bef7a32f49c4_6.conduct = .yes ∧ e.refutes check_bef7a32f49c4_6.conduct = .yes) :=
  outcomes check_bef7a32f49c4_6 e
example : tests check_bef7a32f49c4_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128804ac93a10
原文节选
第七条（节选）　省、市级的人民代表大会以及归侨、侨眷较多的县和乡级人民代表大会，应当有适当名额的归侨、侨眷代表。
应为事项正反记录核对
-/
def check_76896c41a232_7 : Rule :=
  ⟨"省、市级的人民代表大会以及归侨、侨眷较多的县和乡级人民代表大会，", .duty, "有适当名额的归侨、侨眷代表"⟩
theorem rule_76896c41a232_7 (e : Evidence) :
    (review check_76896c41a232_7 e = present check_76896c41a232_7.mode ↔ eligible check_76896c41a232_7 e ∧
      e.confirms check_76896c41a232_7.conduct = .yes ∧ e.refutes check_76896c41a232_7.conduct = .no) ∧
    (review check_76896c41a232_7 e = absent check_76896c41a232_7.mode ↔ eligible check_76896c41a232_7 e ∧
      e.confirms check_76896c41a232_7.conduct = .no ∧ e.refutes check_76896c41a232_7.conduct = .yes) ∧
    (review check_76896c41a232_7 e = .conflict ↔ eligible check_76896c41a232_7 e ∧
      e.confirms check_76896c41a232_7.conduct = .yes ∧ e.refutes check_76896c41a232_7.conduct = .yes) :=
  outcomes check_76896c41a232_7 e
example : tests check_76896c41a232_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394a59d143b7
原文节选
第二十三条（节选）　村民会议或者村民代表会议应当推选三名或者五名村民组成村务监督委员会。
应为事项正反记录核对
-/
def check_0b03233960e6_23 : Rule :=
  ⟨"村民会议或者村民代表会议", .duty, "推选三名或者五名村民组成村务监督委员会"⟩
theorem rule_0b03233960e6_23 (e : Evidence) :
    (review check_0b03233960e6_23 e = present check_0b03233960e6_23.mode ↔ eligible check_0b03233960e6_23 e ∧
      e.confirms check_0b03233960e6_23.conduct = .yes ∧ e.refutes check_0b03233960e6_23.conduct = .no) ∧
    (review check_0b03233960e6_23 e = absent check_0b03233960e6_23.mode ↔ eligible check_0b03233960e6_23 e ∧
      e.confirms check_0b03233960e6_23.conduct = .no ∧ e.refutes check_0b03233960e6_23.conduct = .yes) ∧
    (review check_0b03233960e6_23 e = .conflict ↔ eligible check_0b03233960e6_23 e ∧
      e.confirms check_0b03233960e6_23.conduct = .yes ∧ e.refutes check_0b03233960e6_23.conduct = .yes) :=
  outcomes check_0b03233960e6_23 e
example : tests check_0b03233960e6_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d45eac86da2
原文节选
第三条（节选）　档案工作应当坚持和加强中国共产党的领导，全面贯彻党的路线方针政策和决策部署，健全党领导档案工作的体制机制，把党的领导贯彻到档案工作各方面和各环节。
应为事项正反记录核对
-/
def check_beb67fa0e75a_3 : Rule :=
  ⟨"档案工作", .duty, "坚持和加强中国共产党的领导，全面贯彻党的路线方针政策和决策部署，健全党领导档案工作的体制机制，把党的领导贯彻到档案工作各方面和各环节"⟩
theorem rule_beb67fa0e75a_3 (e : Evidence) :
    (review check_beb67fa0e75a_3 e = present check_beb67fa0e75a_3.mode ↔ eligible check_beb67fa0e75a_3 e ∧
      e.confirms check_beb67fa0e75a_3.conduct = .yes ∧ e.refutes check_beb67fa0e75a_3.conduct = .no) ∧
    (review check_beb67fa0e75a_3 e = absent check_beb67fa0e75a_3.mode ↔ eligible check_beb67fa0e75a_3 e ∧
      e.confirms check_beb67fa0e75a_3.conduct = .no ∧ e.refutes check_beb67fa0e75a_3.conduct = .yes) ∧
    (review check_beb67fa0e75a_3 e = .conflict ↔ eligible check_beb67fa0e75a_3 e ∧
      e.confirms check_beb67fa0e75a_3.conduct = .yes ∧ e.refutes check_beb67fa0e75a_3.conduct = .yes) :=
  outcomes check_beb67fa0e75a_3 e
example : tests check_beb67fa0e75a_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666823e2d77bf
原文节选
第八条（节选）　共同生活的具有完全民事行为能力的其他家庭成员应当协助和配合未成年人的父母或者其他监护人实施家庭教育。
应为事项正反记录核对
-/
def check_2c2c9f7ed72f_8 : Rule :=
  ⟨"共同生活的具有完全民事行为能力的其他家庭成员", .duty, "协助和配合未成年人的父母或者其他监护人实施家庭教育"⟩
theorem rule_2c2c9f7ed72f_8 (e : Evidence) :
    (review check_2c2c9f7ed72f_8 e = present check_2c2c9f7ed72f_8.mode ↔ eligible check_2c2c9f7ed72f_8 e ∧
      e.confirms check_2c2c9f7ed72f_8.conduct = .yes ∧ e.refutes check_2c2c9f7ed72f_8.conduct = .no) ∧
    (review check_2c2c9f7ed72f_8 e = absent check_2c2c9f7ed72f_8.mode ↔ eligible check_2c2c9f7ed72f_8 e ∧
      e.confirms check_2c2c9f7ed72f_8.conduct = .no ∧ e.refutes check_2c2c9f7ed72f_8.conduct = .yes) ∧
    (review check_2c2c9f7ed72f_8 e = .conflict ↔ eligible check_2c2c9f7ed72f_8 e ∧
      e.confirms check_2c2c9f7ed72f_8.conduct = .yes ∧ e.refutes check_2c2c9f7ed72f_8.conduct = .yes) :=
  outcomes check_2c2c9f7ed72f_8 e
example : tests check_2c2c9f7ed72f_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a009aea2a4d7d
原文节选
第十三条（节选）　评标委员会的专家成员应当从省综合评标专家库内相关专业的专家中随机抽取确定。
应为事项正反记录核对
-/
def check_251b2e9bf458_13 : Rule :=
  ⟨"评标委员会的专家成员", .duty, "从省综合评标专家库内相关专业的专家中随机抽取确定"⟩
theorem rule_251b2e9bf458_13 (e : Evidence) :
    (review check_251b2e9bf458_13 e = present check_251b2e9bf458_13.mode ↔ eligible check_251b2e9bf458_13 e ∧
      e.confirms check_251b2e9bf458_13.conduct = .yes ∧ e.refutes check_251b2e9bf458_13.conduct = .no) ∧
    (review check_251b2e9bf458_13 e = absent check_251b2e9bf458_13.mode ↔ eligible check_251b2e9bf458_13 e ∧
      e.confirms check_251b2e9bf458_13.conduct = .no ∧ e.refutes check_251b2e9bf458_13.conduct = .yes) ∧
    (review check_251b2e9bf458_13 e = .conflict ↔ eligible check_251b2e9bf458_13 e ∧
      e.confirms check_251b2e9bf458_13.conduct = .yes ∧ e.refutes check_251b2e9bf458_13.conduct = .yes) :=
  outcomes check_251b2e9bf458_13 e
example : tests check_251b2e9bf458_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省收费罚款没收财物管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685005f2600c3c
原文节选
第十九条（节选）　各部门和单位不得自立专户。
禁止事项正反记录核对
-/
def check_bc76a49b776c_19 : Rule :=
  ⟨"各部门和单位", .ban, "自立专户"⟩
theorem rule_bc76a49b776c_19 (e : Evidence) :
    (review check_bc76a49b776c_19 e = present check_bc76a49b776c_19.mode ↔ eligible check_bc76a49b776c_19 e ∧
      e.confirms check_bc76a49b776c_19.conduct = .yes ∧ e.refutes check_bc76a49b776c_19.conduct = .no) ∧
    (review check_bc76a49b776c_19 e = absent check_bc76a49b776c_19.mode ↔ eligible check_bc76a49b776c_19 e ∧
      e.confirms check_bc76a49b776c_19.conduct = .no ∧ e.refutes check_bc76a49b776c_19.conduct = .yes) ∧
    (review check_bc76a49b776c_19 e = .conflict ↔ eligible check_bc76a49b776c_19 e ∧
      e.confirms check_bc76a49b776c_19.conduct = .yes ∧ e.refutes check_bc76a49b776c_19.conduct = .yes) :=
  outcomes check_bc76a49b776c_19 e
example : tests check_bc76a49b776c_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文节选
第八条（节选）　旅游发展规划应当以国民经济和社会发展规划、旅游资源普查情况为依据，与国土规划、土地利用总体规划、环境保护规划、城乡规划等有关规划相衔接，与风景名胜区、自然保护区、文化宗教场所、文物保护单位等的专业规划相协调。
应为事项正反记录核对
-/
def check_919056f00d1e_8 : Rule :=
  ⟨"旅游发展规划", .duty, "以国民经济和社会发展规划、旅游资源普查情况为依据，与国土规划、土地利用总体规划、环境保护规划、城乡规划等有关规划相衔接，与风景名胜区、自然保护区、文化宗教场所、文物保护单位等的专业规划相协调"⟩
theorem rule_919056f00d1e_8 (e : Evidence) :
    (review check_919056f00d1e_8 e = present check_919056f00d1e_8.mode ↔ eligible check_919056f00d1e_8 e ∧
      e.confirms check_919056f00d1e_8.conduct = .yes ∧ e.refutes check_919056f00d1e_8.conduct = .no) ∧
    (review check_919056f00d1e_8 e = absent check_919056f00d1e_8.mode ↔ eligible check_919056f00d1e_8 e ∧
      e.confirms check_919056f00d1e_8.conduct = .no ∧ e.refutes check_919056f00d1e_8.conduct = .yes) ∧
    (review check_919056f00d1e_8 e = .conflict ↔ eligible check_919056f00d1e_8 e ∧
      e.confirms check_919056f00d1e_8.conduct = .yes ∧ e.refutes check_919056f00d1e_8.conduct = .yes) :=
  outcomes check_919056f00d1e_8 e
example : tests check_919056f00d1e_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文节选
第五十三条（节选）　景区内摊点的设置应当统一规划，合理布局。
应为事项正反记录核对
-/
def check_919056f00d1e_53 : Rule :=
  ⟨"景区内摊点的设置", .duty, "统一规划，合理布局"⟩
theorem rule_919056f00d1e_53 (e : Evidence) :
    (review check_919056f00d1e_53 e = present check_919056f00d1e_53.mode ↔ eligible check_919056f00d1e_53 e ∧
      e.confirms check_919056f00d1e_53.conduct = .yes ∧ e.refutes check_919056f00d1e_53.conduct = .no) ∧
    (review check_919056f00d1e_53 e = absent check_919056f00d1e_53.mode ↔ eligible check_919056f00d1e_53 e ∧
      e.confirms check_919056f00d1e_53.conduct = .no ∧ e.refutes check_919056f00d1e_53.conduct = .yes) ∧
    (review check_919056f00d1e_53 e = .conflict ↔ eligible check_919056f00d1e_53 e ∧
      e.confirms check_919056f00d1e_53.conduct = .yes ∧ e.refutes check_919056f00d1e_53.conduct = .yes) :=
  outcomes check_919056f00d1e_53 e
example : tests check_919056f00d1e_53 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738d85273591c
原文节选
第二十九条（节选）　村民选举委员会应当于正式选举日前公布委托人和受委托人的名单。
应为事项正反记录核对
-/
def check_7844bf58a150_29 : Rule :=
  ⟨"村民选举委员会", .duty, "于正式选举日前公布委托人和受委托人的名单"⟩
theorem rule_7844bf58a150_29 (e : Evidence) :
    (review check_7844bf58a150_29 e = present check_7844bf58a150_29.mode ↔ eligible check_7844bf58a150_29 e ∧
      e.confirms check_7844bf58a150_29.conduct = .yes ∧ e.refutes check_7844bf58a150_29.conduct = .no) ∧
    (review check_7844bf58a150_29 e = absent check_7844bf58a150_29.mode ↔ eligible check_7844bf58a150_29 e ∧
      e.confirms check_7844bf58a150_29.conduct = .no ∧ e.refutes check_7844bf58a150_29.conduct = .yes) ∧
    (review check_7844bf58a150_29 e = .conflict ↔ eligible check_7844bf58a150_29 e ∧
      e.confirms check_7844bf58a150_29.conduct = .yes ∧ e.refutes check_7844bf58a150_29.conduct = .yes) :=
  outcomes check_7844bf58a150_29 e
example : tests check_7844bf58a150_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738d85273591c
原文节选
第三十一条（节选）　得票数相等不能确定当选人时，应当在五日内对得票数量相等的人员进行再次投票选举，以得票多者当选。
应为事项正反记录核对
-/
def check_7844bf58a150_31 : Rule :=
  ⟨"得票数相等不能确定当选人时，", .duty, "在五日内对得票数量相等的人员进行再次投票选举，以得票多者当选"⟩
theorem rule_7844bf58a150_31 (e : Evidence) :
    (review check_7844bf58a150_31 e = present check_7844bf58a150_31.mode ↔ eligible check_7844bf58a150_31 e ∧
      e.confirms check_7844bf58a150_31.conduct = .yes ∧ e.refutes check_7844bf58a150_31.conduct = .no) ∧
    (review check_7844bf58a150_31 e = absent check_7844bf58a150_31.mode ↔ eligible check_7844bf58a150_31 e ∧
      e.confirms check_7844bf58a150_31.conduct = .no ∧ e.refutes check_7844bf58a150_31.conduct = .yes) ∧
    (review check_7844bf58a150_31 e = .conflict ↔ eligible check_7844bf58a150_31 e ∧
      e.confirms check_7844bf58a150_31.conduct = .yes ∧ e.refutes check_7844bf58a150_31.conduct = .yes) :=
  outcomes check_7844bf58a150_31 e
example : tests check_7844bf58a150_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省林地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69dcf4ab38b8
原文节选
第二十七条（节选）　使用林地的单位或者个人应当按照批准的范围使用林地。
应为事项正反记录核对
-/
def check_ab302f4a14e9_27 : Rule :=
  ⟨"使用林地的单位或者个人", .duty, "按照批准的范围使用林地"⟩
theorem rule_ab302f4a14e9_27 (e : Evidence) :
    (review check_ab302f4a14e9_27 e = present check_ab302f4a14e9_27.mode ↔ eligible check_ab302f4a14e9_27 e ∧
      e.confirms check_ab302f4a14e9_27.conduct = .yes ∧ e.refutes check_ab302f4a14e9_27.conduct = .no) ∧
    (review check_ab302f4a14e9_27 e = absent check_ab302f4a14e9_27.mode ↔ eligible check_ab302f4a14e9_27 e ∧
      e.confirms check_ab302f4a14e9_27.conduct = .no ∧ e.refutes check_ab302f4a14e9_27.conduct = .yes) ∧
    (review check_ab302f4a14e9_27 e = .conflict ↔ eligible check_ab302f4a14e9_27 e ∧
      e.confirms check_ab302f4a14e9_27.conduct = .yes ∧ e.refutes check_ab302f4a14e9_27.conduct = .yes) :=
  outcomes check_ab302f4a14e9_27 e
example : tests check_ab302f4a14e9_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省民族团结进步促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01365a891150f
原文节选
第十一条（节选）　工会、共产主义青年团、妇女联合会、工商业联合会、文学艺术界联合会、作家协会、科学技术协会、社会科学界联合会、归国华侨联合会、台湾同胞联谊会、残疾人联合会和其他群团组织，应当发挥各自优势，面向所联系的领域开展铸牢中华民族共同体意识工作，团结所联系的群体为中华民族共同体建设贡献力量。
应为事项正反记录核对
-/
def check_a981f432ac65_11 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会、工商业联合会、文学艺术界联合会、作家协会、科学技术协会、社会科学界联合会、归国华侨联合会、台湾同胞联谊会、残疾人联合会和其他群团组织，", .duty, "发挥各自优势，面向所联系的领域开展铸牢中华民族共同体意识工作，团结所联系的群体为中华民族共同体建设贡献力量"⟩
theorem rule_a981f432ac65_11 (e : Evidence) :
    (review check_a981f432ac65_11 e = present check_a981f432ac65_11.mode ↔ eligible check_a981f432ac65_11 e ∧
      e.confirms check_a981f432ac65_11.conduct = .yes ∧ e.refutes check_a981f432ac65_11.conduct = .no) ∧
    (review check_a981f432ac65_11 e = absent check_a981f432ac65_11.mode ↔ eligible check_a981f432ac65_11 e ∧
      e.confirms check_a981f432ac65_11.conduct = .no ∧ e.refutes check_a981f432ac65_11.conduct = .yes) ∧
    (review check_a981f432ac65_11 e = .conflict ↔ eligible check_a981f432ac65_11 e ∧
      e.confirms check_a981f432ac65_11.conduct = .yes ∧ e.refutes check_a981f432ac65_11.conduct = .yes) :=
  outcomes check_a981f432ac65_11 e
example : tests check_a981f432ac65_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d2f77a36b8a
原文节选
第十三条（节选）　公共资源交易活动应当公开透明、公平公正，依法平等对待包括民营经济组织在内的各类经济组织。
应为事项正反记录核对
-/
def check_18a634f3a76b_13 : Rule :=
  ⟨"公共资源交易活动", .duty, "公开透明、公平公正，依法平等对待包括民营经济组织在内的各类经济组织"⟩
theorem rule_18a634f3a76b_13 (e : Evidence) :
    (review check_18a634f3a76b_13 e = present check_18a634f3a76b_13.mode ↔ eligible check_18a634f3a76b_13 e ∧
      e.confirms check_18a634f3a76b_13.conduct = .yes ∧ e.refutes check_18a634f3a76b_13.conduct = .no) ∧
    (review check_18a634f3a76b_13 e = absent check_18a634f3a76b_13.mode ↔ eligible check_18a634f3a76b_13 e ∧
      e.confirms check_18a634f3a76b_13.conduct = .no ∧ e.refutes check_18a634f3a76b_13.conduct = .yes) ∧
    (review check_18a634f3a76b_13 e = .conflict ↔ eligible check_18a634f3a76b_13 e ∧
      e.confirms check_18a634f3a76b_13.conduct = .yes ∧ e.refutes check_18a634f3a76b_13.conduct = .yes) :=
  outcomes check_18a634f3a76b_13 e
example : tests check_18a634f3a76b_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d2f77a36b8a
原文节选
第六十三条（节选）　各级人民政府及其有关部门应当结合实际，在法治框架内探索促进民营经济发展壮大的有效措施。
应为事项正反记录核对
-/
def check_18a634f3a76b_63 : Rule :=
  ⟨"各级人民政府及其有关部门", .duty, "结合实际，在法治框架内探索促进民营经济发展壮大的有效措施"⟩
theorem rule_18a634f3a76b_63 (e : Evidence) :
    (review check_18a634f3a76b_63 e = present check_18a634f3a76b_63.mode ↔ eligible check_18a634f3a76b_63 e ∧
      e.confirms check_18a634f3a76b_63.conduct = .yes ∧ e.refutes check_18a634f3a76b_63.conduct = .no) ∧
    (review check_18a634f3a76b_63 e = absent check_18a634f3a76b_63.mode ↔ eligible check_18a634f3a76b_63 e ∧
      e.confirms check_18a634f3a76b_63.conduct = .no ∧ e.refutes check_18a634f3a76b_63.conduct = .yes) ∧
    (review check_18a634f3a76b_63 e = .conflict ↔ eligible check_18a634f3a76b_63 e ∧
      e.confirms check_18a634f3a76b_63.conduct = .yes ∧ e.refutes check_18a634f3a76b_63.conduct = .yes) :=
  outcomes check_18a634f3a76b_63 e
example : tests check_18a634f3a76b_63 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283fdd377f5b
原文节选
第十一条（节选）　水土保持规划应当在水土流失调查结果及水土流失重点预防区和重点治理区划定的基础上，依据国家有关水土保持规划编制的相关规定和标准，根据不同区域的自然条件、经济社会等特点，遵循统筹协调、分类指导的原则编制。
应为事项正反记录核对
-/
def check_090c60e210c8_11 : Rule :=
  ⟨"水土保持规划", .duty, "在水土流失调查结果及水土流失重点预防区和重点治理区划定的基础上，依据国家有关水土保持规划编制的相关规定和标准，根据不同区域的自然条件、经济社会等特点，遵循统筹协调、分类指导的原则编制"⟩
theorem rule_090c60e210c8_11 (e : Evidence) :
    (review check_090c60e210c8_11 e = present check_090c60e210c8_11.mode ↔ eligible check_090c60e210c8_11 e ∧
      e.confirms check_090c60e210c8_11.conduct = .yes ∧ e.refutes check_090c60e210c8_11.conduct = .no) ∧
    (review check_090c60e210c8_11 e = absent check_090c60e210c8_11.mode ↔ eligible check_090c60e210c8_11 e ∧
      e.confirms check_090c60e210c8_11.conduct = .no ∧ e.refutes check_090c60e210c8_11.conduct = .yes) ∧
    (review check_090c60e210c8_11 e = .conflict ↔ eligible check_090c60e210c8_11 e ∧
      e.confirms check_090c60e210c8_11.conduct = .yes ∧ e.refutes check_090c60e210c8_11.conduct = .yes) :=
  outcomes check_090c60e210c8_11 e
example : tests check_090c60e210c8_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省水网建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c89489300e08
原文节选
第七条（节选）　水网建设规划应当立足本区域水资源格局，与上级水网建设规划相衔接，明确水网建设基本原则、发展目标和总体布局。
应为事项正反记录核对
-/
def check_c24229e3dc52_7 : Rule :=
  ⟨"水网建设规划", .duty, "立足本区域水资源格局，与上级水网建设规划相衔接，明确水网建设基本原则、发展目标和总体布局"⟩
theorem rule_c24229e3dc52_7 (e : Evidence) :
    (review check_c24229e3dc52_7 e = present check_c24229e3dc52_7.mode ↔ eligible check_c24229e3dc52_7 e ∧
      e.confirms check_c24229e3dc52_7.conduct = .yes ∧ e.refutes check_c24229e3dc52_7.conduct = .no) ∧
    (review check_c24229e3dc52_7 e = absent check_c24229e3dc52_7.mode ↔ eligible check_c24229e3dc52_7 e ∧
      e.confirms check_c24229e3dc52_7.conduct = .no ∧ e.refutes check_c24229e3dc52_7.conduct = .yes) ∧
    (review check_c24229e3dc52_7 e = .conflict ↔ eligible check_c24229e3dc52_7 e ∧
      e.confirms check_c24229e3dc52_7.conduct = .yes ∧ e.refutes check_c24229e3dc52_7.conduct = .yes) :=
  outcomes check_c24229e3dc52_7 e
example : tests check_c24229e3dc52_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省水网建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c89489300e08
原文节选
第九条（节选）　水网建设规划应当构建以主要江河湖泊为基础、以大型引调水工程为重点、以主要支流和水资源配置工程为通道、以调蓄工程为结点的水网建设架构，合理布局建设水资源配置工程和江河防洪治理工程，形成纵横交错的输排水通道，实现水资源互济联调。
应为事项正反记录核对
-/
def check_c24229e3dc52_9 : Rule :=
  ⟨"水网建设规划", .duty, "构建以主要江河湖泊为基础、以大型引调水工程为重点、以主要支流和水资源配置工程为通道、以调蓄工程为结点的水网建设架构，合理布局建设水资源配置工程和江河防洪治理工程，形成纵横交错的输排水通道，实现水资源互济联调"⟩
theorem rule_c24229e3dc52_9 (e : Evidence) :
    (review check_c24229e3dc52_9 e = present check_c24229e3dc52_9.mode ↔ eligible check_c24229e3dc52_9 e ∧
      e.confirms check_c24229e3dc52_9.conduct = .yes ∧ e.refutes check_c24229e3dc52_9.conduct = .no) ∧
    (review check_c24229e3dc52_9 e = absent check_c24229e3dc52_9.mode ↔ eligible check_c24229e3dc52_9 e ∧
      e.confirms check_c24229e3dc52_9.conduct = .no ∧ e.refutes check_c24229e3dc52_9.conduct = .yes) ∧
    (review check_c24229e3dc52_9 e = .conflict ↔ eligible check_c24229e3dc52_9 e ∧
      e.confirms check_c24229e3dc52_9.conduct = .yes ∧ e.refutes check_c24229e3dc52_9.conduct = .yes) :=
  outcomes check_c24229e3dc52_9 e
example : tests check_c24229e3dc52_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f4c56b0c3d
原文节选
第十一条（节选）　对在法律援助工作中作出突出贡献的组织和个人，县级以上人民政府、司法行政部门应当给予表彰、奖励。
应为事项正反记录核对
-/
def check_b04da6b8ebff_11 : Rule :=
  ⟨"对在法律援助工作中作出突出贡献的组织和个人，县级以上人民政府、司法行政部门", .duty, "给予表彰、奖励"⟩
theorem rule_b04da6b8ebff_11 (e : Evidence) :
    (review check_b04da6b8ebff_11 e = present check_b04da6b8ebff_11.mode ↔ eligible check_b04da6b8ebff_11 e ∧
      e.confirms check_b04da6b8ebff_11.conduct = .yes ∧ e.refutes check_b04da6b8ebff_11.conduct = .no) ∧
    (review check_b04da6b8ebff_11 e = absent check_b04da6b8ebff_11.mode ↔ eligible check_b04da6b8ebff_11 e ∧
      e.confirms check_b04da6b8ebff_11.conduct = .no ∧ e.refutes check_b04da6b8ebff_11.conduct = .yes) ∧
    (review check_b04da6b8ebff_11 e = .conflict ↔ eligible check_b04da6b8ebff_11 e ∧
      e.confirms check_b04da6b8ebff_11.conduct = .yes ∧ e.refutes check_b04da6b8ebff_11.conduct = .yes) :=
  outcomes check_b04da6b8ebff_11 e
example : tests check_b04da6b8ebff_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f4c56b0c3d
原文节选
第三十条（节选）　申请人无正当理由拒绝接受法律援助人员为其提供法律援助，或者法律援助事项已办结后无新的事实、证据的，不得就同一事项再次申请法律援助。
禁止事项正反记录核对
-/
def check_b04da6b8ebff_30 : Rule :=
  ⟨"申请人无正当理由拒绝接受法律援助人员为其提供法律援助，或者法律援助事项已办结后无新的事实、证据的，", .ban, "就同一事项再次申请法律援助"⟩
theorem rule_b04da6b8ebff_30 (e : Evidence) :
    (review check_b04da6b8ebff_30 e = present check_b04da6b8ebff_30.mode ↔ eligible check_b04da6b8ebff_30 e ∧
      e.confirms check_b04da6b8ebff_30.conduct = .yes ∧ e.refutes check_b04da6b8ebff_30.conduct = .no) ∧
    (review check_b04da6b8ebff_30 e = absent check_b04da6b8ebff_30.mode ↔ eligible check_b04da6b8ebff_30 e ∧
      e.confirms check_b04da6b8ebff_30.conduct = .no ∧ e.refutes check_b04da6b8ebff_30.conduct = .yes) ∧
    (review check_b04da6b8ebff_30 e = .conflict ↔ eligible check_b04da6b8ebff_30 e ∧
      e.confirms check_b04da6b8ebff_30.conduct = .yes ∧ e.refutes check_b04da6b8ebff_30.conduct = .yes) :=
  outcomes check_b04da6b8ebff_30 e
example : tests check_b04da6b8ebff_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第十三条（节选）　消费者有权对经营者提供的商品或者服务的质量、价格、计量、营销方式等提出意见和建议，对经营者损害消费者合法权益的行为向消费者协会、有关部门投诉、举报，将有关情况如实向大众传播媒介反映。
权利行使正反记录核对
-/
def check_e9cd50e8c94a_13 : Rule :=
  ⟨"消费者", .right, "对经营者提供的商品或者服务的质量、价格、计量、营销方式等提出意见和建议，对经营者损害消费者合法权益的行为向消费者协会、有关部门投诉、举报，将有关情况如实向大众传播媒介反映"⟩
theorem rule_e9cd50e8c94a_13 (e : Evidence) :
    (review check_e9cd50e8c94a_13 e = present check_e9cd50e8c94a_13.mode ↔ eligible check_e9cd50e8c94a_13 e ∧
      e.confirms check_e9cd50e8c94a_13.conduct = .yes ∧ e.refutes check_e9cd50e8c94a_13.conduct = .no) ∧
    (review check_e9cd50e8c94a_13 e = absent check_e9cd50e8c94a_13.mode ↔ eligible check_e9cd50e8c94a_13 e ∧
      e.confirms check_e9cd50e8c94a_13.conduct = .no ∧ e.refutes check_e9cd50e8c94a_13.conduct = .yes) ∧
    (review check_e9cd50e8c94a_13 e = .conflict ↔ eligible check_e9cd50e8c94a_13 e ∧
      e.confirms check_e9cd50e8c94a_13.conduct = .yes ∧ e.refutes check_e9cd50e8c94a_13.conduct = .yes) :=
  outcomes check_e9cd50e8c94a_13 e
example : tests check_e9cd50e8c94a_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .rightExercised, .pending, .rightUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第八十七条（节选）　物业管理区域内供水、供电、供热、供燃气、通讯、有线电视等专业经营单位，应当向最终用户收取有关费用。
应为事项正反记录核对
-/
def check_98bb4f2a7df6_87 : Rule :=
  ⟨"物业管理区域内供水、供电、供热、供燃气、通讯、有线电视等专业经营单位，", .duty, "向最终用户收取有关费用"⟩
theorem rule_98bb4f2a7df6_87 (e : Evidence) :
    (review check_98bb4f2a7df6_87 e = present check_98bb4f2a7df6_87.mode ↔ eligible check_98bb4f2a7df6_87 e ∧
      e.confirms check_98bb4f2a7df6_87.conduct = .yes ∧ e.refutes check_98bb4f2a7df6_87.conduct = .no) ∧
    (review check_98bb4f2a7df6_87 e = absent check_98bb4f2a7df6_87.mode ↔ eligible check_98bb4f2a7df6_87 e ∧
      e.confirms check_98bb4f2a7df6_87.conduct = .no ∧ e.refutes check_98bb4f2a7df6_87.conduct = .yes) ∧
    (review check_98bb4f2a7df6_87 e = .conflict ↔ eligible check_98bb4f2a7df6_87 e ∧
      e.confirms check_98bb4f2a7df6_87.conduct = .yes ∧ e.refutes check_98bb4f2a7df6_87.conduct = .yes) :=
  outcomes check_98bb4f2a7df6_87 e
example : tests check_98bb4f2a7df6_87 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975ddce6786d0c
原文节选
第一百零一条（节选）　业主、业主委员会在选聘物业服务企业时，应当将物业服务企业的信用评价作为参考。
应为事项正反记录核对
-/
def check_98bb4f2a7df6_101 : Rule :=
  ⟨"业主、业主委员会在选聘物业服务企业时，", .duty, "将物业服务企业的信用评价作为参考"⟩
theorem rule_98bb4f2a7df6_101 (e : Evidence) :
    (review check_98bb4f2a7df6_101 e = present check_98bb4f2a7df6_101.mode ↔ eligible check_98bb4f2a7df6_101 e ∧
      e.confirms check_98bb4f2a7df6_101.conduct = .yes ∧ e.refutes check_98bb4f2a7df6_101.conduct = .no) ∧
    (review check_98bb4f2a7df6_101 e = absent check_98bb4f2a7df6_101.mode ↔ eligible check_98bb4f2a7df6_101 e ∧
      e.confirms check_98bb4f2a7df6_101.conduct = .no ∧ e.refutes check_98bb4f2a7df6_101.conduct = .yes) ∧
    (review check_98bb4f2a7df6_101 e = .conflict ↔ eligible check_98bb4f2a7df6_101 e ∧
      e.confirms check_98bb4f2a7df6_101.conduct = .yes ∧ e.refutes check_98bb4f2a7df6_101.conduct = .yes) :=
  outcomes check_98bb4f2a7df6_101 e
example : tests check_98bb4f2a7df6_101 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省罚没和扣押财物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ed6e21e8
原文节选
第二十一条（节选）　执法机关和罚没款代收机构应当将已使用的罚没、扣押财物收据存根在财政部门规定的期限内送交同级财政部门核验。
应为事项正反记录核对
-/
def check_f01f6b2c7517_21 : Rule :=
  ⟨"执法机关和罚没款代收机构", .duty, "将已使用的罚没、扣押财物收据存根在财政部门规定的期限内送交同级财政部门核验"⟩
theorem rule_f01f6b2c7517_21 (e : Evidence) :
    (review check_f01f6b2c7517_21 e = present check_f01f6b2c7517_21.mode ↔ eligible check_f01f6b2c7517_21 e ∧
      e.confirms check_f01f6b2c7517_21.conduct = .yes ∧ e.refutes check_f01f6b2c7517_21.conduct = .no) ∧
    (review check_f01f6b2c7517_21 e = absent check_f01f6b2c7517_21.mode ↔ eligible check_f01f6b2c7517_21 e ∧
      e.confirms check_f01f6b2c7517_21.conduct = .no ∧ e.refutes check_f01f6b2c7517_21.conduct = .yes) ∧
    (review check_f01f6b2c7517_21 e = .conflict ↔ eligible check_f01f6b2c7517_21 e ∧
      e.confirms check_f01f6b2c7517_21.conduct = .yes ∧ e.refutes check_f01f6b2c7517_21.conduct = .yes) :=
  outcomes check_f01f6b2c7517_21 e
example : tests check_f01f6b2c7517_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f281773259
原文节选
第四十七条（节选）　需要收取费用的公共体育设施管理单位，应当根据设施的功能、特点为老年人健身活动提供减免费用优待。
应为事项正反记录核对
-/
def check_d20e77ef9e0b_47 : Rule :=
  ⟨"需要收取费用的公共体育设施管理单位，", .duty, "根据设施的功能、特点为老年人健身活动提供减免费用优待"⟩
theorem rule_d20e77ef9e0b_47 (e : Evidence) :
    (review check_d20e77ef9e0b_47 e = present check_d20e77ef9e0b_47.mode ↔ eligible check_d20e77ef9e0b_47 e ∧
      e.confirms check_d20e77ef9e0b_47.conduct = .yes ∧ e.refutes check_d20e77ef9e0b_47.conduct = .no) ∧
    (review check_d20e77ef9e0b_47 e = absent check_d20e77ef9e0b_47.mode ↔ eligible check_d20e77ef9e0b_47 e ∧
      e.confirms check_d20e77ef9e0b_47.conduct = .no ∧ e.refutes check_d20e77ef9e0b_47.conduct = .yes) ∧
    (review check_d20e77ef9e0b_47 e = .conflict ↔ eligible check_d20e77ef9e0b_47 e ∧
      e.confirms check_d20e77ef9e0b_47.conduct = .yes ∧ e.refutes check_d20e77ef9e0b_47.conduct = .yes) :=
  outcomes check_d20e77ef9e0b_47 e
example : tests check_d20e77ef9e0b_47 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f281773259
原文节选
第五十五条（节选）　各级人民政府对老年教育应当加强领导，统一规划，加大投入。
应为事项正反记录核对
-/
def check_d20e77ef9e0b_55 : Rule :=
  ⟨"各级人民政府对老年教育", .duty, "加强领导，统一规划，加大投入"⟩
theorem rule_d20e77ef9e0b_55 (e : Evidence) :
    (review check_d20e77ef9e0b_55 e = present check_d20e77ef9e0b_55.mode ↔ eligible check_d20e77ef9e0b_55 e ∧
      e.confirms check_d20e77ef9e0b_55.conduct = .yes ∧ e.refutes check_d20e77ef9e0b_55.conduct = .no) ∧
    (review check_d20e77ef9e0b_55 e = absent check_d20e77ef9e0b_55.mode ↔ eligible check_d20e77ef9e0b_55 e ∧
      e.confirms check_d20e77ef9e0b_55.conduct = .no ∧ e.refutes check_d20e77ef9e0b_55.conduct = .yes) ∧
    (review check_d20e77ef9e0b_55 e = .conflict ↔ eligible check_d20e77ef9e0b_55 e ∧
      e.confirms check_d20e77ef9e0b_55.conduct = .yes ∧ e.refutes check_d20e77ef9e0b_55.conduct = .yes) :=
  outcomes check_d20e77ef9e0b_55 e
example : tests check_d20e77ef9e0b_55 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省自然保护区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892aad94947
原文节选
第十二条（节选）　批准建立自然保护区的人民政府认为必要时，可以在自然保护区外围划定一定面积的外围保护地带。
可选事项正反记录核对
-/
def check_28637dc7c46c_12 : Rule :=
  ⟨"批准建立自然保护区的人民政府认为必要时，", .choice, "在自然保护区外围划定一定面积的外围保护地带"⟩
theorem rule_28637dc7c46c_12 (e : Evidence) :
    (review check_28637dc7c46c_12 e = present check_28637dc7c46c_12.mode ↔ eligible check_28637dc7c46c_12 e ∧
      e.confirms check_28637dc7c46c_12.conduct = .yes ∧ e.refutes check_28637dc7c46c_12.conduct = .no) ∧
    (review check_28637dc7c46c_12 e = absent check_28637dc7c46c_12.mode ↔ eligible check_28637dc7c46c_12 e ∧
      e.confirms check_28637dc7c46c_12.conduct = .no ∧ e.refutes check_28637dc7c46c_12.conduct = .yes) ∧
    (review check_28637dc7c46c_12 e = .conflict ↔ eligible check_28637dc7c46c_12 e ∧
      e.confirms check_28637dc7c46c_12.conduct = .yes ∧ e.refutes check_28637dc7c46c_12.conduct = .yes) :=
  outcomes check_28637dc7c46c_12 e
example : tests check_28637dc7c46c_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac017815fe8b66316b
原文节选
第二十七条（节选）　鼓励农村专业合作经济组织和农民在自愿的基础上筹资兴办节水工程，县级以上人民政府有关部门应当在工程立项、设计、经营等方面给予扶持。
应为事项正反记录核对
-/
def check_79cf5b887d7a_27 : Rule :=
  ⟨"鼓励农村专业合作经济组织和农民在自愿的基础上筹资兴办节水工程，县级以上人民政府有关部门", .duty, "在工程立项、设计、经营等方面给予扶持"⟩
theorem rule_79cf5b887d7a_27 (e : Evidence) :
    (review check_79cf5b887d7a_27 e = present check_79cf5b887d7a_27.mode ↔ eligible check_79cf5b887d7a_27 e ∧
      e.confirms check_79cf5b887d7a_27.conduct = .yes ∧ e.refutes check_79cf5b887d7a_27.conduct = .no) ∧
    (review check_79cf5b887d7a_27 e = absent check_79cf5b887d7a_27.mode ↔ eligible check_79cf5b887d7a_27 e ∧
      e.confirms check_79cf5b887d7a_27.conduct = .no ∧ e.refutes check_79cf5b887d7a_27.conduct = .yes) ∧
    (review check_79cf5b887d7a_27 e = .conflict ↔ eligible check_79cf5b887d7a_27 e ∧
      e.confirms check_79cf5b887d7a_27.conduct = .yes ∧ e.refutes check_79cf5b887d7a_27.conduct = .yes) :=
  outcomes check_79cf5b887d7a_27 e
example : tests check_79cf5b887d7a_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887af183f06
原文节选
第三十八条（节选）　公共机构应当厉行节约，杜绝浪费，带头使用节能产品、设备，提高能源利用效率。
应为事项正反记录核对
-/
def check_208942c30fe6_38 : Rule :=
  ⟨"公共机构", .duty, "厉行节约，杜绝浪费，带头使用节能产品、设备，提高能源利用效率"⟩
theorem rule_208942c30fe6_38 (e : Evidence) :
    (review check_208942c30fe6_38 e = present check_208942c30fe6_38.mode ↔ eligible check_208942c30fe6_38 e ∧
      e.confirms check_208942c30fe6_38.conduct = .yes ∧ e.refutes check_208942c30fe6_38.conduct = .no) ∧
    (review check_208942c30fe6_38 e = absent check_208942c30fe6_38.mode ↔ eligible check_208942c30fe6_38 e ∧
      e.confirms check_208942c30fe6_38.conduct = .no ∧ e.refutes check_208942c30fe6_38.conduct = .yes) ∧
    (review check_208942c30fe6_38 e = .conflict ↔ eligible check_208942c30fe6_38 e ∧
      e.confirms check_208942c30fe6_38.conduct = .yes ∧ e.refutes check_208942c30fe6_38.conduct = .yes) :=
  outcomes check_208942c30fe6_38 e
example : tests check_208942c30fe6_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176892232b60968
原文节选
第二十八条（节选）　行政执法部门能够当场改正的，应当当场改正。
应为事项正反记录核对
-/
def check_bf93147cfd79_28 : Rule :=
  ⟨"行政执法部门能够当场改正的，", .duty, "当场改正"⟩
theorem rule_bf93147cfd79_28 (e : Evidence) :
    (review check_bf93147cfd79_28 e = present check_bf93147cfd79_28.mode ↔ eligible check_bf93147cfd79_28 e ∧
      e.confirms check_bf93147cfd79_28.conduct = .yes ∧ e.refutes check_bf93147cfd79_28.conduct = .no) ∧
    (review check_bf93147cfd79_28 e = absent check_bf93147cfd79_28.mode ↔ eligible check_bf93147cfd79_28 e ∧
      e.confirms check_bf93147cfd79_28.conduct = .no ∧ e.refutes check_bf93147cfd79_28.conduct = .yes) ∧
    (review check_bf93147cfd79_28 e = .conflict ↔ eligible check_bf93147cfd79_28 e ∧
      e.confirms check_bf93147cfd79_28.conduct = .yes ∧ e.refutes check_bf93147cfd79_28.conduct = .yes) :=
  outcomes check_bf93147cfd79_28 e
example : tests check_bf93147cfd79_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175a85bbf4ead
原文节选
第三条（节选）　财会监督应当加强与纪律监督、监察监督、巡视巡察监督的贯通协调，与人大监督、民主监督的配合协同，与行政监督、司法监督、审计监督、统计监督的协同联动，畅通群众监督、舆论监督渠道。
应为事项正反记录核对
-/
def check_1dc403572e10_3 : Rule :=
  ⟨"财会监督", .duty, "加强与纪律监督、监察监督、巡视巡察监督的贯通协调，与人大监督、民主监督的配合协同，与行政监督、司法监督、审计监督、统计监督的协同联动，畅通群众监督、舆论监督渠道"⟩
theorem rule_1dc403572e10_3 (e : Evidence) :
    (review check_1dc403572e10_3 e = present check_1dc403572e10_3.mode ↔ eligible check_1dc403572e10_3 e ∧
      e.confirms check_1dc403572e10_3.conduct = .yes ∧ e.refutes check_1dc403572e10_3.conduct = .no) ∧
    (review check_1dc403572e10_3 e = absent check_1dc403572e10_3.mode ↔ eligible check_1dc403572e10_3 e ∧
      e.confirms check_1dc403572e10_3.conduct = .no ∧ e.refutes check_1dc403572e10_3.conduct = .yes) ∧
    (review check_1dc403572e10_3 e = .conflict ↔ eligible check_1dc403572e10_3 e ∧
      e.confirms check_1dc403572e10_3.conduct = .yes ∧ e.refutes check_1dc403572e10_3.conduct = .yes) :=
  outcomes check_1dc403572e10_3 e
example : tests check_1dc403572e10_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175a85bbf4ead
原文节选
第十四条（节选）　日常监督应当结合履行财政、财务、会计的管理职责，按照规定程序组织实施。
应为事项正反记录核对
-/
def check_1dc403572e10_14 : Rule :=
  ⟨"日常监督", .duty, "结合履行财政、财务、会计的管理职责，按照规定程序组织实施"⟩
theorem rule_1dc403572e10_14 (e : Evidence) :
    (review check_1dc403572e10_14 e = present check_1dc403572e10_14.mode ↔ eligible check_1dc403572e10_14 e ∧
      e.confirms check_1dc403572e10_14.conduct = .yes ∧ e.refutes check_1dc403572e10_14.conduct = .no) ∧
    (review check_1dc403572e10_14 e = absent check_1dc403572e10_14.mode ↔ eligible check_1dc403572e10_14 e ∧
      e.confirms check_1dc403572e10_14.conduct = .no ∧ e.refutes check_1dc403572e10_14.conduct = .yes) ∧
    (review check_1dc403572e10_14 e = .conflict ↔ eligible check_1dc403572e10_14 e ∧
      e.confirms check_1dc403572e10_14.conduct = .yes ∧ e.refutes check_1dc403572e10_14.conduct = .yes) :=
  outcomes check_1dc403572e10_14 e
example : tests check_1dc403572e10_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941087763f5635
原文节选
第十八条（节选）　对暂不具备按址投递条件的用户，邮政企业应当将邮件投递至与用户商定的已通邮的接收邮件的场所。
应为事项正反记录核对
-/
def check_efd5e265efff_18 : Rule :=
  ⟨"对暂不具备按址投递条件的用户，邮政企业", .duty, "将邮件投递至与用户商定的已通邮的接收邮件的场所"⟩
theorem rule_efd5e265efff_18 (e : Evidence) :
    (review check_efd5e265efff_18 e = present check_efd5e265efff_18.mode ↔ eligible check_efd5e265efff_18 e ∧
      e.confirms check_efd5e265efff_18.conduct = .yes ∧ e.refutes check_efd5e265efff_18.conduct = .no) ∧
    (review check_efd5e265efff_18 e = absent check_efd5e265efff_18.mode ↔ eligible check_efd5e265efff_18 e ∧
      e.confirms check_efd5e265efff_18.conduct = .no ∧ e.refutes check_efd5e265efff_18.conduct = .yes) ∧
    (review check_efd5e265efff_18 e = .conflict ↔ eligible check_efd5e265efff_18 e ∧
      e.confirms check_efd5e265efff_18.conduct = .yes ∧ e.refutes check_efd5e265efff_18.conduct = .yes) :=
  outcomes check_efd5e265efff_18 e
example : tests check_efd5e265efff_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd593934813ab
原文节选
第十九条（节选）　在地震、火山观测环境保护范围内的新建、改建和扩建建设工程，城乡规划主管部门在依法核发选址意见书时，应当征求地震工作主管部门的意见。
应为事项正反记录核对
-/
def check_2d817a16367d_19 : Rule :=
  ⟨"在地震、火山观测环境保护范围内的新建、改建和扩建建设工程，城乡规划主管部门在依法核发选址意见书时，", .duty, "征求地震工作主管部门的意见"⟩
theorem rule_2d817a16367d_19 (e : Evidence) :
    (review check_2d817a16367d_19 e = present check_2d817a16367d_19.mode ↔ eligible check_2d817a16367d_19 e ∧
      e.confirms check_2d817a16367d_19.conduct = .yes ∧ e.refutes check_2d817a16367d_19.conduct = .no) ∧
    (review check_2d817a16367d_19 e = absent check_2d817a16367d_19.mode ↔ eligible check_2d817a16367d_19 e ∧
      e.confirms check_2d817a16367d_19.conduct = .no ∧ e.refutes check_2d817a16367d_19.conduct = .yes) ∧
    (review check_2d817a16367d_19 e = .conflict ↔ eligible check_2d817a16367d_19 e ∧
      e.confirms check_2d817a16367d_19.conduct = .yes ∧ e.refutes check_2d817a16367d_19.conduct = .yes) :=
  outcomes check_2d817a16367d_19 e
example : tests check_2d817a16367d_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文节选
第七条（节选）　各级人民政府、各部门应当细化预算编制，及时向社会公开预算信息。
应为事项正反记录核对
-/
def check_18f635aab24a_7 : Rule :=
  ⟨"各级人民政府、各部门", .duty, "细化预算编制，及时向社会公开预算信息"⟩
theorem rule_18f635aab24a_7 (e : Evidence) :
    (review check_18f635aab24a_7 e = present check_18f635aab24a_7.mode ↔ eligible check_18f635aab24a_7 e ∧
      e.confirms check_18f635aab24a_7.conduct = .yes ∧ e.refutes check_18f635aab24a_7.conduct = .no) ∧
    (review check_18f635aab24a_7 e = absent check_18f635aab24a_7.mode ↔ eligible check_18f635aab24a_7 e ∧
      e.confirms check_18f635aab24a_7.conduct = .no ∧ e.refutes check_18f635aab24a_7.conduct = .yes) ∧
    (review check_18f635aab24a_7 e = .conflict ↔ eligible check_18f635aab24a_7 e ∧
      e.confirms check_18f635aab24a_7.conduct = .yes ∧ e.refutes check_18f635aab24a_7.conduct = .yes) :=
  outcomes check_18f635aab24a_7 e
example : tests check_18f635aab24a_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文节选
第二十四条（节选）　县级以上人民代表大会常务委员会认为必要时，可以对预算执行情况报告作出决议。
可选事项正反记录核对
-/
def check_18f635aab24a_24 : Rule :=
  ⟨"县级以上人民代表大会常务委员会认为必要时，", .choice, "对预算执行情况报告作出决议"⟩
theorem rule_18f635aab24a_24 (e : Evidence) :
    (review check_18f635aab24a_24 e = present check_18f635aab24a_24.mode ↔ eligible check_18f635aab24a_24 e ∧
      e.confirms check_18f635aab24a_24.conduct = .yes ∧ e.refutes check_18f635aab24a_24.conduct = .no) ∧
    (review check_18f635aab24a_24 e = absent check_18f635aab24a_24.mode ↔ eligible check_18f635aab24a_24 e ∧
      e.confirms check_18f635aab24a_24.conduct = .no ∧ e.refutes check_18f635aab24a_24.conduct = .yes) ∧
    (review check_18f635aab24a_24 e = .conflict ↔ eligible check_18f635aab24a_24 e ∧
      e.confirms check_18f635aab24a_24.conduct = .yes ∧ e.refutes check_18f635aab24a_24.conduct = .yes) :=
  outcomes check_18f635aab24a_24 e
example : tests check_18f635aab24a_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文节选
第三十三条（节选）　决算报告应当与年初人民代表大会审议的上一年预算执行情况报告的内容、结构相同，重点说明预算收支增减变化情况以及本级人民政府债务的规模、结构、使用、偿还等情况。
应为事项正反记录核对
-/
def check_18f635aab24a_33 : Rule :=
  ⟨"决算报告", .duty, "与年初人民代表大会审议的上一年预算执行情况报告的内容、结构相同，重点说明预算收支增减变化情况以及本级人民政府债务的规模、结构、使用、偿还等情况"⟩
theorem rule_18f635aab24a_33 (e : Evidence) :
    (review check_18f635aab24a_33 e = present check_18f635aab24a_33.mode ↔ eligible check_18f635aab24a_33 e ∧
      e.confirms check_18f635aab24a_33.conduct = .yes ∧ e.refutes check_18f635aab24a_33.conduct = .no) ∧
    (review check_18f635aab24a_33 e = absent check_18f635aab24a_33.mode ↔ eligible check_18f635aab24a_33 e ∧
      e.confirms check_18f635aab24a_33.conduct = .no ∧ e.refutes check_18f635aab24a_33.conduct = .yes) ∧
    (review check_18f635aab24a_33 e = .conflict ↔ eligible check_18f635aab24a_33 e ∧
      e.confirms check_18f635aab24a_33.conduct = .yes ∧ e.refutes check_18f635aab24a_33.conduct = .yes) :=
  outcomes check_18f635aab24a_33 e
example : tests check_18f635aab24a_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文节选
第五十一条（节选）　审计工作报告应当全面、客观、真实地反映审计查出的问题。
应为事项正反记录核对
-/
def check_18f635aab24a_51 : Rule :=
  ⟨"审计工作报告", .duty, "全面、客观、真实地反映审计查出的问题"⟩
theorem rule_18f635aab24a_51 (e : Evidence) :
    (review check_18f635aab24a_51 e = present check_18f635aab24a_51.mode ↔ eligible check_18f635aab24a_51 e ∧
      e.confirms check_18f635aab24a_51.conduct = .yes ∧ e.refutes check_18f635aab24a_51.conduct = .no) ∧
    (review check_18f635aab24a_51 e = absent check_18f635aab24a_51.mode ↔ eligible check_18f635aab24a_51 e ∧
      e.confirms check_18f635aab24a_51.conduct = .no ∧ e.refutes check_18f635aab24a_51.conduct = .yes) ∧
    (review check_18f635aab24a_51 e = .conflict ↔ eligible check_18f635aab24a_51 e ∧
      e.confirms check_18f635aab24a_51.conduct = .yes ∧ e.refutes check_18f635aab24a_51.conduct = .yes) :=
  outcomes check_18f635aab24a_51 e
example : tests check_18f635aab24a_51 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省饮用天然矿泉水资源开发保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284029227fa8
原文节选
第四条（节选）　矿泉水资源属于国家所有，任何单位和个人不得以任何形式侵占、破坏或者污染。
禁止事项正反记录核对
-/
def check_c29aecaf7aab_4 : Rule :=
  ⟨"矿泉水资源属于国家所有，任何单位和个人", .ban, "以任何形式侵占、破坏或者污染"⟩
theorem rule_c29aecaf7aab_4 (e : Evidence) :
    (review check_c29aecaf7aab_4 e = present check_c29aecaf7aab_4.mode ↔ eligible check_c29aecaf7aab_4 e ∧
      e.confirms check_c29aecaf7aab_4.conduct = .yes ∧ e.refutes check_c29aecaf7aab_4.conduct = .no) ∧
    (review check_c29aecaf7aab_4 e = absent check_c29aecaf7aab_4.mode ↔ eligible check_c29aecaf7aab_4 e ∧
      e.confirms check_c29aecaf7aab_4.conduct = .no ∧ e.refutes check_c29aecaf7aab_4.conduct = .yes) ∧
    (review check_c29aecaf7aab_4 e = .conflict ↔ eligible check_c29aecaf7aab_4 e ∧
      e.confirms check_c29aecaf7aab_4.conduct = .yes ∧ e.refutes check_c29aecaf7aab_4.conduct = .yes) :=
  outcomes check_c29aecaf7aab_4 e
example : tests check_c29aecaf7aab_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《吉林省高句丽王城、王陵及贵族墓葬保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3757312a7
原文节选
第十七条（节选）　建设控制地带设置的保护标志和界碑，任何单位和个人不得擅自移动或者损坏。
禁止事项正反记录核对
-/
def check_37f9f0266aea_17 : Rule :=
  ⟨"建设控制地带设置的保护标志和界碑，任何单位和个人", .ban, "擅自移动或者损坏"⟩
theorem rule_37f9f0266aea_17 (e : Evidence) :
    (review check_37f9f0266aea_17 e = present check_37f9f0266aea_17.mode ↔ eligible check_37f9f0266aea_17 e ∧
      e.confirms check_37f9f0266aea_17.conduct = .yes ∧ e.refutes check_37f9f0266aea_17.conduct = .no) ∧
    (review check_37f9f0266aea_17 e = absent check_37f9f0266aea_17.mode ↔ eligible check_37f9f0266aea_17 e ∧
      e.confirms check_37f9f0266aea_17.conduct = .no ∧ e.refutes check_37f9f0266aea_17.conduct = .yes) ∧
    (review check_37f9f0266aea_17 e = .conflict ↔ eligible check_37f9f0266aea_17 e ∧
      e.confirms check_37f9f0266aea_17.conduct = .yes ∧ e.refutes check_37f9f0266aea_17.conduct = .yes) :=
  outcomes check_37f9f0266aea_17 e
example : tests check_37f9f0266aea_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《珲春边境经济合作区管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabae6c56140
原文节选
第十四条（节选）　经批准兴办的建设项目，建设单位必须按规定的期限投入资本、动工兴建。
应为事项正反记录核对
-/
def check_5f28983519d0_14 : Rule :=
  ⟨"经批准兴办的建设项目，建设单位", .duty, "按规定的期限投入资本、动工兴建"⟩
theorem rule_5f28983519d0_14 (e : Evidence) :
    (review check_5f28983519d0_14 e = present check_5f28983519d0_14.mode ↔ eligible check_5f28983519d0_14 e ∧
      e.confirms check_5f28983519d0_14.conduct = .yes ∧ e.refutes check_5f28983519d0_14.conduct = .no) ∧
    (review check_5f28983519d0_14 e = absent check_5f28983519d0_14.mode ↔ eligible check_5f28983519d0_14 e ∧
      e.confirms check_5f28983519d0_14.conduct = .no ∧ e.refutes check_5f28983519d0_14.conduct = .yes) ∧
    (review check_5f28983519d0_14 e = .conflict ↔ eligible check_5f28983519d0_14 e ∧
      e.confirms check_5f28983519d0_14.conduct = .yes ∧ e.refutes check_5f28983519d0_14.conduct = .yes) :=
  outcomes check_5f28983519d0_14 e
example : tests check_5f28983519d0_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

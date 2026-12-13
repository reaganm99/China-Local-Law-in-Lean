import LocalLaw.ActionChecklist

/- 只核对同一义务下多个要求的材料。共同限定、主语、对象和各段内部的并列内容按整句核实。
逐段确认适用性与记录，至少有一段适用。只有确认不适用的段落才可略过，不能以未知代替排除。
不从记录齐备推出实体合法，也不推导各段的先后顺序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionChecklist

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第四条（节选）　乡村振兴促进工作应当坚持农业农村优先发展，坚持农民主体地位，坚持人与自然和谐共生，坚持改革创新，坚持因地制宜、规划先行、循序渐进，促进农业高质高效、乡村宜居宜业、农民富裕富足。
同一义务下的连续要求记录
-/
def check_c19e42ea53c4_4 : Rule :=
  ⟨"乡村振兴促进工作", ["坚持农业农村优先发展", "坚持农民主体地位", "坚持人与自然和谐共生", "坚持改革创新", "坚持因地制宜、规划先行、循序渐进", "促进农业高质高效、乡村宜居宜业、农民富裕富足"]⟩
theorem rule_c19e42ea53c4_4 (e : Evidence) :
    complete check_c19e42ea53c4_4 e = true ↔ e.sameCase = true ∧ e.context check_c19e42ea53c4_4.subject = .yes ∧
      (∃ a ∈ check_c19e42ea53c4_4.actions, documented check_c19e42ea53c4_4 e a = true) ∧
      ∀ a ∈ check_c19e42ea53c4_4.actions, e.applicable a = .no ∨ documented check_c19e42ea53c4_4 e a = true :=
  complete_iff check_c19e42ea53c4_4 e
set_option maxRecDepth 4096 in
example : tests check_c19e42ea53c4_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b41ea364d716d
原文节选
第十一条（节选）　乡村振兴规划的编制应当与国土空间规划等相衔接，立足区域资源禀赋，统筹城乡发展空间，明确乡村功能定位，优化乡村发展布局。
同一义务下的连续要求记录
-/
def check_c19e42ea53c4_11 : Rule :=
  ⟨"乡村振兴规划的编制", ["与国土空间规划等相衔接", "立足区域资源禀赋", "统筹城乡发展空间", "明确乡村功能定位", "优化乡村发展布局"]⟩
theorem rule_c19e42ea53c4_11 (e : Evidence) :
    complete check_c19e42ea53c4_11 e = true ↔ e.sameCase = true ∧ e.context check_c19e42ea53c4_11.subject = .yes ∧
      (∃ a ∈ check_c19e42ea53c4_11.actions, documented check_c19e42ea53c4_11 e a = true) ∧
      ∀ a ∈ check_c19e42ea53c4_11.actions, e.applicable a = .no ∨ documented check_c19e42ea53c4_11 e a = true :=
  complete_iff check_c19e42ea53c4_11 e
set_option maxRecDepth 4096 in
example : tests check_c19e42ea53c4_11 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019633369b01721b
原文节选
第四条（节选）　交通运输综合行政执法应当遵循合法合理、公开公正、程序正当、高效便民、权责统一的原则，坚持执法与服务、执法与教育相结合，做到严格规范公正文明执法。
同一义务下的连续要求记录
-/
def check_8c9d85b768dd_4 : Rule :=
  ⟨"交通运输综合行政执法", ["遵循合法合理、公开公正、程序正当、高效便民、权责统一的原则", "坚持执法与服务、执法与教育相结合", "做到严格规范公正文明执法"]⟩
theorem rule_8c9d85b768dd_4 (e : Evidence) :
    complete check_8c9d85b768dd_4 e = true ↔ e.sameCase = true ∧ e.context check_8c9d85b768dd_4.subject = .yes ∧
      (∃ a ∈ check_8c9d85b768dd_4.actions, documented check_8c9d85b768dd_4 e a = true) ∧
      ∀ a ∈ check_8c9d85b768dd_4.actions, e.applicable a = .no ∨ documented check_8c9d85b768dd_4 e a = true :=
  complete_iff check_8c9d85b768dd_4 e
set_option maxRecDepth 4096 in
example : tests check_8c9d85b768dd_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区人才资源开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d11ca410c5
原文节选
第十五条（节选）　人才评价应当以能力和业绩为依据，建立以品德、知识、能力等要素构成的人才评价标准。
同一义务下的连续要求记录
-/
def check_6375452b8989_15 : Rule :=
  ⟨"人才评价", ["以能力和业绩为依据", "建立以品德、知识、能力等要素构成的人才评价标准"]⟩
theorem rule_6375452b8989_15 (e : Evidence) :
    complete check_6375452b8989_15 e = true ↔ e.sameCase = true ∧ e.context check_6375452b8989_15.subject = .yes ∧
      (∃ a ∈ check_6375452b8989_15.actions, documented check_6375452b8989_15 e a = true) ∧
      ∀ a ∈ check_6375452b8989_15.actions, e.applicable a = .no ∨ documented check_6375452b8989_15 e a = true :=
  complete_iff check_6375452b8989_15 e
set_option maxRecDepth 4096 in
example : tests check_6375452b8989_15 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec9c3d37c49
原文节选
第二十七条（节选）　代表应当按表中要求认真填写并签名，及时寄送有关单位。
同一义务下的连续要求记录
-/
def check_8ced354526ef_27 : Rule :=
  ⟨"代表", ["按表中要求认真填写并签名", "及时寄送有关单位"]⟩
theorem rule_8ced354526ef_27 (e : Evidence) :
    complete check_8ced354526ef_27 e = true ↔ e.sameCase = true ∧ e.context check_8ced354526ef_27.subject = .yes ∧
      (∃ a ∈ check_8ced354526ef_27.actions, documented check_8ced354526ef_27 e a = true) ∧
      ∀ a ∈ check_8ced354526ef_27.actions, e.applicable a = .no ∨ documented check_8ced354526ef_27 e a = true :=
  complete_iff check_8ced354526ef_27 e
set_option maxRecDepth 4096 in
example : tests check_8ced354526ef_27 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec9c3d37c49
原文节选
第三十四条（节选）　自治区人大常委会应当加强对代表建议、批评和意见办理工作的监督，督促有关机关和组织认真研究办理，做好答复落实工作。
同一义务下的连续要求记录
-/
def check_8ced354526ef_34 : Rule :=
  ⟨"自治区人大常委会", ["加强对代表建议、批评和意见办理工作的监督", "督促有关机关和组织认真研究办理", "做好答复落实工作"]⟩
theorem rule_8ced354526ef_34 (e : Evidence) :
    complete check_8ced354526ef_34 e = true ↔ e.sameCase = true ∧ e.context check_8ced354526ef_34.subject = .yes ∧
      (∃ a ∈ check_8ced354526ef_34.actions, documented check_8ced354526ef_34 e a = true) ∧
      ∀ a ∈ check_8ced354526ef_34.actions, e.applicable a = .no ∨ documented check_8ced354526ef_34 e a = true :=
  complete_iff check_8ced354526ef_34 e
set_option maxRecDepth 4096 in
example : tests check_8ced354526ef_34 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1c08ecb7f2c
原文节选
第三条（节选）　常务委员会组成人员应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，依照宪法和法律、法规的规定履行职责、开展工作。
同一义务下的连续要求记录
-/
def check_f1655069e720_3 : Rule :=
  ⟨"常务委员会组成人员", ["坚持中国共产党的领导", "坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导", "依照宪法和法律、法规的规定履行职责、开展工作"]⟩
theorem rule_f1655069e720_3 (e : Evidence) :
    complete check_f1655069e720_3 e = true ↔ e.sameCase = true ∧ e.context check_f1655069e720_3.subject = .yes ∧
      (∃ a ∈ check_f1655069e720_3.actions, documented check_f1655069e720_3 e a = true) ∧
      ∀ a ∈ check_f1655069e720_3.actions, e.applicable a = .no ∨ documented check_f1655069e720_3 e a = true :=
  complete_iff check_f1655069e720_3 e
set_option maxRecDepth 4096 in
example : tests check_f1655069e720_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1c08ecb7f2c
原文节选
第四条（节选）　常务委员会组成人员应当以坚持和完善人民代表大会制度为己任，做到政治坚定、服务人民、尊崇法治、发扬民主、勤勉尽责，为建设自觉坚持中国共产党领导的政治机关、保证人民当家作主的国家权力机关、全面担负宪法法律赋予的各项职责的工作机关、始终同人民群众保持密切联系的代表机关而积极工作。
同一义务下的连续要求记录
-/
def check_f1655069e720_4 : Rule :=
  ⟨"常务委员会组成人员", ["以坚持和完善人民代表大会制度为己任", "做到政治坚定、服务人民、尊崇法治、发扬民主、勤勉尽责", "为建设自觉坚持中国共产党领导的政治机关、保证人民当家作主的国家权力机关、全面担负宪法法律赋予的各项职责的工作机关、始终同人民群众保持密切联系的代表机关而积极工作"]⟩
theorem rule_f1655069e720_4 (e : Evidence) :
    complete check_f1655069e720_4 e = true ↔ e.sameCase = true ∧ e.context check_f1655069e720_4.subject = .yes ∧
      (∃ a ∈ check_f1655069e720_4.actions, documented check_f1655069e720_4 e a = true) ∧
      ∀ a ∈ check_f1655069e720_4.actions, e.applicable a = .no ∨ documented check_f1655069e720_4 e a = true :=
  complete_iff check_f1655069e720_4 e
set_option maxRecDepth 4096 in
example : tests check_f1655069e720_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1c08ecb7f2c
原文节选
第十一条（节选）　常务委员会组成人员应当践行社会主义核心价值观，遵守社会公德、恪守职业道德、弘扬家庭美德、提升个人品德修养。
同一义务下的连续要求记录
-/
def check_f1655069e720_11 : Rule :=
  ⟨"常务委员会组成人员", ["践行社会主义核心价值观", "遵守社会公德、恪守职业道德、弘扬家庭美德、提升个人品德修养"]⟩
theorem rule_f1655069e720_11 (e : Evidence) :
    complete check_f1655069e720_11 e = true ↔ e.sameCase = true ∧ e.context check_f1655069e720_11.subject = .yes ∧
      (∃ a ∈ check_f1655069e720_11.actions, documented check_f1655069e720_11 e a = true) ∧
      ∀ a ∈ check_f1655069e720_11.actions, e.applicable a = .no ∨ documented check_f1655069e720_11 e a = true :=
  complete_iff check_f1655069e720_11 e
set_option maxRecDepth 4096 in
example : tests check_f1655069e720_11 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1c08ecb7f2c
原文节选
第十二条（节选）　常务委员会组成人员应当依法履职，遵守法定程序，遵守会风会纪，提高工作质量和效率。
同一义务下的连续要求记录
-/
def check_f1655069e720_12 : Rule :=
  ⟨"常务委员会组成人员", ["依法履职", "遵守法定程序", "遵守会风会纪", "提高工作质量和效率"]⟩
theorem rule_f1655069e720_12 (e : Evidence) :
    complete check_f1655069e720_12 e = true ↔ e.sameCase = true ∧ e.context check_f1655069e720_12.subject = .yes ∧
      (∃ a ∈ check_f1655069e720_12.actions, documented check_f1655069e720_12 e a = true) ∧
      ∀ a ∈ check_f1655069e720_12.actions, e.applicable a = .no ∨ documented check_f1655069e720_12 e a = true :=
  complete_iff check_f1655069e720_12 e
set_option maxRecDepth 4096 in
example : tests check_f1655069e720_12 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ec1c08ecb7f2c
原文节选
第十八条（节选）　常务委员会组成人员应当严格落实常务委员会组成人员联系自治区人大代表的制度要求，加强与基层自治区人大代表的联系，充分听取、吸纳和反映自治区人大代表的意见和建议。
同一义务下的连续要求记录
-/
def check_f1655069e720_18 : Rule :=
  ⟨"常务委员会组成人员", ["严格落实常务委员会组成人员联系自治区人大代表的制度要求", "加强与基层自治区人大代表的联系", "充分听取、吸纳和反映自治区人大代表的意见和建议"]⟩
theorem rule_f1655069e720_18 (e : Evidence) :
    complete check_f1655069e720_18 e = true ↔ e.sameCase = true ∧ e.context check_f1655069e720_18.subject = .yes ∧
      (∃ a ∈ check_f1655069e720_18.actions, documented check_f1655069e720_18 e a = true) ∧
      ∀ a ∈ check_f1655069e720_18.actions, e.applicable a = .no ∨ documented check_f1655069e720_18 e a = true :=
  complete_iff check_f1655069e720_18 e
set_option maxRecDepth 4096 in
example : tests check_f1655069e720_18 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区价格条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cc6216fee
原文节选
第二十二条（节选）　自治区人民政府应当建立健全稳定价格总水平的长效机制，保持价格总水平处于合理区间。
同一义务下的连续要求记录
-/
def check_3496d91579d0_22 : Rule :=
  ⟨"自治区人民政府", ["建立健全稳定价格总水平的长效机制", "保持价格总水平处于合理区间"]⟩
theorem rule_3496d91579d0_22 (e : Evidence) :
    complete check_3496d91579d0_22 e = true ↔ e.sameCase = true ∧ e.context check_3496d91579d0_22.subject = .yes ∧
      (∃ a ∈ check_3496d91579d0_22.actions, documented check_3496d91579d0_22 e a = true) ∧
      ∀ a ∈ check_3496d91579d0_22.actions, e.applicable a = .no ∨ documented check_3496d91579d0_22 e a = true :=
  complete_iff check_3496d91579d0_22 e
set_option maxRecDepth 4096 in
example : tests check_3496d91579d0_22 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb48ab0b9e
原文节选
第三条（节选）　企业应当建立民主管理制度，通过职工（代表）大会、集体协商、厂务公开以及职工董事和职工监事等形式，开展民主管理活动。
同一义务下的连续要求记录
-/
def check_aa984d44aca1_3 : Rule :=
  ⟨"企业", ["建立民主管理制度", "通过职工（代表）大会、集体协商、厂务公开以及职工董事和职工监事等形式", "开展民主管理活动"]⟩
theorem rule_aa984d44aca1_3 (e : Evidence) :
    complete check_aa984d44aca1_3 e = true ↔ e.sameCase = true ∧ e.context check_aa984d44aca1_3.subject = .yes ∧
      (∃ a ∈ check_aa984d44aca1_3.actions, documented check_aa984d44aca1_3 e a = true) ∧
      ∀ a ∈ check_aa984d44aca1_3.actions, e.applicable a = .no ∨ documented check_aa984d44aca1_3 e a = true :=
  complete_iff check_aa984d44aca1_3 e
set_option maxRecDepth 4096 in
example : tests check_aa984d44aca1_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb48ab0b9e
原文节选
第十七条（节选）　企业应当开展职工工资集体协商，签订职工工资专项集体合同。
同一义务下的连续要求记录
-/
def check_aa984d44aca1_17 : Rule :=
  ⟨"企业", ["开展职工工资集体协商", "签订职工工资专项集体合同"]⟩
theorem rule_aa984d44aca1_17 (e : Evidence) :
    complete check_aa984d44aca1_17 e = true ↔ e.sameCase = true ∧ e.context check_aa984d44aca1_17.subject = .yes ∧
      (∃ a ∈ check_aa984d44aca1_17.actions, documented check_aa984d44aca1_17 e a = true) ∧
      ∀ a ∈ check_aa984d44aca1_17.actions, e.applicable a = .no ∨ documented check_aa984d44aca1_17 e a = true :=
  complete_iff check_aa984d44aca1_17 e
set_option maxRecDepth 4096 in
example : tests check_aa984d44aca1_17 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb48ab0b9e
原文节选
第十八条（节选）　职工工资集体协商应当遵循合法、公开、平等协商一致、兼顾企业和职工双方利益的原则，保障职工实际工资水平与本企业劳动生产率和经济效益相适应。
同一义务下的连续要求记录
-/
def check_aa984d44aca1_18 : Rule :=
  ⟨"职工工资集体协商", ["遵循合法、公开、平等协商一致、兼顾企业和职工双方利益的原则", "保障职工实际工资水平与本企业劳动生产率和经济效益相适应"]⟩
theorem rule_aa984d44aca1_18 (e : Evidence) :
    complete check_aa984d44aca1_18 e = true ↔ e.sameCase = true ∧ e.context check_aa984d44aca1_18.subject = .yes ∧
      (∃ a ∈ check_aa984d44aca1_18.actions, documented check_aa984d44aca1_18 e a = true) ∧
      ∀ a ∈ check_aa984d44aca1_18.actions, e.applicable a = .no ∨ documented check_aa984d44aca1_18 e a = true :=
  complete_iff check_aa984d44aca1_18 e
set_option maxRecDepth 4096 in
example : tests check_aa984d44aca1_18 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb48ab0b9e
原文节选
第三十条（节选）　企业应当定期向职工董事、职工监事通报各种财务报表，并为职工董事、职工监事开展工作提供必要的条件。
同一义务下的连续要求记录
-/
def check_aa984d44aca1_30 : Rule :=
  ⟨"企业", ["定期向职工董事、职工监事通报各种财务报表", "并为职工董事、职工监事开展工作提供必要的条件"]⟩
theorem rule_aa984d44aca1_30 (e : Evidence) :
    complete check_aa984d44aca1_30 e = true ↔ e.sameCase = true ∧ e.context check_aa984d44aca1_30.subject = .yes ∧
      (∃ a ∈ check_aa984d44aca1_30.actions, documented check_aa984d44aca1_30 e a = true) ∧
      ∀ a ∈ check_aa984d44aca1_30.actions, e.applicable a = .no ∨ documented check_aa984d44aca1_30 e a = true :=
  complete_iff check_aa984d44aca1_30 e
set_option maxRecDepth 4096 in
example : tests check_aa984d44aca1_30 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f30180652d9ac8656f
原文节选
第三十三条（节选）　自治区应当加快完善电子证照系统和电子印章系统建设，推进电子证照、电子印章等归集共享应用，强化电子证照、电子印章等在单位和个人办理政务服务事项中的关联应用。
同一义务下的连续要求记录
-/
def check_5c38f80eb4a8_33 : Rule :=
  ⟨"自治区", ["加快完善电子证照系统和电子印章系统建设", "推进电子证照、电子印章等归集共享应用", "强化电子证照、电子印章等在单位和个人办理政务服务事项中的关联应用"]⟩
theorem rule_5c38f80eb4a8_33 (e : Evidence) :
    complete check_5c38f80eb4a8_33 e = true ↔ e.sameCase = true ∧ e.context check_5c38f80eb4a8_33.subject = .yes ∧
      (∃ a ∈ check_5c38f80eb4a8_33.actions, documented check_5c38f80eb4a8_33 e a = true) ∧
      ∀ a ∈ check_5c38f80eb4a8_33.actions, e.applicable a = .no ∨ documented check_5c38f80eb4a8_33 e a = true :=
  complete_iff check_5c38f80eb4a8_33 e
set_option maxRecDepth 4096 in
example : tests check_5c38f80eb4a8_33 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第八条（节选）　广播、电视、报刊、互联网等媒体应当加强中华体育精神和中华体育文化的宣传，普及科学健身知识。
同一义务下的连续要求记录
-/
def check_d998ad322815_8 : Rule :=
  ⟨"广播、电视、报刊、互联网等媒体", ["加强中华体育精神和中华体育文化的宣传", "普及科学健身知识"]⟩
theorem rule_d998ad322815_8 (e : Evidence) :
    complete check_d998ad322815_8 e = true ↔ e.sameCase = true ∧ e.context check_d998ad322815_8.subject = .yes ∧
      (∃ a ∈ check_d998ad322815_8.actions, documented check_d998ad322815_8 e a = true) ∧
      ∀ a ∈ check_d998ad322815_8.actions, e.applicable a = .no ∨ documented check_d998ad322815_8 e a = true :=
  complete_iff check_d998ad322815_8 e
set_option maxRecDepth 4096 in
example : tests check_d998ad322815_8 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第十一条（节选）　县级以上人民政府应当制定本行政区域内的全民健身实施计划并组织实施，按照国家有关规定对其实施情况进行评估，并将评估情况向社会公开。
同一义务下的连续要求记录
-/
def check_d998ad322815_11 : Rule :=
  ⟨"县级以上人民政府", ["制定本行政区域内的全民健身实施计划并组织实施", "按照国家有关规定对其实施情况进行评估", "并将评估情况向社会公开"]⟩
theorem rule_d998ad322815_11 (e : Evidence) :
    complete check_d998ad322815_11 e = true ↔ e.sameCase = true ∧ e.context check_d998ad322815_11.subject = .yes ∧
      (∃ a ∈ check_d998ad322815_11.actions, documented check_d998ad322815_11 e a = true) ∧
      ∀ a ∈ check_d998ad322815_11.actions, e.applicable a = .no ∨ documented check_d998ad322815_11 e a = true :=
  complete_iff check_d998ad322815_11 e
set_option maxRecDepth 4096 in
example : tests check_d998ad322815_11 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第五十五条（节选）　体育赛事活动组织者应当履行安全保障义务，确保体育赛事活动的安全。
同一义务下的连续要求记录
-/
def check_d998ad322815_55 : Rule :=
  ⟨"体育赛事活动组织者", ["履行安全保障义务", "确保体育赛事活动的安全"]⟩
theorem rule_d998ad322815_55 (e : Evidence) :
    complete check_d998ad322815_55 e = true ↔ e.sameCase = true ∧ e.context check_d998ad322815_55.subject = .yes ∧
      (∃ a ∈ check_d998ad322815_55.actions, documented check_d998ad322815_55 e a = true) ∧
      ∀ a ∈ check_d998ad322815_55.actions, e.applicable a = .no ∨ documented check_d998ad322815_55 e a = true :=
  complete_iff check_d998ad322815_55 e
set_option maxRecDepth 4096 in
example : tests check_d998ad322815_55 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabbefbe81cb9
原文节选
第十四条（节选）　供电企业和用户应当按照平等自愿、诚实信用、协商一致的原则签订供用电合同，确定双方的权利和义务。
同一义务下的连续要求记录
-/
def check_83a6481c4672_14 : Rule :=
  ⟨"供电企业和用户", ["按照平等自愿、诚实信用、协商一致的原则签订供用电合同", "确定双方的权利和义务"]⟩
theorem rule_83a6481c4672_14 (e : Evidence) :
    complete check_83a6481c4672_14 e = true ↔ e.sameCase = true ∧ e.context check_83a6481c4672_14.subject = .yes ∧
      (∃ a ∈ check_83a6481c4672_14.actions, documented check_83a6481c4672_14 e a = true) ∧
      ∀ a ∈ check_83a6481c4672_14.actions, e.applicable a = .no ∨ documented check_83a6481c4672_14 e a = true :=
  complete_iff check_83a6481c4672_14 e
set_option maxRecDepth 4096 in
example : tests check_83a6481c4672_14 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652c82be502a8
原文节选
第三条（节选）　科技成果转化活动应当尊重市场规律、科技创新规律，体现知识价值分配导向，遵循自愿、互利、公平、诚实信用原则，加强知识产权保护，保障参与科技成果转化各方的合法权益。
同一义务下的连续要求记录
-/
def check_5b27dbb86639_3 : Rule :=
  ⟨"科技成果转化活动", ["尊重市场规律、科技创新规律", "体现知识价值分配导向", "遵循自愿、互利、公平、诚实信用原则", "加强知识产权保护", "保障参与科技成果转化各方的合法权益"]⟩
theorem rule_5b27dbb86639_3 (e : Evidence) :
    complete check_5b27dbb86639_3 e = true ↔ e.sameCase = true ∧ e.context check_5b27dbb86639_3.subject = .yes ∧
      (∃ a ∈ check_5b27dbb86639_3.actions, documented check_5b27dbb86639_3 e a = true) ∧
      ∀ a ∈ check_5b27dbb86639_3.actions, e.applicable a = .no ∨ documented check_5b27dbb86639_3 e a = true :=
  complete_iff check_5b27dbb86639_3 e
set_option maxRecDepth 4096 in
example : tests check_5b27dbb86639_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652c82be502a8
原文节选
第三十一条（节选）　自治区人民政府应当统筹建设自治区技术交易市场，为科技成果转化和交易提供线上与线下相结合的专业化服务。
同一义务下的连续要求记录
-/
def check_5b27dbb86639_31 : Rule :=
  ⟨"自治区人民政府", ["统筹建设自治区技术交易市场", "为科技成果转化和交易提供线上与线下相结合的专业化服务"]⟩
theorem rule_5b27dbb86639_31 (e : Evidence) :
    complete check_5b27dbb86639_31 e = true ↔ e.sameCase = true ∧ e.context check_5b27dbb86639_31.subject = .yes ∧
      (∃ a ∈ check_5b27dbb86639_31.actions, documented check_5b27dbb86639_31 e a = true) ∧
      ∀ a ∈ check_5b27dbb86639_31.actions, e.applicable a = .no ∨ documented check_5b27dbb86639_31 e a = true :=
  complete_iff check_5b27dbb86639_31 e
set_option maxRecDepth 4096 in
example : tests check_5b27dbb86639_31 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffa740462877
原文节选
第七条（节选）　自治区新闻出版管理部门应当会同文化和旅游、教育、科学技术、农业农村等部门，定期面向不同读者群体推荐优秀出版物目录。
同一义务下的连续要求记录
-/
def check_3627bc34ca93_7 : Rule :=
  ⟨"自治区新闻出版管理部门", ["会同文化和旅游、教育、科学技术、农业农村等部门", "定期面向不同读者群体推荐优秀出版物目录"]⟩
theorem rule_3627bc34ca93_7 (e : Evidence) :
    complete check_3627bc34ca93_7 e = true ↔ e.sameCase = true ∧ e.context check_3627bc34ca93_7.subject = .yes ∧
      (∃ a ∈ check_3627bc34ca93_7.actions, documented check_3627bc34ca93_7 e a = true) ∧
      ∀ a ∈ check_3627bc34ca93_7.actions, e.applicable a = .no ∨ documented check_3627bc34ca93_7 e a = true :=
  complete_iff check_3627bc34ca93_7 e
set_option maxRecDepth 4096 in
example : tests check_3627bc34ca93_7 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffa740462877
原文节选
第十四条（节选）　高等院校应当加强校园实体书店的建设规划，并在场地、租金等方面给予支持。
同一义务下的连续要求记录
-/
def check_3627bc34ca93_14 : Rule :=
  ⟨"高等院校", ["加强校园实体书店的建设规划", "并在场地、租金等方面给予支持"]⟩
theorem rule_3627bc34ca93_14 (e : Evidence) :
    complete check_3627bc34ca93_14 e = true ↔ e.sameCase = true ∧ e.context check_3627bc34ca93_14.subject = .yes ∧
      (∃ a ∈ check_3627bc34ca93_14.actions, documented check_3627bc34ca93_14 e a = true) ∧
      ∀ a ∈ check_3627bc34ca93_14.actions, e.applicable a = .no ∨ documented check_3627bc34ca93_14 e a = true :=
  complete_iff check_3627bc34ca93_14 e
set_option maxRecDepth 4096 in
example : tests check_3627bc34ca93_14 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffa740462877
原文节选
第二十一条（节选）　县级以上人民政府及其有关部门应当制定未成年人阅读促进计划，建立家庭、学校与社会相结合的全民阅读工作促进机制。
同一义务下的连续要求记录
-/
def check_3627bc34ca93_21 : Rule :=
  ⟨"县级以上人民政府及其有关部门", ["制定未成年人阅读促进计划", "建立家庭、学校与社会相结合的全民阅读工作促进机制"]⟩
theorem rule_3627bc34ca93_21 (e : Evidence) :
    complete check_3627bc34ca93_21 e = true ↔ e.sameCase = true ∧ e.context check_3627bc34ca93_21.subject = .yes ∧
      (∃ a ∈ check_3627bc34ca93_21.actions, documented check_3627bc34ca93_21 e a = true) ∧
      ∀ a ∈ check_3627bc34ca93_21.actions, e.applicable a = .no ∨ documented check_3627bc34ca93_21 e a = true :=
  complete_iff check_3627bc34ca93_21 e
set_option maxRecDepth 4096 in
example : tests check_3627bc34ca93_21 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23
原文节选
第四条（节选）　公共文化服务应当坚持社会主义先进文化前进方向，坚持以人民为中心，坚持以社会主义核心价值观为引领，坚持铸牢中华民族共同体意识，遵循保障基本、优质均衡、共建共享、服务公众的原则。
同一义务下的连续要求记录
-/
def check_c500cf2f13d9_4 : Rule :=
  ⟨"公共文化服务", ["坚持社会主义先进文化前进方向", "坚持以人民为中心", "坚持以社会主义核心价值观为引领", "坚持铸牢中华民族共同体意识", "遵循保障基本、优质均衡、共建共享、服务公众的原则"]⟩
theorem rule_c500cf2f13d9_4 (e : Evidence) :
    complete check_c500cf2f13d9_4 e = true ↔ e.sameCase = true ∧ e.context check_c500cf2f13d9_4.subject = .yes ∧
      (∃ a ∈ check_c500cf2f13d9_4.actions, documented check_c500cf2f13d9_4 e a = true) ∧
      ∀ a ∈ check_c500cf2f13d9_4.actions, e.applicable a = .no ∨ documented check_c500cf2f13d9_4 e a = true :=
  complete_iff check_c500cf2f13d9_4 e
set_option maxRecDepth 4096 in
example : tests check_c500cf2f13d9_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a0a821383a23
原文节选
第四十四条（节选）　自治区人民政府应当增加投入，通过转移支付等方式重点扶助革命老区、脱贫地区开展公共文化服务，支持基层公共文化设施建设。
同一义务下的连续要求记录
-/
def check_c500cf2f13d9_44 : Rule :=
  ⟨"自治区人民政府", ["增加投入", "通过转移支付等方式重点扶助革命老区、脱贫地区开展公共文化服务", "支持基层公共文化设施建设"]⟩
theorem rule_c500cf2f13d9_44 (e : Evidence) :
    complete check_c500cf2f13d9_44 e = true ↔ e.sameCase = true ∧ e.context check_c500cf2f13d9_44.subject = .yes ∧
      (∃ a ∈ check_c500cf2f13d9_44.actions, documented check_c500cf2f13d9_44 e a = true) ∧
      ∀ a ∈ check_c500cf2f13d9_44.actions, e.applicable a = .no ∨ documented check_c500cf2f13d9_44 e a = true :=
  complete_iff check_c500cf2f13d9_44 e
set_option maxRecDepth 4096 in
example : tests check_c500cf2f13d9_44 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区公证条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6d5669b84557
原文节选
第三十七条（节选）　公证协会应当制定行业规范，组织开展业务培训、职业道德和执业纪律教育，保障、监督公证机构和公证员依法执业活动。
同一义务下的连续要求记录
-/
def check_84a55c1379d8_37 : Rule :=
  ⟨"公证协会", ["制定行业规范", "组织开展业务培训、职业道德和执业纪律教育", "保障、监督公证机构和公证员依法执业活动"]⟩
theorem rule_84a55c1379d8_37 (e : Evidence) :
    complete check_84a55c1379d8_37 e = true ↔ e.sameCase = true ∧ e.context check_84a55c1379d8_37.subject = .yes ∧
      (∃ a ∈ check_84a55c1379d8_37.actions, documented check_84a55c1379d8_37 e a = true) ∧
      ∀ a ∈ check_84a55c1379d8_37.actions, e.applicable a = .no ∨ documented check_84a55c1379d8_37 e a = true :=
  complete_iff check_84a55c1379d8_37 e
set_option maxRecDepth 4096 in
example : tests check_84a55c1379d8_37 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区六盘山、贺兰山、罗山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d72597470ba
原文节选
第十一条（节选）　自然保护区内集体土地的所有者和使用者应当与自然保护区管理机构签订协议，接受自然保护区管理。
同一义务下的连续要求记录
-/
def check_e8e069265bd5_11 : Rule :=
  ⟨"自然保护区内集体土地的所有者和使用者", ["与自然保护区管理机构签订协议", "接受自然保护区管理"]⟩
theorem rule_e8e069265bd5_11 (e : Evidence) :
    complete check_e8e069265bd5_11 e = true ↔ e.sameCase = true ∧ e.context check_e8e069265bd5_11.subject = .yes ∧
      (∃ a ∈ check_e8e069265bd5_11.actions, documented check_e8e069265bd5_11 e a = true) ∧
      ∀ a ∈ check_e8e069265bd5_11.actions, e.applicable a = .no ∨ documented check_e8e069265bd5_11 e a = true :=
  complete_iff check_e8e069265bd5_11 e
set_option maxRecDepth 4096 in
example : tests check_e8e069265bd5_11 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e20c4d20f9
原文节选
第六条（节选）　新闻媒体应当加强敬老、养老、助老等公益性宣传，树立尊重、关心、帮助老年人的社会风尚。
同一义务下的连续要求记录
-/
def check_89febef5e369_6 : Rule :=
  ⟨"新闻媒体", ["加强敬老、养老、助老等公益性宣传", "树立尊重、关心、帮助老年人的社会风尚"]⟩
theorem rule_89febef5e369_6 (e : Evidence) :
    complete check_89febef5e369_6 e = true ↔ e.sameCase = true ∧ e.context check_89febef5e369_6.subject = .yes ∧
      (∃ a ∈ check_89febef5e369_6.actions, documented check_89febef5e369_6 e a = true) ∧
      ∀ a ∈ check_89febef5e369_6.actions, e.applicable a = .no ∨ documented check_89febef5e369_6 e a = true :=
  complete_iff check_89febef5e369_6 e
set_option maxRecDepth 4096 in
example : tests check_89febef5e369_6 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e20c4d20f9
原文节选
第三十八条（节选）　专业养老护理人员应当参加职业技能培训和职业道德教育，提高业务能力和职业道德素养。
同一义务下的连续要求记录
-/
def check_89febef5e369_38 : Rule :=
  ⟨"专业养老护理人员", ["参加职业技能培训和职业道德教育", "提高业务能力和职业道德素养"]⟩
theorem rule_89febef5e369_38 (e : Evidence) :
    complete check_89febef5e369_38 e = true ↔ e.sameCase = true ∧ e.context check_89febef5e369_38.subject = .yes ∧
      (∃ a ∈ check_89febef5e369_38.actions, documented check_89febef5e369_38 e a = true) ∧
      ∀ a ∈ check_89febef5e369_38.actions, e.applicable a = .no ∨ documented check_89febef5e369_38 e a = true :=
  complete_iff check_89febef5e369_38 e
set_option maxRecDepth 4096 in
example : tests check_89febef5e369_38 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282932266c03
原文节选
第二十八条（节选）　农村客运站（点）等设施应当与农村公路统一规划，并按照国家和自治区的有关标准统一建设。
同一义务下的连续要求记录
-/
def check_3fc55f51e8dd_28 : Rule :=
  ⟨"农村客运站（点）等设施", ["与农村公路统一规划", "并按照国家和自治区的有关标准统一建设"]⟩
theorem rule_3fc55f51e8dd_28 (e : Evidence) :
    complete check_3fc55f51e8dd_28 e = true ↔ e.sameCase = true ∧ e.context check_3fc55f51e8dd_28.subject = .yes ∧
      (∃ a ∈ check_3fc55f51e8dd_28.actions, documented check_3fc55f51e8dd_28 e a = true) ∧
      ∀ a ∈ check_3fc55f51e8dd_28.actions, e.applicable a = .no ∨ documented check_3fc55f51e8dd_28 e a = true :=
  complete_iff check_3fc55f51e8dd_28 e
set_option maxRecDepth 4096 in
example : tests check_3fc55f51e8dd_28 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区创业与就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283929d078a1
原文节选
第二十五条（节选）　普通高校和职业技术院校应当加强创业课程设置和师资配备,开展创业培训和创业实训，提高学生的创业和就业能力。
同一义务下的连续要求记录
-/
def check_5f8ced0e476d_25 : Rule :=
  ⟨"普通高校和职业技术院校", ["加强创业课程设置和师资配备,开展创业培训和创业实训", "提高学生的创业和就业能力"]⟩
theorem rule_5f8ced0e476d_25 (e : Evidence) :
    complete check_5f8ced0e476d_25 e = true ↔ e.sameCase = true ∧ e.context check_5f8ced0e476d_25.subject = .yes ∧
      (∃ a ∈ check_5f8ced0e476d_25.actions, documented check_5f8ced0e476d_25 e a = true) ∧
      ∀ a ∈ check_5f8ced0e476d_25.actions, e.applicable a = .no ∨ documented check_5f8ced0e476d_25 e a = true :=
  complete_iff check_5f8ced0e476d_25 e
set_option maxRecDepth 4096 in
example : tests check_5f8ced0e476d_25 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ebe67e7dd4
原文节选
第七条（节选）　自治区人民政府司法行政部门应当编制司法鉴定发展规划，并按照合理布局、优化结构、有序发展的原则纳入公共法律服务体系建设。
同一义务下的连续要求记录
-/
def check_9325cd749710_7 : Rule :=
  ⟨"自治区人民政府司法行政部门", ["编制司法鉴定发展规划", "并按照合理布局、优化结构、有序发展的原则纳入公共法律服务体系建设"]⟩
theorem rule_9325cd749710_7 (e : Evidence) :
    complete check_9325cd749710_7 e = true ↔ e.sameCase = true ∧ e.context check_9325cd749710_7.subject = .yes ∧
      (∃ a ∈ check_9325cd749710_7.actions, documented check_9325cd749710_7 e a = true) ∧
      ∀ a ∈ check_9325cd749710_7.actions, e.applicable a = .no ∨ documented check_9325cd749710_7 e a = true :=
  complete_iff check_9325cd749710_7 e
set_option maxRecDepth 4096 in
example : tests check_9325cd749710_7 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ebe67e7dd4
原文节选
第三十九条（节选）　自治区人民政府司法行政部门应当建立健全司法鉴定信息化管理平台，对司法鉴定机构、司法鉴定人的登记事项和执业活动进行监督管理。
同一义务下的连续要求记录
-/
def check_9325cd749710_39 : Rule :=
  ⟨"自治区人民政府司法行政部门", ["建立健全司法鉴定信息化管理平台", "对司法鉴定机构、司法鉴定人的登记事项和执业活动进行监督管理"]⟩
theorem rule_9325cd749710_39 (e : Evidence) :
    complete check_9325cd749710_39 e = true ↔ e.sameCase = true ∧ e.context check_9325cd749710_39.subject = .yes ∧
      (∃ a ∈ check_9325cd749710_39.actions, documented check_9325cd749710_39 e a = true) ∧
      ∀ a ∈ check_9325cd749710_39.actions, e.applicable a = .no ∨ documented check_9325cd749710_39 e a = true :=
  complete_iff check_9325cd749710_39 e
set_option maxRecDepth 4096 in
example : tests check_9325cd749710_39 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ec1bc955774da
原文节选
第八条（节选）　开展备案审查工作应当坚持和发展全过程人民民主，保障人民群众对规范性文件备案审查工作的知情权、参与权、表达权、监督权。
同一义务下的连续要求记录
-/
def check_3643bcdc3a72_8 : Rule :=
  ⟨"开展备案审查工作", ["坚持和发展全过程人民民主", "保障人民群众对规范性文件备案审查工作的知情权、参与权、表达权、监督权"]⟩
theorem rule_3643bcdc3a72_8 (e : Evidence) :
    complete check_3643bcdc3a72_8 e = true ↔ e.sameCase = true ∧ e.context check_3643bcdc3a72_8.subject = .yes ∧
      (∃ a ∈ check_3643bcdc3a72_8.actions, documented check_3643bcdc3a72_8 e a = true) ∧
      ∀ a ∈ check_3643bcdc3a72_8.actions, e.applicable a = .no ∨ documented check_3643bcdc3a72_8 e a = true :=
  complete_iff check_3643bcdc3a72_8 e
set_option maxRecDepth 4096 in
example : tests check_3643bcdc3a72_8 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第二十四条（节选）　产生工业固体废物的工业园区应当按照有关规定建设工业固体废物集中收集、贮存、处置设施和场所，并加强工业固体废物综合利用。
同一义务下的连续要求记录
-/
def check_81eb94a0b204_24 : Rule :=
  ⟨"产生工业固体废物的工业园区", ["按照有关规定建设工业固体废物集中收集、贮存、处置设施和场所", "并加强工业固体废物综合利用"]⟩
theorem rule_81eb94a0b204_24 (e : Evidence) :
    complete check_81eb94a0b204_24 e = true ↔ e.sameCase = true ∧ e.context check_81eb94a0b204_24.subject = .yes ∧
      (∃ a ∈ check_81eb94a0b204_24.actions, documented check_81eb94a0b204_24 e a = true) ∧
      ∀ a ∈ check_81eb94a0b204_24.actions, e.applicable a = .no ∨ documented check_81eb94a0b204_24 e a = true :=
  complete_iff check_81eb94a0b204_24 e
set_option maxRecDepth 4096 in
example : tests check_81eb94a0b204_24 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第十三条（节选）　编制国土空间规划应当发挥主体功能区作为国土空间开发保护基础制度作用，优化细化主体功能分区，明确主体功能定位，引导资源要素合理配置，促进区域功能优势互补、协同发展。
同一义务下的连续要求记录
-/
def check_2621b1950e60_13 : Rule :=
  ⟨"编制国土空间规划", ["发挥主体功能区作为国土空间开发保护基础制度作用", "优化细化主体功能分区", "明确主体功能定位", "引导资源要素合理配置", "促进区域功能优势互补、协同发展"]⟩
theorem rule_2621b1950e60_13 (e : Evidence) :
    complete check_2621b1950e60_13 e = true ↔ e.sameCase = true ∧ e.context check_2621b1950e60_13.subject = .yes ∧
      (∃ a ∈ check_2621b1950e60_13.actions, documented check_2621b1950e60_13 e a = true) ∧
      ∀ a ∈ check_2621b1950e60_13.actions, e.applicable a = .no ∨ documented check_2621b1950e60_13 e a = true :=
  complete_iff check_2621b1950e60_13 e
set_option maxRecDepth 4096 in
example : tests check_2621b1950e60_13 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第二十六条（节选）　国土空间相关专项规划在编制过程中应当加强与有关国土空间规划的衔接，在报批前由自然资源主管部门进行符合性核对。
同一义务下的连续要求记录
-/
def check_2621b1950e60_26 : Rule :=
  ⟨"国土空间相关专项规划在编制过程中", ["加强与有关国土空间规划的衔接", "在报批前由自然资源主管部门进行符合性核对"]⟩
theorem rule_2621b1950e60_26 (e : Evidence) :
    complete check_2621b1950e60_26 e = true ↔ e.sameCase = true ∧ e.context check_2621b1950e60_26.subject = .yes ∧
      (∃ a ∈ check_2621b1950e60_26.actions, documented check_2621b1950e60_26 e a = true) ∧
      ∀ a ∈ check_2621b1950e60_26.actions, e.applicable a = .no ∨ documented check_2621b1950e60_26 e a = true :=
  complete_iff check_2621b1950e60_26 e
set_option maxRecDepth 4096 in
example : tests check_2621b1950e60_26 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第三十九条（节选）　地下空间开发利用应当符合国土空间规划，遵循统筹安排、综合开发、合理利用、安全可控的原则。
同一义务下的连续要求记录
-/
def check_2621b1950e60_39 : Rule :=
  ⟨"地下空间开发利用", ["符合国土空间规划", "遵循统筹安排、综合开发、合理利用、安全可控的原则"]⟩
theorem rule_2621b1950e60_39 (e : Evidence) :
    complete check_2621b1950e60_39 e = true ↔ e.sameCase = true ∧ e.context check_2621b1950e60_39.subject = .yes ∧
      (∃ a ∈ check_2621b1950e60_39.actions, documented check_2621b1950e60_39 e a = true) ∧
      ∀ a ∈ check_2621b1950e60_39.actions, e.applicable a = .no ∨ documented check_2621b1950e60_39 e a = true :=
  complete_iff check_2621b1950e60_39 e
set_option maxRecDepth 4096 in
example : tests check_2621b1950e60_39 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bf12181a6a
原文节选
第三条（节选）　土壤污染防治应当坚持风险管控，保障农产品质量安全、人居环境安全，推动土壤资源永续利用。
同一义务下的连续要求记录
-/
def check_92d345c53998_3 : Rule :=
  ⟨"土壤污染防治", ["坚持风险管控", "保障农产品质量安全、人居环境安全", "推动土壤资源永续利用"]⟩
theorem rule_92d345c53998_3 (e : Evidence) :
    complete check_92d345c53998_3 e = true ↔ e.sameCase = true ∧ e.context check_92d345c53998_3.subject = .yes ∧
      (∃ a ∈ check_92d345c53998_3.actions, documented check_92d345c53998_3 e a = true) ∧
      ∀ a ∈ check_92d345c53998_3.actions, e.applicable a = .no ∨ documented check_92d345c53998_3 e a = true :=
  complete_iff check_92d345c53998_3 e
set_option maxRecDepth 4096 in
example : tests check_92d345c53998_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区地方储备粮管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a023c80dc5f7a
原文节选
第二十条（节选）　储备粮承储主体应当对储备粮实行专仓（专垛）储存、专人保管、专账记载，保证储备粮账账相符、账实相符。
同一义务下的连续要求记录
-/
def check_1fdda9137c3d_20 : Rule :=
  ⟨"储备粮承储主体", ["对储备粮实行专仓（专垛）储存、专人保管、专账记载", "保证储备粮账账相符、账实相符"]⟩
theorem rule_1fdda9137c3d_20 (e : Evidence) :
    complete check_1fdda9137c3d_20 e = true ↔ e.sameCase = true ∧ e.context check_1fdda9137c3d_20.subject = .yes ∧
      (∃ a ∈ check_1fdda9137c3d_20.actions, documented check_1fdda9137c3d_20 e a = true) ∧
      ∀ a ∈ check_1fdda9137c3d_20.actions, e.applicable a = .no ∨ documented check_1fdda9137c3d_20 e a = true :=
  complete_iff check_1fdda9137c3d_20 e
set_option maxRecDepth 4096 in
example : tests check_1fdda9137c3d_20 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963357ae136064
原文节选
第三条（节选）　房地产开发经营应当符合国土空间规划，按照经济效益、社会效益、环境效益相统一的原则，实行全面规划、合理布局、综合开发、配套建设。
同一义务下的连续要求记录
-/
def check_e556c6cd0450_3 : Rule :=
  ⟨"房地产开发经营", ["符合国土空间规划", "按照经济效益、社会效益、环境效益相统一的原则", "实行全面规划、合理布局、综合开发、配套建设"]⟩
theorem rule_e556c6cd0450_3 (e : Evidence) :
    complete check_e556c6cd0450_3 e = true ↔ e.sameCase = true ∧ e.context check_e556c6cd0450_3.subject = .yes ∧
      (∃ a ∈ check_e556c6cd0450_3.actions, documented check_e556c6cd0450_3 e a = true) ∧
      ∀ a ∈ check_e556c6cd0450_3.actions, e.applicable a = .no ∨ documented check_e556c6cd0450_3 e a = true :=
  complete_iff check_e556c6cd0450_3 e
set_option maxRecDepth 4096 in
example : tests check_e556c6cd0450_3 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区城镇地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828fc766bce
原文节选
第十一条（节选）　地下管线工程建设应当进行放线、验线和规划核实，保证工程施工与规划设计相一致。
同一义务下的连续要求记录
-/
def check_fbf0b50c0bdb_11 : Rule :=
  ⟨"地下管线工程建设", ["进行放线、验线和规划核实", "保证工程施工与规划设计相一致"]⟩
theorem rule_fbf0b50c0bdb_11 (e : Evidence) :
    complete check_fbf0b50c0bdb_11 e = true ↔ e.sameCase = true ∧ e.context check_fbf0b50c0bdb_11.subject = .yes ∧
      (∃ a ∈ check_fbf0b50c0bdb_11.actions, documented check_fbf0b50c0bdb_11 e a = true) ∧
      ∀ a ∈ check_fbf0b50c0bdb_11.actions, e.applicable a = .no ∨ documented check_fbf0b50c0bdb_11 e a = true :=
  complete_iff check_fbf0b50c0bdb_11 e
set_option maxRecDepth 4096 in
example : tests check_fbf0b50c0bdb_11 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区奶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
原文节选
第二十一条（节选）　生鲜乳收购、销售双方应当遵循平等、自愿、公平、诚信原则，依法签订书面合同，明确约定生鲜乳收购数量、收购价格、质量要求、履行期限等交易内容。
同一义务下的连续要求记录
-/
def check_ebafe9aca48f_21 : Rule :=
  ⟨"生鲜乳收购、销售双方", ["遵循平等、自愿、公平、诚信原则", "依法签订书面合同", "明确约定生鲜乳收购数量、收购价格、质量要求、履行期限等交易内容"]⟩
theorem rule_ebafe9aca48f_21 (e : Evidence) :
    complete check_ebafe9aca48f_21 e = true ↔ e.sameCase = true ∧ e.context check_ebafe9aca48f_21.subject = .yes ∧
      (∃ a ∈ check_ebafe9aca48f_21.actions, documented check_ebafe9aca48f_21 e a = true) ∧
      ∀ a ∈ check_ebafe9aca48f_21.actions, e.applicable a = .no ∨ documented check_ebafe9aca48f_21 e a = true :=
  complete_iff check_ebafe9aca48f_21 e
set_option maxRecDepth 4096 in
example : tests check_ebafe9aca48f_21 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区奶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1fb4e656cb5
原文节选
第三十条（节选）　乳制品生产经营应当依法取得许可，建立健全食品安全管理制度，提高乳制品质量安全管理水平。
同一义务下的连续要求记录
-/
def check_ebafe9aca48f_30 : Rule :=
  ⟨"乳制品生产经营", ["依法取得许可", "建立健全食品安全管理制度", "提高乳制品质量安全管理水平"]⟩
theorem rule_ebafe9aca48f_30 (e : Evidence) :
    complete check_ebafe9aca48f_30 e = true ↔ e.sameCase = true ∧ e.context check_ebafe9aca48f_30.subject = .yes ∧
      (∃ a ∈ check_ebafe9aca48f_30.actions, documented check_ebafe9aca48f_30 e a = true) ∧
      ∀ a ∈ check_ebafe9aca48f_30.actions, e.applicable a = .no ∨ documented check_ebafe9aca48f_30 e a = true :=
  complete_iff check_ebafe9aca48f_30 e
set_option maxRecDepth 4096 in
example : tests check_ebafe9aca48f_30 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第十一条（节选）　宗教团体应当加强组织建设，健全完善民主评议、履职考核、负责人述职等制度。
同一义务下的连续要求记录
-/
def check_cb084507879e_11 : Rule :=
  ⟨"宗教团体", ["加强组织建设", "健全完善民主评议、履职考核、负责人述职等制度"]⟩
theorem rule_cb084507879e_11 (e : Evidence) :
    complete check_cb084507879e_11 e = true ↔ e.sameCase = true ∧ e.context check_cb084507879e_11.subject = .yes ∧
      (∃ a ∈ check_cb084507879e_11.actions, documented check_cb084507879e_11 e a = true) ∧
      ∀ a ∈ check_cb084507879e_11.actions, e.applicable a = .no ∨ documented check_cb084507879e_11 e a = true :=
  complete_iff check_cb084507879e_11 e
set_option maxRecDepth 4096 in
example : tests check_cb084507879e_11 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d94b3670c39
原文节选
第二十条（节选）　居民委员会的工作应当坚持群众路线，实行少数服从多数的民主决策机制和公开透明的工作原则，建立健全居务公开、民主评议等工作制度。
同一义务下的连续要求记录
-/
def check_db5c74670888_20 : Rule :=
  ⟨"居民委员会的工作", ["坚持群众路线", "实行少数服从多数的民主决策机制和公开透明的工作原则", "建立健全居务公开、民主评议等工作制度"]⟩
theorem rule_db5c74670888_20 (e : Evidence) :
    complete check_db5c74670888_20 e = true ↔ e.sameCase = true ∧ e.context check_db5c74670888_20.subject = .yes ∧
      (∃ a ∈ check_db5c74670888_20.actions, documented check_db5c74670888_20 e a = true) ∧
      ∀ a ∈ check_db5c74670888_20.actions, e.applicable a = .no ∨ documented check_db5c74670888_20 e a = true :=
  complete_iff check_db5c74670888_20 e
set_option maxRecDepth 4096 in
example : tests check_db5c74670888_20 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5716c50713
原文节选
第二条（节选）　工会必须遵守和维护宪法，以宪法为根本的活动准则，以经济建设为中心，坚持社会主义道路，坚持人民民主专政，坚持中国共产党的领导，坚持马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想，以铸牢中华民族共同体意识为主线，坚持改革开放，保持和增强政治性、先进性、群众性，依照工会章程独立自主地开展工作。
同一义务下的连续要求记录
-/
def check_14a8966173ab_2 : Rule :=
  ⟨"工会", ["遵守和维护宪法", "以宪法为根本的活动准则", "以经济建设为中心", "坚持社会主义道路", "坚持人民民主专政", "坚持中国共产党的领导", "坚持马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想", "以铸牢中华民族共同体意识为主线", "坚持改革开放", "保持和增强政治性、先进性、群众性", "依照工会章程独立自主地开展工作"]⟩
theorem rule_14a8966173ab_2 (e : Evidence) :
    complete check_14a8966173ab_2 e = true ↔ e.sameCase = true ∧ e.context check_14a8966173ab_2.subject = .yes ∧
      (∃ a ∈ check_14a8966173ab_2.actions, documented check_14a8966173ab_2 e a = true) ∧
      ∀ a ∈ check_14a8966173ab_2.actions, e.applicable a = .no ∨ documented check_14a8966173ab_2 e a = true :=
  complete_iff check_14a8966173ab_2 e
set_option maxRecDepth 4096 in
example : tests check_14a8966173ab_2 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f5716c50713
原文节选
第二十六条（节选）　工会应当健全职工服务体系，组织职工开展维权服务、互助保障、技术革新、劳动竞赛、技能培训、生活救助以及文化体育等活动。
同一义务下的连续要求记录
-/
def check_14a8966173ab_26 : Rule :=
  ⟨"工会", ["健全职工服务体系", "组织职工开展维权服务、互助保障、技术革新、劳动竞赛、技能培训、生活救助以及文化体育等活动"]⟩
theorem rule_14a8966173ab_26 (e : Evidence) :
    complete check_14a8966173ab_26 e = true ↔ e.sameCase = true ∧ e.context check_14a8966173ab_26.subject = .yes ∧
      (∃ a ∈ check_14a8966173ab_26.actions, documented check_14a8966173ab_26 e a = true) ∧
      ∀ a ∈ check_14a8966173ab_26.actions, e.applicable a = .no ∨ documented check_14a8966173ab_26 e a = true :=
  complete_iff check_14a8966173ab_26 e
set_option maxRecDepth 4096 in
example : tests check_14a8966173ab_26 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国未成年人保护法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30d0897863d7
原文节选
第十四条（节选）　婴幼儿照护服务机构、早期教育服务机构、校外培训机构、校外托管机构等应当参照本规定，根据不同年龄阶段未成年人的成长特点和规律做好未成年人保护工作。
同一义务下的连续要求记录
-/
def check_8c3e7e9b926d_14 : Rule :=
  ⟨"婴幼儿照护服务机构、早期教育服务机构、校外培训机构、校外托管机构等", ["参照本规定", "根据不同年龄阶段未成年人的成长特点和规律做好未成年人保护工作"]⟩
theorem rule_8c3e7e9b926d_14 (e : Evidence) :
    complete check_8c3e7e9b926d_14 e = true ↔ e.sameCase = true ∧ e.context check_8c3e7e9b926d_14.subject = .yes ∧
      (∃ a ∈ check_8c3e7e9b926d_14.actions, documented check_8c3e7e9b926d_14 e a = true) ∧
      ∀ a ∈ check_8c3e7e9b926d_14.actions, e.applicable a = .no ∨ documented check_8c3e7e9b926d_14 e a = true :=
  complete_iff check_8c3e7e9b926d_14 e
set_option maxRecDepth 4096 in
example : tests check_8c3e7e9b926d_14 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a
原文节选
第四条（节选）　开发、利用、保护水资源和防治水害应当坚持水资源开发利用与节约保护并重，坚持以水定城、以水定地、以水定人、以水定产，优先满足城乡居民生活用水，保障基本生态用水，统筹生产用水，发挥水资源的多种功能。
同一义务下的连续要求记录
-/
def check_0422c44dafe8_4 : Rule :=
  ⟨"开发、利用、保护水资源和防治水害", ["坚持水资源开发利用与节约保护并重", "坚持以水定城、以水定地、以水定人、以水定产", "优先满足城乡居民生活用水", "保障基本生态用水", "统筹生产用水", "发挥水资源的多种功能"]⟩
theorem rule_0422c44dafe8_4 (e : Evidence) :
    complete check_0422c44dafe8_4 e = true ↔ e.sameCase = true ∧ e.context check_0422c44dafe8_4.subject = .yes ∧
      (∃ a ∈ check_0422c44dafe8_4.actions, documented check_0422c44dafe8_4 e a = true) ∧
      ∀ a ∈ check_0422c44dafe8_4.actions, e.applicable a = .no ∨ documented check_0422c44dafe8_4 e a = true :=
  complete_iff check_0422c44dafe8_4 e
set_option maxRecDepth 4096 in
example : tests check_0422c44dafe8_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a
原文节选
第二十二条（节选）　河道管理范围内的建设项目应当执行经批准的防御洪水方案，落实防汛安全措施，服从防汛指挥机构的防汛统一调度。
同一义务下的连续要求记录
-/
def check_0422c44dafe8_22 : Rule :=
  ⟨"河道管理范围内的建设项目", ["执行经批准的防御洪水方案", "落实防汛安全措施", "服从防汛指挥机构的防汛统一调度"]⟩
theorem rule_0422c44dafe8_22 (e : Evidence) :
    complete check_0422c44dafe8_22 e = true ↔ e.sameCase = true ∧ e.context check_0422c44dafe8_22.subject = .yes ∧
      (∃ a ∈ check_0422c44dafe8_22.actions, documented check_0422c44dafe8_22 e a = true) ∧
      ∀ a ∈ check_0422c44dafe8_22.actions, e.applicable a = .no ∨ documented check_0422c44dafe8_22 e a = true :=
  complete_iff check_0422c44dafe8_22 e
set_option maxRecDepth 4096 in
example : tests check_0422c44dafe8_22 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a
原文节选
第四十条（节选）　取水单位和个人应当依照国家技术标准安装计量设施，保证计量设施正常运行，按照要求提供有关取水统计资料，接受县级以上人民政府水行政主管部门的监督检查，按时足额缴纳水资源费。
同一义务下的连续要求记录
-/
def check_0422c44dafe8_40 : Rule :=
  ⟨"取水单位和个人", ["依照国家技术标准安装计量设施", "保证计量设施正常运行", "按照要求提供有关取水统计资料", "接受县级以上人民政府水行政主管部门的监督检查", "按时足额缴纳水资源费"]⟩
theorem rule_0422c44dafe8_40 (e : Evidence) :
    complete check_0422c44dafe8_40 e = true ↔ e.sameCase = true ∧ e.context check_0422c44dafe8_40.subject = .yes ∧
      (∃ a ∈ check_0422c44dafe8_40.actions, documented check_0422c44dafe8_40 e a = true) ∧
      ∀ a ∈ check_0422c44dafe8_40.actions, e.applicable a = .no ∨ documented check_0422c44dafe8_40 e a = true :=
  complete_iff check_0422c44dafe8_40 e
set_option maxRecDepth 4096 in
example : tests check_0422c44dafe8_40 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b
原文节选
第六条（节选）　自治区节能行政主管部门应当会同有关部门建立节能信息服务平台，完善节能统计、节能标准等专业基础数据库，对生产能耗较高的产品制定单位产品能耗限额，定期发布节能新产品、新技术信息，为社会提供节能指导和服务。
同一义务下的连续要求记录
-/
def check_cc38368cd389_6 : Rule :=
  ⟨"自治区节能行政主管部门", ["会同有关部门建立节能信息服务平台", "完善节能统计、节能标准等专业基础数据库", "对生产能耗较高的产品制定单位产品能耗限额", "定期发布节能新产品、新技术信息", "为社会提供节能指导和服务"]⟩
theorem rule_cc38368cd389_6 (e : Evidence) :
    complete check_cc38368cd389_6 e = true ↔ e.sameCase = true ∧ e.context check_cc38368cd389_6.subject = .yes ∧
      (∃ a ∈ check_cc38368cd389_6.actions, documented check_cc38368cd389_6 e a = true) ∧
      ∀ a ∈ check_cc38368cd389_6.actions, e.applicable a = .no ∨ documented check_cc38368cd389_6 e a = true :=
  complete_iff check_cc38368cd389_6 e
set_option maxRecDepth 4096 in
example : tests check_cc38368cd389_6 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b
原文节选
第三十八条（节选）　自治区节能行政主管部门应当会同相关部门对专项资金支持项目的节能情况进行定期监督检查，对项目完成情况进行评估验收。
同一义务下的连续要求记录
-/
def check_cc38368cd389_38 : Rule :=
  ⟨"自治区节能行政主管部门", ["会同相关部门对专项资金支持项目的节能情况进行定期监督检查", "对项目完成情况进行评估验收"]⟩
theorem rule_cc38368cd389_38 (e : Evidence) :
    complete check_cc38368cd389_38 e = true ↔ e.sameCase = true ∧ e.context check_cc38368cd389_38.subject = .yes ∧
      (∃ a ∈ check_cc38368cd389_38.actions, documented check_cc38368cd389_38 e a = true) ∧
      ∀ a ∈ check_cc38368cd389_38.actions, e.applicable a = .no ∨ documented check_cc38368cd389_38 e a = true :=
  complete_iff check_cc38368cd389_38 e
set_option maxRecDepth 4096 in
example : tests check_cc38368cd389_38 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区家庭服务业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca796f0b00
原文节选
第五条（节选）　县级以上人民政府应当制定家庭服务业发展规划，建立家庭服务业管理协调机制。
同一义务下的连续要求记录
-/
def check_0a83b2fe9373_5 : Rule :=
  ⟨"县级以上人民政府", ["制定家庭服务业发展规划", "建立家庭服务业管理协调机制"]⟩
theorem rule_0a83b2fe9373_5 (e : Evidence) :
    complete check_0a83b2fe9373_5 e = true ↔ e.sameCase = true ∧ e.context check_0a83b2fe9373_5.subject = .yes ∧
      (∃ a ∈ check_0a83b2fe9373_5.actions, documented check_0a83b2fe9373_5 e a = true) ∧
      ∀ a ∈ check_0a83b2fe9373_5.actions, e.applicable a = .no ∨ documented check_0a83b2fe9373_5 e a = true :=
  complete_iff check_0a83b2fe9373_5 e
set_option maxRecDepth 4096 in
example : tests check_0a83b2fe9373_5 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7b0744d0
原文节选
第四条（节选）　岩画保护应当坚持原地保护、适度开放、科学管理、合理利用的原则，保持岩画自然生态和历史风貌的完整性。
同一义务下的连续要求记录
-/
def check_67b64eb1b442_4 : Rule :=
  ⟨"岩画保护", ["坚持原地保护、适度开放、科学管理、合理利用的原则", "保持岩画自然生态和历史风貌的完整性"]⟩
theorem rule_67b64eb1b442_4 (e : Evidence) :
    complete check_67b64eb1b442_4 e = true ↔ e.sameCase = true ∧ e.context check_67b64eb1b442_4.subject = .yes ∧
      (∃ a ∈ check_67b64eb1b442_4.actions, documented check_67b64eb1b442_4 e a = true) ∧
      ∀ a ∈ check_67b64eb1b442_4.actions, e.applicable a = .no ∨ documented check_67b64eb1b442_4 e a = true :=
  complete_iff check_67b64eb1b442_4 e
set_option maxRecDepth 4096 in
example : tests check_67b64eb1b442_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区建设工程造价管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301914fdeb2ae079e
原文节选
第十一条（节选）　制定建设工程造价依据应当与经济社会发展和建设工程技术水平相适应，根据国家规定和市场变化情况适时进行调整，并向社会公布。
同一义务下的连续要求记录
-/
def check_dc8ed44634e3_11 : Rule :=
  ⟨"制定建设工程造价依据", ["与经济社会发展和建设工程技术水平相适应", "根据国家规定和市场变化情况适时进行调整", "并向社会公布"]⟩
theorem rule_dc8ed44634e3_11 (e : Evidence) :
    complete check_dc8ed44634e3_11 e = true ↔ e.sameCase = true ∧ e.context check_dc8ed44634e3_11.subject = .yes ∧
      (∃ a ∈ check_dc8ed44634e3_11.actions, documented check_dc8ed44634e3_11 e a = true) ∧
      ∀ a ∈ check_dc8ed44634e3_11.actions, e.applicable a = .no ∨ documented check_dc8ed44634e3_11 e a = true :=
  complete_iff check_dc8ed44634e3_11 e
set_option maxRecDepth 4096 in
example : tests check_dc8ed44634e3_11 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区引黄古灌区世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201742a112944736d
原文节选
第五条（节选）　引黄古灌区遗产保护应当坚持依法保护、科学规划、稳定功能、统筹协调的原则，保持引黄古灌区遗产的真实性和完整性。
同一义务下的连续要求记录
-/
def check_12ea20c4d814_5 : Rule :=
  ⟨"引黄古灌区遗产保护", ["坚持依法保护、科学规划、稳定功能、统筹协调的原则", "保持引黄古灌区遗产的真实性和完整性"]⟩
theorem rule_12ea20c4d814_5 (e : Evidence) :
    complete check_12ea20c4d814_5 e = true ↔ e.sameCase = true ∧ e.context check_12ea20c4d814_5.subject = .yes ∧
      (∃ a ∈ check_12ea20c4d814_5.actions, documented check_12ea20c4d814_5 e a = true) ∧
      ∀ a ∈ check_12ea20c4d814_5.actions, e.applicable a = .no ∨ documented check_12ea20c4d814_5 e a = true :=
  complete_iff check_12ea20c4d814_5 e
set_option maxRecDepth 4096 in
example : tests check_12ea20c4d814_5 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c7469127608d5
原文节选
第五条（节选）　共产主义青年团应当做好青年志愿服务工作，组织开展大型活动的志愿服务工作，配合民政部门做好志愿服务信息化、教育培训、宣传等工作。
同一义务下的连续要求记录
-/
def check_2ee503995010_5 : Rule :=
  ⟨"共产主义青年团", ["做好青年志愿服务工作", "组织开展大型活动的志愿服务工作", "配合民政部门做好志愿服务信息化、教育培训、宣传等工作"]⟩
theorem rule_2ee503995010_5 (e : Evidence) :
    complete check_2ee503995010_5 e = true ↔ e.sameCase = true ∧ e.context check_2ee503995010_5.subject = .yes ∧
      (∃ a ∈ check_2ee503995010_5.actions, documented check_2ee503995010_5 e a = true) ∧
      ∀ a ∈ check_2ee503995010_5.actions, e.applicable a = .no ∨ documented check_2ee503995010_5 e a = true :=
  complete_iff check_2ee503995010_5 e
set_option maxRecDepth 4096 in
example : tests check_2ee503995010_5 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c7469127608d5
原文节选
第六条（节选）　全社会应当尊重、支持志愿者和志愿服务组织开展志愿服务活动，弘扬奉献、友爱、互助、进步的志愿服务精神。
同一义务下的连续要求记录
-/
def check_2ee503995010_6 : Rule :=
  ⟨"全社会", ["尊重、支持志愿者和志愿服务组织开展志愿服务活动", "弘扬奉献、友爱、互助、进步的志愿服务精神"]⟩
theorem rule_2ee503995010_6 (e : Evidence) :
    complete check_2ee503995010_6 e = true ↔ e.sameCase = true ∧ e.context check_2ee503995010_6.subject = .yes ∧
      (∃ a ∈ check_2ee503995010_6.actions, documented check_2ee503995010_6 e a = true) ∧
      ∀ a ∈ check_2ee503995010_6.actions, e.applicable a = .no ∨ documented check_2ee503995010_6 e a = true :=
  complete_iff check_2ee503995010_6 e
set_option maxRecDepth 4096 in
example : tests check_2ee503995010_6 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第七条（节选）　自治区人民政府应当建立数据资源体系，加强公共数据资源供给，引导企业等主体开放利用数据，促进个人信息相关数据依法合理利用。
同一义务下的连续要求记录
-/
def check_a517d136b85e_7 : Rule :=
  ⟨"自治区人民政府", ["建立数据资源体系", "加强公共数据资源供给", "引导企业等主体开放利用数据", "促进个人信息相关数据依法合理利用"]⟩
theorem rule_a517d136b85e_7 (e : Evidence) :
    complete check_a517d136b85e_7 e = true ↔ e.sameCase = true ∧ e.context check_a517d136b85e_7.subject = .yes ∧
      (∃ a ∈ check_a517d136b85e_7.actions, documented check_a517d136b85e_7 e a = true) ∧
      ∀ a ∈ check_a517d136b85e_7.actions, e.applicable a = .no ∨ documented check_a517d136b85e_7 e a = true :=
  complete_iff check_a517d136b85e_7 e
set_option maxRecDepth 4096 in
example : tests check_a517d136b85e_7 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第二十一条（节选）　自治区人民政府数据主管部门应当按照国家规定统筹建设数据产权登记体系，推进数据产权登记工作。
同一义务下的连续要求记录
-/
def check_a517d136b85e_21 : Rule :=
  ⟨"自治区人民政府数据主管部门", ["按照国家规定统筹建设数据产权登记体系", "推进数据产权登记工作"]⟩
theorem rule_a517d136b85e_21 (e : Evidence) :
    complete check_a517d136b85e_21 e = true ↔ e.sameCase = true ∧ e.context check_a517d136b85e_21.subject = .yes ∧
      (∃ a ∈ check_a517d136b85e_21.actions, documented check_a517d136b85e_21 e a = true) ∧
      ∀ a ∈ check_a517d136b85e_21.actions, e.applicable a = .no ∨ documented check_a517d136b85e_21 e a = true :=
  complete_iff check_a517d136b85e_21 e
set_option maxRecDepth 4096 in
example : tests check_a517d136b85e_21 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第二十六条（节选）　公共数据开放应当遵循公正、公平、安全、便民、无偿的原则，依法有序向社会开放。
同一义务下的连续要求记录
-/
def check_a517d136b85e_26 : Rule :=
  ⟨"公共数据开放", ["遵循公正、公平、安全、便民、无偿的原则", "依法有序向社会开放"]⟩
theorem rule_a517d136b85e_26 (e : Evidence) :
    complete check_a517d136b85e_26 e = true ↔ e.sameCase = true ∧ e.context check_a517d136b85e_26.subject = .yes ∧
      (∃ a ∈ check_a517d136b85e_26.actions, documented check_a517d136b85e_26 e a = true) ∧
      ∀ a ∈ check_a517d136b85e_26.actions, e.applicable a = .no ∨ documented check_a517d136b85e_26 e a = true :=
  complete_iff check_a517d136b85e_26 e
set_option maxRecDepth 4096 in
example : tests check_a517d136b85e_26 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第三十五条（节选）　自治区人民政府及其数据主管等部门应当加强数据产业发展规划引导，推动发展数据采集汇聚、流通交易、开发利用、安全治理和数据基础设施建设等相关产业，推动构建大中小企业融通发展、产业链上下游协同创新的数据产业生态。
同一义务下的连续要求记录
-/
def check_a517d136b85e_35 : Rule :=
  ⟨"自治区人民政府及其数据主管等部门", ["加强数据产业发展规划引导", "推动发展数据采集汇聚、流通交易、开发利用、安全治理和数据基础设施建设等相关产业", "推动构建大中小企业融通发展、产业链上下游协同创新的数据产业生态"]⟩
theorem rule_a517d136b85e_35 (e : Evidence) :
    complete check_a517d136b85e_35 e = true ↔ e.sameCase = true ∧ e.context check_a517d136b85e_35.subject = .yes ∧
      (∃ a ∈ check_a517d136b85e_35.actions, documented check_a517d136b85e_35 e a = true) ∧
      ∀ a ∈ check_a517d136b85e_35.actions, e.applicable a = .no ∨ documented check_a517d136b85e_35 e a = true :=
  complete_iff check_a517d136b85e_35 e
set_option maxRecDepth 4096 in
example : tests check_a517d136b85e_35 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第四十条（节选）　县级以上人民政府应当制定数据产业扶持政策和激励措施，在基础设施建设、专项资金、投资融资、招商引资等方面对数据产业发展给予支持。
同一义务下的连续要求记录
-/
def check_a517d136b85e_40 : Rule :=
  ⟨"县级以上人民政府", ["制定数据产业扶持政策和激励措施", "在基础设施建设、专项资金、投资融资、招商引资等方面对数据产业发展给予支持"]⟩
theorem rule_a517d136b85e_40 (e : Evidence) :
    complete check_a517d136b85e_40 e = true ↔ e.sameCase = true ∧ e.context check_a517d136b85e_40.subject = .yes ∧
      (∃ a ∈ check_a517d136b85e_40.actions, documented check_a517d136b85e_40 e a = true) ∧
      ∀ a ∈ check_a517d136b85e_40.actions, e.applicable a = .no ∨ documented check_a517d136b85e_40 e a = true :=
  complete_iff check_a517d136b85e_40 e
set_option maxRecDepth 4096 in
example : tests check_a517d136b85e_40 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第四十八条（节选）　自治区人民政府应当加强算力、算法、数据高效供给，促进协同发展。
同一义务下的连续要求记录
-/
def check_a517d136b85e_48 : Rule :=
  ⟨"自治区人民政府", ["加强算力、算法、数据高效供给", "促进协同发展"]⟩
theorem rule_a517d136b85e_48 (e : Evidence) :
    complete check_a517d136b85e_48 e = true ↔ e.sameCase = true ∧ e.context check_a517d136b85e_48.subject = .yes ∧
      (∃ a ∈ check_a517d136b85e_48.actions, documented check_a517d136b85e_48 e a = true) ∧
      ∀ a ∈ check_a517d136b85e_48.actions, e.applicable a = .no ∨ documented check_a517d136b85e_48 e a = true :=
  complete_iff check_a517d136b85e_48 e
set_option maxRecDepth 4096 in
example : tests check_a517d136b85e_48 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493
原文节选
第十四条（节选）　自治区人民政府和枸杞产区设区的市、县（市、区）人民政府应当支持培育社会化服务组织，开展枸杞绿色防控、采摘服务、生产与设施制干等专业技术服务。
同一义务下的连续要求记录
-/
def check_acb9fa39af93_14 : Rule :=
  ⟨"自治区人民政府和枸杞产区设区的市、县（市、区）人民政府", ["支持培育社会化服务组织", "开展枸杞绿色防控、采摘服务、生产与设施制干等专业技术服务"]⟩
theorem rule_acb9fa39af93_14 (e : Evidence) :
    complete check_acb9fa39af93_14 e = true ↔ e.sameCase = true ∧ e.context check_acb9fa39af93_14.subject = .yes ∧
      (∃ a ∈ check_acb9fa39af93_14.actions, documented check_acb9fa39af93_14 e a = true) ∧
      ∀ a ∈ check_acb9fa39af93_14.actions, e.applicable a = .no ∨ documented check_acb9fa39af93_14 e a = true :=
  complete_iff check_acb9fa39af93_14 e
set_option maxRecDepth 4096 in
example : tests check_acb9fa39af93_14 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493
原文节选
第二十三条（节选）　自治区人民政府和枸杞产区设区的市、县（市、区）人民政府应当稳定枸杞种植面积，保持枸杞种植规模，促进枸杞产业高质量发展。
同一义务下的连续要求记录
-/
def check_acb9fa39af93_23 : Rule :=
  ⟨"自治区人民政府和枸杞产区设区的市、县（市、区）人民政府", ["稳定枸杞种植面积", "保持枸杞种植规模", "促进枸杞产业高质量发展"]⟩
theorem rule_acb9fa39af93_23 (e : Evidence) :
    complete check_acb9fa39af93_23 e = true ↔ e.sameCase = true ∧ e.context check_acb9fa39af93_23.subject = .yes ∧
      (∃ a ∈ check_acb9fa39af93_23.actions, documented check_acb9fa39af93_23 e a = true) ∧
      ∀ a ∈ check_acb9fa39af93_23.actions, e.applicable a = .no ∨ documented check_acb9fa39af93_23 e a = true :=
  complete_iff check_acb9fa39af93_23 e
set_option maxRecDepth 4096 in
example : tests check_acb9fa39af93_23 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493
原文节选
第二十九条（节选）　自治区人民政府林业草原（枸杞）管理部门应当会同有关部门建立健全枸杞及其制品溯源体系，实现枸杞及其制品质量安全追溯信息管理。
同一义务下的连续要求记录
-/
def check_acb9fa39af93_29 : Rule :=
  ⟨"自治区人民政府林业草原（枸杞）管理部门", ["会同有关部门建立健全枸杞及其制品溯源体系", "实现枸杞及其制品质量安全追溯信息管理"]⟩
theorem rule_acb9fa39af93_29 (e : Evidence) :
    complete check_acb9fa39af93_29 e = true ↔ e.sameCase = true ∧ e.context check_acb9fa39af93_29.subject = .yes ∧
      (∃ a ∈ check_acb9fa39af93_29.actions, documented check_acb9fa39af93_29 e a = true) ∧
      ∀ a ∈ check_acb9fa39af93_29.actions, e.applicable a = .no ∨ documented check_acb9fa39af93_29 e a = true :=
  complete_iff check_acb9fa39af93_29 e
set_option maxRecDepth 4096 in
example : tests check_acb9fa39af93_29 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493
原文节选
第三十六条（节选）　自治区人民政府林业草原（枸杞）管理部门应当建立枸杞及其制品综合信息发布平台，定期向社会发布信息，提供资讯服务。
同一义务下的连续要求记录
-/
def check_acb9fa39af93_36 : Rule :=
  ⟨"自治区人民政府林业草原（枸杞）管理部门", ["建立枸杞及其制品综合信息发布平台", "定期向社会发布信息", "提供资讯服务"]⟩
theorem rule_acb9fa39af93_36 (e : Evidence) :
    complete check_acb9fa39af93_36 e = true ↔ e.sameCase = true ∧ e.context check_acb9fa39af93_36.subject = .yes ∧
      (∃ a ∈ check_acb9fa39af93_36.actions, documented check_acb9fa39af93_36 e a = true) ∧
      ∀ a ∈ check_acb9fa39af93_36.actions, e.applicable a = .no ∨ documented check_acb9fa39af93_36 e a = true :=
  complete_iff check_acb9fa39af93_36 e
set_option maxRecDepth 4096 in
example : tests check_acb9fa39af93_36 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区档案条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b20d161c0129
原文节选
第三十九条（节选）　档案馆应当按照国家和自治区有关规定，建设、运行维护数字档案馆，为档案数字资源的收集、长期安全保存和有效利用提供保障。
同一义务下的连续要求记录
-/
def check_ebb54f093d10_39 : Rule :=
  ⟨"档案馆", ["按照国家和自治区有关规定", "建设、运行维护数字档案馆", "为档案数字资源的收集、长期安全保存和有效利用提供保障"]⟩
theorem rule_ebb54f093d10_39 (e : Evidence) :
    complete check_ebb54f093d10_39 e = true ↔ e.sameCase = true ∧ e.context check_ebb54f093d10_39.subject = .yes ∧
      (∃ a ∈ check_ebb54f093d10_39.actions, documented check_ebb54f093d10_39 e a = true) ∧
      ∀ a ∈ check_ebb54f093d10_39.actions, e.applicable a = .no ∨ documented check_ebb54f093d10_39 e a = true :=
  complete_iff check_ebb54f093d10_39 e
set_option maxRecDepth 4096 in
example : tests check_ebb54f093d10_39 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842dad60256
原文节选
第十一条（节选）　企业事业单位和其他组织的管理人员应当掌握相关法律、法规、规章的规定，提高依法经营、依法管理水平。
同一义务下的连续要求记录
-/
def check_e83f645c482c_11 : Rule :=
  ⟨"企业事业单位和其他组织的管理人员", ["掌握相关法律、法规、规章的规定", "提高依法经营、依法管理水平"]⟩
theorem rule_e83f645c482c_11 (e : Evidence) :
    complete check_e83f645c482c_11 e = true ↔ e.sameCase = true ∧ e.context check_e83f645c482c_11.subject = .yes ∧
      (∃ a ∈ check_e83f645c482c_11.actions, documented check_e83f645c482c_11 e a = true) ∧
      ∀ a ∈ check_e83f645c482c_11.actions, e.applicable a = .no ∨ documented check_e83f645c482c_11 e a = true :=
  complete_iff check_e83f645c482c_11 e
set_option maxRecDepth 4096 in
example : tests check_e83f645c482c_11 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036af0e1638c6
原文节选
第八条（节选）　法律援助人员应当及时为受援人提供符合标准的法律援助，依法维护受援人的合法权益。
同一义务下的连续要求记录
-/
def check_35eb53f3edd1_8 : Rule :=
  ⟨"法律援助人员", ["及时为受援人提供符合标准的法律援助", "依法维护受援人的合法权益"]⟩
theorem rule_35eb53f3edd1_8 (e : Evidence) :
    complete check_35eb53f3edd1_8 e = true ↔ e.sameCase = true ∧ e.context check_35eb53f3edd1_8.subject = .yes ∧
      (∃ a ∈ check_35eb53f3edd1_8.actions, documented check_35eb53f3edd1_8 e a = true) ∧
      ∀ a ∈ check_35eb53f3edd1_8.actions, e.applicable a = .no ∨ documented check_35eb53f3edd1_8 e a = true :=
  complete_iff check_35eb53f3edd1_8 e
set_option maxRecDepth 4096 in
example : tests check_35eb53f3edd1_8 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8141caf15a2a
原文节选
第四条（节选）　法治宣传教育工作应当坚持中国共产党的领导，坚持以人民为中心，坚持服务大局，坚持与法治实践深度融合。
同一义务下的连续要求记录
-/
def check_66198c7e8493_4 : Rule :=
  ⟨"法治宣传教育工作", ["坚持中国共产党的领导", "坚持以人民为中心", "坚持服务大局", "坚持与法治实践深度融合"]⟩
theorem rule_66198c7e8493_4 (e : Evidence) :
    complete check_66198c7e8493_4 e = true ↔ e.sameCase = true ∧ e.context check_66198c7e8493_4.subject = .yes ∧
      (∃ a ∈ check_66198c7e8493_4.actions, documented check_66198c7e8493_4 e a = true) ∧
      ∀ a ∈ check_66198c7e8493_4.actions, e.applicable a = .no ∨ documented check_66198c7e8493_4 e a = true :=
  complete_iff check_66198c7e8493_4 e
set_option maxRecDepth 4096 in
example : tests check_66198c7e8493_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8141caf15a2a
原文节选
第十一条（节选）　企业事业单位和其他组织的管理人员应当掌握相关法律、法规、规章的规定，提高依法经营、依法管理水平。
同一义务下的连续要求记录
-/
def check_66198c7e8493_11 : Rule :=
  ⟨"企业事业单位和其他组织的管理人员", ["掌握相关法律、法规、规章的规定", "提高依法经营、依法管理水平"]⟩
theorem rule_66198c7e8493_11 (e : Evidence) :
    complete check_66198c7e8493_11 e = true ↔ e.sameCase = true ∧ e.context check_66198c7e8493_11.subject = .yes ∧
      (∃ a ∈ check_66198c7e8493_11.actions, documented check_66198c7e8493_11 e a = true) ∧
      ∀ a ∈ check_66198c7e8493_11.actions, e.applicable a = .no ∨ documented check_66198c7e8493_11 e a = true :=
  complete_iff check_66198c7e8493_11 e
set_option maxRecDepth 4096 in
example : tests check_66198c7e8493_11 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f4f594a068e
原文节选
第十条（节选）　县级以上人民政府林业草原主管部门、新闻媒体应当加强湿地保护的宣传教育，普及湿地知识，增强公民湿地保护意识。
同一义务下的连续要求记录
-/
def check_d54ad78be947_10 : Rule :=
  ⟨"县级以上人民政府林业草原主管部门、新闻媒体", ["加强湿地保护的宣传教育", "普及湿地知识", "增强公民湿地保护意识"]⟩
theorem rule_d54ad78be947_10 (e : Evidence) :
    complete check_d54ad78be947_10 e = true ↔ e.sameCase = true ∧ e.context check_d54ad78be947_10.subject = .yes ∧
      (∃ a ∈ check_d54ad78be947_10.actions, documented check_d54ad78be947_10 e a = true) ∧
      ∀ a ∈ check_d54ad78be947_10.actions, e.applicable a = .no ∨ documented check_d54ad78be947_10 e a = true :=
  complete_iff check_d54ad78be947_10 e
set_option maxRecDepth 4096 in
example : tests check_d54ad78be947_10 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
原文节选
第二十五条（节选）　单位燃气用户还应当建立健全安全管理制度，加强对操作维护人员燃气安全知识和操作技能的培训。
同一义务下的连续要求记录
-/
def check_31dd8a21a374_25 : Rule :=
  ⟨"单位燃气用户还", ["建立健全安全管理制度", "加强对操作维护人员燃气安全知识和操作技能的培训"]⟩
theorem rule_31dd8a21a374_25 (e : Evidence) :
    complete check_31dd8a21a374_25 e = true ↔ e.sameCase = true ∧ e.context check_31dd8a21a374_25.subject = .yes ∧
      (∃ a ∈ check_31dd8a21a374_25.actions, documented check_31dd8a21a374_25 e a = true) ∧
      ∀ a ∈ check_31dd8a21a374_25.actions, e.applicable a = .no ∨ documented check_31dd8a21a374_25 e a = true :=
  complete_iff check_31dd8a21a374_25 e
set_option maxRecDepth 4096 in
example : tests check_31dd8a21a374_25 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区生态保护红线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d725a1170c9
原文节选
第二十条（节选）　自治区人民政府应当建立生态保护补偿机制，按照国家规定明确补偿范围，合理确定补偿标准，完善生态保护财政转移支付政策，促进生态保护红线和其他区域协调发展。
同一义务下的连续要求记录
-/
def check_b3316b2921b1_20 : Rule :=
  ⟨"自治区人民政府", ["建立生态保护补偿机制", "按照国家规定明确补偿范围", "合理确定补偿标准", "完善生态保护财政转移支付政策", "促进生态保护红线和其他区域协调发展"]⟩
theorem rule_b3316b2921b1_20 (e : Evidence) :
    complete check_b3316b2921b1_20 e = true ↔ e.sameCase = true ∧ e.context check_b3316b2921b1_20.subject = .yes ∧
      (∃ a ∈ check_b3316b2921b1_20.actions, documented check_b3316b2921b1_20 e a = true) ∧
      ∀ a ∈ check_b3316b2921b1_20.actions, e.applicable a = .no ∨ documented check_b3316b2921b1_20 e a = true :=
  complete_iff check_b3316b2921b1_20 e
set_option maxRecDepth 4096 in
example : tests check_b3316b2921b1_20 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区生态环境教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d69c8b707f2
原文节选
第五条（节选）　生态环境教育工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为主线，以黄河流域生态保护和高质量发展先行区建设为牵引，遵循统一组织、突出重点、分类指导，实行经常教育与集中教育相结合、普及教育与重点教育相结合、理论教育与实践教育相结合的原则。
同一义务下的连续要求记录
-/
def check_7edd445f21b1_5 : Rule :=
  ⟨"生态环境教育工作", ["坚持中国共产党的领导", "以铸牢中华民族共同体意识为主线", "以黄河流域生态保护和高质量发展先行区建设为牵引", "遵循统一组织、突出重点、分类指导", "实行经常教育与集中教育相结合、普及教育与重点教育相结合、理论教育与实践教育相结合的原则"]⟩
theorem rule_7edd445f21b1_5 (e : Evidence) :
    complete check_7edd445f21b1_5 e = true ↔ e.sameCase = true ∧ e.context check_7edd445f21b1_5.subject = .yes ∧
      (∃ a ∈ check_7edd445f21b1_5.actions, documented check_7edd445f21b1_5 e a = true) ∧
      ∀ a ∈ check_7edd445f21b1_5.actions, e.applicable a = .no ∨ documented check_7edd445f21b1_5 e a = true :=
  complete_iff check_7edd445f21b1_5 e
set_option maxRecDepth 4096 in
example : tests check_7edd445f21b1_5 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区生态环境教育条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d69c8b707f2
原文节选
第二十五条（节选）　报刊、广播、电视等新闻媒体和网络服务提供者应当开设经常性生态环境教育栏目、节目，开展公益性生态环境教育宣传活动。
同一义务下的连续要求记录
-/
def check_7edd445f21b1_25 : Rule :=
  ⟨"报刊、广播、电视等新闻媒体和网络服务提供者", ["开设经常性生态环境教育栏目、节目", "开展公益性生态环境教育宣传活动"]⟩
theorem rule_7edd445f21b1_25 (e : Evidence) :
    complete check_7edd445f21b1_25 e = true ↔ e.sameCase = true ∧ e.context check_7edd445f21b1_25.subject = .yes ∧
      (∃ a ∈ check_7edd445f21b1_25.actions, documented check_7edd445f21b1_25 e a = true) ∧
      ∀ a ∈ check_7edd445f21b1_25.actions, e.applicable a = .no ∨ documented check_7edd445f21b1_25 e a = true :=
  complete_iff check_7edd445f21b1_25 e
set_option maxRecDepth 4096 in
example : tests check_7edd445f21b1_25 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec106bc7c25
原文节选
第六条（节选）　各级人民政府及其有关部门、新闻媒体应当加强饮用水卫生宣传教育，普及饮用水卫生知识。
同一义务下的连续要求记录
-/
def check_ab2880f1a728_6 : Rule :=
  ⟨"各级人民政府及其有关部门、新闻媒体", ["加强饮用水卫生宣传教育", "普及饮用水卫生知识"]⟩
theorem rule_ab2880f1a728_6 (e : Evidence) :
    complete check_ab2880f1a728_6 e = true ↔ e.sameCase = true ∧ e.context check_ab2880f1a728_6.subject = .yes ∧
      (∃ a ∈ check_ab2880f1a728_6.actions, documented check_ab2880f1a728_6 e a = true) ∧
      ∀ a ∈ check_ab2880f1a728_6.actions, e.applicable a = .no ∨ documented check_ab2880f1a728_6 e a = true :=
  complete_iff check_ab2880f1a728_6 e
set_option maxRecDepth 4096 in
example : tests check_ab2880f1a728_6 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第十四条（节选）　自治区负有知识产权管理职责的部门应当建立健全知识产权维权援助制度，完善维权援助工作体系，为有知识产权维权需求的自然人、法人和非法人组织提供公益援助。
同一义务下的连续要求记录
-/
def check_34823ee79c50_14 : Rule :=
  ⟨"自治区负有知识产权管理职责的部门", ["建立健全知识产权维权援助制度", "完善维权援助工作体系", "为有知识产权维权需求的自然人、法人和非法人组织提供公益援助"]⟩
theorem rule_34823ee79c50_14 (e : Evidence) :
    complete check_34823ee79c50_14 e = true ↔ e.sameCase = true ∧ e.context check_34823ee79c50_14.subject = .yes ∧
      (∃ a ∈ check_34823ee79c50_14.actions, documented check_34823ee79c50_14 e a = true) ∧
      ∀ a ∈ check_34823ee79c50_14.actions, e.applicable a = .no ∨ documented check_34823ee79c50_14 e a = true :=
  complete_iff check_34823ee79c50_14 e
set_option maxRecDepth 4096 in
example : tests check_34823ee79c50_14 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第二十五条（节选）　自治区应当建立和完善知识产权纠纷多元化解机制，促进知识产权调解、行政裁决、行政复议、仲裁、诉讼等纠纷解决途径的有效衔接，保护当事人合法权益，维护公平竞争的市场秩序。
同一义务下的连续要求记录
-/
def check_34823ee79c50_25 : Rule :=
  ⟨"自治区", ["建立和完善知识产权纠纷多元化解机制", "促进知识产权调解、行政裁决、行政复议、仲裁、诉讼等纠纷解决途径的有效衔接", "保护当事人合法权益", "维护公平竞争的市场秩序"]⟩
theorem rule_34823ee79c50_25 (e : Evidence) :
    complete check_34823ee79c50_25 e = true ↔ e.sameCase = true ∧ e.context check_34823ee79c50_25.subject = .yes ∧
      (∃ a ∈ check_34823ee79c50_25.actions, documented check_34823ee79c50_25 e a = true) ∧
      ∀ a ∈ check_34823ee79c50_25.actions, e.applicable a = .no ∨ documented check_34823ee79c50_25 e a = true :=
  complete_iff check_34823ee79c50_25 e
set_option maxRecDepth 4096 in
example : tests check_34823ee79c50_25 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第四十条（节选）　自治区人民政府应当根据地区特点和优势，加强对地理标志的保护和运用，支持地理标志产品保护申请、地理标志商标注册申请，完善地理标志品牌培育制度，推动地理标志与特色产业发展、生态文明建设、历史文化传承以及乡村振兴有机融合，提升地理标志品牌影响力和产品附加值。
同一义务下的连续要求记录
-/
def check_34823ee79c50_40 : Rule :=
  ⟨"自治区人民政府", ["根据地区特点和优势", "加强对地理标志的保护和运用", "支持地理标志产品保护申请、地理标志商标注册申请", "完善地理标志品牌培育制度", "推动地理标志与特色产业发展、生态文明建设、历史文化传承以及乡村振兴有机融合", "提升地理标志品牌影响力和产品附加值"]⟩
theorem rule_34823ee79c50_40 (e : Evidence) :
    complete check_34823ee79c50_40 e = true ↔ e.sameCase = true ∧ e.context check_34823ee79c50_40.subject = .yes ∧
      (∃ a ∈ check_34823ee79c50_40.actions, documented check_34823ee79c50_40 e a = true) ∧
      ∀ a ∈ check_34823ee79c50_40.actions, e.applicable a = .no ∨ documented check_34823ee79c50_40 e a = true :=
  complete_iff check_34823ee79c50_40 e
set_option maxRecDepth 4096 in
example : tests check_34823ee79c50_40 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b1f545d26c85
原文节选
第五十四条（节选）　自治区负有知识产权管理职责的部门应当会同有关部门建立健全技术出口中涉及的知识产权对外转让的审查程序和规则，依法加强涉及国家安全的知识产权对外转让行为管理。
同一义务下的连续要求记录
-/
def check_34823ee79c50_54 : Rule :=
  ⟨"自治区负有知识产权管理职责的部门", ["会同有关部门建立健全技术出口中涉及的知识产权对外转让的审查程序和规则", "依法加强涉及国家安全的知识产权对外转让行为管理"]⟩
theorem rule_34823ee79c50_54 (e : Evidence) :
    complete check_34823ee79c50_54 e = true ↔ e.sameCase = true ∧ e.context check_34823ee79c50_54.subject = .yes ∧
      (∃ a ∈ check_34823ee79c50_54.actions, documented check_34823ee79c50_54 e a = true) ∧
      ∀ a ∈ check_34823ee79c50_54.actions, e.applicable a = .no ∨ documented check_34823ee79c50_54 e a = true :=
  complete_iff check_34823ee79c50_54 e
set_option maxRecDepth 4096 in
example : tests check_34823ee79c50_54 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8135afed2e41
原文节选
第五十八条（节选）　县级以上人民政府应当制定信用服务行业发展相关措施，加强对信用服务机构的培育、规范和管理，支持、引导、培育信用服务市场健康发展。
同一义务下的连续要求记录
-/
def check_54615066a49c_58 : Rule :=
  ⟨"县级以上人民政府", ["制定信用服务行业发展相关措施", "加强对信用服务机构的培育、规范和管理", "支持、引导、培育信用服务市场健康发展"]⟩
theorem rule_54615066a49c_58 (e : Evidence) :
    complete check_54615066a49c_58 e = true ↔ e.sameCase = true ∧ e.context check_54615066a49c_58.subject = .yes ∧
      (∃ a ∈ check_54615066a49c_58.actions, documented check_54615066a49c_58 e a = true) ∧
      ∀ a ∈ check_54615066a49c_58.actions, e.applicable a = .no ∨ documented check_54615066a49c_58 e a = true :=
  complete_iff check_54615066a49c_58 e
set_option maxRecDepth 4096 in
example : tests check_54615066a49c_58 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区社会科学普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da1fec1906
原文节选
第四条（节选）　社会科学普及工作应当坚持政府主导、社会支持、全民参与的方针，实行理论与实践相结合、经常性与实效性相结合、普及与提高相结合的原则。
同一义务下的连续要求记录
-/
def check_5f8f937f020a_4 : Rule :=
  ⟨"社会科学普及工作", ["坚持政府主导、社会支持、全民参与的方针", "实行理论与实践相结合、经常性与实效性相结合、普及与提高相结合的原则"]⟩
theorem rule_5f8f937f020a_4 (e : Evidence) :
    complete check_5f8f937f020a_4 e = true ↔ e.sameCase = true ∧ e.context check_5f8f937f020a_4.subject = .yes ∧
      (∃ a ∈ check_5f8f937f020a_4.actions, documented check_5f8f937f020a_4 e a = true) ∧
      ∀ a ∈ check_5f8f937f020a_4.actions, e.applicable a = .no ∨ documented check_5f8f937f020a_4 e a = true :=
  complete_iff check_5f8f937f020a_4 e
set_option maxRecDepth 4096 in
example : tests check_5f8f937f020a_4 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d66661207bf
原文节选
第二十九条（节选）　县级以上人民政府应当制定支持科普产业发展的政策措施，通过政府购买服务、以奖代补等方式鼓励和支持社会力量开展科普活动，促进科普动漫、科幻影视、科普旅游、科普会展等科普产业发展。
同一义务下的连续要求记录
-/
def check_01dabb1abfae_29 : Rule :=
  ⟨"县级以上人民政府", ["制定支持科普产业发展的政策措施", "通过政府购买服务、以奖代补等方式鼓励和支持社会力量开展科普活动", "促进科普动漫、科幻影视、科普旅游、科普会展等科普产业发展"]⟩
theorem rule_01dabb1abfae_29 (e : Evidence) :
    complete check_01dabb1abfae_29 e = true ↔ e.sameCase = true ∧ e.context check_01dabb1abfae_29.subject = .yes ∧
      (∃ a ∈ check_01dabb1abfae_29.actions, documented check_01dabb1abfae_29 e a = true) ∧
      ∀ a ∈ check_01dabb1abfae_29.actions, e.applicable a = .no ∨ documented check_01dabb1abfae_29 e a = true :=
  complete_iff check_01dabb1abfae_29 e
set_option maxRecDepth 4096 in
example : tests check_01dabb1abfae_29 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d66661207bf
原文节选
第三十一条（节选）　自治区人民政府科学技术行政部门应当会同自治区科学技术协会统筹全区科普赛事活动，定期举办全区青少年科技创新大赛、科普讲解大赛等科普赛事。
同一义务下的连续要求记录
-/
def check_01dabb1abfae_31 : Rule :=
  ⟨"自治区人民政府科学技术行政部门", ["会同自治区科学技术协会统筹全区科普赛事活动", "定期举办全区青少年科技创新大赛、科普讲解大赛等科普赛事"]⟩
theorem rule_01dabb1abfae_31 (e : Evidence) :
    complete check_01dabb1abfae_31 e = true ↔ e.sameCase = true ∧ e.context check_01dabb1abfae_31.subject = .yes ∧
      (∃ a ∈ check_01dabb1abfae_31.actions, documented check_01dabb1abfae_31 e a = true) ∧
      ∀ a ∈ check_01dabb1abfae_31.actions, e.applicable a = .no ∨ documented check_01dabb1abfae_31 e a = true :=
  complete_iff check_01dabb1abfae_31 e
set_option maxRecDepth 4096 in
example : tests check_01dabb1abfae_31 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d66661207bf
原文节选
第四十五条（节选）　自治区科学技术协会应当会同有关部门建立科普资源名录，对科普资源种类、数量、内容、分布等情况进行登记，及时向社会公布，并实行动态管理。
同一义务下的连续要求记录
-/
def check_01dabb1abfae_45 : Rule :=
  ⟨"自治区科学技术协会", ["会同有关部门建立科普资源名录", "对科普资源种类、数量、内容、分布等情况进行登记", "及时向社会公布", "并实行动态管理"]⟩
theorem rule_01dabb1abfae_45 (e : Evidence) :
    complete check_01dabb1abfae_45 e = true ↔ e.sameCase = true ∧ e.context check_01dabb1abfae_45.subject = .yes ∧
      (∃ a ∈ check_01dabb1abfae_45.actions, documented check_01dabb1abfae_45 e a = true) ∧
      ∀ a ∈ check_01dabb1abfae_45.actions, e.applicable a = .no ∨ documented check_01dabb1abfae_45 e a = true :=
  complete_iff check_01dabb1abfae_45 e
set_option maxRecDepth 4096 in
example : tests check_01dabb1abfae_45 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第七条（节选）　各类园区应当采取有效措施推动园区科学技术进步，为企业科技创新提供帮助和支持。
同一义务下的连续要求记录
-/
def check_898d4aa30c8c_7 : Rule :=
  ⟨"各类园区", ["采取有效措施推动园区科学技术进步", "为企业科技创新提供帮助和支持"]⟩
theorem rule_898d4aa30c8c_7 (e : Evidence) :
    complete check_898d4aa30c8c_7 e = true ↔ e.sameCase = true ∧ e.context check_898d4aa30c8c_7.subject = .yes ∧
      (∃ a ∈ check_898d4aa30c8c_7.actions, documented check_898d4aa30c8c_7 e a = true) ∧
      ∀ a ∈ check_898d4aa30c8c_7.actions, e.applicable a = .no ∨ documented check_898d4aa30c8c_7 e a = true :=
  complete_iff check_898d4aa30c8c_7 e
set_option maxRecDepth 4096 in
example : tests check_898d4aa30c8c_7 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第九条（节选）　企业事业单位、社会组织和科学技术人员应当增强自主创新能力，提高创造、运用、保护、管理和服务知识产权的能力，提高知识产权质量。
同一义务下的连续要求记录
-/
def check_898d4aa30c8c_9 : Rule :=
  ⟨"企业事业单位、社会组织和科学技术人员", ["增强自主创新能力", "提高创造、运用、保护、管理和服务知识产权的能力", "提高知识产权质量"]⟩
theorem rule_898d4aa30c8c_9 (e : Evidence) :
    complete check_898d4aa30c8c_9 e = true ↔ e.sameCase = true ∧ e.context check_898d4aa30c8c_9.subject = .yes ∧
      (∃ a ∈ check_898d4aa30c8c_9.actions, documented check_898d4aa30c8c_9 e a = true) ∧
      ∀ a ∈ check_898d4aa30c8c_9.actions, e.applicable a = .no ∨ documented check_898d4aa30c8c_9 e a = true :=
  complete_iff check_898d4aa30c8c_9 e
set_option maxRecDepth 4096 in
example : tests check_898d4aa30c8c_9 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c813a17521f07
原文节选
第六十二条（节选）　科学技术研究开发机构、高等学校、企业事业单位等应当履行科研诚信和科技伦理治理主体责任，加强对科技活动的诚信和伦理管理。
同一义务下的连续要求记录
-/
def check_898d4aa30c8c_62 : Rule :=
  ⟨"科学技术研究开发机构、高等学校、企业事业单位等", ["履行科研诚信和科技伦理治理主体责任", "加强对科技活动的诚信和伦理管理"]⟩
theorem rule_898d4aa30c8c_62 (e : Evidence) :
    complete check_898d4aa30c8c_62 e = true ↔ e.sameCase = true ∧ e.context check_898d4aa30c8c_62.subject = .yes ∧
      (∃ a ∈ check_898d4aa30c8c_62.actions, documented check_898d4aa30c8c_62 e a = true) ∧
      ∀ a ∈ check_898d4aa30c8c_62.actions, e.applicable a = .no ∨ documented check_898d4aa30c8c_62 e a = true :=
  complete_iff check_898d4aa30c8c_62 e
set_option maxRecDepth 4096 in
example : tests check_898d4aa30c8c_62 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f3a6fe540f3a
原文节选
第十一条（节选）　家庭成员之间应当互相关爱，创造积极乐观、健康向上、文明和睦的家庭环境。
同一义务下的连续要求记录
-/
def check_375cf2a653a3_11 : Rule :=
  ⟨"家庭成员之间", ["互相关爱", "创造积极乐观、健康向上、文明和睦的家庭环境"]⟩
theorem rule_375cf2a653a3_11 (e : Evidence) :
    complete check_375cf2a653a3_11 e = true ↔ e.sameCase = true ∧ e.context check_375cf2a653a3_11.subject = .yes ∧
      (∃ a ∈ check_375cf2a653a3_11.actions, documented check_375cf2a653a3_11 e a = true) ∧
      ∀ a ∈ check_375cf2a653a3_11.actions, e.applicable a = .no ∨ documented check_375cf2a653a3_11 e a = true :=
  complete_iff check_375cf2a653a3_11 e
set_option maxRecDepth 4096 in
example : tests check_375cf2a653a3_11 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d72595a732a
原文节选
第六条（节选）　县级以上人民政府应当制定推动绿色建筑发展的政策措施，鼓励和支持绿色建筑技术的研究、开发、示范、推广和宣传，促进绿色建筑技术进步与创新。
同一义务下的连续要求记录
-/
def check_91cf92da8b5d_6 : Rule :=
  ⟨"县级以上人民政府", ["制定推动绿色建筑发展的政策措施", "鼓励和支持绿色建筑技术的研究、开发、示范、推广和宣传", "促进绿色建筑技术进步与创新"]⟩
theorem rule_91cf92da8b5d_6 (e : Evidence) :
    complete check_91cf92da8b5d_6 e = true ↔ e.sameCase = true ∧ e.context check_91cf92da8b5d_6.subject = .yes ∧
      (∃ a ∈ check_91cf92da8b5d_6.actions, documented check_91cf92da8b5d_6 e a = true) ∧
      ∀ a ∈ check_91cf92da8b5d_6.actions, e.applicable a = .no ∨ documented check_91cf92da8b5d_6 e a = true :=
  complete_iff check_91cf92da8b5d_6 e
set_option maxRecDepth 4096 in
example : tests check_91cf92da8b5d_6 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d72595a732a
原文节选
第七条（节选）　编制国土空间规划应当坚持绿色发展原则，落实生态环保、能源综合利用、水资源综合利用、土地节约集约利用、固体废弃物综合利用等要求。
同一义务下的连续要求记录
-/
def check_91cf92da8b5d_7 : Rule :=
  ⟨"编制国土空间规划", ["坚持绿色发展原则", "落实生态环保、能源综合利用、水资源综合利用、土地节约集约利用、固体废弃物综合利用等要求"]⟩
theorem rule_91cf92da8b5d_7 (e : Evidence) :
    complete check_91cf92da8b5d_7 e = true ↔ e.sameCase = true ∧ e.context check_91cf92da8b5d_7.subject = .yes ∧
      (∃ a ∈ check_91cf92da8b5d_7.actions, documented check_91cf92da8b5d_7 e a = true) ∧
      ∀ a ∈ check_91cf92da8b5d_7.actions, e.applicable a = .no ∨ documented check_91cf92da8b5d_7 e a = true :=
  complete_iff check_91cf92da8b5d_7 e
set_option maxRecDepth 4096 in
example : tests check_91cf92da8b5d_7 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

/- 《宁夏回族自治区绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d72595a732a
原文节选
第二十一条（节选）　自治区人民政府节能主管部门、住房城乡建设主管部门应当会同有关部门制定机关办公建筑和大型公共建筑能耗定额指标，并向社会公布。
同一义务下的连续要求记录
-/
def check_91cf92da8b5d_21 : Rule :=
  ⟨"自治区人民政府节能主管部门、住房城乡建设主管部门", ["会同有关部门制定机关办公建筑和大型公共建筑能耗定额指标", "并向社会公布"]⟩
theorem rule_91cf92da8b5d_21 (e : Evidence) :
    complete check_91cf92da8b5d_21 e = true ↔ e.sameCase = true ∧ e.context check_91cf92da8b5d_21.subject = .yes ∧
      (∃ a ∈ check_91cf92da8b5d_21.actions, documented check_91cf92da8b5d_21 e a = true) ∧
      ∀ a ∈ check_91cf92da8b5d_21.actions, e.applicable a = .no ∨ documented check_91cf92da8b5d_21 e a = true :=
  complete_iff check_91cf92da8b5d_21 e
set_option maxRecDepth 4096 in
example : tests check_91cf92da8b5d_21 =
    [true, false, false, false, false, false, false, false, true, false] := by rfl

end LocalLaw.Supplement

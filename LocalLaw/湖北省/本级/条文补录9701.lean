import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《中国（湖北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528515564f2a
原文节选
第十六条（节选）　外商投资企业应当依法登记注册，并通过企业登记系统以及国家企业信用信息公示系统向商务主管部门报送投资信息。
应为事项正反记录核对
-/
def check_42a3bf1a96dd_16 : Rule :=
  ⟨"外商投资企业", .duty, "依法登记注册，并通过企业登记系统以及国家企业信用信息公示系统向商务主管部门报送投资信息"⟩
theorem rule_42a3bf1a96dd_16 (e : Evidence) :
    (review check_42a3bf1a96dd_16 e = present check_42a3bf1a96dd_16.mode ↔ eligible check_42a3bf1a96dd_16 e ∧
      e.confirms check_42a3bf1a96dd_16.conduct = .yes ∧ e.refutes check_42a3bf1a96dd_16.conduct = .no) ∧
    (review check_42a3bf1a96dd_16 e = absent check_42a3bf1a96dd_16.mode ↔ eligible check_42a3bf1a96dd_16 e ∧
      e.confirms check_42a3bf1a96dd_16.conduct = .no ∧ e.refutes check_42a3bf1a96dd_16.conduct = .yes) ∧
    (review check_42a3bf1a96dd_16 e = .conflict ↔ eligible check_42a3bf1a96dd_16 e ∧
      e.confirms check_42a3bf1a96dd_16.conduct = .yes ∧ e.refutes check_42a3bf1a96dd_16.conduct = .yes) :=
  outcomes check_42a3bf1a96dd_16 e
example : tests check_42a3bf1a96dd_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f053efd27db
原文节选
第二十七条（节选）　学校设置规划应当根据新城区开发、旧城区改造、乡镇和村庄撤并以及当地适龄儿童、少年数量增减情况适时调整。
应为事项正反记录核对
-/
def check_ff0a24b463c4_27 : Rule :=
  ⟨"学校设置规划", .duty, "根据新城区开发、旧城区改造、乡镇和村庄撤并以及当地适龄儿童、少年数量增减情况适时调整"⟩
theorem rule_ff0a24b463c4_27 (e : Evidence) :
    (review check_ff0a24b463c4_27 e = present check_ff0a24b463c4_27.mode ↔ eligible check_ff0a24b463c4_27 e ∧
      e.confirms check_ff0a24b463c4_27.conduct = .yes ∧ e.refutes check_ff0a24b463c4_27.conduct = .no) ∧
    (review check_ff0a24b463c4_27 e = absent check_ff0a24b463c4_27.mode ↔ eligible check_ff0a24b463c4_27 e ∧
      e.confirms check_ff0a24b463c4_27.conduct = .no ∧ e.refutes check_ff0a24b463c4_27.conduct = .yes) ∧
    (review check_ff0a24b463c4_27 e = .conflict ↔ eligible check_ff0a24b463c4_27 e ∧
      e.confirms check_ff0a24b463c4_27.conduct = .yes ∧ e.refutes check_ff0a24b463c4_27.conduct = .yes) :=
  outcomes check_ff0a24b463c4_27 e
example : tests check_ff0a24b463c4_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804de374683
原文节选
第十五条（节选）　代表小组活动应当有专门的记载，作为代表履职的重要内容。
应为事项正反记录核对
-/
def check_520d7301fdcd_15 : Rule :=
  ⟨"代表小组活动", .duty, "有专门的记载，作为代表履职的重要内容"⟩
theorem rule_520d7301fdcd_15 (e : Evidence) :
    (review check_520d7301fdcd_15 e = present check_520d7301fdcd_15.mode ↔ eligible check_520d7301fdcd_15 e ∧
      e.confirms check_520d7301fdcd_15.conduct = .yes ∧ e.refutes check_520d7301fdcd_15.conduct = .no) ∧
    (review check_520d7301fdcd_15 e = absent check_520d7301fdcd_15.mode ↔ eligible check_520d7301fdcd_15 e ∧
      e.confirms check_520d7301fdcd_15.conduct = .no ∧ e.refutes check_520d7301fdcd_15.conduct = .yes) ∧
    (review check_520d7301fdcd_15 e = .conflict ↔ eligible check_520d7301fdcd_15 e ∧
      e.confirms check_520d7301fdcd_15.conduct = .yes ∧ e.refutes check_520d7301fdcd_15.conduct = .yes) :=
  outcomes check_520d7301fdcd_15 e
example : tests check_520d7301fdcd_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f70df2d95
原文节选
第八条（节选）　对属于上述情形的，省人民代表大会常务委员会工作机构向代表说明情况后，可以退回代表或者作代表来信处理。
可选事项正反记录核对
-/
def check_b3036c6a0651_8 : Rule :=
  ⟨"对属于上述情形的，省人民代表大会常务委员会工作机构向代表说明情况后，", .choice, "退回代表或者作代表来信处理"⟩
theorem rule_b3036c6a0651_8 (e : Evidence) :
    (review check_b3036c6a0651_8 e = present check_b3036c6a0651_8.mode ↔ eligible check_b3036c6a0651_8 e ∧
      e.confirms check_b3036c6a0651_8.conduct = .yes ∧ e.refutes check_b3036c6a0651_8.conduct = .no) ∧
    (review check_b3036c6a0651_8 e = absent check_b3036c6a0651_8.mode ↔ eligible check_b3036c6a0651_8 e ∧
      e.confirms check_b3036c6a0651_8.conduct = .no ∧ e.refutes check_b3036c6a0651_8.conduct = .yes) ∧
    (review check_b3036c6a0651_8 e = .conflict ↔ eligible check_b3036c6a0651_8 e ∧
      e.confirms check_b3036c6a0651_8.conduct = .yes ∧ e.refutes check_b3036c6a0651_8.conduct = .yes) :=
  outcomes check_b3036c6a0651_8 e
example : tests check_b3036c6a0651_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省人民代表大会代表约见国家机关负责人办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f995293a50
原文节选
第五条（节选）　约见申请应当主题明确，简明扼要，写明约见的对象和主要内容。
应为事项正反记录核对
-/
def check_72a3a43f4e28_5 : Rule :=
  ⟨"约见申请", .duty, "主题明确，简明扼要，写明约见的对象和主要内容"⟩
theorem rule_72a3a43f4e28_5 (e : Evidence) :
    (review check_72a3a43f4e28_5 e = present check_72a3a43f4e28_5.mode ↔ eligible check_72a3a43f4e28_5 e ∧
      e.confirms check_72a3a43f4e28_5.conduct = .yes ∧ e.refutes check_72a3a43f4e28_5.conduct = .no) ∧
    (review check_72a3a43f4e28_5 e = absent check_72a3a43f4e28_5.mode ↔ eligible check_72a3a43f4e28_5 e ∧
      e.confirms check_72a3a43f4e28_5.conduct = .no ∧ e.refutes check_72a3a43f4e28_5.conduct = .yes) ∧
    (review check_72a3a43f4e28_5 e = .conflict ↔ eligible check_72a3a43f4e28_5 e ∧
      e.confirms check_72a3a43f4e28_5.conduct = .yes ∧ e.refutes check_72a3a43f4e28_5.conduct = .yes) :=
  outcomes check_72a3a43f4e28_5 e
example : tests check_72a3a43f4e28_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第十八条（节选）　立法项目应当在法规立项、起草、提出法规案以及审议、提请表决等环节开展论证评估，健全论证评估体系，保证立法质量。
应为事项正反记录核对
-/
def check_52bf21deac90_18 : Rule :=
  ⟨"立法项目", .duty, "在法规立项、起草、提出法规案以及审议、提请表决等环节开展论证评估，健全论证评估体系，保证立法质量"⟩
theorem rule_52bf21deac90_18 (e : Evidence) :
    (review check_52bf21deac90_18 e = present check_52bf21deac90_18.mode ↔ eligible check_52bf21deac90_18 e ∧
      e.confirms check_52bf21deac90_18.conduct = .yes ∧ e.refutes check_52bf21deac90_18.conduct = .no) ∧
    (review check_52bf21deac90_18 e = absent check_52bf21deac90_18.mode ↔ eligible check_52bf21deac90_18 e ∧
      e.confirms check_52bf21deac90_18.conduct = .no ∧ e.refutes check_52bf21deac90_18.conduct = .yes) ∧
    (review check_52bf21deac90_18 e = .conflict ↔ eligible check_52bf21deac90_18 e ∧
      e.confirms check_52bf21deac90_18.conduct = .yes ∧ e.refutes check_52bf21deac90_18.conduct = .yes) :=
  outcomes check_52bf21deac90_18 e
example : tests check_52bf21deac90_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第七十四条（节选）　法规被修改的，应当公布新的法规文本。
应为事项正反记录核对
-/
def check_52bf21deac90_74 : Rule :=
  ⟨"法规被修改的，", .duty, "公布新的法规文本"⟩
theorem rule_52bf21deac90_74 (e : Evidence) :
    (review check_52bf21deac90_74 e = present check_52bf21deac90_74.mode ↔ eligible check_52bf21deac90_74 e ∧
      e.confirms check_52bf21deac90_74.conduct = .yes ∧ e.refutes check_52bf21deac90_74.conduct = .no) ∧
    (review check_52bf21deac90_74 e = absent check_52bf21deac90_74.mode ↔ eligible check_52bf21deac90_74 e ∧
      e.confirms check_52bf21deac90_74.conduct = .no ∧ e.refutes check_52bf21deac90_74.conduct = .yes) ∧
    (review check_52bf21deac90_74 e = .conflict ↔ eligible check_52bf21deac90_74 e ∧
      e.confirms check_52bf21deac90_74.conduct = .yes ∧ e.refutes check_52bf21deac90_74.conduct = .yes) :=
  outcomes check_52bf21deac90_74 e
example : tests check_52bf21deac90_74 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第三十六条（节选）　工作报告在省人民代表大会会议上未获得批准的，提出该报告的机关应当进行整改，并将整改情况专题报告下次省人民代表大会会议，或者由省人民代表大会授权常务委员会，在规定的时间内听取整改情况的报告。
应为事项正反记录核对
-/
def check_84590a6880d3_36 : Rule :=
  ⟨"工作报告在省人民代表大会会议上未获得批准的，提出该报告的机关", .duty, "进行整改，并将整改情况专题报告下次省人民代表大会会议，或者由省人民代表大会授权常务委员会，在规定的时间内听取整改情况的报告"⟩
theorem rule_84590a6880d3_36 (e : Evidence) :
    (review check_84590a6880d3_36 e = present check_84590a6880d3_36.mode ↔ eligible check_84590a6880d3_36 e ∧
      e.confirms check_84590a6880d3_36.conduct = .yes ∧ e.refutes check_84590a6880d3_36.conduct = .no) ∧
    (review check_84590a6880d3_36 e = absent check_84590a6880d3_36.mode ↔ eligible check_84590a6880d3_36 e ∧
      e.confirms check_84590a6880d3_36.conduct = .no ∧ e.refutes check_84590a6880d3_36.conduct = .yes) ∧
    (review check_84590a6880d3_36 e = .conflict ↔ eligible check_84590a6880d3_36 e ∧
      e.confirms check_84590a6880d3_36.conduct = .yes ∧ e.refutes check_84590a6880d3_36.conduct = .yes) :=
  outcomes check_84590a6880d3_36 e
example : tests check_84590a6880d3_36 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省企业工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1b28b54c8
原文节选
第二十二条（节选）　企业工会应当把维护职工合法权益、竭诚服务职工群众作为基本职责，通过平等协商、签订集体合同、参与民主管理、开展劳动法律法规监督、参与劳动争议调解以及帮助指导职工订立劳动合同等形式，协调劳动关系，维护职工的合法权益。
应为事项正反记录核对
-/
def check_a5e0560f81e7_22 : Rule :=
  ⟨"企业工会", .duty, "把维护职工合法权益、竭诚服务职工群众作为基本职责，通过平等协商、签订集体合同、参与民主管理、开展劳动法律法规监督、参与劳动争议调解以及帮助指导职工订立劳动合同等形式，协调劳动关系，维护职工的合法权益"⟩
theorem rule_a5e0560f81e7_22 (e : Evidence) :
    (review check_a5e0560f81e7_22 e = present check_a5e0560f81e7_22.mode ↔ eligible check_a5e0560f81e7_22 e ∧
      e.confirms check_a5e0560f81e7_22.conduct = .yes ∧ e.refutes check_a5e0560f81e7_22.conduct = .no) ∧
    (review check_a5e0560f81e7_22 e = absent check_a5e0560f81e7_22.mode ↔ eligible check_a5e0560f81e7_22 e ∧
      e.confirms check_a5e0560f81e7_22.conduct = .no ∧ e.refutes check_a5e0560f81e7_22.conduct = .yes) ∧
    (review check_a5e0560f81e7_22 e = .conflict ↔ eligible check_a5e0560f81e7_22 e ∧
      e.confirms check_a5e0560f81e7_22.conduct = .yes ∧ e.refutes check_a5e0560f81e7_22.conduct = .yes) :=
  outcomes check_a5e0560f81e7_22 e
example : tests check_a5e0560f81e7_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省企业工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019614a1b28b54c8
原文节选
第二十三条（节选）　企业工会应当从本企业的实际出发，协助、推动企业依法建立健全职工代表大会或者民主协商会、劳资对话会、职工议事会等其他形式的民主管理制度，规范厂务公开、职工董事和职工监事制度，保障职工的知情权、参与权、表达权、监督权。
应为事项正反记录核对
-/
def check_a5e0560f81e7_23 : Rule :=
  ⟨"企业工会", .duty, "从本企业的实际出发，协助、推动企业依法建立健全职工代表大会或者民主协商会、劳资对话会、职工议事会等其他形式的民主管理制度，规范厂务公开、职工董事和职工监事制度，保障职工的知情权、参与权、表达权、监督权"⟩
theorem rule_a5e0560f81e7_23 (e : Evidence) :
    (review check_a5e0560f81e7_23 e = present check_a5e0560f81e7_23.mode ↔ eligible check_a5e0560f81e7_23 e ∧
      e.confirms check_a5e0560f81e7_23.conduct = .yes ∧ e.refutes check_a5e0560f81e7_23.conduct = .no) ∧
    (review check_a5e0560f81e7_23 e = absent check_a5e0560f81e7_23.mode ↔ eligible check_a5e0560f81e7_23 e ∧
      e.confirms check_a5e0560f81e7_23.conduct = .no ∧ e.refutes check_a5e0560f81e7_23.conduct = .yes) ∧
    (review check_a5e0560f81e7_23 e = .conflict ↔ eligible check_a5e0560f81e7_23 e ∧
      e.confirms check_a5e0560f81e7_23.conduct = .yes ∧ e.refutes check_a5e0560f81e7_23.conduct = .yes) :=
  outcomes check_a5e0560f81e7_23 e
example : tests check_a5e0560f81e7_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e837d14b21
原文节选
第三条（节选）　茶产业发展应当坚持生态优先、绿色发展，政府引导、市场主导，科技创新、质量保障，品牌引领、融合发展的原则，实现经济效益、社会效益和生态效益的统一。
应为事项正反记录核对
-/
def check_77bfe32ea24e_3 : Rule :=
  ⟨"茶产业发展", .duty, "坚持生态优先、绿色发展，政府引导、市场主导，科技创新、质量保障，品牌引领、融合发展的原则，实现经济效益、社会效益和生态效益的统一"⟩
theorem rule_77bfe32ea24e_3 (e : Evidence) :
    (review check_77bfe32ea24e_3 e = present check_77bfe32ea24e_3.mode ↔ eligible check_77bfe32ea24e_3 e ∧
      e.confirms check_77bfe32ea24e_3.conduct = .yes ∧ e.refutes check_77bfe32ea24e_3.conduct = .no) ∧
    (review check_77bfe32ea24e_3 e = absent check_77bfe32ea24e_3.mode ↔ eligible check_77bfe32ea24e_3 e ∧
      e.confirms check_77bfe32ea24e_3.conduct = .no ∧ e.refutes check_77bfe32ea24e_3.conduct = .yes) ∧
    (review check_77bfe32ea24e_3 e = .conflict ↔ eligible check_77bfe32ea24e_3 e ∧
      e.confirms check_77bfe32ea24e_3.conduct = .yes ∧ e.refutes check_77bfe32ea24e_3.conduct = .yes) :=
  outcomes check_77bfe32ea24e_3 e
example : tests check_77bfe32ea24e_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cbe179a7ef3
原文节选
第十五条（节选）　全民健身设施应当符合国家体育设施建设标准、有关质量标准、安全标准等，符合无障碍环境建设要求，并充分考虑未成年人、老年人和残疾人的特殊需求。
应为事项正反记录核对
-/
def check_6b7b02789fb2_15 : Rule :=
  ⟨"全民健身设施", .duty, "符合国家体育设施建设标准、有关质量标准、安全标准等，符合无障碍环境建设要求，并充分考虑未成年人、老年人和残疾人的特殊需求"⟩
theorem rule_6b7b02789fb2_15 (e : Evidence) :
    (review check_6b7b02789fb2_15 e = present check_6b7b02789fb2_15.mode ↔ eligible check_6b7b02789fb2_15 e ∧
      e.confirms check_6b7b02789fb2_15.conduct = .yes ∧ e.refutes check_6b7b02789fb2_15.conduct = .no) ∧
    (review check_6b7b02789fb2_15 e = absent check_6b7b02789fb2_15.mode ↔ eligible check_6b7b02789fb2_15 e ∧
      e.confirms check_6b7b02789fb2_15.conduct = .no ∧ e.refutes check_6b7b02789fb2_15.conduct = .yes) ∧
    (review check_6b7b02789fb2_15 e = .conflict ↔ eligible check_6b7b02789fb2_15 e ∧
      e.confirms check_6b7b02789fb2_15.conduct = .yes ∧ e.refutes check_6b7b02789fb2_15.conduct = .yes) :=
  outcomes check_6b7b02789fb2_15 e
example : tests check_6b7b02789fb2_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128921c7748bd
原文节选
第十九条（节选）　需要在建筑控制区内埋设管线、电缆等设施或者设置广告牌、宣传牌等非公路标志的，应当经公路管理机构批准。
应为事项正反记录核对
-/
def check_90ef4a6a5fc5_19 : Rule :=
  ⟨"需要在建筑控制区内埋设管线、电缆等设施或者设置广告牌、宣传牌等非公路标志的，", .duty, "经公路管理机构批准"⟩
theorem rule_90ef4a6a5fc5_19 (e : Evidence) :
    (review check_90ef4a6a5fc5_19 e = present check_90ef4a6a5fc5_19.mode ↔ eligible check_90ef4a6a5fc5_19 e ∧
      e.confirms check_90ef4a6a5fc5_19.conduct = .yes ∧ e.refutes check_90ef4a6a5fc5_19.conduct = .no) ∧
    (review check_90ef4a6a5fc5_19 e = absent check_90ef4a6a5fc5_19.mode ↔ eligible check_90ef4a6a5fc5_19 e ∧
      e.confirms check_90ef4a6a5fc5_19.conduct = .no ∧ e.refutes check_90ef4a6a5fc5_19.conduct = .yes) ∧
    (review check_90ef4a6a5fc5_19 e = .conflict ↔ eligible check_90ef4a6a5fc5_19 e ∧
      e.confirms check_90ef4a6a5fc5_19.conduct = .yes ∧ e.refutes check_90ef4a6a5fc5_19.conduct = .yes) :=
  outcomes check_90ef4a6a5fc5_19 e
example : tests check_90ef4a6a5fc5_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929ee820855f74
原文节选
第二十四条（节选）　单位应当对所购买的社会审计服务进行检查和监督，加强审计质量控制，并对采用的审计结果负责。
应为事项正反记录核对
-/
def check_2db6416b9e89_24 : Rule :=
  ⟨"单位", .duty, "对所购买的社会审计服务进行检查和监督，加强审计质量控制，并对采用的审计结果负责"⟩
theorem rule_2db6416b9e89_24 (e : Evidence) :
    (review check_2db6416b9e89_24 e = present check_2db6416b9e89_24.mode ↔ eligible check_2db6416b9e89_24 e ∧
      e.confirms check_2db6416b9e89_24.conduct = .yes ∧ e.refutes check_2db6416b9e89_24.conduct = .no) ∧
    (review check_2db6416b9e89_24 e = absent check_2db6416b9e89_24.mode ↔ eligible check_2db6416b9e89_24 e ∧
      e.confirms check_2db6416b9e89_24.conduct = .no ∧ e.refutes check_2db6416b9e89_24.conduct = .yes) ∧
    (review check_2db6416b9e89_24 e = .conflict ↔ eligible check_2db6416b9e89_24 e ∧
      e.confirms check_2db6416b9e89_24.conduct = .yes ∧ e.refutes check_2db6416b9e89_24.conduct = .yes) :=
  outcomes check_2db6416b9e89_24 e
example : tests check_2db6416b9e89_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省农村土地承包经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128118dcf5206
原文节选
第十九条（节选）　承包合同和土地承包经营权证是承包方享有土地承包经营权的法律凭证，任何组织和个人不得扣留或者擅自更改。
禁止事项正反记录核对
-/
def check_5f82e110aae9_19 : Rule :=
  ⟨"承包合同和土地承包经营权证是承包方享有土地承包经营权的法律凭证，任何组织和个人", .ban, "扣留或者擅自更改"⟩
theorem rule_5f82e110aae9_19 (e : Evidence) :
    (review check_5f82e110aae9_19 e = present check_5f82e110aae9_19.mode ↔ eligible check_5f82e110aae9_19 e ∧
      e.confirms check_5f82e110aae9_19.conduct = .yes ∧ e.refutes check_5f82e110aae9_19.conduct = .no) ∧
    (review check_5f82e110aae9_19 e = absent check_5f82e110aae9_19.mode ↔ eligible check_5f82e110aae9_19 e ∧
      e.confirms check_5f82e110aae9_19.conduct = .no ∧ e.refutes check_5f82e110aae9_19.conduct = .yes) ∧
    (review check_5f82e110aae9_19 e = .conflict ↔ eligible check_5f82e110aae9_19 e ∧
      e.confirms check_5f82e110aae9_19.conduct = .yes ∧ e.refutes check_5f82e110aae9_19.conduct = .yes) :=
  outcomes check_5f82e110aae9_19 e
example : tests check_5f82e110aae9_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281118835185
原文节选
第三十六条（节选）　对于华侨的申诉、控告或者检举，有关机关应当查清事实，负责处理。
应为事项正反记录核对
-/
def check_e4b29cf23f13_36 : Rule :=
  ⟨"对于华侨的申诉、控告或者检举，有关机关", .duty, "查清事实，负责处理"⟩
theorem rule_e4b29cf23f13_36 (e : Evidence) :
    (review check_e4b29cf23f13_36 e = present check_e4b29cf23f13_36.mode ↔ eligible check_e4b29cf23f13_36 e ∧
      e.confirms check_e4b29cf23f13_36.conduct = .yes ∧ e.refutes check_e4b29cf23f13_36.conduct = .no) ∧
    (review check_e4b29cf23f13_36 e = absent check_e4b29cf23f13_36.mode ↔ eligible check_e4b29cf23f13_36 e ∧
      e.confirms check_e4b29cf23f13_36.conduct = .no ∧ e.refutes check_e4b29cf23f13_36.conduct = .yes) ∧
    (review check_e4b29cf23f13_36 e = .conflict ↔ eligible check_e4b29cf23f13_36 e ∧
      e.confirms check_e4b29cf23f13_36.conduct = .yes ∧ e.refutes check_e4b29cf23f13_36.conduct = .yes) :=
  outcomes check_e4b29cf23f13_36 e
example : tests check_e4b29cf23f13_36 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文节选
第三十一条（节选）　选举委员会应当向选民介绍代表候选人的情况。
应为事项正反记录核对
-/
def check_1baae04b3e56_31 : Rule :=
  ⟨"选举委员会", .duty, "向选民介绍代表候选人的情况"⟩
theorem rule_1baae04b3e56_31 (e : Evidence) :
    (review check_1baae04b3e56_31 e = present check_1baae04b3e56_31.mode ↔ eligible check_1baae04b3e56_31 e ∧
      e.confirms check_1baae04b3e56_31.conduct = .yes ∧ e.refutes check_1baae04b3e56_31.conduct = .no) ∧
    (review check_1baae04b3e56_31 e = absent check_1baae04b3e56_31.mode ↔ eligible check_1baae04b3e56_31 e ∧
      e.confirms check_1baae04b3e56_31.conduct = .no ∧ e.refutes check_1baae04b3e56_31.conduct = .yes) ∧
    (review check_1baae04b3e56_31 e = .conflict ↔ eligible check_1baae04b3e56_31 e ∧
      e.confirms check_1baae04b3e56_31.conduct = .yes ∧ e.refutes check_1baae04b3e56_31.conduct = .yes) :=
  outcomes check_1baae04b3e56_31 e
example : tests check_1baae04b3e56_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cb867ecbd0f4c
原文节选
第十二条（节选）　司法鉴定机构不得以诋毁其他司法鉴定机构、司法鉴定人或者支付回扣、介绍费以及进行虚假宣传、违规设立分支机构等不正当手段招揽业务。
禁止事项正反记录核对
-/
def check_8d9affa2c75a_12 : Rule :=
  ⟨"司法鉴定机构", .ban, "以诋毁其他司法鉴定机构、司法鉴定人或者支付回扣、介绍费以及进行虚假宣传、违规设立分支机构等不正当手段招揽业务"⟩
theorem rule_8d9affa2c75a_12 (e : Evidence) :
    (review check_8d9affa2c75a_12 e = present check_8d9affa2c75a_12.mode ↔ eligible check_8d9affa2c75a_12 e ∧
      e.confirms check_8d9affa2c75a_12.conduct = .yes ∧ e.refutes check_8d9affa2c75a_12.conduct = .no) ∧
    (review check_8d9affa2c75a_12 e = absent check_8d9affa2c75a_12.mode ↔ eligible check_8d9affa2c75a_12 e ∧
      e.confirms check_8d9affa2c75a_12.conduct = .no ∧ e.refutes check_8d9affa2c75a_12.conduct = .yes) ∧
    (review check_8d9affa2c75a_12 e = .conflict ↔ eligible check_8d9affa2c75a_12 e ∧
      e.confirms check_8d9affa2c75a_12.conduct = .yes ∧ e.refutes check_8d9affa2c75a_12.conduct = .yes) :=
  outcomes check_8d9affa2c75a_12 e
example : tests check_8d9affa2c75a_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cb867ecbd0f4c
原文节选
第二十四条（节选）　委托人应当对鉴定材料进行审核登记、封存、加盖公章后移送司法鉴定机构。
应为事项正反记录核对
-/
def check_8d9affa2c75a_24 : Rule :=
  ⟨"委托人", .duty, "对鉴定材料进行审核登记、封存、加盖公章后移送司法鉴定机构"⟩
theorem rule_8d9affa2c75a_24 (e : Evidence) :
    (review check_8d9affa2c75a_24 e = present check_8d9affa2c75a_24.mode ↔ eligible check_8d9affa2c75a_24 e ∧
      e.confirms check_8d9affa2c75a_24.conduct = .yes ∧ e.refutes check_8d9affa2c75a_24.conduct = .no) ∧
    (review check_8d9affa2c75a_24 e = absent check_8d9affa2c75a_24.mode ↔ eligible check_8d9affa2c75a_24 e ∧
      e.confirms check_8d9affa2c75a_24.conduct = .no ∧ e.refutes check_8d9affa2c75a_24.conduct = .yes) ∧
    (review check_8d9affa2c75a_24 e = .conflict ↔ eligible check_8d9affa2c75a_24 e ∧
      e.confirms check_8d9affa2c75a_24.conduct = .yes ∧ e.refutes check_8d9affa2c75a_24.conduct = .yes) :=
  outcomes check_8d9affa2c75a_24 e
example : tests check_8d9affa2c75a_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b95c1857bfd
原文节选
第二十七条（节选）　根据省人民检察院检察长的建议，省人大常委会可以撤换下级人民检察院检察长、副检察长、检察委员会委员。
可选事项正反记录核对
-/
def check_6d0701d9bc1f_27 : Rule :=
  ⟨"根据省人民检察院检察长的建议，省人大常委会", .choice, "撤换下级人民检察院检察长、副检察长、检察委员会委员"⟩
theorem rule_6d0701d9bc1f_27 (e : Evidence) :
    (review check_6d0701d9bc1f_27 e = present check_6d0701d9bc1f_27.mode ↔ eligible check_6d0701d9bc1f_27 e ∧
      e.confirms check_6d0701d9bc1f_27.conduct = .yes ∧ e.refutes check_6d0701d9bc1f_27.conduct = .no) ∧
    (review check_6d0701d9bc1f_27 e = absent check_6d0701d9bc1f_27.mode ↔ eligible check_6d0701d9bc1f_27 e ∧
      e.confirms check_6d0701d9bc1f_27.conduct = .no ∧ e.refutes check_6d0701d9bc1f_27.conduct = .yes) ∧
    (review check_6d0701d9bc1f_27 e = .conflict ↔ eligible check_6d0701d9bc1f_27 e ∧
      e.confirms check_6d0701d9bc1f_27.conduct = .yes ∧ e.refutes check_6d0701d9bc1f_27.conduct = .yes) :=
  outcomes check_6d0701d9bc1f_27 e
example : tests check_6d0701d9bc1f_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省各级人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b95c1857bfd
原文节选
第五十二条（节选）　人大常委会受理公民、法人和其他组织对其任命的国家机关工作人员的检举和控告，交由有关部门调查处理，有关部门应当将调查处理情况及时报告人大常委会。
应为事项正反记录核对
-/
def check_6d0701d9bc1f_52 : Rule :=
  ⟨"人大常委会受理公民、法人和其他组织对其任命的国家机关工作人员的检举和控告，交由有关部门调查处理，有关部门", .duty, "将调查处理情况及时报告人大常委会"⟩
theorem rule_6d0701d9bc1f_52 (e : Evidence) :
    (review check_6d0701d9bc1f_52 e = present check_6d0701d9bc1f_52.mode ↔ eligible check_6d0701d9bc1f_52 e ∧
      e.confirms check_6d0701d9bc1f_52.conduct = .yes ∧ e.refutes check_6d0701d9bc1f_52.conduct = .no) ∧
    (review check_6d0701d9bc1f_52 e = absent check_6d0701d9bc1f_52.mode ↔ eligible check_6d0701d9bc1f_52 e ∧
      e.confirms check_6d0701d9bc1f_52.conduct = .no ∧ e.refutes check_6d0701d9bc1f_52.conduct = .yes) ∧
    (review check_6d0701d9bc1f_52 e = .conflict ↔ eligible check_6d0701d9bc1f_52 e ∧
      e.confirms check_6d0701d9bc1f_52.conduct = .yes ∧ e.refutes check_6d0701d9bc1f_52.conduct = .yes) :=
  outcomes check_6d0701d9bc1f_52 e
example : tests check_6d0701d9bc1f_52 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省土地管理实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857485c1698
原文节选
第十九条（节选）　没有条件复垦或复垦不符合要求的，应当向县以上土地行政主管部门缴纳土地复垦费。
应为事项正反记录核对
-/
def check_4631bcea6ac5_19 : Rule :=
  ⟨"没有条件复垦或复垦不符合要求的，", .duty, "向县以上土地行政主管部门缴纳土地复垦费"⟩
theorem rule_4631bcea6ac5_19 (e : Evidence) :
    (review check_4631bcea6ac5_19 e = present check_4631bcea6ac5_19.mode ↔ eligible check_4631bcea6ac5_19 e ∧
      e.confirms check_4631bcea6ac5_19.conduct = .yes ∧ e.refutes check_4631bcea6ac5_19.conduct = .no) ∧
    (review check_4631bcea6ac5_19 e = absent check_4631bcea6ac5_19.mode ↔ eligible check_4631bcea6ac5_19 e ∧
      e.confirms check_4631bcea6ac5_19.conduct = .no ∧ e.refutes check_4631bcea6ac5_19.conduct = .yes) ∧
    (review check_4631bcea6ac5_19 e = .conflict ↔ eligible check_4631bcea6ac5_19 e ∧
      e.confirms check_4631bcea6ac5_19.conduct = .yes ∧ e.refutes check_4631bcea6ac5_19.conduct = .yes) :=
  outcomes check_4631bcea6ac5_19 e
example : tests check_4631bcea6ac5_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省土地管理实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857485c1698
原文节选
第二十四条（节选）　建设占用土地，涉及农用地转为建设用地的，应当办理农用地转用审批手续。
应为事项正反记录核对
-/
def check_4631bcea6ac5_24 : Rule :=
  ⟨"建设占用土地，涉及农用地转为建设用地的，", .duty, "办理农用地转用审批手续"⟩
theorem rule_4631bcea6ac5_24 (e : Evidence) :
    (review check_4631bcea6ac5_24 e = present check_4631bcea6ac5_24.mode ↔ eligible check_4631bcea6ac5_24 e ∧
      e.confirms check_4631bcea6ac5_24.conduct = .yes ∧ e.refutes check_4631bcea6ac5_24.conduct = .no) ∧
    (review check_4631bcea6ac5_24 e = absent check_4631bcea6ac5_24.mode ↔ eligible check_4631bcea6ac5_24 e ∧
      e.confirms check_4631bcea6ac5_24.conduct = .no ∧ e.refutes check_4631bcea6ac5_24.conduct = .yes) ∧
    (review check_4631bcea6ac5_24 e = .conflict ↔ eligible check_4631bcea6ac5_24 e ∧
      e.confirms check_4631bcea6ac5_24.conduct = .yes ∧ e.refutes check_4631bcea6ac5_24.conduct = .yes) :=
  outcomes check_4631bcea6ac5_24 e
example : tests check_4631bcea6ac5_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d0dffd7dab
原文节选
第二十三条（节选）　从事上述活动的单位或者个人应当将科研活动成果或者活动总结的副本提交所在地林业主管部门。
应为事项正反记录核对
-/
def check_0c3a3bae48f9_23 : Rule :=
  ⟨"从事上述活动的单位或者个人", .duty, "将科研活动成果或者活动总结的副本提交所在地林业主管部门"⟩
theorem rule_0c3a3bae48f9_23 (e : Evidence) :
    (review check_0c3a3bae48f9_23 e = present check_0c3a3bae48f9_23.mode ↔ eligible check_0c3a3bae48f9_23 e ∧
      e.confirms check_0c3a3bae48f9_23.conduct = .yes ∧ e.refutes check_0c3a3bae48f9_23.conduct = .no) ∧
    (review check_0c3a3bae48f9_23 e = absent check_0c3a3bae48f9_23.mode ↔ eligible check_0c3a3bae48f9_23 e ∧
      e.confirms check_0c3a3bae48f9_23.conduct = .no ∧ e.refutes check_0c3a3bae48f9_23.conduct = .yes) ∧
    (review check_0c3a3bae48f9_23 e = .conflict ↔ eligible check_0c3a3bae48f9_23 e ∧
      e.confirms check_0c3a3bae48f9_23.conduct = .yes ∧ e.refutes check_0c3a3bae48f9_23.conduct = .yes) :=
  outcomes check_0c3a3bae48f9_23 e
example : tests check_0c3a3bae48f9_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第十六条（节选）　省人民政府应当根据国家有关规定，结合主体功能区划，将重点大气污染物排放总量控制指标逐级分解到县级人民政府。
应为事项正反记录核对
-/
def check_5be3f7717b57_16 : Rule :=
  ⟨"省人民政府", .duty, "根据国家有关规定，结合主体功能区划，将重点大气污染物排放总量控制指标逐级分解到县级人民政府"⟩
theorem rule_5be3f7717b57_16 (e : Evidence) :
    (review check_5be3f7717b57_16 e = present check_5be3f7717b57_16.mode ↔ eligible check_5be3f7717b57_16 e ∧
      e.confirms check_5be3f7717b57_16.conduct = .yes ∧ e.refutes check_5be3f7717b57_16.conduct = .no) ∧
    (review check_5be3f7717b57_16 e = absent check_5be3f7717b57_16.mode ↔ eligible check_5be3f7717b57_16 e ∧
      e.confirms check_5be3f7717b57_16.conduct = .no ∧ e.refutes check_5be3f7717b57_16.conduct = .yes) ∧
    (review check_5be3f7717b57_16 e = .conflict ↔ eligible check_5be3f7717b57_16 e ∧
      e.confirms check_5be3f7717b57_16.conduct = .yes ∧ e.refutes check_5be3f7717b57_16.conduct = .yes) :=
  outcomes check_5be3f7717b57_16 e
example : tests check_5be3f7717b57_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第五十七条（节选）　对市政河道以及河道沿线、公共用地的裸露地面以及其他城镇裸露地面，有关部门应当按照规划组织实施绿化或者透水铺装等防尘措施，防止、减少扬尘污染。
应为事项正反记录核对
-/
def check_5be3f7717b57_57 : Rule :=
  ⟨"对市政河道以及河道沿线、公共用地的裸露地面以及其他城镇裸露地面，有关部门", .duty, "按照规划组织实施绿化或者透水铺装等防尘措施，防止、减少扬尘污染"⟩
theorem rule_5be3f7717b57_57 (e : Evidence) :
    (review check_5be3f7717b57_57 e = present check_5be3f7717b57_57.mode ↔ eligible check_5be3f7717b57_57 e ∧
      e.confirms check_5be3f7717b57_57.conduct = .yes ∧ e.refutes check_5be3f7717b57_57.conduct = .no) ∧
    (review check_5be3f7717b57_57 e = absent check_5be3f7717b57_57.mode ↔ eligible check_5be3f7717b57_57 e ∧
      e.confirms check_5be3f7717b57_57.conduct = .no ∧ e.refutes check_5be3f7717b57_57.conduct = .yes) ∧
    (review check_5be3f7717b57_57 e = .conflict ↔ eligible check_5be3f7717b57_57 e ∧
      e.confirms check_5be3f7717b57_57.conduct = .yes ∧ e.refutes check_5be3f7717b57_57.conduct = .yes) :=
  outcomes check_5be3f7717b57_57 e
example : tests check_5be3f7717b57_57 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第七十七条（节选）　县级以上人民政府生态环境主管部门和其他负有大气环境保护监督管理职责的部门，应当定期通报大气环境违法行为，并将企业事业单位和其他生产经营者及其主要负责人的大气环境违法信息纳入省社会信用信息平台。
应为事项正反记录核对
-/
def check_5be3f7717b57_77 : Rule :=
  ⟨"县级以上人民政府生态环境主管部门和其他负有大气环境保护监督管理职责的部门，", .duty, "定期通报大气环境违法行为，并将企业事业单位和其他生产经营者及其主要负责人的大气环境违法信息纳入省社会信用信息平台"⟩
theorem rule_5be3f7717b57_77 (e : Evidence) :
    (review check_5be3f7717b57_77 e = present check_5be3f7717b57_77.mode ↔ eligible check_5be3f7717b57_77 e ∧
      e.confirms check_5be3f7717b57_77.conduct = .yes ∧ e.refutes check_5be3f7717b57_77.conduct = .no) ∧
    (review check_5be3f7717b57_77 e = absent check_5be3f7717b57_77.mode ↔ eligible check_5be3f7717b57_77 e ∧
      e.confirms check_5be3f7717b57_77.conduct = .no ∧ e.refutes check_5be3f7717b57_77.conduct = .yes) ∧
    (review check_5be3f7717b57_77 e = .conflict ↔ eligible check_5be3f7717b57_77 e ∧
      e.confirms check_5be3f7717b57_77.conduct = .yes ∧ e.refutes check_5be3f7717b57_77.conduct = .yes) :=
  outcomes check_5be3f7717b57_77 e
example : tests check_5be3f7717b57_77 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730efbbc0629f6
原文节选
第三条（节选）　学校安全工作应当坚持以人为本、预防为主，实行政府负责、属地管理、社会协同、综合治理的工作机制。
应为事项正反记录核对
-/
def check_baff3bd55a11_3 : Rule :=
  ⟨"学校安全工作", .duty, "坚持以人为本、预防为主，实行政府负责、属地管理、社会协同、综合治理的工作机制"⟩
theorem rule_baff3bd55a11_3 (e : Evidence) :
    (review check_baff3bd55a11_3 e = present check_baff3bd55a11_3.mode ↔ eligible check_baff3bd55a11_3 e ∧
      e.confirms check_baff3bd55a11_3.conduct = .yes ∧ e.refutes check_baff3bd55a11_3.conduct = .no) ∧
    (review check_baff3bd55a11_3 e = absent check_baff3bd55a11_3.mode ↔ eligible check_baff3bd55a11_3 e ∧
      e.confirms check_baff3bd55a11_3.conduct = .no ∧ e.refutes check_baff3bd55a11_3.conduct = .yes) ∧
    (review check_baff3bd55a11_3 e = .conflict ↔ eligible check_baff3bd55a11_3 e ∧
      e.confirms check_baff3bd55a11_3.conduct = .yes ∧ e.refutes check_baff3bd55a11_3.conduct = .yes) :=
  outcomes check_baff3bd55a11_3 e
example : tests check_baff3bd55a11_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文节选
第二十二条（节选）　宗教活动场所应当成立管理组织，实行民主管理。
应为事项正反记录核对
-/
def check_eb60720ae008_22 : Rule :=
  ⟨"宗教活动场所", .duty, "成立管理组织，实行民主管理"⟩
theorem rule_eb60720ae008_22 (e : Evidence) :
    (review check_eb60720ae008_22 e = present check_eb60720ae008_22.mode ↔ eligible check_eb60720ae008_22 e ∧
      e.confirms check_eb60720ae008_22.conduct = .yes ∧ e.refutes check_eb60720ae008_22.conduct = .no) ∧
    (review check_eb60720ae008_22 e = absent check_eb60720ae008_22.mode ↔ eligible check_eb60720ae008_22 e ∧
      e.confirms check_eb60720ae008_22.conduct = .no ∧ e.refutes check_eb60720ae008_22.conduct = .yes) ∧
    (review check_eb60720ae008_22 e = .conflict ↔ eligible check_eb60720ae008_22 e ∧
      e.confirms check_eb60720ae008_22.conduct = .yes ∧ e.refutes check_eb60720ae008_22.conduct = .yes) :=
  outcomes check_eb60720ae008_22 e
example : tests check_eb60720ae008_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文节选
第五十二条（节选）　为了便于代表执行代表职务，本省地方各级人民代表大会应当为本级人民代表大会代表制发代表证。
应为事项正反记录核对
-/
def check_8ce4bcdbcd26_52 : Rule :=
  ⟨"为了便于代表执行代表职务，本省地方各级人民代表大会", .duty, "为本级人民代表大会代表制发代表证"⟩
theorem rule_8ce4bcdbcd26_52 (e : Evidence) :
    (review check_8ce4bcdbcd26_52 e = present check_8ce4bcdbcd26_52.mode ↔ eligible check_8ce4bcdbcd26_52 e ∧
      e.confirms check_8ce4bcdbcd26_52.conduct = .yes ∧ e.refutes check_8ce4bcdbcd26_52.conduct = .no) ∧
    (review check_8ce4bcdbcd26_52 e = absent check_8ce4bcdbcd26_52.mode ↔ eligible check_8ce4bcdbcd26_52 e ∧
      e.confirms check_8ce4bcdbcd26_52.conduct = .no ∧ e.refutes check_8ce4bcdbcd26_52.conduct = .yes) ∧
    (review check_8ce4bcdbcd26_52 e = .conflict ↔ eligible check_8ce4bcdbcd26_52 e ∧
      e.confirms check_8ce4bcdbcd26_52.conduct = .yes ∧ e.refutes check_8ce4bcdbcd26_52.conduct = .yes) :=
  outcomes check_8ce4bcdbcd26_52 e
example : tests check_8ce4bcdbcd26_52 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128692a9927cc
原文节选
第十二条（节选）　报告机关应当在六个月内向常务委员会提出处理情况的报告，并由有关专门委员会或者常务委员会工作机构对该报告提出意见。
应为事项正反记录核对
-/
def check_7398f4c8ec8c_12 : Rule :=
  ⟨"报告机关", .duty, "在六个月内向常务委员会提出处理情况的报告，并由有关专门委员会或者常务委员会工作机构对该报告提出意见"⟩
theorem rule_7398f4c8ec8c_12 (e : Evidence) :
    (review check_7398f4c8ec8c_12 e = present check_7398f4c8ec8c_12.mode ↔ eligible check_7398f4c8ec8c_12 e ∧
      e.confirms check_7398f4c8ec8c_12.conduct = .yes ∧ e.refutes check_7398f4c8ec8c_12.conduct = .no) ∧
    (review check_7398f4c8ec8c_12 e = absent check_7398f4c8ec8c_12.mode ↔ eligible check_7398f4c8ec8c_12 e ∧
      e.confirms check_7398f4c8ec8c_12.conduct = .no ∧ e.refutes check_7398f4c8ec8c_12.conduct = .yes) ∧
    (review check_7398f4c8ec8c_12 e = .conflict ↔ eligible check_7398f4c8ec8c_12 e ∧
      e.confirms check_7398f4c8ec8c_12.conduct = .yes ∧ e.refutes check_7398f4c8ec8c_12.conduct = .yes) :=
  outcomes check_7398f4c8ec8c_12 e
example : tests check_7398f4c8ec8c_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a96c4448
原文节选
第二条（节选）　普通话和规范汉字的使用应当依据国家颁布的国家通用语言文字的规范和标准。
应为事项正反记录核对
-/
def check_bedfb3cb109e_2 : Rule :=
  ⟨"普通话和规范汉字的使用", .duty, "依据国家颁布的国家通用语言文字的规范和标准"⟩
theorem rule_bedfb3cb109e_2 (e : Evidence) :
    (review check_bedfb3cb109e_2 e = present check_bedfb3cb109e_2.mode ↔ eligible check_bedfb3cb109e_2 e ∧
      e.confirms check_bedfb3cb109e_2.conduct = .yes ∧ e.refutes check_bedfb3cb109e_2.conduct = .no) ∧
    (review check_bedfb3cb109e_2 e = absent check_bedfb3cb109e_2.mode ↔ eligible check_bedfb3cb109e_2 e ∧
      e.confirms check_bedfb3cb109e_2.conduct = .no ∧ e.refutes check_bedfb3cb109e_2.conduct = .yes) ∧
    (review check_bedfb3cb109e_2 e = .conflict ↔ eligible check_bedfb3cb109e_2 e ∧
      e.confirms check_bedfb3cb109e_2.conduct = .yes ∧ e.refutes check_bedfb3cb109e_2.conduct = .yes) :=
  outcomes check_bedfb3cb109e_2 e
example : tests check_bedfb3cb109e_2 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国广告法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e9dcef0dee
原文节选
第十七条（节选）　修建户外广告设施需占用场地或者建筑物的，修建单位或者个人应当征得场地、建筑物所有者和使用者同意，并就场地费或者建筑物占用费协商一致。
应为事项正反记录核对
-/
def check_926344260f0c_17 : Rule :=
  ⟨"修建户外广告设施需占用场地或者建筑物的，修建单位或者个人", .duty, "征得场地、建筑物所有者和使用者同意，并就场地费或者建筑物占用费协商一致"⟩
theorem rule_926344260f0c_17 (e : Evidence) :
    (review check_926344260f0c_17 e = present check_926344260f0c_17.mode ↔ eligible check_926344260f0c_17 e ∧
      e.confirms check_926344260f0c_17.conduct = .yes ∧ e.refutes check_926344260f0c_17.conduct = .no) ∧
    (review check_926344260f0c_17 e = absent check_926344260f0c_17.mode ↔ eligible check_926344260f0c_17 e ∧
      e.confirms check_926344260f0c_17.conduct = .no ∧ e.refutes check_926344260f0c_17.conduct = .yes) ∧
    (review check_926344260f0c_17 e = .conflict ↔ eligible check_926344260f0c_17 e ∧
      e.confirms check_926344260f0c_17.conduct = .yes ∧ e.refutes check_926344260f0c_17.conduct = .yes) :=
  outcomes check_926344260f0c_17 e
example : tests check_926344260f0c_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f2c6b77283d
原文节选
第六条（节选）　省人民代表大会和归侨、侨眷人数较多的地方人民代表大会，应当有适当名额的归侨、侨眷代表。
应为事项正反记录核对
-/
def check_51376753f2ce_6 : Rule :=
  ⟨"省人民代表大会和归侨、侨眷人数较多的地方人民代表大会，", .duty, "有适当名额的归侨、侨眷代表"⟩
theorem rule_51376753f2ce_6 (e : Evidence) :
    (review check_51376753f2ce_6 e = present check_51376753f2ce_6.mode ↔ eligible check_51376753f2ce_6 e ∧
      e.confirms check_51376753f2ce_6.conduct = .yes ∧ e.refutes check_51376753f2ce_6.conduct = .no) ∧
    (review check_51376753f2ce_6 e = absent check_51376753f2ce_6.mode ↔ eligible check_51376753f2ce_6 e ∧
      e.confirms check_51376753f2ce_6.conduct = .no ∧ e.refutes check_51376753f2ce_6.conduct = .yes) ∧
    (review check_51376753f2ce_6 e = .conflict ↔ eligible check_51376753f2ce_6 e ∧
      e.confirms check_51376753f2ce_6.conduct = .yes ∧ e.refutes check_51376753f2ce_6.conduct = .yes) :=
  outcomes check_51376753f2ce_6 e
example : tests check_51376753f2ce_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb271854f0a56
原文节选
第二十一条（节选）　村民委员会应当保证公布事项的真实、准确和完整。
应为事项正反记录核对
-/
def check_d83a689ed2cf_21 : Rule :=
  ⟨"村民委员会", .duty, "保证公布事项的真实、准确和完整"⟩
theorem rule_d83a689ed2cf_21 (e : Evidence) :
    (review check_d83a689ed2cf_21 e = present check_d83a689ed2cf_21.mode ↔ eligible check_d83a689ed2cf_21 e ∧
      e.confirms check_d83a689ed2cf_21.conduct = .yes ∧ e.refutes check_d83a689ed2cf_21.conduct = .no) ∧
    (review check_d83a689ed2cf_21 e = absent check_d83a689ed2cf_21.mode ↔ eligible check_d83a689ed2cf_21 e ∧
      e.confirms check_d83a689ed2cf_21.conduct = .no ∧ e.refutes check_d83a689ed2cf_21.conduct = .yes) ∧
    (review check_d83a689ed2cf_21 e = .conflict ↔ eligible check_d83a689ed2cf_21 e ∧
      e.confirms check_d83a689ed2cf_21.conduct = .yes ∧ e.refutes check_d83a689ed2cf_21.conduct = .yes) :=
  outcomes check_d83a689ed2cf_21 e
example : tests check_d83a689ed2cf_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040da15777e5e
原文节选
第十一条（节选）　对于直接从地下或者江河、湖泊及水工程拦蓄江河、湖泊的水域内取用水资源并需申请取水许可证的新建、改建、扩建的建设项目，业主单位应当进行水资源论证，依法自行或者委托有关机构编制论证报告书。
应为事项正反记录核对
-/
def check_516d8b90dda1_11 : Rule :=
  ⟨"对于直接从地下或者江河、湖泊及水工程拦蓄江河、湖泊的水域内取用水资源并需申请取水许可证的新建、改建、扩建的建设项目，业主单位", .duty, "进行水资源论证，依法自行或者委托有关机构编制论证报告书"⟩
theorem rule_516d8b90dda1_11 (e : Evidence) :
    (review check_516d8b90dda1_11 e = present check_516d8b90dda1_11.mode ↔ eligible check_516d8b90dda1_11 e ∧
      e.confirms check_516d8b90dda1_11.conduct = .yes ∧ e.refutes check_516d8b90dda1_11.conduct = .no) ∧
    (review check_516d8b90dda1_11 e = absent check_516d8b90dda1_11.mode ↔ eligible check_516d8b90dda1_11 e ∧
      e.confirms check_516d8b90dda1_11.conduct = .no ∧ e.refutes check_516d8b90dda1_11.conduct = .yes) ∧
    (review check_516d8b90dda1_11 e = .conflict ↔ eligible check_516d8b90dda1_11 e ∧
      e.confirms check_516d8b90dda1_11.conduct = .yes ∧ e.refutes check_516d8b90dda1_11.conduct = .yes) :=
  outcomes check_516d8b90dda1_11 e
example : tests check_516d8b90dda1_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286af44a2978
原文节选
第三十三条（节选）　教育、劳动和社会保障行政部门应当设立、公布举报电话，受理对职业教育中违法行为的投诉和举报，并及时查处。
应为事项正反记录核对
-/
def check_f1126cabf11c_33 : Rule :=
  ⟨"教育、劳动和社会保障行政部门", .duty, "设立、公布举报电话，受理对职业教育中违法行为的投诉和举报，并及时查处"⟩
theorem rule_f1126cabf11c_33 (e : Evidence) :
    (review check_f1126cabf11c_33 e = present check_f1126cabf11c_33.mode ↔ eligible check_f1126cabf11c_33 e ∧
      e.confirms check_f1126cabf11c_33.conduct = .yes ∧ e.refutes check_f1126cabf11c_33.conduct = .no) ∧
    (review check_f1126cabf11c_33 e = absent check_f1126cabf11c_33.mode ↔ eligible check_f1126cabf11c_33 e ∧
      e.confirms check_f1126cabf11c_33.conduct = .no ∧ e.refutes check_f1126cabf11c_33.conduct = .yes) ∧
    (review check_f1126cabf11c_33 e = .conflict ↔ eligible check_f1126cabf11c_33 e ∧
      e.confirms check_f1126cabf11c_33.conduct = .yes ∧ e.refutes check_f1126cabf11c_33.conduct = .yes) :=
  outcomes check_f1126cabf11c_33 e
example : tests check_f1126cabf11c_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f13063127e4
原文节选
第三十一条（节选）　用人单位录用女职工，不得在劳动合同中规定限制女职工结婚、生育的内容。
禁止事项正反记录核对
-/
def check_436973e351c5_31 : Rule :=
  ⟨"用人单位录用女职工，", .ban, "在劳动合同中规定限制女职工结婚、生育的内容"⟩
theorem rule_436973e351c5_31 (e : Evidence) :
    (review check_436973e351c5_31 e = present check_436973e351c5_31.mode ↔ eligible check_436973e351c5_31 e ∧
      e.confirms check_436973e351c5_31.conduct = .yes ∧ e.refutes check_436973e351c5_31.conduct = .no) ∧
    (review check_436973e351c5_31 e = absent check_436973e351c5_31.mode ↔ eligible check_436973e351c5_31 e ∧
      e.confirms check_436973e351c5_31.conduct = .no ∧ e.refutes check_436973e351c5_31.conduct = .yes) ∧
    (review check_436973e351c5_31 e = .conflict ↔ eligible check_436973e351c5_31 e ∧
      e.confirms check_436973e351c5_31.conduct = .yes ∧ e.refutes check_436973e351c5_31.conduct = .yes) :=
  outcomes check_436973e351c5_31 e
example : tests check_436973e351c5_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03295694b1087
原文节选
第四条（节选）　居民委员会成员和社区党组织领导班子成员可以交叉任职。
可选事项正反记录核对
-/
def check_a588f2b4c5d3_4 : Rule :=
  ⟨"居民委员会成员和社区党组织领导班子成员", .choice, "交叉任职"⟩
theorem rule_a588f2b4c5d3_4 (e : Evidence) :
    (review check_a588f2b4c5d3_4 e = present check_a588f2b4c5d3_4.mode ↔ eligible check_a588f2b4c5d3_4 e ∧
      e.confirms check_a588f2b4c5d3_4.conduct = .yes ∧ e.refutes check_a588f2b4c5d3_4.conduct = .no) ∧
    (review check_a588f2b4c5d3_4 e = absent check_a588f2b4c5d3_4.mode ↔ eligible check_a588f2b4c5d3_4 e ∧
      e.confirms check_a588f2b4c5d3_4.conduct = .no ∧ e.refutes check_a588f2b4c5d3_4.conduct = .yes) ∧
    (review check_a588f2b4c5d3_4 e = .conflict ↔ eligible check_a588f2b4c5d3_4 e ∧
      e.confirms check_a588f2b4c5d3_4.conduct = .yes ∧ e.refutes check_a588f2b4c5d3_4.conduct = .yes) :=
  outcomes check_a588f2b4c5d3_4 e
example : tests check_a588f2b4c5d3_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03295694b1087
原文节选
第四十四条（节选）　成员不足五人时，应当在三个月内补选。
应为事项正反记录核对
-/
def check_a588f2b4c5d3_44 : Rule :=
  ⟨"成员不足五人时，", .duty, "在三个月内补选"⟩
theorem rule_a588f2b4c5d3_44 (e : Evidence) :
    (review check_a588f2b4c5d3_44 e = present check_a588f2b4c5d3_44.mode ↔ eligible check_a588f2b4c5d3_44 e ∧
      e.confirms check_a588f2b4c5d3_44.conduct = .yes ∧ e.refutes check_a588f2b4c5d3_44.conduct = .no) ∧
    (review check_a588f2b4c5d3_44 e = absent check_a588f2b4c5d3_44.mode ↔ eligible check_a588f2b4c5d3_44 e ∧
      e.confirms check_a588f2b4c5d3_44.conduct = .no ∧ e.refutes check_a588f2b4c5d3_44.conduct = .yes) ∧
    (review check_a588f2b4c5d3_44 e = .conflict ↔ eligible check_a588f2b4c5d3_44 e ∧
      e.confirms check_a588f2b4c5d3_44.conduct = .yes ∧ e.refutes check_a588f2b4c5d3_44.conduct = .yes) :=
  outcomes check_a588f2b4c5d3_44 e
example : tests check_a588f2b4c5d3_44 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省广播电视条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486b0d90501e2
原文节选
第二十六条（节选）　有线广播电视传送服务单位应当在用户收视服务期届满前通过手机短信、电视字幕等方式将收视服务期届满信息告知用户。
应为事项正反记录核对
-/
def check_361ff688f952_26 : Rule :=
  ⟨"有线广播电视传送服务单位", .duty, "在用户收视服务期届满前通过手机短信、电视字幕等方式将收视服务期届满信息告知用户"⟩
theorem rule_361ff688f952_26 (e : Evidence) :
    (review check_361ff688f952_26 e = present check_361ff688f952_26.mode ↔ eligible check_361ff688f952_26 e ∧
      e.confirms check_361ff688f952_26.conduct = .yes ∧ e.refutes check_361ff688f952_26.conduct = .no) ∧
    (review check_361ff688f952_26 e = absent check_361ff688f952_26.mode ↔ eligible check_361ff688f952_26 e ∧
      e.confirms check_361ff688f952_26.conduct = .no ∧ e.refutes check_361ff688f952_26.conduct = .yes) ∧
    (review check_361ff688f952_26 e = .conflict ↔ eligible check_361ff688f952_26 e ∧
      e.confirms check_361ff688f952_26.conduct = .yes ∧ e.refutes check_361ff688f952_26.conduct = .yes) :=
  outcomes check_361ff688f952_26 e
example : tests check_361ff688f952_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省广播电视条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486b0d90501e2
原文节选
第二十九条（节选）　广播电视播出机构、信息网络传播视听节目服务单位、公共视听载体运营单位不得播放未取得发行许可的电影、电视剧、动画片等。
禁止事项正反记录核对
-/
def check_361ff688f952_29 : Rule :=
  ⟨"广播电视播出机构、信息网络传播视听节目服务单位、公共视听载体运营单位", .ban, "播放未取得发行许可的电影、电视剧、动画片等"⟩
theorem rule_361ff688f952_29 (e : Evidence) :
    (review check_361ff688f952_29 e = present check_361ff688f952_29.mode ↔ eligible check_361ff688f952_29 e ∧
      e.confirms check_361ff688f952_29.conduct = .yes ∧ e.refutes check_361ff688f952_29.conduct = .no) ∧
    (review check_361ff688f952_29 e = absent check_361ff688f952_29.mode ↔ eligible check_361ff688f952_29 e ∧
      e.confirms check_361ff688f952_29.conduct = .no ∧ e.refutes check_361ff688f952_29.conduct = .yes) ∧
    (review check_361ff688f952_29 e = .conflict ↔ eligible check_361ff688f952_29 e ∧
      e.confirms check_361ff688f952_29.conduct = .yes ∧ e.refutes check_361ff688f952_29.conduct = .yes) :=
  outcomes check_361ff688f952_29 e
example : tests check_361ff688f952_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86eed61f0e39
原文节选
第三十二条（节选）　实行建设工程承包商履约担保的工程，发包单位、承包单位应当同时提供等额支付担保、履约担保。
应为事项正反记录核对
-/
def check_6f4ef5f0be3e_32 : Rule :=
  ⟨"实行建设工程承包商履约担保的工程，发包单位、承包单位", .duty, "同时提供等额支付担保、履约担保"⟩
theorem rule_6f4ef5f0be3e_32 (e : Evidence) :
    (review check_6f4ef5f0be3e_32 e = present check_6f4ef5f0be3e_32.mode ↔ eligible check_6f4ef5f0be3e_32 e ∧
      e.confirms check_6f4ef5f0be3e_32.conduct = .yes ∧ e.refutes check_6f4ef5f0be3e_32.conduct = .no) ∧
    (review check_6f4ef5f0be3e_32 e = absent check_6f4ef5f0be3e_32.mode ↔ eligible check_6f4ef5f0be3e_32 e ∧
      e.confirms check_6f4ef5f0be3e_32.conduct = .no ∧ e.refutes check_6f4ef5f0be3e_32.conduct = .yes) ∧
    (review check_6f4ef5f0be3e_32 e = .conflict ↔ eligible check_6f4ef5f0be3e_32 e ∧
      e.confirms check_6f4ef5f0be3e_32.conduct = .yes ∧ e.refutes check_6f4ef5f0be3e_32.conduct = .yes) :=
  outcomes check_6f4ef5f0be3e_32 e
example : tests check_6f4ef5f0be3e_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804485145e5
原文节选
第三十八条（节选）　对在志愿服务事业中做出突出贡献的志愿者、志愿服务组织以及优秀志愿服务项目，县级以上人民政府和精神文明建设指导机构应当予以表彰和奖励。
应为事项正反记录核对
-/
def check_2ea001829bc1_38 : Rule :=
  ⟨"对在志愿服务事业中做出突出贡献的志愿者、志愿服务组织以及优秀志愿服务项目，县级以上人民政府和精神文明建设指导机构", .duty, "予以表彰和奖励"⟩
theorem rule_2ea001829bc1_38 (e : Evidence) :
    (review check_2ea001829bc1_38 e = present check_2ea001829bc1_38.mode ↔ eligible check_2ea001829bc1_38 e ∧
      e.confirms check_2ea001829bc1_38.conduct = .yes ∧ e.refutes check_2ea001829bc1_38.conduct = .no) ∧
    (review check_2ea001829bc1_38 e = absent check_2ea001829bc1_38.mode ↔ eligible check_2ea001829bc1_38 e ∧
      e.confirms check_2ea001829bc1_38.conduct = .no ∧ e.refutes check_2ea001829bc1_38.conduct = .yes) ∧
    (review check_2ea001829bc1_38 e = .conflict ↔ eligible check_2ea001829bc1_38 e ∧
      e.confirms check_2ea001829bc1_38.conduct = .yes ∧ e.refutes check_2ea001829bc1_38.conduct = .yes) :=
  outcomes check_2ea001829bc1_38 e
example : tests check_2ea001829bc1_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a64c0d4f9329d
原文节选
第六条（节选）　慈善组织是依法成立、符合法律规定的条件、面向社会开展慈善活动的非营利性组织，可以采取基金会、社会团体、社会服务机构等组织形式。
可选事项正反记录核对
-/
def check_43035e93b678_6 : Rule :=
  ⟨"慈善组织是依法成立、符合法律规定的条件、面向社会开展慈善活动的非营利性组织，", .choice, "采取基金会、社会团体、社会服务机构等组织形式"⟩
theorem rule_43035e93b678_6 (e : Evidence) :
    (review check_43035e93b678_6 e = present check_43035e93b678_6.mode ↔ eligible check_43035e93b678_6 e ∧
      e.confirms check_43035e93b678_6.conduct = .yes ∧ e.refutes check_43035e93b678_6.conduct = .no) ∧
    (review check_43035e93b678_6 e = absent check_43035e93b678_6.mode ↔ eligible check_43035e93b678_6 e ∧
      e.confirms check_43035e93b678_6.conduct = .no ∧ e.refutes check_43035e93b678_6.conduct = .yes) ∧
    (review check_43035e93b678_6 e = .conflict ↔ eligible check_43035e93b678_6 e ∧
      e.confirms check_43035e93b678_6.conduct = .yes ∧ e.refutes check_43035e93b678_6.conduct = .yes) :=
  outcomes check_43035e93b678_6 e
example : tests check_43035e93b678_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a64c0d4f9329d
原文节选
第三十九条（节选）　省级财政、税务、民政等部门应当依法及时确认和公布具有公益性捐赠税前扣除资格的慈善组织名单，加强相关政策和法律、法规的宣传，优化办理流程，为慈善组织、捐赠人、受益人依法享受税收优惠和行政事业性收费减免提供指导和便利。
应为事项正反记录核对
-/
def check_43035e93b678_39 : Rule :=
  ⟨"省级财政、税务、民政等部门", .duty, "依法及时确认和公布具有公益性捐赠税前扣除资格的慈善组织名单，加强相关政策和法律、法规的宣传，优化办理流程，为慈善组织、捐赠人、受益人依法享受税收优惠和行政事业性收费减免提供指导和便利"⟩
theorem rule_43035e93b678_39 (e : Evidence) :
    (review check_43035e93b678_39 e = present check_43035e93b678_39.mode ↔ eligible check_43035e93b678_39 e ∧
      e.confirms check_43035e93b678_39.conduct = .yes ∧ e.refutes check_43035e93b678_39.conduct = .no) ∧
    (review check_43035e93b678_39 e = absent check_43035e93b678_39.mode ↔ eligible check_43035e93b678_39 e ∧
      e.confirms check_43035e93b678_39.conduct = .no ∧ e.refutes check_43035e93b678_39.conduct = .yes) ∧
    (review check_43035e93b678_39 e = .conflict ↔ eligible check_43035e93b678_39 e ∧
      e.confirms check_43035e93b678_39.conduct = .yes ∧ e.refutes check_43035e93b678_39.conduct = .yes) :=
  outcomes check_43035e93b678_39 e
example : tests check_43035e93b678_39 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03292cb22257d
原文节选
第四条（节选）　村民委员会成员和村党组织领导班子成员可以交叉任职。
可选事项正反记录核对
-/
def check_1fce0984abe0_4 : Rule :=
  ⟨"村民委员会成员和村党组织领导班子成员", .choice, "交叉任职"⟩
theorem rule_1fce0984abe0_4 (e : Evidence) :
    (review check_1fce0984abe0_4 e = present check_1fce0984abe0_4.mode ↔ eligible check_1fce0984abe0_4 e ∧
      e.confirms check_1fce0984abe0_4.conduct = .yes ∧ e.refutes check_1fce0984abe0_4.conduct = .no) ∧
    (review check_1fce0984abe0_4 e = absent check_1fce0984abe0_4.mode ↔ eligible check_1fce0984abe0_4 e ∧
      e.confirms check_1fce0984abe0_4.conduct = .no ∧ e.refutes check_1fce0984abe0_4.conduct = .yes) ∧
    (review check_1fce0984abe0_4 e = .conflict ↔ eligible check_1fce0984abe0_4 e ∧
      e.confirms check_1fce0984abe0_4.conduct = .yes ∧ e.refutes check_1fce0984abe0_4.conduct = .yes) :=
  outcomes check_1fce0984abe0_4 e
example : tests check_1fce0984abe0_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省林业管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d37cb345b9
原文节选
第二十五条（节选）　采伐林木的单位和个人，必须按照林木采伐许可证的规定作业，并完成更新造林任务。
应为事项正反记录核对
-/
def check_f689939c800a_25 : Rule :=
  ⟨"采伐林木的单位和个人，", .duty, "按照林木采伐许可证的规定作业，并完成更新造林任务"⟩
theorem rule_f689939c800a_25 (e : Evidence) :
    (review check_f689939c800a_25 e = present check_f689939c800a_25.mode ↔ eligible check_f689939c800a_25 e ∧
      e.confirms check_f689939c800a_25.conduct = .yes ∧ e.refutes check_f689939c800a_25.conduct = .no) ∧
    (review check_f689939c800a_25 e = absent check_f689939c800a_25.mode ↔ eligible check_f689939c800a_25 e ∧
      e.confirms check_f689939c800a_25.conduct = .no ∧ e.refutes check_f689939c800a_25.conduct = .yes) ∧
    (review check_f689939c800a_25 e = .conflict ↔ eligible check_f689939c800a_25 e ∧
      e.confirms check_f689939c800a_25.conduct = .yes ∧ e.refutes check_f689939c800a_25.conduct = .yes) :=
  outcomes check_f689939c800a_25 e
example : tests check_f689939c800a_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486a9020901d4
原文节选
第二十五条（节选）　气候可行性论证报告应当客观、真实、完整。
应为事项正反记录核对
-/
def check_abc73e5515db_25 : Rule :=
  ⟨"气候可行性论证报告", .duty, "客观、真实、完整"⟩
theorem rule_abc73e5515db_25 (e : Evidence) :
    (review check_abc73e5515db_25 e = present check_abc73e5515db_25.mode ↔ eligible check_abc73e5515db_25 e ∧
      e.confirms check_abc73e5515db_25.conduct = .yes ∧ e.refutes check_abc73e5515db_25.conduct = .no) ∧
    (review check_abc73e5515db_25 e = absent check_abc73e5515db_25.mode ↔ eligible check_abc73e5515db_25 e ∧
      e.confirms check_abc73e5515db_25.conduct = .no ∧ e.refutes check_abc73e5515db_25.conduct = .yes) ∧
    (review check_abc73e5515db_25 e = .conflict ↔ eligible check_abc73e5515db_25 e ∧
      e.confirms check_abc73e5515db_25.conduct = .yes ∧ e.refutes check_abc73e5515db_25.conduct = .yes) :=
  outcomes check_abc73e5515db_25 e
example : tests check_abc73e5515db_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040daffd3463a
原文节选
第三十二条（节选）　对具有历史文化价值的水利工程，县级以上人民政府及其有关部门应当按照其原有的功能、建筑特点和历史风貌进行管理、保护和利用，传承、弘扬其承载的水文化。
应为事项正反记录核对
-/
def check_8fea2cc63fca_32 : Rule :=
  ⟨"对具有历史文化价值的水利工程，县级以上人民政府及其有关部门", .duty, "按照其原有的功能、建筑特点和历史风貌进行管理、保护和利用，传承、弘扬其承载的水文化"⟩
theorem rule_8fea2cc63fca_32 (e : Evidence) :
    (review check_8fea2cc63fca_32 e = present check_8fea2cc63fca_32.mode ↔ eligible check_8fea2cc63fca_32 e ∧
      e.confirms check_8fea2cc63fca_32.conduct = .yes ∧ e.refutes check_8fea2cc63fca_32.conduct = .no) ∧
    (review check_8fea2cc63fca_32 e = absent check_8fea2cc63fca_32.mode ↔ eligible check_8fea2cc63fca_32 e ∧
      e.confirms check_8fea2cc63fca_32.conduct = .no ∧ e.refutes check_8fea2cc63fca_32.conduct = .yes) ∧
    (review check_8fea2cc63fca_32 e = .conflict ↔ eligible check_8fea2cc63fca_32 e ∧
      e.confirms check_8fea2cc63fca_32.conduct = .yes ∧ e.refutes check_8fea2cc63fca_32.conduct = .yes) :=
  outcomes check_8fea2cc63fca_32 e
example : tests check_8fea2cc63fca_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d18acc459d
原文节选
第三十三条（节选）　旅游项目、景点、线路等的确定和设施设备建设应当符合生态环境保护和水污染防治要求。
应为事项正反记录核对
-/
def check_c678db679fa1_33 : Rule :=
  ⟨"旅游项目、景点、线路等的确定和设施设备建设", .duty, "符合生态环境保护和水污染防治要求"⟩
theorem rule_c678db679fa1_33 (e : Evidence) :
    (review check_c678db679fa1_33 e = present check_c678db679fa1_33.mode ↔ eligible check_c678db679fa1_33 e ∧
      e.confirms check_c678db679fa1_33.conduct = .yes ∧ e.refutes check_c678db679fa1_33.conduct = .no) ∧
    (review check_c678db679fa1_33 e = absent check_c678db679fa1_33.mode ↔ eligible check_c678db679fa1_33 e ∧
      e.confirms check_c678db679fa1_33.conduct = .no ∧ e.refutes check_c678db679fa1_33.conduct = .yes) ∧
    (review check_c678db679fa1_33 e = .conflict ↔ eligible check_c678db679fa1_33 e ∧
      e.confirms check_c678db679fa1_33.conduct = .yes ∧ e.refutes check_c678db679fa1_33.conduct = .yes) :=
  outcomes check_c678db679fa1_33 e
example : tests check_c678db679fa1_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d33c01c6e
原文节选
第十三条（节选）　经济管理部门、行业组织应当对其管理或者联系的各类经济主体的主要经营管理人员进行相关法律知识的培训，督促用人单位开展对其从业人员的法制宣传教育。
应为事项正反记录核对
-/
def check_aee6523730c0_13 : Rule :=
  ⟨"经济管理部门、行业组织", .duty, "对其管理或者联系的各类经济主体的主要经营管理人员进行相关法律知识的培训，督促用人单位开展对其从业人员的法制宣传教育"⟩
theorem rule_aee6523730c0_13 (e : Evidence) :
    (review check_aee6523730c0_13 e = present check_aee6523730c0_13.mode ↔ eligible check_aee6523730c0_13 e ∧
      e.confirms check_aee6523730c0_13.conduct = .yes ∧ e.refutes check_aee6523730c0_13.conduct = .no) ∧
    (review check_aee6523730c0_13 e = absent check_aee6523730c0_13.mode ↔ eligible check_aee6523730c0_13 e ∧
      e.confirms check_aee6523730c0_13.conduct = .no ∧ e.refutes check_aee6523730c0_13.conduct = .yes) ∧
    (review check_aee6523730c0_13 e = .conflict ↔ eligible check_aee6523730c0_13 e ∧
      e.confirms check_aee6523730c0_13.conduct = .yes ∧ e.refutes check_aee6523730c0_13.conduct = .yes) :=
  outcomes check_aee6523730c0_13 e
example : tests check_aee6523730c0_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省清江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d4fe157e04
原文节选
第三十条（节选）　任何单位和个人不得在清江水域利用船舶或者浮动设施提供除成品快餐之外的餐饮服务。
禁止事项正反记录核对
-/
def check_c29499afb362_30 : Rule :=
  ⟨"任何单位和个人", .ban, "在清江水域利用船舶或者浮动设施提供除成品快餐之外的餐饮服务"⟩
theorem rule_c29499afb362_30 (e : Evidence) :
    (review check_c29499afb362_30 e = present check_c29499afb362_30.mode ↔ eligible check_c29499afb362_30 e ∧
      e.confirms check_c29499afb362_30.conduct = .yes ∧ e.refutes check_c29499afb362_30.conduct = .no) ∧
    (review check_c29499afb362_30 e = absent check_c29499afb362_30.mode ↔ eligible check_c29499afb362_30 e ∧
      e.confirms check_c29499afb362_30.conduct = .no ∧ e.refutes check_c29499afb362_30.conduct = .yes) ∧
    (review check_c29499afb362_30 e = .conflict ↔ eligible check_c29499afb362_30 e ∧
      e.confirms check_c29499afb362_30.conduct = .yes ∧ e.refutes check_c29499afb362_30.conduct = .yes) :=
  outcomes check_c29499afb362_30 e
example : tests check_c29499afb362_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d218a045a2
原文节选
第二十三条（节选）　在湖泊保护范围内新设、改设、扩大排污口的，应当报经有管辖权的生态环境主管部门或者国务院生态环境主管部门流域生态环境监督管理机构同意，并由生态环境主管部门负责对该建设项目的生态环境影响报告书、生态环境影响报告表进行审批。
应为事项正反记录核对
-/
def check_a6386d3bf255_23 : Rule :=
  ⟨"在湖泊保护范围内新设、改设、扩大排污口的，", .duty, "报经有管辖权的生态环境主管部门或者国务院生态环境主管部门流域生态环境监督管理机构同意，并由生态环境主管部门负责对该建设项目的生态环境影响报告书、生态环境影响报告表进行审批"⟩
theorem rule_a6386d3bf255_23 (e : Evidence) :
    (review check_a6386d3bf255_23 e = present check_a6386d3bf255_23.mode ↔ eligible check_a6386d3bf255_23 e ∧
      e.confirms check_a6386d3bf255_23.conduct = .yes ∧ e.refutes check_a6386d3bf255_23.conduct = .no) ∧
    (review check_a6386d3bf255_23 e = absent check_a6386d3bf255_23.mode ↔ eligible check_a6386d3bf255_23 e ∧
      e.confirms check_a6386d3bf255_23.conduct = .no ∧ e.refutes check_a6386d3bf255_23.conduct = .yes) ∧
    (review check_a6386d3bf255_23 e = .conflict ↔ eligible check_a6386d3bf255_23 e ∧
      e.confirms check_a6386d3bf255_23.conduct = .yes ∧ e.refutes check_a6386d3bf255_23.conduct = .yes) :=
  outcomes check_a6386d3bf255_23 e
example : tests check_a6386d3bf255_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d218a045a2
原文节选
第三十三条（节选）　对湖泊水环境质量不能满足水功能区要求的区域，生态环境主管部门应当暂停审批新增重点水污染物排放总量的建设项目的生态环境影响报告书、生态环境影响报告表。
应为事项正反记录核对
-/
def check_a6386d3bf255_33 : Rule :=
  ⟨"对湖泊水环境质量不能满足水功能区要求的区域，生态环境主管部门", .duty, "暂停审批新增重点水污染物排放总量的建设项目的生态环境影响报告书、生态环境影响报告表"⟩
theorem rule_a6386d3bf255_33 (e : Evidence) :
    (review check_a6386d3bf255_33 e = present check_a6386d3bf255_33.mode ↔ eligible check_a6386d3bf255_33 e ∧
      e.confirms check_a6386d3bf255_33.conduct = .yes ∧ e.refutes check_a6386d3bf255_33.conduct = .no) ∧
    (review check_a6386d3bf255_33 e = absent check_a6386d3bf255_33.mode ↔ eligible check_a6386d3bf255_33 e ∧
      e.confirms check_a6386d3bf255_33.conduct = .no ∧ e.refutes check_a6386d3bf255_33.conduct = .yes) ∧
    (review check_a6386d3bf255_33 e = .conflict ↔ eligible check_a6386d3bf255_33 e ∧
      e.confirms check_a6386d3bf255_33.conduct = .yes ∧ e.refutes check_a6386d3bf255_33.conduct = .yes) :=
  outcomes check_a6386d3bf255_33 e
example : tests check_a6386d3bf255_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文节选
第四十九条（节选）　业主委员会应当在物业服务合同期满九十日前组织召开业主大会会议，决定续聘或者选聘新的物业服务企业。
应为事项正反记录核对
-/
def check_298c3d502484_49 : Rule :=
  ⟨"业主委员会", .duty, "在物业服务合同期满九十日前组织召开业主大会会议，决定续聘或者选聘新的物业服务企业"⟩
theorem rule_298c3d502484_49 (e : Evidence) :
    (review check_298c3d502484_49 e = present check_298c3d502484_49.mode ↔ eligible check_298c3d502484_49 e ∧
      e.confirms check_298c3d502484_49.conduct = .yes ∧ e.refutes check_298c3d502484_49.conduct = .no) ∧
    (review check_298c3d502484_49 e = absent check_298c3d502484_49.mode ↔ eligible check_298c3d502484_49 e ∧
      e.confirms check_298c3d502484_49.conduct = .no ∧ e.refutes check_298c3d502484_49.conduct = .yes) ∧
    (review check_298c3d502484_49 e = .conflict ↔ eligible check_298c3d502484_49 e ∧
      e.confirms check_298c3d502484_49.conduct = .yes ∧ e.refutes check_298c3d502484_49.conduct = .yes) :=
  outcomes check_298c3d502484_49 e
example : tests check_298c3d502484_49 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ee52b4f3f
原文节选
第九条（节选）　电力发展规划应当根据本行政区域的经济社会发展战略，结合工业化、城镇化、农业现代化以及新农村建设等需要，按照科学发展的要求，遵循统筹兼顾、合理布局、适度超前、确保安全、节约资源、保护环境和公众参与的原则制定和实施。
应为事项正反记录核对
-/
def check_1bdfdbe77caf_9 : Rule :=
  ⟨"电力发展规划", .duty, "根据本行政区域的经济社会发展战略，结合工业化、城镇化、农业现代化以及新农村建设等需要，按照科学发展的要求，遵循统筹兼顾、合理布局、适度超前、确保安全、节约资源、保护环境和公众参与的原则制定和实施"⟩
theorem rule_1bdfdbe77caf_9 (e : Evidence) :
    (review check_1bdfdbe77caf_9 e = present check_1bdfdbe77caf_9.mode ↔ eligible check_1bdfdbe77caf_9 e ∧
      e.confirms check_1bdfdbe77caf_9.conduct = .yes ∧ e.refutes check_1bdfdbe77caf_9.conduct = .no) ∧
    (review check_1bdfdbe77caf_9 e = absent check_1bdfdbe77caf_9.mode ↔ eligible check_1bdfdbe77caf_9 e ∧
      e.confirms check_1bdfdbe77caf_9.conduct = .no ∧ e.refutes check_1bdfdbe77caf_9.conduct = .yes) ∧
    (review check_1bdfdbe77caf_9 e = .conflict ↔ eligible check_1bdfdbe77caf_9 e ∧
      e.confirms check_1bdfdbe77caf_9.conduct = .yes ∧ e.refutes check_1bdfdbe77caf_9.conduct = .yes) :=
  outcomes check_1bdfdbe77caf_9 e
example : tests check_1bdfdbe77caf_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019058f87a5c136d
原文节选
第四十条（节选）　省人民政府农业农村、林业主管部门应当运用现代信息技术，收集、整理和分析种子研发、生产经营、市场动态等信息，依托政务服务等平台，提升种子生产、经营、使用等环节的数字化服务与监管能力。
应为事项正反记录核对
-/
def check_359a14a5b043_40 : Rule :=
  ⟨"省人民政府农业农村、林业主管部门", .duty, "运用现代信息技术，收集、整理和分析种子研发、生产经营、市场动态等信息，依托政务服务等平台，提升种子生产、经营、使用等环节的数字化服务与监管能力"⟩
theorem rule_359a14a5b043_40 (e : Evidence) :
    (review check_359a14a5b043_40 e = present check_359a14a5b043_40.mode ↔ eligible check_359a14a5b043_40 e ∧
      e.confirms check_359a14a5b043_40.conduct = .yes ∧ e.refutes check_359a14a5b043_40.conduct = .no) ∧
    (review check_359a14a5b043_40 e = absent check_359a14a5b043_40.mode ↔ eligible check_359a14a5b043_40 e ∧
      e.confirms check_359a14a5b043_40.conduct = .no ∧ e.refutes check_359a14a5b043_40.conduct = .yes) ∧
    (review check_359a14a5b043_40 e = .conflict ↔ eligible check_359a14a5b043_40 e ∧
      e.confirms check_359a14a5b043_40.conduct = .yes ∧ e.refutes check_359a14a5b043_40.conduct = .yes) :=
  outcomes check_359a14a5b043_40 e
example : tests check_359a14a5b043_40 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855285155d63cc
原文节选
第十条（节选）　统计报表的统计指标及调查、计算方法，由制发统计报表的部门负责解释，其他单位和个人不得自行解释或自定计算方法。
禁止事项正反记录核对
-/
def check_a92d71086f35_10 : Rule :=
  ⟨"统计报表的统计指标及调查、计算方法，由制发统计报表的部门负责解释，其他单位和个人", .ban, "自行解释或自定计算方法"⟩
theorem rule_a92d71086f35_10 (e : Evidence) :
    (review check_a92d71086f35_10 e = present check_a92d71086f35_10.mode ↔ eligible check_a92d71086f35_10 e ∧
      e.confirms check_a92d71086f35_10.conduct = .yes ∧ e.refutes check_a92d71086f35_10.conduct = .no) ∧
    (review check_a92d71086f35_10 e = absent check_a92d71086f35_10.mode ↔ eligible check_a92d71086f35_10 e ∧
      e.confirms check_a92d71086f35_10.conduct = .no ∧ e.refutes check_a92d71086f35_10.conduct = .yes) ∧
    (review check_a92d71086f35_10 e = .conflict ↔ eligible check_a92d71086f35_10 e ∧
      e.confirms check_a92d71086f35_10.conduct = .yes ∧ e.refutes check_a92d71086f35_10.conduct = .yes) :=
  outcomes check_a92d71086f35_10 e
example : tests check_a92d71086f35_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省英雄烈士保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196149d1db15475
原文节选
第八条（节选）　每年9月30日烈士纪念日，县级以上人民政府应当举行纪念活动，组织机关、团体、企业事业单位和群众代表参加，缅怀英雄烈士。
应为事项正反记录核对
-/
def check_ebb28f10c8a3_8 : Rule :=
  ⟨"每年9月30日烈士纪念日，县级以上人民政府", .duty, "举行纪念活动，组织机关、团体、企业事业单位和群众代表参加，缅怀英雄烈士"⟩
theorem rule_ebb28f10c8a3_8 (e : Evidence) :
    (review check_ebb28f10c8a3_8 e = present check_ebb28f10c8a3_8.mode ↔ eligible check_ebb28f10c8a3_8 e ∧
      e.confirms check_ebb28f10c8a3_8.conduct = .yes ∧ e.refutes check_ebb28f10c8a3_8.conduct = .no) ∧
    (review check_ebb28f10c8a3_8 e = absent check_ebb28f10c8a3_8.mode ↔ eligible check_ebb28f10c8a3_8 e ∧
      e.confirms check_ebb28f10c8a3_8.conduct = .no ∧ e.refutes check_ebb28f10c8a3_8.conduct = .yes) ∧
    (review check_ebb28f10c8a3_8 e = .conflict ↔ eligible check_ebb28f10c8a3_8 e ∧
      e.confirms check_ebb28f10c8a3_8.conduct = .yes ∧ e.refutes check_ebb28f10c8a3_8.conduct = .yes) :=
  outcomes check_ebb28f10c8a3_8 e
example : tests check_ebb28f10c8a3_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e275c94aea
原文节选
第二十四条（节选）　计量监督执法人员应当保守被检查者的技术秘密和商业秘密。
应为事项正反记录核对
-/
def check_419863ec2cee_24 : Rule :=
  ⟨"计量监督执法人员", .duty, "保守被检查者的技术秘密和商业秘密"⟩
theorem rule_419863ec2cee_24 (e : Evidence) :
    (review check_419863ec2cee_24 e = present check_419863ec2cee_24.mode ↔ eligible check_419863ec2cee_24 e ∧
      e.confirms check_419863ec2cee_24.conduct = .yes ∧ e.refutes check_419863ec2cee_24.conduct = .no) ∧
    (review check_419863ec2cee_24 e = absent check_419863ec2cee_24.mode ↔ eligible check_419863ec2cee_24 e ∧
      e.confirms check_419863ec2cee_24.conduct = .no ∧ e.refutes check_419863ec2cee_24.conduct = .yes) ∧
    (review check_419863ec2cee_24 e = .conflict ↔ eligible check_419863ec2cee_24 e ∧
      e.confirms check_419863ec2cee_24.conduct = .yes ∧ e.refutes check_419863ec2cee_24.conduct = .yes) :=
  outcomes check_419863ec2cee_24 e
example : tests check_419863ec2cee_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86d2f6b8083b
原文节选
第二条（节选）　本省行政区域内从事道路运输经营、出租汽车客运经营、道路运输相关业务的，应当遵守本条例。
应为事项正反记录核对
-/
def check_6c94a8a8a5c2_2 : Rule :=
  ⟨"本省行政区域内从事道路运输经营、出租汽车客运经营、道路运输相关业务的，", .duty, "遵守本条例"⟩
theorem rule_6c94a8a8a5c2_2 (e : Evidence) :
    (review check_6c94a8a8a5c2_2 e = present check_6c94a8a8a5c2_2.mode ↔ eligible check_6c94a8a8a5c2_2 e ∧
      e.confirms check_6c94a8a8a5c2_2.conduct = .yes ∧ e.refutes check_6c94a8a8a5c2_2.conduct = .no) ∧
    (review check_6c94a8a8a5c2_2 e = absent check_6c94a8a8a5c2_2.mode ↔ eligible check_6c94a8a8a5c2_2 e ∧
      e.confirms check_6c94a8a8a5c2_2.conduct = .no ∧ e.refutes check_6c94a8a8a5c2_2.conduct = .yes) ∧
    (review check_6c94a8a8a5c2_2 e = .conflict ↔ eligible check_6c94a8a8a5c2_2 e ∧
      e.confirms check_6c94a8a8a5c2_2.conduct = .yes ∧ e.refutes check_6c94a8a8a5c2_2.conduct = .yes) :=
  outcomes check_6c94a8a8a5c2_2 e
example : tests check_6c94a8a8a5c2_2 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019614a170082641
原文节选
第九条（节选）　小微企业、劳动密集型企业或者同行业中小企业比较集中的乡镇、街道、社区和工业园区以及行业特点明显的区域，区域内的工会组织或者行业工会组织应当与用人单位代表加强协调配合，积极推进区域性、行业性集体协商，签订区域性或者行业性集体合同。
应为事项正反记录核对
-/
def check_a22c73038ed0_9 : Rule :=
  ⟨"小微企业、劳动密集型企业或者同行业中小企业比较集中的乡镇、街道、社区和工业园区以及行业特点明显的区域，区域内的工会组织或者行业工会组织", .duty, "与用人单位代表加强协调配合，积极推进区域性、行业性集体协商，签订区域性或者行业性集体合同"⟩
theorem rule_a22c73038ed0_9 (e : Evidence) :
    (review check_a22c73038ed0_9 e = present check_a22c73038ed0_9.mode ↔ eligible check_a22c73038ed0_9 e ∧
      e.confirms check_a22c73038ed0_9.conduct = .yes ∧ e.refutes check_a22c73038ed0_9.conduct = .no) ∧
    (review check_a22c73038ed0_9 e = absent check_a22c73038ed0_9.mode ↔ eligible check_a22c73038ed0_9 e ∧
      e.confirms check_a22c73038ed0_9.conduct = .no ∧ e.refutes check_a22c73038ed0_9.conduct = .yes) ∧
    (review check_a22c73038ed0_9 e = .conflict ↔ eligible check_a22c73038ed0_9 e ∧
      e.confirms check_a22c73038ed0_9.conduct = .yes ∧ e.refutes check_a22c73038ed0_9.conduct = .yes) :=
  outcomes check_a22c73038ed0_9 e
example : tests check_a22c73038ed0_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省集体合同条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019614a170082641
原文节选
第二十三条（节选）　用人单位依法裁减人员时，应当优先留用。
应为事项正反记录核对
-/
def check_a22c73038ed0_23 : Rule :=
  ⟨"用人单位依法裁减人员时，", .duty, "优先留用"⟩
theorem rule_a22c73038ed0_23 (e : Evidence) :
    (review check_a22c73038ed0_23 e = present check_a22c73038ed0_23.mode ↔ eligible check_a22c73038ed0_23 e ∧
      e.confirms check_a22c73038ed0_23.conduct = .yes ∧ e.refutes check_a22c73038ed0_23.conduct = .no) ∧
    (review check_a22c73038ed0_23 e = absent check_a22c73038ed0_23.mode ↔ eligible check_a22c73038ed0_23 e ∧
      e.confirms check_a22c73038ed0_23.conduct = .no ∧ e.refutes check_a22c73038ed0_23.conduct = .yes) ∧
    (review check_a22c73038ed0_23 e = .conflict ↔ eligible check_a22c73038ed0_23 e ∧
      e.confirms check_a22c73038ed0_23.conduct = .yes ∧ e.refutes check_a22c73038ed0_23.conduct = .yes) :=
  outcomes check_a22c73038ed0_23 e
example : tests check_a22c73038ed0_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a4985220
原文节选
第三十条（节选）　认定非物质文化遗产代表性项目的代表性传承人和保护单位，应当参照本条例有关非物质文化遗产代表性项目评审的规定，并将所认定的代表性传承人名单和保护单位予以公布。
应为事项正反记录核对
-/
def check_2bdfbe7f95fd_30 : Rule :=
  ⟨"认定非物质文化遗产代表性项目的代表性传承人和保护单位，", .duty, "参照本条例有关非物质文化遗产代表性项目评审的规定，并将所认定的代表性传承人名单和保护单位予以公布"⟩
theorem rule_2bdfbe7f95fd_30 (e : Evidence) :
    (review check_2bdfbe7f95fd_30 e = present check_2bdfbe7f95fd_30.mode ↔ eligible check_2bdfbe7f95fd_30 e ∧
      e.confirms check_2bdfbe7f95fd_30.conduct = .yes ∧ e.refutes check_2bdfbe7f95fd_30.conduct = .no) ∧
    (review check_2bdfbe7f95fd_30 e = absent check_2bdfbe7f95fd_30.mode ↔ eligible check_2bdfbe7f95fd_30 e ∧
      e.confirms check_2bdfbe7f95fd_30.conduct = .no ∧ e.refutes check_2bdfbe7f95fd_30.conduct = .yes) ∧
    (review check_2bdfbe7f95fd_30 e = .conflict ↔ eligible check_2bdfbe7f95fd_30 e ∧
      e.confirms check_2bdfbe7f95fd_30.conduct = .yes ∧ e.refutes check_2bdfbe7f95fd_30.conduct = .yes) :=
  outcomes check_2bdfbe7f95fd_30 e
example : tests check_2bdfbe7f95fd_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811a4985220
原文节选
第四十三条（节选）　县级以上人民政府对合理利用非物质文化遗产代表性项目的单位和个人，应当在资金、场所、宣传推介、产品销售等方面予以扶持和帮助。
应为事项正反记录核对
-/
def check_2bdfbe7f95fd_43 : Rule :=
  ⟨"县级以上人民政府对合理利用非物质文化遗产代表性项目的单位和个人，", .duty, "在资金、场所、宣传推介、产品销售等方面予以扶持和帮助"⟩
theorem rule_2bdfbe7f95fd_43 (e : Evidence) :
    (review check_2bdfbe7f95fd_43 e = present check_2bdfbe7f95fd_43.mode ↔ eligible check_2bdfbe7f95fd_43 e ∧
      e.confirms check_2bdfbe7f95fd_43.conduct = .yes ∧ e.refutes check_2bdfbe7f95fd_43.conduct = .no) ∧
    (review check_2bdfbe7f95fd_43 e = absent check_2bdfbe7f95fd_43.mode ↔ eligible check_2bdfbe7f95fd_43 e ∧
      e.confirms check_2bdfbe7f95fd_43.conduct = .no ∧ e.refutes check_2bdfbe7f95fd_43.conduct = .yes) ∧
    (review check_2bdfbe7f95fd_43 e = .conflict ↔ eligible check_2bdfbe7f95fd_43 e ∧
      e.confirms check_2bdfbe7f95fd_43.conduct = .yes ∧ e.refutes check_2bdfbe7f95fd_43.conduct = .yes) :=
  outcomes check_2bdfbe7f95fd_43 e
example : tests check_2bdfbe7f95fd_43 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《湖北省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019efc586a272fba
原文节选
第四十三条（节选）　专门学校应当依法举办。
应为事项正反记录核对
-/
def check_cfc90dae5a2f_43 : Rule :=
  ⟨"专门学校", .duty, "依法举办"⟩
theorem rule_cfc90dae5a2f_43 (e : Evidence) :
    (review check_cfc90dae5a2f_43 e = present check_cfc90dae5a2f_43.mode ↔ eligible check_cfc90dae5a2f_43 e ∧
      e.confirms check_cfc90dae5a2f_43.conduct = .yes ∧ e.refutes check_cfc90dae5a2f_43.conduct = .no) ∧
    (review check_cfc90dae5a2f_43 e = absent check_cfc90dae5a2f_43.mode ↔ eligible check_cfc90dae5a2f_43 e ∧
      e.confirms check_cfc90dae5a2f_43.conduct = .no ∧ e.refutes check_cfc90dae5a2f_43.conduct = .yes) ∧
    (review check_cfc90dae5a2f_43 e = .conflict ↔ eligible check_cfc90dae5a2f_43 e ∧
      e.confirms check_cfc90dae5a2f_43.conduct = .yes ∧ e.refutes check_cfc90dae5a2f_43.conduct = .yes) :=
  outcomes check_cfc90dae5a2f_43 e
example : tests check_cfc90dae5a2f_43 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

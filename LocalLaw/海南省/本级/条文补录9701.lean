import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《海南国际旅游岛建设发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff603d409e
原文节选
第七条（节选）　经批准的海南国际旅游岛建设发展相关专项规划和旅游区域规划应当由规划组织编制机关及时在本省的主要媒体上公布。
应为事项正反记录核对
-/
def check_9227e2f3ffe9_7 : Rule :=
  ⟨"经批准的海南国际旅游岛建设发展相关专项规划和旅游区域规划", .duty, "由规划组织编制机关及时在本省的主要媒体上公布"⟩
theorem rule_9227e2f3ffe9_7 (e : Evidence) :
    (review check_9227e2f3ffe9_7 e = present check_9227e2f3ffe9_7.mode ↔ eligible check_9227e2f3ffe9_7 e ∧
      e.confirms check_9227e2f3ffe9_7.conduct = .yes ∧ e.refutes check_9227e2f3ffe9_7.conduct = .no) ∧
    (review check_9227e2f3ffe9_7 e = absent check_9227e2f3ffe9_7.mode ↔ eligible check_9227e2f3ffe9_7 e ∧
      e.confirms check_9227e2f3ffe9_7.conduct = .no ∧ e.refutes check_9227e2f3ffe9_7.conduct = .yes) ∧
    (review check_9227e2f3ffe9_7 e = .conflict ↔ eligible check_9227e2f3ffe9_7 e ∧
      e.confirms check_9227e2f3ffe9_7.conduct = .yes ∧ e.refutes check_9227e2f3ffe9_7.conduct = .yes) :=
  outcomes check_9227e2f3ffe9_7 e
example : tests check_9227e2f3ffe9_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南热带雨林国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c46d9a78b6aa6
原文节选
第二十六条（节选）　在海南热带雨林国家公园内开展本条例第二十三条、第二十四条规定的活动，包括因开展第二十三条第一项、第二项、第三项活动而配备必要设施的，应当采取相应措施，避免或者减少对自然生态系统、生态廊道、重要栖息地以及自然和人文景观的不利影响。
应为事项正反记录核对
-/
def check_498efbd5e64d_26 : Rule :=
  ⟨"在海南热带雨林国家公园内开展本条例第二十三条、第二十四条规定的活动，包括因开展第二十三条第一项、第二项、第三项活动而配备必要设施的，", .duty, "采取相应措施，避免或者减少对自然生态系统、生态廊道、重要栖息地以及自然和人文景观的不利影响"⟩
theorem rule_498efbd5e64d_26 (e : Evidence) :
    (review check_498efbd5e64d_26 e = present check_498efbd5e64d_26.mode ↔ eligible check_498efbd5e64d_26 e ∧
      e.confirms check_498efbd5e64d_26.conduct = .yes ∧ e.refutes check_498efbd5e64d_26.conduct = .no) ∧
    (review check_498efbd5e64d_26 e = absent check_498efbd5e64d_26.mode ↔ eligible check_498efbd5e64d_26 e ∧
      e.confirms check_498efbd5e64d_26.conduct = .no ∧ e.refutes check_498efbd5e64d_26.conduct = .yes) ∧
    (review check_498efbd5e64d_26 e = .conflict ↔ eligible check_498efbd5e64d_26 e ∧
      e.confirms check_498efbd5e64d_26.conduct = .yes ∧ e.refutes check_498efbd5e64d_26.conduct = .yes) :=
  outcomes check_498efbd5e64d_26 e
example : tests check_498efbd5e64d_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f3c2f28a192e
原文节选
第十三条（节选）　乡镇人民代表大会会议举行三日前，主席团应当将开会日期和建议会议议程通知代表。
应为事项正反记录核对
-/
def check_3763467d367c_13 : Rule :=
  ⟨"乡镇人民代表大会会议举行三日前，主席团", .duty, "将开会日期和建议会议议程通知代表"⟩
theorem rule_3763467d367c_13 (e : Evidence) :
    (review check_3763467d367c_13 e = present check_3763467d367c_13.mode ↔ eligible check_3763467d367c_13 e ∧
      e.confirms check_3763467d367c_13.conduct = .yes ∧ e.refutes check_3763467d367c_13.conduct = .no) ∧
    (review check_3763467d367c_13 e = absent check_3763467d367c_13.mode ↔ eligible check_3763467d367c_13 e ∧
      e.confirms check_3763467d367c_13.conduct = .no ∧ e.refutes check_3763467d367c_13.conduct = .yes) ∧
    (review check_3763467d367c_13 e = .conflict ↔ eligible check_3763467d367c_13 e ∧
      e.confirms check_3763467d367c_13.conduct = .yes ∧ e.refutes check_3763467d367c_13.conduct = .yes) :=
  outcomes check_3763467d367c_13 e
example : tests check_3763467d367c_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccc1c75f655c7
原文节选
第七条（节选）　监督检查部门必须按规定的程序和检查方法行使检查职责。
应为事项正反记录核对
-/
def check_817c99c75cae_7 : Rule :=
  ⟨"监督检查部门", .duty, "按规定的程序和检查方法行使检查职责"⟩
theorem rule_817c99c75cae_7 (e : Evidence) :
    (review check_817c99c75cae_7 e = present check_817c99c75cae_7.mode ↔ eligible check_817c99c75cae_7 e ∧
      e.confirms check_817c99c75cae_7.conduct = .yes ∧ e.refutes check_817c99c75cae_7.conduct = .no) ∧
    (review check_817c99c75cae_7 e = absent check_817c99c75cae_7.mode ↔ eligible check_817c99c75cae_7 e ∧
      e.confirms check_817c99c75cae_7.conduct = .no ∧ e.refutes check_817c99c75cae_7.conduct = .yes) ∧
    (review check_817c99c75cae_7 e = .conflict ↔ eligible check_817c99c75cae_7 e ∧
      e.confirms check_817c99c75cae_7.conduct = .yes ∧ e.refutes check_817c99c75cae_7.conduct = .yes) :=
  outcomes check_817c99c75cae_7 e
example : tests check_817c99c75cae_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806eaab48a8
原文节选
第四条（节选）　代表建议、批评和意见办理工作所需经费，财政部门和有关单位应当予以保证。
应为事项正反记录核对
-/
def check_a51730f02f87_4 : Rule :=
  ⟨"代表建议、批评和意见办理工作所需经费，财政部门和有关单位", .duty, "予以保证"⟩
theorem rule_a51730f02f87_4 (e : Evidence) :
    (review check_a51730f02f87_4 e = present check_a51730f02f87_4.mode ↔ eligible check_a51730f02f87_4 e ∧
      e.confirms check_a51730f02f87_4.conduct = .yes ∧ e.refutes check_a51730f02f87_4.conduct = .no) ∧
    (review check_a51730f02f87_4 e = absent check_a51730f02f87_4.mode ↔ eligible check_a51730f02f87_4 e ∧
      e.confirms check_a51730f02f87_4.conduct = .no ∧ e.refutes check_a51730f02f87_4.conduct = .yes) ∧
    (review check_a51730f02f87_4 e = .conflict ↔ eligible check_a51730f02f87_4 e ∧
      e.confirms check_a51730f02f87_4.conduct = .yes ∧ e.refutes check_a51730f02f87_4.conduct = .yes) :=
  outcomes check_a51730f02f87_4 e
example : tests check_a51730f02f87_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018411be090d549c
原文节选
第十八条（节选）　提请人事任免案，提请任免的机关应当同时附送人员任免的有关材料。
应为事项正反记录核对
-/
def check_03894ebd38e9_18 : Rule :=
  ⟨"提请人事任免案，提请任免的机关", .duty, "同时附送人员任免的有关材料"⟩
theorem rule_03894ebd38e9_18 (e : Evidence) :
    (review check_03894ebd38e9_18 e = present check_03894ebd38e9_18.mode ↔ eligible check_03894ebd38e9_18 e ∧
      e.confirms check_03894ebd38e9_18.conduct = .yes ∧ e.refutes check_03894ebd38e9_18.conduct = .no) ∧
    (review check_03894ebd38e9_18 e = absent check_03894ebd38e9_18.mode ↔ eligible check_03894ebd38e9_18 e ∧
      e.confirms check_03894ebd38e9_18.conduct = .no ∧ e.refutes check_03894ebd38e9_18.conduct = .yes) ∧
    (review check_03894ebd38e9_18 e = .conflict ↔ eligible check_03894ebd38e9_18 e ∧
      e.confirms check_03894ebd38e9_18.conduct = .yes ∧ e.refutes check_03894ebd38e9_18.conduct = .yes) :=
  outcomes check_03894ebd38e9_18 e
example : tests check_03894ebd38e9_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第八条（节选）　省人民代表大会会议举行前，常务委员会、省人民政府、省高级人民法院、省人民检察院应当通过多种形式，征求代表对有关工作报告的意见。
应为事项正反记录核对
-/
def check_0b5ffb63b6d9_8 : Rule :=
  ⟨"省人民代表大会会议举行前，常务委员会、省人民政府、省高级人民法院、省人民检察院", .duty, "通过多种形式，征求代表对有关工作报告的意见"⟩
theorem rule_0b5ffb63b6d9_8 (e : Evidence) :
    (review check_0b5ffb63b6d9_8 e = present check_0b5ffb63b6d9_8.mode ↔ eligible check_0b5ffb63b6d9_8 e ∧
      e.confirms check_0b5ffb63b6d9_8.conduct = .yes ∧ e.refutes check_0b5ffb63b6d9_8.conduct = .no) ∧
    (review check_0b5ffb63b6d9_8 e = absent check_0b5ffb63b6d9_8.mode ↔ eligible check_0b5ffb63b6d9_8 e ∧
      e.confirms check_0b5ffb63b6d9_8.conduct = .no ∧ e.refutes check_0b5ffb63b6d9_8.conduct = .yes) ∧
    (review check_0b5ffb63b6d9_8 e = .conflict ↔ eligible check_0b5ffb63b6d9_8 e ∧
      e.confirms check_0b5ffb63b6d9_8.conduct = .yes ∧ e.refutes check_0b5ffb63b6d9_8.conduct = .yes) :=
  outcomes check_0b5ffb63b6d9_8 e
example : tests check_0b5ffb63b6d9_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188ad596aad2f9f
原文节选
第七条（节选）　工会、共产主义青年团、妇女联合会、残疾人联合会、红十字会等人民团体和养老服务行业协会、老年人组织、慈善组织、志愿服务组织等社会组织，应当根据职责或者章程参与养老服务工作。
应为事项正反记录核对
-/
def check_0fd56186d8c8_7 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会、残疾人联合会、红十字会等人民团体和养老服务行业协会、老年人组织、慈善组织、志愿服务组织等社会组织，", .duty, "根据职责或者章程参与养老服务工作"⟩
theorem rule_0fd56186d8c8_7 (e : Evidence) :
    (review check_0fd56186d8c8_7 e = present check_0fd56186d8c8_7.mode ↔ eligible check_0fd56186d8c8_7 e ∧
      e.confirms check_0fd56186d8c8_7.conduct = .yes ∧ e.refutes check_0fd56186d8c8_7.conduct = .no) ∧
    (review check_0fd56186d8c8_7 e = absent check_0fd56186d8c8_7.mode ↔ eligible check_0fd56186d8c8_7 e ∧
      e.confirms check_0fd56186d8c8_7.conduct = .no ∧ e.refutes check_0fd56186d8c8_7.conduct = .yes) ∧
    (review check_0fd56186d8c8_7 e = .conflict ↔ eligible check_0fd56186d8c8_7 e ∧
      e.confirms check_0fd56186d8c8_7.conduct = .yes ∧ e.refutes check_0fd56186d8c8_7.conduct = .yes) :=
  outcomes check_0fd56186d8c8_7 e
example : tests check_0fd56186d8c8_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af70fba7086b
原文节选
第二十七条（节选）　通过网络交易农作物种子的，经营者应当依法取得种子生产经营许可证或者依法备案，建立和保存种子生产经营档案，出具纸质发票或者电子发票等购货凭证或者服务单据，保证可追溯。
应为事项正反记录核对
-/
def check_d9e6a14006ed_27 : Rule :=
  ⟨"通过网络交易农作物种子的，经营者", .duty, "依法取得种子生产经营许可证或者依法备案，建立和保存种子生产经营档案，出具纸质发票或者电子发票等购货凭证或者服务单据，保证可追溯"⟩
theorem rule_d9e6a14006ed_27 (e : Evidence) :
    (review check_d9e6a14006ed_27 e = present check_d9e6a14006ed_27.mode ↔ eligible check_d9e6a14006ed_27 e ∧
      e.confirms check_d9e6a14006ed_27.conduct = .yes ∧ e.refutes check_d9e6a14006ed_27.conduct = .no) ∧
    (review check_d9e6a14006ed_27 e = absent check_d9e6a14006ed_27.mode ↔ eligible check_d9e6a14006ed_27 e ∧
      e.confirms check_d9e6a14006ed_27.conduct = .no ∧ e.refutes check_d9e6a14006ed_27.conduct = .yes) ∧
    (review check_d9e6a14006ed_27 e = .conflict ↔ eligible check_d9e6a14006ed_27 e ∧
      e.confirms check_d9e6a14006ed_27.conduct = .yes ∧ e.refutes check_d9e6a14006ed_27.conduct = .yes) :=
  outcomes check_d9e6a14006ed_27 e
example : tests check_d9e6a14006ed_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第六条（节选）　地方立法应当从实际出发，适应海南全面深化改革开放和中国特色自由贸易港建设的要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任，体现地方特色。
应为事项正反记录核对
-/
def check_f96c7ddec92d_6 : Rule :=
  ⟨"地方立法", .duty, "从实际出发，适应海南全面深化改革开放和中国特色自由贸易港建设的要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任，体现地方特色"⟩
theorem rule_f96c7ddec92d_6 (e : Evidence) :
    (review check_f96c7ddec92d_6 e = present check_f96c7ddec92d_6.mode ↔ eligible check_f96c7ddec92d_6 e ∧
      e.confirms check_f96c7ddec92d_6.conduct = .yes ∧ e.refutes check_f96c7ddec92d_6.conduct = .no) ∧
    (review check_f96c7ddec92d_6 e = absent check_f96c7ddec92d_6.mode ↔ eligible check_f96c7ddec92d_6 e ∧
      e.confirms check_f96c7ddec92d_6.conduct = .no ∧ e.refutes check_f96c7ddec92d_6.conduct = .yes) ∧
    (review check_f96c7ddec92d_6 e = .conflict ↔ eligible check_f96c7ddec92d_6 e ∧
      e.confirms check_f96c7ddec92d_6.conduct = .yes ∧ e.refutes check_f96c7ddec92d_6.conduct = .yes) :=
  outcomes check_f96c7ddec92d_6 e
example : tests check_f96c7ddec92d_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第三十六条（节选）　常委会组成人员可以个人或者若干人联合就地方性法规案中有关的重要问题进行调查研究、论证。
可选事项正反记录核对
-/
def check_f96c7ddec92d_36 : Rule :=
  ⟨"常委会组成人员", .choice, "个人或者若干人联合就地方性法规案中有关的重要问题进行调查研究、论证"⟩
theorem rule_f96c7ddec92d_36 (e : Evidence) :
    (review check_f96c7ddec92d_36 e = present check_f96c7ddec92d_36.mode ↔ eligible check_f96c7ddec92d_36 e ∧
      e.confirms check_f96c7ddec92d_36.conduct = .yes ∧ e.refutes check_f96c7ddec92d_36.conduct = .no) ∧
    (review check_f96c7ddec92d_36 e = absent check_f96c7ddec92d_36.mode ↔ eligible check_f96c7ddec92d_36 e ∧
      e.confirms check_f96c7ddec92d_36.conduct = .no ∧ e.refutes check_f96c7ddec92d_36.conduct = .yes) ∧
    (review check_f96c7ddec92d_36 e = .conflict ↔ eligible check_f96c7ddec92d_36 e ∧
      e.confirms check_f96c7ddec92d_36.conduct = .yes ∧ e.refutes check_f96c7ddec92d_36.conduct = .yes) :=
  outcomes check_f96c7ddec92d_36 e
example : tests check_f96c7ddec92d_36 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省华侨捐赠公益事业若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f623cb3674
原文节选
第十三条（节选）　华侨捐赠项目形成的资产，任何单位和个人不得侵占、损毁。
禁止事项正反记录核对
-/
def check_cd9f468901c0_13 : Rule :=
  ⟨"华侨捐赠项目形成的资产，任何单位和个人", .ban, "侵占、损毁"⟩
theorem rule_cd9f468901c0_13 (e : Evidence) :
    (review check_cd9f468901c0_13 e = present check_cd9f468901c0_13.mode ↔ eligible check_cd9f468901c0_13 e ∧
      e.confirms check_cd9f468901c0_13.conduct = .yes ∧ e.refutes check_cd9f468901c0_13.conduct = .no) ∧
    (review check_cd9f468901c0_13 e = absent check_cd9f468901c0_13.mode ↔ eligible check_cd9f468901c0_13 e ∧
      e.confirms check_cd9f468901c0_13.conduct = .no ∧ e.refutes check_cd9f468901c0_13.conduct = .yes) ∧
    (review check_cd9f468901c0_13 e = .conflict ↔ eligible check_cd9f468901c0_13 e ∧
      e.confirms check_cd9f468901c0_13.conduct = .yes ∧ e.refutes check_cd9f468901c0_13.conduct = .yes) :=
  outcomes check_cd9f468901c0_13 e
example : tests check_cd9f468901c0_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文节选
第三十五条（节选）　选举委员会应当采取各种形式，实事求是地向选民介绍代表候选人的情况。
应为事项正反记录核对
-/
def check_0c99e12c1a6d_35 : Rule :=
  ⟨"选举委员会", .duty, "采取各种形式，实事求是地向选民介绍代表候选人的情况"⟩
theorem rule_0c99e12c1a6d_35 (e : Evidence) :
    (review check_0c99e12c1a6d_35 e = present check_0c99e12c1a6d_35.mode ↔ eligible check_0c99e12c1a6d_35 e ∧
      e.confirms check_0c99e12c1a6d_35.conduct = .yes ∧ e.refutes check_0c99e12c1a6d_35.conduct = .no) ∧
    (review check_0c99e12c1a6d_35 e = absent check_0c99e12c1a6d_35.mode ↔ eligible check_0c99e12c1a6d_35 e ∧
      e.confirms check_0c99e12c1a6d_35.conduct = .no ∧ e.refutes check_0c99e12c1a6d_35.conduct = .yes) ∧
    (review check_0c99e12c1a6d_35 e = .conflict ↔ eligible check_0c99e12c1a6d_35 e ∧
      e.confirms check_0c99e12c1a6d_35.conduct = .yes ∧ e.refutes check_0c99e12c1a6d_35.conduct = .yes) :=
  outcomes check_0c99e12c1a6d_35 e
example : tests check_0c99e12c1a6d_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d8020285d9b
原文节选
第四十八条（节选）　如遇票数相等不能确定当选人时，应当就票数相等的候选人再次投票，以得票多的当选。
应为事项正反记录核对
-/
def check_0c99e12c1a6d_48 : Rule :=
  ⟨"如遇票数相等不能确定当选人时，", .duty, "就票数相等的候选人再次投票，以得票多的当选"⟩
theorem rule_0c99e12c1a6d_48 (e : Evidence) :
    (review check_0c99e12c1a6d_48 e = present check_0c99e12c1a6d_48.mode ↔ eligible check_0c99e12c1a6d_48 e ∧
      e.confirms check_0c99e12c1a6d_48.conduct = .yes ∧ e.refutes check_0c99e12c1a6d_48.conduct = .no) ∧
    (review check_0c99e12c1a6d_48 e = absent check_0c99e12c1a6d_48.mode ↔ eligible check_0c99e12c1a6d_48 e ∧
      e.confirms check_0c99e12c1a6d_48.conduct = .no ∧ e.refutes check_0c99e12c1a6d_48.conduct = .yes) ∧
    (review check_0c99e12c1a6d_48 e = .conflict ↔ eligible check_0c99e12c1a6d_48 e ∧
      e.confirms check_0c99e12c1a6d_48.conduct = .yes ∧ e.refutes check_0c99e12c1a6d_48.conduct = .yes) :=
  outcomes check_0c99e12c1a6d_48 e
example : tests check_0c99e12c1a6d_48 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019391e4ffe20eb6
原文节选
第十七条（节选）　县级以上人大常委会应当畅通提出审查要求、审查建议的渠道，优化完善审查要求和审查建议的接收、登记、审查、处理、反馈等工作机制，提高人民群众普遍关注、有重大社会影响的审查建议的办理成效。
应为事项正反记录核对
-/
def check_df5c3177541b_17 : Rule :=
  ⟨"县级以上人大常委会", .duty, "畅通提出审查要求、审查建议的渠道，优化完善审查要求和审查建议的接收、登记、审查、处理、反馈等工作机制，提高人民群众普遍关注、有重大社会影响的审查建议的办理成效"⟩
theorem rule_df5c3177541b_17 (e : Evidence) :
    (review check_df5c3177541b_17 e = present check_df5c3177541b_17.mode ↔ eligible check_df5c3177541b_17 e ∧
      e.confirms check_df5c3177541b_17.conduct = .yes ∧ e.refutes check_df5c3177541b_17.conduct = .no) ∧
    (review check_df5c3177541b_17 e = absent check_df5c3177541b_17.mode ↔ eligible check_df5c3177541b_17 e ∧
      e.confirms check_df5c3177541b_17.conduct = .no ∧ e.refutes check_df5c3177541b_17.conduct = .yes) ∧
    (review check_df5c3177541b_17 e = .conflict ↔ eligible check_df5c3177541b_17 e ∧
      e.confirms check_df5c3177541b_17.conduct = .yes ∧ e.refutes check_df5c3177541b_17.conduct = .yes) :=
  outcomes check_df5c3177541b_17 e
example : tests check_df5c3177541b_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省地方志工作规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d412e4db7
原文节选
第五条（节选）　以县级以上行政区域名称冠名的地方志书、地方综合年鉴，分别由本级人民政府地方志工作机构按照规划组织编纂，其他组织和个人不得编纂出版。
禁止事项正反记录核对
-/
def check_2cb58eb95cb1_5 : Rule :=
  ⟨"以县级以上行政区域名称冠名的地方志书、地方综合年鉴，分别由本级人民政府地方志工作机构按照规划组织编纂，其他组织和个人", .ban, "编纂出版"⟩
theorem rule_2cb58eb95cb1_5 (e : Evidence) :
    (review check_2cb58eb95cb1_5 e = present check_2cb58eb95cb1_5.mode ↔ eligible check_2cb58eb95cb1_5 e ∧
      e.confirms check_2cb58eb95cb1_5.conduct = .yes ∧ e.refutes check_2cb58eb95cb1_5.conduct = .no) ∧
    (review check_2cb58eb95cb1_5 e = absent check_2cb58eb95cb1_5.mode ↔ eligible check_2cb58eb95cb1_5 e ∧
      e.confirms check_2cb58eb95cb1_5.conduct = .no ∧ e.refutes check_2cb58eb95cb1_5.conduct = .yes) ∧
    (review check_2cb58eb95cb1_5 e = .conflict ↔ eligible check_2cb58eb95cb1_5 e ∧
      e.confirms check_2cb58eb95cb1_5.conduct = .yes ∧ e.refutes check_2cb58eb95cb1_5.conduct = .yes) :=
  outcomes check_2cb58eb95cb1_5 e
example : tests check_2cb58eb95cb1_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省城市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613b2ca9571e
原文节选
第三十六条（节选）　企业、事业单位和个体经营者安装污水排放管道需要同城市排水管网对接的，应当事先报经城镇排水与污水处理主管部门批准，办理许可证，按规定位置及技术要求接入管网，并按有关规定交纳污水处理费。
应为事项正反记录核对
-/
def check_814bb514de71_36 : Rule :=
  ⟨"企业、事业单位和个体经营者安装污水排放管道需要同城市排水管网对接的，", .duty, "事先报经城镇排水与污水处理主管部门批准，办理许可证，按规定位置及技术要求接入管网，并按有关规定交纳污水处理费"⟩
theorem rule_814bb514de71_36 (e : Evidence) :
    (review check_814bb514de71_36 e = present check_814bb514de71_36.mode ↔ eligible check_814bb514de71_36 e ∧
      e.confirms check_814bb514de71_36.conduct = .yes ∧ e.refutes check_814bb514de71_36.conduct = .no) ∧
    (review check_814bb514de71_36 e = absent check_814bb514de71_36.mode ↔ eligible check_814bb514de71_36 e ∧
      e.confirms check_814bb514de71_36.conduct = .no ∧ e.refutes check_814bb514de71_36.conduct = .yes) ∧
    (review check_814bb514de71_36 e = .conflict ↔ eligible check_814bb514de71_36 e ∧
      e.confirms check_814bb514de71_36.conduct = .yes ∧ e.refutes check_814bb514de71_36.conduct = .yes) :=
  outcomes check_814bb514de71_36 e
example : tests check_814bb514de71_36 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省城镇从业人员生育保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fdb23c0334d03
原文节选
第九条（节选）　必要时审计部门应当予以配合。
应为事项正反记录核对
-/
def check_fb8c9920aa3f_9 : Rule :=
  ⟨"必要时审计部门", .duty, "予以配合"⟩
theorem rule_fb8c9920aa3f_9 (e : Evidence) :
    (review check_fb8c9920aa3f_9 e = present check_fb8c9920aa3f_9.mode ↔ eligible check_fb8c9920aa3f_9 e ∧
      e.confirms check_fb8c9920aa3f_9.conduct = .yes ∧ e.refutes check_fb8c9920aa3f_9.conduct = .no) ∧
    (review check_fb8c9920aa3f_9 e = absent check_fb8c9920aa3f_9.mode ↔ eligible check_fb8c9920aa3f_9 e ∧
      e.confirms check_fb8c9920aa3f_9.conduct = .no ∧ e.refutes check_fb8c9920aa3f_9.conduct = .yes) ∧
    (review check_fb8c9920aa3f_9 e = .conflict ↔ eligible check_fb8c9920aa3f_9 e ∧
      e.confirms check_fb8c9920aa3f_9.conduct = .yes ∧ e.refutes check_fb8c9920aa3f_9.conduct = .yes) :=
  outcomes check_fb8c9920aa3f_9 e
example : tests check_fb8c9920aa3f_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省城镇从业人员生育保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fdb23c0334d03
原文节选
第十九条（节选）　在本省退休并按月领取基本养老金的退休人员，其所在单位参加生育保险的，可以享受除生育津贴之外的生育保险待遇。
可选事项正反记录核对
-/
def check_fb8c9920aa3f_19 : Rule :=
  ⟨"在本省退休并按月领取基本养老金的退休人员，其所在单位参加生育保险的，", .choice, "享受除生育津贴之外的生育保险待遇"⟩
theorem rule_fb8c9920aa3f_19 (e : Evidence) :
    (review check_fb8c9920aa3f_19 e = present check_fb8c9920aa3f_19.mode ↔ eligible check_fb8c9920aa3f_19 e ∧
      e.confirms check_fb8c9920aa3f_19.conduct = .yes ∧ e.refutes check_fb8c9920aa3f_19.conduct = .no) ∧
    (review check_fb8c9920aa3f_19 e = absent check_fb8c9920aa3f_19.mode ↔ eligible check_fb8c9920aa3f_19 e ∧
      e.confirms check_fb8c9920aa3f_19.conduct = .no ∧ e.refutes check_fb8c9920aa3f_19.conduct = .yes) ∧
    (review check_fb8c9920aa3f_19 e = .conflict ↔ eligible check_fb8c9920aa3f_19 e ∧
      e.confirms check_fb8c9920aa3f_19.conduct = .yes ∧ e.refutes check_fb8c9920aa3f_19.conduct = .yes) :=
  outcomes check_fb8c9920aa3f_19 e
example : tests check_fb8c9920aa3f_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1348f1acd7c96
原文节选
第三十四条（节选）　县级以上人民政府住房和城乡建设、林业主管部门在组织开展园林绿化时，应当根据大气污染防治、物种多样性、植物生长动态、生态系统功能、地理条件等需要，选择适当的绿化树种，减少植物源挥发性有机物排放。
应为事项正反记录核对
-/
def check_2d7c3fc23df0_34 : Rule :=
  ⟨"县级以上人民政府住房和城乡建设、林业主管部门在组织开展园林绿化时，", .duty, "根据大气污染防治、物种多样性、植物生长动态、生态系统功能、地理条件等需要，选择适当的绿化树种，减少植物源挥发性有机物排放"⟩
theorem rule_2d7c3fc23df0_34 (e : Evidence) :
    (review check_2d7c3fc23df0_34 e = present check_2d7c3fc23df0_34.mode ↔ eligible check_2d7c3fc23df0_34 e ∧
      e.confirms check_2d7c3fc23df0_34.conduct = .yes ∧ e.refutes check_2d7c3fc23df0_34.conduct = .no) ∧
    (review check_2d7c3fc23df0_34 e = absent check_2d7c3fc23df0_34.mode ↔ eligible check_2d7c3fc23df0_34 e ∧
      e.confirms check_2d7c3fc23df0_34.conduct = .no ∧ e.refutes check_2d7c3fc23df0_34.conduct = .yes) ∧
    (review check_2d7c3fc23df0_34 e = .conflict ↔ eligible check_2d7c3fc23df0_34 e ∧
      e.confirms check_2d7c3fc23df0_34.conduct = .yes ∧ e.refutes check_2d7c3fc23df0_34.conduct = .yes) :=
  outcomes check_2d7c3fc23df0_34 e
example : tests check_2d7c3fc23df0_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd05fd3e07
原文节选
第十条（节选）　报告机关在人大常委会举行会议的20日前，应当将专项工作报告送交有关专门委员会或者人大常委会有关工作机构征求意见。
应为事项正反记录核对
-/
def check_2bb9efee1002_10 : Rule :=
  ⟨"报告机关在人大常委会举行会议的20日前，", .duty, "将专项工作报告送交有关专门委员会或者人大常委会有关工作机构征求意见"⟩
theorem rule_2bb9efee1002_10 (e : Evidence) :
    (review check_2bb9efee1002_10 e = present check_2bb9efee1002_10.mode ↔ eligible check_2bb9efee1002_10 e ∧
      e.confirms check_2bb9efee1002_10.conduct = .yes ∧ e.refutes check_2bb9efee1002_10.conduct = .no) ∧
    (review check_2bb9efee1002_10 e = absent check_2bb9efee1002_10.mode ↔ eligible check_2bb9efee1002_10 e ∧
      e.confirms check_2bb9efee1002_10.conduct = .no ∧ e.refutes check_2bb9efee1002_10.conduct = .yes) ∧
    (review check_2bb9efee1002_10 e = .conflict ↔ eligible check_2bb9efee1002_10 e ∧
      e.confirms check_2bb9efee1002_10.conduct = .yes ∧ e.refutes check_2bb9efee1002_10.conduct = .yes) :=
  outcomes check_2bb9efee1002_10 e
example : tests check_2bb9efee1002_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd05fd3e07
原文节选
第二十五条（节选）　人大常委会可以委托本级人大有关专门委员会或者人大常委会有关工作机构组织跟踪检查。
可选事项正反记录核对
-/
def check_2bb9efee1002_25 : Rule :=
  ⟨"人大常委会", .choice, "委托本级人大有关专门委员会或者人大常委会有关工作机构组织跟踪检查"⟩
theorem rule_2bb9efee1002_25 (e : Evidence) :
    (review check_2bb9efee1002_25 e = present check_2bb9efee1002_25.mode ↔ eligible check_2bb9efee1002_25 e ∧
      e.confirms check_2bb9efee1002_25.conduct = .yes ∧ e.refutes check_2bb9efee1002_25.conduct = .no) ∧
    (review check_2bb9efee1002_25 e = absent check_2bb9efee1002_25.mode ↔ eligible check_2bb9efee1002_25 e ∧
      e.confirms check_2bb9efee1002_25.conduct = .no ∧ e.refutes check_2bb9efee1002_25.conduct = .yes) ∧
    (review check_2bb9efee1002_25 e = .conflict ↔ eligible check_2bb9efee1002_25 e ∧
      e.confirms check_2bb9efee1002_25.conduct = .yes ∧ e.refutes check_2bb9efee1002_25.conduct = .yes) :=
  outcomes check_2bb9efee1002_25 e
example : tests check_2bb9efee1002_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd05fd3e07
原文节选
第三十条（节选）　专门委员会或者人大常委会有关工作机构在收到报送备案审查的规范性文件或者书面审查建议后，应当进行登记，并进行审查。
应为事项正反记录核对
-/
def check_2bb9efee1002_30 : Rule :=
  ⟨"专门委员会或者人大常委会有关工作机构在收到报送备案审查的规范性文件或者书面审查建议后，", .duty, "进行登记，并进行审查"⟩
theorem rule_2bb9efee1002_30 (e : Evidence) :
    (review check_2bb9efee1002_30 e = present check_2bb9efee1002_30.mode ↔ eligible check_2bb9efee1002_30 e ∧
      e.confirms check_2bb9efee1002_30.conduct = .yes ∧ e.refutes check_2bb9efee1002_30.conduct = .no) ∧
    (review check_2bb9efee1002_30 e = absent check_2bb9efee1002_30.mode ↔ eligible check_2bb9efee1002_30 e ∧
      e.confirms check_2bb9efee1002_30.conduct = .no ∧ e.refutes check_2bb9efee1002_30.conduct = .yes) ∧
    (review check_2bb9efee1002_30 e = .conflict ↔ eligible check_2bb9efee1002_30 e ∧
      e.confirms check_2bb9efee1002_30.conduct = .yes ∧ e.refutes check_2bb9efee1002_30.conduct = .yes) :=
  outcomes check_2bb9efee1002_30 e
example : tests check_2bb9efee1002_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd05fd3e07
原文节选
第四十三条（节选）　人大常委全会议审议撤职案时，被提出撤职的人员所在机关的负责人或者其他有关人员应当到会听取审议意见，回答询问。
应为事项正反记录核对
-/
def check_2bb9efee1002_43 : Rule :=
  ⟨"人大常委全会议审议撤职案时，被提出撤职的人员所在机关的负责人或者其他有关人员", .duty, "到会听取审议意见，回答询问"⟩
theorem rule_2bb9efee1002_43 (e : Evidence) :
    (review check_2bb9efee1002_43 e = present check_2bb9efee1002_43.mode ↔ eligible check_2bb9efee1002_43 e ∧
      e.confirms check_2bb9efee1002_43.conduct = .yes ∧ e.refutes check_2bb9efee1002_43.conduct = .no) ∧
    (review check_2bb9efee1002_43 e = absent check_2bb9efee1002_43.mode ↔ eligible check_2bb9efee1002_43 e ∧
      e.confirms check_2bb9efee1002_43.conduct = .no ∧ e.refutes check_2bb9efee1002_43.conduct = .yes) ∧
    (review check_2bb9efee1002_43 e = .conflict ↔ eligible check_2bb9efee1002_43 e ∧
      e.confirms check_2bb9efee1002_43.conduct = .yes ∧ e.refutes check_2bb9efee1002_43.conduct = .yes) :=
  outcomes check_2bb9efee1002_43 e
example : tests check_2bb9efee1002_43 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819bdff260019be8b748454259
原文节选
第二十三条（节选）　对纳入财政补助的公共就业服务机构，财政部门应当根据其享受财政补助编制内的实有人数和所承担的免费公共就业服务工作量，给予一定的补助。
应为事项正反记录核对
-/
def check_b63f335a2243_23 : Rule :=
  ⟨"对纳入财政补助的公共就业服务机构，财政部门", .duty, "根据其享受财政补助编制内的实有人数和所承担的免费公共就业服务工作量，给予一定的补助"⟩
theorem rule_b63f335a2243_23 (e : Evidence) :
    (review check_b63f335a2243_23 e = present check_b63f335a2243_23.mode ↔ eligible check_b63f335a2243_23 e ∧
      e.confirms check_b63f335a2243_23.conduct = .yes ∧ e.refutes check_b63f335a2243_23.conduct = .no) ∧
    (review check_b63f335a2243_23 e = absent check_b63f335a2243_23.mode ↔ eligible check_b63f335a2243_23 e ∧
      e.confirms check_b63f335a2243_23.conduct = .no ∧ e.refutes check_b63f335a2243_23.conduct = .yes) ∧
    (review check_b63f335a2243_23 e = .conflict ↔ eligible check_b63f335a2243_23 e ∧
      e.confirms check_b63f335a2243_23.conduct = .yes ∧ e.refutes check_b63f335a2243_23.conduct = .yes) :=
  outcomes check_b63f335a2243_23 e
example : tests check_b63f335a2243_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685863d821dab
原文节选
第三十八条（节选）　劳动行政部门或者其他有关部门对侵犯职工或者工会合法权益的行为不依法处理或者有其他行政不作为行为的，职工和工会有权向其主管部门或者上级机关反映，要求处理。
权利行使正反记录核对
-/
def check_b30070b3e33a_38 : Rule :=
  ⟨"劳动行政部门或者其他有关部门对侵犯职工或者工会合法权益的行为不依法处理或者有其他行政不作为行为的，职工和工会", .right, "向其主管部门或者上级机关反映，要求处理"⟩
theorem rule_b30070b3e33a_38 (e : Evidence) :
    (review check_b30070b3e33a_38 e = present check_b30070b3e33a_38.mode ↔ eligible check_b30070b3e33a_38 e ∧
      e.confirms check_b30070b3e33a_38.conduct = .yes ∧ e.refutes check_b30070b3e33a_38.conduct = .no) ∧
    (review check_b30070b3e33a_38 e = absent check_b30070b3e33a_38.mode ↔ eligible check_b30070b3e33a_38 e ∧
      e.confirms check_b30070b3e33a_38.conduct = .no ∧ e.refutes check_b30070b3e33a_38.conduct = .yes) ∧
    (review check_b30070b3e33a_38 e = .conflict ↔ eligible check_b30070b3e33a_38 e ∧
      e.confirms check_b30070b3e33a_38.conduct = .yes ∧ e.refutes check_b30070b3e33a_38.conduct = .yes) :=
  outcomes check_b30070b3e33a_38 e
example : tests check_b30070b3e33a_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .rightExercised, .pending, .rightUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdae514d74e52
原文节选
第十一条（节选）　村民代表会议不得将村民会议的授权转授给其他组织。
禁止事项正反记录核对
-/
def check_c0a2890281fb_11 : Rule :=
  ⟨"村民代表会议", .ban, "将村民会议的授权转授给其他组织"⟩
theorem rule_c0a2890281fb_11 (e : Evidence) :
    (review check_c0a2890281fb_11 e = present check_c0a2890281fb_11.mode ↔ eligible check_c0a2890281fb_11 e ∧
      e.confirms check_c0a2890281fb_11.conduct = .yes ∧ e.refutes check_c0a2890281fb_11.conduct = .no) ∧
    (review check_c0a2890281fb_11 e = absent check_c0a2890281fb_11.mode ↔ eligible check_c0a2890281fb_11 e ∧
      e.confirms check_c0a2890281fb_11.conduct = .no ∧ e.refutes check_c0a2890281fb_11.conduct = .yes) ∧
    (review check_c0a2890281fb_11 e = .conflict ↔ eligible check_c0a2890281fb_11 e ∧
      e.confirms check_c0a2890281fb_11.conduct = .yes ∧ e.refutes check_c0a2890281fb_11.conduct = .yes) :=
  outcomes check_c0a2890281fb_11 e
example : tests check_c0a2890281fb_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841de4fa56039f
原文节选
第十八条（节选）　用人单位应当为妇女哺乳提供必要的条件。
应为事项正反记录核对
-/
def check_f3c812443516_18 : Rule :=
  ⟨"用人单位", .duty, "为妇女哺乳提供必要的条件"⟩
theorem rule_f3c812443516_18 (e : Evidence) :
    (review check_f3c812443516_18 e = present check_f3c812443516_18.mode ↔ eligible check_f3c812443516_18 e ∧
      e.confirms check_f3c812443516_18.conduct = .yes ∧ e.refutes check_f3c812443516_18.conduct = .no) ∧
    (review check_f3c812443516_18 e = absent check_f3c812443516_18.mode ↔ eligible check_f3c812443516_18 e ∧
      e.confirms check_f3c812443516_18.conduct = .no ∧ e.refutes check_f3c812443516_18.conduct = .yes) ∧
    (review check_f3c812443516_18 e = .conflict ↔ eligible check_f3c812443516_18 e ∧
      e.confirms check_f3c812443516_18.conduct = .yes ∧ e.refutes check_f3c812443516_18.conduct = .yes) :=
  outcomes check_f3c812443516_18 e
example : tests check_f3c812443516_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国海域使用管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d1eca909757e
原文节选
第二十五条（节选）　海域使用权期限届满，海域使用权人需要继续使用海域的，应当至迟于期限届满二个月前向原批准用海或者出让方案的人民政府自然资源和规划主管部门提交续期申请。
应为事项正反记录核对
-/
def check_8cd26a304bbc_25 : Rule :=
  ⟨"海域使用权期限届满，海域使用权人需要继续使用海域的，", .duty, "至迟于期限届满二个月前向原批准用海或者出让方案的人民政府自然资源和规划主管部门提交续期申请"⟩
theorem rule_8cd26a304bbc_25 (e : Evidence) :
    (review check_8cd26a304bbc_25 e = present check_8cd26a304bbc_25.mode ↔ eligible check_8cd26a304bbc_25 e ∧
      e.confirms check_8cd26a304bbc_25.conduct = .yes ∧ e.refutes check_8cd26a304bbc_25.conduct = .no) ∧
    (review check_8cd26a304bbc_25 e = absent check_8cd26a304bbc_25.mode ↔ eligible check_8cd26a304bbc_25 e ∧
      e.confirms check_8cd26a304bbc_25.conduct = .no ∧ e.refutes check_8cd26a304bbc_25.conduct = .yes) ∧
    (review check_8cd26a304bbc_25 e = .conflict ↔ eligible check_8cd26a304bbc_25 e ∧
      e.confirms check_8cd26a304bbc_25.conduct = .yes ∧ e.refutes check_8cd26a304bbc_25.conduct = .yes) :=
  outcomes check_8cd26a304bbc_25 e
example : tests check_8cd26a304bbc_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807224748e7
原文节选
第二十三条（节选）　从事渔业捕捞的单位和个人，应当向所在地的市、县、自治县人民政府渔业行政主管部门申领捕捞许可证。
应为事项正反记录核对
-/
def check_0e1f08581592_23 : Rule :=
  ⟨"从事渔业捕捞的单位和个人，", .duty, "向所在地的市、县、自治县人民政府渔业行政主管部门申领捕捞许可证"⟩
theorem rule_0e1f08581592_23 (e : Evidence) :
    (review check_0e1f08581592_23 e = present check_0e1f08581592_23.mode ↔ eligible check_0e1f08581592_23 e ∧
      e.confirms check_0e1f08581592_23.conduct = .yes ∧ e.refutes check_0e1f08581592_23.conduct = .no) ∧
    (review check_0e1f08581592_23 e = absent check_0e1f08581592_23.mode ↔ eligible check_0e1f08581592_23 e ∧
      e.confirms check_0e1f08581592_23.conduct = .no ∧ e.refutes check_0e1f08581592_23.conduct = .yes) ∧
    (review check_0e1f08581592_23 e = .conflict ↔ eligible check_0e1f08581592_23 e ∧
      e.confirms check_0e1f08581592_23.conduct = .yes ∧ e.refutes check_0e1f08581592_23.conduct = .yes) :=
  outcomes check_0e1f08581592_23 e
example : tests check_0e1f08581592_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807224748e7
原文节选
第二十七条（节选）　从事渔业捕捞的单位和个人，应当严格遵守国家和本省禁渔区、禁渔期的规定。
应为事项正反记录核对
-/
def check_0e1f08581592_27 : Rule :=
  ⟨"从事渔业捕捞的单位和个人，", .duty, "严格遵守国家和本省禁渔区、禁渔期的规定"⟩
theorem rule_0e1f08581592_27 (e : Evidence) :
    (review check_0e1f08581592_27 e = present check_0e1f08581592_27.mode ↔ eligible check_0e1f08581592_27 e ∧
      e.confirms check_0e1f08581592_27.conduct = .yes ∧ e.refutes check_0e1f08581592_27.conduct = .no) ∧
    (review check_0e1f08581592_27 e = absent check_0e1f08581592_27.mode ↔ eligible check_0e1f08581592_27 e ∧
      e.confirms check_0e1f08581592_27.conduct = .no ∧ e.refutes check_0e1f08581592_27.conduct = .yes) ∧
    (review check_0e1f08581592_27 e = .conflict ↔ eligible check_0e1f08581592_27 e ∧
      e.confirms check_0e1f08581592_27.conduct = .yes ∧ e.refutes check_0e1f08581592_27.conduct = .yes) :=
  outcomes check_0e1f08581592_27 e
example : tests check_0e1f08581592_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffbc6740f7
原文节选
第十六条（节选）　对回乡从事农业生产的中、高等职业学校毕业生和取得技术资格证书的农民，有关部门和单位可以在贷款、项目承包、提供技术、兴办企业等方面给予扶持。
可选事项正反记录核对
-/
def check_467d15cffff0_16 : Rule :=
  ⟨"对回乡从事农业生产的中、高等职业学校毕业生和取得技术资格证书的农民，有关部门和单位", .choice, "在贷款、项目承包、提供技术、兴办企业等方面给予扶持"⟩
theorem rule_467d15cffff0_16 (e : Evidence) :
    (review check_467d15cffff0_16 e = present check_467d15cffff0_16.mode ↔ eligible check_467d15cffff0_16 e ∧
      e.confirms check_467d15cffff0_16.conduct = .yes ∧ e.refutes check_467d15cffff0_16.conduct = .no) ∧
    (review check_467d15cffff0_16 e = absent check_467d15cffff0_16.mode ↔ eligible check_467d15cffff0_16 e ∧
      e.confirms check_467d15cffff0_16.conduct = .no ∧ e.refutes check_467d15cffff0_16.conduct = .yes) ∧
    (review check_467d15cffff0_16 e = .conflict ↔ eligible check_467d15cffff0_16 e ∧
      e.confirms check_467d15cffff0_16.conduct = .yes ∧ e.refutes check_467d15cffff0_16.conduct = .yes) :=
  outcomes check_467d15cffff0_16 e
example : tests check_467d15cffff0_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ffbc6740f7
原文节选
第二十七条（节选）　职业教育机构的专业课教师、实习指导教师可以评聘教师专业技术职务和其他技术职称。
可选事项正反记录核对
-/
def check_467d15cffff0_27 : Rule :=
  ⟨"职业教育机构的专业课教师、实习指导教师", .choice, "评聘教师专业技术职务和其他技术职称"⟩
theorem rule_467d15cffff0_27 (e : Evidence) :
    (review check_467d15cffff0_27 e = present check_467d15cffff0_27.mode ↔ eligible check_467d15cffff0_27 e ∧
      e.confirms check_467d15cffff0_27.conduct = .yes ∧ e.refutes check_467d15cffff0_27.conduct = .no) ∧
    (review check_467d15cffff0_27 e = absent check_467d15cffff0_27.mode ↔ eligible check_467d15cffff0_27 e ∧
      e.confirms check_467d15cffff0_27.conduct = .no ∧ e.refutes check_467d15cffff0_27.conduct = .yes) ∧
    (review check_467d15cffff0_27 e = .conflict ↔ eligible check_467d15cffff0_27 e ∧
      e.confirms check_467d15cffff0_27.conduct = .yes ∧ e.refutes check_467d15cffff0_27.conduct = .yes) :=
  outcomes check_467d15cffff0_27 e
example : tests check_467d15cffff0_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288b963e4238
原文节选
第五十一条（节选）　审计机关作出的审计决定具有法定执行效力，被审计单位应当执行，并按审计决定规定的执行期限和审计机关的要求，报送审计决定的执行情况。
应为事项正反记录核对
-/
def check_c1ad6430e66b_51 : Rule :=
  ⟨"审计机关作出的审计决定具有法定执行效力，被审计单位", .duty, "执行，并按审计决定规定的执行期限和审计机关的要求，报送审计决定的执行情况"⟩
theorem rule_c1ad6430e66b_51 (e : Evidence) :
    (review check_c1ad6430e66b_51 e = present check_c1ad6430e66b_51.mode ↔ eligible check_c1ad6430e66b_51 e ∧
      e.confirms check_c1ad6430e66b_51.conduct = .yes ∧ e.refutes check_c1ad6430e66b_51.conduct = .no) ∧
    (review check_c1ad6430e66b_51 e = absent check_c1ad6430e66b_51.mode ↔ eligible check_c1ad6430e66b_51 e ∧
      e.confirms check_c1ad6430e66b_51.conduct = .no ∧ e.refutes check_c1ad6430e66b_51.conduct = .yes) ∧
    (review check_c1ad6430e66b_51 e = .conflict ↔ eligible check_c1ad6430e66b_51 e ∧
      e.confirms check_c1ad6430e66b_51.conduct = .yes ∧ e.refutes check_c1ad6430e66b_51.conduct = .yes) :=
  outcomes check_c1ad6430e66b_51 e
example : tests check_c1ad6430e66b_51 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756987c28c3ab2
原文节选
第五十四条（节选）　省精神文明建设指导委员会可以根据本条例组织制定实施办法。
可选事项正反记录核对
-/
def check_d75aef215379_54 : Rule :=
  ⟨"省精神文明建设指导委员会", .choice, "根据本条例组织制定实施办法"⟩
theorem rule_d75aef215379_54 (e : Evidence) :
    (review check_d75aef215379_54 e = present check_d75aef215379_54.mode ↔ eligible check_d75aef215379_54 e ∧
      e.confirms check_d75aef215379_54.conduct = .yes ∧ e.refutes check_d75aef215379_54.conduct = .no) ∧
    (review check_d75aef215379_54 e = absent check_d75aef215379_54.mode ↔ eligible check_d75aef215379_54 e ∧
      e.confirms check_d75aef215379_54.conduct = .no ∧ e.refutes check_d75aef215379_54.conduct = .yes) ∧
    (review check_d75aef215379_54 e = .conflict ↔ eligible check_d75aef215379_54 e ∧
      e.confirms check_d75aef215379_54.conduct = .yes ∧ e.refutes check_d75aef215379_54.conduct = .yes) :=
  outcomes check_d75aef215379_54 e
example : tests check_d75aef215379_54 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省旅游景区管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f424633435
原文节选
第三十一条（节选）　实行政府定价、政府指导价管理的旅游景区门票及景区内游览场所、交通工具等价格，在定价或者调价听证程序启动前十五日，价格主管部门应当以书面形式征求同级旅游主管部门的意见。
应为事项正反记录核对
-/
def check_1b2cdf90fd3b_31 : Rule :=
  ⟨"实行政府定价、政府指导价管理的旅游景区门票及景区内游览场所、交通工具等价格，在定价或者调价听证程序启动前十五日，价格主管部门", .duty, "以书面形式征求同级旅游主管部门的意见"⟩
theorem rule_1b2cdf90fd3b_31 (e : Evidence) :
    (review check_1b2cdf90fd3b_31 e = present check_1b2cdf90fd3b_31.mode ↔ eligible check_1b2cdf90fd3b_31 e ∧
      e.confirms check_1b2cdf90fd3b_31.conduct = .yes ∧ e.refutes check_1b2cdf90fd3b_31.conduct = .no) ∧
    (review check_1b2cdf90fd3b_31 e = absent check_1b2cdf90fd3b_31.mode ↔ eligible check_1b2cdf90fd3b_31 e ∧
      e.confirms check_1b2cdf90fd3b_31.conduct = .no ∧ e.refutes check_1b2cdf90fd3b_31.conduct = .yes) ∧
    (review check_1b2cdf90fd3b_31 e = .conflict ↔ eligible check_1b2cdf90fd3b_31 e ∧
      e.confirms check_1b2cdf90fd3b_31.conduct = .yes ∧ e.refutes check_1b2cdf90fd3b_31.conduct = .yes) :=
  outcomes check_1b2cdf90fd3b_31 e
example : tests check_1b2cdf90fd3b_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省校外托管机构管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01912bb26f410144
原文节选
第八条（节选）　校外托管机构从供餐单位订餐的，应当选择取得食品经营许可、能承担食品安全责任、社会信誉良好的供餐单位。
应为事项正反记录核对
-/
def check_07ca87ca45ce_8 : Rule :=
  ⟨"校外托管机构从供餐单位订餐的，", .duty, "选择取得食品经营许可、能承担食品安全责任、社会信誉良好的供餐单位"⟩
theorem rule_07ca87ca45ce_8 (e : Evidence) :
    (review check_07ca87ca45ce_8 e = present check_07ca87ca45ce_8.mode ↔ eligible check_07ca87ca45ce_8 e ∧
      e.confirms check_07ca87ca45ce_8.conduct = .yes ∧ e.refutes check_07ca87ca45ce_8.conduct = .no) ∧
    (review check_07ca87ca45ce_8 e = absent check_07ca87ca45ce_8.mode ↔ eligible check_07ca87ca45ce_8 e ∧
      e.confirms check_07ca87ca45ce_8.conduct = .no ∧ e.refutes check_07ca87ca45ce_8.conduct = .yes) ∧
    (review check_07ca87ca45ce_8 e = .conflict ↔ eligible check_07ca87ca45ce_8 e ∧
      e.confirms check_07ca87ca45ce_8.conduct = .yes ∧ e.refutes check_07ca87ca45ce_8.conduct = .yes) :=
  outcomes check_07ca87ca45ce_8 e
example : tests check_07ca87ca45ce_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省档案管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c4f9c086f352b
原文节选
第二十一条（节选）　具有监督指导档案工作、依法查处档案违法案件职能的省级部门可以委托省档案部门监督指导档案工作、依法查处档案违法案件。
可选事项正反记录核对
-/
def check_68bc4ca3ed03_21 : Rule :=
  ⟨"具有监督指导档案工作、依法查处档案违法案件职能的省级部门", .choice, "委托省档案部门监督指导档案工作、依法查处档案违法案件"⟩
theorem rule_68bc4ca3ed03_21 (e : Evidence) :
    (review check_68bc4ca3ed03_21 e = present check_68bc4ca3ed03_21.mode ↔ eligible check_68bc4ca3ed03_21 e ∧
      e.confirms check_68bc4ca3ed03_21.conduct = .yes ∧ e.refutes check_68bc4ca3ed03_21.conduct = .no) ∧
    (review check_68bc4ca3ed03_21 e = absent check_68bc4ca3ed03_21.mode ↔ eligible check_68bc4ca3ed03_21 e ∧
      e.confirms check_68bc4ca3ed03_21.conduct = .no ∧ e.refutes check_68bc4ca3ed03_21.conduct = .yes) ∧
    (review check_68bc4ca3ed03_21 e = .conflict ↔ eligible check_68bc4ca3ed03_21 e ∧
      e.confirms check_68bc4ca3ed03_21.conduct = .yes ∧ e.refutes check_68bc4ca3ed03_21.conduct = .yes) :=
  outcomes check_68bc4ca3ed03_21 e
example : tests check_68bc4ca3ed03_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee30802dff
原文节选
第四条（节选）　海上搜救是公益性事业，各相关部门、单位和人员应当支持和配合海上搜救工作。
应为事项正反记录核对
-/
def check_40a5c8f5e54a_4 : Rule :=
  ⟨"海上搜救是公益性事业，各相关部门、单位和人员", .duty, "支持和配合海上搜救工作"⟩
theorem rule_40a5c8f5e54a_4 (e : Evidence) :
    (review check_40a5c8f5e54a_4 e = present check_40a5c8f5e54a_4.mode ↔ eligible check_40a5c8f5e54a_4 e ∧
      e.confirms check_40a5c8f5e54a_4.conduct = .yes ∧ e.refutes check_40a5c8f5e54a_4.conduct = .no) ∧
    (review check_40a5c8f5e54a_4 e = absent check_40a5c8f5e54a_4.mode ↔ eligible check_40a5c8f5e54a_4 e ∧
      e.confirms check_40a5c8f5e54a_4.conduct = .no ∧ e.refutes check_40a5c8f5e54a_4.conduct = .yes) ∧
    (review check_40a5c8f5e54a_4 e = .conflict ↔ eligible check_40a5c8f5e54a_4 e ∧
      e.confirms check_40a5c8f5e54a_4.conduct = .yes ∧ e.refutes check_40a5c8f5e54a_4.conduct = .yes) :=
  outcomes check_40a5c8f5e54a_4 e
example : tests check_40a5c8f5e54a_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee30802dff
原文节选
第二十六条（节选）　海上搜救信息的发布应当及时、客观、准确。
应为事项正反记录核对
-/
def check_40a5c8f5e54a_26 : Rule :=
  ⟨"海上搜救信息的发布", .duty, "及时、客观、准确"⟩
theorem rule_40a5c8f5e54a_26 (e : Evidence) :
    (review check_40a5c8f5e54a_26 e = present check_40a5c8f5e54a_26.mode ↔ eligible check_40a5c8f5e54a_26 e ∧
      e.confirms check_40a5c8f5e54a_26.conduct = .yes ∧ e.refutes check_40a5c8f5e54a_26.conduct = .no) ∧
    (review check_40a5c8f5e54a_26 e = absent check_40a5c8f5e54a_26.mode ↔ eligible check_40a5c8f5e54a_26 e ∧
      e.confirms check_40a5c8f5e54a_26.conduct = .no ∧ e.refutes check_40a5c8f5e54a_26.conduct = .yes) ∧
    (review check_40a5c8f5e54a_26 e = .conflict ↔ eligible check_40a5c8f5e54a_26 e ∧
      e.confirms check_40a5c8f5e54a_26.conduct = .yes ∧ e.refutes check_40a5c8f5e54a_26.conduct = .yes) :=
  outcomes check_40a5c8f5e54a_26 e
example : tests check_40a5c8f5e54a_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省涉企行政检查条例（试行）》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a15a1b8c2bf4
原文节选
第八条（节选）　实施行政检查的主体应当具备法定资格。
应为事项正反记录核对
-/
def check_ea681ae97780_8 : Rule :=
  ⟨"实施行政检查的主体", .duty, "具备法定资格"⟩
theorem rule_ea681ae97780_8 (e : Evidence) :
    (review check_ea681ae97780_8 e = present check_ea681ae97780_8.mode ↔ eligible check_ea681ae97780_8 e ∧
      e.confirms check_ea681ae97780_8.conduct = .yes ∧ e.refutes check_ea681ae97780_8.conduct = .no) ∧
    (review check_ea681ae97780_8 e = absent check_ea681ae97780_8.mode ↔ eligible check_ea681ae97780_8 e ∧
      e.confirms check_ea681ae97780_8.conduct = .no ∧ e.refutes check_ea681ae97780_8.conduct = .yes) ∧
    (review check_ea681ae97780_8 e = .conflict ↔ eligible check_ea681ae97780_8 e ∧
      e.confirms check_ea681ae97780_8.conduct = .yes ∧ e.refutes check_ea681ae97780_8.conduct = .yes) :=
  outcomes check_ea681ae97780_8 e
example : tests check_ea681ae97780_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省涉企行政检查条例（试行）》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a15a1b8c2bf4
原文节选
第十二条（节选）　检查频次明显超过合理频次的，行政执法监督机关应当及时跟踪监督。
应为事项正反记录核对
-/
def check_ea681ae97780_12 : Rule :=
  ⟨"检查频次明显超过合理频次的，行政执法监督机关", .duty, "及时跟踪监督"⟩
theorem rule_ea681ae97780_12 (e : Evidence) :
    (review check_ea681ae97780_12 e = present check_ea681ae97780_12.mode ↔ eligible check_ea681ae97780_12 e ∧
      e.confirms check_ea681ae97780_12.conduct = .yes ∧ e.refutes check_ea681ae97780_12.conduct = .no) ∧
    (review check_ea681ae97780_12 e = absent check_ea681ae97780_12.mode ↔ eligible check_ea681ae97780_12 e ∧
      e.confirms check_ea681ae97780_12.conduct = .no ∧ e.refutes check_ea681ae97780_12.conduct = .yes) ∧
    (review check_ea681ae97780_12 e = .conflict ↔ eligible check_ea681ae97780_12 e ∧
      e.confirms check_ea681ae97780_12.conduct = .yes ∧ e.refutes check_ea681ae97780_12.conduct = .yes) :=
  outcomes check_ea681ae97780_12 e
example : tests check_ea681ae97780_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90b364017ee8
原文节选
第十五条（节选）　省和市、县、自治县人民政府应当分别对省级重要湿地、一般湿地利用活动进行分类指导。
应为事项正反记录核对
-/
def check_5ff4e28f3b90_15 : Rule :=
  ⟨"省和市、县、自治县人民政府", .duty, "分别对省级重要湿地、一般湿地利用活动进行分类指导"⟩
theorem rule_5ff4e28f3b90_15 (e : Evidence) :
    (review check_5ff4e28f3b90_15 e = present check_5ff4e28f3b90_15.mode ↔ eligible check_5ff4e28f3b90_15 e ∧
      e.confirms check_5ff4e28f3b90_15.conduct = .yes ∧ e.refutes check_5ff4e28f3b90_15.conduct = .no) ∧
    (review check_5ff4e28f3b90_15 e = absent check_5ff4e28f3b90_15.mode ↔ eligible check_5ff4e28f3b90_15 e ∧
      e.confirms check_5ff4e28f3b90_15.conduct = .no ∧ e.refutes check_5ff4e28f3b90_15.conduct = .yes) ∧
    (review check_5ff4e28f3b90_15 e = .conflict ↔ eligible check_5ff4e28f3b90_15 e ∧
      e.confirms check_5ff4e28f3b90_15.conduct = .yes ∧ e.refutes check_5ff4e28f3b90_15.conduct = .yes) :=
  outcomes check_5ff4e28f3b90_15 e
example : tests check_5ff4e28f3b90_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c2ca952329
原文节选
第三十八条（节选）　卫生质量下降已不符合爱国卫生表彰或奖励标准的，授予机关可以取消其表彰或奖励。
可选事项正反记录核对
-/
def check_1e8dbf9f5a46_38 : Rule :=
  ⟨"卫生质量下降已不符合爱国卫生表彰或奖励标准的，授予机关", .choice, "取消其表彰或奖励"⟩
theorem rule_1e8dbf9f5a46_38 (e : Evidence) :
    (review check_1e8dbf9f5a46_38 e = present check_1e8dbf9f5a46_38.mode ↔ eligible check_1e8dbf9f5a46_38 e ∧
      e.confirms check_1e8dbf9f5a46_38.conduct = .yes ∧ e.refutes check_1e8dbf9f5a46_38.conduct = .no) ∧
    (review check_1e8dbf9f5a46_38 e = absent check_1e8dbf9f5a46_38.mode ↔ eligible check_1e8dbf9f5a46_38 e ∧
      e.confirms check_1e8dbf9f5a46_38.conduct = .no ∧ e.refutes check_1e8dbf9f5a46_38.conduct = .yes) ∧
    (review check_1e8dbf9f5a46_38 e = .conflict ↔ eligible check_1e8dbf9f5a46_38 e ∧
      e.confirms check_1e8dbf9f5a46_38.conduct = .yes ∧ e.refutes check_1e8dbf9f5a46_38.conduct = .yes) :=
  outcomes check_1e8dbf9f5a46_38 e
example : tests check_1e8dbf9f5a46_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省生态保护补偿条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768950b6240a8f
原文节选
第二十一条（节选）　受偿的单位和个人应当依法或者按照约定履行相应的生态保护责任，落实保护措施，确保生态环境质量保持稳定或者逐步提高。
应为事项正反记录核对
-/
def check_edc8d98f497f_21 : Rule :=
  ⟨"受偿的单位和个人", .duty, "依法或者按照约定履行相应的生态保护责任，落实保护措施，确保生态环境质量保持稳定或者逐步提高"⟩
theorem rule_edc8d98f497f_21 (e : Evidence) :
    (review check_edc8d98f497f_21 e = present check_edc8d98f497f_21.mode ↔ eligible check_edc8d98f497f_21 e ∧
      e.confirms check_edc8d98f497f_21.conduct = .yes ∧ e.refutes check_edc8d98f497f_21.conduct = .no) ∧
    (review check_edc8d98f497f_21 e = absent check_edc8d98f497f_21.mode ↔ eligible check_edc8d98f497f_21 e ∧
      e.confirms check_edc8d98f497f_21.conduct = .no ∧ e.refutes check_edc8d98f497f_21.conduct = .yes) ∧
    (review check_edc8d98f497f_21 e = .conflict ↔ eligible check_edc8d98f497f_21 e ∧
      e.confirms check_edc8d98f497f_21.conduct = .yes ∧ e.refutes check_edc8d98f497f_21.conduct = .yes) :=
  outcomes check_edc8d98f497f_21 e
example : tests check_edc8d98f497f_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017673bd55e40747
原文节选
第十三条（节选）　规划和设计车站、机场、港口、公路、铁路、城市道路、桥梁、隧道、城市轨道交通以及旅游度假、文化、体育、教育等建设项目，有关单位或者部门应当统筹考虑电信设施、广播电视传输网络设施的建设需求，事先征求省电信管理机构等相关行政部门以及相关业务经营者的意见，根据城乡规划和国家通信工程建设强制性标准，协商预留电信管道等事宜。
应为事项正反记录核对
-/
def check_9cae984094d0_13 : Rule :=
  ⟨"规划和设计车站、机场、港口、公路、铁路、城市道路、桥梁、隧道、城市轨道交通以及旅游度假、文化、体育、教育等建设项目，有关单位或者部门", .duty, "统筹考虑电信设施、广播电视传输网络设施的建设需求，事先征求省电信管理机构等相关行政部门以及相关业务经营者的意见，根据城乡规划和国家通信工程建设强制性标准，协商预留电信管道等事宜"⟩
theorem rule_9cae984094d0_13 (e : Evidence) :
    (review check_9cae984094d0_13 e = present check_9cae984094d0_13.mode ↔ eligible check_9cae984094d0_13 e ∧
      e.confirms check_9cae984094d0_13.conduct = .yes ∧ e.refutes check_9cae984094d0_13.conduct = .no) ∧
    (review check_9cae984094d0_13 e = absent check_9cae984094d0_13.mode ↔ eligible check_9cae984094d0_13 e ∧
      e.confirms check_9cae984094d0_13.conduct = .no ∧ e.refutes check_9cae984094d0_13.conduct = .yes) ∧
    (review check_9cae984094d0_13 e = .conflict ↔ eligible check_9cae984094d0_13 e ∧
      e.confirms check_9cae984094d0_13.conduct = .yes ∧ e.refutes check_9cae984094d0_13.conduct = .yes) :=
  outcomes check_9cae984094d0_13 e
example : tests check_9cae984094d0_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省电力建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a15328b294c8b
原文节选
第八条（节选）　国家、省级重点项目建设需要迁移、改造电力设施时，电力设施所有人应当积极配合。
应为事项正反记录核对
-/
def check_b939f600d908_8 : Rule :=
  ⟨"国家、省级重点项目建设需要迁移、改造电力设施时，电力设施所有人", .duty, "积极配合"⟩
theorem rule_b939f600d908_8 (e : Evidence) :
    (review check_b939f600d908_8 e = present check_b939f600d908_8.mode ↔ eligible check_b939f600d908_8 e ∧
      e.confirms check_b939f600d908_8.conduct = .yes ∧ e.refutes check_b939f600d908_8.conduct = .no) ∧
    (review check_b939f600d908_8 e = absent check_b939f600d908_8.mode ↔ eligible check_b939f600d908_8 e ∧
      e.confirms check_b939f600d908_8.conduct = .no ∧ e.refutes check_b939f600d908_8.conduct = .yes) ∧
    (review check_b939f600d908_8 e = .conflict ↔ eligible check_b939f600d908_8 e ∧
      e.confirms check_b939f600d908_8.conduct = .yes ∧ e.refutes check_b939f600d908_8.conduct = .yes) :=
  outcomes check_b939f600d908_8 e
example : tests check_b939f600d908_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省电力建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a15328b294c8b
原文节选
第十二条（节选）　供配电设施的建设应当按照经批准的电力相关规划、国土空间详细规划以及国家和本省相关技术规范，与建设项目同步设计、同步施工、同步投入使用。
应为事项正反记录核对
-/
def check_b939f600d908_12 : Rule :=
  ⟨"供配电设施的建设", .duty, "按照经批准的电力相关规划、国土空间详细规划以及国家和本省相关技术规范，与建设项目同步设计、同步施工、同步投入使用"⟩
theorem rule_b939f600d908_12 (e : Evidence) :
    (review check_b939f600d908_12 e = present check_b939f600d908_12.mode ↔ eligible check_b939f600d908_12 e ∧
      e.confirms check_b939f600d908_12.conduct = .yes ∧ e.refutes check_b939f600d908_12.conduct = .no) ∧
    (review check_b939f600d908_12 e = absent check_b939f600d908_12.mode ↔ eligible check_b939f600d908_12 e ∧
      e.confirms check_b939f600d908_12.conduct = .no ∧ e.refutes check_b939f600d908_12.conduct = .yes) ∧
    (review check_b939f600d908_12 e = .conflict ↔ eligible check_b939f600d908_12 e ∧
      e.confirms check_b939f600d908_12.conduct = .yes ∧ e.refutes check_b939f600d908_12.conduct = .yes) :=
  outcomes check_b939f600d908_12 e
example : tests check_b939f600d908_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccc1716115782
原文节选
第三十六条（节选）　探矿权人申请其勘查区块范围内采矿权的，自然资源主管部门应当予以审批登记，出让采矿权。
应为事项正反记录核对
-/
def check_06c0be1e6aae_36 : Rule :=
  ⟨"探矿权人申请其勘查区块范围内采矿权的，自然资源主管部门", .duty, "予以审批登记，出让采矿权"⟩
theorem rule_06c0be1e6aae_36 (e : Evidence) :
    (review check_06c0be1e6aae_36 e = present check_06c0be1e6aae_36.mode ↔ eligible check_06c0be1e6aae_36 e ∧
      e.confirms check_06c0be1e6aae_36.conduct = .yes ∧ e.refutes check_06c0be1e6aae_36.conduct = .no) ∧
    (review check_06c0be1e6aae_36 e = absent check_06c0be1e6aae_36.mode ↔ eligible check_06c0be1e6aae_36 e ∧
      e.confirms check_06c0be1e6aae_36.conduct = .no ∧ e.refutes check_06c0be1e6aae_36.conduct = .yes) ∧
    (review check_06c0be1e6aae_36 e = .conflict ↔ eligible check_06c0be1e6aae_36 e ∧
      e.confirms check_06c0be1e6aae_36.conduct = .yes ∧ e.refutes check_06c0be1e6aae_36.conduct = .yes) :=
  outcomes check_06c0be1e6aae_36 e
example : tests check_06c0be1e6aae_36 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省综合行政执法条例（试行）》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c90a16f742f43
原文节选
第八条（节选）　省和市、县、自治县人民政府应当对综合行政执法事项指导目录和清单的实施情况定期组织评估，并根据执法依据的变动以及评估结果、部门职责调整等情况，按照编制程序对目录和清单进行动态调整。
应为事项正反记录核对
-/
def check_bd65ed9b2f8e_8 : Rule :=
  ⟨"省和市、县、自治县人民政府", .duty, "对综合行政执法事项指导目录和清单的实施情况定期组织评估，并根据执法依据的变动以及评估结果、部门职责调整等情况，按照编制程序对目录和清单进行动态调整"⟩
theorem rule_bd65ed9b2f8e_8 (e : Evidence) :
    (review check_bd65ed9b2f8e_8 e = present check_bd65ed9b2f8e_8.mode ↔ eligible check_bd65ed9b2f8e_8 e ∧
      e.confirms check_bd65ed9b2f8e_8.conduct = .yes ∧ e.refutes check_bd65ed9b2f8e_8.conduct = .no) ∧
    (review check_bd65ed9b2f8e_8 e = absent check_bd65ed9b2f8e_8.mode ↔ eligible check_bd65ed9b2f8e_8 e ∧
      e.confirms check_bd65ed9b2f8e_8.conduct = .no ∧ e.refutes check_bd65ed9b2f8e_8.conduct = .yes) ∧
    (review check_bd65ed9b2f8e_8 e = .conflict ↔ eligible check_bd65ed9b2f8e_8 e ∧
      e.confirms check_bd65ed9b2f8e_8.conduct = .yes ∧ e.refutes check_bd65ed9b2f8e_8.conduct = .yes) :=
  outcomes check_bd65ed9b2f8e_8 e
example : tests check_bd65ed9b2f8e_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省综合行政执法条例（试行）》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c90a16f742f43
原文节选
第九条（节选）　省联席会议办公室应当会同有关部门，统一执法办案程序和文书格式，统一执法制式服装、标志以及车辆和办公场所等标识，推进综合行政执法规范化建设。
应为事项正反记录核对
-/
def check_bd65ed9b2f8e_9 : Rule :=
  ⟨"省联席会议办公室", .duty, "会同有关部门，统一执法办案程序和文书格式，统一执法制式服装、标志以及车辆和办公场所等标识，推进综合行政执法规范化建设"⟩
theorem rule_bd65ed9b2f8e_9 (e : Evidence) :
    (review check_bd65ed9b2f8e_9 e = present check_bd65ed9b2f8e_9.mode ↔ eligible check_bd65ed9b2f8e_9 e ∧
      e.confirms check_bd65ed9b2f8e_9.conduct = .yes ∧ e.refutes check_bd65ed9b2f8e_9.conduct = .no) ∧
    (review check_bd65ed9b2f8e_9 e = absent check_bd65ed9b2f8e_9.mode ↔ eligible check_bd65ed9b2f8e_9 e ∧
      e.confirms check_bd65ed9b2f8e_9.conduct = .no ∧ e.refutes check_bd65ed9b2f8e_9.conduct = .yes) ∧
    (review check_bd65ed9b2f8e_9 e = .conflict ↔ eligible check_bd65ed9b2f8e_9 e ∧
      e.confirms check_bd65ed9b2f8e_9.conduct = .yes ∧ e.refutes check_bd65ed9b2f8e_9.conduct = .yes) :=
  outcomes check_bd65ed9b2f8e_9 e
example : tests check_bd65ed9b2f8e_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840e18fcf2044c
原文节选
第三条（节选）　绿色建筑发展应当突出本省热带岛屿特色，遵循因地制宜、统筹规划，政府引导、市场推动，标准引领、科技创新的原则。
应为事项正反记录核对
-/
def check_6f95e019e52d_3 : Rule :=
  ⟨"绿色建筑发展", .duty, "突出本省热带岛屿特色，遵循因地制宜、统筹规划，政府引导、市场推动，标准引领、科技创新的原则"⟩
theorem rule_6f95e019e52d_3 (e : Evidence) :
    (review check_6f95e019e52d_3 e = present check_6f95e019e52d_3.mode ↔ eligible check_6f95e019e52d_3 e ∧
      e.confirms check_6f95e019e52d_3.conduct = .yes ∧ e.refutes check_6f95e019e52d_3.conduct = .no) ∧
    (review check_6f95e019e52d_3 e = absent check_6f95e019e52d_3.mode ↔ eligible check_6f95e019e52d_3 e ∧
      e.confirms check_6f95e019e52d_3.conduct = .no ∧ e.refutes check_6f95e019e52d_3.conduct = .yes) ∧
    (review check_6f95e019e52d_3 e = .conflict ↔ eligible check_6f95e019e52d_3 e ∧
      e.confirms check_6f95e019e52d_3.conduct = .yes ∧ e.refutes check_6f95e019e52d_3.conduct = .yes) :=
  outcomes check_6f95e019e52d_3 e
example : tests check_6f95e019e52d_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840e18fcf2044c
原文节选
第十条（节选）　国有土地出让或者划拨时，县级以上人民政府自然资源和规划主管部门应当就绿色建筑等级、装配式或者其他新型建造方式、可再生能源利用、碳排放强度等相关指标和要求，向同级住房和城乡建设主管部门征求意见，并将其纳入国有建设用地出让方案和出让公告。
应为事项正反记录核对
-/
def check_6f95e019e52d_10 : Rule :=
  ⟨"国有土地出让或者划拨时，县级以上人民政府自然资源和规划主管部门", .duty, "就绿色建筑等级、装配式或者其他新型建造方式、可再生能源利用、碳排放强度等相关指标和要求，向同级住房和城乡建设主管部门征求意见，并将其纳入国有建设用地出让方案和出让公告"⟩
theorem rule_6f95e019e52d_10 (e : Evidence) :
    (review check_6f95e019e52d_10 e = present check_6f95e019e52d_10.mode ↔ eligible check_6f95e019e52d_10 e ∧
      e.confirms check_6f95e019e52d_10.conduct = .yes ∧ e.refutes check_6f95e019e52d_10.conduct = .no) ∧
    (review check_6f95e019e52d_10 e = absent check_6f95e019e52d_10.mode ↔ eligible check_6f95e019e52d_10 e ∧
      e.confirms check_6f95e019e52d_10.conduct = .no ∧ e.refutes check_6f95e019e52d_10.conduct = .yes) ∧
    (review check_6f95e019e52d_10 e = .conflict ↔ eligible check_6f95e019e52d_10 e ∧
      e.confirms check_6f95e019e52d_10.conduct = .yes ∧ e.refutes check_6f95e019e52d_10.conduct = .yes) :=
  outcomes check_6f95e019e52d_10 e
example : tests check_6f95e019e52d_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba49c0f5648f
原文节选
第二十三条（节选）　公共设施及服务行业应当在保证服务功能的前提下，选用能源利用效率高、能耗低的产品或者服务方式、服务项目，并加强对耗能设备使用和维修的管理。
应为事项正反记录核对
-/
def check_2eb23fab9946_23 : Rule :=
  ⟨"公共设施及服务行业", .duty, "在保证服务功能的前提下，选用能源利用效率高、能耗低的产品或者服务方式、服务项目，并加强对耗能设备使用和维修的管理"⟩
theorem rule_2eb23fab9946_23 (e : Evidence) :
    (review check_2eb23fab9946_23 e = present check_2eb23fab9946_23.mode ↔ eligible check_2eb23fab9946_23 e ∧
      e.confirms check_2eb23fab9946_23.conduct = .yes ∧ e.refutes check_2eb23fab9946_23.conduct = .no) ∧
    (review check_2eb23fab9946_23 e = absent check_2eb23fab9946_23.mode ↔ eligible check_2eb23fab9946_23 e ∧
      e.confirms check_2eb23fab9946_23.conduct = .no ∧ e.refutes check_2eb23fab9946_23.conduct = .yes) ∧
    (review check_2eb23fab9946_23 e = .conflict ↔ eligible check_2eb23fab9946_23 e ∧
      e.confirms check_2eb23fab9946_23.conduct = .yes ∧ e.refutes check_2eb23fab9946_23.conduct = .yes) :=
  outcomes check_2eb23fab9946_23 e
example : tests check_2eb23fab9946_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e613fe46e5731
原文节选
第五条（节选）　从事计量器具制造、修理的单位和个人，应当具有与所制造、修理的计量器具相适应的设施、人员和检定仪器设备。
应为事项正反记录核对
-/
def check_80853f44d315_5 : Rule :=
  ⟨"从事计量器具制造、修理的单位和个人，", .duty, "具有与所制造、修理的计量器具相适应的设施、人员和检定仪器设备"⟩
theorem rule_80853f44d315_5 (e : Evidence) :
    (review check_80853f44d315_5 e = present check_80853f44d315_5.mode ↔ eligible check_80853f44d315_5 e ∧
      e.confirms check_80853f44d315_5.conduct = .yes ∧ e.refutes check_80853f44d315_5.conduct = .no) ∧
    (review check_80853f44d315_5 e = absent check_80853f44d315_5.mode ↔ eligible check_80853f44d315_5 e ∧
      e.confirms check_80853f44d315_5.conduct = .no ∧ e.refutes check_80853f44d315_5.conduct = .yes) ∧
    (review check_80853f44d315_5 e = .conflict ↔ eligible check_80853f44d315_5 e ∧
      e.confirms check_80853f44d315_5.conduct = .yes ∧ e.refutes check_80853f44d315_5.conduct = .yes) :=
  outcomes check_80853f44d315_5 e
example : tests check_80853f44d315_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128592ed01890
原文节选
第三条（节选）　省和市、县、自治县人民政府及其所属部门应当采取有效措施，在规划、建设、用地、财政、交通等方面给予必要的政策优惠，支持邮政企业提供邮政普遍服务，推进邮政物流服务农业、农村、农民的网络建设，扶持快递园区建设。
应为事项正反记录核对
-/
def check_54f7ec134c97_3 : Rule :=
  ⟨"省和市、县、自治县人民政府及其所属部门", .duty, "采取有效措施，在规划、建设、用地、财政、交通等方面给予必要的政策优惠，支持邮政企业提供邮政普遍服务，推进邮政物流服务农业、农村、农民的网络建设，扶持快递园区建设"⟩
theorem rule_54f7ec134c97_3 (e : Evidence) :
    (review check_54f7ec134c97_3 e = present check_54f7ec134c97_3.mode ↔ eligible check_54f7ec134c97_3 e ∧
      e.confirms check_54f7ec134c97_3.conduct = .yes ∧ e.refutes check_54f7ec134c97_3.conduct = .no) ∧
    (review check_54f7ec134c97_3 e = absent check_54f7ec134c97_3.mode ↔ eligible check_54f7ec134c97_3 e ∧
      e.confirms check_54f7ec134c97_3.conduct = .no ∧ e.refutes check_54f7ec134c97_3.conduct = .yes) ∧
    (review check_54f7ec134c97_3 e = .conflict ↔ eligible check_54f7ec134c97_3 e ∧
      e.confirms check_54f7ec134c97_3.conduct = .yes ∧ e.refutes check_54f7ec134c97_3.conduct = .yes) :=
  outcomes check_54f7ec134c97_3 e
example : tests check_54f7ec134c97_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南省铁路安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e1010497d3b40
原文节选
第三条（节选）　铁路安全管理应当以人为本，坚持人民至上、生命至上，坚持安全第一、预防为主、综合治理的方针，实行政府统筹、企业负责、社会参与、行业监管和属地保障相结合的工作机制。
应为事项正反记录核对
-/
def check_bdadb3aadfc6_3 : Rule :=
  ⟨"铁路安全管理", .duty, "以人为本，坚持人民至上、生命至上，坚持安全第一、预防为主、综合治理的方针，实行政府统筹、企业负责、社会参与、行业监管和属地保障相结合的工作机制"⟩
theorem rule_bdadb3aadfc6_3 (e : Evidence) :
    (review check_bdadb3aadfc6_3 e = present check_bdadb3aadfc6_3.mode ↔ eligible check_bdadb3aadfc6_3 e ∧
      e.confirms check_bdadb3aadfc6_3.conduct = .yes ∧ e.refutes check_bdadb3aadfc6_3.conduct = .no) ∧
    (review check_bdadb3aadfc6_3 e = absent check_bdadb3aadfc6_3.mode ↔ eligible check_bdadb3aadfc6_3 e ∧
      e.confirms check_bdadb3aadfc6_3.conduct = .no ∧ e.refutes check_bdadb3aadfc6_3.conduct = .yes) ∧
    (review check_bdadb3aadfc6_3 e = .conflict ↔ eligible check_bdadb3aadfc6_3 e ∧
      e.confirms check_bdadb3aadfc6_3.conduct = .yes ∧ e.refutes check_bdadb3aadfc6_3.conduct = .yes) :=
  outcomes check_bdadb3aadfc6_3 e
example : tests check_bdadb3aadfc6_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《海南自由贸易港国际船舶条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6114a69c2c7c
原文节选
第四条（节选）　海南海事管理机构、国际船舶登记机构和省人民政府交通运输等主管部门应当通过全省统一的政务信息资源共享开放基础设施，实现互联互通和信息共享，加强执法协同。
应为事项正反记录核对
-/
def check_b4a055744cc3_4 : Rule :=
  ⟨"海南海事管理机构、国际船舶登记机构和省人民政府交通运输等主管部门", .duty, "通过全省统一的政务信息资源共享开放基础设施，实现互联互通和信息共享，加强执法协同"⟩
theorem rule_b4a055744cc3_4 (e : Evidence) :
    (review check_b4a055744cc3_4 e = present check_b4a055744cc3_4.mode ↔ eligible check_b4a055744cc3_4 e ∧
      e.confirms check_b4a055744cc3_4.conduct = .yes ∧ e.refutes check_b4a055744cc3_4.conduct = .no) ∧
    (review check_b4a055744cc3_4 e = absent check_b4a055744cc3_4.mode ↔ eligible check_b4a055744cc3_4 e ∧
      e.confirms check_b4a055744cc3_4.conduct = .no ∧ e.refutes check_b4a055744cc3_4.conduct = .yes) ∧
    (review check_b4a055744cc3_4 e = .conflict ↔ eligible check_b4a055744cc3_4 e ∧
      e.confirms check_b4a055744cc3_4.conduct = .yes ∧ e.refutes check_b4a055744cc3_4.conduct = .yes) :=
  outcomes check_b4a055744cc3_4 e
example : tests check_b4a055744cc3_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《宁波市专利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e8d192cc5
原文节选
第二十一条（节选）　设立从事专利代理、专利技术贸易、专利资产评估、专利信息检索、专利咨询等业务的专利服务机构，应当符合国家有关规定。
应为事项正反记录核对
-/
def check_459260f1d5f9_21 : Rule :=
  ⟨"设立从事专利代理、专利技术贸易、专利资产评估、专利信息检索、专利咨询等业务的专利服务机构，", .duty, "符合国家有关规定"⟩
theorem rule_459260f1d5f9_21 (e : Evidence) :
    (review check_459260f1d5f9_21 e = present check_459260f1d5f9_21.mode ↔ eligible check_459260f1d5f9_21 e ∧
      e.confirms check_459260f1d5f9_21.conduct = .yes ∧ e.refutes check_459260f1d5f9_21.conduct = .no) ∧
    (review check_459260f1d5f9_21 e = absent check_459260f1d5f9_21.mode ↔ eligible check_459260f1d5f9_21 e ∧
      e.confirms check_459260f1d5f9_21.conduct = .no ∧ e.refutes check_459260f1d5f9_21.conduct = .yes) ∧
    (review check_459260f1d5f9_21 e = .conflict ↔ eligible check_459260f1d5f9_21 e ∧
      e.confirms check_459260f1d5f9_21.conduct = .yes ∧ e.refutes check_459260f1d5f9_21.conduct = .yes) :=
  outcomes check_459260f1d5f9_21 e
example : tests check_459260f1d5f9_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fa0182dc2
原文节选
第二十三条（节选）　代表联名提出的建议、批评和意见，承办单位应当同时将办理结果分别答复其他附议代表。
应为事项正反记录核对
-/
def check_254a9fbecb2d_23 : Rule :=
  ⟨"代表联名提出的建议、批评和意见，承办单位", .duty, "同时将办理结果分别答复其他附议代表"⟩
theorem rule_254a9fbecb2d_23 (e : Evidence) :
    (review check_254a9fbecb2d_23 e = present check_254a9fbecb2d_23.mode ↔ eligible check_254a9fbecb2d_23 e ∧
      e.confirms check_254a9fbecb2d_23.conduct = .yes ∧ e.refutes check_254a9fbecb2d_23.conduct = .no) ∧
    (review check_254a9fbecb2d_23 e = absent check_254a9fbecb2d_23.mode ↔ eligible check_254a9fbecb2d_23 e ∧
      e.confirms check_254a9fbecb2d_23.conduct = .no ∧ e.refutes check_254a9fbecb2d_23.conduct = .yes) ∧
    (review check_254a9fbecb2d_23 e = .conflict ↔ eligible check_254a9fbecb2d_23 e ∧
      e.confirms check_254a9fbecb2d_23.conduct = .yes ∧ e.refutes check_254a9fbecb2d_23.conduct = .yes) :=
  outcomes check_254a9fbecb2d_23 e
example : tests check_254a9fbecb2d_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市企业技术秘密保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187e59d7ad64f79
原文节选
第十九条（节选）　本市行政区域内高等学校、科研机构等其他相关主体可以参照本条例开展技术秘密保护活动。
可选事项正反记录核对
-/
def check_5bdcca577067_19 : Rule :=
  ⟨"本市行政区域内高等学校、科研机构等其他相关主体", .choice, "参照本条例开展技术秘密保护活动"⟩
theorem rule_5bdcca577067_19 (e : Evidence) :
    (review check_5bdcca577067_19 e = present check_5bdcca577067_19.mode ↔ eligible check_5bdcca577067_19 e ∧
      e.confirms check_5bdcca577067_19.conduct = .yes ∧ e.refutes check_5bdcca577067_19.conduct = .no) ∧
    (review check_5bdcca577067_19 e = absent check_5bdcca577067_19.mode ↔ eligible check_5bdcca577067_19 e ∧
      e.confirms check_5bdcca577067_19.conduct = .no ∧ e.refutes check_5bdcca577067_19.conduct = .yes) ∧
    (review check_5bdcca577067_19 e = .conflict ↔ eligible check_5bdcca577067_19 e ∧
      e.confirms check_5bdcca577067_19.conduct = .yes ∧ e.refutes check_5bdcca577067_19.conduct = .yes) :=
  outcomes check_5bdcca577067_19 e
example : tests check_5bdcca577067_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第二十九条（节选）　业主委员会成员应当由热心公益事业、责任心强、具有一定组织能力的自然人业主或者单位业主授权的自然人代表担任。
应为事项正反记录核对
-/
def check_b4d71d310d83_29 : Rule :=
  ⟨"业主委员会成员", .duty, "由热心公益事业、责任心强、具有一定组织能力的自然人业主或者单位业主授权的自然人代表担任"⟩
theorem rule_b4d71d310d83_29 (e : Evidence) :
    (review check_b4d71d310d83_29 e = present check_b4d71d310d83_29.mode ↔ eligible check_b4d71d310d83_29 e ∧
      e.confirms check_b4d71d310d83_29.conduct = .yes ∧ e.refutes check_b4d71d310d83_29.conduct = .no) ∧
    (review check_b4d71d310d83_29 e = absent check_b4d71d310d83_29.mode ↔ eligible check_b4d71d310d83_29 e ∧
      e.confirms check_b4d71d310d83_29.conduct = .no ∧ e.refutes check_b4d71d310d83_29.conduct = .yes) ∧
    (review check_b4d71d310d83_29 e = .conflict ↔ eligible check_b4d71d310d83_29 e ∧
      e.confirms check_b4d71d310d83_29.conduct = .yes ∧ e.refutes check_b4d71d310d83_29.conduct = .yes) :=
  outcomes check_b4d71d310d83_29 e
example : tests check_b4d71d310d83_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第五十三条（节选）　业主应当按照物业服务合同的约定，按时足额交纳物业服务费、物业共用部位和共用设施设备水电分摊费、专用车位管理费等物业服务相关费用。
应为事项正反记录核对
-/
def check_b4d71d310d83_53 : Rule :=
  ⟨"业主", .duty, "按照物业服务合同的约定，按时足额交纳物业服务费、物业共用部位和共用设施设备水电分摊费、专用车位管理费等物业服务相关费用"⟩
theorem rule_b4d71d310d83_53 (e : Evidence) :
    (review check_b4d71d310d83_53 e = present check_b4d71d310d83_53.mode ↔ eligible check_b4d71d310d83_53 e ∧
      e.confirms check_b4d71d310d83_53.conduct = .yes ∧ e.refutes check_b4d71d310d83_53.conduct = .no) ∧
    (review check_b4d71d310d83_53 e = absent check_b4d71d310d83_53.mode ↔ eligible check_b4d71d310d83_53 e ∧
      e.confirms check_b4d71d310d83_53.conduct = .no ∧ e.refutes check_b4d71d310d83_53.conduct = .yes) ∧
    (review check_b4d71d310d83_53 e = .conflict ↔ eligible check_b4d71d310d83_53 e ∧
      e.confirms check_b4d71d310d83_53.conduct = .yes ∧ e.refutes check_b4d71d310d83_53.conduct = .yes) :=
  outcomes check_b4d71d310d83_53 e
example : tests check_b4d71d310d83_53 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市停车场规划建设和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cdccd2b3e
原文节选
第二十二条（节选）　按照规划要求建成的各类停车场，任何单位和个人不得擅自改变使用性质、缩小使用范围或者变公共停车位为专用停车位。
禁止事项正反记录核对
-/
def check_26dac7a75827_22 : Rule :=
  ⟨"按照规划要求建成的各类停车场，任何单位和个人", .ban, "擅自改变使用性质、缩小使用范围或者变公共停车位为专用停车位"⟩
theorem rule_26dac7a75827_22 (e : Evidence) :
    (review check_26dac7a75827_22 e = present check_26dac7a75827_22.mode ↔ eligible check_26dac7a75827_22 e ∧
      e.confirms check_26dac7a75827_22.conduct = .yes ∧ e.refutes check_26dac7a75827_22.conduct = .no) ∧
    (review check_26dac7a75827_22 e = absent check_26dac7a75827_22.mode ↔ eligible check_26dac7a75827_22 e ∧
      e.confirms check_26dac7a75827_22.conduct = .no ∧ e.refutes check_26dac7a75827_22.conduct = .yes) ∧
    (review check_26dac7a75827_22 e = .conflict ↔ eligible check_26dac7a75827_22 e ∧
      e.confirms check_26dac7a75827_22.conduct = .yes ∧ e.refutes check_26dac7a75827_22.conduct = .yes) :=
  outcomes check_26dac7a75827_22 e
example : tests check_26dac7a75827_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bacc92a22
原文节选
第八条（节选）　公共汽车客运规划确定的公共汽车场站设施用地和空间，任何单位和个人不得侵占或者擅自改变其使用性质。
禁止事项正反记录核对
-/
def check_0c395085d9ab_8 : Rule :=
  ⟨"公共汽车客运规划确定的公共汽车场站设施用地和空间，任何单位和个人", .ban, "侵占或者擅自改变其使用性质"⟩
theorem rule_0c395085d9ab_8 (e : Evidence) :
    (review check_0c395085d9ab_8 e = present check_0c395085d9ab_8.mode ↔ eligible check_0c395085d9ab_8 e ∧
      e.confirms check_0c395085d9ab_8.conduct = .yes ∧ e.refutes check_0c395085d9ab_8.conduct = .no) ∧
    (review check_0c395085d9ab_8 e = absent check_0c395085d9ab_8.mode ↔ eligible check_0c395085d9ab_8 e ∧
      e.confirms check_0c395085d9ab_8.conduct = .no ∧ e.refutes check_0c395085d9ab_8.conduct = .yes) ∧
    (review check_0c395085d9ab_8 e = .conflict ↔ eligible check_0c395085d9ab_8 e ∧
      e.confirms check_0c395085d9ab_8.conduct = .yes ∧ e.refutes check_0c395085d9ab_8.conduct = .yes) :=
  outcomes check_0c395085d9ab_8 e
example : tests check_0c395085d9ab_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文节选
第五十一条（节选）　地方性法规被修改的，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_ff1c158752a9_51 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的地方性法规文本"⟩
theorem rule_ff1c158752a9_51 (e : Evidence) :
    (review check_ff1c158752a9_51 e = present check_ff1c158752a9_51.mode ↔ eligible check_ff1c158752a9_51 e ∧
      e.confirms check_ff1c158752a9_51.conduct = .yes ∧ e.refutes check_ff1c158752a9_51.conduct = .no) ∧
    (review check_ff1c158752a9_51 e = absent check_ff1c158752a9_51.mode ↔ eligible check_ff1c158752a9_51 e ∧
      e.confirms check_ff1c158752a9_51.conduct = .no ∧ e.refutes check_ff1c158752a9_51.conduct = .yes) ∧
    (review check_ff1c158752a9_51 e = .conflict ↔ eligible check_ff1c158752a9_51 e ∧
      e.confirms check_ff1c158752a9_51.conduct = .yes ∧ e.refutes check_ff1c158752a9_51.conduct = .yes) :=
  outcomes check_ff1c158752a9_51 e
example : tests check_ff1c158752a9_51 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文节选
第三十八条（节选）　以划拨方式提供国有土地使用权的，建设单位在按照规定获得项目批准或者核准前，应当依法向自然资源和规划主管部门申请核发用地预审与选址意见书。
应为事项正反记录核对
-/
def check_b3a1bd18e58b_38 : Rule :=
  ⟨"以划拨方式提供国有土地使用权的，建设单位在按照规定获得项目批准或者核准前，", .duty, "依法向自然资源和规划主管部门申请核发用地预审与选址意见书"⟩
theorem rule_b3a1bd18e58b_38 (e : Evidence) :
    (review check_b3a1bd18e58b_38 e = present check_b3a1bd18e58b_38.mode ↔ eligible check_b3a1bd18e58b_38 e ∧
      e.confirms check_b3a1bd18e58b_38.conduct = .yes ∧ e.refutes check_b3a1bd18e58b_38.conduct = .no) ∧
    (review check_b3a1bd18e58b_38 e = absent check_b3a1bd18e58b_38.mode ↔ eligible check_b3a1bd18e58b_38 e ∧
      e.confirms check_b3a1bd18e58b_38.conduct = .no ∧ e.refutes check_b3a1bd18e58b_38.conduct = .yes) ∧
    (review check_b3a1bd18e58b_38 e = .conflict ↔ eligible check_b3a1bd18e58b_38 e ∧
      e.confirms check_b3a1bd18e58b_38.conduct = .yes ∧ e.refutes check_b3a1bd18e58b_38.conduct = .yes) :=
  outcomes check_b3a1bd18e58b_38 e
example : tests check_b3a1bd18e58b_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a
原文节选
第二十条（节选）　住房和城乡建设行政主管部门应当建立房屋使用安全信息化管理制度，会同相关行政管理部门建立房屋使用安全信息通报和信息共享机制，实现对房屋使用安全的综合治理，提高房屋使用安全管理的专业化、科学化、精细化水平。
应为事项正反记录核对
-/
def check_2106932b6914_20 : Rule :=
  ⟨"住房和城乡建设行政主管部门", .duty, "建立房屋使用安全信息化管理制度，会同相关行政管理部门建立房屋使用安全信息通报和信息共享机制，实现对房屋使用安全的综合治理，提高房屋使用安全管理的专业化、科学化、精细化水平"⟩
theorem rule_2106932b6914_20 (e : Evidence) :
    (review check_2106932b6914_20 e = present check_2106932b6914_20.mode ↔ eligible check_2106932b6914_20 e ∧
      e.confirms check_2106932b6914_20.conduct = .yes ∧ e.refutes check_2106932b6914_20.conduct = .no) ∧
    (review check_2106932b6914_20 e = absent check_2106932b6914_20.mode ↔ eligible check_2106932b6914_20 e ∧
      e.confirms check_2106932b6914_20.conduct = .no ∧ e.refutes check_2106932b6914_20.conduct = .yes) ∧
    (review check_2106932b6914_20 e = .conflict ↔ eligible check_2106932b6914_20 e ∧
      e.confirms check_2106932b6914_20.conduct = .yes ∧ e.refutes check_2106932b6914_20.conduct = .yes) :=
  outcomes check_2106932b6914_20 e
example : tests check_2106932b6914_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e168f2c5a
原文节选
第二十六条（节选）　建筑装饰装修企业不得承接具有本条例第二十三条规定的危害房屋使用安全情形的装修工程。
禁止事项正反记录核对
-/
def check_2106932b6914_26 : Rule :=
  ⟨"建筑装饰装修企业", .ban, "承接具有本条例第二十三条规定的危害房屋使用安全情形的装修工程"⟩
theorem rule_2106932b6914_26 (e : Evidence) :
    (review check_2106932b6914_26 e = present check_2106932b6914_26.mode ↔ eligible check_2106932b6914_26 e ∧
      e.confirms check_2106932b6914_26.conduct = .yes ∧ e.refutes check_2106932b6914_26.conduct = .no) ∧
    (review check_2106932b6914_26 e = absent check_2106932b6914_26.mode ↔ eligible check_2106932b6914_26 e ∧
      e.confirms check_2106932b6914_26.conduct = .no ∧ e.refutes check_2106932b6914_26.conduct = .yes) ∧
    (review check_2106932b6914_26 e = .conflict ↔ eligible check_2106932b6914_26 e ∧
      e.confirms check_2106932b6914_26.conduct = .yes ∧ e.refutes check_2106932b6914_26.conduct = .yes) :=
  outcomes check_2106932b6914_26 e
example : tests check_2106932b6914_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f36aee1401bd3
原文节选
第四十二条（节选）　发展和改革、自然资源和规划、生态环境、住房和城乡建设等部门应当优化审批流程，根据城市更新项目类型、规模、投资类别等建立相适应的联合审查、合并办理等工作机制，提高审批效率。
应为事项正反记录核对
-/
def check_f29068d5e79f_42 : Rule :=
  ⟨"发展和改革、自然资源和规划、生态环境、住房和城乡建设等部门", .duty, "优化审批流程，根据城市更新项目类型、规模、投资类别等建立相适应的联合审查、合并办理等工作机制，提高审批效率"⟩
theorem rule_f29068d5e79f_42 (e : Evidence) :
    (review check_f29068d5e79f_42 e = present check_f29068d5e79f_42.mode ↔ eligible check_f29068d5e79f_42 e ∧
      e.confirms check_f29068d5e79f_42.conduct = .yes ∧ e.refutes check_f29068d5e79f_42.conduct = .no) ∧
    (review check_f29068d5e79f_42 e = absent check_f29068d5e79f_42.mode ↔ eligible check_f29068d5e79f_42 e ∧
      e.confirms check_f29068d5e79f_42.conduct = .no ∧ e.refutes check_f29068d5e79f_42.conduct = .yes) ∧
    (review check_f29068d5e79f_42 e = .conflict ↔ eligible check_f29068d5e79f_42 e ∧
      e.confirms check_f29068d5e79f_42.conduct = .yes ∧ e.refutes check_f29068d5e79f_42.conduct = .yes) :=
  outcomes check_f29068d5e79f_42 e
example : tests check_f29068d5e79f_42 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168a2d21e0040
原文节选
第三十二条（节选）　养护管理责任人应当按照树木正常生长的规律，定期对养护管理的树木组织修剪。
应为事项正反记录核对
-/
def check_ff74d3ef57ae_32 : Rule :=
  ⟨"养护管理责任人", .duty, "按照树木正常生长的规律，定期对养护管理的树木组织修剪"⟩
theorem rule_ff74d3ef57ae_32 (e : Evidence) :
    (review check_ff74d3ef57ae_32 e = present check_ff74d3ef57ae_32.mode ↔ eligible check_ff74d3ef57ae_32 e ∧
      e.confirms check_ff74d3ef57ae_32.conduct = .yes ∧ e.refutes check_ff74d3ef57ae_32.conduct = .no) ∧
    (review check_ff74d3ef57ae_32 e = absent check_ff74d3ef57ae_32.mode ↔ eligible check_ff74d3ef57ae_32 e ∧
      e.confirms check_ff74d3ef57ae_32.conduct = .no ∧ e.refutes check_ff74d3ef57ae_32.conduct = .yes) ∧
    (review check_ff74d3ef57ae_32 e = .conflict ↔ eligible check_ff74d3ef57ae_32 e ∧
      e.confirms check_ff74d3ef57ae_32.conduct = .yes ∧ e.refutes check_ff74d3ef57ae_32.conduct = .yes) :=
  outcomes check_ff74d3ef57ae_32 e
example : tests check_ff74d3ef57ae_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fddaa5046
原文节选
第三条（节选）　本市大气污染防治应当以改善大气环境质量为目标，坚持以人为本、预防优先、防治结合、政府主导、公众参与、损害担责的原则，实施污染物总量控制、多污染物协同控制和区域联防联控机制。
应为事项正反记录核对
-/
def check_32273f68a95a_3 : Rule :=
  ⟨"本市大气污染防治", .duty, "以改善大气环境质量为目标，坚持以人为本、预防优先、防治结合、政府主导、公众参与、损害担责的原则，实施污染物总量控制、多污染物协同控制和区域联防联控机制"⟩
theorem rule_32273f68a95a_3 (e : Evidence) :
    (review check_32273f68a95a_3 e = present check_32273f68a95a_3.mode ↔ eligible check_32273f68a95a_3 e ∧
      e.confirms check_32273f68a95a_3.conduct = .yes ∧ e.refutes check_32273f68a95a_3.conduct = .no) ∧
    (review check_32273f68a95a_3 e = absent check_32273f68a95a_3.mode ↔ eligible check_32273f68a95a_3 e ∧
      e.confirms check_32273f68a95a_3.conduct = .no ∧ e.refutes check_32273f68a95a_3.conduct = .yes) ∧
    (review check_32273f68a95a_3 e = .conflict ↔ eligible check_32273f68a95a_3 e ∧
      e.confirms check_32273f68a95a_3.conduct = .yes ∧ e.refutes check_32273f68a95a_3.conduct = .yes) :=
  outcomes check_32273f68a95a_3 e
example : tests check_32273f68a95a_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市宗教活动场所管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017bbdfe9b225aef
原文节选
第八条（节选）　宗教活动场所应当在有关宗教团体的指导下成立管理组织。
应为事项正反记录核对
-/
def check_674c77bc9eb8_8 : Rule :=
  ⟨"宗教活动场所", .duty, "在有关宗教团体的指导下成立管理组织"⟩
theorem rule_674c77bc9eb8_8 (e : Evidence) :
    (review check_674c77bc9eb8_8 e = present check_674c77bc9eb8_8.mode ↔ eligible check_674c77bc9eb8_8 e ∧
      e.confirms check_674c77bc9eb8_8.conduct = .yes ∧ e.refutes check_674c77bc9eb8_8.conduct = .no) ∧
    (review check_674c77bc9eb8_8 e = absent check_674c77bc9eb8_8.mode ↔ eligible check_674c77bc9eb8_8 e ∧
      e.confirms check_674c77bc9eb8_8.conduct = .no ∧ e.refutes check_674c77bc9eb8_8.conduct = .yes) ∧
    (review check_674c77bc9eb8_8 e = .conflict ↔ eligible check_674c77bc9eb8_8 e ∧
      e.confirms check_674c77bc9eb8_8.conduct = .yes ∧ e.refutes check_674c77bc9eb8_8.conduct = .yes) :=
  outcomes check_674c77bc9eb8_8 e
example : tests check_674c77bc9eb8_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d
原文节选
第二十八条（节选）　住宅用房的装修费用应当予以补偿。
应为事项正反记录核对
-/
def check_1c9aab94460e_28 : Rule :=
  ⟨"住宅用房的装修费用", .duty, "予以补偿"⟩
theorem rule_1c9aab94460e_28 (e : Evidence) :
    (review check_1c9aab94460e_28 e = present check_1c9aab94460e_28.mode ↔ eligible check_1c9aab94460e_28 e ∧
      e.confirms check_1c9aab94460e_28.conduct = .yes ∧ e.refutes check_1c9aab94460e_28.conduct = .no) ∧
    (review check_1c9aab94460e_28 e = absent check_1c9aab94460e_28.mode ↔ eligible check_1c9aab94460e_28 e ∧
      e.confirms check_1c9aab94460e_28.conduct = .no ∧ e.refutes check_1c9aab94460e_28.conduct = .yes) ∧
    (review check_1c9aab94460e_28 e = .conflict ↔ eligible check_1c9aab94460e_28 e ∧
      e.confirms check_1c9aab94460e_28.conduct = .yes ∧ e.refutes check_1c9aab94460e_28.conduct = .yes) :=
  outcomes check_1c9aab94460e_28 e
example : tests check_1c9aab94460e_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebadb4ce56dba
原文节选
第三十条（节选）　从事防雷装置检测的单位，应当依法在资质许可的范围内从事检测活动。
应为事项正反记录核对
-/
def check_8699ace607c4_30 : Rule :=
  ⟨"从事防雷装置检测的单位，", .duty, "依法在资质许可的范围内从事检测活动"⟩
theorem rule_8699ace607c4_30 (e : Evidence) :
    (review check_8699ace607c4_30 e = present check_8699ace607c4_30.mode ↔ eligible check_8699ace607c4_30 e ∧
      e.confirms check_8699ace607c4_30.conduct = .yes ∧ e.refutes check_8699ace607c4_30.conduct = .no) ∧
    (review check_8699ace607c4_30 e = absent check_8699ace607c4_30.mode ↔ eligible check_8699ace607c4_30 e ∧
      e.confirms check_8699ace607c4_30.conduct = .no ∧ e.refutes check_8699ace607c4_30.conduct = .yes) ∧
    (review check_8699ace607c4_30 e = .conflict ↔ eligible check_8699ace607c4_30 e ∧
      e.confirms check_8699ace607c4_30.conduct = .yes ∧ e.refutes check_8699ace607c4_30.conduct = .yes) :=
  outcomes check_8699ace607c4_30 e
example : tests check_8699ace607c4_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fff421f25
原文节选
第十八条（节选）　妇联、老龄委等相关组织应当针对妇女和老年人的特点，参与和开展精神健康促进活动，加强对妇女孕产期和更年期的心理健康咨询和指导工作，逐步建立老年性痴呆干预网络。
应为事项正反记录核对
-/
def check_37398e1d1bef_18 : Rule :=
  ⟨"妇联、老龄委等相关组织", .duty, "针对妇女和老年人的特点，参与和开展精神健康促进活动，加强对妇女孕产期和更年期的心理健康咨询和指导工作，逐步建立老年性痴呆干预网络"⟩
theorem rule_37398e1d1bef_18 (e : Evidence) :
    (review check_37398e1d1bef_18 e = present check_37398e1d1bef_18.mode ↔ eligible check_37398e1d1bef_18 e ∧
      e.confirms check_37398e1d1bef_18.conduct = .yes ∧ e.refutes check_37398e1d1bef_18.conduct = .no) ∧
    (review check_37398e1d1bef_18 e = absent check_37398e1d1bef_18.mode ↔ eligible check_37398e1d1bef_18 e ∧
      e.confirms check_37398e1d1bef_18.conduct = .no ∧ e.refutes check_37398e1d1bef_18.conduct = .yes) ∧
    (review check_37398e1d1bef_18 e = .conflict ↔ eligible check_37398e1d1bef_18 e ∧
      e.confirms check_37398e1d1bef_18.conduct = .yes ∧ e.refutes check_37398e1d1bef_18.conduct = .yes) :=
  outcomes check_37398e1d1bef_18 e
example : tests check_37398e1d1bef_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市菜市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc9e841b4a1c
原文节选
第十六条（节选）　举办者或者受委托的检测机构应当按照规定的检测项目、批次，每日在交易高峰前完成检测，并将检测结果即时在公示栏、电子屏幕等菜市场醒目位置公布。
应为事项正反记录核对
-/
def check_e4bc445c2a98_16 : Rule :=
  ⟨"举办者或者受委托的检测机构", .duty, "按照规定的检测项目、批次，每日在交易高峰前完成检测，并将检测结果即时在公示栏、电子屏幕等菜市场醒目位置公布"⟩
theorem rule_e4bc445c2a98_16 (e : Evidence) :
    (review check_e4bc445c2a98_16 e = present check_e4bc445c2a98_16.mode ↔ eligible check_e4bc445c2a98_16 e ∧
      e.confirms check_e4bc445c2a98_16.conduct = .yes ∧ e.refutes check_e4bc445c2a98_16.conduct = .no) ∧
    (review check_e4bc445c2a98_16 e = absent check_e4bc445c2a98_16.mode ↔ eligible check_e4bc445c2a98_16 e ∧
      e.confirms check_e4bc445c2a98_16.conduct = .no ∧ e.refutes check_e4bc445c2a98_16.conduct = .yes) ∧
    (review check_e4bc445c2a98_16 e = .conflict ↔ eligible check_e4bc445c2a98_16 e ∧
      e.confirms check_e4bc445c2a98_16.conduct = .yes ∧ e.refutes check_e4bc445c2a98_16.conduct = .yes) :=
  outcomes check_e4bc445c2a98_16 e
example : tests check_e4bc445c2a98_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdb722df08d5
原文节选
第十五条（节选）　接受单位必须保管好捐献的遗体。
应为事项正反记录核对
-/
def check_9b3b24247644_15 : Rule :=
  ⟨"接受单位", .duty, "保管好捐献的遗体"⟩
theorem rule_9b3b24247644_15 (e : Evidence) :
    (review check_9b3b24247644_15 e = present check_9b3b24247644_15.mode ↔ eligible check_9b3b24247644_15 e ∧
      e.confirms check_9b3b24247644_15.conduct = .yes ∧ e.refutes check_9b3b24247644_15.conduct = .no) ∧
    (review check_9b3b24247644_15 e = absent check_9b3b24247644_15.mode ↔ eligible check_9b3b24247644_15 e ∧
      e.confirms check_9b3b24247644_15.conduct = .no ∧ e.refutes check_9b3b24247644_15.conduct = .yes) ∧
    (review check_9b3b24247644_15 e = .conflict ↔ eligible check_9b3b24247644_15 e ∧
      e.confirms check_9b3b24247644_15.conduct = .yes ∧ e.refutes check_9b3b24247644_15.conduct = .yes) :=
  outcomes check_9b3b24247644_15 e
example : tests check_9b3b24247644_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《宁波市防洪条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f42cb482527
原文节选
第十一条（节选）　防洪工程设施建设应当严格按照有关法律、法规、规章的规定和有关技术规范、标准进行勘察、设计、施工、监理和验收，确保工程质量符合规定的要求。
应为事项正反记录核对
-/
def check_80df588a594a_11 : Rule :=
  ⟨"防洪工程设施建设", .duty, "严格按照有关法律、法规、规章的规定和有关技术规范、标准进行勘察、设计、施工、监理和验收，确保工程质量符合规定的要求"⟩
theorem rule_80df588a594a_11 (e : Evidence) :
    (review check_80df588a594a_11 e = present check_80df588a594a_11.mode ↔ eligible check_80df588a594a_11 e ∧
      e.confirms check_80df588a594a_11.conduct = .yes ∧ e.refutes check_80df588a594a_11.conduct = .no) ∧
    (review check_80df588a594a_11 e = absent check_80df588a594a_11.mode ↔ eligible check_80df588a594a_11 e ∧
      e.confirms check_80df588a594a_11.conduct = .no ∧ e.refutes check_80df588a594a_11.conduct = .yes) ∧
    (review check_80df588a594a_11 e = .conflict ↔ eligible check_80df588a594a_11 e ∧
      e.confirms check_80df588a594a_11.conduct = .yes ∧ e.refutes check_80df588a594a_11.conduct = .yes) :=
  outcomes check_80df588a594a_11 e
example : tests check_80df588a594a_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

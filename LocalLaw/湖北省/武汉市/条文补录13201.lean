import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《武汉市人力资源市场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f93eb3f147161
原文节选
第二十三条（节选）　从事网络招聘服务的，还应当依法取得电信业务经营许可证。
完整前件与应办分支
-/
def check_c217686a9158_23 : Rule :=
  ⟨"从事网络招聘服务的", "还应当依法取得电信业务经营许可证", .duty⟩
theorem rule_c217686a9158_23 (e : Evidence) :
    applyRule check_c217686a9158_23 e = result check_c217686a9158_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c217686a9158_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c217686a9158_23.response = .yes :=
  triggered_iff check_c217686a9158_23 e
example : tests check_c217686a9158_23 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《武汉市城市公园管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478f141a0780
原文节选
第四十一条（节选）　携犬进入公园，违反第三十四条规定的，依照《武汉市养犬管理条例》的规定处理。
完整前件与适用依据分支
-/
def check_2312fd1bb6b7_41 : Rule :=
  ⟨"携犬进入公园，违反第三十四条规定的", "依照《武汉市养犬管理条例》的规定处理", .referral⟩
theorem rule_2312fd1bb6b7_41 (e : Evidence) :
    applyRule check_2312fd1bb6b7_41 e = result check_2312fd1bb6b7_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2312fd1bb6b7_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2312fd1bb6b7_41.response = .yes :=
  triggered_iff check_2312fd1bb6b7_41 e
example : tests check_2312fd1bb6b7_41 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《武汉市城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c62817937
原文节选
第七十三条（节选）　集贸市场开办单位不履行责任区市容环境卫生责任和市人民政府确定的门前市容环境卫生管理责任的，由城市综合管理主管部门按照《武汉市市容环境卫生管理条例》的规定予以查处。
完整前件与指定办理分支
-/
def check_3af3303b7a9b_73 : Rule :=
  ⟨"集贸市场开办单位不履行责任区市容环境卫生责任和市人民政府确定的门前市容环境卫生管理责任的", "由城市综合管理主管部门按照《武汉市市容环境卫生管理条例》的规定予以查处", .assignment⟩
theorem rule_3af3303b7a9b_73 (e : Evidence) :
    applyRule check_3af3303b7a9b_73 e = result check_3af3303b7a9b_73.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3af3303b7a9b_73.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3af3303b7a9b_73.response = .yes :=
  triggered_iff check_3af3303b7a9b_73 e
example : tests check_3af3303b7a9b_73 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《武汉市基本生态控制线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a5c6e4bb4
原文节选
第二十九条（节选）　对基本生态控制线范围内的建设，湖泊、湿地、林地、绿化、文物、基本农田、自然保护区、饮用水水源保护区、风景名胜区保护等法律、法规和规章有更严格规定的，依照其规定。
完整前件与适用依据分支
-/
def check_2d0221cc7fc0_29 : Rule :=
  ⟨"对基本生态控制线范围内的建设，湖泊、湿地、林地、绿化、文物、基本农田、自然保护区、饮用水水源保护区、风景名胜区保护等法律、法规和规章有更严格规定的", "依照其规定", .referral⟩
theorem rule_2d0221cc7fc0_29 (e : Evidence) :
    applyRule check_2d0221cc7fc0_29 e = result check_2d0221cc7fc0_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2d0221cc7fc0_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2d0221cc7fc0_29.response = .yes :=
  triggered_iff check_2d0221cc7fc0_29 e
example : tests check_2d0221cc7fc0_29 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《武汉市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ebd8ad24aaf
原文节选
第十三条（节选）　房屋征收部门征收房屋，对被认定为违法建设的，不予补偿。
完整前件与排除分支
-/
def check_382b34c31b66_13 : Rule :=
  ⟨"房屋征收部门征收房屋，对被认定为违法建设的", "不予补偿", .exclusion⟩
theorem rule_382b34c31b66_13 (e : Evidence) :
    applyRule check_382b34c31b66_13 e = result check_382b34c31b66_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_382b34c31b66_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_382b34c31b66_13.response = .yes :=
  triggered_iff check_382b34c31b66_13 e
example : tests check_382b34c31b66_13 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《武汉市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c588017c5ebd8ad24aaf
原文节选
第三十一条（节选）　违法建设的建设单位、施工单位和监理单位的直接负责的主管人员和其他直接责任人员属于监察对象的，执法机关应当建议有关机关依法给予处分。
完整前件与应办分支
-/
def check_382b34c31b66_31 : Rule :=
  ⟨"违法建设的建设单位、施工单位和监理单位的直接负责的主管人员和其他直接责任人员属于监察对象的", "执法机关应当建议有关机关依法给予处分", .duty⟩
theorem rule_382b34c31b66_31 (e : Evidence) :
    applyRule check_382b34c31b66_31 e = result check_382b34c31b66_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_382b34c31b66_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_382b34c31b66_31.response = .yes :=
  triggered_iff check_382b34c31b66_31 e
example : tests check_382b34c31b66_31 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《武汉市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862232d850811
原文节选
第三十二条（节选）　法律援助人员无正当理由不履行法律援助义务的，由司法行政部门或者律师协会等组织及时调查并依法作出处理。
完整前件与指定办理分支
-/
def check_f08b8d734dc0_32 : Rule :=
  ⟨"法律援助人员无正当理由不履行法律援助义务的", "由司法行政部门或者律师协会等组织及时调查并依法作出处理", .assignment⟩
theorem rule_f08b8d734dc0_32 (e : Evidence) :
    applyRule check_f08b8d734dc0_32 e = result check_f08b8d734dc0_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f08b8d734dc0_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f08b8d734dc0_32.response = .yes :=
  triggered_iff check_f08b8d734dc0_32 e
example : tests check_f08b8d734dc0_32 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《武汉市鼓励和保护台湾同胞投资办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804915c4630
原文节选
第十一条（节选）　台湾同胞投资国家和本省、市鼓励投资的产业和项目，且固定资产投资额达到市或者区人民政府规定标准的，由市或者区人民政府配套建设相关基础设施。
完整前件与指定办理分支
-/
def check_22888001b60e_11 : Rule :=
  ⟨"台湾同胞投资国家和本省、市鼓励投资的产业和项目，且固定资产投资额达到市或者区人民政府规定标准的", "由市或者区人民政府配套建设相关基础设施", .assignment⟩
theorem rule_22888001b60e_11 (e : Evidence) :
    applyRule check_22888001b60e_11 e = result check_22888001b60e_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_22888001b60e_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_22888001b60e_11.response = .yes :=
  triggered_iff check_22888001b60e_11 e
example : tests check_22888001b60e_11 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《武汉经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621c60d30770
原文节选
第三十八条（节选）　国家另有优惠规定的，依照国家规定执行。
完整前件与适用依据分支
-/
def check_159c8e3f5e67_38 : Rule :=
  ⟨"国家另有优惠规定的", "依照国家规定执行", .referral⟩
theorem rule_159c8e3f5e67_38 (e : Evidence) :
    applyRule check_159c8e3f5e67_38 e = result check_159c8e3f5e67_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_159c8e3f5e67_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_159c8e3f5e67_38.response = .yes :=
  triggered_iff check_159c8e3f5e67_38 e
example : tests check_159c8e3f5e67_38 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

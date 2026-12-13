import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《太原市保护中小学教育环境办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871e77e2ff4
原文节选
第三十四条（节选）　在学校附近从事有严重污染和噪音的生产经营活动的，由环境保护主管部门依据国家关于环境保护的法律规定处罚。
分句明示条件·完整前件与指定办理分支
-/
def check_4a7065597de8_34 : Rule :=
  ⟨"在学校附近从事有严重污染和噪音的生产经营活动的", "由环境保护主管部门依据国家关于环境保护的法律规定处罚", .assignment⟩
theorem rule_4a7065597de8_34 (e : Evidence) :
    applyRule check_4a7065597de8_34 e = result check_4a7065597de8_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4a7065597de8_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4a7065597de8_34.response = .yes :=
  triggered_iff check_4a7065597de8_34 e
example : tests check_4a7065597de8_34 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《太原市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173327c9b510e31
原文节选
第六十一条（节选）　违反本条例规定，养犬人二年内累计受到行政处罚三次以上的，由公安机关没收其犬只，自最后一次行政处罚作出之日起三年内不予办理养犬登记。
分句明示条件·完整前件与排除分支
-/
def check_8d9d6755b5dc_61 : Rule :=
  ⟨"违反本条例规定，养犬人二年内累计受到行政处罚三次以上的", "由公安机关没收其犬只，自最后一次行政处罚作出之日起三年内不予办理养犬登记", .exclusion⟩
theorem rule_8d9d6755b5dc_61 (e : Evidence) :
    applyRule check_8d9d6755b5dc_61 e = result check_8d9d6755b5dc_61.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8d9d6755b5dc_61.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8d9d6755b5dc_61.response = .yes :=
  triggered_iff check_8d9d6755b5dc_61 e
example : tests check_8d9d6755b5dc_61 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《太原市农村自建房管理服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f6239f5885e61
原文节选
第六十条（节选）　本条例涉及的行政许可、行政处罚事项，市人民政府依法决定由审批服务管理部门、城市管理综合行政执法部门行使的，分别由审批服务管理部门、城市管理综合行政执法部门行使。
分句明示条件·完整前件与指定办理分支
-/
def check_76cfd516c917_60 : Rule :=
  ⟨"本条例涉及的行政许可、行政处罚事项，市人民政府依法决定由审批服务管理部门、城市管理综合行政执法部门行使的", "分别由审批服务管理部门、城市管理综合行政执法部门行使", .assignment⟩
theorem rule_76cfd516c917_60 (e : Evidence) :
    applyRule check_76cfd516c917_60 e = result check_76cfd516c917_60.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_76cfd516c917_60.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_76cfd516c917_60.response = .yes :=
  triggered_iff check_76cfd516c917_60 e
example : tests check_76cfd516c917_60 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《太原市商业网点管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287841ba3611
原文节选
第十九条（节选）　违反本办法第十六条规定的，由环境保护主管部门或者公安机关依法处理。
分句明示条件·完整前件与指定办理分支
-/
def check_8a78364c442b_19 : Rule :=
  ⟨"违反本办法第十六条规定的", "由环境保护主管部门或者公安机关依法处理", .assignment⟩
theorem rule_8a78364c442b_19 (e : Evidence) :
    applyRule check_8a78364c442b_19 e = result check_8a78364c442b_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8a78364c442b_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8a78364c442b_19.response = .yes :=
  triggered_iff check_8a78364c442b_19 e
example : tests check_8a78364c442b_19 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《太原市城市桥梁管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c83075dae
原文节选
第四十一条（节选）　盗窃、损毁城市桥梁设施或者阻碍国家机关工作人员依法执行职务的，由公安机关依照《中华人民共和国治安管理处罚法》的规定予以处罚。
分句明示条件·完整前件与指定办理分支
-/
def check_51625aff058f_41 : Rule :=
  ⟨"盗窃、损毁城市桥梁设施或者阻碍国家机关工作人员依法执行职务的", "由公安机关依照《中华人民共和国治安管理处罚法》的规定予以处罚", .assignment⟩
theorem rule_51625aff058f_41 (e : Evidence) :
    applyRule check_51625aff058f_41 e = result check_51625aff058f_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_51625aff058f_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_51625aff058f_41.response = .yes :=
  triggered_iff check_51625aff058f_41 e
example : tests check_51625aff058f_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《太原市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701852d65de1f7217
原文节选
第五十三条（节选）　本条例规定的行政许可、行政处罚事项，市人民政府依法决定由行政审批服务管理部门、城市管理综合行政执法部门行使的，分别由行政审批服务管理部门、城市管理综合行政执法部门实施。
分句明示条件·完整前件与指定办理分支
-/
def check_c2ddfae5d921_53 : Rule :=
  ⟨"本条例规定的行政许可、行政处罚事项，市人民政府依法决定由行政审批服务管理部门、城市管理综合行政执法部门行使的", "分别由行政审批服务管理部门、城市管理综合行政执法部门实施", .assignment⟩
theorem rule_c2ddfae5d921_53 (e : Evidence) :
    applyRule check_c2ddfae5d921_53 e = result check_c2ddfae5d921_53.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c2ddfae5d921_53.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c2ddfae5d921_53.response = .yes :=
  triggered_iff check_c2ddfae5d921_53 e
example : tests check_c2ddfae5d921_53 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《太原市崛山围山景区建设和管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281aa5d35ba9
原文节选
第二十三条（节选）　已设置的，由公安消防机构实施破损或者拆除。
分句明示条件·完整前件与指定办理分支
-/
def check_bf479d4cf2c6_23 : Rule :=
  ⟨"已设置的", "由公安消防机构实施破损或者拆除", .assignment⟩
theorem rule_bf479d4cf2c6_23 (e : Evidence) :
    applyRule check_bf479d4cf2c6_23 e = result check_bf479d4cf2c6_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bf479d4cf2c6_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bf479d4cf2c6_23.response = .yes :=
  triggered_iff check_bf479d4cf2c6_23 e
example : tests check_bf479d4cf2c6_23 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《太原市户外广告设施设置管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287094432eae
原文节选
第三十一条（节选）　规划行政部门作出责令停止建设或者限期拆除的处罚决定后，设置人不停止建设或者逾期不拆除的，由所在地人民政府责成有关部门强制拆除。
分句明示条件·完整前件与指定办理分支
-/
def check_ade98f2ce3fb_31 : Rule :=
  ⟨"规划行政部门作出责令停止建设或者限期拆除的处罚决定后，设置人不停止建设或者逾期不拆除的", "由所在地人民政府责成有关部门强制拆除", .assignment⟩
theorem rule_ade98f2ce3fb_31 (e : Evidence) :
    applyRule check_ade98f2ce3fb_31 e = result check_ade98f2ce3fb_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ade98f2ce3fb_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ade98f2ce3fb_31.response = .yes :=
  triggered_iff check_ade98f2ce3fb_31 e
example : tests check_ade98f2ce3fb_31 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《太原市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ac8256dbb
原文节选
第三十八条（节选）　违反本条例有关道路通行规定，情节轻微未影响道路通行的，公安机关交通管理部门及其交通警察应当指出违法行为，给予口头警告后放行。
分句明示条件·完整前件与应办分支
-/
def check_034014c7c57e_38 : Rule :=
  ⟨"违反本条例有关道路通行规定，情节轻微未影响道路通行的", "公安机关交通管理部门及其交通警察应当指出违法行为，给予口头警告后放行", .duty⟩
theorem rule_034014c7c57e_38 (e : Evidence) :
    applyRule check_034014c7c57e_38 e = result check_034014c7c57e_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_034014c7c57e_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_034014c7c57e_38.response = .yes :=
  triggered_iff check_034014c7c57e_38 e
example : tests check_034014c7c57e_38 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《太原市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ac8256dbb
原文节选
第四十二条（节选）　违反本条例规定，电动自行车驾驶人拒绝接受罚款处罚的，公安机关交通管理部门可以扣留其电动自行车。
分句明示条件·完整前件与可选分支
-/
def check_034014c7c57e_42 : Rule :=
  ⟨"违反本条例规定，电动自行车驾驶人拒绝接受罚款处罚的", "公安机关交通管理部门可以扣留其电动自行车", .option⟩
theorem rule_034014c7c57e_42 (e : Evidence) :
    applyRule check_034014c7c57e_42 e = result check_034014c7c57e_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_034014c7c57e_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_034014c7c57e_42.response = .yes :=
  triggered_iff check_034014c7c57e_42 e
example : tests check_034014c7c57e_42 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《太原市科学技术经费投入和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871f3143000
原文节选
第四十二条（节选）　当事人对行政处罚不服的，可依法申请行政复议，或者直接向人民法院起诉。
分句明示条件·完整前件与可选分支
-/
def check_7aa0757f96b2_42 : Rule :=
  ⟨"当事人对行政处罚不服的", "可依法申请行政复议，或者直接向人民法院起诉", .option⟩
theorem rule_7aa0757f96b2_42 (e : Evidence) :
    applyRule check_7aa0757f96b2_42 e = result check_7aa0757f96b2_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7aa0757f96b2_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7aa0757f96b2_42.response = .yes :=
  triggered_iff check_7aa0757f96b2_42 e
example : tests check_7aa0757f96b2_42 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

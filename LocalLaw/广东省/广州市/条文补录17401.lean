import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《广州市市容环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eb33f53939b1
原文节选
第五十九条（节选）　乱倒垃圾、污水、粪便、乱扔动物尸体等废弃物，在露天场所和垃圾收集容器内焚烧树叶、垃圾或者其他废弃物的，依照《中华人民共和国固体废物污染环境防治法》《广东省固体废物污染环境防治条例》等相关法律、法规的规定处理；
条件或办理时点对应的完整前件与适用依据分支
-/
def check_96bfb17d468d_59 : Rule :=
  ⟨"乱倒垃圾、污水、粪便、乱扔动物尸体等废弃物，在露天场所和垃圾收集容器内焚烧树叶、垃圾或者其他废弃物的", "依照《中华人民共和国固体废物污染环境防治法》《广东省固体废物污染环境防治条例》等相关法律、法规的规定处理", .referral⟩
theorem rule_96bfb17d468d_59 (e : Evidence) :
    applyRule check_96bfb17d468d_59 e = result check_96bfb17d468d_59.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_96bfb17d468d_59.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_96bfb17d468d_59.response = .yes :=
  triggered_iff check_96bfb17d468d_59 e
example : tests check_96bfb17d468d_59 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广州市机动车排气污染防治规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bd4a203552f6e
原文节选
第十八条（节选）　机动车经检测不符合规定的污染物排放标准的，不予通过机动车安全技术检验。
条件或办理时点对应的完整前件与排除分支
-/
def check_a1515c96c81a_18 : Rule :=
  ⟨"机动车经检测不符合规定的污染物排放标准的", "不予通过机动车安全技术检验", .exclusion⟩
theorem rule_a1515c96c81a_18 (e : Evidence) :
    applyRule check_a1515c96c81a_18 e = result check_a1515c96c81a_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a1515c96c81a_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a1515c96c81a_18.response = .yes :=
  triggered_iff check_a1515c96c81a_18 e
example : tests check_a1515c96c81a_18 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广州市水务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc56369590a
原文节选
第五十二条（节选）　违反本条例第二十七条规定，侵占、毁坏水工程及其有关设施，或者擅自拆除和转移水工程及其有关设施或者改变水工程及其有关设施的调度和运行方案的，由水务行政主管部门责令停止违法行为，采取补救措施，并依照《中华人民共和国水法》《中华人民共和国防洪法》有关规定处罚。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_ec3525720597_52 : Rule :=
  ⟨"违反本条例第二十七条规定，侵占、毁坏水工程及其有关设施，或者擅自拆除和转移水工程及其有关设施或者改变水工程及其有关设施的调度和运行方案的", "由水务行政主管部门责令停止违法行为，采取补救措施，并依照《中华人民共和国水法》《中华人民共和国防洪法》有关规定处罚", .assignment⟩
theorem rule_ec3525720597_52 (e : Evidence) :
    applyRule check_ec3525720597_52 e = result check_ec3525720597_52.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ec3525720597_52.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ec3525720597_52.response = .yes :=
  triggered_iff check_ec3525720597_52 e
example : tests check_ec3525720597_52 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广州市流溪河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3b9a3c710158
原文节选
第六十五条（节选）　在流溪河流域河道管理范围内倾倒工业固体废物、危险废物的，由生态环境行政管理部门依照《中华人民共和国固体废物污染环境防治法》等有关法律、法规的规定进行查处。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_d74ff28c1361_65 : Rule :=
  ⟨"在流溪河流域河道管理范围内倾倒工业固体废物、危险废物的", "由生态环境行政管理部门依照《中华人民共和国固体废物污染环境防治法》等有关法律、法规的规定进行查处", .assignment⟩
theorem rule_d74ff28c1361_65 (e : Evidence) :
    applyRule check_d74ff28c1361_65 e = result check_d74ff28c1361_65.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d74ff28c1361_65.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d74ff28c1361_65.response = .yes :=
  triggered_iff check_d74ff28c1361_65 e
example : tests check_d74ff28c1361_65 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广州市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809e313801809e6724b700bd
原文节选
第三十八条（节选）　不属于医疗废物的，由市人民政府指定部门按照要求组织收运和处置。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_369481497de3_38 : Rule :=
  ⟨"不属于医疗废物的", "由市人民政府指定部门按照要求组织收运和处置", .assignment⟩
theorem rule_369481497de3_38 (e : Evidence) :
    applyRule check_369481497de3_38 e = result check_369481497de3_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_369481497de3_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_369481497de3_38.response = .yes :=
  triggered_iff check_369481497de3_38 e
example : tests check_369481497de3_38 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广州市社会医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfde3ab75f12
原文节选
第四十九条（节选）　社会医疗保险统筹基金出现收不抵支时，由各级人民政府给予补贴。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_c44b958f285e_49 : Rule :=
  ⟨"社会医疗保险统筹基金出现收不抵支时", "由各级人民政府给予补贴", .assignment⟩
theorem rule_c44b958f285e_49 (e : Evidence) :
    applyRule check_c44b958f285e_49 e = result check_c44b958f285e_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c44b958f285e_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c44b958f285e_49.response = .yes :=
  triggered_iff check_c44b958f285e_49 e
example : tests check_c44b958f285e_49 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《广州市非机动车和摩托车管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b6daa6966a2
原文节选
第五十条（节选）　依照本规定第三十八条、第三十九条、第四十八条规定被扣留的车辆，当事人在三十日内不前来接受处理的，经公安机关交通管理部门通知并且经公告三个月仍不前来接受处理的，由公安机关交通管理部门将符合国家标准的车辆送交有资格的拍卖机构拍卖，所得价款上缴国库；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_670724c0a563_50 : Rule :=
  ⟨"依照本规定第三十八条、第三十九条、第四十八条规定被扣留的车辆，当事人在三十日内不前来接受处理的，经公安机关交通管理部门通知并且经公告三个月仍不前来接受处理的", "由公安机关交通管理部门将符合国家标准的车辆送交有资格的拍卖机构拍卖，所得价款上缴国库", .assignment⟩
theorem rule_670724c0a563_50 (e : Evidence) :
    applyRule check_670724c0a563_50 e = result check_670724c0a563_50.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_670724c0a563_50.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_670724c0a563_50.response = .yes :=
  triggered_iff check_670724c0a563_50 e
example : tests check_670724c0a563_50 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

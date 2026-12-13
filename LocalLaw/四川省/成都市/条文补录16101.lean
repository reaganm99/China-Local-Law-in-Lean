import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《成都市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885d16e3d8f
原文节选
第三十九条（节选）　产品质量监督、工商行政管理等执法部门在依法查处违法行为的过程中，发现生产、经营者涉嫌构成犯罪，依法需要追究刑事责任的，应当按规定向公安机关移送。
分句明示条件·完整前件与应办分支
-/
def check_6c9af649edd1_39 : Rule :=
  ⟨"产品质量监督、工商行政管理等执法部门在依法查处违法行为的过程中，发现生产、经营者涉嫌构成犯罪，依法需要追究刑事责任的", "应当按规定向公安机关移送", .duty⟩
theorem rule_6c9af649edd1_39 (e : Evidence) :
    applyRule check_6c9af649edd1_39 e = result check_6c9af649edd1_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6c9af649edd1_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6c9af649edd1_39.response = .yes :=
  triggered_iff check_6c9af649edd1_39 e
example : tests check_6c9af649edd1_39 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《成都市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf2ab9cd40ae
原文节选
第四十六条（节选）　违反本条例第二十六条规定，实施影响历史建筑安全和景观行为的，由建设、房产、规划、公安、城市管理、环保等部门依法予以处理。
分句明示条件·完整前件与指定办理分支
-/
def check_25e98c4a04dc_46 : Rule :=
  ⟨"违反本条例第二十六条规定，实施影响历史建筑安全和景观行为的", "由建设、房产、规划、公安、城市管理、环保等部门依法予以处理", .assignment⟩
theorem rule_25e98c4a04dc_46 (e : Evidence) :
    applyRule check_25e98c4a04dc_46 e = result check_25e98c4a04dc_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_25e98c4a04dc_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_25e98c4a04dc_46.response = .yes :=
  triggered_iff check_25e98c4a04dc_46 e
example : tests check_25e98c4a04dc_46 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第六十九条（节选）　违反本条例第六十一条规定，危害城市轨道交通安全的，城市轨道交通运营单位有权对其进行劝阻和制止；
分句明示条件·完整前件与行权分支
-/
def check_41d7b33bcc53_69 : Rule :=
  ⟨"违反本条例第六十一条规定，危害城市轨道交通安全的", "城市轨道交通运营单位有权对其进行劝阻和制止", .right⟩
theorem rule_41d7b33bcc53_69 (e : Evidence) :
    applyRule check_41d7b33bcc53_69 e = result check_41d7b33bcc53_69.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_41d7b33bcc53_69.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_41d7b33bcc53_69.response = .yes :=
  triggered_iff check_41d7b33bcc53_69 e
example : tests check_41d7b33bcc53_69 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《成都市大遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b3a4ecc3f3c
原文节选
第二十八条（节选）　本条例中的行政处罚事项，纳入相关领域综合行政执法范围的，由市或者区（市）县综合行政执法部门实施。
分句明示条件·完整前件与指定办理分支
-/
def check_0dc2fec6ae05_28 : Rule :=
  ⟨"本条例中的行政处罚事项，纳入相关领域综合行政执法范围的", "由市或者区（市）县综合行政执法部门实施", .assignment⟩
theorem rule_0dc2fec6ae05_28 (e : Evidence) :
    applyRule check_0dc2fec6ae05_28 e = result check_0dc2fec6ae05_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0dc2fec6ae05_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0dc2fec6ae05_28.response = .yes :=
  triggered_iff check_0dc2fec6ae05_28 e
example : tests check_0dc2fec6ae05_28 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《成都市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301837ca7697e376b
原文节选
第六十七条（节选）　驾驶员违反本条例第四十八条第一项、第二项或者第四项规定的，由公安机关依法处理。
分句明示条件·完整前件与指定办理分支
-/
def check_113683b3c590_67 : Rule :=
  ⟨"驾驶员违反本条例第四十八条第一项、第二项或者第四项规定的", "由公安机关依法处理", .assignment⟩
theorem rule_113683b3c590_67 (e : Evidence) :
    applyRule check_113683b3c590_67 e = result check_113683b3c590_67.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_113683b3c590_67.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_113683b3c590_67.response = .yes :=
  triggered_iff check_113683b3c590_67 e
example : tests check_113683b3c590_67 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文节选
第七十二条（节选）　阻碍城市管理及有关行政执法机关工作人员依法执行职务的，由公安机关依据相关法律、法规的规定处理。
分句明示条件·完整前件与指定办理分支
-/
def check_20990d653258_72 : Rule :=
  ⟨"阻碍城市管理及有关行政执法机关工作人员依法执行职务的", "由公安机关依据相关法律、法规的规定处理", .assignment⟩
theorem rule_20990d653258_72 (e : Evidence) :
    applyRule check_20990d653258_72 e = result check_20990d653258_72.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_20990d653258_72.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_20990d653258_72.response = .yes :=
  triggered_iff check_20990d653258_72 e
example : tests check_20990d653258_72 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《成都市建设施工现场管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f8fdcd60794
原文节选
第十五条（节选）　施工中发现地下文物的，按照文物保护管理法律、法规的相关规定处理。
分句明示条件·完整前件与适用依据分支
-/
def check_d299359a93b4_15 : Rule :=
  ⟨"施工中发现地下文物的", "按照文物保护管理法律、法规的相关规定处理", .referral⟩
theorem rule_d299359a93b4_15 (e : Evidence) :
    applyRule check_d299359a93b4_15 e = result check_d299359a93b4_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d299359a93b4_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d299359a93b4_15.response = .yes :=
  triggered_iff check_d299359a93b4_15 e
example : tests check_d299359a93b4_15 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《成都市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf348a7e4344
原文节选
第四十一条（节选）　本条例第三十四条第二款规定的行政处罚和第四十条第一款规定的行政强制措施，纳入本市城市管理相对集中行政处罚权范围的，由城市管理行政执法部门根据本条例实施。
分句明示条件·完整前件与指定办理分支
-/
def check_1d3a7abe210d_41 : Rule :=
  ⟨"本条例第三十四条第二款规定的行政处罚和第四十条第一款规定的行政强制措施，纳入本市城市管理相对集中行政处罚权范围的", "由城市管理行政执法部门根据本条例实施", .assignment⟩
theorem rule_1d3a7abe210d_41 (e : Evidence) :
    applyRule check_1d3a7abe210d_41 e = result check_1d3a7abe210d_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1d3a7abe210d_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1d3a7abe210d_41.response = .yes :=
  triggered_iff check_1d3a7abe210d_41 e
example : tests check_1d3a7abe210d_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《成都市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808174861d1101748f892bc10737
原文节选
第十七条（节选）　区（市）县司法行政部门或者法律援助机构与法律援助事项有利害关系或者其他利益冲突、可能损害申请人利益的，由市法律援助机构受理法律援助申请。
分句明示条件·完整前件与指定办理分支
-/
def check_05f22fa19209_17 : Rule :=
  ⟨"区（市）县司法行政部门或者法律援助机构与法律援助事项有利害关系或者其他利益冲突、可能损害申请人利益的", "由市法律援助机构受理法律援助申请", .assignment⟩
theorem rule_05f22fa19209_17 (e : Evidence) :
    applyRule check_05f22fa19209_17 e = result check_05f22fa19209_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_05f22fa19209_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_05f22fa19209_17.response = .yes :=
  triggered_iff check_05f22fa19209_17 e
example : tests check_05f22fa19209_17 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《成都市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175640b4d892efb
原文节选
第三十二条（节选）　居（村）民委员会发现本区域内的违法建设不予劝阻或者不及时报告的，由街道办事处、镇人民政府予以批评，责令改正。
分句明示条件·完整前件与指定办理分支
-/
def check_f71d83d87f9e_32 : Rule :=
  ⟨"居（村）民委员会发现本区域内的违法建设不予劝阻或者不及时报告的", "由街道办事处、镇人民政府予以批评，责令改正", .assignment⟩
theorem rule_f71d83d87f9e_32 (e : Evidence) :
    applyRule check_f71d83d87f9e_32 e = result check_f71d83d87f9e_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f71d83d87f9e_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f71d83d87f9e_32.response = .yes :=
  triggered_iff check_f71d83d87f9e_32 e
example : tests check_f71d83d87f9e_32 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

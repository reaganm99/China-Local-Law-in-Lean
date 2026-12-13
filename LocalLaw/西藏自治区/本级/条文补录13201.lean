import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《西藏自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc98db5775c04
原文节选
第五十二条（节选）　被征收土地所有权人、使用权人拒不交地、搬迁的，县级以上人民政府应当作出限期交地决定或者限期搬迁决定。
完整前件与应办分支
-/
def check_b0e19c782bc7_52 : Rule :=
  ⟨"被征收土地所有权人、使用权人拒不交地、搬迁的", "县级以上人民政府应当作出限期交地决定或者限期搬迁决定", .duty⟩
theorem rule_b0e19c782bc7_52 (e : Evidence) :
    applyRule check_b0e19c782bc7_52 e = result check_b0e19c782bc7_52.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b0e19c782bc7_52.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b0e19c782bc7_52.response = .yes :=
  triggered_iff check_b0e19c782bc7_52 e
example : tests check_b0e19c782bc7_52 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc98db5775c04
原文节选
第五十四条（节选）　街道办事处依法履行相关土地管理职责的，适用本办法关于乡镇人民政府的规定。
完整前件与适用依据分支
-/
def check_b0e19c782bc7_54 : Rule :=
  ⟨"街道办事处依法履行相关土地管理职责的", "适用本办法关于乡镇人民政府的规定", .referral⟩
theorem rule_b0e19c782bc7_54 (e : Evidence) :
    applyRule check_b0e19c782bc7_54 e = result check_b0e19c782bc7_54.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b0e19c782bc7_54.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b0e19c782bc7_54.response = .yes :=
  triggered_iff check_b0e19c782bc7_54 e
example : tests check_b0e19c782bc7_54 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128142f9c54cc
原文节选
第三十九条（节选）　本办法实施前已在自治区行政区域内无偿献血的，参照本办法执行。
完整前件与适用依据分支
-/
def check_942944ab0fa6_39 : Rule :=
  ⟨"本办法实施前已在自治区行政区域内无偿献血的", "参照本办法执行", .referral⟩
theorem rule_942944ab0fa6_39 (e : Evidence) :
    applyRule check_942944ab0fa6_39 e = result check_942944ab0fa6_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_942944ab0fa6_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_942944ab0fa6_39.response = .yes :=
  triggered_iff check_942944ab0fa6_39 e
example : tests check_942944ab0fa6_39 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866cb152591
原文节选
第四十二条（节选）　县级以上人民政府统计机构对未按统计制度规定期限上报统计资料的，有权发出统计资料催报单进行催报，被催报单位逾期仍未报送统计资料的视为拒报。
完整前件与行权分支
-/
def check_e43192586c54_42 : Rule :=
  ⟨"县级以上人民政府统计机构对未按统计制度规定期限上报统计资料的", "有权发出统计资料催报单进行催报，被催报单位逾期仍未报送统计资料的视为拒报", .right⟩
theorem rule_e43192586c54_42 (e : Evidence) :
    applyRule check_e43192586c54_42 e = result check_e43192586c54_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e43192586c54_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e43192586c54_42.response = .yes :=
  triggered_iff check_e43192586c54_42 e
example : tests check_e43192586c54_42 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区实施《中华人民共和国非物质文化遗产法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2c8b832a8
原文节选
第三条（节选）　属于非物质文化遗产组成部分的实物和场所，凡属文物的，适用文物保护法律、法规的有关规定。
完整前件与适用依据分支
-/
def check_2f78473c90f6_3 : Rule :=
  ⟨"属于非物质文化遗产组成部分的实物和场所，凡属文物的", "适用文物保护法律、法规的有关规定", .referral⟩
theorem rule_2f78473c90f6_3 (e : Evidence) :
    applyRule check_2f78473c90f6_3 e = result check_2f78473c90f6_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2f78473c90f6_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2f78473c90f6_3.response = .yes :=
  triggered_iff check_2f78473c90f6_3 e
example : tests check_2f78473c90f6_3 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西藏自治区文化市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cdef1bba91868
原文节选
第五十五条（节选）　违反本条例规定擅自从事歌舞娱乐场所经营活动的，由当地人民政府文化行政主管部门、市场监督管理部门予以取缔。
完整前件与指定办理分支
-/
def check_b62d991f8e76_55 : Rule :=
  ⟨"违反本条例规定擅自从事歌舞娱乐场所经营活动的", "由当地人民政府文化行政主管部门、市场监督管理部门予以取缔", .assignment⟩
theorem rule_b62d991f8e76_55 (e : Evidence) :
    applyRule check_b62d991f8e76_55 e = result check_b62d991f8e76_55.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b62d991f8e76_55.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b62d991f8e76_55.response = .yes :=
  triggered_iff check_b62d991f8e76_55 e
example : tests check_b62d991f8e76_55 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

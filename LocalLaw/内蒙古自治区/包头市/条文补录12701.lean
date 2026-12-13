import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《包头市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056db4adc76bf
原文节选
第三条（节选）　本条例所称供水，是指公共供水、自建设施供水、管道直饮水供水（包括定点直饮水供水）和二次供水。
本法规术语与完整定义的双向比对
-/
def check_dd076b7da067_3 : Rule :=
  ⟨"供水", "公共供水、自建设施供水、管道直饮水供水（包括定点直饮水供水）和二次供水"⟩
theorem rule_dd076b7da067_3 (e : Review) :
    assess check_dd076b7da067_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_dd076b7da067_3.term = .yes ∧
      ((e.description check_dd076b7da067_3.meaning = .yes ∧ e.usage check_dd076b7da067_3.term = .no) ∨
       (e.description check_dd076b7da067_3.meaning = .no ∧ e.usage check_dd076b7da067_3.term = .yes)) :=
  conflict_iff check_dd076b7da067_3 e
example : tests check_dd076b7da067_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《包头市劳动者工资保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f46947347f
原文节选
第四十二条（节选）　本条例中所称正常劳动是指劳动者按照劳动合同的约定，在法定工作时间内提供的劳动。
本法规术语与完整定义的双向比对
-/
def check_14d503fd401a_42 : Rule :=
  ⟨"正常劳动", "劳动者按照劳动合同的约定，在法定工作时间内提供的劳动"⟩
theorem rule_14d503fd401a_42 (e : Review) :
    assess check_14d503fd401a_42 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_14d503fd401a_42.term = .yes ∧
      ((e.description check_14d503fd401a_42.meaning = .yes ∧ e.usage check_14d503fd401a_42.term = .no) ∨
       (e.description check_14d503fd401a_42.meaning = .no ∧ e.usage check_14d503fd401a_42.term = .yes)) :=
  conflict_iff check_14d503fd401a_42 e
example : tests check_14d503fd401a_42 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《包头市商业网点规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a90f16a1
原文节选
第三条（节选）　本条例所称商业网点，是指从事商品的批发、零售、仓储和餐饮、旅店、居民服务业的经营性固定场所（包括各类商品交易市场）。
本法规术语与完整定义的双向比对
-/
def check_16cacf10d39e_3 : Rule :=
  ⟨"商业网点", "从事商品的批发、零售、仓储和餐饮、旅店、居民服务业的经营性固定场所（包括各类商品交易市场）"⟩
theorem rule_16cacf10d39e_3 (e : Review) :
    assess check_16cacf10d39e_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_16cacf10d39e_3.term = .yes ∧
      ((e.description check_16cacf10d39e_3.meaning = .yes ∧ e.usage check_16cacf10d39e_3.term = .no) ∨
       (e.description check_16cacf10d39e_3.meaning = .no ∧ e.usage check_16cacf10d39e_3.term = .yes)) :=
  conflict_iff check_16cacf10d39e_3 e
example : tests check_16cacf10d39e_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文节选
第四十七条（节选）　本条例所称城市排水设施是指雨水管道、污（废）水管道、排水沟渠、泵站、污（废）水处理设施、雨水调蓄池、检查井、排放口等及其附属设施。
本法规术语与完整定义的双向比对
-/
def check_2adbdcce9b70_47 : Rule :=
  ⟨"城市排水设施", "雨水管道、污（废）水管道、排水沟渠、泵站、污（废）水处理设施、雨水调蓄池、检查井、排放口等及其附属设施"⟩
theorem rule_2adbdcce9b70_47 (e : Review) :
    assess check_2adbdcce9b70_47 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_2adbdcce9b70_47.term = .yes ∧
      ((e.description check_2adbdcce9b70_47.meaning = .yes ∧ e.usage check_2adbdcce9b70_47.term = .no) ∨
       (e.description check_2adbdcce9b70_47.meaning = .no ∧ e.usage check_2adbdcce9b70_47.term = .yes)) :=
  conflict_iff check_2adbdcce9b70_47 e
example : tests check_2adbdcce9b70_47 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文节选
第五十六条（节选）　本条例所称城市照明设施是指城市道路、桥涵范围内用于城市功能照明的供配电系统和控制管理系统的变压器、配电箱、控制箱、灯杆、灯具、地上地下管线、工作井等及其附属设施。
本法规术语与完整定义的双向比对
-/
def check_2adbdcce9b70_56 : Rule :=
  ⟨"城市照明设施", "城市道路、桥涵范围内用于城市功能照明的供配电系统和控制管理系统的变压器、配电箱、控制箱、灯杆、灯具、地上地下管线、工作井等及其附属设施"⟩
theorem rule_2adbdcce9b70_56 (e : Review) :
    assess check_2adbdcce9b70_56 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_2adbdcce9b70_56.term = .yes ∧
      ((e.description check_2adbdcce9b70_56.meaning = .yes ∧ e.usage check_2adbdcce9b70_56.term = .no) ∨
       (e.description check_2adbdcce9b70_56.meaning = .no ∧ e.usage check_2adbdcce9b70_56.term = .yes)) :=
  conflict_iff check_2adbdcce9b70_56 e
example : tests check_2adbdcce9b70_56 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《包头市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190917a9c7f0617
原文节选
第五十九条（节选）　本条例所称的学校，是指本市各级人民政府设立或者政府相关部门根据职权批准设立的普通中小学、中等职业学校、专门学校、特殊教育学校。
本法规术语与完整定义的双向比对
-/
def check_99d6c6655cee_59 : Rule :=
  ⟨"学校", "本市各级人民政府设立或者政府相关部门根据职权批准设立的普通中小学、中等职业学校、专门学校、特殊教育学校"⟩
theorem rule_99d6c6655cee_59 (e : Review) :
    assess check_99d6c6655cee_59 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_99d6c6655cee_59.term = .yes ∧
      ((e.description check_99d6c6655cee_59.meaning = .yes ∧ e.usage check_99d6c6655cee_59.term = .no) ∨
       (e.description check_99d6c6655cee_59.meaning = .no ∧ e.usage check_99d6c6655cee_59.term = .yes)) :=
  conflict_iff check_99d6c6655cee_59 e
example : tests check_99d6c6655cee_59 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《包头市湿地保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128737c3b3170
原文节选
第三条（节选）　本条例所称湿地，是指在本市行政区域内，自治区、市人民政府根据国家有关规定确认并公布的河流、湖泊、沼泽化草甸、库塘等。
本法规术语与完整定义的双向比对
-/
def check_3a11f916d54c_3 : Rule :=
  ⟨"湿地", "在本市行政区域内，自治区、市人民政府根据国家有关规定确认并公布的河流、湖泊、沼泽化草甸、库塘等"⟩
theorem rule_3a11f916d54c_3 (e : Review) :
    assess check_3a11f916d54c_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_3a11f916d54c_3.term = .yes ∧
      ((e.description check_3a11f916d54c_3.meaning = .yes ∧ e.usage check_3a11f916d54c_3.term = .no) ∨
       (e.description check_3a11f916d54c_3.meaning = .no ∧ e.usage check_3a11f916d54c_3.term = .yes)) :=
  conflict_iff check_3a11f916d54c_3 e
example : tests check_3a11f916d54c_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《包头市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056da80ac34e4
原文节选
第三条（节选）　本条例所称饮用水水源，是指用于城乡集中式供水的河流、水库、地下水井等地表水水源和地下水水源。
本法规术语与完整定义的双向比对
-/
def check_bf934df222ff_3 : Rule :=
  ⟨"饮用水水源", "用于城乡集中式供水的河流、水库、地下水井等地表水水源和地下水水源"⟩
theorem rule_bf934df222ff_3 (e : Review) :
    assess check_bf934df222ff_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_bf934df222ff_3.term = .yes ∧
      ((e.description check_bf934df222ff_3.meaning = .yes ∧ e.usage check_bf934df222ff_3.term = .no) ∨
       (e.description check_bf934df222ff_3.meaning = .no ∧ e.usage check_bf934df222ff_3.term = .yes)) :=
  conflict_iff check_bf934df222ff_3 e
example : tests check_bf934df222ff_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement

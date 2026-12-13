import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《西藏自治区公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a75d412151e
原文节选
第三条（节选）　本条例所称警务辅助人员（以下简称辅警）是指根据社会治安形势发展和公安工作实际需要，面向社会招聘，为公安机关日常运转和警务活动提供辅助支持的非人民警察身份人员。
地方用语在完整释义下的个案归类
-/
def check_07d966e92372_3 : Rule :=
  ⟨"警务辅助人员（以下简称辅警）", "根据社会治安形势发展和公安工作实际需要，面向社会招聘，为公安机关日常运转和警务活动提供辅助支持的非人民警察身份人员"⟩
theorem rule_07d966e92372_3 (e : Review) :
    assess check_07d966e92372_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_07d966e92372_3.term = .yes ∧
      ((e.description check_07d966e92372_3.meaning = .yes ∧ e.usage check_07d966e92372_3.term = .no) ∨
       (e.description check_07d966e92372_3.meaning = .no ∧ e.usage check_07d966e92372_3.term = .yes)) :=
  conflict_iff check_07d966e92372_3 e
example : tests check_07d966e92372_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《西藏自治区司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301658dc4a9d50eed
原文节选
第三条（节选）　本条例所称司法鉴定，是指在诉讼活动中鉴定人运用科学技术或者专门知识对诉讼涉及的专门性问题进行鉴别和判断并提供鉴定意见的活动，包括法医类鉴定、物证类鉴定、声像资料鉴定、环境损害类鉴定以及根据诉讼需要由国务院司法行政部门商最高人民法院、最高人民检察院确定的其他鉴定事项。
地方用语在完整释义下的个案归类
-/
def check_81acc089d611_3 : Rule :=
  ⟨"司法鉴定", "在诉讼活动中鉴定人运用科学技术或者专门知识对诉讼涉及的专门性问题进行鉴别和判断并提供鉴定意见的活动，包括法医类鉴定、物证类鉴定、声像资料鉴定、环境损害类鉴定以及根据诉讼需要由国务院司法行政部门商最高人民法院、最高人民检察院确定的其他鉴定事项"⟩
theorem rule_81acc089d611_3 (e : Review) :
    assess check_81acc089d611_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_81acc089d611_3.term = .yes ∧
      ((e.description check_81acc089d611_3.meaning = .yes ∧ e.usage check_81acc089d611_3.term = .no) ∨
       (e.description check_81acc089d611_3.meaning = .no ∧ e.usage check_81acc089d611_3.term = .yes)) :=
  conflict_iff check_81acc089d611_3 e
example : tests check_81acc089d611_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《西藏自治区拉萨南北山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda34076d47f5
原文节选
第二条（节选）　本条例所称拉萨南北山是指自治区人民政府规划确定的拉萨市、山南市（以下简称“两市”）南北山区域。
地方用语在完整释义下的个案归类
-/
def check_c480ad08e44b_2 : Rule :=
  ⟨"拉萨南北山", "自治区人民政府规划确定的拉萨市、山南市（以下简称“两市”）南北山区域"⟩
theorem rule_c480ad08e44b_2 (e : Review) :
    assess check_c480ad08e44b_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_c480ad08e44b_2.term = .yes ∧
      ((e.description check_c480ad08e44b_2.meaning = .yes ∧ e.usage check_c480ad08e44b_2.term = .no) ∨
       (e.description check_c480ad08e44b_2.meaning = .no ∧ e.usage check_c480ad08e44b_2.term = .yes)) :=
  conflict_iff check_c480ad08e44b_2 e
example : tests check_c480ad08e44b_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文节选
第二条（节选）　本条例所称民用机场，是指供民用航空器起飞、降落、滑行、停放以及进行其他活动使用的划定区域，包括附属的建筑物、装置和设施。
地方用语在完整释义下的个案归类
-/
def check_655d09f74285_2 : Rule :=
  ⟨"民用机场", "供民用航空器起飞、降落、滑行、停放以及进行其他活动使用的划定区域，包括附属的建筑物、装置和设施"⟩
theorem rule_655d09f74285_2 (e : Review) :
    assess check_655d09f74285_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_655d09f74285_2.term = .yes ∧
      ((e.description check_655d09f74285_2.meaning = .yes ∧ e.usage check_655d09f74285_2.term = .no) ∨
       (e.description check_655d09f74285_2.meaning = .no ∧ e.usage check_655d09f74285_2.term = .yes)) :=
  conflict_iff check_655d09f74285_2 e
example : tests check_655d09f74285_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《西藏自治区民用机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed80da2d3f
原文节选
第三十二条（节选）　本条例所称民用机场净空保护区域，是指为保障民用航空器起飞和降落安全，根据民用机场净空障碍物限制图要求划定的空间范围。
地方用语在完整释义下的个案归类
-/
def check_655d09f74285_32 : Rule :=
  ⟨"民用机场净空保护区域", "为保障民用航空器起飞和降落安全，根据民用机场净空障碍物限制图要求划定的空间范围"⟩
theorem rule_655d09f74285_32 (e : Review) :
    assess check_655d09f74285_32 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_655d09f74285_32.term = .yes ∧
      ((e.description check_655d09f74285_32.meaning = .yes ∧ e.usage check_655d09f74285_32.term = .no) ∨
       (e.description check_655d09f74285_32.meaning = .no ∧ e.usage check_655d09f74285_32.term = .yes)) :=
  conflict_iff check_655d09f74285_32 e
example : tests check_655d09f74285_32 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《西藏自治区见义勇为人员表彰奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d483b7081
原文节选
第三条（节选）　本条例所称见义勇为人员，是指在法定职责、特定义务之外，为保护国家利益、社会公共利益或者他人的人身、财产安全，同正在发生的违法犯罪行为作斗争或者实施救人、抢险、救灾等行为的公民。
地方用语在完整释义下的个案归类
-/
def check_9964549933cd_3 : Rule :=
  ⟨"见义勇为人员", "在法定职责、特定义务之外，为保护国家利益、社会公共利益或者他人的人身、财产安全，同正在发生的违法犯罪行为作斗争或者实施救人、抢险、救灾等行为的公民"⟩
theorem rule_9964549933cd_3 (e : Review) :
    assess check_9964549933cd_3 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_9964549933cd_3.term = .yes ∧
      ((e.description check_9964549933cd_3.meaning = .yes ∧ e.usage check_9964549933cd_3.term = .no) ∨
       (e.description check_9964549933cd_3.meaning = .no ∧ e.usage check_9964549933cd_3.term = .yes)) :=
  conflict_iff check_9964549933cd_3 e
example : tests check_9964549933cd_3 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《西藏自治区财政监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801b914433c
原文节选
第二条（节选）　本条例所称财政监督是指自治区各级人民政府财政部门（以下简称财政部门）依法对国家机关、企业、事业单位、社会团体及其他组织和个人涉及财政预算内外收支、财务收支、国有资产等事项所进行的监督。
地方用语在完整释义下的个案归类
-/
def check_0ca0e597db78_2 : Rule :=
  ⟨"财政监督", "自治区各级人民政府财政部门（以下简称财政部门）依法对国家机关、企业、事业单位、社会团体及其他组织和个人涉及财政预算内外收支、财务收支、国有资产等事项所进行的监督"⟩
theorem rule_0ca0e597db78_2 (e : Review) :
    assess check_0ca0e597db78_2 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_0ca0e597db78_2.term = .yes ∧
      ((e.description check_0ca0e597db78_2.meaning = .yes ∧ e.usage check_0ca0e597db78_2.term = .no) ∨
       (e.description check_0ca0e597db78_2.meaning = .no ∧ e.usage check_0ca0e597db78_2.term = .yes)) :=
  conflict_iff check_0ca0e597db78_2 e
example : tests check_0ca0e597db78_2 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement

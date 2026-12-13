import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《浙江省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92e0b4017ca1d191ef0574
原文节选
第四十七条（节选）　本条例所称的中医医疗机构，包括中医医院、中西医结合医院、民族医医院、中医门诊部、中西医结合门诊部、民族医门诊部、中医诊所、中西医结合诊所、民族医诊所等。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_baf7d672ccde_47 : Rule := ⟨"中医医疗机构", "中医医院、中西医结合医院、民族医医院、中医门诊部、中西医结合门诊部、民族医门诊部、中医诊所、中西医结合诊所、民族医诊所等"⟩
def included_baf7d672ccde_47 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_baf7d672ccde_47.term = .yes ∧
  r.description check_baf7d672ccde_47.meaning = .yes
theorem rule_baf7d672ccde_47 (r : Review) (h : included_baf7d672ccde_47 r) :
    assess check_baf7d672ccde_47 r = .conflict ↔ r.usage check_baf7d672ccde_47.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_baf7d672ccde_47 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_baf7d672ccde_47 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《浙江省促进长三角生态绿色一体化发展示范区高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019647e6506b13d3
原文节选
第六十四条（节选）　示范区先行启动区范围包括青浦区金泽镇、朱家角镇，吴江区黎里镇，嘉善县西塘镇、姚庄镇。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_e6b96dfa6709_64 : Rule := ⟨"示范区先行启动区范围", "青浦区金泽镇、朱家角镇，吴江区黎里镇，嘉善县西塘镇、姚庄镇"⟩
def included_e6b96dfa6709_64 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_e6b96dfa6709_64.term = .yes ∧
  r.description check_e6b96dfa6709_64.meaning = .yes
theorem rule_e6b96dfa6709_64 (r : Review) (h : included_e6b96dfa6709_64 r) :
    assess check_e6b96dfa6709_64 r = .conflict ↔ r.usage check_e6b96dfa6709_64.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_e6b96dfa6709_64 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_e6b96dfa6709_64 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《浙江省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ce30e5fa70c6
原文节选
第四十四条（节选）　本条例所称的拖拉机，包括轮式拖拉机、手扶拖拉机、履带拖拉机、轮式拖拉机运输机组、手扶拖拉机运输机组。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_a49a5e793ab8_44 : Rule := ⟨"拖拉机", "轮式拖拉机、手扶拖拉机、履带拖拉机、轮式拖拉机运输机组、手扶拖拉机运输机组"⟩
def included_a49a5e793ab8_44 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_a49a5e793ab8_44.term = .yes ∧
  r.description check_a49a5e793ab8_44.meaning = .yes
theorem rule_a49a5e793ab8_44 (r : Review) (h : included_a49a5e793ab8_44 r) :
    assess check_a49a5e793ab8_44 r = .conflict ↔ r.usage check_a49a5e793ab8_44.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_a49a5e793ab8_44 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_a49a5e793ab8_44 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《浙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a599bec0fd0
原文节选
第二十二条（节选）　备案内容包括调入动物、动物产品的种类、数量、产地、用途、入省路线、接收单位等。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_9948e00ffb02_22 : Rule := ⟨"备案内容", "调入动物、动物产品的种类、数量、产地、用途、入省路线、接收单位等"⟩
def included_9948e00ffb02_22 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_9948e00ffb02_22.term = .yes ∧
  r.description check_9948e00ffb02_22.meaning = .yes
theorem rule_9948e00ffb02_22 (r : Review) (h : included_9948e00ffb02_22 r) :
    assess check_9948e00ffb02_22 r = .conflict ↔ r.usage check_9948e00ffb02_22.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_9948e00ffb02_22 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_9948e00ffb02_22 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《浙江省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d49faef81488
原文节选
第五十八条（节选）　支付比例，是指职工基本医疗保险统筹基金、城乡居民基本医疗保险基金或者大病保险资金对符合其支付范围的费用支付设定的具体比例。
条内完整释义与用语一致性
-/
def check_52971fd3a364_58 : Rule :=
  ⟨"支付比例", "职工基本医疗保险统筹基金、城乡居民基本医疗保险基金或者大病保险资金对符合其支付范围的费用支付设定的具体比例"⟩
theorem rule_52971fd3a364_58 (e : Review) :
    assess check_52971fd3a364_58 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_52971fd3a364_58.term = .yes ∧
      ((e.description check_52971fd3a364_58.meaning = .yes ∧ e.usage check_52971fd3a364_58.term = .no) ∨
       (e.description check_52971fd3a364_58.meaning = .no ∧ e.usage check_52971fd3a364_58.term = .yes)) :=
  conflict_iff check_52971fd3a364_58 e
example : tests check_52971fd3a364_58 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《浙江省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcda7c9e928fd
原文节选
第十一条（节选）　专项规划是指导特定领域发展、布局重大工程项目、合理配置公共资源、引导社会资本投向、制定相关政策的重要依据。
条内完整释义与用语一致性
-/
def check_df5b44209454_11 : Rule :=
  ⟨"专项规划", "导特定领域发展、布局重大工程项目、合理配置公共资源、引导社会资本投向、制定相关政策的重要依据"⟩
theorem rule_df5b44209454_11 (e : Review) :
    assess check_df5b44209454_11 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_df5b44209454_11.term = .yes ∧
      ((e.description check_df5b44209454_11.meaning = .yes ∧ e.usage check_df5b44209454_11.term = .no) ∨
       (e.description check_df5b44209454_11.meaning = .no ∧ e.usage check_df5b44209454_11.term = .yes)) :=
  conflict_iff check_df5b44209454_11 e
example : tests check_df5b44209454_11 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《浙江省建筑业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861ab1920c2
原文节选
第二十八条（节选）　建筑业中介服务机构包括建设工程造价咨询机构、招标代理机构、施工图设计文件审查机构、监理机构和质量检测机构。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_f1f575bc8621_28 : Rule := ⟨"建筑业中介服务机构", "建设工程造价咨询机构、招标代理机构、施工图设计文件审查机构、监理机构和质量检测机构"⟩
def included_f1f575bc8621_28 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_f1f575bc8621_28.term = .yes ∧
  r.description check_f1f575bc8621_28.meaning = .yes
theorem rule_f1f575bc8621_28 (r : Review) (h : included_f1f575bc8621_28 r) :
    assess check_f1f575bc8621_28 r = .conflict ↔ r.usage check_f1f575bc8621_28.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_f1f575bc8621_28 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_f1f575bc8621_28 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《浙江省河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdaae3d5a75cc
原文节选
第三条（节选）　本条例所称河湖，包括江河、溪流、人工水道、湖泊、水库、山塘，以及列入河湖名录的池塘、塘坝等水体。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_0f4c5c2f849f_3 : Rule := ⟨"河湖", "江河、溪流、人工水道、湖泊、水库、山塘，以及列入河湖名录的池塘、塘坝等水体"⟩
def included_0f4c5c2f849f_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_0f4c5c2f849f_3.term = .yes ∧
  r.description check_0f4c5c2f849f_3.meaning = .yes
theorem rule_0f4c5c2f849f_3 (r : Review) (h : included_0f4c5c2f849f_3 r) :
    assess check_0f4c5c2f849f_3 r = .conflict ↔ r.usage check_0f4c5c2f849f_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_0f4c5c2f849f_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_0f4c5c2f849f_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

end LocalLaw.Supplement

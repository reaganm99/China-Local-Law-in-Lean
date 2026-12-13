import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第九条（节选）　不动产单元是指权属界线封闭且具有独立使用价值的空间，具有唯一编码。
条内完整释义与用语一致性
-/
def check_4b6702646b86_9 : Rule :=
  ⟨"不动产单元", "权属界线封闭且具有独立使用价值的空间，具有唯一编码"⟩
theorem rule_4b6702646b86_9 (e : Review) :
    assess check_4b6702646b86_9 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_4b6702646b86_9.term = .yes ∧
      ((e.description check_4b6702646b86_9.meaning = .yes ∧ e.usage check_4b6702646b86_9.term = .no) ∨
       (e.description check_4b6702646b86_9.meaning = .no ∧ e.usage check_4b6702646b86_9.term = .yes)) :=
  conflict_iff check_4b6702646b86_9 e
example : tests check_4b6702646b86_9 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第一百零八条（节选）　本条例所称不动产权属证书，包括实行不动产统一登记前颁发的房屋所有权证、土地使用权证、宅基地使用权证、土地承包经营权证、海域使用权证、林权证、他项权利证书等，以及实行不动产统一登记后颁发的不动产权证书和不动产登记证明。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_4b6702646b86_108 : Rule := ⟨"不动产权属证书", "实行不动产统一登记前颁发的房屋所有权证、土地使用权证、宅基地使用权证、土地承包经营权证、海域使用权证、林权证、他项权利证书等，以及实行不动产统一登记后颁发的不动产权证书和不动产登记证明"⟩
def included_4b6702646b86_108 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_4b6702646b86_108.term = .yes ∧
  r.description check_4b6702646b86_108.meaning = .yes
theorem rule_4b6702646b86_108 (r : Review) (h : included_4b6702646b86_108 r) :
    assess check_4b6702646b86_108 r = .conflict ↔ r.usage check_4b6702646b86_108.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_4b6702646b86_108 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_4b6702646b86_108 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《江苏省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749a06ea2403e4
原文节选
第七十六条（节选）　本条例所称中医医疗机构，包括中医医院、中西医结合医院、民族医医院、中医门诊部、中西医结合门诊部、民族医门诊部、中医诊所、中医综合诊所、民族医诊所等。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_ce5961234a58_76 : Rule := ⟨"中医医疗机构", "中医医院、中西医结合医院、民族医医院、中医门诊部、中西医结合门诊部、民族医门诊部、中医诊所、中医综合诊所、民族医诊所等"⟩
def included_ce5961234a58_76 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_ce5961234a58_76.term = .yes ∧
  r.description check_ce5961234a58_76.meaning = .yes
theorem rule_ce5961234a58_76 (r : Review) (h : included_ce5961234a58_76 r) :
    assess check_ce5961234a58_76 r = .conflict ↔ r.usage check_ce5961234a58_76.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_ce5961234a58_76 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_ce5961234a58_76 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《江苏省农业综合开发管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bb53ae0cc5
原文节选
第八条（节选）　农业综合开发项目包括国家和省级农业综合开发项目。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_10687ce7411d_8 : Rule := ⟨"农业综合开发项目", "国家和省级农业综合开发项目"⟩
def included_10687ce7411d_8 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_10687ce7411d_8.term = .yes ∧
  r.description check_10687ce7411d_8.meaning = .yes
theorem rule_10687ce7411d_8 (r : Review) (h : included_10687ce7411d_8 r) :
    assess check_10687ce7411d_8 r = .conflict ↔ r.usage check_10687ce7411d_8.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_10687ce7411d_8 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_10687ce7411d_8 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《江苏省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c97ced31e29c5
原文节选
第六十三条（节选）　农产品收购，是指直接向农产品生产者购买农产品的行为。
条内完整释义与用语一致性
-/
def check_712c51b3bf79_63 : Rule :=
  ⟨"农产品收购", "直接向农产品生产者购买农产品的行为"⟩
theorem rule_712c51b3bf79_63 (e : Review) :
    assess check_712c51b3bf79_63 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_712c51b3bf79_63.term = .yes ∧
      ((e.description check_712c51b3bf79_63.meaning = .yes ∧ e.usage check_712c51b3bf79_63.term = .no) ∨
       (e.description check_712c51b3bf79_63.meaning = .no ∧ e.usage check_712c51b3bf79_63.term = .yes)) :=
  conflict_iff check_712c51b3bf79_63 e
example : tests check_712c51b3bf79_63 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《江苏省农村水利条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d0784e0c4754
原文节选
第六十一条（节选）　本条例所称农村水利工程，包括农村河道、农田水利、农村供水等工程以及为改善农村水环境所修建的工程。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_f9e081984c0b_61 : Rule := ⟨"农村水利工程", "农村河道、农田水利、农村供水等工程以及为改善农村水环境所修建的工程"⟩
def included_f9e081984c0b_61 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_f9e081984c0b_61.term = .yes ∧
  r.description check_f9e081984c0b_61.meaning = .yes
theorem rule_f9e081984c0b_61 (r : Review) (h : included_f9e081984c0b_61 r) :
    assess check_f9e081984c0b_61 r = .conflict ↔ r.usage check_f9e081984c0b_61.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_f9e081984c0b_61 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_f9e081984c0b_61 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《江苏省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166a39a0ea6067e
原文节选
第三条（节选）　本条例所称地方志，包括以县级以上行政区域名称冠名的地方志书、地方综合年鉴。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_d1b8ff1eb0d5_3 : Rule := ⟨"地方志", "以县级以上行政区域名称冠名的地方志书、地方综合年鉴"⟩
def included_d1b8ff1eb0d5_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_d1b8ff1eb0d5_3.term = .yes ∧
  r.description check_d1b8ff1eb0d5_3.meaning = .yes
theorem rule_d1b8ff1eb0d5_3 (r : Review) (h : included_d1b8ff1eb0d5_3 r) :
    assess check_d1b8ff1eb0d5_3 r = .conflict ↔ r.usage check_d1b8ff1eb0d5_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_d1b8ff1eb0d5_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_d1b8ff1eb0d5_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《江苏省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bb03311b48a8
原文节选
第四条（节选）　生产经营单位的主要负责人包括法定代表人、实际控制人以及对本单位生产经营负有最高管理权、决策权的其他人员。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_003a0d56f5bc_4 : Rule := ⟨"生产经营单位的主要负责人", "法定代表人、实际控制人以及对本单位生产经营负有最高管理权、决策权的其他人员"⟩
def included_003a0d56f5bc_4 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_003a0d56f5bc_4.term = .yes ∧
  r.description check_003a0d56f5bc_4.meaning = .yes
theorem rule_003a0d56f5bc_4 (r : Review) (h : included_003a0d56f5bc_4 r) :
    assess check_003a0d56f5bc_4 r = .conflict ↔ r.usage check_003a0d56f5bc_4.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_003a0d56f5bc_4 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_003a0d56f5bc_4 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《江苏省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818f73ab237679
原文节选
第二十条（节选）　婴幼儿保健主要内容包括新生儿保健、零岁至六岁儿童健康管理和残疾筛查、托儿所和幼儿园儿童卫生保健以及影响婴幼儿身心健康的常见病、多发病和重大疾病防治。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_74545fd0383b_20 : Rule := ⟨"婴幼儿保健主要内容", "新生儿保健、零岁至六岁儿童健康管理和残疾筛查、托儿所和幼儿园儿童卫生保健以及影响婴幼儿身心健康的常见病、多发病和重大疾病防治"⟩
def included_74545fd0383b_20 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_74545fd0383b_20.term = .yes ∧
  r.description check_74545fd0383b_20.meaning = .yes
theorem rule_74545fd0383b_20 (r : Review) (h : included_74545fd0383b_20 r) :
    assess check_74545fd0383b_20 r = .conflict ↔ r.usage check_74545fd0383b_20.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_74545fd0383b_20 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_74545fd0383b_20 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《江苏省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f9f1044f99
原文节选
第八条（节选）　公开招标，是指招标人以招标公告的方式邀请不特定的法人、非法人组织或者自然人投标。
条内完整释义与用语一致性
-/
def check_1f012bf1d8d5_8 : Rule :=
  ⟨"公开招标", "招标人以招标公告的方式邀请不特定的法人、非法人组织或者自然人投标"⟩
theorem rule_1f012bf1d8d5_8 (e : Review) :
    assess check_1f012bf1d8d5_8 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_1f012bf1d8d5_8.term = .yes ∧
      ((e.description check_1f012bf1d8d5_8.meaning = .yes ∧ e.usage check_1f012bf1d8d5_8.term = .no) ∨
       (e.description check_1f012bf1d8d5_8.meaning = .no ∧ e.usage check_1f012bf1d8d5_8.term = .yes)) :=
  conflict_iff check_1f012bf1d8d5_8 e
example : tests check_1f012bf1d8d5_8 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《江苏省民用航空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825f0a06862
原文节选
第六十五条（节选）　运输机场是指为从事旅客、货物运输等公共航空运输活动的民用航空器提供起飞、降落等服务的机场。
条内完整释义与用语一致性
-/
def check_7995fee0d640_65 : Rule :=
  ⟨"运输机场", "为从事旅客、货物运输等公共航空运输活动的民用航空器提供起飞、降落等服务的机场"⟩
theorem rule_7995fee0d640_65 (e : Review) :
    assess check_7995fee0d640_65 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_7995fee0d640_65.term = .yes ∧
      ((e.description check_7995fee0d640_65.meaning = .yes ∧ e.usage check_7995fee0d640_65.term = .no) ∨
       (e.description check_7995fee0d640_65.meaning = .no ∧ e.usage check_7995fee0d640_65.term = .yes)) :=
  conflict_iff check_7995fee0d640_65 e
example : tests check_7995fee0d640_65 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《江苏省粮食流通条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c26e57f2101
原文节选
第九条（节选）　粮食经营是指自然人、法人和非法人组织从事的粮食收购、储存、运输、加工和销售等经营活动。
条内完整释义与用语一致性
-/
def check_41ab8e815aa6_9 : Rule :=
  ⟨"粮食经营", "自然人、法人和非法人组织从事的粮食收购、储存、运输、加工和销售等经营活动"⟩
theorem rule_41ab8e815aa6_9 (e : Review) :
    assess check_41ab8e815aa6_9 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_41ab8e815aa6_9.term = .yes ∧
      ((e.description check_41ab8e815aa6_9.meaning = .yes ∧ e.usage check_41ab8e815aa6_9.term = .no) ∨
       (e.description check_41ab8e815aa6_9.meaning = .no ∧ e.usage check_41ab8e815aa6_9.term = .yes)) :=
  conflict_iff check_41ab8e815aa6_9 e
example : tests check_41ab8e815aa6_9 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文节选
第七十九条（节选）　食用农产品集中交易市场，是指销售食用农产品的批发市场和零售市场（含农贸市场等集中零售市场）。
条内完整释义与用语一致性
-/
def check_62d68ff1a1b0_79 : Rule :=
  ⟨"食用农产品集中交易市场", "销售食用农产品的批发市场和零售市场（含农贸市场等集中零售市场）"⟩
theorem rule_62d68ff1a1b0_79 (e : Review) :
    assess check_62d68ff1a1b0_79 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_62d68ff1a1b0_79.term = .yes ∧
      ((e.description check_62d68ff1a1b0_79.meaning = .yes ∧ e.usage check_62d68ff1a1b0_79.term = .no) ∨
       (e.description check_62d68ff1a1b0_79.meaning = .no ∧ e.usage check_62d68ff1a1b0_79.term = .yes)) :=
  conflict_iff check_62d68ff1a1b0_79 e
example : tests check_62d68ff1a1b0_79 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement

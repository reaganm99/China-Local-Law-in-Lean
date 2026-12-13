import LocalLaw.LocalDefinitions

/- 仅检查本地定义与个案用语的一致性。按引文限定的法规、章、条或款核对用语范围。
完整释义中的限定、开放列举、共同条件、其他款项和例外须先在外部逐一核实。
确证不符合全部释义所界定的范围时才填否定。资料不足保留待核，不以个案称谓反推事实。
这里不能单独决定实体权利义务。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalDefinitions

/- 《贵州省传统村落保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05aef128c5fb6
原文节选
第五十一条（节选）　本条例所称传统建筑，包括不可移动文物中的建筑物或者构筑物，历史文化名村中的历史建筑和其他具有一定建成历史，能够反映特定时期历史风貌和地方特色的建筑物或者构筑物。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_bc7c48a1e45f_51 : Rule := ⟨"传统建筑", "不可移动文物中的建筑物或者构筑物，历史文化名村中的历史建筑和其他具有一定建成历史，能够反映特定时期历史风貌和地方特色的建筑物或者构筑物"⟩
def included_bc7c48a1e45f_51 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_bc7c48a1e45f_51.term = .yes ∧
  r.description check_bc7c48a1e45f_51.meaning = .yes
theorem rule_bc7c48a1e45f_51 (r : Review) (h : included_bc7c48a1e45f_51 r) :
    assess check_bc7c48a1e45f_51 r = .conflict ↔ r.usage check_bc7c48a1e45f_51.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_bc7c48a1e45f_51 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_bc7c48a1e45f_51 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第十二条（节选）　扶贫对象是指符合国家扶贫标准的贫困人口。
条内完整释义与用语一致性
-/
def check_fbfe4831ebdb_12 : Rule :=
  ⟨"扶贫对象", "符合国家扶贫标准的贫困人口"⟩
theorem rule_fbfe4831ebdb_12 (e : Review) :
    assess check_fbfe4831ebdb_12 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_fbfe4831ebdb_12.term = .yes ∧
      ((e.description check_fbfe4831ebdb_12.meaning = .yes ∧ e.usage check_fbfe4831ebdb_12.term = .no) ∨
       (e.description check_fbfe4831ebdb_12.meaning = .no ∧ e.usage check_fbfe4831ebdb_12.term = .yes)) :=
  conflict_iff check_fbfe4831ebdb_12 e
example : tests check_fbfe4831ebdb_12 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《贵州省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1406ca4157fb
原文节选
第五条（节选）　宗教活动场所是指经依法设立和登记，供信教公民进行宗教活动的寺院、宫观、清真寺、教堂（以下简称寺观教堂）和其他固定宗教活动处所（以下简称其他固定处所）。
条内完整释义与用语一致性
-/
def check_5ca8e990f689_5 : Rule :=
  ⟨"宗教活动场所", "经依法设立和登记，供信教公民进行宗教活动的寺院、宫观、清真寺、教堂（以下简称寺观教堂）和其他固定宗教活动处所（以下简称其他固定处所）"⟩
theorem rule_5ca8e990f689_5 (e : Review) :
    assess check_5ca8e990f689_5 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_5ca8e990f689_5.term = .yes ∧
      ((e.description check_5ca8e990f689_5.meaning = .yes ∧ e.usage check_5ca8e990f689_5.term = .no) ∨
       (e.description check_5ca8e990f689_5.meaning = .no ∧ e.usage check_5ca8e990f689_5.term = .yes)) :=
  conflict_iff check_5ca8e990f689_5 e
example : tests check_5ca8e990f689_5 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《贵州省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c64181a76716
原文节选
第十一条（节选）　广播电视台（站）是指制作、播放广播电视节目的广播电台、电视台、广播站、乡镇广播电视站等机构。
条内完整释义与用语一致性
-/
def check_375899f30040_11 : Rule :=
  ⟨"广播电视台（站）", "制作、播放广播电视节目的广播电台、电视台、广播站、乡镇广播电视站等机构"⟩
theorem rule_375899f30040_11 (e : Review) :
    assess check_375899f30040_11 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_375899f30040_11.term = .yes ∧
      ((e.description check_375899f30040_11.meaning = .yes ∧ e.usage check_375899f30040_11.term = .no) ∨
       (e.description check_375899f30040_11.meaning = .no ∧ e.usage check_375899f30040_11.term = .yes)) :=
  conflict_iff check_375899f30040_11 e
example : tests check_375899f30040_11 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《贵州省政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2d697f7d712b
原文节选
第三条（节选）　政务服务事项包括行政权力事项和公共服务事项。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_8c04426c8c57_3 : Rule := ⟨"政务服务事项", "行政权力事项和公共服务事项"⟩
def included_8c04426c8c57_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_8c04426c8c57_3.term = .yes ∧
  r.description check_8c04426c8c57_3.meaning = .yes
theorem rule_8c04426c8c57_3 (r : Review) (h : included_8c04426c8c57_3 r) :
    assess check_8c04426c8c57_3 r = .conflict ↔ r.usage check_8c04426c8c57_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_8c04426c8c57_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_8c04426c8c57_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《贵州省数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019159fd59ef1762
原文节选
第十八条（节选）　数据流通交易主体包括参与数据流通交易的数据来源者、数据处理者等自然人、法人和非法人组织。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_10153274ecca_18 : Rule := ⟨"数据流通交易主体", "参与数据流通交易的数据来源者、数据处理者等自然人、法人和非法人组织"⟩
def included_10153274ecca_18 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_10153274ecca_18.term = .yes ∧
  r.description check_10153274ecca_18.meaning = .yes
theorem rule_10153274ecca_18 (r : Review) (h : included_10153274ecca_18 r) :
    assess check_10153274ecca_18 r = .conflict ↔ r.usage check_10153274ecca_18.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_10153274ecca_18 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_10153274ecca_18 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《贵州省林地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116caa8d163f
原文节选
第三条（节选）　本条例所称的林地，包括郁闭度零点二以上的乔木林地以及竹林地、灌木林地、疏林地、采伐迹地、火烧迹地、未成林造林地、苗圃地和经县级以上人民政府批准的林业发展规划的宜林荒山荒地。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_8c6fef6b2cdb_3 : Rule := ⟨"林地", "郁闭度零点二以上的乔木林地以及竹林地、灌木林地、疏林地、采伐迹地、火烧迹地、未成林造林地、苗圃地和经县级以上人民政府批准的林业发展规划的宜林荒山荒地"⟩
def included_8c6fef6b2cdb_3 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_8c6fef6b2cdb_3.term = .yes ∧
  r.description check_8c6fef6b2cdb_3.meaning = .yes
theorem rule_8c6fef6b2cdb_3 (r : Review) (h : included_8c6fef6b2cdb_3 r) :
    assess check_8c6fef6b2cdb_3 r = .conflict ↔ r.usage check_8c6fef6b2cdb_3.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_8c6fef6b2cdb_3 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_8c6fef6b2cdb_3 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《贵州省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5b9fcb974164
原文节选
第三十九条（节选）　“一张网”是指将辖区划分为综合网格和专属网格，配备网格长、网格员，整合各方力量，服务网格辖区群众。
条内完整释义与用语一致性
-/
def check_5c30ecbae853_39 : Rule :=
  ⟨"“一张网”", "将辖区划分为综合网格和专属网格，配备网格长、网格员，整合各方力量，服务网格辖区群众"⟩
theorem rule_5c30ecbae853_39 (e : Review) :
    assess check_5c30ecbae853_39 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_5c30ecbae853_39.term = .yes ∧
      ((e.description check_5c30ecbae853_39.meaning = .yes ∧ e.usage check_5c30ecbae853_39.term = .no) ∨
       (e.description check_5c30ecbae853_39.meaning = .no ∧ e.usage check_5c30ecbae853_39.term = .yes)) :=
  conflict_iff check_5c30ecbae853_39 e
example : tests check_5c30ecbae853_39 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

/- 《贵州省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=ff8081818626704f01862e94d38d1e97
原文节选
第二十条（节选）　科协的经费来源包括财政拨款、资助、捐赠、会费、科协兴办的事业所得收入和其他收入。
列明范围的单向归入
-/
-- 只核对从明示范围到术语的归入。若不在列举中，仍可依据其他条款另核。
def check_bd5939e331e1_20 : Rule := ⟨"科协的经费来源", "财政拨款、资助、捐赠、会费、科协兴办的事业所得收入和其他收入"⟩
def included_bd5939e331e1_20 (r : Review) : Prop :=
  r.sameVersion = true ∧ r.sameObject = true ∧ r.applies check_bd5939e331e1_20.term = .yes ∧
  r.description check_bd5939e331e1_20.meaning = .yes
theorem rule_bd5939e331e1_20 (r : Review) (h : included_bd5939e331e1_20 r) :
    assess check_bd5939e331e1_20 r = .conflict ↔ r.usage check_bd5939e331e1_20.term = .no := by
  obtain ⟨v, obj, ctx, inside⟩ := h
  rw [conflict_iff]
  simp [v, obj, ctx, inside]
example : included_bd5939e331e1_20 ⟨true, true, fun _ => .yes, fun _ => .yes, fun _ => .no⟩ := by
  exact ⟨rfl, rfl, rfl, rfl⟩
example : ¬ included_bd5939e331e1_20 ⟨false, true, fun _ => .yes, fun _ => .yes, fun _ => .yes⟩ := by
  intro h
  cases h.1

/- 《贵州省长征国家文化公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd480b017ce913fb633634
原文节选
第二十一条（节选）　主题展示区是指管控保护区以及邻近的周边区域。
条内完整释义与用语一致性
-/
def check_19b0f537fac5_21 : Rule :=
  ⟨"主题展示区", "管控保护区以及邻近的周边区域"⟩
theorem rule_19b0f537fac5_21 (e : Review) :
    assess check_19b0f537fac5_21 e = .conflict ↔ e.sameVersion = true ∧ e.sameObject = true ∧
      e.applies check_19b0f537fac5_21.term = .yes ∧
      ((e.description check_19b0f537fac5_21.meaning = .yes ∧ e.usage check_19b0f537fac5_21.term = .no) ∨
       (e.description check_19b0f537fac5_21.meaning = .no ∧ e.usage check_19b0f537fac5_21.term = .yes)) :=
  conflict_iff check_19b0f537fac5_21 e
example : tests check_19b0f537fac5_21 =
    [.confirmedIn, .confirmedOut, .includeCase, .excludeCase, .conflict, .conflict, .pending,
     .pending, .pending, .outside, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement

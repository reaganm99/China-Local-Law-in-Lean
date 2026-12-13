import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《齐齐哈尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a33f753b4890
原文节选
第四条（节选）　立法应当适应改革需要，
正向行为及其限定核对
-/
def check_10332f7df3b4_4 : Rule :=
  ⟨"立法", .duty, none, "适应", "改革需要"⟩
theorem rule_10332f7df3b4_4 (e : Evidence) :
    review check_10332f7df3b4_4 e = .fulfilled ∨ review check_10332f7df3b4_4 e = .exercised ∨
      review check_10332f7df3b4_4 e = .prohibited ↔ occurred check_10332f7df3b4_4 e :=
  event_iff check_10332f7df3b4_4 e
example : tests check_10332f7df3b4_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《齐齐哈尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a33f753b4890
原文节选
第五条（节选）　立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_10332f7df3b4_5 : Rule :=
  ⟨"立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_10332f7df3b4_5 (e : Evidence) :
    review check_10332f7df3b4_5 e = .fulfilled ∨ review check_10332f7df3b4_5 e = .exercised ∨
      review check_10332f7df3b4_5 e = .prohibited ↔ occurred check_10332f7df3b4_5 e :=
  event_iff check_10332f7df3b4_5 e
example : tests check_10332f7df3b4_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《齐齐哈尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a33f753b4890
原文节选
第六条（节选）　立法应当体现人民意志，
正向行为及其限定核对
-/
def check_10332f7df3b4_6 : Rule :=
  ⟨"立法", .duty, none, "体现", "人民意志"⟩
theorem rule_10332f7df3b4_6 (e : Evidence) :
    review check_10332f7df3b4_6 e = .fulfilled ∨ review check_10332f7df3b4_6 e = .exercised ∨
      review check_10332f7df3b4_6 e = .prohibited ↔ occurred check_10332f7df3b4_6 e :=
  event_iff check_10332f7df3b4_6 e
example : tests check_10332f7df3b4_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《齐齐哈尔市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a33f753b4890
原文节选
第九条（节选）　立法经费应当列入财政预算。
正向行为及其限定核对
-/
def check_10332f7df3b4_9 : Rule :=
  ⟨"立法经费", .duty, none, "列入", "财政预算"⟩
theorem rule_10332f7df3b4_9 (e : Evidence) :
    review check_10332f7df3b4_9 e = .fulfilled ∨ review check_10332f7df3b4_9 e = .exercised ∨
      review check_10332f7df3b4_9 e = .prohibited ↔ occurred check_10332f7df3b4_9 e :=
  event_iff check_10332f7df3b4_9 e
example : tests check_10332f7df3b4_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《齐齐哈尔市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4acf8e12c02
原文节选
第十一条（节选）　从事再生资源回收经营活动的单位和个人，应当符合市场主体登记条件，
正向行为及其限定核对
-/
def check_e06515dc428c_11 : Rule :=
  ⟨"从事再生资源回收经营活动的单位和个人，", .duty, none, "符合", "市场主体登记条件"⟩
theorem rule_e06515dc428c_11 (e : Evidence) :
    review check_e06515dc428c_11 e = .fulfilled ∨ review check_e06515dc428c_11 e = .exercised ∨
      review check_e06515dc428c_11 e = .prohibited ↔ occurred check_e06515dc428c_11 e :=
  event_iff check_e06515dc428c_11 e
example : tests check_e06515dc428c_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《齐齐哈尔市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4acf8e12c02
原文节选
第二十六条（节选）　生产企业设计、生产产品和包装物，应当提高原材料的利用效率，
正向行为及其限定核对
-/
def check_e06515dc428c_26 : Rule :=
  ⟨"生产企业设计、生产产品和包装物，", .duty, none, "提高", "原材料的利用效率"⟩
theorem rule_e06515dc428c_26 (e : Evidence) :
    review check_e06515dc428c_26 e = .fulfilled ∨ review check_e06515dc428c_26 e = .exercised ∨
      review check_e06515dc428c_26 e = .prohibited ↔ occurred check_e06515dc428c_26 e :=
  event_iff check_e06515dc428c_26 e
example : tests check_e06515dc428c_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《齐齐哈尔市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f4acf8e12c02
原文节选
第二十八条（节选）　同等条件下，政府采购应当优先选择再生资源综合利用产品。
正向行为及其限定核对
-/
def check_e06515dc428c_28 : Rule :=
  ⟨"同等条件下，政府采购", .duty, (some "优先"), "选择", "再生资源综合利用产品"⟩
theorem rule_e06515dc428c_28 (e : Evidence) :
    review check_e06515dc428c_28 e = .fulfilled ∨ review check_e06515dc428c_28 e = .exercised ∨
      review check_e06515dc428c_28 e = .prohibited ↔ occurred check_e06515dc428c_28 e :=
  event_iff check_e06515dc428c_28 e
example : tests check_e06515dc428c_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《齐齐哈尔市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bd7235cf9
原文节选
第二十三条（节选）　农业技术推广重点项目应当列入市、县（市）区人民政府的工作计划，
正向行为及其限定核对
-/
def check_d819d76c342a_23 : Rule :=
  ⟨"农业技术推广重点项目", .duty, none, "列入", "市、县（市）区人民政府的工作计划"⟩
theorem rule_d819d76c342a_23 (e : Evidence) :
    review check_d819d76c342a_23 e = .fulfilled ∨ review check_d819d76c342a_23 e = .exercised ∨
      review check_d819d76c342a_23 e = .prohibited ↔ occurred check_d819d76c342a_23 e :=
  event_iff check_d819d76c342a_23 e
example : tests check_d819d76c342a_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《齐齐哈尔市农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281bd7235cf9
原文节选
第三十一条（节选）　县（市）区、乡镇人民政府应当给予村农业技术推广服务人员一定的补助。
正向行为及其限定核对
-/
def check_d819d76c342a_31 : Rule :=
  ⟨"县（市）区、乡镇人民政府", .duty, none, "给予", "村农业技术推广服务人员一定的补助"⟩
theorem rule_d819d76c342a_31 (e : Evidence) :
    review check_d819d76c342a_31 e = .fulfilled ∨ review check_d819d76c342a_31 e = .exercised ∨
      review check_d819d76c342a_31 e = .prohibited ↔ occurred check_d819d76c342a_31 e :=
  event_iff check_d819d76c342a_31 e
example : tests check_d819d76c342a_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《齐齐哈尔市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183d3f7adea37c9
原文节选
第十五条（节选）　占用单位或者个人应当保持占用道路周围环境卫生整洁，
正向行为及其限定核对
-/
def check_6677b34f8a8a_15 : Rule :=
  ⟨"占用单位或者个人", .duty, none, "保持", "占用道路周围环境卫生整洁"⟩
theorem rule_6677b34f8a8a_15 (e : Evidence) :
    review check_6677b34f8a8a_15 e = .fulfilled ∨ review check_6677b34f8a8a_15 e = .exercised ∨
      review check_6677b34f8a8a_15 e = .prohibited ↔ occurred check_6677b34f8a8a_15 e :=
  event_iff check_6677b34f8a8a_15 e
example : tests check_6677b34f8a8a_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《齐齐哈尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f60699dc8227a
原文节选
第三条（节选）　文明行为促进工作应当尊重人民群众主体地位，
正向行为及其限定核对
-/
def check_5234542de907_3 : Rule :=
  ⟨"文明行为促进工作", .duty, none, "尊重", "人民群众主体地位"⟩
theorem rule_5234542de907_3 (e : Evidence) :
    review check_5234542de907_3 e = .fulfilled ∨ review check_5234542de907_3 e = .exercised ∨
      review check_5234542de907_3 e = .prohibited ↔ occurred check_5234542de907_3 e :=
  event_iff check_5234542de907_3 e
example : tests check_5234542de907_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《齐齐哈尔市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736f28c73502c9
原文节选
第二十一条（节选）　安排残疾人就业，应当保证残疾人工资标准与其所在的工作岗位及工种相符合，
正向行为及其限定核对
-/
def check_c2108b97db0c_21 : Rule :=
  ⟨"安排残疾人就业，", .duty, none, "保证", "残疾人工资标准与其所在的工作岗位及工种相符合"⟩
theorem rule_c2108b97db0c_21 (e : Evidence) :
    review check_c2108b97db0c_21 e = .fulfilled ∨ review check_c2108b97db0c_21 e = .exercised ∨
      review check_c2108b97db0c_21 e = .prohibited ↔ occurred check_c2108b97db0c_21 e :=
  event_iff check_c2108b97db0c_21 e
example : tests check_c2108b97db0c_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
